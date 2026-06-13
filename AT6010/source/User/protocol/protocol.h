#ifndef PROTOCOL_INCLUDE
#define PROTOCOL_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include <stdint.h>
#include <string.h>
#include "bsp_usart.h"

#define IFPROTO_FRAME_HEAD              (0x55AA55BBU)       /* 帧头 */
#define IFPROTO_FRAME_TAIL              (0x55CC55DDU)       /* 帧尾 */
#define IFPROTO_PACKED_SIZE             (4+1+1+1+1+4+4)     /* 除数据域后的包字节数 */

/* 手势方向 */
typedef enum {
    GESTURE_DIR_UNK   = 0x00,           /* 未知手势 */
    GESTURE_DIR_LEFT  = 0x01,           /* 向左手势 */
    GESTURE_DIR_RIGHT = 0x02,           /* 向右手势 */
    GESTURE_DIR_UP    = 0x03,           /* 向上手势 */
    GESTURE_DIR_DOWN  = 0x04,           /* 向下手势 */
    GESTURE_DIR_FRONT = 0x05,           /* 向前手势 */
    GESTURE_DIR_REAR  = 0x06,           /* 向后手势 */
} GestureDirection;

/* 雷达类型 */
typedef enum {
    RADAR_BAND_24GHz = 0x00,            /* 24GHz */
    RADAR_BAND_60GHz = 0x01,            /* 60GHz */
} RadarBandType;

/* 雷达芯片厂家 */
typedef enum {
    CHIP_VENDOR_SKYRELAY = 0x00,        /* 斯凯瑞利 */
    CHIP_VENDOR_AIRTOUCH = 0x01,        /* 隔空科技 */
} RadarChipVendor;

/* 通信指令码 */
typedef enum {
    CMD_RAWADC           = 0x00,        /* 原始ADC数据 */
    CMD_1DFFT            = 0x01,        /* 1DFFT数据 */
    CMD_2DFFT            = 0x02,        /* 2DFFT数据 */
    CMD_CLUSTER          = 0x03,        /* 点云数据 */
    CMD_TRACKER          = 0x04,        /* 跟踪数据 */
    CMD_RMD              = 0x05,        /* RDM数据 */
    CMD_DBSCAN           = 0x06,        /* 聚类数据 */
    CMD_GESTURE          = 0x07,        /* 手势数据 */
    CMD_GESTURE_RANGE_RS = 0x08,        /* 手势距离设置 */
    CMD_COMM_BAUD_RS     = 0x09,        /* 通信串口波特率设置 */
    CMD_DBG_BAUD_RS      = 0x0A,        /* 调试串口波特率设置 */
    CMD_DBG_LEVEL_RS     = 0x0B,        /* 调试串口日志级别设置 */
    CMD_PARAM_RS         = 0x0C,        /* 查询所有用户参数 */
    CMD_CAPTURE_TYPE_RS  = 0x0D,        /* 设置采数传输数据类型(0:正常算法逻辑；1:传输原始16位ADC；2:传输1DFFT数据；3:传输2DFFT数据) */
    CMD_GAIN_QUERY_RS    = 0x0E,        /* 查询隔空24G毫米波雷达增益参数 */
    CMD_GAIN_SETUP_RS    = 0x0F,        /* 设置隔空24G毫米波雷达增益参数 */
    CMD_UTX_AS_TXPIN     = 0x10,        /* 设置调试串口发送引脚为调试串口发送引脚或复用为普通GPIO */
    CMD_VERSION_RS       = 0x11,        /* 应用版本号 */
    CMD_BRIGHT_SCREEN    = 0x12,        /* 亮屏数据 */
    CMD_BRI_SCR_RS       = 0x13,        /* 亮屏距离设置 */
} CommandType;

/* 函数指针类型定义 */
typedef int (*normal_frame_t)(const void *frame, const uint32_t bytes);
typedef int (*ifproto_bframe_t)(const uint8_t cmd, const void *frame, const uint32_t bytes);
typedef int (*ifproto_sframe_t)(const uint8_t cmd, const uint8_t *frame, const uint8_t bytes);

/* 协议结构体 */
struct husart_ops {
    normal_frame_t   send_frame;        /* 发送普通帧 */
    ifproto_sframe_t send_ifsframe;     /* 发送丰海协议小数据帧 */
    ifproto_bframe_t send_ifbframe;     /* 发送丰海协议大数据帧 */
};

/**
 * 函数名称: husart
 * 功能描述: 获取串口协议句柄
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 返回串口协议句柄
 * 其他说明: 无
 */
const struct husart_ops *husart(void);

#if defined(__cplusplus)
}
#endif

#endif