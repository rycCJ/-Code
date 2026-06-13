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

#include "ci_main.h"
#include "ci_cmd.h"
#include "app_sensor_ci.h"
#include "app_sensor_ulp.h"
#include "user_setting.h"
#include "target_config.h"
#include "app_sensor_settings.h"

#ifdef CFG_CI

static ci_setting_cfg_t *user_setting_cfg = NULL;

static void app_sensor_user_default_init(void)
{
	user_setting_cfg = ci_user_setting_ctx_get();

	user_setting_cfg->mot_det_sta = app_sensor_ulp_mdet_undelta_get();
	user_setting_cfg->mot_det_sl = app_sensor_ulp_mdet_sen_lev_get();
	user_setting_cfg->mot_det_sto = app_sensor_ulp_mdet_delta_get();
#ifdef CFG_MICRO_DET
	user_setting_cfg->micro_det_sta = app_sensor_ulp_micro_mdet_undelta_get();
	user_setting_cfg->micro_det_sl = app_sensor_ulp_micro_mdet_sen_lev_get();
	user_setting_cfg->micro_det_sto = app_sensor_ulp_micro_mdet_delta_get();
#endif
}

void app_sensor_ci_init(void)
{
	u8 magic_num;
	s32 len;

	app_sensor_user_default_init();

	user_setting_init();

	if ((s32)USER_SETTING_STATUS_SUCCESS == user_setting_get(CI_CFG_SAVE_NAME, (char *)&magic_num,
			&len)) {
		if (magic_num == CI_SETTING_FLAG_MAGIC) {
			if (0u == ci_setting_get(user_setting_cfg)) {
				app_sensor_ulp_mdet_undelta_set(user_setting_cfg->mot_det_sta);
				app_sensor_ulp_mdet_delta_set(user_setting_cfg->mot_det_sto);
				app_sensor_ulp_mdet_sen_lev_set(user_setting_cfg->mot_det_sl);
#ifdef CFG_MICRO_DET
				app_sensor_ulp_micro_mdet_undelta_set(user_setting_cfg->micro_det_sta);
				app_sensor_ulp_micro_mdet_delta_set(user_setting_cfg->micro_det_sto);
				app_sensor_ulp_micro_mdet_sen_lev_set(user_setting_cfg->micro_det_sl);
#endif
			}
		}
	}
}

u8 app_sensor_ci_mdet_delta_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	u16 val;

	if ((p == NULL) || (len != 2u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret = 0xFFu;
	} else {
		val = ((u16)p[1] << 8) | p[0];
		app_sensor_ulp_mdet_delta_set(val);
		user_setting_cfg->mot_det_sto = val;

		ret_para = (u8)CI_ERR_NO;
		ret = 0u;
	}

	cmd_resp_para(CI_MDET_DELTA_SET, &ret_para, 1u);

	return ret;
}

u8 app_sensor_ci_mdet_delta_get(const u8 *p, u8 len)
{
	u16 val;
	u8 buf[2];

	(void)*p;
	(void)len;
	val = app_sensor_ulp_mdet_delta_get();
	buf[0] = (u8)(val & 0x00FFu);
	buf[1] = (u8)((val & 0xFF00u) >> 8);

	cmd_resp_para(CI_MDET_DELTA_GET, buf, 2u);

	return 0u;
}

u8 app_sensor_ci_mdet_gain_lev_get(const u8 *p, u8 len)
{
	u16 val;
	u8 buf[1];

	(void)*p;
	(void)len;
	val = app_sensor_ulp_mdet_sen_lev_get();
	buf[0] = (u8)(val & 0x00FFu);

	cmd_resp_para(CI_MDET_SSTV_LEV_GET, buf, 1u);

	return 0u;
}

u8 app_sensor_ci_mdet_gain_lev_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;

	if ((p == NULL) || (len != 1u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret = 0xFFu;
	} else {

		app_sensor_ulp_mdet_sen_lev_set(p[0]);
		user_setting_cfg->mot_det_sl = p[0];

		ret_para = (u8)CI_ERR_NO;
		ret = 0u;
	}

	cmd_resp_para(CI_MDET_SSTV_LEV_SET, &ret_para, 1u);

	return ret;
}

#ifdef CFG_MICRO_DET
u8 app_sensor_ci_micro_mdet_delta_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	u16 val;

	if ((p == NULL) || (len != 2u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret = 0xFFu;
	} else {
		val = ((u16)p[1] << 8) | p[0];
		app_sensor_ulp_micro_mdet_delta_set(val);
		user_setting_cfg->micro_det_sto = val;

		ret_para = (u8)CI_ERR_NO;
		ret = 0u;
	}

	cmd_resp_para(CI_MICRO_DELTA_SET, &ret_para, 1u);

	return ret;
}

u8 app_sensor_ci_micro_mdet_delta_get(const u8 *p, u8 len)
{
	u16 val;
	u8 buf[2];

	(void)*p;
	(void)len;
	val = app_sensor_ulp_micro_mdet_delta_get();
	buf[0] = (u8)(val & 0x00FFu);
	buf[1] = (u8)((val & 0xFF00u) >> 8);

	cmd_resp_para(CI_MICRO_DELTA_GET, buf, 2u);

	return 0u;
}

u8 app_sensor_ci_micro_mdet_gain_lev_get(const u8 *p, u8 len)
{
	u16 val;
	u8 buf[1];

	(void)*p;
	(void)len;
	val = app_sensor_ulp_micro_mdet_sen_lev_get();
	buf[0] = (u8)(val & 0x00FFu);

	cmd_resp_para(CI_MICRO_SSTV_LEV_GET, buf, 1u);

	return 0u;
}

u8 app_sensor_ci_micro_mdet_gain_lev_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;

	if ((p == NULL) || (len != 1u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret = 0xFFu;
	} else {

		app_sensor_ulp_micro_mdet_sen_lev_set(p[0]);
		user_setting_cfg->micro_det_sl = p[0];

		ret_para = (u8)CI_ERR_NO;
		ret = 0u;
	}

	cmd_resp_para(CI_MICRO_SSTV_SET, &ret_para, 1u);

	return ret;
}
#endif
#endif
