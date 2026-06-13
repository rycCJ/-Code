#include "bsp.h"
#include "hal_clock.h"
#include "hal_dualtimer.h"
#include "spi_flash_drv.h"

#if !defined(CONFIG_SYSTICK_FREQ)
#define CONFIG_SYSTICK_FREQ         (1000UL)
#endif

/**
 * 函数名称: SystemClockConfig
 * 功能描述: 系统时钟配置
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
static void SystemClockConfig(void)
{
    /* 设置主频时钟 */
    clock_init();
    hal_setup_clk(CLK_SYS_104M_FLASH_104M_HZ);

    /* 定时器初始化 */
    hal_dualtimer_init();

    /* SysTick配置 */
    SysTick_Config(clk_mcu_get() / CONFIG_SYSTICK_FREQ);

    /* FLASH初始化 */
    spi_flash_init();
    spifls_set_line_mode(SPIFLS_LINE_QUAD);
}

/**
 * 函数名称: bsp_init
 * 功能描述: 板级支持包初始化
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_init(void)
{
    /* 系统时钟初始化 */
    SystemClockConfig();

    /* 中断优先级初始化 */
    NVIC_SetPriority(SysTick_IRQn, 5);
    NVIC_SetPriority(UART0_IRQn, 4);
    NVIC_SetPriority(UART1_IRQn, 4);
    NVIC_SetPriority(UART2_IRQn, 4);
    NVIC_SetPriority(DMA_IRQn, 4);
    NVIC_SetPriority(RADAR_IRQn, 3);        /* 雷达中断优先级 */
    NVIC_SetPriority(TIMER0_IRQn, 2);       /* 扫频开始前 */
    NVIC_SetPriority(TIMER1_IRQn, 1);       /* 扫频结束后 */
    NVIC_SetPriority(TIMER2_IRQn, 0);       /* 扫频开始前 */
}
