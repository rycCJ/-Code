#include "radar_dbscan.h"

#if defined(CONFIG_DBSCAN_ENABLE)
#define LABEL_NOISE             (-1)
#define LABEL_UNVISITED         (-99)

#define Q_FORMAT                16                                      /* Q16.16定点格式 */
#define Q_SCALE                 (1 << Q_FORMAT)
#define Q_SCALE_FLOAT           65536.0f

/* 数学常量定点值 */
#define PI_Q                    ((int32_t)(M_PI * Q_SCALE_FLOAT))       /* π * 65536 */
#define PI_2_Q                  ((int32_t)(M_PI / 2 * Q_SCALE_FLOAT))   /* π/2 * 65536 */
#define PI_180_Q                ((int32_t)(M_PI / 180 * Q_SCALE_FLOAT)) /* π/180 * 65536 */

/* 角度范围限制 [-90°, 90°] 对应的定点值 */
#define ANGLE_MAX_DEG_Q16       ((int32_t)(90 * Q_SCALE_FLOAT))         /* 90度 */
#define ANGLE_MIN_DEG_Q16       ((int32_t)(-90 * Q_SCALE_FLOAT))        /* -90度 */

/* 定点数转换宏 */
#define FLOAT_TO_Q(x)           ((int32_t)((x) * Q_SCALE_FLOAT))
#define INT_TO_Q(x)             ((int32_t)(x) << Q_FORMAT)
#define Q_TO_INT(x)             ((x) >> Q_FORMAT)
#define Q_TO_FLOAT(x)           ((float)(x) / Q_SCALE_FLOAT)

/* 定点数运算宏 */
#define Q_MUL(a, b)             ((int32_t)(((int64_t)(a) * (b)) >> Q_FORMAT))
#define Q_DIV(a, b)             ((int32_t)((((int64_t)(a) << Q_FORMAT)) / (b)))
#define Q_ABS(x)                ((x) >= 0 ? (x) : -(x))
#define Q_CLAMP(x, min, max)    ((x) < (min) ? (min) : ((x) > (max) ? (max) : (x)))
#define Q_MIN(a, b)             ((a) < (b) ? (a) : (b))
#define Q_MAX(a, b)             ((a) > (b) ? (a) : (b))

#define ATAN_TABLE_SIZE         256                                     /* 反正切表大小 */
#define SQRT_TABLE_SIZE         256                                     /* 平方根表大小 */
#define SIN_COS_TABLE_SIZE      256                                     /* 正弦余弦表大小 */

/* 因为角度范围限制在[-90°,90°]，正弦表只需0-90度 */
#define SIN_TABLE_SIZE_90       256                                     /* 0-90度正弦表大小 */

static uint8_t tables_initialized = 0;
static int32_t atan_table[ATAN_TABLE_SIZE + 1];
static int32_t sqrt_table[SQRT_TABLE_SIZE + 1];
static int32_t sin_table_90[SIN_TABLE_SIZE_90 + 1];

typedef struct {
    int32_t coords[CONFIG_OBJECT_MAX][2];                               /* 直角坐标 (Q16) */
    int32_t weights[CONFIG_OBJECT_MAX];                                 /* SNR权重 (Q16) */
    int     labels[CONFIG_OBJECT_MAX];                                  /* 聚类标签 */
    int32_t snr_min;                                                    /* 最小SNR (Q16) */
    int32_t snr_max;                                                    /* 最大SNR (Q16) */
} ClusterContext;

/* 查表初始化 */
static void udsf_init_tables(void)
{
    if (tables_initialized) {
        return;
    }

    /* 初始化正弦表 [0, 360]度 */
    for (int i = 0; i <= SIN_TABLE_SIZE_90; i++) {
        float angle_deg = (i * 90.0f) / SIN_TABLE_SIZE_90;
        float rad = angle_deg * M_PI / 180.0f;
        sin_table_90[i] = FLOAT_TO_Q(sinf(rad));
    }

    /* 初始化反正切表 [0, 1] 范围，增加到256点提高精度 */
    for (int i = 0; i <= ATAN_TABLE_SIZE; i++) {
        float ratio = (float)i / ATAN_TABLE_SIZE;
        float rad = atanf(ratio);
        atan_table[i] = FLOAT_TO_Q(rad);
    }

    /* 初始化平方根表 [0, 65535] 范围 */
    for (int i = 0; i <= SQRT_TABLE_SIZE; i++) {
        float val = (float)i / SQRT_TABLE_SIZE;
        sqrt_table[i] = FLOAT_TO_Q(sqrtf(val));
    }

    tables_initialized = 1;
}

/* 快速正弦(适用于-90°到90°) */
static int32_t udsf_fast_sin_limited(int32_t angle_deg_q16)
{
    /* 角度限制到[-90°, 90°] */
    angle_deg_q16 = Q_CLAMP(angle_deg_q16, ANGLE_MIN_DEG_Q16, ANGLE_MAX_DEG_Q16);

    /* 获取角度值(度) */
    int32_t angle_deg = Q_TO_INT(angle_deg_q16);

    /* 处理负角度: sin(-x) = -sin(x) */
    int32_t sign = 1;
    if (angle_deg < 0) {
        sign = -1;
        angle_deg = -angle_deg;
    }

    /* 角度限制在[0, 90] */
    if (angle_deg > 90) {
        angle_deg = 90;
    }

    /* 查表索引和插值系数 */
    int idx = (angle_deg * SIN_TABLE_SIZE_90) / 90;
    int32_t frac = ((angle_deg * SIN_TABLE_SIZE_90) % 90) * Q_SCALE / 90;

    /* 线性插值 */
    int32_t sin_val = sin_table_90[idx] + Q_MUL(frac, sin_table_90[idx + 1] - sin_table_90[idx]);
    return sign * sin_val;
}

/* 快速余弦(适用于-90°到90°) */
static int32_t udsf_fast_cos_limited(int32_t angle_deg_q16)
{
    /* cos(x) = sin(90 - x)，并处理角度范围 */
    int32_t angle_90_q16 = INT_TO_Q(90);
    int32_t complement_q16 = angle_90_q16 - angle_deg_q16;

    /* 补角可能在[0°,180°]，需要调整到正弦表范围 */
    complement_q16 = Q_CLAMP(complement_q16, INT_TO_Q(0), INT_TO_Q(180));

    /* 对于>90°的补角，使用sin(180-x) = sin(x) */
    if (complement_q16 > INT_TO_Q(90)) {
        complement_q16 = INT_TO_Q(180) - complement_q16;
    }

    return udsf_fast_sin_limited(complement_q16);
}

/* 快速反正切(直接返回角度) */
static int32_t udsf_fast_atan2_deg(int32_t y_q16, int32_t x_q16)
{
    if ((x_q16 == 0) && (y_q16 == 0)) {
        return 0;
    }

    /* 处理符号和象限，但最终结果限制在[-90°,90°] */
    int32_t angle_deg_q16;

    if (x_q16 == 0) {
        /* 垂直方向 */
        angle_deg_q16 = (y_q16 > 0) ? (int32_t)(90 * Q_SCALE_FLOAT) : (int32_t)(-90 * Q_SCALE_FLOAT);
    } else {
        /* 计算比率 y/x，限制范围避免溢出 */
        int32_t ratio_q16;

        if (Q_ABS(x_q16) >= Q_ABS(y_q16)) {
            /* |y/x| <= 1 */
            ratio_q16 = Q_DIV(y_q16, x_q16);
            ratio_q16 = Q_CLAMP(ratio_q16, (int32_t)(-1 * Q_SCALE_FLOAT), (int32_t)(1 * Q_SCALE_FLOAT));

            /* 查找绝对值 */
            int32_t abs_ratio = Q_ABS(ratio_q16);
            int idx = Q_MUL(abs_ratio, INT_TO_Q(ATAN_TABLE_SIZE));
            idx = Q_TO_INT(idx);
            if (idx >= ATAN_TABLE_SIZE) {
                idx = ATAN_TABLE_SIZE - 1;
            }

            /* 得到弧度并转换角度 */
            int32_t rad = atan_table[idx];
            angle_deg_q16 = Q_MUL(rad, FLOAT_TO_Q(180.0f / M_PI));

            /* 恢复符号 */
            if (ratio_q16 < 0) {
                angle_deg_q16 = -angle_deg_q16;
            }
        } else {
            /* |x/y| < 1，使用 atan2(y,x) = sign(y)*π/2 - atan(x/y) */
            int32_t ratio_q16 = Q_DIV(x_q16, y_q16);
            ratio_q16 = Q_CLAMP(ratio_q16, (int32_t)(-1 * Q_SCALE_FLOAT), (int32_t)(1 * Q_SCALE_FLOAT));

            int32_t abs_ratio = Q_ABS(ratio_q16);
            int idx = Q_MUL(abs_ratio, INT_TO_Q(ATAN_TABLE_SIZE));
            idx = Q_TO_INT(idx);
            if (idx >= ATAN_TABLE_SIZE) {
                idx = ATAN_TABLE_SIZE - 1;
            }

            int32_t rad = atan_table[idx];
            angle_deg_q16 = Q_MUL(rad, FLOAT_TO_Q(180.0f / M_PI));

            /* 应用公式 atan2(y,x) = 90° - atan(x/y) 并处理符号 */
            if (y_q16 > 0) {
                angle_deg_q16 = INT_TO_Q(90) - angle_deg_q16;
            } else {
                angle_deg_q16 = -INT_TO_Q(90) + angle_deg_q16;
            }
        }
    }

    /* 限制角度到[-90°, 90°]范围 */
    angle_deg_q16 = Q_CLAMP(angle_deg_q16, ANGLE_MIN_DEG_Q16, ANGLE_MAX_DEG_Q16);
    return angle_deg_q16;
}

/* 平方根 */
static int32_t udsf_fast_sqrt(int32_t x_q16)
{
    if (x_q16 <= 0) {
        return 0;
    }

    /* 归一化到查表范围 */
    uint32_t x_abs = (x_q16 > 0) ? x_q16 : -x_q16;

    int shift = 0;
    while (x_abs >= (1 << 16)) {
        x_abs >>= 2;
        shift++;
    }

    /* 查表 */
    int idx = (x_abs * SQRT_TABLE_SIZE) >> 16;
    if (idx >= SQRT_TABLE_SIZE) {
        idx = SQRT_TABLE_SIZE - 1;
    }

    int32_t sqrt_val = sqrt_table[idx];
    /* 恢复指数 */
    // return sqrt_val >> shift;
    return sqrt_val << shift;
}

/* 坐标转换(角度限制) */
static void udsf_polar_to_xy(int32_t r_q16, int32_t a_deg_q16, int32_t *x_q16, int32_t *y_q16)
{
    /* 限制角度范围 */
    a_deg_q16 = Q_CLAMP(a_deg_q16, ANGLE_MIN_DEG_Q16, ANGLE_MAX_DEG_Q16);

    int32_t sin_val = udsf_fast_sin_limited(a_deg_q16);
    int32_t cos_val = udsf_fast_cos_limited(a_deg_q16);

    *x_q16 = Q_MUL(r_q16, sin_val);
    *y_q16 = Q_MUL(r_q16, cos_val);
}

static void udsf_xy_to_polar(int32_t x_q16, int32_t y_q16, int32_t *r_q16, int32_t *a_deg_q16)
{
    *r_q16 = udsf_fast_sqrt(Q_MUL(x_q16, x_q16) + Q_MUL(y_q16, y_q16));
    *a_deg_q16 = udsf_fast_atan2_deg(x_q16, y_q16);

    /* 确保角度在[-90°,90°]范围内 */
    *a_deg_q16 = Q_CLAMP(*a_deg_q16, ANGLE_MIN_DEG_Q16, ANGLE_MAX_DEG_Q16);
}

/* SNR转权重 */
static int32_t snr_db_to_weight_q16(int16_t snr_q8)
{
    /* Q8转Q16 */
    int32_t snr_q16 = (int32_t)snr_q8 << 8;

    /* 限制范围 [0, 100]dB */
    if (snr_q16 < 0) {
        snr_q16 = 0;
    }
    if (snr_q16 > INT_TO_Q(100)) {
        snr_q16 = INT_TO_Q(50);
    }

    /* weight = 1.0 + 0.1 * snr */
    return INT_TO_Q(1) + Q_MUL(FLOAT_TO_Q(0.1f), snr_q16);
}

/* 动态EPS计算 */
static int32_t udsf_get_effective_eps(const ClusterResultType *pts, int idx, const ClusterContext *cctx)
{
    /* 距离转换 Q8 -> Q16 */
    int32_t snr_q16 = (int32_t)pts[idx].snr << 8;
    int32_t range_q16 = (int32_t)pts[idx].range << 8;

    /* range_factor = 1.0 + 0.25 * range */
    int32_t range_factor = INT_TO_Q(1) + Q_MUL(FLOAT_TO_Q(0.25f), range_q16);

    /* snr_factor = 1.0 + beta * (snr - snr_min) / (snr_max - snr_min) */
    int32_t span = cctx->snr_max - cctx->snr_min;
    int32_t norm = (span > 0) ? Q_DIV(snr_q16 - cctx->snr_min, span) : 0;
    int32_t snr_factor = INT_TO_Q(1) + Q_MUL(FLOAT_TO_Q(CONFIG_CLUSTER_SNR_BOOST_BETA), norm);

    /* eps = CONFIG_CLUSTER_EPS_M * range_factor * snr_factor */
    int32_t eps_base = FLOAT_TO_Q(CONFIG_CLUSTER_EPS_M);
    return Q_MUL(Q_MUL(eps_base, range_factor), snr_factor);
}

/* 动态最小样本数 */
static int udsf_get_min_samples(int16_t range_q8, int16_t angle_q8)
{
    float range = range_q8 / 256.0f;
    float angle = angle_q8 / 256.0f;
    float abs_angle = (angle >= 0) ? angle : -angle;

    if ((range < 1.0f) && (abs_angle < 30.0f)) {
        return CONFIG_CLUSTER_MIN_SAMPLES1;
    }

    if ((range >= 1.0f) && (abs_angle < 30.0f)) {
        return CONFIG_CLUSTER_MIN_SAMPLES2;
    }

    if ((range < 1.0f) && (abs_angle >= 30.0f)) {
        return CONFIG_CLUSTER_MIN_SAMPLES3;
    }

    return CONFIG_CLUSTER_MIN_SAMPLES4;
}

/* 邻居查找(优化角度计算) */
static int udsf_find_neighbors(const ClusterResultType *pts, int count, int idx, const ClusterContext *cctx, int *neighbors)
{
    int n = 0;
    int32_t eps_q16 = udsf_get_effective_eps(pts, idx, cctx);
    int32_t eps2_q16 = Q_MUL(eps_q16, eps_q16);

    /* 当前点坐标 */
    int32_t x0 = cctx->coords[idx][0];
    int32_t y0 = cctx->coords[idx][1];

    neighbors[n++] = idx;

    for (int j = 0; j < count; j++) {
        if (j == idx) {
            continue;
        }

        int32_t dx = cctx->coords[j][0] - x0;
        int32_t dy = cctx->coords[j][1] - y0;
        int32_t dist2 = Q_MUL(dx, dx) + Q_MUL(dy, dy);
        if (dist2 <= eps2_q16) {
            neighbors[n++] = j;
            if (n >= CONFIG_OBJECT_MAX) {
                break;
            }
        }
    }

    return n;
}

/* 聚类中心计算 */
static int udsf_calculate_cluster_center(const ClusterResultType *pts, int point_count, int cid, const ClusterContext *cctx, DBSCANResultType *out)
{
    int count = 0;
    int64_t sum_v = 0;
    int64_t sum_p = 0;
    uint64_t sum_a = 0;
    int64_t sum_w = 0;
    int64_t sum_x = 0;
    int64_t sum_y = 0;
    int64_t sum_snr = 0;

    for (int i = 0; i < point_count; i++) {
        if (cctx->labels[i] == cid) {
            int32_t w = cctx->weights[i];

            sum_w += w;
            sum_x += (int64_t)cctx->coords[i][0] * w;
            sum_y += (int64_t)cctx->coords[i][1] * w;

            sum_snr += (int64_t)(pts[i].snr) << 8;
            sum_v += (int64_t)(pts[i].velocity) << 8;
            sum_p += (int64_t)(pts[i].powerdb) << 8;
            sum_a += pts[i].amplitude;
            count++;
        }
    }

    if ((count == 0) || (sum_w <= 0)) {
        return -1;
    }

    /* 加权平均中心 */
    int32_t cx = (int32_t)(sum_x / sum_w);
    int32_t cy = (int32_t)(sum_y / sum_w);

    /* 转换回极坐标 */
    int32_t r_q16 = 0, a_deg_q16 = 0;
    udsf_xy_to_polar(cx, cy, &r_q16, &a_deg_q16);

    /* 确保角度在有效范围内 */
    a_deg_q16 = Q_CLAMP(a_deg_q16, ANGLE_MIN_DEG_Q16, ANGLE_MAX_DEG_Q16);

    int16_t r = (int16_t)(r_q16 >> 8);
    if (r <= 0) {
        return -1;
    }

    /* 转换为Q8输出格式 */
    out->range     = r;
    out->angle     = (int16_t)(a_deg_q16 >> 8);
    out->velocity  = (int16_t)((sum_v / count) >> 8);
    out->snr       = (int16_t)((sum_snr / count) >> 8);
    out->powerdb   = (int16_t)((sum_p / count) >> 8);
    out->amplitude = (uint32_t)(sum_a / count);
    out->size      = count;

    return 0;
}
#endif

/**
 * 函数名称: radar_dbscan
 * 功能描述: 对目标点云进行聚类处理
 * 输入参数: points      -- 输入目标点云
 *           point_count -- 输入目标点数量
 * 输出参数: dbscan_out  -- 聚类结果
 * 返回说明: 返回聚类数量
 * 其他说明: 无
 */
int radar_dbscan(const ClusterResultType *points, const int point_count, DBSCANResultType *dbscan_out)
{
#if defined(CONFIG_DBSCAN_ENABLE)
    if (!points || (point_count <= 0) || (dbscan_out == NULL)) {
        return 0;
    }

    /* 初始化查表 */
    udsf_init_tables();

    /* 限制点数 */
    int point_cnt = point_count;
    if (point_cnt > CONFIG_OBJECT_MAX) {
        point_cnt = CONFIG_OBJECT_MAX;
    }

    /* 初始化聚类上下文 */
    ClusterContext cctx;
    memset(&cctx, 0, sizeof(cctx));
    for (int i = 0; i < point_cnt; i++) {
        cctx.labels[i] = LABEL_UNVISITED;
    }

    /* 坐标转换 + 权重计算 + SNR范围统计 */
    cctx.snr_min = (int32_t)(1000 * Q_SCALE_FLOAT);  /* 大初始值 */
    cctx.snr_max = (int32_t)(-1000 * Q_SCALE_FLOAT);

    for (int i = 0; i < point_cnt; i++) {
        int32_t r_q16 = (int32_t)points[i].range << 8;
        int32_t a_q16 = (int32_t)points[i].angle << 8;

        /* 确保输入角度在有效范围内 */
        a_q16 = Q_CLAMP(a_q16, ANGLE_MIN_DEG_Q16, ANGLE_MAX_DEG_Q16);

        udsf_polar_to_xy(r_q16, a_q16, &cctx.coords[i][0], &cctx.coords[i][1]);
        cctx.weights[i] = snr_db_to_weight_q16(points[i].snr);

        int32_t snr_q16 = (int32_t)points[i].snr << 8;
        if (snr_q16 < cctx.snr_min) cctx.snr_min = snr_q16;
        if (snr_q16 > cctx.snr_max) cctx.snr_max = snr_q16;
    }

    /* DBSCAN主循环 */
    uint8_t current_cluster = 0;
    int seeds[CONFIG_OBJECT_MAX];
    int neighbors[CONFIG_OBJECT_MAX];

    for (int i = 0; i < point_cnt; i++) {
        if (cctx.labels[i] != LABEL_UNVISITED) {
            continue;
        }

        /* 查找邻居 */
        int min_samples = udsf_get_min_samples(points[i].range, points[i].angle);
        int n_cnt = udsf_find_neighbors(points, point_cnt, i, &cctx, neighbors);

        /* 标记为噪声 */
        if (n_cnt < min_samples) {
            cctx.labels[i] = LABEL_NOISE;
            continue;
        }

        /* 扩展新簇 */
        cctx.labels[i] = current_cluster;

        int seed_cnt = 0;
        for (int k = 0; k < n_cnt; k++) {
            seeds[seed_cnt++] = neighbors[k];
        }

        /* 扩展种子点 */
        for (int k = 0; k < seed_cnt; k++) {
            int idx = seeds[k];

            /* 噪声点加入当前簇 */
            if (cctx.labels[idx] == LABEL_NOISE) {
                cctx.labels[idx] = current_cluster;
            }

            /* 已处理过则跳过 */
            if (cctx.labels[idx] != LABEL_UNVISITED) {
                continue;
            }

            cctx.labels[idx] = current_cluster;

            /* 查找当前点的邻居 */
            int nn = udsf_find_neighbors(points, point_cnt, idx, &cctx, neighbors);
            if (nn >= min_samples) {
                /* 添加新邻居到种子列表 */
                for (int m = 0; m < nn; m++) {
                    int found = 0;
                    int nidx = neighbors[m];

                    for (int t = 0; t < seed_cnt; t++) {
                        if (seeds[t] == nidx) {
                            found = 1;
                            break;
                        }
                    }

                    if (!found && (seed_cnt < CONFIG_OBJECT_MAX)) {
                        seeds[seed_cnt++] = nidx;
                    }
                }
            }
        }

        current_cluster++;
        if (current_cluster >= CONFIG_OBJECT_MAX) {
            break;
        }
    }

    /* 输出聚类结果 */
    int dcount = 0;
    uint8_t max_cluster = (current_cluster > CONFIG_OBJECT_MAX) ? CONFIG_OBJECT_MAX : current_cluster;

    for (uint8_t cid = 0; cid < max_cluster; cid++) {
        /* 统计簇大小 */
        int cnt = 0;
        for (int i = 0; i < point_cnt; i++) {
            if (cctx.labels[i] == cid) {
                cnt++;
            }
        }

        if (cnt > 0) {
            if (udsf_calculate_cluster_center(points, point_cnt, cid, &cctx, &dbscan_out[dcount]) == 0) {
                dcount++;
            }
        }
    }

    return dcount;
#else
    return 0;
#endif
}
