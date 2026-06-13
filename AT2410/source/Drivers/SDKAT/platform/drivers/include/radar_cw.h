/**
 * Copyright (c) 2023, Airtouching Intelligence Technology.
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
#ifndef _RADAR_CW_H_
#define _RADAR_CW_H_
#include "at_types.h"

/**
 * radar_cw. h
 * @code{c}
 * u8 radar_cw_init(u32 freq);
 * @endcode
 * @param freq Desired frequency in Megahertz(MHz)
 * @return none.
 *
 * @brief This function is used to initialize cw mode for radar debug.
 * @note: Need to configure radar_rf_pwr_on();
 */
u8 radar_cw_init(u32 freq);

/**
 * radar_cw. h
 * @code{c}
 * void radar_cw_set_freq(u32 freq, u8 chirp_profile_id);
 * @endcode
 *
 * @param freq Desired frequency in Megahertz(MHz)
 * @param chirp_profile_id Chirp id for cw mode
 *
 * @return none.
 *
 * @brief This function is used to initialize cw mode and set the frequency for radar, the radar
 *        driver will convert the frequency to the corrent internal registers value.
 * @note: Need to configure all chirp for user's profile setting.
 *        It should be placed between hal_radar_init and radar_frame_start.
 *        It should quit low power mode, please comment hal_radar_lp_start();.
 *        Need to configure radar_rf_pwr_on();
 * Example usage:
 * @code{c}
 * 	radar_profile_t profile = {
 * 			.subfrm = {
 * 				RADAR_PRF_SUBFRM_1,		// user setting
 * 			}
 * 	};
 * 	for (u8 id = profile.subfrm->chirp_start_id ; id <= profile.subfrm->chirp_end_id; id++) {
 * 	radar_cw_set_freq(START_FREQ_MHZ, id);
 * 	}
 * @endcode
 */
void radar_cw_set_freq(u32 freq, u8 chirp_profile_id);

#endif
