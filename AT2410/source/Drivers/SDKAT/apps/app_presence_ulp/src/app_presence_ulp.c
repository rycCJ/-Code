/**
 * Copyright (c) 2025, Airtouching Intelligence Technology.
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
#include <string.h>
#include "clock.h"
#include "pmu.h"
#include "gpio.h"
#include "hal_radar.h"
#include "hal_uart.h"
#include "radar_out.h"
#include "common.h"
#include "at_malloc.h"
#include "at_malloc_defs.h"
#include "handle_mdet_info.h"
#include "app_presence_ulp.h"
#include "output_config.h"
#include "target_config.h"
#include "atlog.h"
#include "ulp_mem.h"
#include "app_presence_settings.h"

#if defined(CFG_OTA) && defined(ULP_PROG_2)
#include "force_jump.h"
#endif
#include "radar_hw_init.h"

#if defined(CFG_PWRON_SELF_CHECK)
#include "self_check.h"
#endif

#if defined(ULP_PROG_1) || defined(ULP_PROG_2)
#include "ci_auto_report.h"
#endif

/* Configurable ----------------------------------------------------------------------------------*/

//#define DBG_DET_CNT /* count the number of triggers */

#ifdef CFG_DUMP_FMCW_DATA
#define DBG_OUTPUT_DELAY_MS  10
#else
#define DBG_OUTPUT_DELAY_MS  0
#endif

/**
 * @brief app presence ulp context
 */
typedef struct {
	void *md_hdl;
	u32   presence_wakeup_frame_ival;
#ifdef DBG_DET_CNT
	u32 det_cnt; /* count every frames */
	u32 prev_fid; /* previous frame id */
	u32 det_discont_cnt; /* count discontinuous frames */
#endif

#ifdef CFG_OTA
	u32 ota_ready_to_dld;    /**< 0 -- not ready; 1 -- read */
	u32 ota_pin_trigger_cnt; /**< OTA pin trigger count, for time measurement */
#endif
} presence_ulp_ctx_t;

/* Private Variables -----------------------------------------------------------------------------*/

static presence_ulp_ctx_t *s_presence_ctx = NULL;
static radar_out_cfg_t *radar_out_cfg = NULL;

/* Function Implementations ----------------------------------------------------------------------*/

static void output_io_config(gpio_pin_t gpio)
{
	gpio_set_pinmux(gpio, 1);
	gpio_set_direction(gpio, GPIO_DIR_OUTPUT);
}

static void presence_ulp_frame_val_set(u32 frame_ival_ms)
{
	s_presence_ctx->presence_wakeup_frame_ival = frame_ival_ms;

#if defined(ULP_PROG_1) || defined(ULP_PROG_2)
	ci_auto_report_set_tick_ms(frame_ival_ms);
#endif
}

static void presence_ulp_fps_init(u32 fps)
{
	u32 frame_ival_ms;

	switch (fps) {
	case PRESENCE_ULP_DET_FPS_1HZ:
		frame_ival_ms =  1000;
		radar_ulp_md_fps_cfg(s_presence_ctx->md_hdl,MDET_ULP_FPS_1HZ,MDET_ULP_FPS_1HZ);
		break;

	case PRESENCE_ULP_DET_FPS_2HZ:
		frame_ival_ms =  500;
		radar_ulp_md_fps_cfg(s_presence_ctx->md_hdl,MDET_ULP_FPS_2HZ,MDET_ULP_FPS_2HZ);
		break;

	case PRESENCE_ULP_DET_FPS_3HZ:
		frame_ival_ms =  333;
		radar_ulp_md_fps_cfg(s_presence_ctx->md_hdl,MDET_ULP_FPS_3HZ,MDET_ULP_FPS_3HZ);
		break;

	case PRESENCE_ULP_DET_FPS_4HZ:
		frame_ival_ms = 250;
		radar_ulp_md_fps_cfg(s_presence_ctx->md_hdl,MDET_ULP_FPS_4HZ,MDET_ULP_FPS_4HZ);
		break;

	case PRESENCE_ULP_DYNAMIC_DET_FPS_1HZ_4HZ:
		frame_ival_ms = 250;
		radar_ulp_md_fps_cfg(s_presence_ctx->md_hdl,MDET_ULP_FPS_1HZ,MDET_ULP_FPS_4HZ);
		break;

	case PRESENCE_ULP_DYNAMIC_DET_FPS_2HZ_4HZ:
		frame_ival_ms = 250;
		radar_ulp_md_fps_cfg(s_presence_ctx->md_hdl,MDET_ULP_FPS_2HZ,MDET_ULP_FPS_4HZ);
		break;

	case PRESENCE_ULP_DYNAMIC_DET_FPS_1HZ_3HZ:
		frame_ival_ms = 333;
		radar_ulp_md_fps_cfg(s_presence_ctx->md_hdl,MDET_ULP_FPS_1HZ,MDET_ULP_FPS_3HZ);
		break;

	case PRESENCE_ULP_DYNAMIC_DET_FPS_2HZ_3HZ:
		frame_ival_ms = 333;
		radar_ulp_md_fps_cfg(s_presence_ctx->md_hdl,MDET_ULP_FPS_2HZ,MDET_ULP_FPS_3HZ);
		break;
	}

	presence_ulp_frame_val_set(frame_ival_ms);

#ifdef RADAR_OUT_EN
	/* context initialization */
	radar_out_interval_set(radar_out_cfg, frame_ival_ms);
	radar_out_cfg_init(radar_out_cfg);
	radar_out_gpio_set(radar_out_cfg, RADAR_OUT_PIN);
#endif
}

static void presence_ulp_frame_chirp_init(u32 chirp_num)
{
	switch (chirp_num) {
	case PRESENCE_ULP_DET_FRAME_1CHIRP:
		radar_rf_low_chirp_cfg();
		radar_ulp_md_chirp_num_cfg(s_presence_ctx->md_hdl,1,1);
		break;

	case PRESENCE_ULP_DET_FRAME_8CHIRP:
		radar_rf_high_chirp_cfg();
		radar_ulp_md_chirp_num_cfg(s_presence_ctx->md_hdl,8,8);
		break;
	}
}

static void presence_ulp_ctx_init(void)
{
#ifdef ULP_PROG_1
	/* context memory malloc */
	s_presence_ctx = (presence_ulp_ctx_t *)at_malloc_pool(AT_MEM_POOL_0_ID, sizeof(presence_ulp_ctx_t));
	ulp_mem_set_addr(ULP_MEM_AT_ID_4, (u32)s_presence_ctx);

	radar_out_cfg = (radar_out_cfg_t *)at_malloc_pool(AT_MEM_POOL_0_ID, sizeof(radar_out_cfg_t));
	ulp_mem_set_addr(ULP_MEM_AT_ID_5, (u32)radar_out_cfg);


#ifdef DBG_DET_CNT
	s_presence_ctx->det_cnt = 0;
	s_presence_ctx->prev_fid = 0xffffffff;
	s_presence_ctx->det_discont_cnt = 0;
#endif

#endif

#ifdef ULP_PROG_2
	s_presence_ctx = (presence_ulp_ctx_t *)ulp_mem_get_addr(ULP_MEM_AT_ID_4);
	radar_out_cfg = (radar_out_cfg_t *)ulp_mem_get_addr(ULP_MEM_AT_ID_5);
#endif
}

static void radar_algo_init(void)
{
#ifdef ULP_PROG_1
	presence_radar_setting_t *det_cfg = (presence_radar_setting_t*)app_presence_ulp_setting_get();

	s_presence_ctx->md_hdl = radar_ulp_md_instance_get();
	ulp_mem_set_addr(ULP_MEM_AT_ID_3, (u32)s_presence_ctx->md_hdl);

	presence_ulp_fps_init(PARA_DET_FRAME_RATE);
	presence_ulp_frame_chirp_init(PARA_DET_FRAME_CHIRP);

	radar_fmcw_ulp_md_init(s_presence_ctx->md_hdl);

	radar_fmcw_md_set_det_delta(s_presence_ctx->md_hdl, MD_PROFILE_BASELINE, det_cfg->delta_sto);
	radar_fmcw_md_set_sensitivity(s_presence_ctx->md_hdl,MD_PROFILE_BASELINE, det_cfg->sensitivity);
	radar_fmcw_md_set_undet_delta(s_presence_ctx->md_hdl, MD_PROFILE_BASELINE, det_cfg->delta_sta);

#ifdef CFG_PRESENCE_DET
	radar_fmcw_md_set_det_delta(s_presence_ctx->md_hdl, MD_PROFILE_HIGH, det_cfg->bhr_delta_sto);
	radar_fmcw_md_set_undet_delta(s_presence_ctx->md_hdl, MD_PROFILE_HIGH, det_cfg->bhr_delta_sta);
	radar_fmcw_md_set_sensitivity(s_presence_ctx->md_hdl,MD_PROFILE_HIGH, det_cfg->bhr_sensitivity);
#endif

#ifdef PARA_MOT_RANGE_RT_LEVEL
	radar_ulp_md_rt_level_cfg(s_presence_ctx->md_hdl,PARA_MOT_RANGE_RT_LEVEL);
#endif
#endif
	s_presence_ctx->md_hdl = ulp_mem_get_addr(ULP_MEM_AT_ID_3);
	radar_ulp_md_frame_ival_set(s_presence_ctx->md_hdl,presence_ulp_frame_val_set);

#ifdef CFG_DUMP_FMCW_DATA
	radar_fmcw_md_ulp_ca(s_presence_ctx->md_hdl, output_port_send_data);
#endif
}

static u32 radar_algo_process(void)
{
	u32 ret = radar_fmcw_md_perform(s_presence_ctx->md_hdl);
	return ret;
}

static void radar_algo_det_info(void)
{
	fmcw_det_info_t info = {0};

	radar_fmcw_md_det_info(s_presence_ctx->md_hdl, &info);

	handle_mdet_info_presence(&info);
}

#ifdef DBG_DET_CNT
static void radar_det_trigger_info(void)
{
	fmcw_det_info_t info = {0};

	radar_fmcw_md_det_info(s_presence_ctx->md_hdl, &info);
	s_presence_ctx->det_cnt++;

	app_presence_log_uart_init();
	if ((s_presence_ctx->prev_fid + 1) != info.frame_idx) {
		s_presence_ctx->det_discont_cnt++;
		at_printf("\r\n\ndetect_time: %d\r\n", s_presence_ctx->det_discont_cnt);
	}
	s_presence_ctx->prev_fid = info.frame_idx;

	at_printf("dcnt=%d, dist=%dcm, fid=%d\n\r", s_presence_ctx->det_cnt, info.range_val/10, info.frame_idx);

	while (uart_get_status(UART_LOG_PORT, UART_BUSY) != 0U);
}
#endif

__STATIC_INLINE void det_info_upload(u32 det_val)
{

	radar_algo_det_info();

#ifdef DBG_DET_CNT
	radar_det_trigger_info();
#endif
}

static void wakeup_timer_setup(u32 frame_ival)
{
	pmu_set_wakeup_time(frame_ival - DBG_OUTPUT_DELAY_MS);
	pmu_enable_wakeup_source(PMU_WAKEUP_TIMER);
}

void app_presence_log_uart_init(void)
{
	static u8 init_flag = 0;

	if (init_flag == 0) {
		uart_cfg_t uart_cfg = {0};

		uart_cfg.baud_rate = UART_LOG_BAUDRATE;
		uart_cfg.parity = UART_PARITY_DISABLE;
		uart_cfg.stop_bits = UART_STOP_BITS_1;
		uart_cfg.data_width = UART_DATA_WIDTH_8BIT;
		uart_cfg.fifo_cfg.fifo_en = 1U;
		hal_uart_init(UART_LOG_PORT, &uart_cfg);
		init_flag = 1;
	}
}

void app_presence_ulp_init(void)
{
    #ifdef CFG_DUMP_FMCW_DATA
    output_dma_config();
    #endif

    presence_ulp_ctx_init();
	radar_algo_init();
}

 void app_presence_enter_sleep(void)
{
	critical_section_start();
	wakeup_timer_setup(s_presence_ctx->presence_wakeup_frame_ival);
	radar_out_interval_set(radar_out_cfg, s_presence_ctx->presence_wakeup_frame_ival);
	critical_section_end();
}

void app_presence_ulp_proc(void)
{
	u32 det_val = 0;

	det_val = radar_algo_process();

#ifdef RADAR_OUT_EN
	if (det_val) {
		radar_out_ulp_on(radar_out_cfg);
	} else {
		radar_out_ulp_off(radar_out_cfg);
	}
#endif

#if defined(ULP_PROG_2) && !defined(CFG_DUMP_FMCW_DATA)
	det_info_upload(det_val);
#endif /* ULP_PROG_2 */

#ifdef CFG_DUMP_FMCW_DATA
	delay_ms(DBG_OUTPUT_DELAY_MS);
#endif

}
