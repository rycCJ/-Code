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

#include "cfg_radar_profile.h"
#include "radar_profile_init.h"
#include "hal_radar.h"
#include "hal_def.h"
#include "atlog.h"
#include "wtd.h"

#ifdef CFG_POWER_DRIVE_LOW
#define RADAR_INIT_MODE RADAR_INIT_AFC
#else
#define RADAR_INIT_MODE RADAR_INIT_NORMAL
#endif

#define DBG_DCOC_CALIBRATION_LOG

static void hal_radar_chirp_swctrl_init(void);

/* Function Declarations ------------------------------------------------------------*/
void radar_profile_init(void)
{
	u8 ret;

	radar_profile_t profile = {
			.rfe = {
				.tx_gain = RADAR_PRF_TX_GAIN,
				.rx_cfg = {
					.rx_num = RADAR_PRF_RFE_RX_NUM,
					.hpf1 = RADAR_PRF_RFE_HPF1,
					.hpf2 = RADAR_PRF_RFE_HPF2,
					.lpf = RADAR_PRF_RFE_LPF
				}
			},
			.chirp = {
				RADAR_PRF_CHIRP_0,
				RADAR_PRF_CHIRP_1,
				RADAR_PRF_CHIRP_2,
				RADAR_PRF_CHIRP_3,
				RADAR_PRF_CHIRP_4,
				RADAR_PRF_CHIRP_5,
				RADAR_PRF_CHIRP_6,
				RADAR_PRF_CHIRP_7,
			},
			.tx = {
				RADAR_PRF_TX_0,
				RADAR_PRF_TX_1,
				RADAR_PRF_TX_2,
				RADAR_PRF_TX_3,
				RADAR_PRF_TX_4,
				RADAR_PRF_TX_5,
				RADAR_PRF_TX_6,
				RADAR_PRF_TX_7,
			},
			.subfrm = {
				RADAR_PRF_SUBFRM_0,
				RADAR_PRF_SUBFRM_1,
				RADAR_PRF_SUBFRM_2,
				RADAR_PRF_SUBFRM_3,
				RADAR_PRF_SUBFRM_4,
				RADAR_PRF_SUBFRM_5,
				RADAR_PRF_SUBFRM_6,
				RADAR_PRF_SUBFRM_7,
			},
			.frame = RADAR_PRF_FRAME,
			.filter = RADAR_PRF_FILTER
	};

	ret = hal_radar_init(&profile, RADAR_INIT_MODE);
	if (E_OK != ret) {
		loge("ERROR: radar init fail!\r\n");
		if( HAL_IS_BIT_SET(ret, 0x01)) {
			loge("PMU_MODE_SEL does not match pmu_mode from efuse! \r\n");
			wtd_disable();
			for (;;);
		}
		if( HAL_IS_BIT_SET(ret, 0x02)) {
			loge("fail : dcoc calibration! \r\n");
		}
	} else {
		logi("pass: radar init pass!\r\n");
#ifdef DBG_DCOC_CALIBRATION_LOG
		logi("pass: dcoc calibration! \r\n");
		logi("calibration value: ch1: 0x%x, ch2: 0x%x\r\n", radar_dcoc_get(RADAR_RX_CH_1), radar_dcoc_get(RADAR_RX_CH_2));
#endif
	}

#ifdef CFG_RADAR_CHIRP_SWCTRL_EN
	hal_radar_chirp_swctrl_init();
#else
	radar_irq_enable(false, RADAR_IRQ_FRAME_START);
#endif /* #ifdef CFG_RADAR_CHIRP_SWCTRL_EN */
}

void radar_profile_burst_init(void)
{
	(void)hal_radar_burst_init(RADAR_PRF_RFE_RX_NUM);

#ifdef CFG_RADAR_CHIRP_SWCTRL_EN
	hal_radar_chirp_swctrl_init();
#else
	radar_irq_enable(false, RADAR_IRQ_FRAME_START);
#endif /* #ifdef CFG_RADAR_CHIRP_SWCTRL_EN */

}


#ifdef CFG_RADAR_CHIRP_SWCTRL_EN
static void hal_radar_chirp_swctrl_init(void)
{
	radar_profile_t profile = {
			.rfe = {
				.tx_gain = RADAR_PRF_TX_GAIN,
				.rx_cfg = {
					.rx_num = RADAR_PRF_RFE_RX_NUM,
					.hpf1 = RADAR_PRF_RFE_HPF1,
					.hpf2 = RADAR_PRF_RFE_HPF2,
					.lpf = RADAR_PRF_RFE_LPF
				}
			},
			.chirp = {
				RADAR_PRF_CHIRP_0,
				RADAR_PRF_CHIRP_1,
				RADAR_PRF_CHIRP_2,
				RADAR_PRF_CHIRP_3,
				RADAR_PRF_CHIRP_4,
				RADAR_PRF_CHIRP_5,
				RADAR_PRF_CHIRP_6,
				RADAR_PRF_CHIRP_7,
			},
			.tx = {
				RADAR_PRF_TX_0,
				RADAR_PRF_TX_1,
				RADAR_PRF_TX_2,
				RADAR_PRF_TX_3,
				RADAR_PRF_TX_4,
				RADAR_PRF_TX_5,
				RADAR_PRF_TX_6,
				RADAR_PRF_TX_7,
			},
			.subfrm = {
				RADAR_PRF_SUBFRM_0,
				RADAR_PRF_SUBFRM_1,
				RADAR_PRF_SUBFRM_2,
				RADAR_PRF_SUBFRM_3,
				RADAR_PRF_SUBFRM_4,
				RADAR_PRF_SUBFRM_5,
				RADAR_PRF_SUBFRM_6,
				RADAR_PRF_SUBFRM_7,
			},
			.frame = RADAR_PRF_FRAME,
			.filter = RADAR_PRF_FILTER
	};

	/* fixme: Applicable only to the case of one chirp_prof. */
	radar_subframe_profile_t *subfrm_prof = &profile.subfrm[profile.frame.subfrm_id[0]];
	if (subfrm_prof->chirp_start_id == subfrm_prof->chirp_end_id) {
		radar_chirp_swctrl_onoff_set(true);

		hal_radar_chirp_swctrl_timer_init(subfrm_prof->chirp_start_id, &profile);

		radar_irq_enable(true, RADAR_IRQ_FRAME_START | RADAR_IRQ_FRAME_END);
	} else {
		printf("Error: Not suitable for multi-chirp-profile projects! \r\n");
	}
}
#endif /* #ifdef CFG_RADAR_CHIRP_SWCTRL_EN */
