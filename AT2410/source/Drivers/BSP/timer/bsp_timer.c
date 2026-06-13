#include "hal_timer.h"
#include "bsp_timer.h"

#if !defined(CONFIG_SYSTICK_FREQ)
#define CONFIG_SYSTICK_FREQ         (1000UL)
#endif

#define HARD_TIMER_ID3              (TIMER_ID_3)

static uint8_t s_timer_state[1] = {0};
static volatile uint32_t s_timticks = 0UL;

/* 系统嘀嗒定时器中断 */
SRAM_SECTION void SysTick_Handler(void)
{
    s_timticks++;
}

/**
 * 函数名称: bsp_ticks
 * 功能描述: 获取定时器滴答数
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 定时器滴答数
 * 其他说明: 无
 */
SRAM_SECTION const uint32_t bsp_ticks(void)
{
    uint32_t ticks = s_timticks;
    return ticks;
}

/**
 * 函数名称: bsp_ticks_diff
 * 功能描述: 获取当前与上一个tick差
 * 输入参数: prev_tick -- 前一个tick值
 * 输出参数: 无
 * 返回说明: tick差(ms)
 * 其他说明: 无
 */
const SRAM_SECTION uint32_t bsp_ticks_diff(const uint32_t prev_tick)
{
    uint32_t tickc = bsp_ticks();
    return (tickc > prev_tick ? tickc - prev_tick : prev_tick - tickc) / (CONFIG_SYSTICK_FREQ / 1000UL);
}

/**
 * 函数名称: bsp_time_cast
 * 功能描述: 计算两个tick之间的差
 * 输入参数: tick1 -- 第一个tick值
 *           tick2 -- 第二个tick值
 * 输出参数: 无
 * 返回说明: 两个tick之间的差(ms)
 * 其他说明: 无
 */
const SRAM_SECTION uint32_t bsp_time_cast(const uint32_t tick1, const uint32_t tick2)
{
    return (tick1 > tick2 ? tick1 - tick2 : tick2 - tick1) / (CONFIG_SYSTICK_FREQ / 1000UL);
}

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
int bsp_timer_init(uint8_t tid, const uint32_t period, timer_callback_t callback)
{
    int ret = -1;
    timer_cfg_t timer_cfg;
    uint32_t periods = period == 0 ? 1U : period;

    if ((tid == BSP_TIM3) && (s_timer_state[0] == 0)) {
        ret = 0;
        s_timer_state[0] = 1;

        hal_timer_deinit(HARD_TIMER_ID3);
        timer_cfg.irq_en = 1U;
        timer_cfg.source = TIMER_SOURCE_SYSTEM_DIV_64;
        hal_timer_init(HARD_TIMER_ID3, &timer_cfg);
        hal_timer_set(HARD_TIMER_ID3, periods * 1000U, callback);
    }

    return ret;
}

/**
 * 函数名称: bsp_timer_stop
 * 功能描述: 定时器停止
 * 输入参数: tid -- 定时器ID
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_timer_stop(uint8_t tid)
{
    int ret = -1;

    if ((tid == BSP_TIM3) && (s_timer_state[0] == 1)) {
        ret = 0;
        hal_timer_stop(HARD_TIMER_ID3);
    }

    return ret;
}

/**
 * 函数名称: bsp_timer_start
 * 功能描述: 定时器启动
 * 输入参数: tid -- 定时器ID
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_timer_start(uint8_t tid)
{
    int ret = -1;

    if ((tid == BSP_TIM3) && (s_timer_state[0] == 1)) {
        ret = 0;
        hal_timer_start(HARD_TIMER_ID3);
    }

    return ret;
}

/* 定时器3中断服务函数 */
void TIMER3_Handler(void)
{
    timer_isr(TIMER_ID_3);
}
