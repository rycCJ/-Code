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
#include "sys_timer.h"
#include "jiffies.h"
#include "hal_fft.h"
#include "clock.h"
#include "hal_uart.h"
#include "hal_dualtimer.h"
#include "hal_clock.h"
#include "cpu.h"
#include "radar_fmcw.h"
#include "cfg_paras.h"
#include "hal_clock.h"
#include "common.h"
#include "hal_radar.h"
#include "ci_main.h"
#include "ci_adapter.h"

#define FFT_SIZE                    (1<<8)
#define NUM_FRAME                   65536
#define NUM_ANT                     2

#define FRAME_DATA_LEN              (NUM_SAMPLE_PER_CHIRP * 2 * NUM_CHIRP * NUM_ANT)
#define FRAME_HEADER_LEN            (sizeof(radar_frame_hdr_t))

#define FFT_BUF_ATTRIBUTES  __attribute__ ((section(".radar_mem"),__aligned__(32)))
#define FFT_WIN_ATTRIBUTES  __attribute__ ((section(".fft_win_mem"),__aligned__(32)))

enum enum_fifo_wp_status {
	DEV_FIFO_WP_NA  = 0,
	DEV_FIFO_WP_HALF = 1,
	DEV_FIFO_WP_END  = 2,
};

static u16 adc_out_buf[FRAME_HEADER_LEN + FRAME_DATA_LEN / 2 * 2] FFT_BUF_ATTRIBUTES = {0};
static u16 fifo_state = 0;
static u16 *fft_rdat_buffer;
static radar_frame_hdr_t *frame_header =  (radar_frame_hdr_t*)adc_out_buf;

static osal_timer_t m_ulp_prog1_active_timer = {0};
static volatile s8 m_ulp_prog1_run_time = PARA_ULP_PROG_1_ACTIVE_TIME;

static void adc_rdat_end_isr(void)
{
    //规避帧无限循环时第65536帧前间隔错误的硬件Bug    
    unsigned long ulCnt = *((volatile unsigned long *)0x40012068);
    if (((ulCnt & 0xFFFF) == 0xFFFF) || ((ulCnt & 0xFFFF) == 0x0000)) {//丢弃65535及65536两帧数据
        //其他待处理的逻辑可在此添加
        return;
    }
    
	fifo_state = DEV_FIFO_WP_END;
	frame_header->radar_common_cfg.rxSubFrameId++;
}

static void adc_rdat_half_isr(void)
{
    //规避帧无限循环时第65536帧前间隔错误的硬件Bug    
    unsigned long ulCnt = *((volatile unsigned long *)0x40012068);
    if (((ulCnt & 0xFFFF) == 0xFFFF) || ((ulCnt & 0xFFFF) == 0x0000)) {//丢弃65535及65536两帧数据
        //其他待处理的逻辑可在此添加
        return;
    }
    
	fifo_state = DEV_FIFO_WP_HALF;
	frame_header->radar_common_cfg.rxSubFrameId++;
}

static u32 get_current_data_addr(void)
{
	u32 d_update = 0;

	critical_section_start();

	if (fifo_state == DEV_FIFO_WP_HALF) {
		d_update = (u32)fft_rdat_buffer;
	} else if (fifo_state == DEV_FIFO_WP_END){
		d_update = (u32)fft_rdat_buffer + FRAME_DATA_LEN;
	}
	fifo_state = DEV_FIFO_WP_NA;

	critical_section_end();

	return d_update;
}

static void radar_clock_init(void)
{
	sys_clk_disable_radar();
	sys_clk_enable_radar();
	sys_clk_enable_dma();
}

void ulp_prog1_active_timer_cb(void* arg)
{
	m_ulp_prog1_run_time--;
	logi("PROG1 CNTD = %d\r\n", m_ulp_prog1_run_time);

	if (m_ulp_prog1_run_time <= 0) {
		osal_timer_stop(&m_ulp_prog1_active_timer);
	}
}

void ci_ulp_active_timer_start(void)
{
	osal_status_t ret = osal_timer_create(&m_ulp_prog1_active_timer, OSAL_TIMER_MODE_PERIODIC,
	                                      ulp_prog1_active_timer_cb, NULL, 1000);
	if(OSAL_OK != ret) {
		loge("Error: failed to create ULP_PROG_1 Active Timer!!! \r\n");
	}

	osal_timer_start(&m_ulp_prog1_active_timer);
}

int main(void)
{
	fft_win_para_t win_cfg;
	adc_rdat_para_t fft_rdat_cfg;
	uart_cfg_t cfg;
	u32 rdat_dat = 0;

	write_data_frame_header((u8*)adc_out_buf);

	fft_rdat_buffer = &adc_out_buf[FRAME_HEADER_LEN];

	hal_setup_clk(CLK_SYS_52M_FLASH_52M_HZ);
	hal_dualtimer_init();

	k_msg_init();
	sys_timer_init();
	sys_tick_init();

	cfg.baud_rate = UART_LOG_BAUDRATE;
	cfg.parity = UART_PARITY_DISABLE;
	cfg.stop_bits = UART_STOP_BITS_1;
	cfg.data_width = UART_DATA_WIDTH_8BIT;
	cfg.fifo_cfg.fifo_en = 1;
	cfg.irq_enable = 0;
	(void)hal_uart_init(UART_LOG_PORT, &cfg);
	set_log_level(LOG_DEFAULT_LEVEL);

	logi("rawdata OTA test\r\n");
	logi("Build   Date: %s %s \r\n", __DATE__, __TIME__);

	hal_dualtimer_init();
	hal_fft_init();
	radar_fmcw_cfg();

	/* adc fft configuration */
	fft_rdat_cfg.enable = 1;
	fft_rdat_cfg.num_adc_ch = FFT_MONO_ADC_CH;
#if NUM_ANT == 2
	fft_rdat_cfg.num_adc_ch = FFT_DUAL_ADC_CH;
#endif
	fft_rdat_cfg.nframe = NUM_CHIRP;
	fft_rdat_cfg.frame_size = NUM_SAMPLE_PER_CHIRP;
	fft_rdat_cfg.out_buf = (u32)fft_rdat_buffer;
	fft_rdat_cfg.end_callback = adc_rdat_end_isr;
	fft_rdat_cfg.half_callback = adc_rdat_half_isr;
	fft_rdat_cfg.half_int_en = 1;
	hal_fft_set_config(FFT_IDX_CONFIG_ADC_RDAT,(void*)&fft_rdat_cfg);

#if defined(CFG_FRAME_INTERVAL_RANDOM)
	delay_us(((hal_radar_uuid_get() & 1) == 0) ? FIRST_FRM_DELAY_0 : FIRST_FRM_DELAY_1);
#endif

#if defined(CFG_OTA)
	ci_ulp_active_timer_start();
	ci_main_init();

	for (;;) {
		k_msg_loop();
		if (m_ulp_prog1_run_time == 0) {
			break;
		}
	}
#endif

	/* output data configuration */
	output_dma_config();
	radar_frame_trigger_mode_set(TRIGGER_MODE_INTERNAL);
	hal_radar_start();

	while(1) {
#if 1 
		rdat_dat = get_current_data_addr();
		if (rdat_dat != 0) {
			output_port_send_data((u32)frame_header, FRAME_HEADER_LEN);
			output_port_send_data((u32)rdat_dat, FRAME_DATA_LEN);
		}
#endif
	}
}

