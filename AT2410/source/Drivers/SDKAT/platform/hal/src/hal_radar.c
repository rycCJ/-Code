/**
 *******************************************************************************
 * @file    hal_radar.c
 * @author  Airtouch Software Team
 * @brief   Radar HAL driver
 *******************************************************************************
 * @copyright Copyright (c) 2023, Airtouching Intelligence Technology.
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

/* Include ---------------------------------------------------------------*/
#include "hal_radar.h"
#include "hal_clock.h"
#include "at2410.h"
#include "clock.h"
#include "pmu.h"
#include "gpio.h"
#include "hal_timer.h"
#include "dc_cal.h"
#ifdef CFG_RADAR_RANDOM
#include "atlog.h"
#endif

#include "stdlib.h"
#include "spi_flash_drv.h"
#include "radar.h"

/* Private define ---------------------------------------------------------------*/

#define DCOC_CALIBRATION

#define RADAR_SWEEP_FREQ_MIN        23000U
#define RADAR_SWEEP_FREQ_MAX        27000U

#define RADAR_HOP_INTERVAL          50U
#define RADAR_HOP_RANGE             2U

/* Define the initial value of fall_step_num */
#define FALL_STEP_NUM_LARGE 9U
#define FALL_STEP_NUM_SMALL 7U

#ifdef CFG_RADAR_CHIRP_SWCTRL_EN
#define MIN_GAP_TIME_FOR_CHIRP_SWCTRL (10000u)
// #define CHIRP_IDLE_ULP_SEQUENCE_TEST    (1U)     /* Indicates whether the sequence test is enabled */
#define RELAY_PIN GPIO_AON_3 /* Select the pin that indicates the start and end time of the sweep frequency */
#else
#define MIN_GAP_TIME_FOR_CHIRP_SWCTRL (0xffffffffu)
#endif

// #define CFG_RADAR_FASTON_TIME_ALIGN_IDLE /* Indicate if faston_time is equal to idle_time */

typedef struct {
	void (*setter)(u32 value);
	u32 (*getter)(void);
} radar_param_func_t;

typedef struct {
	void (*setter)(u8 id, u32 value);
	u32 (*getter)(u8 id);
} radar_wave_param_func_t;

/* Private variable ---------------------------------------------------------------*/

static u32 m_uuid;

#ifdef CFG_RADAR_CHIRP_SWCTRL_EN
static u32 m_chirp_interval_us_reload_ticks;
static u32 m_chirp_rise_begin_reload_ticks; /* Next Chirp begin offset position. */
static u32 m_chirp_rise_end_reload_ticks;	/* First Chirp The offset position of the end time relative to the Frame Start. */
#endif /* #ifdef CFG_RADAR_CHIRP_SWCTRL_EN */

/* Private Function ---------------------------------------------------------------*/

/* CAUTION: map this func to radar_param list, do not change sequence! */
static const radar_param_func_t radar_param_func[] = {
        {radar_ant_rx_num_set,                     radar_ant_rx_num_get                    },
        {radar_param_hpf1_gain_set,                radar_param_hpf1_gain_get               },
        {radar_param_hpf1_freq_set,                radar_param_hpf1_freq_get               },
        {radar_param_hpf2_gain_set,                radar_param_hpf2_gain_get               },
        {radar_param_hpf2_freq_set,                radar_param_hpf2_freq_get               },
        {radar_param_lpf_gain_set,                 radar_param_lpf_gain_get                },
        {radar_param_lpf_freq_set,                 radar_param_lpf_freq_get                },
        {radar_frame_repeat_times_set,             radar_frame_repeat_times_get            },
        {radar_frame_interval_set,                 radar_frame_interval_get                },
        {radar_tx_gain_set,                        radar_tx_gain_get                       },
};

static const radar_wave_param_func_t m_radar_wave_getter[] = {
        {NULL,                                   radar_chirp_band_width_get            },
        {radar_chirp_profile_start_freq_khz_set, radar_chirp_profile_start_freq_khz_get},
};

static bool is_rfe_low_range(const radar_profile_t *profile)
{
	bool has_low = false;
	bool has_high = false;
	/* NOTE: 2410 is designed as low freq priority, so bw is set to 23-26 when both are configured */
	for (u8 i = 0; i < CHIRP_PROFILE_NUM; i++) {
		if (profile->chirp[i].start_freq_mhz == 0U) {
			/* CAUTION: Unused chirp must be set to 0! */
			continue;
		}
		if (profile->chirp[i].start_freq_mhz < 24000U) {
			has_low = true;
			break;
		}
		if (((profile->chirp[i].start_freq_mhz * 1000U) +
		     (profile->chirp[i].rise_step_freq_khz * profile->chirp[i].rise_step_num)) > 26000000U) {
			has_high = true;
		}
	}
	return (has_low || !has_high);
}

__STATIC_INLINE void get_rfe_cfg(const radar_profile_t *profile, rfe_cfg_t *rfe_cfg)
{
	rfe_cfg->mode = (is_rfe_low_range(profile) == TRUE) ? RFE_BW_23_26 : RFE_BW_24_27;
	rfe_cfg->tx_gain = profile->rfe.tx_gain;
	rfe_cfg->rx_cfg = profile->rfe.rx_cfg;
}

__STATIC_INLINE void get_tx_cfg(u8 idx, const radar_profile_t *profile, tx_profile_t *tx_cfg)
{
	tx_cfg->chirp_num = profile->tx[idx].chirp_num;
	tx_cfg->tx_bpm = profile->tx[idx].tx_bpm;
	tx_cfg->tx_phase = profile->tx[idx].tx_phase_shift_start;
}

__STATIC_INLINE void get_filter_cfg(const radar_profile_t *profile, radar_filter_cfg_t *filter_cfg)
{
	filter_cfg->rate = profile->filter.rate;
	filter_cfg->rx_num = profile->rfe.rx_cfg.rx_num;
	filter_cfg->chirp_size = profile->filter.chirp_size;
	filter_cfg->sample_delay = profile->filter.sample_delay;
	filter_cfg->filter_delay = profile->filter.filter_delay;

	filter_cfg->rx1_phase = RADAR_RX_PHASE_0_DEGREE;
	filter_cfg->rx2_phase = RADAR_RX_PHASE_0_DEGREE;
}

__STATIC_INLINE void get_chirp_cfg(u8 idx, const radar_profile_t *profile, chirp_profile_t *chirp_cfg)
{
	chirp_cfg->start_freq_mhz = profile->chirp[idx].start_freq_mhz;
	chirp_cfg->chirp_num = profile->chirp[idx].chirp_num;
	chirp_cfg->rise_step_time = profile->chirp[idx].rise_step_time;
	chirp_cfg->rise_step_freq_khz = profile->chirp[idx].rise_step_freq_khz;
	chirp_cfg->rise_step_num = profile->chirp[idx].rise_step_num;

	/* NOTE: Default half fall, linear fall is deprecated */
	/* The fall and jump settings are based on the appropriate values derived from tests */
	chirp_cfg->fall_step_freq_khz = 0U;
	chirp_cfg->fall_mode = FALL_MODE_HALF;
	chirp_cfg->fall_step_time = 80U;
	if ((chirp_cfg->rise_step_num * chirp_cfg->rise_step_freq_khz) > 2000000U) {
		chirp_cfg->fall_step_num = FALL_STEP_NUM_LARGE;
	} else {
		chirp_cfg->fall_step_num = FALL_STEP_NUM_SMALL;
	}
	/* NOTE: jump not used for 2410 */
	chirp_cfg->jump_to_freq_mhz = 0U;
	chirp_cfg->jump_wait_time = 0U;

	/* NOTE: Fall-time strategy */
	u32 max_faston_time = 0xff << 3; /* convert unit from 0.1us to 12.ns */
#ifdef PRJ_NEARFIELD_230MHz
	if ((profile->chirp[idx].gap_time > max_faston_time) &&
		((profile->chirp[idx].gap_time - max_faston_time) > (chirp_cfg->fall_step_time * chirp_cfg->fall_step_num))) {
		chirp_cfg->fall_step_num = (profile->chirp[idx].gap_time - max_faston_time) / chirp_cfg->fall_step_time;
	}
#else
	if ((profile->chirp[idx].gap_time <= MIN_GAP_TIME_FOR_CHIRP_SWCTRL) && (profile->chirp[idx].gap_time > max_faston_time) &&
		((profile->chirp[idx].gap_time - max_faston_time) > (chirp_cfg->fall_step_time * chirp_cfg->fall_step_num))) {
		chirp_cfg->fall_step_num = (profile->chirp[idx].gap_time - max_faston_time) / chirp_cfg->fall_step_time;
	}
#endif
	if (chirp_cfg->fall_step_num < FALL_STEP_NUM_SMALL) {
		chirp_cfg->fall_step_num = FALL_STEP_NUM_SMALL;
	}

	u32 fall_time = (chirp_cfg->fall_step_time * chirp_cfg->fall_step_num) + chirp_cfg->jump_wait_time;
	u32 gap_time_min = fall_time + IDLE_TIME_TICK_MIN;
	if (0U == profile->chirp[idx].gap_time) {
		chirp_cfg->idle_time = 0U;
	} else if (profile->chirp[idx].gap_time > gap_time_min) {
		chirp_cfg->idle_time = profile->chirp[idx].gap_time - fall_time;
	} else {
		chirp_cfg->idle_time = IDLE_TIME_TICK_MIN;
	}
}

__STATIC_INLINE void get_subfrm_cfg(u8 idx, const radar_profile_t *profile, subframe_profile_t *subfrm_cfg)
{
	subfrm_cfg->chirp_start_id = profile->subfrm[idx].chirp_start_id;
	subfrm_cfg->chirp_end_id = profile->subfrm[idx].chirp_end_id;
	subfrm_cfg->tx_start_id = profile->subfrm[idx].tx_start_id;
	subfrm_cfg->tx_end_id = profile->subfrm[idx].tx_end_id;
	subfrm_cfg->repeat_times = profile->subfrm[idx].repeat_times;
	subfrm_cfg->subfrm_delay_us = profile->subfrm[idx].subfrm_delay_us;

	subfrm_cfg->bpm_en = profile->subfrm[idx].bpm_en;
	subfrm_cfg->bpm_rst = 0x1U;
	subfrm_cfg->bpm_seed = hal_radar_uuid_get();
}

__STATIC_INLINE void get_frame_cfg(const radar_profile_t *profile, frame_cfg_t *frm_cfg)
{
	u32 i;

	frm_cfg->repeat_times = profile->frame.repeat_times;
	frm_cfg->interval_us = profile->frame.interval_us;
	for (i = 0U; i < SUB_FRAME_NUM; i++) {
		frm_cfg->subfrm_id[i] = profile->frame.subfrm_id[i];
	}
	frm_cfg->subfrm_num = profile->frame.subfrm_num;

	frm_cfg->bpm_seed = hal_radar_uuid_get();
}

__STATIC_INLINE u8 get_faston_time(u32 idle_time)
{
	u8 faston_time;
	idle_time >>= 3; /* convert unit from 12.ns to 0.1us */

#ifndef CFG_RADAR_FASTON_TIME_ALIGN_IDLE
	if (idle_time <= IDLE_TIME_MIN) {
		faston_time = FASTON_TIME_MIN;
	} else if (idle_time > (0xFFU + IF_SETUP_TIME)) {
		faston_time = 0xFFU;
	} else {
		faston_time = (u8)(idle_time - IF_SETUP_TIME);
	}
#else
	if (idle_time > 0xFFU) {
		faston_time = 0xFFU;
	} else {
		faston_time = (u8)idle_time;
	}
#endif

	return faston_time;
}

#ifdef DCOC_CALIBRATION
static u8 radar_dc_calibration(void)
{
	u8 ret;
	cal_init_t cal_init = {
#ifndef CFG_POWER_DRIVE_LOW
	        .frame_delay_us = 10,
#else
	        .frame_delay_us = 4000,
#endif
	        .radar_rx_en = 1,
	        .radar_tx_en = 1,
	        .temp_buff = 0x20020000,
	};
	dc_cal_init(&cal_init);
	ret = dc_cal();

	return ret;
}
#endif

#ifdef CFG_RADAR_RANDOM
#include <stdlib.h>

static u32 radar_random_startfreq(u32 start_freq, u32 stop_freq, u32 freq_num)
{
	u32 rand_freq = 0;
	u8 uuid[8] = { 0 };
	u32 uuid_32bit = 0;
	u32 rand_num = 0;

	radar_drv_get_uuid(uuid);
#if 0
	uuid_32bit = (uuid[3] << 24) | (uuid[2] << 16) | (uuid[1] << 8) | uuid[0];
	logi("uuid_32bit: 0x%x\r\n", uuid_32bit);

	srand(uuid_32bit);
	rand_num = rand() % freq_num;
#else
	for (int i = 0 ; i < 8; i++) {
		uuid_32bit += uuid[i];
	}
	rand_num = uuid_32bit % freq_num;
#endif

	rand_freq = start_freq + rand_num * ((stop_freq - start_freq + 1) / freq_num);
	if (rand_freq >= RADAR_SWEEP_FREQ_MAX * 1000) {
		rand_freq = start_freq;
	}

	return rand_freq;
}
#endif

u32 hal_radar_uuid_get(void)
{
	return m_uuid;
}

static void hal_radar_uuid_init(void)
{
	u8 uuid[8] = {0};

	spi_flash_init();

	radar_drv_get_uuid(uuid);
	m_uuid = (u32)((uuid[3] << 24) | (uuid[2] << 16) | (uuid[1] << 8) | uuid[0]);
	srand(m_uuid);
}

#ifdef CFG_RADAR_CHIRP_SWCTRL_EN
static void chirp_rise_begin_timer_cb(void *arg)
{
	radar_chirp_state_wait(CHIRP_FALL);
#ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST
	gpio_toggle(RELAY_PIN);
#endif /* #ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST */

	radar_chirp_swctrl_rise_begin();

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

	radar_chirp_swctrl_rise_end();

#ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST
	gpio_toggle(RELAY_PIN);
#endif /* #ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST */
}
#endif /* #ifdef CFG_RADAR_CHIRP_SWCTRL_EN */

/* Public Function ----------------------------------------------------------------*/

u8 hal_radar_init(const radar_profile_t *profile, radar_init_mode_t mode)
{
	rfe_cfg_t rfe_cfg;
	tx_profile_t tx_cfg;
	radar_filter_cfg_t filter_cfg;
	chirp_profile_t chirp_cfg;
	subframe_profile_t subfrm_cfg;
	frame_cfg_t frm_cfg;
	radar_filter_dma_cfg_t filter_dma_cfg = {0};
	u8 i;
	u32 min_chirp_idle = 0xFFFFFFFFU;
	u8 ret = E_OK;

	delay_us(1u);	/* For spi_flash */
	hal_radar_uuid_init();

	sys_clk_enable_radar();

	ret |= pmu_mode_set(PMU_MODE_SEL);

#if (PMU_MODE_SEL == PMU_MODE_LDO)
	delay_ms(25);
#endif

	for (i = 0U; i < TX_PROFILE_NUM; i++) {
		get_tx_cfg(i, profile, &tx_cfg);
		radar_tx_profile_config(i, &tx_cfg);
	}

	for (i = 0U; i < CHIRP_PROFILE_NUM; i++) {
		get_chirp_cfg(i, profile, &chirp_cfg);
#ifdef CFG_RADAR_RANDOM
		u32 start_freq_khz;
		if ((chirp_cfg.start_freq_mhz != 0) && (i != 5)) { /* the chirp5 is only applied to the EOL test. */
			start_freq_khz = radar_random_startfreq(chirp_cfg.start_freq_mhz * 1000,
			(chirp_cfg.start_freq_mhz + RADAR_HOP_RANGE) * 1000, RADAR_HOP_RANGE * 1000 / RADAR_HOP_INTERVAL);
			//printf("chirp_num=%d, start_freq_khz=%u\r\n", i, start_freq_khz);
		}
#endif
		radar_chirp_profile_config(i, &chirp_cfg);
#ifdef CFG_RADAR_RANDOM
		radar_chirp_profile_start_freq_khz_set(i, start_freq_khz);
#endif
		min_chirp_idle = ((chirp_cfg.idle_time > 0U) && (chirp_cfg.idle_time < min_chirp_idle))
		                         ? chirp_cfg.idle_time
		                         : min_chirp_idle;
	}

#if defined(CFG_FRAME_INTERVAL_RANDOM)
	radar_frame_interval_random_ctrl_en(FRM_INTVL_STEP, FRM_INTVL_STEP_CNT);
#endif

	for (i = 0U; i < SUB_FRAME_NUM; i++) {
		get_subfrm_cfg(i, profile, &subfrm_cfg);
		radar_subframe_profile_config(i, &subfrm_cfg);
	}

	get_frame_cfg(profile, &frm_cfg);
	radar_frame_config(&frm_cfg);

	radar_faston_time_set(get_faston_time(min_chirp_idle));

	get_filter_cfg(profile, &filter_cfg);
	radar_filter_cfg(&filter_cfg);

	filter_dma_cfg.dma_en = 0U;
	radar_filter_dma_cfg(&filter_dma_cfg);

	get_rfe_cfg(profile, &rfe_cfg);
	if (RADAR_INIT_NORMAL == mode) {
		radar_init(&rfe_cfg);
	} else {
		radar_init_afc(&rfe_cfg);
	}

#ifdef DCOC_CALIBRATION
	ret |= radar_dc_calibration();
#endif

	return ret;
}

u8 hal_radar_burst_init(radar_rx_num_t rx_num)
{
	sys_clk_enable_radar();
	radar_burst_init(rx_num);

	return E_OK;
}

void hal_radar_stop(void)
{
	radar_frame_stop();
	radar_tx_pa_off();
	radar_rf_pwr_off();
}

void hal_radar_start(void)
{
	radar_rf_pwr_on();
	radar_tx_pa_on();
	radar_frame_start();
}

u8 hal_radar_deinit(void)
{
	sys_clk_disable_radar();
	return E_OK;
}

void hal_radar_lp_start(void)
{
	u8 lp_timer_advance = 0U; /* Time advance value(us) for rf start */
	timer_id_t timer_id;
	timer_cfg_t timer_cfg = {0U};

	timer_id = radar_lp_timer_get();

	if(timer_id == TIMER_ID_INVALID) {
		(void)hal_timer_get_free(&timer_id);
		if(timer_id == TIMER_ID_INVALID) {
			printf("Error : timer_id == TIMER_ID_INVALID \n");
			while(1);
		} else {
			// printf("lp_timer_id  = %x \r\n", timer_id);
			timer_cfg.source = TIMER_SOURCE_SYSTEM;
			timer_cfg.value_mode = TIMER_VALUE_DEC;
			timer_cfg.start = 0U;
			timer_cfg.irq_en = 1U;
			hal_timer_init(timer_id, &timer_cfg);
		}
	}

	radar_lp_init((u8)timer_id, lp_timer_advance);
}

void hal_radar_lp_stop(void)
{
	radar_lp_pause();
}

void hal_radar_ulp_start(void)
{
	radar_ulp_init();
}

void hal_radar_ulp_stop(void)
{
	radar_ulp_deinit();
}

u8 hal_radar_param_set(radar_param_t param, u32 value)
{
	u8 ret = E_OK;
	if(param >= sizeof(radar_param_func) / sizeof(radar_param_func_t)) {
		return E_ID;
	}

	if (NULL != radar_param_func[param].setter) {
		radar_param_func[param].setter(value);
	} else {
		ret = E_ACCES;
	}

	return ret;
}

u8 hal_radar_param_get(radar_param_t param, u32 *value)
{
	u8 ret = E_OK;
	if(param >= sizeof(radar_param_func) / sizeof(radar_param_func_t)) {
		return E_ID;
	}

	if (NULL != radar_param_func[param].getter) {
		*value = radar_param_func[param].getter();
	} else {
		ret = E_ACCES;
	}

	return ret;
}

u8 hal_radar_wave_param_set(radar_wave_param_t param, u8 id, u32 value)
{
	u8 ret = E_OK;
	if(param >= sizeof(m_radar_wave_getter) / sizeof(radar_wave_param_func_t)) {
		return E_ID;
	}

	if (NULL != m_radar_wave_getter[param].setter) {
		m_radar_wave_getter[param].setter(id, value);
	} else {
		ret = E_ACCES;
	}

	return ret;
}

u8 hal_radar_wave_param_get(radar_wave_param_t param, u8 id, u32* value)
{
	u8 ret = E_OK;

	if(param >= sizeof(m_radar_wave_getter) / sizeof(radar_wave_param_func_t)) {
		return E_ID;
	}
	if ((NULL != m_radar_wave_getter[param].getter) && (NULL != value)) {
		*value = m_radar_wave_getter[param].getter(id);
	} else {
		ret = E_ACCES;
	}

	return ret;
}

#ifdef CFG_RADAR_CHIRP_SWCTRL_EN
void hal_radar_chirp_swctrl_timer_init(u8 id, const radar_profile_t *profile)
{
	u32 chirp_interval_us = 0U;
	timer_id_t chirp_rise_begin_timer_id;
	timer_id_t chirp_rise_end_timer_id;
	timer_cfg_t timer_cfg = {0U};

	if (profile->chirp[id].gap_time < MIN_GAP_TIME_FOR_CHIRP_SWCTRL) {
		printf("Error : profile->chirp[id].gap_time INVALID \n");
		for (;;) {}
	}

#ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST
	/* gpio_init */
	gpio_cfg_t gpio_cfg = {
		.mode = GPIO_MODE_OUTPUT,
		.pull = GPIO_PULL_NONE,
		.af = (gpio_af_t)0U,
	};
	gpio_init(RELAY_PIN, &gpio_cfg);
	gpio_set_value(RELAY_PIN, 1U);
	gpio_set_value(RELAY_PIN, 0U);
#endif /* #ifdef CHIRP_IDLE_ULP_SEQUENCE_TEST */

	/* timer reload */
	u32 rise_begin_offset = 100U;
	u32 rise_end_offset = 0U;
	u32 rise_step_time_code = profile->chirp[id].rise_step_time * profile->chirp[id].rise_step_num;
	chirp_interval_us = (rise_step_time_code + profile->chirp[id].gap_time) * (CHIRP_TIME_UNIT / 1000U);
	m_chirp_interval_us_reload_ticks = chirp_interval_us * ((u32)hal_get_system_clk() / 1000000U);
	m_chirp_rise_begin_reload_ticks = m_chirp_interval_us_reload_ticks - rise_begin_offset * ((u32)hal_get_system_clk() / 1000000U); /* Offset is a lead */
	m_chirp_rise_end_reload_ticks = ((rise_step_time_code - rise_end_offset) * CHIRP_TIME_UNIT / 1000U) * ((u32)hal_get_system_clk() / 1000000U);

	// delay_ms(10U);
	// printf("chirp profile id :%d \n",id);
	// printf("chirp_interval_us :0d%d \n",chirp_interval_us);
	// printf("m_chirp_interval_us_reload_ticks :0d%d \n",m_chirp_interval_us_reload_ticks);
	// printf("m_chirp_rise_begin_reload_ticks :0d%d \n",m_chirp_rise_begin_reload_ticks);
	// printf("m_chirp_rise_end_reload_ticks :0d%d \n",m_chirp_rise_end_reload_ticks);
	// delay_ms(10U);

	radar_chirp_swctrl_rise_begin_reload_ticks_set(m_chirp_rise_begin_reload_ticks);
	radar_chirp_swctrl_rise_end_reload_ticks_set(m_chirp_rise_end_reload_ticks);

	sys_clk_enable_timer0();
	sys_clk_enable_timer1();
	sys_clk_enable_timer2();
	sys_clk_enable_timer3();

	(void)hal_timer_get_free(&chirp_rise_begin_timer_id);
	if(chirp_rise_begin_timer_id == TIMER_ID_INVALID) {
		printf("Error : timerS_id == TIMER_ID_INVALID \n");
		while(1);
	} else {
		radar_chirp_swctrl_rise_begin_timer_id_set(chirp_rise_begin_timer_id);
		// printf("chirp_rise_begin_timer_id  = %x \r\n", chirp_rise_begin_timer_id);

		timer_cfg.source = TIMER_SOURCE_SYSTEM;
		timer_cfg.value_mode = TIMER_VALUE_DEC;
		timer_cfg.start = 0U;
		timer_cfg.irq_en = 1U;
		timer_cfg.reload = m_chirp_interval_us_reload_ticks / (hal_get_system_clk() / 1000000U);		//reload will hal_timer_us_to_ticks
		timer_cfg.cb = chirp_rise_begin_timer_cb;
		hal_timer_init(chirp_rise_begin_timer_id, &timer_cfg);
	}

	(void)hal_timer_get_free(&chirp_rise_end_timer_id);
	if(chirp_rise_end_timer_id == TIMER_ID_INVALID) {
		printf("Error : timer_id == TIMER_ID_INVALID \n");
		while(1);
	} else {
		radar_chirp_swctrl_rise_end_timer_id_set(chirp_rise_end_timer_id);
		// printf("chirp_rise_end_timer_id  = %x \r\n", chirp_rise_end_timer_id);

		timer_cfg.source = TIMER_SOURCE_SYSTEM;
		timer_cfg.value_mode = TIMER_VALUE_DEC;
		timer_cfg.start = 0U;
		timer_cfg.irq_en = 1U;
		timer_cfg.reload = m_chirp_interval_us_reload_ticks / (hal_get_system_clk() / 1000000U);		//reload will hal_timer_us_to_ticks
		timer_cfg.cb = chirp_rise_end_timer_cb;
		hal_timer_init(chirp_rise_end_timer_id, &timer_cfg);
	}
}
#endif /* #ifdef CFG_RADAR_CHIRP_SWCTRL_EN */
