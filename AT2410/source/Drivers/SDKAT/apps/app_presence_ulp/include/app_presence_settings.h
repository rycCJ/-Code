/**
 * Copyright (c) 2025, Airtouching Intelligence Technology.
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
#ifndef __APP_PRESENCE_SETTINGS__
#define __APP_PRESENCE_SETTINGS__

#include "at_types.h"

typedef struct {
	u16 delta_sta;
	u16 sensitivity;
	u32 delta_sto;
#ifdef CFG_PRESENCE_DET
	u16 bhr_delta_sta;
	u16 bhr_sensitivity;
	u32 bhr_delta_sto;
#endif
} presence_radar_setting_t;
void* app_presence_ulp_setting_get();
void app_presence_ulp_mdet_delta_set(u16 value);
void app_presence_ulp_mdet_sen_lev_set(u8 lev);
u8 app_presence_ulp_mdet_sen_lev_get(void);
u16 app_presence_ulp_mdet_delta_get(void);
void app_presence_ulp_mdet_undelta_set(u16 value);
u16 app_presence_ulp_mdet_undelta_get(void);

void app_presence_ulp_bhr_delta_set(u16 value);
u16 app_presence_ulp_bhr_delta_get(void);
u16 app_presence_ulp_bhr_undelta_get(void);
void app_presence_ulp_bhr_undelta_set(u16 value);
void app_presence_ulp_bhr_sen_lev_set(u8 lev);
u8 app_presence_ulp_bhr_sen_lev_get(void);

#endif

