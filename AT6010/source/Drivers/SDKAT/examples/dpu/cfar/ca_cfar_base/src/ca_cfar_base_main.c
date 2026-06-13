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
#include "cfg_radar_hwa.h"
#include "common.h"
#include "hal_clock.h"
#include "fft_win.h"
#include "hal_radar.h"
#include "cfg_radar_profile.h"
#include "target_config.h"

#define FFT_MEM        __attribute__ ((section(".radar_mem"),__aligned__(32)))
#define WIN_MEM        __attribute__ ((section(".fft_win_mem"),__aligned__(32)))

/*********************************************************************************************************
* 宏定义
*********************************************************************************************************/
#define FFTS_1D                  9 /* 1D FFT阶数，对应FFT点数为2^FFTS_1D */
#define FFTS_2D                  6 /* 2D FFT阶数，对应FFT点数为2^FFTS_2D */

/*********************************************************************************************************
* 以下宏定义请勿修改
*********************************************************************************************************/
#define RX_ANTS                  (FFT_NUM_ADC_CH) /* 接收通道数 */
#define FFTN_1D                  (1UL << FFTS_1D) /* 1D FFT点数，通常与Chirp内采样点数量相同 */
#define FFTN_2D                  (1UL << FFTS_2D) /* 2D FFT点数，通常与帧内Chirp数量相同 */
#define FFTN_RB                  (FFT_OUT_VALID_RB) /* 一阶FFT输出Range Bin数量，一般根据最大测距范围设定 */
#define FFTN_VB                  (FFT_OUT_VALID_VB) /* 二阶FFT输出Veloc Bin数量，一般与Chirp数量相同 */
#define SYS_TICK_FREQ            1000UL /* 系统定时器频率,默认为1KHz,请勿修改 */

/*********************************************************************************************************
* 宏定义防呆检查
*********************************************************************************************************/
#if (FFT_RSIZE != FFTN_1D) /* CHIRP采样点数与1D FFT点数不同，如符合设计预期，可忽略此警告！ */
#pragma message("The value of SAMPLES is different from FFTN_1D. If it meets the expectations, this warning can be ignored!")
#endif
#if (FFT_VSIZE != FFTN_2D) /* CHIRP数量与2D FFT点数不同，如符合设计预期，可忽略此警告！ */
#pragma message("The value of CHIRPS is different from FFTN_2D. If it meets the expectations, this warning can be ignored!")
#endif
#if (FFTN_RB > (FFTN_1D >> 1)) /* 输出Range Bin的数量大于FFT点数的一半，如符合设计预期，可忽略此警告！ */
#pragma message("The value of FFTN_RB is greater than (FFTN_1D >> 1). If it meets the expectations, this warning can be ignored!")
#endif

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
* 函数声明
*********************************************************************************************************/
extern void radar_fmcw_cfg(void);
void adc_vfft_end_isr(void);
void adc_vfft_half_isr(void);

/*********************************************************************************************************
* 全局变量/常量定义
*********************************************************************************************************/
volatile unsigned long uwTick = 0; /* 计时变量 */
volatile unsigned long g_frame_id = 0; /* 帧ID */
volatile radar_frame_hdr_t GtFrameHeader = {0}; /* 帧头 */
FFT_DAT GtVecOut [1][RX_ANTS][FFTN_RB][FFTN_VB] FFT_MEM = {0}; /* 帧缓存 */
unsigned long cfar_bitmap_r[CFAR_RANGE_BITMAP_SIZE] FFT_MEM = {0};
unsigned long cfar_bitmap_v[CFAR_VEL_BITMAP_SIZE]   FFT_MEM = {0};
unsigned long cfar_bitmap_mix[CFAR_MIX_BITMAP_SIZE] FFT_MEM = {0};

#if (WIN_ENABLE == 1)
u16 GusRangeWin[FFTN_1D] WIN_MEM = {
    #if (FFTN_1D == 8)
    u16_blackman8(),
    #elif (FFTN_1D == 16)
    u16_blackman16(),
    #elif (FFTN_1D == 32)
    u16_blackman32(),
    #elif (FFTN_1D == 64)
    u16_blackman64(),
    #elif (FFTN_1D == 128)
    u16_blackman128(),
    #elif (FFTN_1D == 256)
    u16_blackman256(),
    #elif (FFTN_1D == 512)
    u16_blackman512(),
    #elif (FFTN_1D == 1024)
    u16_blackman1024(),
    #else
    #error "窗序列长度错误，请注意检查！"
    #endif
};

u16 GusVelocWin[FFTN_2D] WIN_MEM = {
    #if (FFTN_2D == 8)
    u16_blackman8(),
    #elif (FFTN_2D == 16)
    u16_blackman16(),
    #elif (FFTN_2D == 32)
    u16_blackman32(),
    #elif (FFTN_2D == 64)
    u16_blackman64(),
    #elif (FFTN_2D == 128)
    u16_blackman128(),
    #elif (FFTN_2D == 256)
    u16_blackman256(),
    #elif (FFTN_2D == 512)
    u16_blackman512(),
    #elif (FFTN_2D == 1024)
    u16_blackman1024(),
    #else
    #error "窗序列长度错误，请注意检查！"
    #endif
};
#endif

/* 1D FFT窗配置 */
fft_win_para_t GtRangeWin = {
    #if (WIN_ENABLE == 1)
    .enable = 1, /* 1=使能硬件FFT自动加窗,0=禁能硬件FFT自动加窗 */
    .waddr = (u32)GusRangeWin, /* 窗序列首地址 */
    #else
    .enable = 0, /* 1=使能硬件FFT自动加窗,0=禁能硬件FFT自动加窗 */
    .waddr = 0, /* 窗序列首地址 */
    #endif
    .fft_mode = FFT_ADC_RANGE_FFT_MODE, /* FFT引擎工作类型 */
};

/* 2D FFT窗配置 */
fft_win_para_t GtVelocWin = {
    #if (WIN_ENABLE == 1)
    .enable = 1, /* 1=使能硬件FFT自动加窗,0=禁能硬件FFT自动加窗 */
    .waddr = (u32)GusVelocWin, /* 窗序列首地址 */
    #else
    .enable = 0, /* 1=使能硬件FFT自动加窗,0=禁能硬件FFT自动加窗 */
    .waddr = 0, /* 窗序列首地址 */
    #endif
    .fft_mode = FFT_ADC_DOPPLER_FFT_MODE, /* FFT引擎工作类型 */
};

/* 串口参数配置,默认Log输出波特率为921600, 若吐数串口与Log串口复用，波特率将被output_dma_config()函数重置 */
uart_cfg_t GtUartCfg = {
    .baud_rate = UART_BAUD_RATE_921600,
    .parity = UART_PARITY_DISABLE,
    .stop_bits = UART_STOP_BITS_1,
    .data_width = UART_DATA_WIDTH_8BIT,
    .fifo_cfg.fifo_en = 1U,
};

/* FFT引擎配置,DopplerFFT配置（中频ADC由FFT引擎按帧采集，按chirp进行FFT运算，FFT后输出结果） */
adc_doppler_fft_para_t GtDopplerFftCfg = { /* doppler fft config */
    .enable =  1, /* 使能DopplerFFT自动硬件数据流 */
    #ifdef FFT_DC_CUT_ENABLE
    .dc_cut = 1, /* 1D FFT前自动去DC */
    #else
    .dc_cut = 0, /* 1D FFT前不自动去DC */
    #endif

    #ifdef CA_CFAR_ENABLE
    .cfar_en = 1,
    #else
    .cfar_en = 0,
    #endif
    .is_power_out = FFT_OUT_IS_POWER, /* 2D 结果是否输出为模平方 */
    #if FFT_NUM_ADC_CH == 2
    .num_adc_ch = FFT_DUAL_ADC_CH,
    #else
    .num_adc_ch = FFT_MONO_ADC_CH,
    #endif
    .rshift_value_N = FFTS_1D, /* 1D FFT后结果右移位数 */
    .vshift_value_M = FFTS_2D, /* 2D FFT后结果右移位数 */
    .rfft_point_N = FFTN_1D, /* 1D FFT点数 */
    .vfft_point_M = FFTN_2D, /* 2D FFT点数 */
    .in_frame_size = FFT_INPUT_SIZE, /* 1D FFT输入点数 */
    .rfft_upper_rb = FFT_OUT_VALID_RB, /* 1D FFT后输出RangeBin数量 */
    .vfft_upper_vb = FFT_OUT_VALID_VB, /* 2D FFT后输出VelocBin数量 */
    .out_buf =  (u32)GtVecOut, /* 指向输出缓存 */
    .half_int_en = (sizeof(GtVecOut) == sizeof(GtVecOut[0]))? 0 : 1, /* 1=使能软件半中断（对应1帧数据采集并变换完成），0=不使用软件半中断 */
    .half_callback = adc_vfft_half_isr, /* 半中断回调函数 */
    .end_callback = adc_vfft_end_isr, /* 全中断回调函数 */
};

ca_cfar_para_t GtCaCfarCfg = {
    .det_ret.cfar_mix_bmap_addr = (u32)cfar_bitmap_mix, /* 距离维和速度维均符合检测条件的位图 */
    .det_ret.cfar_vel_bmap_addr  = (u32)cfar_bitmap_v, /* 速度维符合检测条件的位图 */
    .det_ret.cfar_range_bmap_addr  = (u32)cfar_bitmap_r, /* 距离维符合检测条件的位图 */
    .abs_thresh = CFAR_THR_ABS, /* Cfar能量阈值（模平方） */
    .rcfar_cfg.is_cyclic   = CFAR_RGE_BOUNDARY_PADDING, /* Rcfar边界处理是否回环处理 */
    .rcfar_cfg.guard_cells = CFAR_RGE_GUARD_CELL, /* Rcfar保护单元数量 */
    .rcfar_cfg.ref_cells   = CFAR_RGE_REF_CELL, /* Rcfar参考单元数量 */
    .rcfar_cfg.threshold   = CFAR_RGE_THR_FACTOR, /* Rcfar参考系数 */
    .rcfar_cfg.threshold_vb0 = CFAR_RGE_THR_VB0, /* VB0阈值 */

    .vcfar_cfg.is_cyclic   = CFAR_VEL_BOUNDARY_PADDING, /* Vcfar边界处理是否回环处理 */
    .vcfar_cfg.guard_cells = CFAR_VEL_GUARD_CELL, /* Vcfar保护单元数量 */
    .vcfar_cfg.ref_cells   = CFAR_VEL_REF_CELL, /* Vcfar参考单元数量 */
    .vcfar_cfg.threshold   = CFAR_VEL_THR_FACTOR, /* Vcfar参考系数 */
};

/*********************************************************************************************************
* 函数名：adc_vfft_end_isr
* 描述：  采集完一帧中频数据后的中断处理函数(双缓存的第二帧)，即2D FFT全部运算完成后的回调函数
* 输入：  无
* 输出：  递增g_frame_id
* 返回：  无
*********************************************************************************************************/
void adc_vfft_end_isr(void)
{
    #ifdef FRAME_TRIGGER_BY_SOFT
    radarRfPwrOff(); /* 为降低功耗，采集完中频后可以暂时关闭RF RX相关电源 */
    #else
    //规避帧无限循环时第65536帧前间隔错误的硬件Bug    
    unsigned long ulCnt = *((volatile unsigned long *)0x40012068);
    if (((ulCnt & 0xFFFF) == 0xFFFF) || ((ulCnt & 0xFFFF) == 0x0000)) {//丢弃65535及65536两帧数据
        //其他待处理的逻辑可在此添加
        return;
    }
    #endif
    g_frame_id++;
}

/*********************************************************************************************************
* 函数名：adc_vfft_half_isr
* 描述：  采集完一帧中频数据后的中断处理函数(双缓存的第一帧)，即2D FFT全部运算完成后的回调函数
* 输入：  无
* 输出：  递增g_frame_id
* 返回：  无
*********************************************************************************************************/
void adc_vfft_half_isr(void)
{
    #ifdef FRAME_TRIGGER_BY_SOFT
    radarRfPwrOff(); /* 为降低功耗，采集完中频后可以暂时关闭RF RX相关电源 */
    #else
    //规避帧无限循环时第65536帧前间隔错误的硬件Bug    
    unsigned long ulCnt = *((volatile unsigned long *)0x40012068);
    if (((ulCnt & 0xFFFF) == 0xFFFF) || ((ulCnt & 0xFFFF) == 0x0000)) {//丢弃65535及65536两帧数据
        //其他待处理的逻辑可在此添加
        return;
    }
    #endif
    g_frame_id++;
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
    
    /* 数据输出相关初始化 */
    output_dma_config();/* 数据输出DMA初始化 */
    write_data_frame_header((u8*)&GtFrameHeader);/* 帧头信息初始化 */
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
    
    hal_clk_init(CLK_SYS_80M_FLASH_80M_HZ); /* 系统主频初始化 */
}

/*********************************************************************************************************
* 函数名：dump_frame_data
* 功能：  通过DMA发送帧数据
* 输入：  ulFrameId:帧ID
* 返回：  无
*********************************************************************************************************/
void dump_frame_data(unsigned long ulFrameId)
{
    GtFrameHeader.radar_common_cfg.rxSubFrameId = ulFrameId;
    output_port_send_data((u32)&GtFrameHeader, sizeof(GtFrameHeader)); /* 发送帧头数据 */

    if (sizeof(GtVecOut) == sizeof(GtVecOut[0])) { /* 单帧缓存 */
        output_port_send_data((u32)GtVecOut[0], sizeof(GtVecOut[0])); /* 发送帧内容数据 */
    } else { /* 双帧乒乓缓存 */
        output_port_send_data((u32)GtVecOut[ulFrameId & 0x01], sizeof(GtVecOut[0])); /* 发送帧内容数据 */
    }
    #ifdef CA_CFAR_ENABLE
    output_port_send_data((u32)cfar_bitmap_mix, sizeof(cfar_bitmap_mix));
    #endif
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
* 功能：  主函数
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
    hal_fft_set_config(FFT_IDX_CONFIG_ADC_WIN,(void*)&GtRangeWin); /* 加速引擎配置，配置1D FFT窗参数 */
    hal_fft_set_config(FFT_IDX_CONFIG_ADC_WIN,(void*)&GtVelocWin); /* 加速引擎配置，配置2D FFT窗参数 */
    hal_fft_set_config(FFT_IDX_CONFIG_ADC_DOPPLER_FFT,(void*)&GtDopplerFftCfg); /* 加速引擎配置，配置为ADC-DopplerFFT */
    hal_fft_set_config(FFT_IDX_CONFIG_DOPPLER_CFAR,(void*)&GtCaCfarCfg); /* 加速引擎配置，配置CA-CFAR */
    radar_frame_trigger_mode_set(TRIGGER_MODE_INTERNAL); /* RF扫频配置为内部触发 */
	#if defined(CFG_FRAME_INTERVAL_RANDOM)
	delay_us(((hal_radar_uuid_get() & 1) == 0) ? FIRST_FRM_DELAY_0 : FIRST_FRM_DELAY_1);
	#endif
    hal_radar_start(); /* 若RF扫频配置为单次触发，则再次扫频时需重新调用此函数(含使能RF RX相关电源) */
    while(1) {
        if (ulFrameId != g_frame_id) { /* 已完成二阶FFT运算(ADC-DopplerFFT) */
            dump_frame_data(ulFrameId); /* dump出相关数据 */
            ulFrameId = g_frame_id;

            #ifdef FRAME_TRIGGER_BY_SOFT
            /* 帧率控制，帧间隔控制为200mS */
            do {
                ulTmp = GetTickCount();
                ulTmp = (ulTmp >= ulStamp)? (ulTmp - ulStamp) : (0xFFFFFFFFUL - ulStamp + ulTmp);
            } while (ulTmp < 200);

            hal_radar_start(); /* 若RF扫频配置为单次触发，则再次扫频时需重新调用此函数(含使能RF RX相关电源) */
            ulStamp = GetTickCount();
            #endif
        }
    }
}

