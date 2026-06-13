/**
 *******************************************************************************
 * @file    hal_radar_ulp.h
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
#ifndef __HAL_RADAR_ULP_H__
#define __HAL_RADAR_ULP_H__

#ifdef __cplusplus
extern "C" {
#endif

/*******************************************************************************
**                     Includes                                               **
*******************************************************************************/
#include "timer.h"
#include "clock.h"
#include "radar_ulp.h"
#include "gpio.h"

#include "hal_clock.h"
 #include "hal_radar.h"
#include "hal_timer.h"

#include "cfg_radar_profile.h"

/* Exported constants --------------------------------------------------------*/
#define CHIRP_IDLE_ULP_SEQUENCE_TEST    (0U)     /* Indicates whether the sequence test is enabled */
#define RELAY_PIN                  GPIO_AON_3	/* Select the pin that indicates the start and end time of the sweep frequency */

/* --global functions---------------------------------------------------------*/
void hal_radar_chirpTimerInit(u8 id, const radar_profile_t *profile);
void hal_radar_ulp_init(void);

#ifdef __cplusplus
}
#endif
#endif /* end of __HAL_RADAR_ULP_H__ */
