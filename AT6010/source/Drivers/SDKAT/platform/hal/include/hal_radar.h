/**
 *******************************************************************************
 * @file    hal_radar.h
 * @author  Airtouch Software Team
 * @brief   Firmware Software version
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

#ifndef __HAL_RADAR_H__
#define __HAL_RADAR_H__

#ifdef __cplusplus
extern "C" {
#endif

/**
 * @addtogroup AT6010_HAL_DRIVER
 * @{
 */

/**
 * @defgroup HAL_RADAR RADAR
 * @brief RADAR HAL Driver
 * @{
 */

/* Includes ------------------------------------------------------------------*/

#include "radar.h"
#include "radar_adc.h"
#include "radar_frame.h"
#include "cfg_radar_profile.h"

/* Data Types ----------------------------------------------------------------*/

/**
 * @brief Radar Parameter Type Definition
 * CAUTION: Do not change the sequence!
 */
typedef enum {
	RADAR_PRM_RX_NUM            = 0,
	RADAR_PRM_HPF1_GAIN         = 1,
	RADAR_PRM_HPF1_FREQ         = 2,
	RADAR_PRM_HPF2_GAIN         = 3,
	RADAR_PRM_HPF2_FREQ         = 4,
	RADAR_PRM_LPF_GAIN          = 5,
	RADAR_PRM_LPF_FREQ          = 6,
	RADAR_PRM_FRM_REP_TIMES     = 7,
	RADAR_PRM_FRM_INTL_US       = 8,
	RADAR_PRM_SUBFRM_NUM        = 9,
	RADAR_PRM_ADC_RATE          = 10,
	RADAR_PRM_SAMPLE_PER_CHIRP  = 11,
	RADAR_PRM_SAMPLE_DELAY      = 12,
	RADAR_PRM_FILTER_DELAY      = 13,
	RADAR_PRM_INTF_MODE         = 14,
	RADAR_PRM_RX1_PHASE         = 15,
	RADAR_PRM_RX2_PHASE         = 16,
	RADAR_PRM_COUNT_DIFF_THA    = 17,
	RADAR_PRM_COUNT_DIFF_THB    = 18,
	RADAR_PRM_COUNT_VALUE_THA   = 19,
	RADAR_PRM_ELIM_VALUE_THA    = 20,
	RADAR_PRM_ELIM_DIFF_THB     = 21,
	RADAR_PRM_ELIM_VALUE_THC    = 22,
	RADAR_PRM_ELIM_VALUE_THD    = 23,
	RADAR_PRM_DMA_EN            = 24,
	RADAR_PRM_DATA_SEL          = 25,
	RADAR_PRM_FILTER_EN         = 26
} radar_param_t;

/**
 * @brief RFE profile structure definition
 */
typedef struct {
	tx_gain_t tx_gain;
	rx_cfg_t rx_cfg;
} radar_rfe_profile_t;

/**
 * @brief Chirp profile structure definition
 */
typedef struct {
	u32 start_freq_mhz;     /**< Sweep start frequency, unit @ref START_FREQ_UNIT */
	u32 chirp_num;          /**< Number of chirps repeated in this profile 1-65536 */
	u32 rise_step_time;     /**< Settling time for each rise step, unit @ref CHIRP_TIME_UNIT */
	u32 rise_step_freq_khz; /**< Step frequency of rising, unit @ref STEP_FREQ_UNIT */
	u32 rise_step_num;      /**< Step number of rising */
	u32 gap_time; /**< Gap time between sweep end and next sweep start, unit @ref CHIRP_TIME_UNIT. chirp time =
	                 rise_step_time * rise_step_num + gap_time. The minimum gap_time is 880 when sweep band is no
	                 more than 2GHz and 1010 when sweep band is greater than 2GHz */
} radar_chirp_profile_t;

/**
 * @brief Sub frame profile structure definition
 */
typedef struct {
	u8  chirp_start_id;  /**< Start ID of the chirp */
	u8  chirp_end_id;    /**< End ID of the chirp */
	u8  tx_start_id;     /**< Start ID of the emission phase shift config */
	u8  tx_end_id;       /**< End ID of the emission phase shift config */
	u16 repeat_times;    /**< Repeat times of sub-frame 1-1024 */
	u32 subfrm_delay_us; /**< Subframe delay of this subframe between different subframes switching, unit @ref
	                       SUBFRAME_TIME_UNIT, resolution @ref SUBFRAME_TIME_RESOLUTION, valid value between @ref
	                       SUBFRAME_INTERVAL_MIN and @ref SUBFRAME_INTERVAL_MAX */
} radar_subframe_profile_t;

/**
 * @brief Frame profile structure definition
 */
typedef struct {
	u32 repeat_times;            /**< Frame number of repetitions 1-65535, 65536 means never stop */
	u32 interval_us;             /**< Interval between frames, unit @ref FRAME_TIME_UNIT,
	                                  resolution @ref FRAME_TIME_RESOLUTION, valid value between
	                                  @ref FRAME_INTERVAL_MIN and @ref FRAME_INTERVAL_MAX */
	u8 subfrm_id[SUB_FRAME_NUM]; /**< Subframe id to be used, each subframe can be selected independently */
	u8 subfrm_num;               /**< Subframe sequence(subfrm_id[0]-subfrm_id[subfrm_num-1]) to be used, max 7 */
} radar_frame_profile_t;

/**
 * @brief Filter profile structure definition
 */
typedef struct {
	radar_adc_rate_t rate;  /**< ADC sampling rate, 5M or 10M */
	u16 chirp_size;         /**< Number of chirp sampling points */
	u8  sample_delay;       /**< Sampling start delay, Unit: 16*12.5ns */
	u8  filter_delay;       /**< The delay from filter processing to FFT, Unit: 12.5ns */
} radar_filter_profile_t;

/**
 * @brief Filter DMA profile structure definition
 */
typedef struct {
	u8 dma_en;
	dma_data_t data_sel;
	u8 filter_en;
} radar_filter_dma_profile_t;

/**
 * @brief Radar profile structure definition
 */
typedef struct {
	radar_rfe_profile_t rfe; /**< RFE Profile                                 */

	radar_chirp_profile_t chirp[CHIRP_PROFILE_NUM]; /**< WGEN - Chirp Profile */

	radar_subframe_profile_t subfrm[SUB_FRAME_NUM]; /**< WGEN - Sub-Frame Profile */

	radar_frame_profile_t frame;   /**< WGEN - Frame Profile                  */

	radar_filter_profile_t filter; /**< DSP - Filter Profile                  */
} radar_profile_t;

/* Function Declarations -----------------------------------------------------*/

u8 hal_radar_init(const radar_profile_t *profile);
u8 hal_radar_burst_init(radar_rx_num_t rx_num);
u8 hal_radar_deinit(void);
void hal_radar_stop(void);
void hal_radar_start(void);

void hal_radar_lp_start(void);
void hal_radar_lp_stop(void);

void hal_radar_ulp_start(void);
void hal_radar_ulp_stop(void);

u8 hal_radar_param_set(radar_param_t param, u32 value);
u8 hal_radar_param_get(radar_param_t param, u32 *value);

u32 hal_radar_uuid_get(void);
/**
 * @}
 */

/*********************************************************************************************************
* 函数名：rfPwrInit
* 功能：  使能雷达射频相关电源
* 输入：  rx_num：需要使能的RX通道数，RADAR_RX_NUM_1=仅使能一个通道(RX1);RADAR_RX_NUM_2=使能RX1和RX2
* 返回：  无
*********************************************************************************************************/
void rfPwrInit (radar_rx_num_t rx_num);

/*********************************************************************************************************
* 函数名：rfPwrOff
* 功能：  关闭雷达射频相关电源（以便降低功耗）
* 输入：  无
* 返回：  无
*********************************************************************************************************/
void rfPwrOff (void);

//#define radarRfPwrOn()   radar_rf_pwr_on()
//#define radarRfPwrOff()  radar_rf_pwr_off()
#define radarRfPwrOn()     rfPwrInit(RADAR_PRF_RFE_RX_NUM)
#define radarRfPwrOff()    rfPwrOff()


/**
 * @}
 */

#ifdef __cplusplus
}
#endif

#endif /* !__HAL_RADAR_H__ */
