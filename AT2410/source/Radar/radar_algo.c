#include "radar_svm.h"
#include "radar_algo.h"

#include "radar_hook.c"
#include "fftwin/fftwin.c"
#include "capture/capture.c"
#include "preproc/preproc.c"

static volatile bool sRadarFrameReady = false;
static volatile uint8_t sDataType = DTYPE_ALGO;
static const radar_probe_info_t *sRadarInfo = NULL;
static ThresholdParamType algoThrParam = {
    .gesture_range_cm       = 15,
    .bright_screen_range_cm = 100,
};

/**
 * 功能描述: 雷达各阶段数据帧回调方法
 * 输入参数: ctype -- 当前采集数据类型(DTYPE_ALGO、DTYPE_RDATA、DTYPE_1DFFT、DTYPE_2DFFT)
 *           dtype -- 当前数据帧类型(DTYPE_RDATA、DTYPE_1DFFT、DTYPE_2DFFT)
 *           buff  -- 当前数据帧数据缓存地址(radar_ifadc_type_t、radar_fft_type_t)
 *           bytes -- 当前数据帧字节数
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
static void radar_frame_callback(const uint8_t ctype, const uint8_t dtype, void *buff, const uint32_t bytes)
{
    /* 短暂干预数据帧(勿耗时处理) */
    if (ctype == DTYPE_ALGO) {
        if (dtype == DTYPE_RDATA) {
            preproc_rdata_frame(buff);
        } else if (dtype == DTYPE_1DFFT) {
            preproc_1dfft_frame(buff);
        } else if (dtype == DTYPE_2DFFT) {
            preproc_2dfft_frame(buff);
        }
    }

    bool cond1 = (buff != NULL) && (bytes > 0);
    bool cond2 = (ctype != DTYPE_ALGO) ? (ctype == dtype) : (dtype == sRadarInfo->atype);
    if (cond1 && cond2 && !sRadarFrameReady) {
        memcpy(sRadarInfo->radar_frame, buff, bytes);
        sDataType = dtype;
        sRadarFrameReady = true;
    }
}

/**
 * 函数名称: radar_setup_thres
 * 功能描述: 设置业务算法阈值
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 返回指向设置业务算法阈值结构体
 */
ThresholdParamType *radar_setup_thres(void)
{
    return (ThresholdParamType *)&algoThrParam;
}

/**
 * 函数名称: radar_algorithm_probe
 * 功能描述: 雷达算法注册
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 */
void radar_algorithm_probe(void)
{
    const radar_probe_param_t param = {
        .uctl         = 0,                     /* 是否由用户控制下一流程(ADC->FF1DF->FFT2D)，仅支持0 */
        .atype        = DTYPE_2DFFT,           /* 算法数据做起类型(DTYPE_RDATA、DTYPE_1DFFT、DTYPE_2DFFT) */
        .fft1d_win    = fft1d_win_array,       /* FFT1D窗数据地址(不使用则设置NULL) */
        .fft2d_win    = fft2d_win_array,       /* FFT2D窗数据地址(不使用则设置NULL) */
        .fft1d_winsiz = FFT1D_WIN_LENGTH,      /* FFT1D窗数据个数(与采样点数相同) */
        .fft2d_winsiz = FFT2D_WIN_LENGTH,      /* FFT2D窗数据个数(与chirp数相同) */
    };

    sRadarFrameReady = false;
    if (radar_frame_probe(&param, radar_frame_callback) == 0) {
        sRadarInfo = radar_frame_probe_info();
        pr_info("radar probe ants: %d, points: %u, chirps: %u, ctype: %d, bd: %u MHz", sRadarInfo->rxants, sRadarInfo->points, sRadarInfo->chirps, sRadarInfo->ctype, sRadarInfo->bandwidth);
    } else {
        pr_error("radar probe failed");
    }
}

/**
 * 函数名称: radar_algorithm_manager
 * 功能描述: 雷达算法管理(已经在循环中调用了，这里不可死循环)
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 */
void radar_algorithm_manager(void)
{
    if (sRadarFrameReady) {
        uint32_t ts = 0UL, te = 0UL;

        if (sRadarInfo->ctype != DTYPE_ALGO) {
            /* 采集数据 */
            ts = bsp_ticks();
            udsf_xfer_capture_radar_frame(sRadarInfo->proto, (const void *)sRadarInfo->radar_frame, sRadarInfo);
            te = bsp_ticks();

            // pr_info("xfer frame: %u ms, ctype: %d, atype: %d, bd: %u MHz", bsp_time_cast(te, ts), sRadarInfo->ctype, sRadarInfo->atype, sRadarInfo->bandwidth);
        } else {
            /* 算法逻辑 */
            if (sRadarInfo->atype == DTYPE_2DFFT) {
                uint8_t recalc_amp = 1;
                DBSCANResultType targets_dbscan[CONFIG_OBJECT_MAX] = {0};
                ClusterResultType targets_bright[CONFIG_OBJECT_MAX] = {0};
                ClusterResultType targets_gesture[CONFIG_OBJECT_MAX] = {0};
                CFARResultType cfar_result_bright[CONFIG_OBJECT_MAX] = {0};
                TrackerResultType targets_tracker[CONFIG_OBJECT_MAX] = {0};
                CFARResultType cfar_result_gesture[CONFIG_OBJECT_MAX] = {0};
                int dcount_gesture = 0, dcount_bright = 0, dcount_dbscan = 0, dcount_tracker = 0, res = -1;

                #if defined(CONFIG_BRIGHTNESS_ENABLE)
                /* 1.CFAR(亮屏) */
                ts = bsp_ticks();
                dcount_bright = radar_execute_cfar(recalc_amp, CFAR_LADDER, sRadarInfo->radar_frame, cfar_result_bright);
                recalc_amp = 0;
                te = bsp_ticks();
                #if defined(CONFIG_PRINT_ALGO_CAST)
                pr_info("radar_cfar_bright cast     : %ums", bsp_time_cast(te, ts));
                #endif
                #endif

                /* 1.CFAR(手势) */
                ts = bsp_ticks();
                dcount_gesture = radar_execute_cfar(recalc_amp, CFAR_CLASSIFY, sRadarInfo->radar_frame, cfar_result_gesture);
                recalc_amp = 0;
                te = bsp_ticks();
                #if defined(CONFIG_PRINT_ALGO_CAST)
                pr_info("radar_execute_cfar cast    : %ums", bsp_time_cast(te, ts));
                #endif

                #if defined(CONFIG_BRIGHTNESS_ENABLE)
                /* 2.测角(亮屏) */
                ts = bsp_ticks();
                dcount_bright = radar_dbf_estimation(sRadarInfo->radar_frame, cfar_result_bright, dcount_bright, targets_bright);
                te = bsp_ticks();
                #if defined(CONFIG_PRINT_ALGO_CAST)
                pr_info("radar_dbf_bright cast      : %ums", bsp_time_cast(te, ts));
                #endif
                #endif

                /* 2.测角(手势) */
                ts = bsp_ticks();
                dcount_gesture = radar_dbf_estimation(sRadarInfo->radar_frame, cfar_result_gesture, dcount_gesture, targets_gesture);
                te = bsp_ticks();
                #if defined(CONFIG_PRINT_ALGO_CAST)
                pr_info("radar_dbf_estimation cast  : %ums", bsp_time_cast(te, ts));
                #endif

                /* 3.点云输出 */
                #if defined(CONFIG_BRIGHTNESS_ENABLE)
                radar_algo_cluster_hook(dcount_bright, targets_bright);
                #else
                radar_algo_cluster_hook(dcount_gesture, targets_gesture);
                #endif

                /* 4.手势分类 */
                #if defined(CONFIG_GESTURE_ENABLE)
                int retcode = 0, classify = 0;

                ts = bsp_ticks();
                retcode = radar_gesture_classify(dcount_gesture, targets_gesture, algoThrParam.gesture_range_cm, &classify);
                te = bsp_ticks();
                #if defined(CONFIG_PRINT_ALGO_CAST)
                pr_info("radar_gesture_classify cast: %ums", bsp_time_cast(te, ts));
                #endif

                if (retcode == 0) {
                    radar_algo_gesture_hook(classify);
                }
                #endif

                /* 5.点云聚类 */
                ts = bsp_ticks();
                dcount_dbscan = radar_dbscan(targets_bright, dcount_bright, targets_dbscan);
                te = bsp_ticks();
                #if defined(CONFIG_PRINT_ALGO_CAST)
                pr_info("radar_dbscan cast          : %ums", bsp_time_cast(te, ts));
                #endif

                /* 6.聚类输出 */
                radar_algo_dbscan_hook(dcount_dbscan, targets_dbscan);

                #if defined(CONFIG_BRIGHTNESS_ENABLE)
                /* 亮/熄屏结果输出 */
                radar_algo_bright_screen_hook(dcount_dbscan, targets_dbscan, algoThrParam.bright_screen_range_cm);
                #endif

//                /* 7.目标跟踪 */
//                ts = bsp_ticks();
//                dcount_tracker = radar_tracker(targets_dbscan, dcount_dbscan, targets_tracker);
//                te = bsp_ticks();
//                #if defined(CONFIG_PRINT_ALGO_CAST)
//                pr_info("radar_tracker cast         : %ums\n", bsp_time_cast(te, ts));
//                #endif

//                /* 8.跟踪输出 */
//                radar_algo_tracker_hook(dcount_tracker, targets_tracker);
            }
        }

        /* 开启RF电源 */
        if (sRadarInfo->lpwctl == LPW_CTRL_FRAMEI) {
            radar_power_open();
        }

        /* 下帧准备 */
        sRadarFrameReady = false;
    }
}
