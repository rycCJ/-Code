/**
 *******************************************************************************
 * @file    hal_radar_ulp.c
 * @author  Airtouch Software Team
 * @brief   Firmware Software version
 *******************************************************************************
 * @copyright Copyright (c) 2025, Airtouching Intelligence Technology.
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

/*******************************************************************************
**                     Includes                                               **
*******************************************************************************/
#include "hal_radar_ulp.h"

#ifdef CFG_RADAR_ULP_EN
/* Exported constants --------------------------------------------------------*/
#define MIN_GAP_TIME_FOR_RADARULP (10000u)

/* --global functions---------------------------------------------------------*/

static u32 m_chirp_interval_reload_ticks;
static u32 m_chirp_rise_begin_reload_ticks;//Next Chirp begin offset position
static u32 m_chirp_rise_end_reload_ticks;//First Chirp The offset position of the end time relative to the Frame Start

static void chirp_rise_begin_timer_cb(void *arg)
{
	radar_chirp_state_wait(CHIRP_FALL);
#ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST
	gpio_toggle(RELAY_PIN);
#endif /* #ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST */

	radar_ulp_chirp_rise_begin();

#ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST
	gpio_toggle(RELAY_PIN);
#endif /* #ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST */
}

static void chirp_rise_end_timer_cb(void *arg)
{
	radar_chirp_state_wait(CHIRP_RISE);
#ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST
	gpio_toggle(RELAY_PIN);
#endif /* #ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST */

	radar_ulp_chirp_rise_end();

#ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST
	gpio_toggle(RELAY_PIN);
#endif /* #ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST */
}

void hal_radar_chirpTimerInit(u8 id, const radar_profile_t *profile)
{
	u32 Chirp_Interval = 0;
	timer_id_t chirp_rise_begin_timer_id;
	timer_id_t chirp_rise_end_timer_id;
	timer_cfg_t timer_cfg = {0U};

#ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST
	/* gpio_init */
	gpio_cfg_t gpio_cfg = {
		.mode = GPIO_MODE_OUTPUT,
		.pull = GPIO_PULL_NONE,
		.af = (gpio_af_t)0,
	};
	gpio_init(RELAY_PIN, &gpio_cfg);
	gpio_set_value(RELAY_PIN, 1u);
	gpio_set_value(RELAY_PIN, 0u);
#endif /* #ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST */

	/* timer reload */
	Chirp_Interval = profile->chirp[id].rise_step_time * profile->chirp[id].rise_step_num + profile->chirp[id].gap_time;
	m_chirp_interval_reload_ticks = Chirp_Interval / 80U * (hal_get_system_clk() / 1000000U) ; 	 /* NOTE:80u 'unit is M */
	m_chirp_rise_begin_reload_ticks = m_chirp_interval_reload_ticks - 200*40;	// Next Chirp begin offset position, 40 for m_clk_mcu.
	m_chirp_rise_end_reload_ticks = profile->chirp[id].rise_step_time * profile->chirp[id].rise_step_num / 80U * (hal_get_system_clk() / 1000000U) + 0 *40;

	// printf("chirp profile id :%d \n",id);
	// printf("Chirp_Interval :0d%d \n",Chirp_Interval);
	// printf("m_chirp_interval_reload_ticks :0d%d \n",m_chirp_interval_reload_ticks);
	// printf("m_chirp_rise_begin_reload_ticks :0d%d \n",m_chirp_rise_begin_reload_ticks);
	// printf("m_chirp_rise_end_reload_ticks :0d%d \n",m_chirp_rise_end_reload_ticks);
	// delay_ms(10);

	radar_ulp_chirp_rise_begin_reload_ticks_set(m_chirp_rise_begin_reload_ticks);
	radar_ulp_chirp_rise_end_reload_ticks_set(m_chirp_rise_end_reload_ticks);

	sys_clk_enable_timer0();
	sys_clk_enable_timer1();
	sys_clk_enable_timer2();
	sys_clk_enable_timer3();

	(void)hal_timer_get_free(&chirp_rise_begin_timer_id);
	if(chirp_rise_begin_timer_id == TIMER_ID_INVALID) {
		printf("Error : timerS_id == TIMER_ID_INVALID \n");
		while(1);
	} else {
		radar_ulp_chirp_rise_begin_timer_id_set(chirp_rise_begin_timer_id);
		// printf("chirp_rise_begin_timer_id  = %x \r\n", chirp_rise_begin_timer_id);

		timer_cfg.source = TIMER_SOURCE_SYSTEM;
		timer_cfg.value_mode = TIMER_VALUE_DEC;
		timer_cfg.start = 0U;
		timer_cfg.irq_en = 1U;
		timer_cfg.reload = m_chirp_interval_reload_ticks / (hal_get_system_clk() / 1000000U);		//reload will hal_timer_us_to_ticks
		timer_cfg.cb = chirp_rise_begin_timer_cb;
		hal_timer_init(chirp_rise_begin_timer_id, &timer_cfg);
	}

	(void)hal_timer_get_free(&chirp_rise_end_timer_id);
	if(chirp_rise_end_timer_id == TIMER_ID_INVALID) {
		printf("Error : timer_id == TIMER_ID_INVALID \n");
		while(1);
	} else {
		radar_ulp_chirp_rise_end_timer_id_set(chirp_rise_end_timer_id);
		// printf("chirp_rise_end_timer_id  = %x \r\n", chirp_rise_end_timer_id);

		timer_cfg.source = TIMER_SOURCE_SYSTEM;
		timer_cfg.value_mode = TIMER_VALUE_DEC;
		timer_cfg.start = 0U;
		timer_cfg.irq_en = 1U;
		timer_cfg.reload = m_chirp_interval_reload_ticks / (hal_get_system_clk() / 1000000U);		//reload will hal_timer_us_to_ticks
		timer_cfg.cb = chirp_rise_end_timer_cb;
		hal_timer_init(chirp_rise_end_timer_id, &timer_cfg);
	}
}

void hal_radar_ulp_init(void)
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


	if(profile.subfrm[profile.frame.subfrm_id[0]].chirp_start_id == profile.subfrm[profile.frame.subfrm_id[0]].chirp_end_id) {
		radar_ulp_onoff_set(true);

		if(profile.chirp[profile.subfrm[profile.frame.subfrm_id[0]].chirp_start_id].gap_time < MIN_GAP_TIME_FOR_RADARULP)
		{
			printf("Error: gap_time < MIN_GAP_TIME_FOR_RADARULP ! \r\n");
			while(1);
		}

		hal_radar_chirpTimerInit(profile.subfrm[profile.frame.subfrm_id[0]].chirp_start_id, &profile);

		radar_irq_enable(true, RADAR_IRQ_FRAME_START | RADAR_IRQ_FRAME_END);
	} else {
		printf("Error: Not suitable for multi-chirp-profile projects! \r\n");
		while(1);
	}
}

#endif /* #ifdef CFG_RADAR_ULP_EN */
