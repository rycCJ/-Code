/**
 *******************************************************************************
 * @file    ci_eol.c
 * @author  Airtouch Software Team
 * @brief   CI interface for EOL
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
 *    Intelligence Technology integrated circuit in a product or a software update
 *    for such product, must reproduce the above copyright notice, this list of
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
 ******************************************************************************/

#include "gpio.h"
#include "hal_radar.h"
#include "sys_data.h"
#include "mdet_fmcw.h"
#include "radar_mgr.h"
#include "ci_port.h"
#include "ci_cmd.h"
#include "ci_eol.h"
#include "osal_time.h"
#include "string.h"
#include "cfg_radar_profile_eol.h"
#include "chip_defs.h"
#include "spi_flash_drv.h"
#include "app_eol.h"
#include "mdet_eolcal.h"
#include "common.h"
#include "dc_cal.h"
#include "radar_cw.h"
#include "aux_adc.h"
#include "ci_ulp.h"
#include "pmu.h"

#ifdef CFG_EOL_TESTMOD

/* enable eol debug mode, disable it in the release version */
//#define DBG_EOL

#ifdef DBG_EOL
#define dbg_eol_log    logi
#else
#define dbg_eol_log(...)
#endif

#define CI_EOL_TEST_MODE_GPIO_TEST_SEL  0

#define DC_CAL_CHIRP_NUM        1u
#define DC_CAL_DATA_ADDR        0x20020000u

#define TIMER_PERIOD_MS          (300)

extern void eol_task_entry(void * arg);

typedef struct {
	u8 req;
	u8 (*cb)(void);
} timer_cb_t;

u8 ci_eol_test_mode_antphase_calib_cb(void);
u8 ci_eol_test_mode_calres_apply_tgtget_cb(void);
u8 ci_eol_test_mode_locale_fft_cb(void);
u8 ci_eol_rb_cb(void);
u8 ci_eol_test_snr_cb(void);
u8 ci_eol_dynamic_noise_cb(void);
u8 ci_eol_test_mode_cal_background_cb(void);
u8 ci_eol_static_noise_cb(void);

static antcal_ci_rsp_t eol_ci_rsp = {
	.eolcal_rsp_timer = { 0 },
	.status = CI_EOL_STATUS_INIT,
	.init_flag = false,
	.param = 0,
};

static timer_cb_t m_eol_wait_timer[] = {
	{.req = CI_EOL_STATUS_ANGLEREF_FFT_REQ,  .cb = ci_eol_test_mode_antphase_calib_cb     },
	{.req = CI_EOL_STATUS_LOCALE_INFO_REQ,   .cb = ci_eol_test_mode_calres_apply_tgtget_cb},
	{.req = CI_EOL_STATUS_LOCALE_FFT_REQ,    .cb = ci_eol_test_mode_locale_fft_cb         },
	{.req = CI_EOL_STATUS_RB_REQ,            .cb = ci_eol_rb_cb                           },
	{.req = CI_EOL_STATUS_SNR_REQ,           .cb = ci_eol_test_snr_cb                     },
	{.req = CI_EOL_STATUS_DYNAMIC_NOISE_REQ, .cb = ci_eol_dynamic_noise_cb                },
	{.req = CI_EOL_STATUS_CALBG_REQ,         .cb = ci_eol_test_mode_cal_background_cb     },
	{.req = CI_EOL_STATUS_STATIC_NOISE_REQ,  .cb = ci_eol_static_noise_cb                 },
};

static u8 eol_power_flag = 1; //0: not power on, 1: power on

static void radar_start(void)
{
	if(eol_power_flag == 1) {
		radar_tx_pa_on();
	} else {
		radar_tx_pa_off();
	}
	radar_rf_pwr_on();
	radar_frame_start();
}

static void radar_stop(void)
{
	hal_radar_stop();
}

static void eolcal_response_timer_cb(void)
{
	osal_timer_stop((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer);
	radar_stop();
	for(u8 i = 0u; i < sizeof(m_eol_wait_timer) / sizeof(timer_cb_t); i++) {
		if (m_eol_wait_timer[i].req == eol_ci_rsp.status) {
			u8 ret = m_eol_wait_timer[i].cb();
			if (ret != CI_ERR_NO) {
				loge("eol response timer callback failed, status: %d, ret: %d\r\n", eol_ci_rsp.status, ret);
			}
			break;
		}
	}
	eol_ci_rsp.status = CI_EOL_STATUS_IDLE;
}

u8 ci_eol_test_mode_entry(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;
	osal_task_t *p_task = NULL;

	dbg_eol_log("eol entry.\r\n");

#if defined(ULP_PROG_1)
	ci_ulp_active_timer_suspend();
#endif

	if(eol_ci_rsp.status == CI_EOL_STATUS_EXIT) {
		ret = CI_ERR_INVALID;
		cmd_resp_para(CI_EOL_ENTRY_TESTMOD, &ret, 1u);
		return ret;
	}

	if ((p == NULL) || (len != 4u)) {
		ret = (u8)CI_ERR_PARA_LEN_INVLD;
	} else {
		if ((eol_ci_rsp.status == CI_EOL_STATUS_IDLE)) {
			logi("The EOL mode is ready\r\n");
			ret = (u8)CI_ERR_NO;
		} else {
			u32 magic_val = (p[3] << 24 | p[2] << 16 | p[1] << 8 | p[0]);
			if (0xA012345F != magic_val) {
				ret = (u8)CI_ERR_PARA_ERR;
				return ret;
			}
			if (!eol_ci_rsp.init_flag) {
				osal_status_t ret = osal_timer_create(
				        &(eol_ci_rsp.eolcal_rsp_timer), OSAL_TIMER_MODE_SINGLE,
				        (osal_timer_cb_t)eolcal_response_timer_cb, NULL, TIMER_PERIOD_MS);
#ifdef CFG_OS
				/* create app task. */
				p_task = osal_task_create(MOD_EOL, "eol_task", eol_task_entry, NULL,
				                          OSAL_PRIORITY_NORMAL, 2048,
				                          OASL_CTF_MSG_QUEUE | OASL_CTF_MSG_LEN_MUL(1));
				if (p_task == NULL) {
					loge("eol_task created failed\r\n");
				}
#endif

				if (0 != ret) {
					ret = (u8)CI_ERR_PARA_ERR;
					return ret;
				}
				eol_ci_rsp.init_flag = true;
			}
			delay_us(5);

			eol_app_init();
			radar_stop();
			hal_radar_ulp_stop();
#ifdef CFG_FRAME_INTERVAL_RANDOM
			hal_radar_lp_start();
#endif

			eol_ci_rsp.status = CI_EOL_STATUS_IDLE;

			eolcal_init();
		}
	}

	cmd_resp_para(CI_EOL_ENTRY_TESTMOD, &ret, 1u);

	return ret;
}

u8 ci_eol_rb_get(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;
	u8 rb_id = 0;

	if ((p == NULL) || (len != 1u)) {
		ret = (u8)CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_EOL_RB_GET, &ret, 1u);
		return ret;
	}
	rb_id = p[0];
	radar_fmcw_ca_rb_req();
	eol_ci_rsp.param = rb_id;
	eol_ci_rsp.status = CI_EOL_STATUS_RB_REQ;
	radar_start();
	osal_timer_start((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer);

	return ret;
}

u8 ci_eol_rb_cb(void)
{
	s32 ret = 0;
	u16 rb_data[2][20];
	u16 ret_rb_data[2] = {0};

	logi("response from rb request.\n");
	ret = radar_fmcw_ca_rb_get((void *)&rb_data[0][0]);
	if (ret == 0) {
		ret_rb_data[0] = rb_data[0][eol_ci_rsp.param];
		ret_rb_data[1] = rb_data[1][eol_ci_rsp.param];
		cmd_resp_para(CI_EOL_RB_GET, (u8 *)&ret_rb_data, sizeof(ret_rb_data));
	} else {
		cmd_resp_para(CI_EOL_RB_GET, (u8 *)&ret, 1);
	}

	return ret;
}

u8 ci_eol_dynamic_noise_get(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;

	if (len != 0u) {
		ret = (u8)CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_EOL_DYNAMIC_NOISE_GET, &ret, 1u);
		return ret;
	}
	radar_fmcw_ca_dynamic_noise_req();
	eol_ci_rsp.status = CI_EOL_STATUS_DYNAMIC_NOISE_REQ;
	radar_start();
	osal_timer_change_period((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer, 450);
	osal_timer_restart((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer);

	return ret;
}

u8 ci_eol_dynamic_noise_cb(void)
{
	u8 ret = 0;
	u16 ret_dynamic_noise[2] = {0};

	logi("response from dynamic_noise request.\n");
	ret = radar_fmcw_ca_dynamic_noise_get((void *)&ret_dynamic_noise);
	if (ret == 0) {
		cmd_resp_para(CI_EOL_DYNAMIC_NOISE_GET, (u8 *)&ret_dynamic_noise, sizeof(ret_dynamic_noise));
	} else {
		cmd_resp_para(CI_EOL_DYNAMIC_NOISE_GET, (u8 *)&ret, 1);
	}

	osal_timer_change_period((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer, TIMER_PERIOD_MS);
	return ret;
}

u8 ci_eol_static_noise_get(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;

	if (len != 0u) {
		ret = (u8)CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_EOL_STATIC_NOISE_GET, &ret, 1u);
		return ret;
	}
	radar_fmcw_ca_static_noise_req();
	eol_ci_rsp.status = CI_EOL_STATUS_STATIC_NOISE_REQ;
	radar_start();
	osal_timer_change_period((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer, 450);
	osal_timer_restart((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer);

	return ret;
}

u8 ci_eol_static_noise_cb(void)
{
	s32 ret = 0;
	u16 dynamic_noise_res[2];
	logi("response from static noise request.\n");
	ret = radar_fmcw_ca_static_noise_get((void *)dynamic_noise_res);
	if (ret == 0) {
		cmd_resp_para(CI_EOL_STATIC_NOISE_GET, (u8 *)&dynamic_noise_res, sizeof(dynamic_noise_res));
	} else {
		cmd_resp_para(CI_EOL_STATIC_NOISE_GET, (u8 *)&ret, 1);
	}
	osal_timer_change_period((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer, TIMER_PERIOD_MS);

	return ret;
}

u8 ci_eol_test_snr_get(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;
	u8 rx_mask = 0;

	if ((p == NULL) || (len != 1u)) {
		ret = (u8)CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_EOL_SNR_GET, &ret, 1u);
		return ret;
	}
	rx_mask = p[0];
	radar_start();
	radar_fmcw_ca_snr_req();
	eol_ci_rsp.param = rx_mask;
	eol_ci_rsp.status = CI_EOL_STATUS_SNR_REQ;
	osal_timer_start((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer);

	return ret;
}

u8 ci_eol_test_snr_cb(void)
{
	s32 ret = 0;
	s16 snr_res[2];
	u8 rsp_data[5] = {0};
	logi("response from snr request.\n");
	ret = radar_fmcw_ca_snr_get((void *)&snr_res);
	if (0 != ret) {
		s8 rsp_ret = (s8)ret;
		cmd_resp_para(CI_EOL_SNR_GET, (u8 *)&rsp_ret, 1u);
		return ret;
	}
	if ((0x3 == eol_ci_rsp.param) || (0x1 == eol_ci_rsp.param)) {   //rx0 and rx1
		rsp_data[0] = eol_ci_rsp.param;
		if (1 == eol_ci_rsp.param)
			rsp_data[1] = (snr_res[0] & 0xff);
			rsp_data[2] = ((snr_res[0]>>8) & 0xff);
		if (3 == eol_ci_rsp.param) {
			rsp_data[1] = (snr_res[0] & 0xff);
			rsp_data[2] = ((snr_res[0]>>8) & 0xff);
			rsp_data[3] = (snr_res[1] & 0xff);
			rsp_data[4] = ((snr_res[1]>>8) & 0xff);
		}
		cmd_resp_para(CI_EOL_SNR_GET, (u8 *)&rsp_data, sizeof(rsp_data));
		eol_ci_rsp.param = 0;
	} else {
		u8 rsp_data = 0x00;
		cmd_resp_para(CI_EOL_SNR_GET, (u8 *)&rsp_data, sizeof(rsp_data));
	}
	return ret;
}

//DUMP ALL RB FFT
u8 ci_eol_test_mode_locale_fft_get(const u8 *p, u8 len)
{
	if(0 != len) {
		return CI_ERR_PARA_LEN_INVLD;
	}

	radar_start();
	///logi("ln %d",__LINE__);
	radar_fmcw_ca_loc_fft_dump_req();
	eol_ci_rsp.status = CI_EOL_STATUS_LOCALE_FFT_REQ;
	osal_timer_start((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer);

	return CI_ERR_NO;
}

u8 ci_eol_test_mode_locale_fft_cb(void)
{
	s32 ret = 0;
	u8 rsp_data[EOL_LOCALEFFT_RSP_MAX_BYTES];

	logi("response from dump all rb fft request.\n");
	ret = radar_fmcw_ca_locale_fft_get((u8 *)&(rsp_data[0]));
	if(0 != ret) {
		s8 rsp_ret = (s8)ret;
		cmd_resp_para(CI_EOL_LOCALE_FFT_DUMP, (u8 *)&rsp_ret, 1u);
		return ret;
	}
	cmd_resp_para(CI_EOL_LOCALE_FFT_DUMP, rsp_data, sizeof(rsp_data));

	return ret;
}

u8 ci_eol_test_mode_antphase_calib(const u8 *p, u8 len)
{
	fmcw_det_ca_loc_t angle_reflect_info;

	if (sizeof(fmcw_det_ca_loc_t) != len)
		return CI_ERR_PARA_LEN_INVLD;
	memcpy(&angle_reflect_info, (void *)p, len);
	radar_start();	//radar stop @ eolcal_rsp_timer time out cb.
	radar_fmcw_ca_loc_set((void *)&angle_reflect_info);
	eol_ci_rsp.status = CI_EOL_STATUS_ANGLEREF_FFT_REQ;
	osal_timer_start((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer);

	return CI_ERR_NO;
}

u8 ci_eol_test_mode_antphase_calib_cb(void)
{
	s32 ret = 0;
	fmcw_det_ca_info_t rsp_fft_data[5];
	logi("response from anglereflect request.\n");
	ret = radar_fmcw_ca_info_get(rsp_fft_data);
	if (0 == ret) {
		for (s32 i = 0; i < 5; i++)
			cmd_resp_para(CI_EOL_PHASECAL_LOCALE_SET, (u8 *)&rsp_fft_data[i], sizeof(fmcw_det_ca_info_t));
	}
	return ret;
}

u8 ci_eol_test_mode_cal_background(const u8 *p, u8 len)
{
	logi("%s\r\n", __func__);
	u8 ret = CI_ERR_NO;
	fmcw_det_ca_loc_t angle_reflect_info;

	if ((!eol_ci_rsp.init_flag) || (CI_EOL_STATUS_EXIT == eol_ci_rsp.status)){
		logi("CI_ERR_INVALID\r\n");
		return CI_ERR_INVALID;
	}
	if (sizeof(fmcw_det_ca_loc_t) != len) {
		logi("CI_ERR_PARA_LEN_INVLD\r\n");
		return CI_ERR_PARA_LEN_INVLD;
	}
	memcpy(&angle_reflect_info, (void *)p, len);
	radar_start();	//radar stop @ eolcal_rsp_timer time out cb.
	radar_fmcw_bgca_loc_set((void *)&angle_reflect_info);
	eol_ci_rsp.status = CI_EOL_STATUS_CALBG_REQ;
	osal_timer_start((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer);

	return ret;
}

u8 ci_eol_test_mode_cal_background_cb(void)
{
	s32 ret = 0;
	s16 res_obj[2];
	logi("response from cal background.\r\n");
	ret = radaw_fmcw_bgca_result_get((void *)res_obj);
	if (0 == ret) {
		cmd_resp_para(CI_EOL_CAL_BG, (u8 *)&res_obj, sizeof(res_obj));
	} else {
		cmd_resp_para(CI_EOL_CAL_BG, (u8 *)&ret, sizeof(s32));
	}
	return ret;
}

u8 ci_eol_test_mode_calres_apply_tgtget(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;
	u32 offset,read_val,read_byte_cnt;
	antcal_res_struct cfg_res;
	ant_phase_item_t *ant_phase = NULL;

	if (0 != len)
		return CI_ERR_PARA_LEN_INVLD;
	ant_phase = (ant_phase_item_t *)sys_data_item_get(INDEX_ANT_PHASE);
	if (NULL == ant_phase) {
		ret = 0xff;
		cmd_resp_para(CI_EOL_PHASECAL_APPLY_TGTGET, (u8 *)&ret, sizeof(u8));
		return CI_ERR_NO;
	}
	offset = (u32)(ant_phase) - (CACHE_FLASH_ADDR);
	spi_flash_ll_read(offset, sizeof(read_val), &read_byte_cnt, (u8 *)&read_val);
	radar_start();	//radar stop @ eolcal_rsp_timer time out cb.
	memcpy((void *)&cfg_res, &read_val, sizeof(u32));
	logi("delta=0x%04x,k=0x%04x\r\n",cfg_res.phase_delta,cfg_res.k);
	radar_fmcw_ca_res_set((void *)&cfg_res);
	eol_ci_rsp.status = CI_EOL_STATUS_LOCALE_INFO_REQ;
	osal_timer_start((osal_timer_t *)&eol_ci_rsp.eolcal_rsp_timer);
	return CI_ERR_NO;
}

u8 ci_eol_test_mode_calres_apply_tgtget_cb(void)
{
	s32 ret = 0;
	phase_ca_loc_info_t tgtinfo;

	logi("after cal res apply, response from locale info request.\n");
	ret = radar_fmcw_ca_tgt_info_get((phase_ca_loc_info_t *)&tgtinfo);
	if (0 != ret) {
		s8 rsp_ret = (s8)ret;
		cmd_resp_para(CI_EOL_PHASECAL_APPLY_TGTGET, (u8 *)&rsp_ret, 1u);
		return ret;
	}
	cmd_resp_para(CI_EOL_PHASECAL_APPLY_TGTGET, (u8 *)&tgtinfo, sizeof(phase_ca_loc_info_t));

	return ret;
}

#if (CI_EOL_TEST_MODE_GPIO_TEST_SEL == 1)
static u8 eol_gpio_irq_occur(u32 pin_sel, u8 val, u32 interval, u32 eol_gpio_test_port)
{
	u8 ret = 1u;
	u32 data, gpio_irq, gpio_irq_rise, rise_exp;

	rise_exp = (0u == val) ? 0u : eol_gpio_test_port;

	for (u8 i = 0; i < 17; i++) {
		if (((pin_sel >> i) & 1u) == 1u) {
			gpio_set_value((gpio_pin_t)i, val);
		}
	}
	delay_ms(interval);

	data = CMSDK_GPIO0->INTSTATUS;

	//logi("data 0x%08x  ", data);

	gpio_irq = data & eol_gpio_test_port;
	gpio_irq_rise = (data >> 16u) & eol_gpio_test_port;

	ret = ((gpio_irq == 0u) || (gpio_irq_rise != rise_exp)) ? 1u : 0u;
	//logi("gpio_irq %02d, gpio_irq_rise 0x%08x rise_exp 0x%08x\r\n", gpio_irq, gpio_irq_rise, rise_exp);
	CMSDK_GPIO0->INTCLEAR = eol_gpio_test_port;

	return ret;
}

static u8 gpio_test_irq(const u8 *p)
{
	u8 ret = 0u, tmp = 0u;
	u8 item, toggle_cnt;
	u16 interval;
	u32 pin_sel;
	u32 eol_gpio_test_port = 0u;

	toggle_cnt = p[1u];
	interval = (p[3] << 8u) | p[2u];                       /* unit: ms */
	pin_sel = (p[7] << 24) | (p[6] << 16) | (p[5] << 8) | p[4];

	/* irq port, except GPIO_AON_2 */
	eol_gpio_test_port = (((pin_sel >> 13u) & 0xfu) << 12u) | (((pin_sel >> 10u) & 0x3u) << 10u) | (pin_sel & 0x3ffu);

	/* eol_gpio_test_init(pin_sel); */
	gpio_cfg_t gpio_cfg = {
		.mode = GPIO_MODE_OUTPUT,
		.pull = GPIO_PULL_NONE
	};

	for (u8 i = 0u; i < 17u; i++) {
		if (((pin_sel >> i) & 1u) == 1u) {
			gpio_init((gpio_pin_t)i, &gpio_cfg);
		}
	}
	for (u8 i = 0u; i < 17u; i++) {
		if (((pin_sel >> i) & 1u) == 1u) {
			gpio_set_value((gpio_pin_t)i, 0u);
		}
	}

	CMSDK_GPIO0->INTTYPESET = eol_gpio_test_port;          /* 0: level; 1: edge */
	CMSDK_GPIO0->INTENSET = eol_gpio_test_port;
	CMSDK_GPIO0->INTPOLSET = (eol_gpio_test_port << 16u);  /* edge both */

	tmp = 1u;
	for (u16 i = 0u; i < 2u * toggle_cnt; i++) {
		ret += eol_gpio_irq_occur(pin_sel, tmp, interval, eol_gpio_test_port);
		tmp = 1u - tmp;
	}

	logi("eol_gpio_test %s\r\n", (ret == 0u) ? "PASS" : "FAIL");
	return ret;
}
#endif

u8 ci_eol_test_mode_gpio_test(const u8* p, u8 len)
{
	u8 ret = 0u, item, pin_val;
	u32 pin_sel;
	gpio_cfg_t gpio_cfg = {
		.mode = GPIO_MODE_OUTPUT,
		.pull = GPIO_PULL_NONE
	};

	if ((p == NULL)) {
		ret = (u8)CI_ERR_PARA_LEN_INVLD;
	}

	item = p[0u];
	if (item == 0u) {
		pin_val = p[1u];
		pin_sel = (p[5] << 24) | (p[4] << 16) | (p[3] << 8) | p[2];
		logi("pin_val 0x%x, pin_sel 0x%x\r\n", pin_val, pin_sel);

		for (u8 i = 0u; i < 17u; i++) {
			if (((pin_sel >> i) & 1u) == 1u) {
				gpio_init((gpio_pin_t)i, &gpio_cfg);
				gpio_set_value((gpio_pin_t)i, pin_val);
			}
		}
	}
	else {
		ret = (u8)CI_ERR_PARA_ERR;
#if (CI_EOL_TEST_MODE_GPIO_TEST_SEL == 1)
		ret = gpio_test_irq(p);
#endif
	}

	cmd_resp_para(CI_EOL_GPIO_TEST, (u8 *)&ret, sizeof(u8));

	return 0u;
}

u8 ci_eol_test_mode_calres_read(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;
	u32 read_val = 0;
	antcal_res_struct cal_result;
	u32 read_byte_cnt, offset;

	if(0 != len)
		return CI_ERR_PARA_LEN_INVLD;

	ant_phase_item_t *ant_phase = (ant_phase_item_t *)sys_data_item_get(INDEX_ANT_PHASE);
	if (ant_phase != NULL) {
		offset = (u32)(ant_phase) - (CACHE_FLASH_ADDR);
		spi_flash_ll_read(offset, sizeof(read_val), &read_byte_cnt, (u8 *)&read_val);
	}

	memcpy(&cal_result, &read_val, sizeof(u32));
	cmd_resp_para(CI_EOL_PHASECAL_RES_R, (u8 *)&cal_result, sizeof(antcal_res_struct));
	logi("phase_delta=%04x,k=%04x\r\n",cal_result.phase_delta,cal_result.k);
	return ret;
}

u8 ci_eol_test_mode_calres_write(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO, count = 0;
	antcal_res_struct cal_result;
	u32 write_val = 0;

	if ((NULL == p) || (0 == len))
		return CI_ERR_PARA_LEN_INVLD;
	count = p[0];
	if (count != 1)
		return CI_ERR_PARA_ERR;
	cal_result.phase_delta = (p[2]<<8 | p[1]);
	cal_result.k = (p[4]<<8 | p[3]);
	memcpy(&write_val, &cal_result, sizeof(u32));

	ant_phase_item_t tmp_ant_phase;
	tmp_ant_phase.calib = write_val;
	sys_data_item_set(INDEX_ANT_PHASE, &tmp_ant_phase);

	cmd_resp_para(CI_EOL_PHASECAL_RES_W, (u8 *)&ret, sizeof(u8));
	logi("write:phase_data=0x%04x,k=0x%04x\r\n",cal_result.phase_delta,cal_result.k);

	return ret;
}

u8 ci_eol_test_mode_io_out_set(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO, value = 0;
	gpio_cfg_t gpio_cfg;
	gpio_pin_t gpio_pin = RADAR_OUT_PIN;

#if defined(CFG_CUST_ANKER)
	gpio_pin = DET_INFO_NOTIFY_PIN;
#endif

	if ((NULL == p) || (1 != len))
		return CI_ERR_PARA_LEN_INVLD;
	value = p[0];
	if ((0 != value) && (1 != value))
		return CI_ERR_PARA_ERR;
	gpio_cfg.mode = GPIO_MODE_OUTPUT;
	gpio_cfg.pull = GPIO_PULL_NONE;
	(void)gpio_init(gpio_pin, &gpio_cfg);
	gpio_set_value((u32)gpio_pin, value);
	cmd_resp_para(CI_EOL_IO_OUT_SET, (u8 *)&ret, sizeof(u8));

	dbg_eol_log("io out: io=%d, val=%d\r\n", gpio_pin, value);

	return ret;
}

u8 ci_eol_test_mode_pwrlvl_set(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO, pwr_mode=0;

	if ((NULL == p) || (1 != len) || (eol_ci_rsp.status != CI_EOL_STATUS_IDLE))
		return CI_ERR_PARA_LEN_INVLD;
	pwr_mode = p[0];
	logi("power mode == %u\r\n", pwr_mode);

	cmd_resp_para(CI_EOL_PWRLVL_SET, (u8 *)&ret, sizeof(u8));
	delay_ms(10);

	pmu_disable_wakeup_source(PMU_WAKEUP_ALL);
	pmu_set_retention(1);
	pmu_retention_select(PMU_RETENTION_ALL);
	pmu_enter_sleep();

	return ret;
}

u8 ci_eol_test_mode_slfchk(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;

	if ((NULL == p) || (0 != len))
		return CI_ERR_PARA_LEN_INVLD;
	cmd_resp_para(CI_EOL_SELF_CHECK, (u8 *)&ret, sizeof(u8));
	return ret;
}

u8 ci_eol_test_mode_rftx_onoff(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO, _flag = 0;

	if ((NULL == p) || (1 != len))
		return CI_ERR_PARA_LEN_INVLD;
	_flag = p[0];
	if ((_flag != 0) && (_flag != 1))
		return CI_ERR_PARA_LEN_INVLD;
	if (0 == _flag) {
		eol_power_flag = 0;
	} else {
		eol_power_flag = 1;
	}
	cmd_resp_para(CI_EOL_RFTX_ONOFF, (u8 *)&ret, sizeof(u8));

	return ret;
}

u8 ci_eol_gain_cfg(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;
	u8 hpf1_gain = HPF1_GAIN_MAX;
	u8 hpf2_gain = HPF2_GAIN_21dB;
	u8 lpf_gain = LPF_GAIN_12dB;

	if((p == NULL) || (len != 3)) {
		ret = (u8)CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_EOL_GAIN_CFG, &ret, 1u);
		return ret;
	}

	hpf1_gain = p[0];
	hpf2_gain = p[1];
	lpf_gain = p[2];

	hal_radar_param_set(RADAR_PRM_HPF1_GAIN, hpf1_gain);
	hal_radar_param_set(RADAR_PRM_HPF2_GAIN, hpf2_gain);
	hal_radar_param_set(RADAR_PRM_LPF_GAIN, lpf_gain);

	cmd_resp_para(CI_EOL_GAIN_CFG, &ret, 1u);
	return ret;
}

u8 ci_eol_test_mode_cw_entry(const u8 *p, u8 len)
{
	u8 ret = 0u;
	u32 freq = 0u;

	if(CI_EOL_STATUS_IDLE == eol_ci_rsp.status) {
		freq = (p[1] << 8 | p[0]);
		logi("ci_eol_test_mode_cw_entry: freq = %dMHz\r\n", freq);

		radar_stop();

		radar_profile_t profile = {
		        .subfrm = {
		                   RADAR_PRF_SUBFRM_1, // eol profile
		        }
                };
		for (u8 id = profile.subfrm->chirp_start_id; id <= profile.subfrm->chirp_end_id;
		     id++) {
			radar_cw_set_freq(freq, id);
		}

		radar_start();

		eol_ci_rsp.status = CI_EOL_STATUS_CW_TEST;
	} else {
		ret = 2;
	}

	cmd_resp_para(CI_EOL_CW_ENTRY, &ret, 1u);
	return ret;
}

u8 ci_eol_test_mode_cw_exit(const u8 *p, u8 len)
{
	u8 ret = 0u;
	if (CI_EOL_STATUS_CW_TEST == eol_ci_rsp.status) {
		logi("ci_eol_test_mode_cw_exit\r\n");
		profile_switch(PROFILE_MODE_EOL);
		delay_us(5);

		eol_app_init();
		radar_stop();
		hal_radar_ulp_stop();

		eol_ci_rsp.status = CI_EOL_STATUS_IDLE;
	} else {
		ret = 2;
	}

	cmd_resp_para(CI_EOL_CW_EXIT, &ret, 1u);
	return ret;
}

u8 ci_eol_ls_voltage_get(const u8 *p, u8 len)
{
	u8 ret = 0;
	u32 volt = 0u;
	u8 buf[4] = {0};
	gpio_cfg_t gpio_cfg;

	if(0U != len) {
		ret = 0xffu;
		cmd_resp_para(CI_EOL_LS_VOLT_GET, &ret, 1u);
	} else {
		gpio_cfg.mode = GPIO_MODE_ANALOG;
		gpio_cfg.pull = GPIO_PULL_NONE;
		(void)gpio_init(PARA_LS_SET_PIN_NUM, &gpio_cfg);
		volt = adc_get_aux_voltage(PARA_LS_SET_PIN_NUM);
		for (u8 i = 0; i < 4; i++) {
			buf[i] = (volt >> (i * 8)) & 0xff;
		}
		printf("adc_get_aux_voltage 0x%x  %d\r\n",volt, volt );
		cmd_resp_para(CI_EOL_LS_VOLT_GET, buf, 4u);
	}
	return ret;
}

u8 ci_eol_exit_confirm(void)
{
	return (CI_EOL_STATUS_EXIT == eol_ci_rsp.status) ? 1U : 0U;
}

void ci_eol_timeout(void)
{
	if (CI_EOL_STATUS_INIT == eol_ci_rsp.status) {
		eol_ci_rsp.status = CI_EOL_STATUS_EXIT;
	}
}

u8 ci_eol_test_mode_exit(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;

#if defined(ULP_PROG_1)
	ci_ulp_active_timer_resume();
#endif

	if ((p == NULL) || (len != 0u)) {
		return CI_ERR_PARA_LEN_INVLD;
	}

	profile_switch(PROFILE_MODE_RADAR);
	eol_app_deinit();

	if(eol_ci_rsp.init_flag) {
		osal_timer_delete(&(eol_ci_rsp.eolcal_rsp_timer));
		eol_ci_rsp.status = CI_EOL_STATUS_EXIT;
		eol_ci_rsp.init_flag = false;
	}

	cmd_resp_para(CI_EOL_EXIT_TESTMOD, &ret, 1u);
	return ret;
}


u8 ci_eol_status_get(void)
{
	return eol_ci_rsp.status;
}

#endif /* !CFG_EOL_TESTMOD */
