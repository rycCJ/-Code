/**
 *******************************************************************************
 * @file    radar_out.c
 * @author  Airtouch Software Team
 * @brief   radar out control
 *******************************************************************************
 * @copyright Copyright (c) 2024, Airtouching Intelligence Technology.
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
#include "radar_out.h"

void radar_out_cfg_init(radar_out_cfg_t *radar_out_cfg)
{
	radar_out_cfg->radar_out_state  = RADAR_OUT_STATE_OFF;
	radar_out_cfg->radar_on_dly_ms  = PARA_LIGHT_ON_TIME_MS ;
	radar_out_cfg->radar_off_dly_ms = PARA_LIGHT_SILENT_TIME_MS ;
	radar_out_cfg->output_value = 0u;
	radar_out_cfg->output_gpio_id = GPIO_AON_2;
}

void radar_out_gpio_set(radar_out_cfg_t *radar_out_cfg, gpio_pin_t gpio)
{
	radar_out_cfg->output_gpio_id = gpio;
}

void radar_out_interval_set(radar_out_cfg_t *radar_out_cfg, u32 radar_frame_ival)
{
	radar_out_cfg->radar_frame_ival = radar_frame_ival;
}

void radar_out_ulp_on(radar_out_cfg_t *radar_out_cfg)
{
    /**< Light control, 0:Single induction mode, 1:time accumulation mode-> */
    #if (PARA_LIGHT_CONTROL_MODE == 0)
    if(radar_out_cfg->radar_out_state == RADAR_OUT_STATE_OFF) {
        radar_out_cfg->output_value = 1U;
        gpio_set_value(radar_out_cfg->output_gpio_id, radar_out_cfg->output_value);
        radar_out_cfg->radar_out_state = RADAR_OUT_STATE_BLINK;
        radar_out_cfg->radar_on_dly_ms = PARA_LIGHT_ON_TIME_MS;
    } else {
        if((radar_out_cfg->radar_on_dly_ms < radar_out_cfg->radar_frame_ival) || (radar_out_cfg->radar_on_dly_ms > 0x0000ffff)) { /* Prevent underflow situations */
            radar_out_cfg->output_value = 0U;
            gpio_set_value(radar_out_cfg->output_gpio_id, radar_out_cfg->output_value);
            radar_out_cfg->radar_off_dly_ms -= radar_out_cfg->radar_frame_ival;

        if((radar_out_cfg->radar_off_dly_ms < radar_out_cfg->radar_frame_ival ) || (radar_out_cfg->radar_off_dly_ms > 0x0000ffff)) { /* Prevent underflow situations */
                radar_out_cfg->radar_out_state = RADAR_OUT_STATE_OFF;
                radar_out_cfg->radar_on_dly_ms = PARA_LIGHT_ON_TIME_MS ;
                radar_out_cfg->radar_off_dly_ms = PARA_LIGHT_SILENT_TIME_MS ;
            }
        } else {
            radar_out_cfg->radar_on_dly_ms -= radar_out_cfg->radar_frame_ival;
        }
    }
    #else
    gpio_set_value(radar_out_cfg->output_gpio_id, 1);
    radar_out_cfg->radar_on_dly_ms = PARA_LIGHT_ON_TIME_MS;
    radar_out_cfg->radar_out_state = RADAR_OUT_STATE_ON;
    #endif
}

void radar_out_ulp_off(radar_out_cfg_t *radar_out_cfg)
{
    /**< Light control, 0:Single induction mode, 1:time accumulation mode-> */
    #if (PARA_LIGHT_CONTROL_MODE == 0)
    if((radar_out_cfg->radar_on_dly_ms >= radar_out_cfg->radar_frame_ival) && (radar_out_cfg->radar_on_dly_ms < 0x0000ffff)) { /* Prevent underflow situations */
        radar_out_cfg->radar_on_dly_ms -= radar_out_cfg->radar_frame_ival;
    } else {
        gpio_set_value(radar_out_cfg->output_gpio_id, 0);
        radar_out_cfg->output_value = 0U;
        radar_out_cfg->radar_out_state = RADAR_OUT_STATE_OFF;
        radar_out_cfg->radar_on_dly_ms = PARA_LIGHT_ON_TIME_MS;
        radar_out_cfg->radar_off_dly_ms = PARA_LIGHT_SILENT_TIME_MS;
    }
    #else
    if(radar_out_cfg->radar_out_state != RADAR_OUT_STATE_OFF) {
        if (radar_out_cfg->radar_on_dly_ms >= radar_out_cfg->radar_frame_ival) {
            radar_out_cfg->radar_on_dly_ms -= radar_out_cfg->radar_frame_ival;
        } else {
            radar_out_cfg->radar_on_dly_ms = 0;
        }
            
        if(radar_out_cfg->radar_on_dly_ms == 0) { /* Prevent underflow situations */
            gpio_set_value(radar_out_cfg->output_gpio_id, 0);
            radar_out_cfg->radar_off_dly_ms = PARA_LIGHT_SILENT_TIME_MS ;
            radar_out_cfg->radar_out_state = RADAR_OUT_STATE_OFF;
        }
    } else {
        if (radar_out_cfg->radar_off_dly_ms >= radar_out_cfg->radar_frame_ival) {
            radar_out_cfg->radar_off_dly_ms -= radar_out_cfg->radar_frame_ival;
        } else {
            radar_out_cfg->radar_off_dly_ms = 0;
        }
    }
    #endif
}

