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
#include "app_presence_settings.h"
#include "target_config.h"

#define MAX_SEN_LEVEL        10

static presence_radar_setting_t  s_presence_det_cfg = {
	 .delta_sta  =  PARA_MOT_STA_DIST_CM,
	 .sensitivity = PARA_MOT_SENS_LEVEL,
	 .delta_sto   = PARA_MOT_STO_DIST_CM,
#ifdef CFG_PRESENCE_DET
	. bhr_delta_sta   = PARA_BHR_STA_DIST_CM,
	. bhr_sensitivity = PARA_BHR_SENS_LEVEL,
	. bhr_delta_sto   = PARA_BHR_STO_DIST_CM,
#endif
};

void* app_presence_ulp_setting_get()
{
	return (void*)&s_presence_det_cfg;
}
void app_presence_ulp_mdet_delta_set(u16 value)
{
	s_presence_det_cfg.delta_sto = value;
}

u16 app_presence_ulp_mdet_undelta_get(void)
{
	return s_presence_det_cfg.delta_sta;
}

void app_presence_ulp_mdet_undelta_set(u16 value)
{
	 s_presence_det_cfg.delta_sta = value;
}

u16 app_presence_ulp_mdet_delta_get(void)
{
	return s_presence_det_cfg.delta_sto;
}

void app_presence_ulp_mdet_sen_lev_set(u8 lev)
{
	u8 sen_lev  = (lev < MAX_SEN_LEVEL) ? lev : MAX_SEN_LEVEL;

	s_presence_det_cfg.sensitivity = sen_lev;
}

u8 app_presence_ulp_mdet_sen_lev_get(void)
{
	return  s_presence_det_cfg.sensitivity;
}
#ifdef CFG_PRESENCE_DET

void app_presence_ulp_bhr_delta_set(u16 value)
{
	s_presence_det_cfg.bhr_delta_sto = value;
}

u16 app_presence_ulp_bhr_delta_get(void)
{
	return s_presence_det_cfg.bhr_delta_sto;
}

u16 app_presence_ulp_bhr_undelta_get(void)
{
	return s_presence_det_cfg.bhr_delta_sta;
}

void app_presence_ulp_bhr_undelta_set(u16 value)
{
	 s_presence_det_cfg.bhr_delta_sta = value;
}

void app_presence_ulp_bhr_sen_lev_set(u8 lev)
{
	u8 sen_lev  = (lev < MAX_SEN_LEVEL) ? lev : MAX_SEN_LEVEL;

	s_presence_det_cfg.bhr_sensitivity = sen_lev;
}

u8 app_presence_ulp_bhr_sen_lev_get(void)
{
	return  s_presence_det_cfg.bhr_sensitivity;
}
#endif
