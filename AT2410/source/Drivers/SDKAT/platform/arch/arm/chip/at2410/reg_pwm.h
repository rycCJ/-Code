#ifndef _PWM_H_
#define _PWM_H_

#include "globals_macro.h"

#define REG_PWM_BASE            0x4000a000

typedef struct
{
    REG32        pwt0_config;    // 0x0
    REG32        pwt1_config;    // 0x4
    REG32        pwt2_config;    // 0x8
    REG32        pwt3_config;    // 0xc
    REG32        pwt4_config;    // 0x10
    REG32        pwt_config;    // 0x14
} HWP_PWM_T;

#define hwp_pwm        ((HWP_PWM_T*)REG_PWM_BASE)

// 0x0, pwt0_config
#define PWT0_CONFIG_OFFSET        0x0
#define PWT0_CONFIG_EN_POS        0
#define PWT0_CONFIG_EN_RST        0x0
#define PWT0_CONFIG_EN_MSK        ( 0x1 << 0 )
#define PWT0_CONFIG_EN(x)          ( ((x) & 0x1) << 0 )
#define PWT0_CONFIG_START_POS        1
#define PWT0_CONFIG_START_RST        0x0
#define PWT0_CONFIG_START_MSK        ( 0x1 << 1 )
#define PWT0_CONFIG_START(x)          ( ((x) & 0x1) << 1 )
#define PWT0_CONFIG_INVERT_POS        2
#define PWT0_CONFIG_INVERT_RST        0x0
#define PWT0_CONFIG_INVERT_MSK        ( 0x1 << 2 )
#define PWT0_CONFIG_INVERT(x)          ( ((x) & 0x1) << 2 )
#define PWT0_CONFIG_DUTY_POS        3
#define PWT0_CONFIG_DUTY_RST        0x1fff
#define PWT0_CONFIG_DUTY_MSK        ( 0x1fff << 3 )
#define PWT0_CONFIG_DUTY(x)          ( ((x) & 0x1fff) << 3 )
#define PWT0_CONFIG_PERIOD_POS        16
#define PWT0_CONFIG_PERIOD_RST        0x3fff
#define PWT0_CONFIG_PERIOD_MSK        ( 0x3fff << 16 )
#define PWT0_CONFIG_PERIOD(x)          ( ((x) & 0x3fff) << 16 )
#define PWT0_CONFIG_HOLD_POS        30
#define PWT0_CONFIG_HOLD_RST        0x0
#define PWT0_CONFIG_HOLD_MSK        ( 0x1 << 30 )
#define PWT0_CONFIG_HOLD(x)          ( ((x) & 0x1) << 30 )

// 0x4, pwt1_config
#define PWT1_CONFIG_OFFSET        0x4
#define PWT1_CONFIG_EN_POS        0
#define PWT1_CONFIG_EN_RST        0x0
#define PWT1_CONFIG_EN_MSK        ( 0x1 << 0 )
#define PWT1_CONFIG_EN(x)          ( ((x) & 0x1) << 0 )
#define PWT1_CONFIG_START_POS        1
#define PWT1_CONFIG_START_RST        0x0
#define PWT1_CONFIG_START_MSK        ( 0x1 << 1 )
#define PWT1_CONFIG_START(x)          ( ((x) & 0x1) << 1 )
#define PWT1_CONFIG_INVERT_POS        2
#define PWT1_CONFIG_INVERT_RST        0x0
#define PWT1_CONFIG_INVERT_MSK        ( 0x1 << 2 )
#define PWT1_CONFIG_INVERT(x)          ( ((x) & 0x1) << 2 )
#define PWT1_CONFIG_DUTY_POS        3
#define PWT1_CONFIG_DUTY_RST        0x1fff
#define PWT1_CONFIG_DUTY_MSK        ( 0x1fff << 3 )
#define PWT1_CONFIG_DUTY(x)          ( ((x) & 0x1fff) << 3 )
#define PWT1_CONFIG_PERIOD_POS        16
#define PWT1_CONFIG_PERIOD_RST        0x3fff
#define PWT1_CONFIG_PERIOD_MSK        ( 0x3fff << 16 )
#define PWT1_CONFIG_PERIOD(x)          ( ((x) & 0x3fff) << 16 )
#define PWT1_CONFIG_HOLD_POS        30
#define PWT1_CONFIG_HOLD_RST        0x0
#define PWT1_CONFIG_HOLD_MSK        ( 0x1 << 30 )
#define PWT1_CONFIG_HOLD(x)          ( ((x) & 0x1) << 30 )

// 0x8, pwt2_config
#define PWT2_CONFIG_OFFSET        0x8
#define PWT2_CONFIG_EN_POS        0
#define PWT2_CONFIG_EN_RST        0x0
#define PWT2_CONFIG_EN_MSK        ( 0x1 << 0 )
#define PWT2_CONFIG_EN(x)          ( ((x) & 0x1) << 0 )
#define PWT2_CONFIG_START_POS        1
#define PWT2_CONFIG_START_RST        0x0
#define PWT2_CONFIG_START_MSK        ( 0x1 << 1 )
#define PWT2_CONFIG_START(x)          ( ((x) & 0x1) << 1 )
#define PWT2_CONFIG_INVERT_POS        2
#define PWT2_CONFIG_INVERT_RST        0x0
#define PWT2_CONFIG_INVERT_MSK        ( 0x1 << 2 )
#define PWT2_CONFIG_INVERT(x)          ( ((x) & 0x1) << 2 )
#define PWT2_CONFIG_DUTY_POS        3
#define PWT2_CONFIG_DUTY_RST        0x1fff
#define PWT2_CONFIG_DUTY_MSK        ( 0x1fff << 3 )
#define PWT2_CONFIG_DUTY(x)          ( ((x) & 0x1fff) << 3 )
#define PWT2_CONFIG_PERIOD_POS        16
#define PWT2_CONFIG_PERIOD_RST        0x3fff
#define PWT2_CONFIG_PERIOD_MSK        ( 0x3fff << 16 )
#define PWT2_CONFIG_PERIOD(x)          ( ((x) & 0x3fff) << 16 )
#define PWT2_CONFIG_HOLD_POS        30
#define PWT2_CONFIG_HOLD_RST        0x0
#define PWT2_CONFIG_HOLD_MSK        ( 0x1 << 30 )
#define PWT2_CONFIG_HOLD(x)          ( ((x) & 0x1) << 30 )

// 0xc, pwt3_config
#define PWT3_CONFIG_OFFSET        0xc
#define PWT3_CONFIG_EN_POS        0
#define PWT3_CONFIG_EN_RST        0x0
#define PWT3_CONFIG_EN_MSK        ( 0x1 << 0 )
#define PWT3_CONFIG_EN(x)          ( ((x) & 0x1) << 0 )
#define PWT3_CONFIG_START_POS        1
#define PWT3_CONFIG_START_RST        0x0
#define PWT3_CONFIG_START_MSK        ( 0x1 << 1 )
#define PWT3_CONFIG_START(x)          ( ((x) & 0x1) << 1 )
#define PWT3_CONFIG_INVERT_POS        2
#define PWT3_CONFIG_INVERT_RST        0x0
#define PWT3_CONFIG_INVERT_MSK        ( 0x1 << 2 )
#define PWT3_CONFIG_INVERT(x)          ( ((x) & 0x1) << 2 )
#define PWT3_CONFIG_DUTY_POS        3
#define PWT3_CONFIG_DUTY_RST        0x1fff
#define PWT3_CONFIG_DUTY_MSK        ( 0x1fff << 3 )
#define PWT3_CONFIG_DUTY(x)          ( ((x) & 0x1fff) << 3 )
#define PWT3_CONFIG_PERIOD_POS        16
#define PWT3_CONFIG_PERIOD_RST        0x3fff
#define PWT3_CONFIG_PERIOD_MSK        ( 0x3fff << 16 )
#define PWT3_CONFIG_PERIOD(x)          ( ((x) & 0x3fff) << 16 )
#define PWT3_CONFIG_HOLD_POS        30
#define PWT3_CONFIG_HOLD_RST        0x0
#define PWT3_CONFIG_HOLD_MSK        ( 0x1 << 30 )
#define PWT3_CONFIG_HOLD(x)          ( ((x) & 0x1) << 30 )

// 0x10, pwt4_config
#define PWT4_CONFIG_OFFSET        0x10
#define PWT4_CONFIG_EN_POS        0
#define PWT4_CONFIG_EN_RST        0x0
#define PWT4_CONFIG_EN_MSK        ( 0x1 << 0 )
#define PWT4_CONFIG_EN(x)          ( ((x) & 0x1) << 0 )
#define PWT4_CONFIG_START_POS        1
#define PWT4_CONFIG_START_RST        0x0
#define PWT4_CONFIG_START_MSK        ( 0x1 << 1 )
#define PWT4_CONFIG_START(x)          ( ((x) & 0x1) << 1 )
#define PWT4_CONFIG_INVERT_POS        2
#define PWT4_CONFIG_INVERT_RST        0x0
#define PWT4_CONFIG_INVERT_MSK        ( 0x1 << 2 )
#define PWT4_CONFIG_INVERT(x)          ( ((x) & 0x1) << 2 )
#define PWT4_CONFIG_DUTY_POS        3
#define PWT4_CONFIG_DUTY_RST        0x1fff
#define PWT4_CONFIG_DUTY_MSK        ( 0x1fff << 3 )
#define PWT4_CONFIG_DUTY(x)          ( ((x) & 0x1fff) << 3 )
#define PWT4_CONFIG_PERIOD_POS        16
#define PWT4_CONFIG_PERIOD_RST        0x3fff
#define PWT4_CONFIG_PERIOD_MSK        ( 0x3fff << 16 )
#define PWT4_CONFIG_PERIOD(x)          ( ((x) & 0x3fff) << 16 )
#define PWT4_CONFIG_HOLD_POS        30
#define PWT4_CONFIG_HOLD_RST        0x0
#define PWT4_CONFIG_HOLD_MSK        ( 0x1 << 30 )
#define PWT4_CONFIG_HOLD(x)          ( ((x) & 0x1) << 30 )

// 0x14, pwt_config
#define PWT_CONFIG_OFFSET        0x14
#define PWT_CONFIG_DIV_POS        0
#define PWT_CONFIG_DIV_RST        0x0
#define PWT_CONFIG_DIV_MSK        ( 0xff << 0 )
#define PWT_CONFIG_DIV(x)          ( ((x) & 0xff) << 0 )
#define PWT_CONFIG_DIV_EN_POS        8
#define PWT_CONFIG_DIV_EN_RST        0x0
#define PWT_CONFIG_DIV_EN_MSK        ( 0x1 << 8 )
#define PWT_CONFIG_DIV_EN(x)          ( ((x) & 0x1) << 8 )

#endif
