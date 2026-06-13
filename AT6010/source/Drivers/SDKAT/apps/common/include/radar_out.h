/**
 * Copyright (c) 2024, Airtouching Intelligence Technology.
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

#ifndef __RADAR_OUT_H__
#define __RADAR_OUT_H__

#include "at_types.h"
#include "gpio.h"

/**
 * @brief Current radar_out state
 */
typedef enum {
	RADAR_OUT_STATE_OFF,
	RADAR_OUT_STATE_BLINK,
	RADAR_OUT_STATE_ON,
} radar_out_state_t;

/**
 * @brief Radar out context
 */
typedef struct {
	u8 output_value;
	u8 output_gpio_id;
	radar_out_state_t radar_out_state;
	u32 radar_on_dly_frm;  /* keep the radar out on  time according to number of frame. */
	u32 radar_off_dly_frm; /* keep the radar out off time according to number of frame. */
	u32 radar_frame_ival;
}  radar_out_cfg_t;

void radar_out_cfg_init(radar_out_cfg_t *radar_out_cfg);
void radar_out_gpio_set(radar_out_cfg_t *radar_out_cfg, gpio_pin_t gpio);
void radar_out_interval_set(radar_out_cfg_t *radar_out_cfg, u32 radar_frame_ival);
void radar_out_ulp_on(radar_out_cfg_t *radar_out_cfg);
void radar_out_ulp_off(radar_out_cfg_t *radar_out_cfg);
#endif

