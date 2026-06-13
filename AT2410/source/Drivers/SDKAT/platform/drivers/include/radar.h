/**
 *******************************************************************************
 * @file    radar.h
 * @author  Airtouch Software Team
 * @brief   Radar Low-Level Driver Header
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

#ifndef __RADAR_H__
#define __RADAR_H__

#ifdef __cpluscplus
extern "C" {
#endif

#include "at_types.h"

/**
 * @addtogroup AT2410_LL_DRIVER
 * @{
 */

/**
 * @defgroup RADAR_LL Radar
 * @brief Radar Low-Level Driver
 * @{
 */

/** @defgroup RADAR_RX_CH Radar rx channel select
 * @{
 */
#define RADAR_RX_CH_1          0
#define RADAR_RX_CH_2          1
/** @} */

/** @defgroup HPF1_GAIN_SEL HPF1 gain select
 * @{
 */
#define HPF1_GAIN_MAX_MINUS_7dB 0U
#define HPF1_GAIN_MAX_MINUS_6dB 1U
#define HPF1_GAIN_MAX_MINUS_5dB 2U
#define HPF1_GAIN_MAX_MINUS_4dB 3U
#define HPF1_GAIN_MAX_MINUS_3dB 4U
#define HPF1_GAIN_MAX_MINUS_2dB 5U
#define HPF1_GAIN_MAX_MINUS_1dB 6U
#define HPF1_GAIN_MAX           7U
/** @} */

/** @defgroup HPF_CORNER_FREQ_SEL HPF corner frequency select
 * @{
 */
#define HPF_CORNER_FREQ_43_75kHz 0U
#define HPF_CORNER_FREQ_87_5kHz  1U
#define HPF_CORNER_FREQ_175kHz   2U
#define HPF_CORNER_FREQ_350kHz   3U
#define HPF_CORNER_FREQ_700kHz   4U
#define HPF_CORNER_FREQ_20kHz    5U
/** @} */

/** @defgroup HPF2_GAIN_SEL HPF2 gain select
 * @{
 */
#define HPF2_GAIN_0dB  0U
#define HPF2_GAIN_3dB  1U
#define HPF2_GAIN_6dB  2U
#define HPF2_GAIN_9dB  3U
#define HPF2_GAIN_12dB 4U
#define HPF2_GAIN_15dB 5U
#define HPF2_GAIN_18dB 6U
#define HPF2_GAIN_21dB 7U
/** @} */

/** @defgroup LPF_GAIN_SEL LPF gain select
 * @{
 */
#define LPF_GAIN_0dB  0U
#define LPF_GAIN_3dB  1U
#define LPF_GAIN_6dB  2U
#define LPF_GAIN_9dB  3U
#define LPF_GAIN_12dB 4U
#define LPF_GAIN_15dB 5U
#define LPF_GAIN_18dB 6U
#define LPF_GAIN_21dB 7U
/** @} */

/** @defgroup LPF_CORNER_FREQ_SEL LPF corner frequency select
 * @{
 */
#define LPF_CORNER_FREQ_2MHz 0U
#define LPF_CORNER_FREQ_1MHz 1U
/** @} */

/** @defgroup RADAR_IRQ_TYPE IRQ type select
 * @{
 */
typedef enum {
	RADAR_IRQ_ADC_DMA       = 0x01,
	RADAR_IRQ_1D_FFT        = 0x02,
	RADAR_IRQ_2D_FFT        = 0x04,
	RADAR_IRQ_USR_FFT       = 0x08,
	RADAR_IRQ_BUF_ERR       = 0x10,
	RADAR_IRQ_CFAR          = 0x20,
	RADAR_IRQ_FRAME_START   = 0x40,
	RADAR_IRQ_FRAME_END     = 0x80
} radar_irq_t;
/** @} */

/** @defgroup RFE tx gain level select
 * @{
 */
typedef enum {
	TX_GAIN_MAX           = 0U,
	TX_GAIN_MAX_MINUS_3dB = 1U,
	TX_GAIN_MAX_MINUS_6dB = 2U,
	TX_GAIN_MAX_MINUS_9dB = 3U,
	TX_GAIN_QTY
} tx_gain_t;
/** @} */

/** @defgroup RFE rx antenna number select
 * @{
 */
typedef enum {
	RADAR_RX_NUM_1,
	RADAR_RX_NUM_2
} radar_rx_num_t;
/** @} */

typedef enum {
	DIR_UP,
	DIR_DOWN
} chirp_dir_t;

/** @defgroup RFE bandwidth mode select
 * @{
 */
typedef enum {
	RFE_BW_23_26 = 0,
	RFE_BW_24_27 = 1
} rfe_bw_t;
/** @} */

/** @defgroup Radar dump IF out_type select
 * @{
 */
typedef enum {
	ABB_OUT_GPIO  = 0,
	HPF1_OUT_GPIO = 1,
	MIX_OUT_GPIO  = 2
} radar_out_type_t;
/** @} */

typedef struct {
	u8 gain;
	u8 corner_freq;
} channel_pf_cfg_t;

typedef struct {
	radar_rx_num_t rx_num;
	channel_pf_cfg_t hpf1;
	channel_pf_cfg_t hpf2;
	channel_pf_cfg_t lpf;
} rx_cfg_t;

typedef struct {
	rfe_bw_t mode;
	tx_gain_t tx_gain;
	rx_cfg_t rx_cfg;
} rfe_cfg_t;

void radar_init(const rfe_cfg_t *cfg);
void radar_init_afc(const rfe_cfg_t *cfg);
void radar_burst_init(radar_rx_num_t rx_num);

void radar_lp_init(u8 timer_id, u8 advance_us);

u8 radar_lp_timer_get(void);


/**
 * @brief stop radar lp timer, this function must be called when radar is stopped in lp mode
 */
void radar_lp_pause(void);
/**
 * @brief resume radar lp timer, this function must be called when radar is started in lp mode
 */
void radar_lp_resume(u8 advance_us);

void radar_ulp_init(void);
void radar_ulp_deinit(void);

void radar_deinit(radar_rx_num_t rx_num);

void radar_tx_gain_set(u32 level);
u32 radar_tx_gain_get(void);
void radar_rx_pf_cfg(const rx_cfg_t *cfg);
void radar_drv_get_uuid(u8 *uuid);

/**
 * @brief set afc frequency
 *
 * @param mode low/high range mode
 * @return u8 vco_cap
 */
u8 fmcw_afc_freq_set(rfe_bw_t mode);

/**
 * @brief get saved vco_cap after initialization
 *
 * @return u8 vco_cap
 */
u8 radar_afc_vco_cap_get(void);
u8 radar_rx_ch_get(void);


void radar_tx_pa_on(void);
void radar_tx_pa_off(void);
void radar_tx_pa_force_on(void);

void radar_rx_mxbuf_on(void);
void radar_rx_mxbuf_off(void);

void radar_rf_pwr_on(void);
void radar_rf_pwr_off(void);

void radar_lo_double_on(void);
void radar_lo_double_off(void);
void radar_lo_mux_vco_on(void);
void radar_lo_mux_vco_off(void);

void rf_ldo_sdm_en_set(radar_rx_num_t num);
void rf_ldo_sdm_en_clear(radar_rx_num_t num);

void rf_pll_core_faston_set(void);
void rf_pll_core_faston_clear(void);

u8 radar_irq_status(radar_irq_t irq);
void radar_irq_enable(u8 en,radar_irq_t radar_irq_type);
void radar_isr(void);

/**
 * @defgroup RADAR_PARAM_CFG RADAR CONFIG
 * @brief Config functions for radar related parameters
 * @{
 */

u32 radar_ant_rx_num_get(void);
void radar_ant_rx_num_set(u32 rx_num);

u32 radar_param_hpf1_gain_get(void);
void radar_param_hpf1_gain_set(u32 value);
u32 radar_param_hpf1_freq_get(void);
void radar_param_hpf1_freq_set(u32 value);

u32 radar_param_hpf2_gain_get(void);
void radar_param_hpf2_gain_set(u32 value);
u32 radar_param_hpf2_freq_get(void);
void radar_param_hpf2_freq_set(u32 value);

u32 radar_param_lpf_gain_get(void);
void radar_param_lpf_gain_set(u32 value);
u32 radar_param_lpf_freq_get(void);
void radar_param_lpf_freq_set(u32 value);

/**
 * @brief Set dcoc calibration value for RADAR_RX_CH_1 and RADAR_RX_CH_2.
 * @param rx1_calib dcoc calibration value for RADAR_RX_CH_1
 * @param rx2_calib dcoc calibration value for RADAR_RX_CH_2
  * @return none.
 */
void radar_dcoc_set(u8 rx1_calib, u8 rx2_calib);

/**
 * @brief Get dcoc calibration value for RADAR_RX_CH_1 or RADAR_RX_CH_2.
 * @param rx_index This parameter can be one of the following values:
 *        @arg @ref RADAR_RX_CH_1
 *        @arg @ref RADAR_RX_CH_2
  * @return dcoc calibration value for rx_index.
 */
u8 radar_dcoc_get(u8 rx_index);

/**
 * radar.h
 * @code{c}
void radar_IF_dump_from_gpio(u8 rx_index, radar_out_type_t out_type_id);
 * @endcode
 *
 * @param rx_index RADAR_RX_CH Radar rx channel select.This parameter can be one of the following values:
 *        @arg @ref RADAR_RX_CH_1
 *        @arg @ref RADAR_RX_CH_2
 * @param out_type_id This parameter can be one of the following values:
 *        @arg @ref ABB_OUT_GPIO
 *        @arg @ref HPF1_OUT_GPIO
 *        @arg @ref MIX_OUT_GPIO
 * @return none.
 *
 * @brief This function is used to dump IF data differential signal from GPIO_MCU_0 and GPIO_MCU_1 .
 * @note: Need to gpio_init' OE and ANA.
 *
 * Example usage:
 * @code{c}
 * gpio_cfg_t gpio_cfg = { 0 };
 * gpio_cfg.mode = GPIO_MODE_ANALOG;
 * (void)gpio_init(GPIO_MCU_0, &gpio_cfg);
 * (void)gpio_init(GPIO_MCU_1, &gpio_cfg);
 * radar_IF_dump_from_gpio(RADAR_RX_CH_1, MIX_OUT_GPIO);
 * @endcode
 */
void radar_IF_dump_from_gpio(u8 rx_index, radar_out_type_t out_type_id);
/**
 * @}
 */

/**
 * @brief Enable frame interval randomization, force set frame.repeat_times, subframe.repeat_times to 1
 * @param step Represents the step value used in the frame interval randomization, which controls how much the interval changes at each step.
 * @param step_cnt Indicates the number of steps to apply in the randomization, controlling the range of the variation in the frame interval.
 * @return none.
 */
void radar_frame_interval_random_ctrl_en(u32 step, u32 step_cnt);

/**
 * @brief Is frame interval randomization enabled
 * @return 0 disabled, 1 enabled
 */
u8 radar_frame_interval_random_ctrl_flag_get(void);

/**
 * @brief Get the on/off status of the radar swctrl strategy.
 *
 * @return bool True if the radar swctrl strategy is on, false if it is off.
 */
bool radar_chirp_swctrl_onoff_get(void);
/**
 * @brief Set the on/off status of the radar swctrl strategy.
 *
 * @param radar_swctrl strategy_onoff The desired on/off status of the radar swctrl strategy.
 *                        Use true to turn it on, false to turn it off.
 */
void radar_chirp_swctrl_onoff_set(bool chirp_swctrl_onoff);

/**
 * @brief Enable LO/Rx/PLL mode during the rising phase of a chirp.
 *
 * This function is used to activate swctrl strategy specifically during the rising
 * phase of a radar chirp to optimize power consumption.
 */
void radar_chirp_swctrl_rise_begin(void);
/**
 * @brief Disable LO/Rx/PLL mode after the rising phase of a chirp.
 *
 * This function is used to deactivate swctrl strategy after the rising phase of a
 * radar chirp has completed.
 */
void radar_chirp_swctrl_rise_end(void);

/**
 * @brief Get the reload ticks value for the radar swctrl strategy chirp rise begin timer.
 *
 * This function retrieves the current reload ticks configuration for the
 * radar swctrl strategy chirp rise begin timer. The reload ticks determine how often
 * the timer will reload and trigger an event.
 *
 * @return u32 The reload ticks value for the radar swctrl strategy chirp rise begin timer.
 */
u32 radar_chirp_swctrl_rise_begin_reload_ticks_get(void);
/**
 * @brief Get the reload ticks value for the radar swctrl strategy chirp rise end timer.
 *
 * This function retrieves the current reload ticks configuration for the
 * radar swctrl strategy chirp rise end timer. The reload ticks determine how often
 * the timer will reload and trigger an event.
 *
 * @return u32 The reload ticks value for the radar swctrl strategy chirp rise end timer.
 */
u32 radar_chirp_swctrl_rise_end_reload_ticks_get(void);
/**
 * @brief Set the reload ticks value for the radar swctrl strategy chirp rise begin timer.
 *
 * This function configures the reload ticks for the radar swctrl strategy chirp rise
 * begin timer. The reload ticks determine how often the timer will reload
 * and trigger an event.
 *
 * @param reload_ticks The new reload ticks value to set.
 */
void radar_chirp_swctrl_rise_begin_reload_ticks_set(u32 reload_ticks);
/**
 * @brief Set the reload ticks value for the radar swctrl strategy chirp rise end timer.
 *
 * This function configures the reload ticks for the radar swctrl strategy chirp rise
 * end timer. The reload ticks determine how often the timer will reload
 * and trigger an event.
 *
 * @param reload_ticks The new reload ticks value to set.
 */
void radar_chirp_swctrl_rise_end_reload_ticks_set(u32 reload_ticks);

/**
 * @brief Get the timer ID for the radar swctrl strategy chirp rise begin event.
 *
 * This function retrieves the timer ID associated with the radar swctrl strategy chirp
 * rise begin event. The timer ID is used to identify which hardware timer
 * is being utilized for this specific event.
 *
 * @return u8 The timer ID for the radar swctrl strategy chirp rise begin event.
 */
u8 radar_chirp_swctrl_rise_begin_timer_id_get(void);
/**
 * @brief Set the timer ID for the radar swctrl strategy chirp rise begin event.
 *
 * This function configures the timer ID to be used for the radar swctrl strategy chirp
 * rise begin event. The timer ID specifies which hardware timer will be
 * associated with this event.
 *
 * @param timer_id The new timer ID to set for the radar swctrl strategy chirp rise begin event.
 */
void radar_chirp_swctrl_rise_begin_timer_id_set(u8 timer_id);
/**
 * @brief Get the timer ID for the radar swctrl strategy chirp rise end event.
 *
 * This function retrieves the timer ID associated with the radar swctrl strategy chirp
 * rise end event. The timer ID is used to identify which hardware timer
 * is being utilized for this specific event.
 *
 * @return u8 The timer ID for the radar swctrl strategy chirp rise end event.
 */
u8 radar_chirp_swctrl_rise_end_timer_id_get(void);
/**
 * @brief Set the timer ID for the radar swctrl strategy chirp rise end event.
 *
 * This function configures the timer ID to be used for the radar swctrl strategy chirp
 * rise end event. The timer ID specifies which hardware timer will be
 * associated with this event.
 *
 * @param timer_id The new timer ID to set for the radar swctrl strategy chirp rise end event.
 */
void radar_chirp_swctrl_rise_end_timer_id_set(u8 timer_id);

/**
 * @}
 */

/**
 * @}
 */

#ifdef __cpluscplus
}
#endif

#endif /* !__RADAR_H__ */
