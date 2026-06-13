/**
 * Copyright (c) 2023, Airtouching Intelligence Technology.
 *
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms, with or without modification,
 * are permitted provided that the following conditions are met:
 *
 * 1. Redistributions of source code must retain the above copyright notice, this
 *    list of conditions and the following disclaimer.
 *
 * 2. Redistributions in binary form, except as embedded into a Airtouching
 *    Intelligence Technology integrated circuit in a product or a software update for
 *    such product, must reproduce the above copyright notice, this list of
 *    conditions and the following disclaimer in the documentation and/or other
 *    materials provided with the distribution.
 *
 * 3. Any software provided in binary form under this license must not be reverse
 *    engineered, decompiled, modified and/or disassembled.
 *
 * THIS SOFTWARE IS PROVIDED BY AIRTOUCHING TECHNOLOGY "AS IS" AND ANY EXPRESS
 * OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
 * OF MERCHANTABILITY, NONINFRINGEMENT, AND FITNESS FOR A PARTICULAR PURPOSE ARE
 * DISCLAIMED. IN NO EVENT SHALL AIRTOUCHING TECHNOLOGY OR CONTRIBUTORS BE
 * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
 * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE
 * GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
 * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
 * LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT
 * OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 *
 */

#include <stdlib.h>
#include "math.h"
#include "stdio.h"
#include "pmu.h"
#include "string.h"
#include "CMSDK_CM0plus.h"
#include "output_config.h"
#include "sys_ctrl.h"
#include "at_types.h"
#include "bytestream.h"
#include "frame_header.h"
#include "radar.h"
#include "radar_frame.h"
#include "radar_adc.h"
#include "hal_fft.h"
#include "clock.h"
#include "hal_uart.h"
#include "hal_dualtimer.h"
#include "cpu.h"
#include "radar_fmcw.h"
#include "cfg_paras.h"
#include "hal_clock.h"
#include "cfg_radar_profile.h"
#include "common.h"
#include "hal_radar.h"
#include "target_config.h"
#include "radar_cw.h"

#define FFT_MEM  __attribute__ ((section(".radar_mem"),__aligned__(32)))
#define WIN_MEM  __attribute__ ((section(".fft_win_mem"),__aligned__(32)))

/*********************************************************************************************************
* 函数声明
*********************************************************************************************************/
void adc_rdat_end_isr(void);
void adc_rdat_half_isr(void);
void rangeFftIsr(void);
void velocFftIsr(void);

/*********************************************************************************************************
* 宏定义
*********************************************************************************************************/
#define CHIRPS                   NUM_CHIRP /* 帧内chirp数量，rawdata 可取值范围1～255 */
#define SAMPLES                  NUM_SAMPLE_PER_CHIRP /* Chirp内采样点数量，通常也是一维FFT点数 */

/*********************************************************************************************************
* 以下宏定义请勿修改
*********************************************************************************************************/
#define RX_ANTS                  2 /* 接收通道数,请以实际所需通道数为准 */
#define SYS_TICK_FREQ            1000UL /* 系统定时器频率,默认为1KHz,请勿修改 */

/*********************************************************************************************************
* 结构定义
*********************************************************************************************************/
#pragma pack(1)
typedef struct __complex_ {
    short imag; /* 虚部 */
    short real; /* 实部 */
} CPLEX;

/* FFT输出结果类型定义 */
typedef union __tfft_out {
    CPLEX tCplex; /* 复数结果 */
    unsigned long ulPwr; /* 模平方 */
} FFT_DAT;
#pragma pack()

/*********************************************************************************************************
* 全局变量或常量定义
*********************************************************************************************************/
short GsIfAdc[1][CHIRPS][SAMPLES][RX_ANTS] FFT_MEM = {0}; /* 中频ADC帧缓存，可定义成容纳1或2帧 */

volatile unsigned long g_frame_id = 0; /* 帧ID */
volatile unsigned long uwTick = 0; /* 计时变量 */

/* 串口参数配置,默认Log输出波特率为921600, 若吐数串口与Log串口复用，波特率将被output_dma_config()函数重置 */
uart_cfg_t GtUartCfg = {
    .baud_rate = UART_LOG_BAUDRATE,
    .data_width = UART_DATA_WIDTH_8BIT,
    .parity = UART_PARITY_DISABLE,
    .stop_bits = UART_STOP_BITS_1,

    .dma_mode = 0,
    .irq_enable = 0,//1=使能接收中断,0=禁止接收中断
    .padding = {0},

    .fifo_cfg.rx_fifo_level = UART_RX_FIFO_QUARTER_FULL, /* FIFO触发深度 */
    .fifo_cfg.tx_fifo_level = UART_TX_FIFO_EMPTY,
    .fifo_cfg.fifo_en = 1U, /* default enable */
};

/* 中频ADC采集配置（中频ADC由FFT引擎按帧采集） */
adc_rdat_para_t GtIfSampleCfg = {
    .enable = 1, /* 1=使能FFT引擎采集中频ADC,0=禁能FFT引擎采集中频ADC */
    #if (RX_ANTS == 1)
    .num_adc_ch = FFT_MONO_ADC_CH, /* 0 = FFT_MONO_ADC_CH, 1 = FFT_DUAL_ADC_CH */
    #else
    .num_adc_ch = FFT_DUAL_ADC_CH, /* 0 = FFT_MONO_ADC_CH, 1 = FFT_DUAL_ADC_CH */
    #endif
    .nframe = CHIRPS, /* 每个通道需要采集多少个Chirp */
    .frame_size = SAMPLES, /* 每个Chirp对应的采样点数量 */
    .out_buf = (u32)GsIfAdc, /* 中频采集结果缓存首地址 */
    .half_int_en = (sizeof(GsIfAdc) == sizeof(GsIfAdc[0]))? 0 : 1, /* 1=使能双帧缓存交替存放采集结果,0=禁能双帧缓存交替存放采集结果 */
    .end_callback = adc_rdat_end_isr, /* 中频采集结束回调函数，half_int_en = 1时，对应偶数帧采集结束 */
    .half_callback = adc_rdat_half_isr,//中频采集结束回调函数，half_int_en = 1时，对应奇数数帧采集结束，half_int_en = 0时，此回调函数不会被调用 */
};

/*********************************************************************************************************
* 函数名：adc_rdat_handle
* 描述：  中频数据（一帧）处理函数，在此函数中将数据排列成硬件FFT加速器所需的顺序要求,并触发1D FFT运算
*         如需在FFT变换前对中频数据进行预处理，亦可在此函数中完成
* 输入：  pvBuf：指向帧缓存的首地址
* 返回：  无
*********************************************************************************************************/
ATTR_RAM_SECTION void adc_rdat_handle (void *pvBuf)
{
    int i = 0, j = 0, k = 0;
    short (*sIfAdc)[CHIRPS][SAMPLES][RX_ANTS] = (short (*)[CHIRPS][SAMPLES][RX_ANTS])pvBuf;

    g_frame_id++;
}

/*********************************************************************************************************
* 函数名：adc_rdat_half_isr
* 描述：  采集完一帧中频数据后的中断处理函数(双缓存的第一帧)
* 输入：  无
* 返回：  无
*********************************************************************************************************/
ATTR_RAM_SECTION void adc_rdat_half_isr(void)
{
    adc_rdat_handle(GsIfAdc[0]);
}

/*********************************************************************************************************
* 函数名：adc_rdat_end_isr
* 描述：  采集完一帧中频数据后的中断处理函数(双缓存的第二帧)
* 输入：  无
* 返回：  无
*********************************************************************************************************/
ATTR_RAM_SECTION void adc_rdat_end_isr(void)
{
    if (sizeof(GsIfAdc) == sizeof(GsIfAdc[0])) {
        adc_rdat_handle(GsIfAdc[0]);
    } else {
        adc_rdat_handle(GsIfAdc[1]);
    }
}

/*********************************************************************************************************
* 函数名：appUartInit
* 功能：  应用串口初始化函数
* 输入：  无
* 返回：  无
*********************************************************************************************************/
void appUartInit(void)
{
    hal_uart_init(UART_LOG_PORT, &GtUartCfg);// 普通Log串口初始化
    //uart_set_hdl(UART_LOG_PORT, UART_RX_INTR, uart_rx_hdl);
    //uart_set_hdl(UART_LOG_PORT, UART_RX_IDLE_INTR, uart_rx_hdl);
    //uart_irq_enable(UART_LOG_PORT, UART_RX_INTR);
}

/*********************************************************************************************************
* 函数名：clockInit
* 描述：  系统相关时钟（含DMA）初始化函数
* 输入：  无
* 返回：  无
*********************************************************************************************************/
void clockInit(void)
{
    sys_clk_disable_radar();
    sys_clk_enable_radar();
    sys_clk_enable_dma();
    
    hal_clk_init(CLK_SYS_104M_FLASH_104M_HZ); /* 系统主频初始化 */
}

/*********************************************************************************************************
* 函数名：GetTickCount
* 功能：  读取当前时基计数器,单位为mS
* 输入：  无
* 输出：  无
* 返回：  当前时基计数值
*********************************************************************************************************/
ATTR_RAM_SECTION unsigned long GetTickCount (void)
{
    return uwTick;
}

/*********************************************************************************************************
* 函数名：main
* 功能：  主函数，该功能由rawdata例程修改而来，演示CW RF定频功能，主要用于RF性能评估，不支持ADC采集数据
* 输入：  无
* 返回：  无
*********************************************************************************************************/
int main(void)
{
    unsigned long ulFrameId = 0;
    unsigned long ulTmp = 0, ulStamp = 0;
    
    clockInit();/*时钟初始化*/
    hal_dualtimer_init(); /* 默认定时器初始化 */
    SysTick_Config(clk_mcu_get() / SYS_TICK_FREQ); /* 系统Tick定时器初始化 */
    appUartInit(); /* 串口初始化 */
    hal_fft_init(); /* FFT 加速引擎初始化 */
    radar_fmcw_cfg(); /* FMCW 扫频相关参数初始化 */
    hal_fft_set_config(FFT_IDX_CONFIG_ADC_RDAT,(void*)&GtIfSampleCfg); /* 加速引擎配置 */
    radar_frame_trigger_mode_set(TRIGGER_MODE_INTERNAL); /* RF扫频配置为内部触发 */

	#if defined(CFG_FRAME_INTERVAL_RANDOM)
	delay_us(((hal_radar_uuid_get() & 1) == 0) ? FIRST_FRM_DELAY_0 : FIRST_FRM_DELAY_1);
	#endif
    hal_radar_start(); /* 启动RF扫频 */
    radar_cw_init(24120);//配置为CW定频模式，该模式仅用RF测试，不能用于ADC采集
    
    printf("\r\nat2410 cw_rf_test demo! build at:%s %s\r\n", __DATE__, __TIME__);
    while(1) {
        if (ulFrameId != g_frame_id) {
            ulFrameId = g_frame_id;
        }
    }
}
