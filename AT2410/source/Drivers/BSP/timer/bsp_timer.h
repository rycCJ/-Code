#ifndef BSP_TIMER_INCLUDE
#define BSP_TIMER_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "main.h"
#include "timer.h"

/* 定时器枚举 */
#define BSP_TIM3        (3)

typedef void (*timer_callback_t)(timer_id_t tid);

/**
 * 函数名称: bsp_ticks
 * 功能描述: 获取定时器滴答数
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 定时器滴答数
 * 其他说明: 无
 */
const uint32_t bsp_ticks(void);

/**
 * 函数名称: bsp_ticks_diff
 * 功能描述: 获取当前与上一个tick差
 * 输入参数: prev_tick -- 前一个tick值
 * 输出参数: 无
 * 返回说明: tick差(ms)
 * 其他说明: 无
 */
const uint32_t bsp_ticks_diff(const uint32_t prev_tick);

/**
 * 函数名称: bsp_time_cast
 * 功能描述: 计算两个tick之间的差
 * 输入参数: tick1 -- 第一个tick值
 *           tick2 -- 第二个tick值
 * 输出参数: 无
 * 返回说明: 两个tick之间的差(ms)
 * 其他说明: 无
 */
const uint32_t bsp_time_cast(const uint32_t tick1, const uint32_t tick2);

/**
 * 函数名称: bsp_timer_init
 * 功能描述: 定时器初始化
 * 输入参数: tid      -- 定时器ID
 *           period   -- 定时周期(ms)
 *           callback -- 定时器周期到回调方法
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_timer_init(uint8_t tid, const uint32_t period, timer_callback_t callback);

/**
 * 函数名称: bsp_timer_stop
 * 功能描述: 定时器停止
 * 输入参数: tid -- 定时器ID
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_timer_stop(uint8_t tid);

/**
 * 函数名称: bsp_timer_start
 * 功能描述: 定时器启动
 * 输入参数: tid -- 定时器ID
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_timer_start(uint8_t tid);

#if defined(__cplusplus)
}
#endif

#endif
