#ifndef BSP_CPU_INCLUDE
#define BSP_CPU_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "main.h"

/**
 * 函数名称: bsp_reboot
 * 功能描述: 系统复位
 * 输入参数: nms -- 等待毫秒数(0则不延时等待)
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_reboot(const uint32_t nms);

/**
 * 函数名称: bsp_delay_us
 * 功能描述: 微秒级延时函数
 * 输入参数: nus -- 延时微秒数
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_delay_us(uint32_t nus);

/**
 * 函数名称: bsp_delay_ms
 * 功能描述: 毫秒级延时函数
 * 输入参数: nms -- 延时毫秒数
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_delay_ms(uint32_t nms);

/**
 * 函数名称: bsp_cpu_serial
 * 功能描述: 获取CPU序列码
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 成功CPU序列码，否则返回NULL
 * 其他说明: 无
 */
const char *bsp_cpu_serial(void);

#if defined(__cplusplus)
}
#endif

#endif
