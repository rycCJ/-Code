/**
 * Copyright (c) 2024, Airtouching Intelligence Technology.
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

#include "radar_hw_init.h"
#include "cfg_radar_profile.h"
#include "radar_frame.h"
#include "radar_adc.h"
#include "hal_dualtimer.h"
#include "hal_radar.h"
#include "radar_profile_init.h"
#include "hal_fft.h"
#include "atlog.h"
#include "pmu.h"
#include "common.h"

void dcdc_vout_jump(u8 vout)
{
#if 0
	u8 cur_vout = dcdc_vout_get();
	cur_vout -= 2;
	if (cur_vout < vout) {
		while (cur_vout < vout) {
			cur_vout++;
			dcdc_vout_set(cur_vout);
			delay_us(50);
		}
	} else if (cur_vout > vout) {
		while (cur_vout > vout) {
			dcdc_vout_set(cur_vout);
			delay_us(50);
			cur_vout -=2;
		}
	}
	delay_us(50);
	dcdc_vout_set(vout);
#else
	dcdc_vout_set(0U);
	delay_us(205U);
	dcdc_vout_set(3U);
#endif


}
static void radar_hw_rf_init(void)
{

	hal_radar_ulp_start();

#ifdef ULP_PROG_1
	radar_profile_init();
#endif

#ifdef ULP_PROG_2
	radar_profile_burst_init();
#endif

}

static void radar_hw_dpu_init(void)
{
#ifdef ULP_PROG_1
	hal_fft_init();
#else
	hal_fft_ulp_init();
#endif
}

void radar_hw_init(void)
{
	radar_hw_dpu_init();
	radar_hw_rf_init();
}

void radar_rf_low_chirp_cfg(void)
{
	frame_cfg_t frm_cfg = {
		.repeat_times = 1,
		.interval_us  = 24500U,
		.bpm_seed = 0,
		.subfrm_id = {2U, 0U, 0U, 0U, 0U, 0U, 0U, 0U},
		.subfrm_num = 1,
	};

	radar_frame_config(&frm_cfg);
	hal_radar_ulp_start();
}

void radar_rf_high_chirp_cfg(void)
{
	frame_cfg_t frm_cfg = {
		.repeat_times = 1,
		.interval_us  = 24500U,
		.bpm_seed = 0,
		.subfrm_id = {1U, 0U, 0U, 0U, 0U, 0U, 0U, 0U},
		.subfrm_num = 1,
	};

	radar_frame_config(&frm_cfg);
	hal_radar_ulp_start();
}

