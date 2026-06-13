#ifndef RADAR_STRUCT_INCLUDE
#define RADAR_STRUCT_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "bsp.h"
#include "radar_algo_config.h"
#include "cfg_radar_profile.h"

/* 阈值参数 */
typedef struct {
    uint16_t gesture_range_cm;          /* 手势识别最大距离 */
    uint16_t bright_screen_range_cm;    /* 亮屏识别最大距离 */
} ThresholdParamType;

/* 定义输出结果的定点结构体 */
typedef struct {
    int16_t  range;                     /* 距离(m)      (Q8格式: 物理值 = range / 256.0) */
    int16_t  angle;                     /* 角度(°)      (Q8格式: 物理值 = angle / 256.0) */
    int16_t  velocity;                  /* 速度(m/s)    (Q8格式: 物理值 = velocity / 256.0) */
    int16_t  snr;                       /* 信噪比(dB)   (Q8格式: 直接承接 CFAR 结果) */
    int16_t  powerdb;                   /* 幅度功率(dB) (Q8格式: 物理值 = powerdb / 256.0) */
    uint32_t amplitude;                 /* 幅度绝对值   (直接承接 CFAR 结果) (必须改为 uint32_t，防止 Q8 溢出) */
} ClusterResultType;

/* 定义定点检测结果结构体 */
typedef struct {
    int16_t  range_index;               /* 距离维粗糙索引(0-based) */
    int16_t  velocity_index;            /* 速度维粗糙索引(0-based) */
    int16_t  snr;                       /* 信噪比(dB整数值)  (Q8定点数：高8位整数，低8位小数。实际值 = range_fine/256.0)*/
    uint32_t noise;                     /* 噪声估计值        (Q8格式: 物理值 = noise / 256.0)*/
    uint32_t amplitude;                 /* 检测点的幅度      (Q8格式: 物理值 = amplitude / 256.0)*/
    int16_t  range_fine;                /* 距离维精细值      (Q8定点数：高8位整数，低8位小数。实际值 = range_fine/256.0) */
    int16_t  velocity_fine;             /* 速度维精细值      (Q8定点数：实际值 = velocity_fine/256.0) */
} CFARResultType;

/* 聚类结果数据类型 */
typedef struct {
    int16_t  range;                     /* 聚类中心距离(m) */
    int16_t  angle;                     /* 聚类中心角度(°) */
    int16_t  velocity;                  /* 聚类中心速度(m/s) */
    int16_t  snr;                       /* 聚类平均信噪比(dB) */
    int16_t  powerdb;                   /* 聚类平均幅度功率(dB) */
    uint32_t amplitude;                 /* 聚类平均幅度值 */
    int      size;                      /* 聚类包含的点数 */
} DBSCANResultType;

/* 跟踪结果数据类型 */
typedef struct {
    int16_t  range;                     /* 跟踪中心距离(m) */
    int16_t  angle;                     /* 跟踪中心角度(°) */
    int16_t  velocity;                  /* 跟踪中心速度(m/s) */
    int16_t  snr;                       /* 跟踪平均信噪比(dB) */
    int16_t  powerdb;                   /* 跟踪平均幅度功率(dB) */
    uint32_t amplitude;                 /* 跟踪平均幅度值 */
    int      size;                      /* 跟踪包含的点数 */
    uint32_t uuid;                      /* 跟踪ID */
} TrackerResultType;

#include "radar_dbf.h"
#include "radar_cfar.h"
#include "radar_dbscan.h"
#include "radar_tracker.h"

#if defined(__cplusplus)
}
#endif

#endif
