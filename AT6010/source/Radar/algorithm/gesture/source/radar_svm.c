#include "radar_svm.h"

#if defined(CONFIG_GESTURE_ENABLE)
#include "radar_svm_private.h"
#include "radar_svm_param.c"

/* 静态 FIFO 缓存 (Q8 格式) */
static RadarPoints g_ptFifo_base[RADAR_MAX_FIFOLEN] = {0};
static RadarPoints g_ptFifo_base2[RADAR_MAX_FIFOLEN] = {0};
static RadarPoints g_ptFifo_base3[RADAR_MAX_FIFOLEN] = {0};

/* 插入排序：针对小数组(FEAR_WIN_LEN=30)比qsort更省栈空间且速度更快 */
static void udsf_insertion_sort_q8(int16_t *arr, int n)
{
    for (int i = 1; i < n; i++) {
        int j = i - 1;
        int16_t key = arr[i];

        while ((j >= 0) && (arr[j] > key)) {
            arr[j + 1] = arr[j];
            j--;
        }
        arr[j + 1] = key;
    }
}

/* 计算均值 Q8 */
static int16_t udsf_calc_mean_q8(const int16_t *arr, int n)
{
    if (n <= 0) {
        return 0;
    }

    int32_t sum = 0;
    for (int i = 0; i < n; i++) {
        sum += arr[i];
    }

    return (int16_t)(sum / n);
}

/* 取序列中的中位值 Q8 */
static int16_t udsf_median_value_q8(const int16_t *arr, int n)
{
    if (n <= 0) {
        return 0;
    } else if (n == 1) {
        return arr[0];
    }

    int16_t temp[n];
    memcpy(temp, arr, n * sizeof(int16_t));
    udsf_insertion_sort_q8(temp, n);

    if ((n % 2) == 0) {
        return (temp[n / 2 - 1] + temp[n / 2]) / 2;
    }

    return temp[n / 2];
}

/* 极速纯整型平方根函数 (无浮点，高精度) */
static inline uint32_t udsf_fast_isqrt(uint32_t val) 
{
    uint32_t res = 0;
    uint32_t bit = 1UL << 30; /* 从最高偶数位开始 */

    while (bit > val) {
        bit >>= 2;
    }

    while (bit != 0) {
        if (val >= res + bit) {
            val -= res + bit;
            res = (res >> 1) + bit;
        } else {
            res >>= 1;
        }
        bit >>= 2;
    }

    return res;
}

/* 标准差 Q8 */
static int16_t udsf_std_value_q8(const int16_t *arr, int n)
{
    if (n <= 1) {
        return 0;
    }

    int16_t mean = udsf_calc_mean_q8(arr, n);
    int64_t sum_sq = 0;
    for (int i = 0; i < n; i++) {
        int32_t diff = (int32_t)arr[i] - mean;
        sum_sq += (int64_t)diff * diff; /* Q16 */
    }

    /* sum_sq/n-1 依然是 Q16, 开方后回到 Q8 */
    return (int16_t)udsf_fast_isqrt((uint32_t)(sum_sq / (n - 1)));
}

/* 极差 Q8 */
static int16_t udsf_range_value_q8(const int16_t *arr, int n)
{
    if (n <= 1) {
        return 0;
    }

    int16_t max_v = arr[0], min_v = arr[0];
    for (int i = 1; i < n; i++) {
        if (arr[i] > max_v) max_v = arr[i];
        if (arr[i] < min_v) min_v = arr[i];
    }

    return (max_v - min_v);
}

/* 斜率 Q8 */
static int16_t udsf_slope_feature_q8(const int16_t *arr, int n)
{
    if (n <= 1) {
        return 0;
    }

    int max_i = 0, min_i = 0;
    int16_t max_v = arr[0], min_v = arr[0];
    for (int i = 1; i < n; i++) {
        if (arr[i] > max_v) { max_v = arr[i]; max_i = i; }
        if (arr[i] < min_v) { min_v = arr[i]; min_i = i; }
    }

    if (max_i == min_i) {
        return 0;
    }

    int32_t result = ((int32_t)(max_v - min_v) * n) / (max_i - min_i);
    if (result > 32767) {
        result = 32767;
    } else if (result < -32768) {
        result = -32768;
    }

    return result;
}

/* 角度差分符号比例 (Q8模拟 0~1.0, 即 0~256) */
static int16_t udsf_calc_sign_prop_q8(const int16_t *angle_seq, int seq_len)
{
    if (seq_len < 3) {
        return 128; /* 0.5f */
    }

    int pos_count = 0;
    int diff_len = seq_len - 1;
    for (int i = 0; i < diff_len; i++) {
        if ((angle_seq[i + 1] - angle_seq[i]) > 0) {
            pos_count++;
        }
    }

    return (int16_t)((pos_count << 8) / diff_len);
}

/* 角度方向变化次数 */
static int udsf_calc_dir_changes(const int16_t *angle_seq, int seq_len)
{
    int dir_changes = 0;
    if (seq_len < 3) {
        return 0;
    }

    for (int i = 1; i < seq_len; i++) {
        /* 判断跨越 0 点 (符号变化) */
        if (((int32_t)angle_seq[i] * angle_seq[i - 1]) < 0) {
            dir_changes++;
        }
    }

    return dir_changes;
}

/* 速度局部峰值数量 */
static int udsf_calc_peaks_num(const int16_t *vel_seq, int seq_len)
{
    int vel_peaks = 0;
    if (seq_len < 3) {
        return 0;
    }

    for (int i = 1; i < (seq_len - 1); i++) {
        if ((vel_seq[i] > vel_seq[i - 1]) && (vel_seq[i] > vel_seq[i + 1])) {
            vel_peaks++;
        }
    }

    return vel_peaks;
}

/* 高 SNR 样本比例 (返回 Q8) */
static int16_t udsf_calc_snr_ratio_q8(const int16_t *snr_seq, int seq_len, int16_t threshold_q8)
{
    if (seq_len < 4) {
        return 0;
    }

    int high_snr_count = 0;
    for (int i = 0; i < seq_len; i++) {
        if (snr_seq[i] > threshold_q8) {
            high_snr_count++;
        }
    }

    return (int16_t)((high_snr_count << 8) / seq_len);
}

/* 获取序列最小值 (Q8) */
static int16_t udsf_min_value_q8(const int16_t *arr, int n)
{
    if ((n < 1) || (arr == NULL)) {
        return 0;
    }

    int16_t min_v = arr[0];
    for (int i = 1; i < n; i++) {
        if (arr[i] < min_v) {
            min_v = arr[i];
        }
    }

    return min_v;
}

/* 获取序列最大值 (Q8) */
static int16_t udsf_max_value_q8(const int16_t *arr, int n)
{
    if ((n < 1) || (arr == NULL)) {
        return 0;
    }

    int16_t max_v = arr[0];
    for (int i = 1; i < n; i++) {
        if (arr[i] > max_v) {
            max_v = arr[i];
        }
    }

    return max_v;
}

/* 获取序列绝对值的最大值 (Q8) */
static int16_t udsf_absmax_value_q8(const int16_t *arr, int n)
{
    if ((n < 1) || (arr == NULL)) {
        return 0;
    }

    uint16_t max_v = (arr[0] < 0) ? -arr[0] : arr[0];
    for (int i = 1; i < n; i++) {
        uint16_t tmp = (arr[i] < 0) ? -arr[i] : arr[i];
        if (tmp > max_v) {
            max_v = tmp;
        }
    }

    return (int16_t)max_v;
}

/**
 * 功能描述: 预筛选无效手势块 (Q8定点版)
 * 检查 FIFO 中前 ngap+1 个点是否都低于阈值 EPS_Q8 (1)
 */
static bool udsf_block_invalid_q8(int16_t *p, int ngap, int feaWinLen)
{
    if ((p == NULL) || (ngap >= (feaWinLen - 1)) || (ngap <= 0)) {
        return true;
    }

    bool pjsum = true;
    for (int i = 0; i <= ngap; i++) {
        /* 判断幅度是否小于 Q8 最小单位 1 (即 1/256) */
        pjsum &= (p[i] < EPS_Q8);
    }

    return pjsum;
}

/**
 * 功能描述: 原始特征中值滤波 (Q8定点版)
 * 对 R/V/A 序列执行滑动窗口中值滤波
 */
static int udsf_feature_filter_q8(RadarPoints *a, int len, int n0, RadarPoints *b)
{
    if ((a == NULL) || (b == NULL)) {
        return ALG_NULL_PTR;
    }

    int n = n0 / 2;
    if (len < n) {
        n = len;
    }

    /* 使用栈空间存储扩展后的临时序列 aa */
    /* RADAR_MAX_LEN (40) + 2*n0 (15) 约 70 个元素，M0 栈空间可承受 */
    RadarPoints aa[RADAR_MAX_LEN + 2 * FEAR_FLT_MAX_N0];

    /* 1. 构建镜像扩展数组 (处理边界) */
    for (int i = 0; i < n; i++) aa[i] = a[n - 1 - i];
    for (int i = 0; i < len; i++) aa[n + i] = a[i];
    for (int i = 0; i < n; i++) aa[n + len + i] = a[len - 1 - i];

    /* 2. 滑动窗口计算中位数 */
    int16_t win_r[FEAR_FLT_MAX_N0], win_v[FEAR_FLT_MAX_N0], win_a[FEAR_FLT_MAX_N0];

    for (int k = 0; k < len; k++) {
        for (int i = 0; i < n0; i++) {
            win_r[i] = aa[k + i].r;
            win_v[i] = aa[k + i].v;
            win_a[i] = aa[k + i].a;
        }

        /* 调用插入排序并取中位值 */
        b[k].r = win_r[n0 >> 1];
        b[k].v = udsf_median_value_q8(win_v, n0);
        b[k].a = udsf_median_value_q8(win_a, n0);
        // b[k].p = aa[n + k].p; /* SNR 不参与滤波，直接透传 */
    }

    return RADAR_ALG_SUCCESS;
}

/**
 * 功能描述: 提取 23 个衍生特征 (Q8定点版)
 * 注意：std 使用 udsf_fast_isqrt，slope/prop 使用 32 位除法
 */
static int udsf_calc_feature_q8(const TimeSeries *ts, int16_t *feature)
{
    if (!ts || !feature) {
        return ALG_NULL_PTR;
    }

    /* 距离 (Range) 特征 [0-3] */
    feature[0] = udsf_median_value_q8(ts->r, ts->n);
    feature[1] = udsf_std_value_q8(ts->r, ts->n);
    feature[2] = udsf_range_value_q8(ts->r, ts->n);
    feature[3] = udsf_slope_feature_q8(ts->r, ts->n);

    /* 速度 (Velocity) 特征 [4-7] */
    feature[4] = udsf_median_value_q8(ts->v, ts->n);
    feature[5] = udsf_std_value_q8(ts->v, ts->n);
    feature[6] = udsf_range_value_q8(ts->v, ts->n);
    feature[7] = udsf_slope_feature_q8(ts->v, ts->n);

    /* 角度 (Angle) 特征 [8-11] */
    feature[8] = udsf_median_value_q8(ts->a, ts->n);
    feature[9] = udsf_std_value_q8(ts->a, ts->n);
    feature[10] = udsf_range_value_q8(ts->a, ts->n);
    feature[11] = udsf_slope_feature_q8(ts->a, ts->n);

    /* SNR 特征 [12-15] */
    feature[12] = udsf_median_value_q8(ts->p, ts->n);
    feature[13] = udsf_std_value_q8(ts->p, ts->n);
    feature[14] = udsf_range_value_q8(ts->p, ts->n);
    feature[15] = udsf_slope_feature_q8(ts->p, ts->n);

    /* 手势特定识别特征 [16-22] */
    /* Q8 格式：比例 0.5f 存储为 128 */
    feature[16] = udsf_calc_sign_prop_q8(ts->v, ts->n);
    feature[17] = udsf_calc_sign_prop_q8(ts->a, ts->n);

    /* 变化次数和峰值数是整数，但在 SVM 中也需统一为 Q8 以对齐模型 */
    feature[18] = (int16_t)udsf_calc_dir_changes(ts->v, ts->n) << 8;
    feature[19] = (int16_t)udsf_calc_dir_changes(ts->a, ts->n) << 8;
    feature[20] = (int16_t)udsf_calc_peaks_num(ts->v, ts->n) << 8;
    feature[21] = (int16_t)udsf_calc_peaks_num(ts->a, ts->n) << 8;

    /* SNR 比例，阈值传 GR_SNR_FEA_TH_Q8 */
    int16_t gr_snr_fea_th = (int16_t)(GR_SNR_FEA_TH * 256);
    feature[22] = udsf_calc_snr_ratio_q8(ts->p, ts->n, gr_snr_fea_th);

    return RADAR_ALG_SUCCESS;
}

/* 高斯归一化与 SVM 评分 (Q8特征 -> Q12决策) */
static int udsf_calc_svm_scores_q12(int16_t *features_q8, int32_t *decisions_q12)
{
    int32_t feat_norm_q12[FEAR_EXP_NUM];

    /* 1. 归一化: (x - mu) * (1/sigma) */
    for (int i = 0; i < FEAR_EXP_NUM; i++) {
        int32_t diff = (int32_t)features_q8[i] - g_mu_q8[i];
        /* Q8 * Q12 = Q20 -> 右移 8 位得到 Q12 */
        feat_norm_q12[i] = (diff * g_inv_sigma_q12[i]) >> 8;
    }

    /* 2. 矩阵乘法: dot(weights, feat) + bias */
    for (int d = 0; d < GR_CLASS_NUM; d++) {
        int64_t sum_q24 = 0;
        for (int f = 0; f < FEAR_EXP_NUM; f++) {
            /* Q12 * Q12 = Q24 */
            sum_q24 += (int64_t)feat_norm_q12[f] * g_svms_w_q12[d][f];
        }

        /* Q24 >> 12 = Q12 */
        decisions_q12[d] = (int32_t)(sum_q24 >> 12) + g_svms_b_q12[d];
    }

    return RADAR_ALG_SUCCESS;
}

/* 预测分类 (根据最大 score) */
static int udsf_predict_classify(const int32_t *scores_q12, int *classify)
{
    int maxIdx = 0;
    int32_t maxVal = scores_q12[0];
    const int classNames[] = {GR_HAND_RIGHT, GR_HAND_INVLD, GR_HAND_LEFT};

    for (int i = 1; i < GR_CLASS_NUM; i++) {
        if (scores_q12[i] > maxVal) {
            maxVal = scores_q12[i];
            maxIdx = i;
        }
    }

    *classify = classNames[maxIdx];
    return RADAR_ALG_SUCCESS;
}

/* 手势提取与块检测逻辑 (Q8) */
static int udsf_point_get(const ClusterResultType *points, int pointsNum, int16_t rThMax, int16_t rThMin, RadarPoints *ptOut)
{
    if (pointsNum <= 0) {
        ptOut->r = ptOut->v = ptOut->a = ptOut->p = FEAR_INV_DATA_Q8;
        return RADAR_ALG_SUCCESS;
    }

    int index = -1;
    int16_t maxSnr = -32768;
    int16_t rangeMin = 32767;

    for (int i = 0; i < pointsNum; i++) {
        /* Q8 比较 */
        int16_t absV = points[i].velocity > 0 ? points[i].velocity : -points[i].velocity;
        int16_t absA = points[i].angle > 0 ? points[i].angle : -points[i].angle;
        int16_t fear_tar_vth_max = (int16_t)(FEAR_TAR_VTH_MAX * 256);
        int16_t fear_tar_vth_min = (int16_t)(FEAR_TAR_VTH_MIN * 256);
        int16_t fear_tar_ath = (int16_t)(FEAR_TAR_ATH * 256);

        if ((points[i].range > rThMax) || (points[i].range < rThMin)
            || (absV > fear_tar_vth_max) || (absV < fear_tar_vth_min)
            || (absA > fear_tar_ath))
        {
            continue;
        }

        if (FEAR_SEL_TYPE == 0) {
            if (points[i].snr > maxSnr) {
                maxSnr = points[i].snr;
                index = i;
            }
        } else {
            if (points[i].range < rangeMin) {
                rangeMin = points[i].range;
                index = i;
            }
        }
    }

    if (index < 0) {
        ptOut->r = ptOut->v = ptOut->a = ptOut->p = FEAR_INV_DATA_Q8;
    } else {
        ptOut->p = points[index].snr;
        ptOut->r = points[index].range;
        ptOut->a = points[index].angle;
        ptOut->v = points[index].velocity;
    }

    return RADAR_ALG_SUCCESS;
}

static int32_t udsf_atan2_cordic_q15(int32_t y, int32_t x) 
{
    if ((x == 0) && (y == 0)) {
        return 0;
    }

    int32_t angle = 0;
    if (x < 0) {
        x = -x;
        y = -y;
        angle = 32768; /* Q15 格式下的 PI */
    }

    int32_t cur_x, cur_y;

    /* 16 次迭代的角度表: atan(2^-i) / PI * 32768 */
    static const uint16_t atan_table[16] = {
        8192, 4836, 2555, 1297, 651, 326, 163, 81, 41, 20, 10, 5, 3, 1, 1, 0
    };

    for (int i = 0; i < 16; i++) {
        if (y > 0) {
            cur_x = x + (y >> i);
            cur_y = y - (x >> i);
            angle += atan_table[i];
        } else {
            cur_x = x - (y >> i);
            cur_y = y + (x >> i);
            angle -= atan_table[i];
        }

        x = cur_x;
        y = cur_y;
    }

    if (angle > 32768) {
        angle -= 65536;
    }

    return angle;
}

/* 角度极差门限动态计算 (定点 CORDIC 版) */
static int16_t udsf_anglerange_thrcalc_q8(int16_t r_q8, int16_t grAngleRangeMin_q8)
{
    if (r_q8 <= 0) {
        return 0;
    }

    /* 物理: atan2(0.175, r) * 2 * 180/PI. 0.175m = 45 (Q8) */
    int32_t phase = udsf_atan2_cordic_q15(45, r_q8); 
    /* phase 32768 = 180度. 计算 sita = phase * 360 / 32768 */
    int32_t sita_q8 = (phase * 360 * 256) >> 15;
    int32_t gr_ath_range_max = (int32_t)(GR_ATH_RANGE_MAX * 256);

    if (sita_q8 > gr_ath_range_max) { sita_q8 = gr_ath_range_max;}
    if (sita_q8 < grAngleRangeMin_q8) { sita_q8 = grAngleRangeMin_q8; }

    return (int16_t)sita_q8;
}

/**
 * 函数名称: udsf_radar_gesture_classify_base
 * 功能描述: 雷达 SVM 手势分类内核（定点化无省略版）
 * 输入参数: dcount   -- 目标数
 *           pts      -- 目标点信息 (来自测角模块的 ClusterResultType)
 *           para     -- 算法参数 (GrParams 结构体)
 *           ptFifo   -- 当前级联使用的历史数据 FIFO
 * 输出参数: classify -- 输出结果(0:无手势，1:左，-1:右)
 * 返回说明: 状态码 (RADAR_ALG_SUCCESS 为成功)
 */
static int udsf_radar_gesture_classify_base(const int dcount, const ClusterResultType *pts, const GrParams para, RadarPoints *ptFifo, int *classify)
{
    /* 1. 初始化与合法性检查 */
    if ((pts == NULL) || (classify == NULL) || (ptFifo == NULL)) {
        return ALG_NULL_PTR;
    }

    *classify = GR_HAND_INVLD;
    if (dcount < 0) {
        return ALG_INVALID_LEN;
    }

    int retcode = RADAR_ALG_SUCCESS;
    int feaWinLen = para.feaWinLen;

    /* 2. 提取当前帧最优手势目标点 (Q8 格式) */
    RadarPoints ptOut;
    retcode = udsf_point_get(pts, dcount, para.rThSelMax, para.rThSelMin, &ptOut);
    if (retcode != RADAR_ALG_SUCCESS) {
        return retcode;
    }

    /* 3. 更新历史特征 FIFO (手动移位，M0 效率最高) */
    for (int i = feaWinLen - 1; i > 0; i--) {
        ptFifo[i] = ptFifo[i - 1];
    }
    ptFifo[0] = ptOut;

    /* 4. 提取当前滑动窗口的 SNR 序列用于块检测 */
    int16_t p_seq[RADAR_MAX_LEN] = {0};
    for (int i = 0; i < feaWinLen; i++) {
        p_seq[i] = ptFifo[i].p;
    }

    /* 5. 预筛选：判断数据是否由于过长时间没有有效点而失效 */
    if (udsf_block_invalid_q8(p_seq, para.blockMinNgap, feaWinLen)) {
        return RADAR_ALG_SUCCESS;
    }

    /* 6. 执行有效数据块检测 (getRvapBlock) */
    int endIdx = -1;
    int vldFlag = 0;
    int startIdx = -1;

    /* 内部逻辑：寻找第一个有效点并判定其结束边界 */
    /* 寻找起始点 (由于是倒序FIFO，0是最新，故需从头找第一个有效点) */
    for (int n = 0; n < feaWinLen; n++) {
        if (p_seq[n] > EPS_Q8) {
            startIdx = n;
            break;
        }
    }

    if (startIdx == -1) {
        return RADAR_ALG_SUCCESS;
    }

    int vldCnt = 1;
    int invldCnt = 0;

    /* 遍历寻找块结束点 */
    for (int n = startIdx + 1; n < feaWinLen; n++) {
        if (p_seq[n] > EPS_Q8) {
            vldCnt++;
            /* 检查连续空隙，判断块是否结束 */
            if ((vldCnt >= para.vldPtNumMin) && (vldCnt <= para.feaWinLen)) {
                bool gapAllInvalid = true;
                for (int k = 1; k <= para.blockMinNgap; k++) {
                    if ((n + k) >= feaWinLen) {
                        continue;
                    }

                    if (p_seq[n + k] > EPS_Q8) {
                        gapAllInvalid = false;
                        break;
                    }
                }

                if (gapAllInvalid) {
                    endIdx = n;
                    vldFlag = 1;
                    break;
                }
            }
        } else {
            invldCnt++;
            if (invldCnt > para.blockInvldMax) {
                vldFlag = 0;
                break;
            }
        }
    }

    /* 如果没检测到完整的有效块，则退出 */
    if (vldFlag == 0) {
        return RADAR_ALG_SUCCESS;
    }

    /* 7. 提取有效原始特征并进行倒置 (还原手势发生的时间顺序) */
    int nVld = 0;
    RadarPoints grFeaVld[RADAR_MAX_LEN] = {0};

    /* 提取有效点并翻转顺序 */
    for (int i = endIdx; i >= startIdx; i--) {
        if (ptFifo[i].p > EPS_Q8) {
            grFeaVld[nVld] = ptFifo[i];
            nVld++;
            if (nVld >= RADAR_MAX_LEN) {
                break;
            }
        }
    }

    if (nVld < para.vldPtNumMin) {
        return RADAR_ALG_SUCCESS;
    }

    /* 8. 原始特征滤波 (中值滤波) */
    RadarPoints grFeaFilt[RADAR_MAX_LEN] = {0};
    retcode = udsf_feature_filter_q8(grFeaVld, nVld, para.blockFltN0, grFeaFilt);
    if (retcode != RADAR_ALG_SUCCESS) {
        return retcode;
    }

    /* 9. 结构体转数组 (准备进行特征统计计算) */
    TimeSeries ts = {0};
    ts.n = nVld;
    for (int i = 0; i < nVld; i++) {
        ts.r[i] = grFeaFilt[i].r;
        ts.v[i] = grFeaFilt[i].v;
        ts.a[i] = grFeaFilt[i].a;
        ts.p[i] = grFeaFilt[i].p;
    }

    /* 10. 提取特征向量 (23 个扩展特征，Q8 格式) */
    int16_t feature[FEAR_EXP_NUM] = {0};
    /* feature[0..15]: R,V,A,P 的中位数、标准差、极差、斜率 */
    /* feature[16..22]: 符号比例、方向变化数、峰值数、SNR比例 */
    retcode = udsf_calc_feature_q8(&ts, feature);
    if (retcode != RADAR_ALG_SUCCESS) {
        return retcode;
    }

    /* 11. 提取门限校验特征 */
    int16_t featureTh[8];
    featureTh[0] = udsf_min_value_q8(ts.r, ts.n);               /* R_min */
    featureTh[1] = udsf_min_value_q8(ts.a, ts.n);               /* A_min */
    featureTh[2] = udsf_max_value_q8(ts.a, ts.n);               /* A_max */
    featureTh[3] = featureTh[2] - featureTh[1];                 /* A_range */
    featureTh[4] = (int16_t)udsf_calc_dir_changes(ts.v, ts.n);
    featureTh[5] = (int16_t)udsf_calc_dir_changes(ts.a, ts.n);
    featureTh[6] = udsf_median_value_q8(ts.p, ts.n);            /* SNR_median */
    featureTh[7] = udsf_absmax_value_q8(ts.v, ts.n);            /* V_absmax */

    /* 12. 手势识别门禁逻辑 (Q8 比较) */
    /* 动态计算角度门限 (考虑距离衰减) */
    int16_t gr_athrange_th = udsf_anglerange_thrcalc_q8(featureTh[0], para.angleRangeTh);

    /* 距离门禁 */
    if (featureTh[0] > para.rTh) {
        return RADAR_ALG_SUCCESS;
    }

    /* 角度极差门禁 */
    if (featureTh[3] < gr_athrange_th) {
        return RADAR_ALG_SUCCESS;
    }

    /* 速度活跃度门禁 */
    if (featureTh[4] < (int16_t)para.v0SelMin) {
        return RADAR_ALG_SUCCESS;
    }

    /* 信噪比强度门禁 */
    if (featureTh[6] > para.snrTh) {
        return RADAR_ALG_SUCCESS;
    }

    /* 绝对速度门禁 (至少需要 0.5m/s 的瞬时速度) */
    if (featureTh[7] < GR_VTH_Q8) {
        return RADAR_ALG_SUCCESS;
    }

    /* 13. SVM 模型计算 (定点化核心) */
    /* 特征归一化: (feature - mu) / sigma */
    /* 计算打分: dot(feature_norm, weights) + bias */
    int32_t decisions[GR_CLASS_NUM];
    retcode = udsf_calc_svm_scores_q12(feature, decisions);
    if (retcode != RADAR_ALG_SUCCESS) {
        return retcode;
    }

    /* 14. 判定类别 (取最大打分) */
    retcode = udsf_predict_classify(decisions, classify);
    if (retcode != RADAR_ALG_SUCCESS) {
        return retcode;
    }

    /* 15. 如果识别出手势，强制清空 FIFO 缓存，防止连带触发 */
    if (*classify != GR_HAND_INVLD) {
        RadarPoints ptEmpty = {FEAR_INV_DATA_Q8, FEAR_INV_DATA_Q8, FEAR_INV_DATA_Q8, FEAR_INV_DATA_Q8};
        for (int i = 0; i < feaWinLen; i++) {
            g_ptFifo_base[i] = ptEmpty;
            g_ptFifo_base2[i] = ptEmpty;
            g_ptFifo_base3[i] = ptEmpty;
        }
    }

    return retcode;
}

/**
 * 函数名称: radar_gesture_classify
 * 功能描述: 雷达 SVM 手势分类顶层入口 (级联判决逻辑)
 * 输入参数: dcount   -- 目标数 (CFAR/测角输出点数)
 *           pts      -- 目标点信息结构体数组 (ClusterResultType, Q8格式)
 *           rTh      -- 用户界面设定的距离阈值 (单位: cm)
 * 输出参数: classify -- 输出结果 (0:无手势, 1:左挥手, -1:右挥手)
 * 返回说明: 状态码 (RADAR_ALG_SUCCESS 为成功)
 */
int radar_gesture_classify(const int dcount, const ClusterResultType *pts, const uint16_t rTh, int *classify)
{
    /* 1. 指针合法性检查 */
    if ((pts == NULL) || (classify == NULL)) {
        return ALG_NULL_PTR;
    }

    /* 初始化判决结果为无效手势 */
    *classify = GR_HAND_INVLD;

    /* 目标数异常检查 */
    if (dcount < 0) {
        return ALG_INVALID_LEN;
    }

    /* 2. 入口参数转换: 将输入的厘米(cm)转换为 Q8 格式的米(m) */
    /* 计算公式: rTh_m = rTh_cm / 100.0f; Q8 转换: rTh_m * 256 */
    /* 即: (rTh * 256) / 100 */
    int16_t rThIn_q8 = (int16_t)((rTh * 256) / 100);

    /* 3. 边界保护：限制识别距离在 [0.05m, 0.3m] 之间 */
    /* GR_RTH_IN_MIN_Q8 = 13, GR_RTH_IN_MAX_Q8 = 77 */
    int16_t gr_rth_in_min = (int16_t)(GR_RTH_IN_MIN * 256);
    int16_t gr_rth_in_max = (int16_t)(GR_RTH_IN_MAX * 256);

    if (rThIn_q8 < gr_rth_in_min) { rThIn_q8 = gr_rth_in_min; }
    if (rThIn_q8 > gr_rth_in_max) { rThIn_q8 = gr_rth_in_max; }

    int retcode = RADAR_ALG_SUCCESS;

    /* 级联识别逻辑 3: 最小窗口 (rTh + 0.05m) */
    int classifBase3 = GR_HAND_INVLD;
    GrParams paraBase3 = {
        .type          = 0,
        .rTh           = rThIn_q8 + (int16_t)(GR_RTH_ADD * 256),    /* 判决距离门限 */
        .angleRangeTh  = (int16_t)(GR_ATH_RANGE_MIN * 256),         /* 角度极差门限 */
        .snrTh         = (int16_t)(GR_SNR_VLD_TH * 256),            /* SNR门限 */
        .vldPtNumMin   = BLOCK_NVLD_MIN,                            /* 5个点 */
        .feaWinLen     = FEAR_WIN_LEN,                              /* 30帧窗口 */
        .blockInvldMax = BLOCK_NINVLD_MAX,                          /* 2个无效点 */
        .blockMinNgap  = BLOCK_MIN_NGAP,                            /* 2个点间隔 */
        .blockFltN0    = BLOCK_FLT_N0,                              /* 滤波窗口4 */
        .rThSelMin     = 0,                                         /* 0m 起始点 */
        .rThSelMax     = rThIn_q8 + 13,                             /* 0.05m 窗口增量 (0.05*256=12.8) */
        .v0SelMin      = GR_V0_SEL_MIN,                             /* 速度活跃门限 */
    };

    retcode = udsf_radar_gesture_classify_base(dcount, pts, paraBase3, g_ptFifo_base3, &classifBase3);
    if (retcode != RADAR_ALG_SUCCESS) {
        return retcode;
    }
    if (classifBase3 != GR_HAND_INVLD) {
        *classify = classifBase3;
        return RADAR_ALG_SUCCESS;
    }

    /* 级联识别逻辑 2: 中等窗口 (rTh + 0.125m) */
    int classifBase2 = GR_HAND_INVLD;
    GrParams paraBase2 = {
        .type          = 0,
        .rTh           = rThIn_q8 + (int16_t)(GR_RTH_ADD * 256),
        .angleRangeTh  = (int16_t)(GR_ATH_RANGE_MIN * 256),
        .snrTh         = (int16_t)(GR_SNR_VLD_TH * 256),
        .vldPtNumMin   = BLOCK_NVLD_MIN,
        .feaWinLen     = FEAR_WIN_LEN,
        .blockInvldMax = BLOCK_NINVLD_MAX,
        .blockMinNgap  = BLOCK_MIN_NGAP,
        .blockFltN0    = BLOCK_FLT_N0,
        .rThSelMin     = 0,
        .rThSelMax     = rThIn_q8 + 32,              /* 0.125m 窗口增量 (0.125*256=32) */
        .v0SelMin      = GR_V0_SEL_MIN,
    };

    retcode = udsf_radar_gesture_classify_base(dcount, pts, paraBase2, g_ptFifo_base2, &classifBase2);
    if (retcode != RADAR_ALG_SUCCESS) {
        return retcode;
    }
    if (classifBase2 != GR_HAND_INVLD) {
        *classify = classifBase2;
        return RADAR_ALG_SUCCESS;
    }

    /* 级联识别逻辑 1: 最大窗口 (rTh + 0.20m) */
    int classifBase1 = GR_HAND_INVLD;
    GrParams paraBase1 = {
        .type          = 0,
        .rTh           = rThIn_q8 + (int16_t)(GR_RTH_ADD * 256),
        .angleRangeTh  = (int16_t)(GR_ATH_RANGE_MIN * 256),
        .snrTh         = (int16_t)(GR_SNR_VLD_TH * 256),
        .vldPtNumMin   = BLOCK_NVLD_MIN,
        .feaWinLen     = FEAR_WIN_LEN,
        .blockInvldMax = BLOCK_NINVLD_MAX,
        .blockMinNgap  = BLOCK_MIN_NGAP,
        .blockFltN0    = BLOCK_FLT_N0,
        .rThSelMin     = 0,
        .rThSelMax     = rThIn_q8 + (int16_t)(GR_RTH_FIFO_ADD * 256), /* 0.20m 窗口增量 */
        .v0SelMin      = GR_V0_SEL_MIN,
    };

    retcode = udsf_radar_gesture_classify_base(dcount, pts, paraBase1, g_ptFifo_base, &classifBase1);
    if (retcode != RADAR_ALG_SUCCESS) {
        return retcode;
    }
    if (classifBase1 != GR_HAND_INVLD) {
        *classify = classifBase1;
        return RADAR_ALG_SUCCESS;
    }

    /* 若三个级联均未识别出有效手势，则保持 GR_HAND_INVLD (0) */
    return RADAR_ALG_SUCCESS;
}
#endif
