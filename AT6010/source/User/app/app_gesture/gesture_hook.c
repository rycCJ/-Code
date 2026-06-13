#include "protocol.h"

/* 亮屏信息 */
typedef struct {
    uint8_t          state;             /* 0x01: 靠近亮屏, 0x02: 远离熄屏 */
    DBSCANResultType point;             /* 目标点 */
} BrightScreenType;

static int s_trigger_count = 0;
static int s_release_count = 0;
static uint32_t s_last_target_tick = 0;
static BrightScreenType s_bright_screen_type;
static volatile uint32_t s_lastGesTick = 0;
static volatile uint8_t s_lastGesDir = GESTURE_DIR_UNK;

/**
 * 函数名称: radar_near_detect
 * 功能描述: 对聚类结果进行靠近亮屏检测
 * 输入参数: dcount     -- 聚类数量
 *           points     -- 聚类目标信息
 *           scr_rng_cm -- 靠近亮屏距离(cm)
 * 输出参数: result     -- 靠近检测目标，只取距离最近的一个
 * 返回说明: 成功返回0，失败返回-1
 */
static int udsf_detect_bright_screen(const int dcount, const DBSCANResultType *points, const uint16_t scr_rng_cm, BrightScreenType *result)
{
    if (!points || !result) {
        return -1;
    }

    uint8_t count = 0, count1 = 0;
    float threshold_range = scr_rng_cm / 100.0f;
    DBSCANResultType valid_points[CONFIG_OBJECT_MAX], invalid_points[CONFIG_OBJECT_MAX];

    uint32_t current_tick = bsp_ticks();
    if ((dcount == 0) && (s_last_target_tick != 0) && (bsp_ticks_diff(s_last_target_tick) > 2000U)) {
        s_trigger_count = 0;
        s_release_count = 0;
        memset(&s_bright_screen_type, 0x00, sizeof(s_bright_screen_type));
        return 0;
    }

    for (int i = 0; i < dcount; i++) {
        if ((points[i].range <= threshold_range) && (points[i].snr >= CONFIG_NEAR_MIN_SNR_DB)) {
            valid_points[count++] = points[i];
        } else {
            invalid_points[count1++] = points[i];
        }
    }

    if (count > 0) {
        uint8_t nearest_idx = 0;
        float min_range = valid_points[0].range;
        for (uint8_t i = 1; i < count; i++) {
            if (valid_points[i].range < min_range) {
                min_range = valid_points[i].range;
                nearest_idx = i;
            }
        }
        result->point = valid_points[nearest_idx];

        s_trigger_count++;
        s_release_count = 0;
        if (s_trigger_count >= CONFIG_NEAR_TRIGGER_FRAME_COUNT) {
            s_bright_screen_type.state = 0x01;
            s_bright_screen_type.point = valid_points[nearest_idx];
        }

        s_last_target_tick = current_tick;
    } else if (count1 > 0) {
        uint8_t nearest_idx = 0;
        float min_range = invalid_points[0].range;
        for (uint8_t i = 1; i < count1; i++) {
            if (invalid_points[i].range < min_range) {
                min_range = invalid_points[i].range;
                nearest_idx = i;
            }
        }
        result->point = invalid_points[nearest_idx];

        s_release_count++;
        s_trigger_count = 0;
        if (s_release_count >= CONFIG_NEAR_RELEASE_FRAME_COUNT) {
            s_bright_screen_type.state = 0x02;
            s_bright_screen_type.point = invalid_points[nearest_idx];
        }

        s_last_target_tick = current_tick;
    }

    if (dcount == 0) {
        *result = s_bright_screen_type;
    } else {
        result->state = s_bright_screen_type.state;
    }

    return 0;
}

/**
 * 函数名称: radar_algo_gesture_hook
 * 功能描述: 手势分类数据回调
 * 输入参数: classify -- -1: 右挥手手势(从左往右)；0: 无效手势；1: 左挥手手势(从右往左)
 * 输出参数: 无
 * 返回说明: 无
 */
void radar_algo_gesture_hook(const int classify)
{
    uint8_t direction = classify == -1 ? GESTURE_DIR_RIGHT : classify == 1 ? GESTURE_DIR_LEFT : GESTURE_DIR_UNK;
    if (direction != GESTURE_DIR_UNK) {
        if (bsp_ticks_diff(s_lastGesTick) < 500U) {
            if (direction == s_lastGesDir) {
                s_lastGesDir = direction;
                s_lastGesTick = bsp_ticks();
                return;
            }
        }

        #if defined(CONFIG_USART_PROTO_INFOHAND)
        husart()->send_ifsframe(CMD_GESTURE, &direction, 1);
        #endif

        s_lastGesDir = direction;
        s_lastGesTick = bsp_ticks();
    }
}

/**
 * 函数名称: radar_algo_bright_screen_hook
 * 功能描述: 亮屏/熄屏数据回调
 * 输入参数: count   -- 聚类后目标数
 *           points  -- 聚类目标点信息
 *           scr_rth -- 亮屏距离阈值(cm)
 * 输出参数: 无
 * 返回说明: 无
 */
void radar_algo_bright_screen_hook(const int count, const DBSCANResultType *points, const uint16_t scr_rth)
{
    BrightScreenType info;

    memset(&info, 0x00, sizeof(info));
    udsf_detect_bright_screen(count, points, scr_rth, &info);

#if defined(CONFIG_USART_PROTO_INFOHAND)
    if (info.state != 0x00) {
        uint8_t index = 0;
        uint8_t buffer[1+13*1] = {0};

        int8_t angle = (int8_t)(info.point.angle / 256.0f);
        uint16_t range = (uint16_t)((info.point.range / 256.0f) * 100);
        int16_t velocity = (int16_t)((info.point.velocity / 256.0f) * 100);
        int16_t snr = (int16_t)((info.point.snr / 256.0f) * 100);
        uint16_t powerdb = (uint16_t)((info.point.powerdb / 256.0f) * 100);
        uint32_t amplitude = (uint32_t)((info.point.amplitude / 256.0f) * 100);

        buffer[index++] = info.state;                       /* 0x01:靠近亮屏，0x02:远离熄屏 */
        buffer[index++] = angle;                            /* 1字节 - 角度(°) */
        buffer[index++] = range & 0xFF;                     /* 2字节 - 距离(cm) */
        buffer[index++] = (range >> 8) & 0xFF;
        buffer[index++] = velocity & 0xFF;                  /* 2字节 - 速度(cm/s) */
        buffer[index++] = (velocity >> 8) & 0xFF;
        buffer[index++] = snr & 0xFF;                       /* 2字节 - 信噪比(dB) */
        buffer[index++] = (snr >> 8) & 0xFF;
        buffer[index++] = powerdb & 0xFF;                   /* 2字节 - 功率(dB) */
        buffer[index++] = (powerdb >> 8) & 0xFF;
        buffer[index++] = amplitude & 0xFF;                 /* 4字节 - 幅值 */
        buffer[index++] = (amplitude >> 8) & 0xFF;
        buffer[index++] = (amplitude >> 16) & 0xFF;
        buffer[index++] = (amplitude >> 24) & 0xFF;

        husart()->send_ifsframe(CMD_BRIGHT_SCREEN, buffer, index);
    }
#endif
}

/**
 * 函数名称: radar_algo_dbscan_hook
 * 功能描述: 雷达算法输出聚类目标信息回调
 * 输入参数: count  -- 目标数
 *           points -- 目标信息结果
 * 输出参数: 无
 * 返回说明: 无
 */
void radar_algo_dbscan_hook(const int count, const DBSCANResultType *points)
{
#if defined(CONFIG_PRINT_DBSCAN)
    if ((count > 0) && (points != NULL)) {
        bsp_printf("================================= [dbscan] %-10d ==================================\n", bsp_ticks());
        for (int i = 0; i < count; ++i) {
            bsp_printf("[%02d] R:%6.2fm, A:%6.2f°, V:%6.2fm/s, SNR:%6.2fdB, PWR:%6.2fdB, AMP:%9.2f, C:%2d\n", i + 1,
                points[i].range / 256.0f, points[i].angle / 256.0f,
                points[i].velocity / 256.0f, points[i].snr / 256.0f,
                points[i].powerdb / 256.0f, points[i].amplitude / 256.0f, points[i].size);
        }
        bsp_printf("========================================================================================\n\n");
    }
#endif
}

/**
 * 函数名称: radar_algo_cluster_hook
 * 功能描述: 雷达算法输出点云目标信息回调
 * 输入参数: count   -- 目标数
 *           points  -- 目标信息结果
 * 输出参数: 无
 * 返回说明: 无
 */
void radar_algo_cluster_hook(const int count, const ClusterResultType *points)
{
#if defined(CONFIG_PRINT_CLUSTER)
    if ((count > 0) && (points != NULL)) {
        bsp_printf("================================= [cluster] %-10d =================================\n", bsp_ticks());
        for (int i = 0; i < count; ++i) {
            bsp_printf("[%02d] R:%6.2fm, A:%6.2f°, V:%6.2fm/s, SNR:%6.2fdB, PWR:%6.2fdB, AMP:%9.2f\n", i + 1,
                points[i].range / 256.0f,
                points[i].angle / 256.0f,
                points[i].velocity / 256.0f,
                points[i].snr / 256.0f,
                points[i].powerdb / 256.0f,
                points[i].amplitude / 256.0f
            );
        }
        bsp_printf("========================================================================================\n\n");
    }
#endif
}

/**
 * 函数名称: radar_algo_tracker_hook
 * 功能描述: 雷达算法输出跟踪目标信息回调
 * 输入参数: count   -- 目标数
 *           points  -- 目标信息结果
 * 输出参数: 无
 * 返回说明: 无
 */
void radar_algo_tracker_hook(const int count, const TrackerResultType *points)
{
#if defined(CONFIG_PRINT_TRACKER)
    if ((count > 0) && (points != NULL)) {
        bsp_printf("================================ [tracker] %-10d ==================================\n", bsp_ticks());
        for (int i = 0; i < count; ++i) {
            bsp_printf("[%02d] R:%6.2fm, A:%6.2f°, V:%6.2fm/s, SNR:%6.2fdB, PWR:%6.2fdB, AMP:%9.2f, UID:%d\n", i + 1,
                points[i].range / 256.0f,
                points[i].angle / 256.0f,
                points[i].velocity / 256.0f,
                points[i].snr / 256.0f,
                points[i].powerdb / 256.0f,
                points[i].amplitude / 256.0f,
                points[i].uuid);
        }
        bsp_printf("========================================================================================\n\n");
    }
#endif
}
