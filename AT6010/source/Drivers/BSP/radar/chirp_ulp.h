#ifndef CHIRP_ULP_INCLUDE
#define CHIRP_ULP_INCLUDE

#include "gpio.h"
#include "timer.h"
#include "clock.h"
#include "at_types.h"
#include "CMSDK_CM0plus.h"

#if defined(__cplusplus)
extern "C" {
#endif

typedef struct {
    volatile u32 ctrl;              /*!< Offset: 0x000 Control Register (R/W) */
    volatile u32 value;             /*!< Offset: 0x004 Current Value Register (R/W) */
    volatile u32 reload;            /*!< Offset: 0x008 Reload Value Register  (R/W) */

    union {
        volatile u32 intstatus;     /*!< Offset: 0x00C Interrupt Status Register (R/ ) */
        volatile u32 intclear;      /*!< Offset: 0x00C Interrupt Clear Register ( /W) */
    };
} timer_regctl_t;

#define CHIRP_TIMS                  ((timer_regctl_t *)CMSDK_TIMER0_BASE)
#define CHIRP_TIME                  ((timer_regctl_t *)CMSDK_TIMER1_BASE)
#define FRAME_TIMS                  ((timer_regctl_t *)CMSDK_TIMER2_BASE)

#define R8(x)                       (*((volatile unsigned char *)(x)))
#define R32(x)                      (*((volatile unsigned long *)(x)))

/* 32位寄存器 */
#define RD_DSP_INTR_CLR_MSK         0x40010034
#define RD_DSP_INTR_STATUS          0x40010038
#define GPIO_PM0_BASE               0x4010503C

/* 0x40010034 配置位 */
#define INTR_RW_ADC                 (1UL << 0)   /* Rawdata ADC中断 */
#define INTR_RFFT                   (1UL << 1)   /* 1D FFT中断 */
#define INTR_VFFT                   (1UL << 2)   /* 2D FFT中断 */
#define INTR_SFFT                   (1UL << 3)   /* User FFT中断 */
#define INTR_BUF_ERR                (1UL << 4)   /* 缓存错误中断 */
#define INTR_CFAR                   (1UL << 5)   /* Cfar 中断 */
#define INTR_FRAME_START            (1UL << 6)   /* 帧起始中断 */
#define INTR_FRAME_END              (1UL << 7)   /* 帧结束中断 */

/* 启动定时器 */
#define ulp_chirp_timer_on(TIM, ulInitial)      \
    do {                                        \
        TIM->value = ulInitial;                 \
        TIM->ctrl |= CMSDK_TIMER_CTRL_EN_Msk;   \
    } while (0)

/* 停止定时器 */
#define ulp_chirp_timer_off(TIM)                \
    do {                                        \
        TIM->ctrl &= ~CMSDK_TIMER_CTRL_EN_Msk;  \
    } while (0)

#if defined(__cplusplus)
}
#endif

#endif
