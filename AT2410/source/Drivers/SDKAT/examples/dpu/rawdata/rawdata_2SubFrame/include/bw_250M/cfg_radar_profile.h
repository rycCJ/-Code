/**
 *******************************************************************************
 * @file    cfg_radar_profile.h
 * @author  Airtouch Software Team
 * @brief   Radar Profile Configurations for the current project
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
 ******************************************************************************/

#ifndef __CFG_RADAR_PROFILE_H__
#define __CFG_RADAR_PROFILE_H__

#ifdef __cplusplus
extern "C" {
#endif
#include "target_config.h"

/**
 * @defgroup RADAR_PROFILE_CFG Radar Profile Configurations
 * @details Radar Profile Configurations
 * @{
 */

/**
 * @brief RFE tx gain level definition (@ref tx_gain_t)
 */
#define RADAR_PRF_TX_GAIN       TX_GAIN_MAX

/**
 * @brief RFE rx antenna number definition (@ref radar_rx_num_t)
 */
#define RADAR_PRF_RFE_RX_NUM    RADAR_RX_NUM_2

/**
 * @brief RFE High-pass filter 1 configurations (@ref rx_cfg_t.hpf1)
 */
#define RADAR_PRF_RFE_HPF1                 \
{                                          \
	.gain  = HPF1_GAIN_MAX,      \
	.corner_freq = HPF_CORNER_FREQ_43_75kHz  \
}

/**
 * @brief RFE High-pass filter 2 configurations (@ref rx_cfg_t.hpf2)
 */
#define RADAR_PRF_RFE_HPF2                 \
{                                          \
	.gain =  HPF2_GAIN_21dB,               \
	.corner_freq =  HPF_CORNER_FREQ_43_75kHz \
}

/**
 * @brief RFE Low-pass filter configurations (@ref rx_cfg_t.lpf)
 */
#define RADAR_PRF_RFE_LPF                  \
{                                          \
	.gain =  LPF_GAIN_21dB,                \
	.corner_freq =  LPF_CORNER_FREQ_2MHz   \
}

/**
 * @defgroup CHIRP_PROFILES 8 chirp profile configurations
 * @{
 */

/**
 * @brief chirp 0 profile, see @ref radar_chirp_profile_t
 */
#define RADAR_PRF_CHIRP_0       { 0U }

/**
 * @brief chirp 1 profile, see @ref radar_chirp_profile_t
 */
#define RADAR_PRF_CHIRP_1       { 0U }
/**
 * @brief chirp 2 profile, see @ref radar_chirp_profile_t
 */
#define RADAR_PRF_CHIRP_2       { 0U }
/**
 * @brief chirp 3 profile, see @ref radar_chirp_profile_t
 */
#define RADAR_PRF_CHIRP_3       { 0U }
/**
 * @brief chirp 4 profile, see @ref radar_chirp_profile_t
 */
#define RADAR_PRF_CHIRP_4       { 0U }

/**
 * @brief chirp 5 profile, see @ref radar_chirp_profile_t
 */
#define RADAR_PRF_CHIRP_5       { 0U }

/**
 * @brief chirp 6 profile, see @ref radar_chirp_profile_t
 */
#define RADAR_PRF_CHIRP_6       \
{                                 \
	.start_freq_mhz     = 24008U, \
	.chirp_num          = 64U,     \
	.rise_step_time     = 4U,     \
	.rise_step_freq_khz = 100U,   \
	.rise_step_num      = 2100U,  \
	.gap_time           = 1163U    \
}

/**
 * @brief chirp 7 profile, see @ref radar_chirp_profile_t
 */
#define RADAR_PRF_CHIRP_7         \
{                                 \
	.start_freq_mhz     = 24008U, \
	.chirp_num          = 64U,     \
	.rise_step_time     = 4U,     \
	.rise_step_freq_khz = 200U,   \
	.rise_step_num      = 2100U,  \
	.gap_time           = 1956U   \
}

/**
 * @}
 */

/**
 * @defgroup TGT_CFG_RADAR_PROFILE_TX Tx Profile
 * @brief 8 tx profile configuration
 * @{
 */
/**
 * @brief tx 0 profile, see @ref radar_tx_profile_t
 */
#define RADAR_PRF_TX_0       { 0U }

/**
 * @brief tx 1 profile, see @ref radar_tx_profile_t
 */
#define RADAR_PRF_TX_1       { 0U }

/**
 * @brief tx 2 profile, see @ref radar_tx_profile_t
 */
#define RADAR_PRF_TX_2                                       \
{                                                            \
	.chirp_num                = 1U,                          \
	.tx_bpm                   = TX_BPM_PHASE_0_DEGREE,       \
	.tx_phase_shift_start     = TX_PHASE_START_0_DEGREE,     \
}

/**
 * @brief tx 3 profile, see @ref radar_tx_profile_t
 */
#define RADAR_PRF_TX_3       { 0U }

/**
 * @brief tx 4 profile, see @ref radar_tx_profile_t
 */
#define RADAR_PRF_TX_4       { 0U }

/**
 * @brief tx 5 profile, see @ref radar_tx_profile_t
 */
#define RADAR_PRF_TX_5       { 0U }

/**
 * @brief tx 6 profile, see @ref radar_tx_profile_t
 */
#define RADAR_PRF_TX_6       { 0U }

/**
 * @brief tx 7 profile, see @ref radar_tx_profile_t
 */
#define RADAR_PRF_TX_7       { 0U }
/**
 * @} TGT_CFG_RADAR_PROFILE_TX Tx Profile
 */

/**
 * @defgroup SUBFRAME_PROFILES 8 sub-frame profile configurations
 * @details 8 sub-frame profile configurations, each one is @ref radar_subframe_profile_t
 * @{
 */

/**
 * @brief sub frame 0 profile, see @ref radar_subframe_profile_t
 */
#define RADAR_PRF_SUBFRM_0      { 0U }

/**
 * @brief sub frame 1 profile, see @ref radar_subframe_profile_t
 */
#define RADAR_PRF_SUBFRM_1        \
{                                 \
	.chirp_start_id = 7U,         \
	.chirp_end_id   = 7U,         \
	.tx_start_id    = 2U,         \
	.tx_end_id      = 2U,         \
	.repeat_times   = 1U,         \
	.subfrm_delay_us= 800000U,       \
	.bpm_en         = 0U,         \
}

/**
 * @brief sub frame 2 profile, see @ref radar_subframe_profile_t
 */
#define RADAR_PRF_SUBFRM_2      \
{                               \
	.chirp_start_id = 6U,         \
	.chirp_end_id   = 6U,         \
	.tx_start_id    = 2U,         \
	.tx_end_id      = 2U,         \
	.repeat_times   = 1U,         \
	.subfrm_delay_us= 800000U,       \
	.bpm_en         = 0U,         \
}
/**
 * @brief sub frame 3 profile, see @ref radar_subframe_profile_t
 */
#define RADAR_PRF_SUBFRM_3      { 0U }

/**
 * @brief sub frame 4 profile, see @ref radar_subframe_profile_t
 */
#define RADAR_PRF_SUBFRM_4      { 0U }

/**
 * @brief sub frame 5 profile, see @ref radar_subframe_profile_t
 */
#define RADAR_PRF_SUBFRM_5      { 0U }

/**
 * @brief sub frame 6 profile, see @ref radar_subframe_profile_t
 */
#define RADAR_PRF_SUBFRM_6      { 0U }

/**
 * @brief sub frame 7 profile, see @ref radar_subframe_profile_t
 */
#define RADAR_PRF_SUBFRM_7      { 0U }

/**
 * @}
 */

/**
 * @brief Frame profile definition (see @ref radar_frame_profile_t)
 */
#ifdef FRAME_TRIGGER_BY_SOFT
#define RADAR_PRF_FRAME                               \
{                                                     \
	.repeat_times = 1U,                               \
	.interval_us  = 800000U,                          \
	.subfrm_id    = {1U, 2U, 0U, 0U, 0U, 0U, 0U, 0U}, \
	.subfrm_num   =  2U                               \
}
#else
#define RADAR_PRF_FRAME                               \
{                                                     \
	.repeat_times = 65536U,                           \
	.interval_us  = 800000U,                          \
	.subfrm_id    = {1U, 2U, 0U, 0U, 0U, 0U, 0U, 0U}, \
	.subfrm_num   =  2U                               \
}
#endif

/**
 * @brief DSP filter profile definition (@ref radar_filter_profile_t)
 */
#define RADAR_PRF_FILTER                \
{                                       \
	.rate         = RADAR_ADC_RATE_5P2M,\
	.chirp_size   = 512,                \
	.sample_delay = 3,                  \
	.filter_delay = 250                 \
}

/**
 * @}
 */

#ifdef __cplusplus
}
#endif

#endif /* !__CFG_RADAR_PROFILE_H__ */
