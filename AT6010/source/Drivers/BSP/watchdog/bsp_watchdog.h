#ifndef BSP_WATCHDOG_INCLUDE
#define BSP_WATCHDOG_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "main.h"

/**
 * 函数名称: bsp_watchdog_feed
 * 功能描述: 看门狗喂狗
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_watchdog_feed(void);

/**
 * 函数名称: bsp_watchdog_init
 * 功能描述: 看门狗初始化
 * 输入参数: timeoutSec -- 看门狗超时时间(秒，最大32秒)
 * 输出参数: 无
 * 返回说明: 成功返回0，失败返回-1
 * 其他说明: 无
 */
int bsp_watchdog_init(const uint8_t timeoutSec);

#if defined(__cplusplus)
}
#endif

#endif
