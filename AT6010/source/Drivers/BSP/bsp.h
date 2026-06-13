#ifndef BSP_INCLUDE
#define BSP_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "clock.h"

#include "bsp_cpu.h"
#include "bsp_fmc.h"
#include "bsp_gpio.h"
#include "bsp_radar.h"
#include "bsp_timer.h"
#include "bsp_usart.h"
#include "bsp_watchdog.h"

/**
 * 函数名称: bsp_init
 * 功能描述: 板级支持包初始化
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_init(void);

#if defined(__cplusplus)
}
#endif

#endif
