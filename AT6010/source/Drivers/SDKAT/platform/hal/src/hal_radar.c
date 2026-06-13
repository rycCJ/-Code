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


#include "hal_radar.h"
#include "hal_radar_ulp.h"
#include "at6010.h"
#include "clock.h"
#include "hal_timer.h"
#ifdef CFG_RADAR_RANDOM
#include "atlog.h"
#endif
#include "radar.h"
#include "spi_flash_drv.h"
#include <stdlib.h>

#define RADAR_SWEEP_FREQ_MIN        59000U
#define RADAR_SWEEP_FREQ_MAX        64000U

static u32 m_uuid;

typedef struct {
	void (*setter)(u32 value);
	u32 (*getter)(void);
} radar_param_func_t;

/* CAUTION: map this func to radar_param list, do not change sequence! */
static const radar_param_func_t radar_param_func[] = {
        {radar_ant_rx_num_set,         radar_ant_rx_num_get        },
        {radar_param_hpf1_gain_set,    radar_param_hpf1_gain_get   },
        {radar_param_hpf1_freq_set,    radar_param_hpf1_freq_get   },
        {radar_param_hpf2_gain_set,    radar_param_hpf2_gain_get   },
        {radar_param_hpf2_freq_set,    radar_param_hpf2_freq_get   },
        {radar_param_lpf_gain_set,     radar_param_lpf_gain_get    },
        {radar_param_lpf_freq_set,     radar_param_lpf_freq_get    },
        {radar_frame_repeat_times_set, radar_frame_repeat_times_get},
        {radar_frame_interval_set,     radar_frame_interval_get    }
};

static u32 get_min_chirp_start_freq_mhz(const radar_profile_t *profile)
{
	u32 freq = RADAR_SWEEP_FREQ_MAX;
	for (u8 i = 0; i < CHIRP_PROFILE_NUM; i++) {
		if ((profile->chirp[i].start_freq_mhz < freq) && (profile->chirp[i].start_freq_mhz != 0U)) {
			freq = profile->chirp[i].start_freq_mhz;
		}
	}
	return freq;
}

static u32 get_max_chirp_stop_freq_mhz(const radar_profile_t *profile)
{
	u32 freq = RADAR_SWEEP_FREQ_MIN;
	u32 stop_freq_mhz;
	for (u8 i = 0; i < CHIRP_PROFILE_NUM; i++) {
		stop_freq_mhz = (profile->chirp[i].start_freq_mhz) +
		                ((profile->chirp[i].rise_step_freq_khz * profile->chirp[i].rise_step_num)/1000u);
		if ((stop_freq_mhz > freq) && (profile->chirp[i].start_freq_mhz != 0U)) {
			freq = stop_freq_mhz;
		}
	}
	return freq;
}

static bool is_rfe_1g_range(const radar_profile_t *profile)
{
	bool ret = TRUE;
	u32 max_stop_freq = get_max_chirp_stop_freq_mhz(profile);
	u32 min_start_freq = get_min_chirp_start_freq_mhz(profile);
	u32 bw = max_stop_freq - min_start_freq;

	if ((get_max_chirp_stop_freq_mhz(profile) > 63000U) ||
	    ((get_max_chirp_stop_freq_mhz(profile) - get_min_chirp_start_freq_mhz(profile)) > 1000U)) {
		ret = FALSE;
	}
	return ret;
}

static u32 get_center_freq(const radar_profile_t *profile)
{
	u32 freq = (get_max_chirp_stop_freq_mhz(profile) + get_min_chirp_start_freq_mhz(profile)) / 2U;
	return freq;
}

__STATIC_INLINE void get_rfe_cfg(const radar_profile_t *profile, rfe_cfg_t *rfe_cfg)
{
	rfe_cfg->mode = (is_rfe_1g_range(profile) == TRUE) ? RFE_BW_1G : RFE_BW_5G;
	rfe_cfg->center_freq_mhz = get_center_freq(profile);
	rfe_cfg->tx_gain = profile->rfe.tx_gain;
	rfe_cfg->rx_cfg = profile->rfe.rx_cfg;
}

__STATIC_INLINE void get_tx_cfg(u8 idx, const radar_profile_t *profile, tx_profile_t *tx_cfg)
{
	/* The tx profile parameters are not accessible, set fixed value. */
	(void)idx;
	(void)profile;
	tx_cfg->chirp_num = 1;
	tx_cfg->tx_bpm = TX_BPM_PHASE_0_DEGREE;
	tx_cfg->tx_phase = TX_PHASE_START_0_DEGREE;
}

__STATIC_INLINE void get_filter_cfg(const radar_profile_t *profile, radar_filter_cfg_t *filter_cfg)
{
	filter_cfg->rate = profile->filter.rate;
	filter_cfg->rx_num = profile->rfe.rx_cfg.rx_num;
	filter_cfg->chirp_size = profile->filter.chirp_size;
	filter_cfg->sample_delay = profile->filter.sample_delay;
	filter_cfg->filter_delay = profile->filter.filter_delay;

	/* The intf parameters are not accessible, set fixed value. */
	filter_cfg->intf_mode = NOISE_INTF_NA;
	filter_cfg->rx1_phase = RADAR_RX_PHASE_0_DEGREE;
	filter_cfg->rx2_phase = RADAR_RX_PHASE_0_DEGREE;
	filter_cfg->intf_para.count_diff_thA = 120;
	filter_cfg->intf_para.count_diff_thB = 120;
	filter_cfg->intf_para.count_value_thA = 4000;
	filter_cfg->intf_para.elim_value_thA = 2000;
	filter_cfg->intf_para.elim_diff_thB = 1000;
	filter_cfg->intf_para.elim_value_thC = 8000;
	filter_cfg->intf_para.elim_value_thD = 2000;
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
	chirp_cfg->fall_step_num = 6U;

	if ((chirp_cfg->rise_step_num * chirp_cfg->rise_step_freq_khz) > 2000000U) {
		chirp_cfg->jump_to_freq_mhz = chirp_cfg->start_freq_mhz + 2000U;
		chirp_cfg->jump_wait_time = 130U;
	} else {
		chirp_cfg->jump_to_freq_mhz = 0U;
		chirp_cfg->jump_wait_time = 0U;
	}

	/* NOTE: Fall-time strategy */
	u32 max_faston_time = 0xffu << 3u; /* convert unit from 0.1us to 12.ns */
	u32 fall_step_num_temp = 0u;
	if ((profile->chirp[idx].gap_time > max_faston_time) &&
		((profile->chirp[idx].gap_time - max_faston_time) > (chirp_cfg->fall_step_time * chirp_cfg->fall_step_num))) {
		/* Rounding up to avoid truncation error */
		fall_step_num_temp = (profile->chirp[idx].gap_time - max_faston_time +
							  chirp_cfg->fall_step_time - 1) /
							 chirp_cfg->fall_step_time;
	}
	if (fall_step_num_temp > chirp_cfg->fall_step_num) {
		chirp_cfg->fall_step_num = fall_step_num_temp;
	}
	/* NOTE: Fall-time strategy end */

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

	/* The bpm parameters are not accessible, set fixed value. */
	subfrm_cfg->bpm_en = 0U;
	subfrm_cfg->bpm_rst = 0U;
	subfrm_cfg->bpm_seed = 0U;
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

	/* The bpm parameters are not accessible, set fixed value. */
	frm_cfg->bpm_seed = 0U;
}

__STATIC_INLINE u8 get_faston_time(u32 idle_time)
{
	u8 faston_time;
	idle_time >>= 3; /* convert unit from 12.ns to 0.1us */
	if (idle_time < IDLE_TIME_MIN) {
		faston_time = FASTON_TIME_MIN;
	} else if (idle_time > (0xFFU + IF_SETUP_TIME)) {
		faston_time = 0xFFU;
	} else {
		faston_time = (u8)(idle_time - IF_SETUP_TIME);
	}
	return faston_time;
}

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

	rand_freq = start_freq + rand_num*((stop_freq - start_freq + 1)/freq_num);
	if (rand_freq >= RADAR_SWEEP_FREQ_MAX) {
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
	m_uuid = (uuid[3] << 24) | (uuid[2] << 16) | (uuid[1] << 8) | uuid[0];
	srand(m_uuid);
}

u8 hal_radar_init(const radar_profile_t *profile)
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
    volatile unsigned char *pucReg = (volatile unsigned char *)0x40103041;

	delay_us(1u);	/* For spi_flash */
	hal_radar_uuid_init();

	sys_clk_enable_radar();

	get_rfe_cfg(profile, &rfe_cfg);
	radar_init(&rfe_cfg);

	for (i = 0U; i < TX_PROFILE_NUM; i++) {
		get_tx_cfg(i, profile, &tx_cfg);
		radar_tx_profile_config(i, &tx_cfg);
	}

	for (i = 0U; i < CHIRP_PROFILE_NUM; i++) {
		get_chirp_cfg(i, profile, &chirp_cfg);
#ifdef CFG_RADAR_RANDOM
		if ((chirp_cfg.start_freq_mhz != 0) && (i != 5)) { /* the chirp5 is only applied to the EOL test. */
			chirp_cfg.start_freq_mhz = radar_random_startfreq(chirp_cfg.start_freq_mhz,
				(chirp_cfg.start_freq_mhz + (chirp_cfg.rise_step_freq_khz*chirp_cfg.rise_step_num) / 1000), 24);
			logi("chirp_num=%d, start_freq=%u\r\n", i, chirp_cfg.start_freq_mhz);
		}
#endif
		radar_chirp_profile_config(i, &chirp_cfg);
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
    
    *pucReg &= ~0x01;//dig_pll_vcobuf_extout_en = 0, 降低LO能量泄露,radarRfPwrOn()会置1，rfPwrOff()会清零
	return E_OK;
}

u8 hal_radar_burst_init(radar_rx_num_t rx_num)
{
	sys_clk_enable_radar();
	radar_burst_init(rx_num);

#ifdef CFG_RADAR_ULP_EN
	hal_radar_ulp_init();
#endif /* #ifdef CFG_RADAR_ULP_EN */

	return E_OK;
}

void hal_radar_stop(void)
{
	radar_tx_pa_off();
	radar_frame_stop();
	radarRfPwrOff(); //radar_rf_pwr_off();
}

void hal_radar_start(void)
{
	radarRfPwrOn(); //radar_rf_pwr_on();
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
	timer_id_t timer_id;
	timer_cfg_t timer_cfg = {0U};

	timer_id = radar_lp_timer_get();

	if(timer_id == TIMER_ID_INVALID) {
		(void)hal_timer_get_free(&timer_id);
		timer_cfg.source = TIMER_SOURCE_SYSTEM;
		timer_cfg.value_mode = TIMER_VALUE_DEC;
		timer_cfg.start = 0U;
		timer_cfg.irq_en = 1U;
		hal_timer_init(timer_id, &timer_cfg);
	}

	radar_lp_init((u8)timer_id);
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

	if (NULL != radar_param_func[param].getter) {
		*value = radar_param_func[param].getter();
	} else {
		ret = E_ACCES;
	}

	return ret;
}

/******************************************************************************
* 以下代码请勿修改
******************************************************************************/
#include "hal_radar.h"
#include "hal_common.h"
#include "cpu.h"
#include "common.h"
#include "pmu.h"
#include "at_types.h"
#include "at_common.h"
#include "radar.h"

#define LDO_DIGCORE_DIG_LDO_VCORE_VBIT_MSK     (0x07 << 0)
#define LDO_DIGCORE_DIG_LDO_VCORE_VBIT(x)      (x & LDO_DIGCORE_DIG_LDO_VCORE_VBIT_MSK)

#define CTRL000_DIG_RXRF1_MIXER_EN_MSK         (1 << 0)
#define CTRL000_DIG_RXRF1_MXBUF_EN_MSK         (1 << 1)
#define CTRL000_DIG_RXRF1_TIA_EN_MSK           (1 << 2)
#define CTRL000_DIG_RXRF1_CAL_EN_MSK           (1 << 3)    
#define CTRL000_DIG_RXRF1_FAST_ON_MSK          (1 << 4)
#define CTRL000_DIG_RXRF1_PD_PATH_EN_MSK       (1 << 5)
#define CTRL004_DIG_RXRF2_MIXER_EN_MSK         (1 << 0)
#define CTRL004_DIG_RXRF2_MXBUF_EN_MSK         (1 << 1)
#define CTRL004_DIG_RXRF2_TIA_EN_MSK           (1 << 2)
#define CTRL004_DIG_RXRF2_CAL_EN_MSK           (1 << 3)    
#define CTRL004_DIG_RXRF2_FAST_ON_MSK          (1 << 4)
#define CTRL004_DIG_RXRF2_PD_PATH_EN_MSK       (1 << 5)
#define CTRL008_DIG_RXBB1_EN_MSK               (1 << 0)
#define CTRL008_DIG_RXBB1_FAST_ON_REG_MSK      (1 << 1)
#define CTRL008_DIG_RXBB1_FAST_ON_DR_MSK       (1 << 2)
#define CTRL008_DIG_RXBB1_C_TRIM_HPF_MSK       (0x1F << 3)
#define CTRL00C_DIG_RXBB2_EN_MSK               (1 << 0)
#define CTRL00C_DIG_RXBB2_FAST_ON_REG_MSK      (1 << 1)
#define CTRL010_DIG_RX1_SDM_EN_MSK             (1 << 4)
#define CTRL010_DIG_RX1_SDM_FAST_ON_MSK        (1 << 6)
#define CTRL011_DIG_RX2_SDM_EN_MSK             (1 << 4)
#define CTRL011_DIG_RX2_SDM_FAST_ON_MSK        (1 << 6)
#define CTRL012_DIG_RX1_LDO_EN_MSK             (1 << 0)
#define CTRL012_DIG_RX1_LDO_FAST_ON_MSK        (1 << 1)
#define CTRL012_DIG_RX2_LDO_EN_MSK             (1 << 5)
#define CTRL012_DIG_RX2_LDO_FAST_ON_MSK        (1 << 6)
#define CTRL014_DIG_PA_FASTON_REG_MSK          (1 << 0)
#define CTRL014_DIG_PA_LDO_EN_MSK              (1 << 2)
#define CTRL014_DIG_PA_LDO_FASTON_MSK          (1 << 3)
#define CTRL01B_DIG_LO_DBL_EN_MSK              (1 << 0)
#define CTRL01C_DIG_LO_MUX_EXT_EN_MSK          (1 << 5)
#define CTRL01D_DIG_LO_MUX_VCO_EN_MSK          (1 << 6)
#define CTRL01E_DIG_LO_DBL_LDO_SLAVE_EN_MSK    (1 << 5)
#define CTRL01E_DIG_LO_MUX_LDO_SLAVE_EN_MSK    (1 << 6)
#define CTRL01E_DIG_LO_ADC_LDO_SLAVE_EN_MSK    (1 << 7)   
#define CTRL01F_DIG_AUX_BG_EN_MSK              (1 << 0)
#define CTRL021_DIG_AUX_IPTAT_LTC_EN_MSK       (1 << 0)
#define CTRL023_DIG_AUX_IPTAT_HTC_EN_MSK       (1 << 0)
#define CTRL023_DIG_AUX_IPTAT_ADJ_LO_PA_EN_MSK (1 << 1)
#define CTRL02A_DIG_PLL_CML_BIAS_EN_MSK        (1 << 2)
#define CTRL02A_DIG_PLL_DOUBLE_EN_MSK          (1 << 6)
#define CTRL02D_DIG_PLL_LDO_CP_EN_MSK          (1 << 6)
#define CTRL02D_DIG_PLL_LDO_CP_FSU_EN_MSK      (1 << 7)
#define CTRL02E_DIG_PLL_LDO_PFDNDIV_EN_MSK     (1 << 3)
#define CTRL02E_DIG_PLL_LDO_PFDNDIV_FSU_EN_MSK (1 << 4)
#define CTRL02F_DIG_PLL_LDO_VCO_EN_MSK         (1 << 0)
#define CTRL02F_DIG_PLL_LDO_VCO_FSU_EN_MSK     (1 << 1)
#define CTRL02F_DIG_PLL_LDO_VCOBUF_EN_MSK      (1 << 5)
#define CTRL02F_DIG_PLL_LDO_VCOBUF_FSU_EN_MSK  (1 << 6)
#define CTRL03B_DIG_PLL_NDIV_EN_MSK            (1 << 0)
#define CTRL03B_DIG_PLL_PFDCP_EN_MSK           (1 << 5)
#define CTRL03B_DIG_PLL_SDM_CLK_SEL_MSK        (1 << 6)  
#define CTRL03D_DIG_PLL_VCO_EN_MSK             (1 << 0)
#define CTRL03D_DIG_PLL_VCO_FASTON_EN_MSK      (1 << 1)
#define CTRL030_DIG_PLL_LOCAL_EN_MSK           (1 << 3)
#define CTRL030_DIG_PLL_LOCAL_BIAS_EN_MSK      (1 << 4)
#define CTRL040_DIG_PLL_VCOBUF_EN_MSK          (1 << 7)
#define CTRL041_DIG_PLL_VCOBUF_EXTOUT_EN_MSK   (1 << 0)
#define CTRL044_DIG_PLL_VCO_VATEMP_EN_MSK      (1 << 0)
#define CTRL044_DIG_PLL_LOOP_FASTON_EN_MSK     (1 << 1)

#define reg_rf6010_ctrl000                     (*((volatile unsigned char *)0x40103000))
#define reg_rf6010_ctrl004                     (*((volatile unsigned char *)0x40103004))
#define reg_rf6010_ctrl008                     (*((volatile unsigned char *)0x40103008))
#define reg_rf6010_ctrl00c                     (*((volatile unsigned char *)0x4010300c))
#define reg_rf6010_ctrl010                     (*((volatile unsigned char *)0x40103010))
#define reg_rf6010_ctrl011                     (*((volatile unsigned char *)0x40103011))
#define reg_rf6010_ctrl012                     (*((volatile unsigned char *)0x40103012))
#define reg_rf6010_ctrl014                     (*((volatile unsigned char *)0x40103014))
#define reg_rf6010_ctrl01b                     (*((volatile unsigned char *)0x4010301b))
#define reg_rf6010_ctrl01c                     (*((volatile unsigned char *)0x4010301c))
#define reg_rf6010_ctrl01d                     (*((volatile unsigned char *)0x4010301d))
#define reg_rf6010_ctrl01e                     (*((volatile unsigned char *)0x4010301e))
#define reg_rf6010_ctrl01f                     (*((volatile unsigned char *)0x4010301f))
#define reg_rf6010_ctrl021                     (*((volatile unsigned char *)0x40103021))
#define reg_rf6010_ctrl023                     (*((volatile unsigned char *)0x40103023))
#define reg_rf6010_ctrl02a                     (*((volatile unsigned char *)0x4010302a))
#define reg_rf6010_ctrl02d                     (*((volatile unsigned char *)0x4010302d))
#define reg_rf6010_ctrl02e                     (*((volatile unsigned char *)0x4010302e))
#define reg_rf6010_ctrl02f                     (*((volatile unsigned char *)0x4010302f))
#define reg_rf6010_ctrl030                     (*((volatile unsigned char *)0x40103030))
#define reg_rf6010_ctrl03b                     (*((volatile unsigned char *)0x4010303b))
#define reg_rf6010_ctrl03d                     (*((volatile unsigned char *)0x4010303d))
#define reg_rf6010_ctrl040                     (*((volatile unsigned char *)0x40103040))
#define reg_rf6010_ctrl041                     (*((volatile unsigned char *)0x40103041))
#define reg_rf6010_ctrl044                     (*((volatile unsigned char *)0x40103044))
#define reg_pmu_ldo_digcore                    (*((volatile unsigned char *)0x4010344f))

/*********************************************************************************************************
* 函数名：rfPwrInit
* 功能：  使能雷达射频相关电源
* 输入：  rx_num：需要使能的RX通道数，RADAR_RX_NUM_1=仅使能一个通道(RX1);RADAR_RX_NUM_2=使能RX1和RX2
* 返回：  无
*********************************************************************************************************/
ATTR_RAM_SECTION void rfPwrInit (radar_rx_num_t rx_num)
{
    //将Vcore 电压先提升再恢复
	critical_section_start();    
	/* Increase voltage of VCORE */
	u8 dig_core_val = reg_pmu_ldo_digcore;//hwp_pmu->ldo_digcore; /* backup vcore value */
    //pmu_set_dig_vcore(7); /* change voltage of MCU domain */
    dig_core_val &= ~LDO_DIGCORE_DIG_LDO_VCORE_VBIT_MSK; /* clear VCORE_BIT and set to 3 */
	dig_core_val |= LDO_DIGCORE_DIG_LDO_VCORE_VBIT(7);
	reg_pmu_ldo_digcore = dig_core_val;//hwp_pmu->ldo_digcore = dig_core_val;
    
	delay_us(1U);
    //rf_aux_en();
	reg_rf6010_ctrl01f |= CTRL01F_DIG_AUX_BG_EN_MSK;
    reg_rf6010_ctrl021 |= CTRL021_DIG_AUX_IPTAT_LTC_EN_MSK;
    reg_rf6010_ctrl023 |= CTRL023_DIG_AUX_IPTAT_HTC_EN_MSK;
	delay_us(2);

	/* Restore voltage of VCORE */
	// pmu_set_dig_vcore(3); /* change voltage of MCU domain (not-safe version, deprecated) */
	dig_core_val &= ~LDO_DIGCORE_DIG_LDO_VCORE_VBIT_MSK; /* clear VCORE_BIT and set to 3 */
	dig_core_val |= LDO_DIGCORE_DIG_LDO_VCORE_VBIT(3);
	reg_pmu_ldo_digcore = dig_core_val;//hwp_pmu->ldo_digcore = dig_core_val;
	critical_section_end();

    //rf_pll_ldo_faston_set();
    //rf_pll_core_faston_set();
	//rf_pll_ldo_en_set();
	//rf_pll_core_en_set();
    reg_rf6010_ctrl02d |= CTRL02D_DIG_PLL_LDO_CP_FSU_EN_MSK;
    reg_rf6010_ctrl02e |= CTRL02E_DIG_PLL_LDO_PFDNDIV_FSU_EN_MSK;
    reg_rf6010_ctrl02f |= CTRL02F_DIG_PLL_LDO_VCO_FSU_EN_MSK | CTRL02F_DIG_PLL_LDO_VCOBUF_FSU_EN_MSK;
    reg_rf6010_ctrl03d |= CTRL03D_DIG_PLL_VCO_FASTON_EN_MSK;
    reg_rf6010_ctrl044 |= CTRL044_DIG_PLL_LOOP_FASTON_EN_MSK;    
    reg_rf6010_ctrl02d |= CTRL02D_DIG_PLL_LDO_CP_EN_MSK;
    reg_rf6010_ctrl02e |= CTRL02E_DIG_PLL_LDO_PFDNDIV_EN_MSK;    
    reg_rf6010_ctrl02f |= CTRL02F_DIG_PLL_LDO_VCO_EN_MSK | CTRL02F_DIG_PLL_LDO_VCOBUF_EN_MSK;
    reg_rf6010_ctrl030 |= CTRL030_DIG_PLL_LOCAL_EN_MSK;
    reg_rf6010_ctrl01e |= CTRL01E_DIG_LO_DBL_LDO_SLAVE_EN_MSK | CTRL01E_DIG_LO_MUX_LDO_SLAVE_EN_MSK | CTRL01E_DIG_LO_ADC_LDO_SLAVE_EN_MSK;    
    reg_rf6010_ctrl023 |= CTRL023_DIG_AUX_IPTAT_ADJ_LO_PA_EN_MSK;
    reg_rf6010_ctrl02a |= CTRL02A_DIG_PLL_CML_BIAS_EN_MSK | CTRL02A_DIG_PLL_DOUBLE_EN_MSK;
    reg_rf6010_ctrl030 |= CTRL030_DIG_PLL_LOCAL_BIAS_EN_MSK;
    reg_rf6010_ctrl03b |= CTRL03B_DIG_PLL_NDIV_EN_MSK | CTRL03B_DIG_PLL_PFDCP_EN_MSK;
    reg_rf6010_ctrl03d |= CTRL03D_DIG_PLL_VCO_EN_MSK;
    reg_rf6010_ctrl040 |= CTRL040_DIG_PLL_VCOBUF_EN_MSK;
    reg_rf6010_ctrl041 |= CTRL041_DIG_PLL_VCOBUF_EXTOUT_EN_MSK;
    reg_rf6010_ctrl01b |= CTRL01B_DIG_LO_DBL_EN_MSK;    
    reg_rf6010_ctrl01c |= CTRL01C_DIG_LO_MUX_EXT_EN_MSK;
    reg_rf6010_ctrl01d |= CTRL01D_DIG_LO_MUX_VCO_EN_MSK;
    
    //使能ADC 时钟
	reg_rf6010_ctrl03b |= CTRL03B_DIG_PLL_SDM_CLK_SEL_MSK;

    //rf_ldo_sdm_en_set(rx_num);
    if (rx_num == 1) {//需要开双通道
        reg_rf6010_ctrl012 |= CTRL012_DIG_RX1_LDO_EN_MSK | CTRL012_DIG_RX1_LDO_FAST_ON_MSK | CTRL012_DIG_RX2_LDO_EN_MSK | CTRL012_DIG_RX2_LDO_FAST_ON_MSK;
        reg_rf6010_ctrl011 |= CTRL011_DIG_RX2_SDM_EN_MSK | CTRL011_DIG_RX2_SDM_FAST_ON_MSK;
    } else {//仅开RX1
        reg_rf6010_ctrl012 |= CTRL012_DIG_RX1_LDO_EN_MSK | CTRL012_DIG_RX1_LDO_FAST_ON_MSK;
        reg_rf6010_ctrl012 &= ~(CTRL012_DIG_RX2_LDO_EN_MSK | CTRL012_DIG_RX2_LDO_FAST_ON_MSK);
        reg_rf6010_ctrl011 &= ~(CTRL011_DIG_RX2_SDM_EN_MSK | CTRL011_DIG_RX2_SDM_FAST_ON_MSK);
    }
    reg_rf6010_ctrl010 |= CTRL010_DIG_RX1_SDM_EN_MSK | CTRL010_DIG_RX1_SDM_FAST_ON_MSK;
    
    //rf_trx_core_en_set(rx_num);
    reg_rf6010_ctrl014 |= CTRL014_DIG_PA_LDO_EN_MSK | CTRL014_DIG_PA_LDO_FASTON_MSK;
    reg_rf6010_ctrl000 |= CTRL000_DIG_RXRF1_FAST_ON_MSK | CTRL000_DIG_RXRF1_TIA_EN_MSK | CTRL000_DIG_RXRF1_MXBUF_EN_MSK | CTRL000_DIG_RXRF1_MIXER_EN_MSK;
    reg_rf6010_ctrl008 |= CTRL008_DIG_RXBB1_FAST_ON_REG_MSK | CTRL008_DIG_RXBB1_EN_MSK;//0x03    
    if (rx_num == 1) {
        reg_rf6010_ctrl004 |= CTRL004_DIG_RXRF2_FAST_ON_MSK | CTRL004_DIG_RXRF2_TIA_EN_MSK | CTRL004_DIG_RXRF2_MXBUF_EN_MSK | CTRL004_DIG_RXRF2_MIXER_EN_MSK;//0x17
        reg_rf6010_ctrl00c |= CTRL00C_DIG_RXBB2_FAST_ON_REG_MSK | CTRL00C_DIG_RXBB2_EN_MSK;//0x03
    }
    reg_rf6010_ctrl014 |= CTRL014_DIG_PA_FASTON_REG_MSK;//SET_BIT(hwp_rf6010->ctrl014, CTRL014_DIG_PA_FASTON_REG_MSK);
    delay_us(1U);    

    reg_rf6010_ctrl02d &= ~CTRL02D_DIG_PLL_LDO_CP_FSU_EN_MSK; //rf_pll_ldo_faston_clear();
    reg_rf6010_ctrl02e &= ~CTRL02E_DIG_PLL_LDO_PFDNDIV_FSU_EN_MSK;//rf_pll_core_faston_clear();
    reg_rf6010_ctrl02f &= ~(CTRL02F_DIG_PLL_LDO_VCO_FSU_EN_MSK | CTRL02F_DIG_PLL_LDO_VCOBUF_FSU_EN_MSK);//
    reg_rf6010_ctrl03d &= ~CTRL03D_DIG_PLL_VCO_FASTON_EN_MSK;
    reg_rf6010_ctrl044 &= ~CTRL044_DIG_PLL_LOOP_FASTON_EN_MSK;
    reg_rf6010_ctrl012 &= ~CTRL012_DIG_RX1_LDO_FAST_ON_MSK;
    reg_rf6010_ctrl014 &= ~CTRL014_DIG_PA_LDO_FASTON_MSK;    
    
    //rf_trx_ldo_faston_clear(rx_num);    
	reg_rf6010_ctrl010 &= ~CTRL010_DIG_RX1_SDM_FAST_ON_MSK;//CLEAR_BIT(hwp_rf6010->ctrl010, CTRL010_DIG_RX1_SDM_FAST_ON_MSK);
	reg_rf6010_ctrl000 &= ~CTRL000_DIG_RXRF1_FAST_ON_MSK;//CLEAR_BIT(hwp_rf6010->ctrl000, CTRL000_DIG_RXRF1_FAST_ON_MSK);
	reg_rf6010_ctrl008 &= ~CTRL008_DIG_RXBB1_FAST_ON_REG_MSK;//CLEAR_BIT(hwp_rf6010->ctrl008, CTRL008_DIG_RXBB1_FAST_ON_REG_MSK);
	if (rx_num == 1) {//RADAR_RX_NUM_2
		reg_rf6010_ctrl011 &= ~CTRL011_DIG_RX2_SDM_FAST_ON_MSK;//CLEAR_BIT(hwp_rf6010->ctrl011, CTRL011_DIG_RX2_SDM_FAST_ON_MSK);
		reg_rf6010_ctrl004 &= ~CTRL004_DIG_RXRF2_FAST_ON_MSK;//CLEAR_BIT(hwp_rf6010->ctrl004, CTRL004_DIG_RXRF2_FAST_ON_MSK);
		reg_rf6010_ctrl00c &= ~CTRL00C_DIG_RXBB2_FAST_ON_REG_MSK;//CLEAR_BIT(hwp_rf6010->ctrl00c, CTRL00C_DIG_RXBB2_FAST_ON_REG_MSK);
	}
	reg_rf6010_ctrl014 &= ~CTRL014_DIG_PA_FASTON_REG_MSK;//CLEAR_BIT(hwp_rf6010->ctrl014, CTRL014_DIG_PA_FASTON_REG_MSK);
}

/*********************************************************************************************************
* 函数名：rfPwrOff
* 功能：  关闭雷达射频相关电源（以便降低功耗）
* 输入：  无
* 返回：  无
*********************************************************************************************************/
ATTR_RAM_SECTION void rfPwrOff (void)
{
    //rf_pll_core_en_clear();
    reg_rf6010_ctrl02a &= ~(CTRL02A_DIG_PLL_CML_BIAS_EN_MSK | CTRL02A_DIG_PLL_DOUBLE_EN_MSK);//0xBB
    reg_rf6010_ctrl030 &= ~CTRL030_DIG_PLL_LOCAL_BIAS_EN_MSK;//0xEF
    reg_rf6010_ctrl03b &= ~(CTRL03B_DIG_PLL_NDIV_EN_MSK | CTRL03B_DIG_PLL_PFDCP_EN_MSK);//0xDE
    reg_rf6010_ctrl03d &= ~CTRL03D_DIG_PLL_VCO_EN_MSK;//0xFE
    reg_rf6010_ctrl040 &= ~CTRL040_DIG_PLL_VCOBUF_EN_MSK;//0x7F
    reg_rf6010_ctrl041 &= ~CTRL041_DIG_PLL_VCOBUF_EXTOUT_EN_MSK;//0xFE
    reg_rf6010_ctrl01b &= ~CTRL01B_DIG_LO_DBL_EN_MSK;//0xFE
    reg_rf6010_ctrl01c &= ~CTRL01C_DIG_LO_MUX_EXT_EN_MSK;//0xDF
    reg_rf6010_ctrl01d &= ~CTRL01D_DIG_LO_MUX_VCO_EN_MSK;//0xBF
    reg_rf6010_ctrl03b &= ~CTRL03B_DIG_PLL_SDM_CLK_SEL_MSK;//0xBF
    
    //rf_trx_core_en_clear(rx_num);
    reg_rf6010_ctrl000 &= ~(CTRL000_DIG_RXRF1_TIA_EN_MSK | CTRL000_DIG_RXRF1_MXBUF_EN_MSK | CTRL000_DIG_RXRF1_MIXER_EN_MSK);//0xF8
    reg_rf6010_ctrl008 &= ~CTRL008_DIG_RXBB1_EN_MSK;//0xFE
    reg_rf6010_ctrl004 &= ~(CTRL004_DIG_RXRF2_TIA_EN_MSK | CTRL004_DIG_RXRF2_MXBUF_EN_MSK | CTRL004_DIG_RXRF2_MIXER_EN_MSK);//0xF8
    reg_rf6010_ctrl00c &= ~CTRL00C_DIG_RXBB2_EN_MSK;//0xFE
    
    //rf_pll_ldo_en_clear
    reg_rf6010_ctrl02d &= ~CTRL02D_DIG_PLL_LDO_CP_EN_MSK;//0xBF
    reg_rf6010_ctrl02e &= ~CTRL02E_DIG_PLL_LDO_PFDNDIV_EN_MSK;//0xF7
    reg_rf6010_ctrl02f &= ~(CTRL02F_DIG_PLL_LDO_VCOBUF_EN_MSK | CTRL02F_DIG_PLL_LDO_VCO_EN_MSK);//0xDE
    reg_rf6010_ctrl030 &= ~CTRL030_DIG_PLL_LOCAL_EN_MSK;//0xF7
    reg_rf6010_ctrl01e &= ~(CTRL01E_DIG_LO_MUX_LDO_SLAVE_EN_MSK | CTRL01E_DIG_LO_DBL_LDO_SLAVE_EN_MSK);//0x1F CTRL01E_DIG_LO_ADC_LDO_SLAVE_EN_MSK
    reg_rf6010_ctrl023 &= ~CTRL023_DIG_AUX_IPTAT_ADJ_LO_PA_EN_MSK;//0xFD  

    //rf_ldo_sdm_en_clear
    reg_rf6010_ctrl012 &= ~(CTRL012_DIG_RX2_LDO_EN_MSK | CTRL012_DIG_RX1_LDO_EN_MSK);//0xDE  
    //reg_rf6010_ctrl010 &= ~CTRL010_DIG_RX1_SDM_EN_MSK;//0xEF
    //reg_rf6010_ctrl011 &= ~CTRL011_DIG_RX2_SDM_EN_MSK;//0xEF
    
    //pa_ldo_off()
    reg_rf6010_ctrl014 &= ~CTRL014_DIG_PA_LDO_EN_MSK;//0xFB
    
    //reg_rf6010_ctrl01f &= ~CTRL01F_DIG_AUX_BG_EN_MSK;//0xFE
    reg_rf6010_ctrl021 &= ~CTRL021_DIG_AUX_IPTAT_LTC_EN_MSK;//0xFE
    reg_rf6010_ctrl023 &= ~CTRL023_DIG_AUX_IPTAT_HTC_EN_MSK;//0xFE
}
