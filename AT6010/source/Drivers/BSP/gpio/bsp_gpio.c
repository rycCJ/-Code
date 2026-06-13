#include "gpio.h"
#include "clock.h"
#include "bsp_gpio.h"

/*************************************************/
#define GIO1_GPIO_PIN       GPIO_AON_0
#define GIO1_GPIO_AF        GPIO_AON0_AF0_PWM0

#define GIO2_GPIO_PIN       GPIO_AON_1
#define GIO2_GPIO_AF        GPIO_AON1_AF0_PWM1

#define GIO3_GPIO_PIN       GPIO_AON_2
#define GIO3_GPIO_AF        GPIO_AON2_AF0_PWM2

#define UTX0_GPIO_PIN       GPIO_MCU_6
#define UTX0_GPIO_AF        GPIO_MCU6_AF2_PWM0

#define UTX2_GPIO_PIN       GPIO_AON_5
#define UTX2_GPIO_AF        GPIO_AON5_AF3_PWM3
/*************************************************/

static uint8_t io_state[5] = {0u, 0u, 0u, 0u, 0u};
static uint8_t io_initok[5] = {0u, 0u, 0u, 0u, 0u};

/**
 * 函数名称: bsp_gpio_init
 * 功能描述: GPIO初始化
 * 输入参数: io -- 需要初始化的GPIO
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_gpio_init(gpio_enum_t io)
{
    gpio_cfg_t gpioCfg = {0U};
    gpioCfg.pull = GPIO_PULL_DOWN;
    gpioCfg.mode = GPIO_MODE_OUTPUT;

    sys_clk_enable_gpio();

    if ((io == BSP_GIO1) && (io_initok[0] == 0u)) {
        gpioCfg.af = GIO1_GPIO_AF;
        gpio_init(GIO1_GPIO_PIN, &gpioCfg);

        io_initok[0] = 1u;
        bsp_gpio_state(BSP_GIO1, 0u);
    } else if ((io == BSP_GIO2) && (io_initok[1] == 0u)) {
        gpioCfg.af = GIO2_GPIO_AF;
        gpio_init(GIO2_GPIO_PIN, &gpioCfg);

        io_initok[1] = 1u;
        bsp_gpio_state(BSP_GIO2, 0u);
    } else if ((io == BSP_GIO3) && (io_initok[2] == 0u)) {
        gpioCfg.af = GIO3_GPIO_AF;
        gpio_init(GIO3_GPIO_PIN, &gpioCfg);

        io_initok[2] = 1u;
        bsp_gpio_state(BSP_GIO3, 0u);
    } else if ((io == BSP_UTX0) && (io_initok[3] == 0u)) {
        gpioCfg.af = UTX0_GPIO_AF;
        gpio_init(UTX0_GPIO_PIN, &gpioCfg);

        io_initok[3] = 1u;
        bsp_gpio_state(BSP_UTX0, 0u);
    } else if ((io == BSP_UTX2) && (io_initok[4] == 0u)) {
        gpioCfg.af = UTX2_GPIO_AF;
        gpio_init(UTX2_GPIO_PIN, &gpioCfg);

        io_initok[4] = 1u;
        bsp_gpio_state(BSP_UTX2, 0u);
    }
}

/**
 * 函数名称: bsp_gpio_toggle
 * 功能描述: GPIO翻转
 * 输入参数: io -- 需要翻转的GPIO
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_gpio_toggle(gpio_enum_t io)
{
    if ((io == BSP_GIO1) && (io_initok[0] == 1u)) {
        io_state[0] = 1u - io_state[0];
        gpio_set_value(GIO1_GPIO_PIN, io_state[0]);
    } else if ((io == BSP_GIO2) && (io_initok[1] == 1u)) {
        io_state[1] = 1u - io_state[1];
        gpio_set_value(GIO2_GPIO_PIN, io_state[1]);
    } else if ((io == BSP_GIO3) && (io_initok[2] == 1u)) {
        io_state[2] = 1u - io_state[2];
        gpio_set_value(GIO3_GPIO_PIN, io_state[2]);
    } else if ((io == BSP_UTX0) && (io_initok[3] == 1u)) {
        io_state[3] = 1u - io_state[3];
        gpio_set_value(UTX0_GPIO_PIN, io_state[3]);
    } else if ((io == BSP_UTX2) && (io_initok[4] == 1u)) {
        io_state[4] = 1u - io_state[4];
        gpio_set_value(UTX2_GPIO_PIN, io_state[4]);
    }
}

/**
 * 函数名称: bsp_gpio_on
 * 功能描述: GPIO开启
 * 输入参数: io        -- 需要开启的GPIO
 *           on_or_off -- 开启或关闭(0:开启; 1:关闭)
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_gpio_state(gpio_enum_t io, uint8_t on_or_off)
{
    if ((io == BSP_GIO1) && (io_initok[0] == 1u)) {
        io_state[0] = on_or_off != 0u ? 1u : 0u;
        gpio_set_value(GIO1_GPIO_PIN, io_state[0]);
    } else if ((io == BSP_GIO2) && (io_initok[1] == 1u)) {
        io_state[1] = on_or_off != 0u ? 1u : 0u;
        gpio_set_value(GIO2_GPIO_PIN, io_state[1]);
    } else if ((io == BSP_GIO3) && (io_initok[2] == 1u)) {
        io_state[2] = on_or_off != 0u ? 1u : 0u;
        gpio_set_value(GIO3_GPIO_PIN, io_state[2]);
    } else if ((io == BSP_UTX0) && (io_initok[3] == 1u)) {
        io_state[3] = on_or_off != 0u ? 1u : 0u;
        gpio_set_value(UTX0_GPIO_PIN, io_state[3]);
    } else if ((io == BSP_UTX2) && (io_initok[4] == 1u)) {
        io_state[4] = on_or_off != 0u ? 1u : 0u;
        gpio_set_value(UTX2_GPIO_PIN, io_state[4]);
    }
}
