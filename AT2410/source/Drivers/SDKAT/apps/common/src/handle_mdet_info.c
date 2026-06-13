/**
 *******************************************************************************
 * @file    handle_mdet_info.c
 * @author  Airtouch Software Team
 * @brief   User process the motion detection information on their own.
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

#include "handle_mdet_info.h"
#include "atlog.h"
#include "ci_adapter.h"
#include "hal_uart.h"
#include "uart.h"
#include "ci_auto_report.h"
#include "ci_para.h"
#include "target_config.h"
#include "ci_cmd.h"

#ifdef CFG_APP_XIAOMI_CASCADE
#include "ci_cascade.h"
#endif

#include "at_malloc.h"
#if defined(ULP_PROG_1) || defined(ULP_PROG_2)
#include "at_malloc_defs.h"
#include "ulp_mem.h"
#else
#include "osal.h"
#endif

#define SIN_COS_TABLE {\
        0x0000, 0x023B, 0x0477, 0x06B2, 0x08ED, 0x0B27, 0x0D61, 0x0F99,\
        0x11D0, 0x1406, 0x163A, 0x186C, 0x1A9C, 0x1CCB, 0x1EF7, 0x2120,\
        0x2348, 0x256C, 0x278D, 0x29AC, 0x2BC7, 0x2DDF, 0x2FF3, 0x3203,\
        0x340F, 0x3618, 0x381C, 0x3A1C, 0x3C17, 0x3E0E, 0x4000, 0x41EC,\
        0x43D4, 0x45B6, 0x4793, 0x496A, 0x4B3C, 0x4D08, 0x4ECD, 0x508D,\
        0x5246, 0x53F9, 0x55A6, 0x574B, 0x58EA, 0x5A82, 0x5C13, 0x5D9C,\
        0x5F1F, 0x609A, 0x620D, 0x6379, 0x64DD, 0x6639, 0x678D, 0x68D9,\
        0x6A1D, 0x6B59, 0x6C8C, 0x6DB7, 0x6ED9, 0x6FF3, 0x7104, 0x720C,\
        0x730B, 0x7401, 0x74EF, 0x75D3, 0x76AD, 0x777F, 0x7847, 0x7906,\
        0x79BC, 0x7A68, 0x7B0A, 0x7BA3, 0x7C32, 0x7CB8, 0x7D33, 0x7DA5,\
        0x7E0E, 0x7E6C, 0x7EC1, 0x7F0B, 0x7F4C, 0x7F83, 0x7FB0, 0x7FD3,\
        0x7FEC, 0x7FFB, 0x8000\
}

static const u16 m_sin_cos_table[91] = SIN_COS_TABLE;

/* Global Functions ------------------------------------------------------------------------------*/

void handle_mdet_info_all(void *info)
{
	if (NULL == info) {
		return;
	}

	fmcw_det_info_t *fmcw = (fmcw_det_info_t *)info;

	if (fmcw->is_detected == 1)
		logi("%d cm\n\r", fmcw->range_val / 10);

	auto_report_resp_para(DET_TYPE_ALL, (u8 *)fmcw, sizeof(fmcw_det_info_t));
}

void handle_mdet_info_htm(void *info)
{
	if (NULL == info) {
		return;
	}

	htm_det_info_t *htm_hdl = (htm_det_info_t *)info;
	if(htm_hdl->status == 3) {
		logi("htm res:%dmm\n\r", htm_hdl->htm);
	} else if(htm_hdl->status == 2){
		logi("htm sta \n\r");
	} else if (htm_hdl->status == 1){
		if(htm_hdl->htm == 0) {
			logi("htm cal failed\n\r");
		} else {
			logi("htm cal done\n\r");
		}
	}

	auto_report_resp_para(DET_TYPE_HTM, (u8 *)htm_hdl, sizeof(htm_det_info_t));
}

void handle_mdet_info_pod(void *info)
{
	if (NULL == info) {
		return;
	}

	pod_det_info_t *pod = (pod_det_info_t *)info;

	auto_report_resp_para(DET_TYPE_POD, (u8 *)pod, sizeof(pod_det_info_t));
}

void handle_mdet_info_mot(fmcw_det_info_t *info)
{
	if (NULL == info) {
		return;
	}

	mot_det_info_t *mot = (mot_det_info_t *)info;

	if (mot->is_detected == 1) {
		logi("d:%d,s:%d\n\r",mot->range_val,mot->det_result);
	}

	auto_report_resp_para(DET_TYPE_MOT, (u8 *)mot, sizeof(mot_det_info_t));
}

void handle_mdet_info_presence(fmcw_det_info_t *info)
{
	if (NULL == info) {
		return;
	}

	presence_det_info_t *presence_det = (presence_det_info_t *)info;

	if (presence_det->is_detected == 1) {
		logi("d:%d,s:%d\n\r",presence_det->range_val,presence_det->det_result);
	}

	auto_report_resp_para(DET_TYPE_PRESENCE, (u8 *)presence_det, sizeof(presence_det_info_t));
}

void handle_mdet_info_rgn(rgn_det_info_t *info)
{
	if (NULL == info) {
		return;
	}

	for(u8 i = 0; i < info->obj_num;i++ ) {
		logi("obj_id:%d,dist:%dcm,angle:%d\n\r", i,info->obj[i].range_val/10,info->obj[i].angle_val);
	}

	auto_report_resp_para(DET_TYPE_RGN, (u8 *)info, sizeof(rgn_det_info_t));
}

void handle_mdet_info_hand(hand_det_info_t *info)
{
	if (NULL == info) {
		return;
	}
	if(info->gs == 1 || info->gs == 2) {
		logi("gs:%d\n\r", info->gs);
	}
#ifdef CFG_CUST_FOTILE
	ci_report_data_update((u8 *)info, sizeof(hand_det_info_t));
#elif defined(CFG_CUST_VATTI)
	ci_report_data_update_vatti((u8 *)info, sizeof(hand_det_info_t));
#else
	auto_report_resp_para(DET_TYPE_HAND, (u8 *)info, sizeof(hand_det_info_t));
#endif
}

void handle_mdet_info_multitarget(multitarget_det_info_t *info)
{
	if (NULL == info) {
		return;
	}
	for(u8 i = 0; i < info->obj_num;i++ ) {
		logi("obj_id:%d,dist:%dcm,angle:%d,vb:%d\n\r", info->obj[i].objid,info->obj[i].range_val,info->obj[i].angle_val,info->obj[i].velo_val);
	}

	u8 actual_len = sizeof(multitarget_det_info_t) - sizeof(multitarget_obj_info_t) * (8 - info->obj_num);
#ifdef CFG_CUST_AIRMATE
	ci_adapter_auto_report_airmate(DET_TYPE_MULTITARGET, (u8 *)info, actual_len);
#elif defined(CFG_CUST_HAIER_AC)
	ci_adapter_info_set_haier_ac(DET_TYPE_MULTITARGET, (u8 *)info, actual_len);
#elif defined(CFG_CUST_AUX)
	ci_adapter_auto_report_aux(DET_TYPE_MULTITARGET, (u8 *)info, actual_len);
#elif defined(CFG_CUST_MIDEA)
	ci_adapter_auto_report_midea_air(DET_TYPE_MULTITARGET, (u8 *)info, actual_len);
#elif defined(CFG_APP_XIAOMI_CASCADE)
	ci_cascade_det_info_set((u8 *)info);
#else
	auto_report_resp_para(DET_TYPE_MULTITARGET, (u8 *)info, actual_len);
#endif
}

void handle_mdet_pc_data(void *pc, u8 size)
{
	if (NULL == pc) {
		return;
	}
#ifndef CFG_DET_INFO_OUT
	/* No need to output, directly exit */
	return;
#endif
	cmd_resp_para(_CI_CMD_MDET_PC_DAT, (u8 *)pc, size);
}

void handle_coords_cal(s32 angle, s32 length, coords_point_t *pos)
{
	if (angle >= 0 && angle <= 90) {
		s32 index = angle;
		s32 angsin = m_sin_cos_table[index];
		s32 angcos = m_sin_cos_table[90 - index];

		pos->x = length * angsin >> 15;
		pos->y = length * angcos >> 15;

	} else if (angle < 0 && angle >= -90) {
		s32 index = -angle;

		s32 angsin = m_sin_cos_table[index];
		s32 angcos = m_sin_cos_table[90 - index];

		pos->x = -1 * length * angsin >> 15;
		pos->y = length * angcos >> 15;
	} else {
		pos->x = 0;
		pos->y = length;
	}
}
