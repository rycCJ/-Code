#ifndef BSP_DBG_COM_USART_INCLUDE
#define BSP_DBG_COM_USART_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "main.h"

/* 日志级别 */
typedef enum {
    LOG_LEVEL_NONE    = 0,              /* 无日志 */
    LOG_LEVEL_ERROR   = 1,              /* 错误日志 */
    LOG_LEVEL_WARNING = 2,              /* 警告日志 */
    LOG_LEVEL_INFO    = 3,              /* 信息日志 */
    LOG_LEVEL_DEBUG   = 4,              /* 调试日志 */
    LOG_LEVEL_VERBOSE = 5               /* 详细日志 */
} log_level_t;

/* 第一参数: 接收数据缓存，第二参数: 接收数据字节数 */
typedef void (*usart_recv_callback_t)(const uint8_t *, const uint32_t);

#define __FILENAME__                    (strrchr(__FILE__, '/') ? strrchr(__FILE__, '/') + 1 : (strrchr(__FILE__, '\\') ? strrchr(__FILE__, '\\') + 1 : __FILE__))

#define pr_info(format, ...)            bsp_log_outout(LOG_LEVEL_INFO, __FILENAME__, __LINE__, format, ##__VA_ARGS__)
#define pr_debug(format, ...)           bsp_log_outout(LOG_LEVEL_DEBUG, __FILENAME__, __LINE__, format, ##__VA_ARGS__)
#define pr_error(format, ...)           bsp_log_outout(LOG_LEVEL_ERROR, __FILENAME__, __LINE__, format, ##__VA_ARGS__)
#define pr_warning(format, ...)         bsp_log_outout(LOG_LEVEL_WARNING, __FILENAME__, __LINE__, format, ##__VA_ARGS__)
#define pr_verbose(format, ...)         bsp_log_outout(LOG_LEVEL_VERBOSE, __FILENAME__, __LINE__, format, ##__VA_ARGS__)
#define bsp_printf(format, ...)         bsp_log_raw(LOG_LEVEL_INFO, format, ##__VA_ARGS__)

/**
 * 方法名称: bsp_comm_init
 * 功能描述: 通信串口初始化
 * 输入参数: tx_as_tx -- 是否将串口发送引脚初始化为串口发送引脚(0:其他地方可以复用该引脚为其他用途，非0:复用为串口发送功能)
 *           baudrate -- 通讯波特率
 *           callback -- 通信串口接收完成回调(不要在回调中做耗时操作)
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_comm_init(const uint8_t tx_as_tx, const uint32_t baudrate, usart_recv_callback_t callback);

/**
 * 方法名称: bsp_debug_init
 * 功能描述: 调试串口初始化
 * 输入参数: tx_as_tx -- 是否将串口发送引脚初始化为串口发送引脚(0:其他地方可以复用该引脚为其他用途，非0:复用为串口发送功能)
 *           baudrate -- 通讯波特率
 *           callback -- 调试串口接收完成回调(不要在回调中做耗时操作)
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_debug_init(const uint8_t tx_as_tx, const uint32_t baudrate, usart_recv_callback_t callback);

/**
 * 函数名称: bsp_comm_frame
 * 功能描述: 通信USART模块发送数据帧
 * 输入参数: frame -- 数据帧缓冲区指针
 *           bytes -- 数据帧字节数
 * 输出参数: 无
 * 返回说明: 成功返回发送字节数，否则返回0
 * 其他说明: 无
 */
int bsp_comm_frame(const void *frame, const uint32_t bytes);

/**
 * 函数名称: bsp_debug_frame
 * 功能描述: 调试USART模块发送数据帧
 * 输入参数: frame -- 数据帧缓冲区指针
 *           bytes -- 数据帧字节数
 * 输出参数: 无
 * 返回说明: 成功返回发送字节数，否则返回0
 * 其他说明: 无
 */
int bsp_debug_frame(const void *frame, const uint32_t bytes);

/**
 * 方法名称: bsp_log_set_level
 * 功能描述: 设置日志级别
 * 输入参数: level -- 日志级别
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_log_set_level(log_level_t level);

/**
 * 方法名称: bsp_log_raw
 * 功能描述: 日志输出原始函数
 * 输入参数: level  -- 日志级别
 *           format -- 格式化字符串
 *           ...    -- 参数列表
 * 输出参数: 无
 * 返回说明: 成功返回发送字节数，失败返回0
 * 其他说明: 无
 */
int bsp_log_raw(log_level_t level, const char *format, ...);

/**
 * 方法名称: log_outout
 * 功能描述: 日志输出核心函数
 * 输入参数: level  -- 日志级别
 *           file   -- 文件名
 *           line   -- 行号
 *           format -- 格式化字符串
 *           ...    -- 参数列表
 * 输出参数: 无
 * 返回说明: 成功返回发送字节数，失败返回0
 * 其他说明: 无
 */
int bsp_log_outout(log_level_t level, const char *file, const int line, const char *format, ...);

/**
 * 函数名称: bsp_check_usart_baudrate
 * 功能描述: 检查波特率是否合法
 * 输入参数: num -- 波特率枚举号
 * 输出参数: 无
 * 返回说明: 成功返回true，否则返回false
 * 其他说明: 无
 */
bool bsp_check_usart_baudrate(const uint8_t num);

/**
 * 函数名称: bsp_usart_baudrate
 * 功能描述: 根据枚举号获取通信波特率
 * 输入参数: num -- 波特率枚举号
 * 输出参数: 无
 * 返回说明: 获取枚举号对应的通信波特率
 * 其他说明: 无
 */
const uint32_t bsp_usart_baudrate(const uint8_t num);

/**
 * 函数名称: bsp_usart_enum_by_baudrate
 * 功能描述: 根据通信波特率获取枚举号
 * 输入参数: baudrate -- 通信波特率
 * 输出参数: 无
 * 返回说明: 根据通信波特率获取枚举号
 * 其他说明: 无
 */
const uint8_t bsp_usart_enum(const uint32_t baudrate);

#if defined(__cplusplus)
}
#endif

#endif
