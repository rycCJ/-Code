#ifndef BSP_GPIO_INCLUDE
#define BSP_GPIO_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "main.h"

typedef enum {
    BSP_GIO1 = 0,
    BSP_GIO2 = 1,
    BSP_GIO3 = 2,
    BSP_UTX0 = 3,
    BSP_UTX2 = 4,
} gpio_enum_t;

/**
 * 函数名称: bsp_gpio_init
 * 功能描述: GPIO初始化
 * 输入参数: io -- 需要初始化的GPIO
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_gpio_init(gpio_enum_t io);

/**
 * 函数名称: bsp_gpio_toggle
 * 功能描述: GPIO翻转
 * 输入参数: io -- 需要翻转的GPIO
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_gpio_toggle(gpio_enum_t io);

/**
 * 函数名称: bsp_gpio_on
 * 功能描述: GPIO开启
 * 输入参数: io        -- 需要开启的GPIO
 *           on_or_off -- 开启或关闭(0:开启; 1:关闭)
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_gpio_state(gpio_enum_t io, uint8_t on_or_off);

#if defined(__cplusplus)
}
#endif

#endif
