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
#include "cpu.h"
#include "radar_fmcw.h"
#include "cfg_paras.h"
#include "fft_win.h"
#include "cfg_radar_profile.h"
#include "cfg_paras.h"
#include "common.h"
#include "hal_fft.h"
#include "hal_uart.h"
#include "hal_timer.h"
#include "hal_clock.h"
#include "hal_radar.h"
#include "hal_dualtimer.h"
#include "target_config.h"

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
#define FFTS_1D                  9 /* 1D FFT阶数，对应FFT点数为2^FFTS_1D */
#define FFTS_2D                  4 /* 2D FFT阶数，对应FFT点数为2^FFTS_2D */
#define FFTN_RB                  64 /* 一阶FFT输出Range Bin数量，一般根据最大测距范围设定 */
#define FFTN_VB                  CHIRPS /* 二阶FFT输出Velocity Bin数量，一般根据最大测速需求设定 */
#define RX_ANTS                  2 /* 接收通道数 */

/*********************************************************************************************************
* 以下宏定义请勿修改
*********************************************************************************************************/
#define FFTN_1D                  (1UL << FFTS_1D) /* 1D FFT点数，通常与Chirp内采样点数量相同 */
#define FFTN_2D                  (1UL << FFTS_2D) /* 2D FFT点数，通常与帧内Chirp数量相同 */
#define DUMP_NONE                0 /* 不输出任何帧数据 */
#define DUMP_RAW                 1 /* 输出RAW DATA数据 */
#define DUMP_RANGE               2 /* 输出RANGE BIN数据 */
#define DUMP_VELOC               3 /* 输出VELOC BIN数据 */
#define SYS_TICK_FREQ            1000UL /* 系统定时器频率,默认为1KHz,请勿修改 */

/*********************************************************************************************************
* 数据输出类型选择
*********************************************************************************************************/
#define DUMP_TYPE                DUMP_RAW /* DUMP_RAW=输出RAW DATA数据,DUMP_RANGE=输出RANGE BIN数据,DUMP_VELOC=输出VELOC BIN数据 */

/*********************************************************************************************************
* 宏定义防呆检查
*********************************************************************************************************/
#if (SAMPLES != FFTN_1D) /* CHIRP采样点数与1D FFT点数不同，如符合设计预期，可忽略此警告！ */
#pragma message("The value of SAMPLES is different from FFTN_1D. If it meets the expectations, this warning can be ignored!")
#endif
#if (CHIRPS != FFTN_2D) /* CHIRP数量与2D FFT点数不同，如符合设计预期，可忽略此警告！ */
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
* 全局变量或常量定义
*********************************************************************************************************/
short GsIfAdc[1][CHIRPS][SAMPLES][RX_ANTS] FFT_MEM = {0}; /* 中频ADC帧缓存，可定义成容纳1或2帧 */
#if ((DUMP_TYPE == DUMP_RANGE) || (DUMP_TYPE == DUMP_VELOC))
short GsFrame[RX_ANTS][CHIRPS][SAMPLES] FFT_MEM = {0}; /* 一阶FFT变换的输入(帧)缓存 */
FFT_DAT GtRange[RX_ANTS][CHIRPS][FFTN_RB] FFT_MEM = {0}; /* 一阶FFT变换后的输出缓存 */
FFT_DAT GtVecIn[RX_ANTS][FFTN_RB][CHIRPS] FFT_MEM = {0}; /* 二阶FFT变换前的输入缓存 */
#if (DUMP_TYPE == DUMP_VELOC)
FFT_DAT GtVeloc[RX_ANTS][FFTN_RB][FFTN_VB] FFT_MEM = {0}; /* 二阶FFT变换后的输出缓存 */
#endif
#endif
volatile unsigned long g_frame_id = 0; /* 帧ID */
#if (DUMP_TYPE != DUMP_NONE)
volatile radar_frame_hdr_t GtFrameHeader = {0}; /* 数据 */
#endif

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

/* 1D FFT窗序列定义,窗序列长度通常与FFT点数相同 */
unsigned short GusRangeWin[FFTN_1D] WIN_MEM = {
    #if (FFTN_1D == 8)
    u16_hann8(),
    #elif (FFTN_1D == 16)
    u16_hann16(),
    #elif (FFTN_1D == 32)
    u16_hann32(),
    #elif (FFTN_1D == 64)
    u16_hann64(),
    #elif (FFTN_1D == 128)
    u16_hann128(),
    #elif (FFTN_1D == 256)
    u16_hann256(),
    #elif (FFTN_1D == 512)
    u16_hann512(),
    #elif (FFTN_1D == 1024)
    u16_hann1024(),
    #else
    #error "窗序列长度错误，请注意检查！"
    #endif
};

/* 2D FFT窗序列定义,窗序列长度通常与FFT点数相同 */
unsigned short GusVelocWin[FFTN_2D] WIN_MEM = {
    #if (FFTN_2D == 8)
    u16_hann8(),
    #elif (FFTN_2D == 16)
    u16_hann16(),
    #elif (FFTN_2D == 32)
    u16_hann32(),
    #elif (FFTN_2D == 64)
    u16_hann64(),
    #elif (FFTN_2D == 128)
    u16_hann128(),
    #elif (FFTN_2D == 256)
    u16_hann256(),
    #elif (FFTN_2D == 512)
    u16_hann512(),
    #elif (FFTN_2D == 1024)
    u16_hann1024(),
    #else
    #error "窗序列长度错误，请注意检查！"
    #endif
};

/* User FFT模式下的1D FFT窗配置 */
fft_win_para_t GtRangeWin = {
    .enable = 1, /* 1=使能硬件FFT自动加窗,0=禁能硬件FFT自动加窗 */
    .fft_mode = FFT_USER_FFT_MODE, /* FFT引擎工作类型 */
    .waddr = (u32)GusRangeWin, /* 窗序列首地址 */
};

/* User FFT模式下的2D FFT窗配置 */
fft_win_para_t GtVelocWin = {
    .enable = 1, /* 1=使能硬件FFT自动加窗,0=禁能硬件FFT自动加窗 */
    .fft_mode = FFT_USER_FFT_MODE, /* FFT引擎工作类型 */
    .waddr = (u32)GusVelocWin, /* 窗序列首地址 */
};

#if ((DUMP_TYPE == DUMP_RANGE) || (DUMP_TYPE == DUMP_VELOC))
/* User FFT模式下的1D FFT配置 */
user_fft_para_t GtRangeCfg = {
    .data_type = REAL_DATA, /* FFT变换类型，REAL_DATA=FFT变换的输入数据为实数，COMPLEX_DATA=FFT变换的输入数据为复数 */
    .is_power_out  = 0, /* 0=输出复数,1=输出模平方 */
    .shift_value   = FFTS_1D, /* FFT结果向右移位数 */
    .fft_point     = FFTN_1D, /* FFT点数 */
    .nframe        = CHIRPS * RX_ANTS, /* 需要做FFT运算的次数，1D FFT对应Frame内的总chirp数量 */
    .in_frame_size = SAMPLES, /* 每次FFT运算的输入点数量，1D FFT对应chirp内采样点数量 */
    .out_frame_size = FFTN_RB, /* 每次FFT运算后的输出点数量，1D FFT对应输出Range Bin的数量 */
    .in_buf         = (u32)GsFrame, /* 1D FFT运算的输入数据首地址 */
    .out_buf        = (u32)GtRange, /* 1D FFT运算的输出数据首地址 */
    .end_callback   = rangeFftIsr, /* 1D FFT全部运算完成后的回调函数 */
};
#endif

#if (DUMP_TYPE == DUMP_VELOC)
/* User FFT模式下的2D FFT配置 */
user_fft_para_t GtVelocCfg = {
    .data_type = COMPLEX_DATA, /* FFT变换类型，REAL_DATA=FFT变换的输入数据为实数，COMPLEX_DATA=FFT变换的输入数据为复数 */
    .is_power_out  = 0, /* 0=输出复数,1=输出模平方 */
    .shift_value   = FFTS_2D, /* FFT结果向右移位数 */
    .fft_point     = FFTN_2D, /* FFT点数 */
    .nframe        = FFTN_RB * RX_ANTS, /* 需要做FFT运算的次数，2D FFT对应一阶的总RangeBin数量 */
    .in_frame_size = CHIRPS, /* 每次FFT运算的输入点数量，2D FFT对应一阶的帧内Chirp数量 */
    .out_frame_size = FFTN_VB, /* 每次FFT运算后的输出点数量，2D FFT对应所需的VelocBin数量 */
    .in_buf         = (u32)GtVecIn, /* 2D FFT运算的输入数据首地址 */
    .out_buf        = (u32)GtVeloc, /* 2D FFT运算的输出数据首地址 */
    .end_callback   = velocFftIsr, /* 2D FFT全部运算完成后的回调函数 */
};
#endif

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
    #ifdef FRAME_TRIGGER_BY_SOFT
    radarRfPwrOff(); /* 为降低功耗，采集完中频后可以暂时关闭RF RX相关电源 */
    #else
    //规避帧无限循环时第65536帧前间隔错误的硬件Bug    
    unsigned long ulCnt = *((volatile unsigned long *)0x40012068);//wf_frm_cnt
    if (((ulCnt & 0xFFFF) == 0xFFFF) || ((ulCnt & 0xFFFF) == 0x0000)) {//丢弃65535及65536两帧数据
        //其他待处理的逻辑可在此添加
        return;
    }
    #endif

    #if ((DUMP_TYPE == DUMP_RANGE) || (DUMP_TYPE == DUMP_VELOC))
    //short GsIfAdc[CHIRPS][SAMPLES][RX_ANTS]; //中频采集后的排列顺序
    //short GsFrame[RX_ANTS][CHIRPS][SAMPLES]; //FFT输入要求的排列顺序   
    
    #if (RX_ANTS == 1)//单通道，无须重排，可直接拷贝
    memcpy(GsFrame, pvBuf, sizeof(GsFrame));
    #else
    int i = 0;
    short *psRx1 = (short *)(GsFrame[0]);
    short *psRx2 = (short *)(GsFrame[1]);
    short *psDat = (short *)pvBuf;
    for (i = 0; i < (CHIRPS * SAMPLES); i++) {
        *psRx1++ = *psDat++;
        *psRx2++ = *psDat++;
    }
    #endif

    /* 初始化FFT引擎相关配置并触发1D FFT运算 */
    hal_fft_set_config(FFT_IDX_CONFIG_USER_WIN, (void *)&GtRangeWin); /* 初始化FFT窗序列配置 */
    hal_fft_set_config(FFT_IDX_CONFIG_USER_FFT,(void*)&GtRangeCfg); /* 按GtRangeCfg配置初始化FFT引擎 */
    fft_process_trigger(FFT_USER_FFT_MODE); /* 触发硬件FFT引擎进行FFT运算 */
    #else
    g_frame_id++;
    #endif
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
* 函数名：rangeFftIsr
* 描述：  1D FFT全部运算完成后的回调函数,在此函数中对1D结果进行重新排列，并触发2D FFT运算
* 输入：  无
* 返回：  无
*********************************************************************************************************/
ATTR_RAM_SECTION void rangeFftIsr(void)
{
    #if ((DUMP_TYPE == DUMP_RANGE) || (DUMP_TYPE == DUMP_VELOC))
    int i = 0, j = 0, k = 0;

    /* 将数据排列成硬件FFT加速器所需的顺序要求 */
    for (i = 0; i < RX_ANTS; i++) {
        for (j = 0; j < FFTN_RB; j++) {
            for (k = 0; k < CHIRPS; k++) {
                //GtVecIn[i][j][k].tCplex.imag = GtRange[i][k][j].tCplex.imag; /* 虚部 */
                //GtVecIn[i][j][k].tCplex.real = GtRange[i][k][j].tCplex.real; /* 实部 */                
                GtVecIn[i][j][k].ulPwr = GtRange[i][k][j].ulPwr;/* 按4字节进行顺序调整 */
            }
        }
    }

    #if (DUMP_TYPE == DUMP_VELOC)
    /* 初始化FFT引擎相关配置并触发2D FFT运算 */
    hal_fft_set_config(FFT_IDX_CONFIG_USER_WIN, (void *)&GtVelocWin); /* 初始化FFT窗序列配置 */
    hal_fft_set_config(FFT_IDX_CONFIG_USER_FFT,(void*)&GtVelocCfg); /* 按GtVelocCfg配置初始化FFT引擎 */
    fft_process_trigger(FFT_USER_FFT_MODE); /* 触发硬件FFT引擎进行FFT运算 */
    #else
    g_frame_id++;
    #endif
    #endif
}

/*********************************************************************************************************
* 函数名：velocFftIsr
* 描述：  2D FFT全部运算完成后的回调函数
* 输入：  无
* 输出：  递增g_frame_id
* 返回：  无
*********************************************************************************************************/
ATTR_RAM_SECTION void velocFftIsr(void)
{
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
    #if (DUMP_TYPE & (DUMP_RAW | DUMP_RANGE | DUMP_VELOC | DUMP_PWR | DUMP_BRTH))
    output_dma_config();/* 数据输出DMA初始化 */
    write_data_frame_header((u8*)&GtFrameHeader);/* 帧头信息初始化 */
    #if (DUMP_TYPE != DUMP_RAW)
    GtFrameHeader.radar_common_cfg.flag = (1<<5)| (1<<1) | (1<<6);
    #endif
    #endif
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
    /* 发送帧头数据 */
    #if (DUMP_TYPE != DUMP_NONE)
    GtFrameHeader.radar_common_cfg.rxSubFrameId = ulFrameId;
    output_port_send_data((u32)&GtFrameHeader, sizeof(GtFrameHeader));
    #endif

    /* 发送帧内容数据 */
    #if (DUMP_TYPE == DUMP_RAW) /* 输出原始数据 */
    if (sizeof(GsIfAdc) == sizeof(GsIfAdc[0])) {
        output_port_send_data((u32)GsIfAdc[0], sizeof(GsIfAdc[0]));
    } else {
        output_port_send_data((u32)GsIfAdc[ulFrameId & 0x01UL], sizeof(GsIfAdc[0]));
    }
    #elif (DUMP_TYPE == DUMP_RANGE)
    output_port_send_data((u32)GtVecIn, sizeof(GtVecIn));
    #elif (DUMP_TYPE == DUMP_VELOC)
    output_port_send_data((u32)GtVeloc, sizeof(GtVeloc));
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
* 功能：  主函数，演示调用硬件FFT引擎实现中频ADC采集，以及1D FFT及2D FFT处理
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
    hal_radar_start(); /* 若RF扫频配置为单次触发，则再次扫频时需重新调用此函数(含使能RF RX相关电源) */
    while(1) {
        if (ulFrameId != g_frame_id) { /* 已完成二阶FFT运算 */
            dump_frame_data(ulFrameId); /* dump出相关数据 */
            ulFrameId = g_frame_id;

            #ifdef FRAME_TRIGGER_BY_SOFT
            /* 帧率控制，帧间隔控制为200mS */
            do {
                ulTmp = GetTickCount();
                ulTmp = (ulTmp >= ulStamp)? (ulTmp - ulStamp) : (0xFFFFFFFFUL - ulStamp + ulTmp);
            } while (ulTmp < 500);

            hal_radar_start(); /* 若RF扫频配置为单次触发，则再次扫频时需重新调用此函数(含使能RF RX相关电源) */
            ulStamp = GetTickCount();
            #endif
        }
    }
}
