/**
 *******************************************************************************
 * @file    radar_ulp.h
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
#ifndef __RADAR_ULP_H__
#define __RADAR_ULP_H__

#ifdef __cplusplus
extern "C" {
#endif

/*******************************************************************************
**                     Includes                                               **
*******************************************************************************/
#include "gpio.h"
#include "radar.h"
#include "at_common.h"

/* Private types -------------------------------------------------------------*/

/* Private Functions ---------------------------------------------------------*/

/* Exported constants --------------------------------------------------------*/

/* Exported Functions --------------------------------------------------------*/
/**
 * @brief Get the on/off status of the radar ULP (Ultra Low Power) module.
 *
 * @return bool True if the radar ULP module is on, false if it is off.
 */
bool radar_ulp_onoff_get(void);
/**
 * @brief Set the on/off status of the radar ULP module.
 *
 * @param radar_ulp_onoff The desired on/off status of the radar ULP module.
 *                        Use true to turn it on, false to turn it off.
 */
void radar_ulp_onoff_set(bool radar_ulp_onoff);


/**
 * @brief Enable LO/Rx/PLL mode during the rising phase of a chirp.
 *
 * This function is used to activate ULP mode specifically during the rising
 * phase of a radar chirp to optimize power consumption.
 */
void radar_ulp_chirp_rise_begin(void);
/**
 * @brief Disable LO/Rx/PLL mode after the rising phase of a chirp.
 *
 * This function is used to deactivate ULP mode after the rising phase of a
 * radar chirp has completed.
 */
void radar_ulp_chirp_rise_end(void);


/**
 * @brief Get the reload ticks value for the radar ULP chirp rise begin timer.
 *
 * This function retrieves the current reload ticks configuration for the
 * radar ULP chirp rise begin timer. The reload ticks determine how often
 * the timer will reload and trigger an event.
 *
 * @return u32 The reload ticks value for the radar ULP chirp rise begin timer.
 */
u32 radar_ulp_chirp_rise_begin_reload_ticks_get(void);
/**
 * @brief Get the reload ticks value for the radar ULP chirp rise end timer.
 *
 * This function retrieves the current reload ticks configuration for the
 * radar ULP chirp rise end timer. The reload ticks determine how often
 * the timer will reload and trigger an event.
 *
 * @return u32 The reload ticks value for the radar ULP chirp rise end timer.
 */
u32 radar_ulp_chirp_rise_end_reload_ticks_get(void);
/**
 * @brief Set the reload ticks value for the radar ULP chirp rise begin timer.
 *
 * This function configures the reload ticks for the radar ULP chirp rise
 * begin timer. The reload ticks determine how often the timer will reload
 * and trigger an event.
 *
 * @param reload_ticks The new reload ticks value to set.
 */
void radar_ulp_chirp_rise_begin_reload_ticks_set(u32 reload_ticks);
/**
 * @brief Set the reload ticks value for the radar ULP chirp rise end timer.
 *
 * This function configures the reload ticks for the radar ULP chirp rise
 * end timer. The reload ticks determine how often the timer will reload
 * and trigger an event.
 *
 * @param reload_ticks The new reload ticks value to set.
 */
void radar_ulp_chirp_rise_end_reload_ticks_set(u32 reload_ticks);


/**
 * @brief Get the timer ID for the radar ULP chirp rise begin event.
 *
 * This function retrieves the timer ID associated with the radar ULP chirp
 * rise begin event. The timer ID is used to identify which hardware timer
 * is being utilized for this specific event.
 *
 * @return u8 The timer ID for the radar ULP chirp rise begin event.
 */
u8 radar_ulp_chirp_rise_begin_timer_id_get();
/**
 * @brief Set the timer ID for the radar ULP chirp rise begin event.
 *
 * This function configures the timer ID to be used for the radar ULP chirp
 * rise begin event. The timer ID specifies which hardware timer will be
 * associated with this event.
 *
 * @param timer_id The new timer ID to set for the radar ULP chirp rise begin event.
 */
void radar_ulp_chirp_rise_begin_timer_id_set(u8 timer_id);
/**
 * @brief Get the timer ID for the radar ULP chirp rise end event.
 *
 * This function retrieves the timer ID associated with the radar ULP chirp
 * rise end event. The timer ID is used to identify which hardware timer
 * is being utilized for this specific event.
 *
 * @return u8 The timer ID for the radar ULP chirp rise end event.
 */
u8 radar_ulp_chirp_rise_end_timer_id_get();
/**
 * @brief Set the timer ID for the radar ULP chirp rise end event.
 *
 * This function configures the timer ID to be used for the radar ULP chirp
 * rise end event. The timer ID specifies which hardware timer will be
 * associated with this event.
 *
 * @param timer_id The new timer ID to set for the radar ULP chirp rise end event.
 */
void radar_ulp_chirp_rise_end_timer_id_set(u8 timer_id);

#ifdef __cplusplus
}
#endif
#endif /* end of __RADAR_ULP_H__ */
