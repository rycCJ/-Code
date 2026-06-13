#ifndef MAIN_INCLUDE
#define MAIN_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include <math.h>
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <stdarg.h>
#include <string.h>
#include <stdbool.h>

#include "at2410.h"
#include "arm_math.h"

/* 如果通信串口与调试串口共用一路，则开启该宏定义 */
// #define CONFIG_ONLY_ONE_USART

/* 字符串拼接 */
#define STRINGIFY(x)                #x
#define STRINGIFY_EXPAND(x)         STRINGIFY(x)

/* 通信串口波特率 */
#define CONFIG_COM_BAUDRATE         (/*3250000U*/115200U)

/* 调试串口波特率 */
#define CONFIG_DBG_BAUDRATE         (3250000U/*3250000U*/)

/* 滴答定时器定时频率(us)，默认1KHz，勿修改 */
#define CONFIG_SYSTICK_FREQ         (1000UL)

/* 看门狗超时时间[1, 32]秒，0则不开启 */
#define CONFIG_WATCHDOG_TIMEOUT     (5U)

/* 串口接收缓存大小 */
#define CONFIG_USART_RECV_MAX       (62)

/* SRAM内存段 */
#ifndef SRAM_SECTION
#define SRAM_SECTION                __attribute__ ((__section__(".ram_region")))
#endif

/* FFT窗数据段 */
#ifndef FFT_WIN_SECTION
#define FFT_WIN_SECTION             __attribute__ ((section(".fft_win_mem"),__aligned__(32)))
#endif

/* 雷达内存段 */
#ifndef RADAR_MEM_SECTION
#define RADAR_MEM_SECTION           __attribute__ ((__section__(".static_mem"),__aligned__(32)))
#endif

#if defined(__cplusplus)
}
#endif

#endif
