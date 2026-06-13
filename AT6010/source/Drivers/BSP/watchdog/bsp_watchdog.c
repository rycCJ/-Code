#include "wtd.h"
#include "bsp_watchdog.h"

/* 看门狗是否已初始化 */
static uint8_t s_wdt_inited = 0;

/* 看门狗超时时间(ms) */
static uint32_t s_wdt_timeout_ms = 1000U;

/**
 * 函数名称: bsp_watchdog_feed
 * 功能描述: 看门狗喂狗
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_watchdog_feed(void)
{
    if (s_wdt_inited != 0) {
        wtd_feed(s_wdt_timeout_ms);
    }
}

/**
 * 函数名称: bsp_watchdog_init
 * 功能描述: 看门狗初始化
 * 输入参数: timeoutSec -- 看门狗超时时间(秒，最大32秒)
 * 输出参数: 无
 * 返回说明: 成功返回0，失败返回-1
 * 其他说明: 无
 */
int bsp_watchdog_init(const uint8_t timeoutSec)
{
    if (s_wdt_inited == 0) {
        const uint8_t timeout = timeoutSec <= 0 ? 1 : timeoutSec >= 32 ? 32 : timeoutSec;

        s_wdt_timeout_ms = timeout * 1000u;
        wtd_init(s_wdt_timeout_ms);
        wtd_enable();
        s_wdt_inited = 1;
        return 0;
    }

    return -1;
}
