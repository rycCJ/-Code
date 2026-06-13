/**
 *******************************************************************************
 * @file    app_eol.c
 * @author  Airtouch Software Team
 * @brief   Firmware Software version
 *******************************************************************************
 * @copyright Copyright (c) 2024, Airtouching Intelligence Technology.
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
#include "app_eol.h"
#include "at_error.h"
#include "atlog.h"
#include "ci_adapter.h"
#include "ci_main.h"
#include "eol_radar_cfg.h"
#include "hal_radar.h"
#include "hal_fft.h"
#include "mdet_eolcal.h"
#include "output_config.h"
#include "sys_data.h"
#include "cfg_radar_profile_eol_1G.h"
#include "cfg_radar_profile_eol_5G.h"

#if defined(CFG_APP_HTM_ULP)
#include "radar_rf_cfg.h"
#endif

#ifdef CFG_OS
#include "osal_time.h"
#include "ci_eol.h"
#include "sys_task.h"
#endif

#if defined(CFG_WDT_SUPPORT)
#include "wtd.h"
#endif

//#define DBG_EOL_OUTPUT_RANGEFFT_DATA

#ifdef CFG_OS
#define EOL_WAIT_TIME_MS                 2000
static osal_timer_t m_eol_wait_timer = {0};
#endif

extern u8 afw_task_init(void);

#if defined(CFG_EOL_TESTMOD)
static bool mdet_eol_md_flag(void)
{
	return radar_eol_entry_flag();
}

void eol_profile_1g_init(void)
{
	radar_profile_t eol_profile_sweep_1g_if_62g = {
		.rfe = {
			.tx_gain = RADAR_PRF_TX_GAIN_1G,
			.rx_cfg = {
				.rx_num = RADAR_PRF_RFE_RX_NUM_1G,
				.hpf1 = RADAR_PRF_RFE_HPF1_1G,
				.hpf2 = RADAR_PRF_RFE_HPF2_1G,
				.lpf = RADAR_PRF_RFE_LPF_1G
			}
		},
		.chirp = {
			RADAR_PRF_CHIRP_0_1G,
			RADAR_PRF_CHIRP_1_1G,
			RADAR_PRF_CHIRP_2_1G,
			RADAR_PRF_CHIRP_3_1G,
			RADAR_PRF_CHIRP_4_1G,
			RADAR_PRF_CHIRP_5_1G,
			RADAR_PRF_CHIRP_6_1G,
			RADAR_PRF_CHIRP_7_1G,
		},
		.subfrm = {
			RADAR_PRF_SUBFRM_0_1G,
			RADAR_PRF_SUBFRM_1_1G,
			RADAR_PRF_SUBFRM_2_1G,
			RADAR_PRF_SUBFRM_3_1G,
			RADAR_PRF_SUBFRM_4_1G,
			RADAR_PRF_SUBFRM_5_1G,
			RADAR_PRF_SUBFRM_6_1G,
			RADAR_PRF_SUBFRM_7_1G,
		},
		.frame = RADAR_PRF_FRAME_1G,
		.filter = RADAR_PRF_FILTER_1G
	};
	if (E_OK != hal_radar_init(&eol_profile_sweep_1g_if_62g)) {
		loge("eol init fail!\r\n");
	}
	redar_eol_bw_cfg(0); // 1G mode
}

void eol_profile_5g_init(void)
{
	radar_profile_t eol_profile_sweep_5g_if_62g = {
		.rfe = {
			.tx_gain = RADAR_PRF_TX_GAIN_5G,
			.rx_cfg = {
				.rx_num = RADAR_PRF_RFE_RX_NUM_5G,
				.hpf1 = RADAR_PRF_RFE_HPF1_5G,
				.hpf2 = RADAR_PRF_RFE_HPF2_5G,
				.lpf = RADAR_PRF_RFE_LPF_5G
			}
		},
		.chirp = {
			RADAR_PRF_CHIRP_0_5G,
			RADAR_PRF_CHIRP_1_5G,
			RADAR_PRF_CHIRP_2_5G,
			RADAR_PRF_CHIRP_3_5G,
			RADAR_PRF_CHIRP_4_5G,
			RADAR_PRF_CHIRP_5_5G,
			RADAR_PRF_CHIRP_6_5G,
			RADAR_PRF_CHIRP_7_5G,
		},
		.subfrm = {
			RADAR_PRF_SUBFRM_0_5G,
			RADAR_PRF_SUBFRM_1_5G,
			RADAR_PRF_SUBFRM_2_5G,
			RADAR_PRF_SUBFRM_3_5G,
			RADAR_PRF_SUBFRM_4_5G,
			RADAR_PRF_SUBFRM_5_5G,
			RADAR_PRF_SUBFRM_6_5G,
			RADAR_PRF_SUBFRM_7_5G,
		},
		.frame = RADAR_PRF_FRAME_5G,
		.filter = RADAR_PRF_FILTER_5G
	};
	if (E_OK != hal_radar_init(&eol_profile_sweep_5g_if_62g)) {
		loge("eol init fail!\r\n");
	}
	redar_eol_bw_cfg(1); // 5G mode
}

void eol_app_init(void)
{
#ifdef DBG_EOL_OUTPUT_RANGEFFT_DATA
	output_dma_config();
#endif
#ifdef PHASE_SHIFT_180DEGREE_EN
	radar_eol_phase_shift_180degree(1u);
#endif
//	eol_radar_rf_cfg();
	eol_radar_dev_init();
	sys_data_init(0U);
}

void eol_app_process(void)
{
	u32 d_update = 0;
	u16 dlen = 0;
	bool eol_proc_flag = mdet_eol_md_flag();

	//logi("eol_proc_flag=%d\n",eol_proc_flag);
	if(eol_proc_flag) {
		d_update = eol_radar_rangefft_get(&dlen);
		if(d_update != 0) {
			//logi("len=%u\n",dlen);
			radar_fmcw_ca_dispatch((const int16_t *)d_update);
#ifdef DBG_EOL_OUTPUT_RANGEFFT_DATA
			output_port_send_data(d_update,(u32)dlen);
#endif
		}
	}
}

void eol_app_deinit(void)
{
	hal_fft_deinit();
	// FIXME: 对于其他APP来说，EOL 退出是否干净？
#ifdef CFG_APP_HTM_ULP
	radar_rf_eol_to_mdet_cfg();
#endif
}

void eol_app_exit(void)
{
	ci_normal_init();
#if defined CFG_OS
	(void)afw_task_init();
#endif
#if defined(CFG_WDT_SUPPORT)
	wtd_enable();
#endif
}

#ifdef CFG_OS

static void eol_wait_timer_cb(void *arg)
{
	/* exit eol task, no response to ci cmd */
	osal_timer_delete(&m_eol_wait_timer);
	if (CI_EOL_STATUS_INIT == ci_eol_test_mode_status_get()) {
		logi("eol timeout\r\n");
		ci_eol_test_mode_timeout(); /* exit */
		eol_app_exit();
	}
}

void eol_task_entry(void *arg)
{
	(void)arg;
	while (1) {
		eol_app_process();
		osal_msleep(1u);
	}
}

void eol_task_create(void)
{
#if defined(CFG_WDT_SUPPORT)
	wtd_disable();
#endif
	osal_task_t *p_task = NULL;
	ci_eol_main_init();

	/* create system task. */
	p_task = osal_task_create(MOD_SYS, "sys_task", sys_task_entry, NULL, OSAL_PRIORITY_NORMAL,
						2048, OASL_CTF_MSG_QUEUE|OASL_CTF_MSG_LEN_MUL(1));
	/* CLI show sys_task task-stats Stack 249*/
	if (p_task == NULL) {
		logi("create sys_task failed\r\n");
	}

	logi("EOL starts waiting and ends in %d seconds\r\n", EOL_WAIT_TIME_MS / 1000);

	osal_status_t ret = osal_timer_create(&m_eol_wait_timer, OSAL_TIMER_MODE_SINGLE,
							eol_wait_timer_cb, NULL, EOL_WAIT_TIME_MS);
	if(OSAL_OK != ret) {
		loge("Error: failed to create eol wait timer!!! \r\n");
	}
	osal_timer_start(&m_eol_wait_timer);
}
#endif

#endif /* !CFG_EOL_TESTMOD */
