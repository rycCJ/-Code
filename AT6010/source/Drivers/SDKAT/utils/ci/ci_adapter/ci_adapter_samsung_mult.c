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

#include "apps_multitarget.h"
#include "at_chips.h"
#include "ci_adapter.h"
#include "ci_cmd.h"
#include "handle_mdet_info.h"
#include "osal.h"
#include "pmu.h"
#include "radar.h"
#include "radar_mgr.h"
#include "spi_flash_drv.h"
#include "sys_msg.h"

#if defined(CFG_CI)

/* Constants ------------------------------------------------------------------------------------*/

#define CUST_BAUDRATE       38400U

#define REPORT_FRAME_HEADER 0x325A
#define REPORT_FRAME_TAIL   0x34

#define PA_ONOFF_SET        0x40
#define MAX_DIST_SET        0x41
#define MIN_DIST_SET        0x42
#define ANGLE_SET           0x43
#define OBJ_NUM_SET         0x44
#define LEVEL_SET           0x45
#define FRAME_INTER_SET     0x46
#define ALL_PARA_SET        0x47
#define DATA_REPORT         0x48
#define KEEP_TIME_SET       0x49
#define MIN_KEEP_DIS        0x4A
#define MIN_KEEP_ANG        0x4B
#define PARAS_GET           0x4C
#define BAUD_SET            0x4D

#define GET_CHIP_ID         0xE6
#define GET_FW_VER          0xFE
#define RADAR_RESET         0x13
#define OTA_UPDATE          0x83
#define SAVE_TO_FLASH       0x08
#define REPORT_ONCE         0x09

#define SAVE_FLASH_OFFSET   0x3F000
#define SAVE_DATA_SIZE      0x100

/* Data Types -----------------------------------------------------------------------------------*/

#pragma pack(1)

typedef struct {
	u16 head;
	u8  id;
	u8  data_len;
	u8 *data;
	u8  check;
	u8  tail;
} cmd_t;

typedef struct {
	u16 head;
	u8  frame_id;
	u8  length;
	u8 *data;
	u8  check;
	u8  tail;
} report_data_t;

typedef cmd_t ack_resp_t;

typedef cmd_t resp_t;

typedef struct {
	u16 max_dis;   // Maximum distance
	u16 min_dis;   // Minimum distance
	u8  l_angle;   // Left angle
	u8  r_angle;   // Right angle
	u8  tar_num;   // Target number
	u8  level;     // Level
	u8  frame_inv; // Frame interval in ms
	u8  keep_time;
	u8  hold_dis;
	u8  hold_ang;
	u32 baud_rate;
} samsung_para_t;

#pragma pack()

typedef struct {
	u8            cid;
	ci_cmd_func_t func;
} cmd_cfg_t;

/* Private Function Declaration ----------------------------------------------------------------*/

static ci_cmd_result_t max_dist_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t min_dist_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t angle_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t obj_num_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t level_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t frame_inter_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t all_para_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t keep_time_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t min_keep_dis_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t min_keep_ang_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t baud_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);

static ci_cmd_result_t pa_ctrl_onoff(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t data_report(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t get_chip_id(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t get_fw_ver(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t radar_reset(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t ota_update(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t save_to_flash(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t report_once(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t paras_get(const u8 *data, u16 size, u8 *ret, u16 *ret_size);

static u8   check_obj_is_valid(multitarget_obj_info_t obj);
static void upload_detect_info(u8 *para, u8 obj_num);

/* Private Variables ----------------------------------------------------------------------------*/

static u8                     obj_num           = 0;
static u8                     m_report_onoff    = 0;
static u8                     m_report_ctrl     = 0u;
static u8                     m_flash_save_flag = 0;
static u16                    m_frame_idx       = 0;
static u8                     m_ready_buf[7]    = {0x32, 0x59, 0xFF, 0x01, 0x00, 0xA7, 0x34};
static u8                     m_sw_ver[8]       = {0x00, 0x05, 0x00, 0x01, 0x09, 0x01, 0x01, 0xFF};
static multitarget_det_info_t det_info          = {0};

static const samsung_para_t *flash_params     = (const samsung_para_t *)0x0803F000;

static samsung_para_t m_samsung_para = {
    .max_dis   = 800, // Default max distance
    .min_dis   = 0,   // Default min distance
    .l_angle   = 60,  // Default left angle
    .r_angle   = 60,  // Default right angle
    .tar_num   = 2,   // Default target number
    .level     = 3,   // Default level
    .frame_inv = 1,   // Default frame interval unit: 50ms
    .keep_time = 20u,
    .hold_dis  = 3u,
    .hold_ang  = 50u,
    .baud_rate = CUST_BAUDRATE,
};

static const cmd_cfg_t m_cmd_map[] = {
    {PA_ONOFF_SET, pa_ctrl_onoff},
    {MAX_DIST_SET, max_dist_set},
    {MIN_DIST_SET, min_dist_set},
    {ANGLE_SET, angle_set},
    {OBJ_NUM_SET, obj_num_set},
    {LEVEL_SET, level_set},
    {FRAME_INTER_SET, frame_inter_set},
    {ALL_PARA_SET, all_para_set},
    {DATA_REPORT, data_report},
    {KEEP_TIME_SET, keep_time_set},
    {GET_CHIP_ID, get_chip_id},
    {GET_FW_VER, get_fw_ver},
    {RADAR_RESET, radar_reset},
    {OTA_UPDATE, ota_update},
    {SAVE_TO_FLASH, save_to_flash},
    {REPORT_ONCE, report_once},
    {MIN_KEEP_DIS, min_keep_dis_set},
    {MIN_KEEP_ANG, min_keep_ang_set},
    {PARAS_GET, paras_get},
    {BAUD_SET, baud_set},
};

/* Private Function Implementation --------------------------------------------------------------*/

/* Other Function Implementation ------------------------------------------------------------------*/

static void para_save_to_flash(void)
{
	if (!m_flash_save_flag)
		return;
	u8  len     = sizeof(m_samsung_para);
	u32 w_bytes = 0u;

	u32 start, end;
	start = (SAVE_FLASH_OFFSET);
	end   = (start + SAVE_DATA_SIZE);
	spi_flash_erase(start, end);

	u8 *tmp_addr = (u8 *)&m_samsung_para;
	for (u8 i = 0; i < len; i++) {
		spi_flash_write(SAVE_FLASH_OFFSET + i, 1, &w_bytes, (const u8 *)tmp_addr);
		tmp_addr++;
	}
	m_flash_save_flag = 0;
}

static u16 convert_s32_to_u15(s32 value)
{
	u16 ret = 0;
	u32 abs_value;
	if (value < 0) {
		abs_value = -value;
		ret &= ~(1U << 15);
	} else {
		abs_value = value;
		ret |= (1U << 15);
	}
	abs_value = (abs_value > 0x7FFF) ? 0x7FFF : abs_value;
	ret |= abs_value;
	return ret;
}

static u8 calc_check_code(u8 *buf, u8 len)
{
	u8 ret = buf[1];
	for (u8 i = 2; i < len; i++) {
		ret ^= buf[i];
	}

	return ret;
}

static void ci_write_frm(resp_t *resp)
{
	u8 idx       = 0;
	u8 buf[32]   = {0};
	u8 check_sum = 0U;

	buf[idx++] = resp->head & 0xFFU;
	buf[idx++] = (resp->head >> 8U) & 0xFFU;
	buf[idx++] = resp->id;
	buf[idx++] = resp->data_len;
	for (u8 i = 0; i < resp->data_len; i++) {
		buf[idx++] = resp->data[i];
	}

	check_sum  = calc_check_code((u8 *)buf, idx);
	buf[idx++] = check_sum;
	buf[idx++] = resp->tail;

	ci_send_bytes(buf, idx);
}

static void resp_para_samsung(u16 cmd_id, u8 *para, u8 len)
{
	resp_t resp = {0};

	resp.head     = 0x5932;
	resp.id       = cmd_id;
	resp.data_len = len;
	if (len != 0u) {
		resp.data = para;
	}
	resp.tail = 0x34;
	ci_write_frm(&resp);
}

/* CMD Function Implementation ------------------------------------------------------------------*/

static ci_cmd_result_t baud_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 ret_val = 0u;
	if (size != 4) {
		ret_val = 0xFF;
		resp_para_samsung(BAUD_SET, (u8 *)&ret_val, 1);
		return CI_RESULT_FAIL;
	}
	u32 baudrate = 0;
	baudrate = data[3] << 24 | data[2] << 16 | data[1] << 8 | data[0];
	resp_para_samsung(BAUD_SET, (u8 *)&ret_val, 1);
	m_samsung_para.baud_rate = baudrate;
	uart_baudrate_reset(0, baudrate);
	m_flash_save_flag = 1;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t paras_get(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 buf[20] = {0};
	buf[0] = m_samsung_para.max_dis & 0xFF;
	buf[1] = (m_samsung_para.max_dis >> 8) & 0xFF;
	buf[2] = m_samsung_para.min_dis & 0xFF;
	buf[3] = (m_samsung_para.min_dis >> 8) & 0xFF;
	buf[4] = m_samsung_para.l_angle;
	buf[5] = m_samsung_para.r_angle;
	buf[6] = m_samsung_para.tar_num;
	buf[7] = m_samsung_para.level;
	buf[8] = m_samsung_para.frame_inv;
	buf[9] = m_samsung_para.keep_time;
	buf[10]= m_samsung_para.hold_dis;
	buf[11]= m_samsung_para.hold_ang;
	buf[12] = m_samsung_para.baud_rate & 0xFF;
	buf[13] = (m_samsung_para.baud_rate >> 8) & 0xFF;
	buf[14] = (m_samsung_para.baud_rate >> 16) & 0xFF;
	buf[15] = (m_samsung_para.baud_rate >> 24) & 0xFF;

	resp_para_samsung(PARAS_GET, (u8 *)buf, 16);
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t min_keep_dis_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 ret_para = 0u;
	if (data[0] < 1 || size != 1) {
		ret_para = 0xFF;
	} else {
		m_samsung_para.hold_dis = data[0];
		mdet_set_multitarget_minholddistance_delta(data[0]);
		m_flash_save_flag = 1;
	}

	resp_para_samsung(MIN_KEEP_DIS, (u8 *)&ret_para, 1);
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t min_keep_ang_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 ret_para = 0u;
	if (data[0] < 1 || size != 1) {
		ret_para = 0xFF;
	} else {
		m_samsung_para.hold_ang = data[0];
		mdet_set_multitarget_maxholdangle_delta(data[0]);
		m_flash_save_flag = 1;
	}

	resp_para_samsung(MIN_KEEP_ANG, (u8 *)&ret_para, 1);
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t pa_ctrl_onoff(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	if (data[0] == 0x01) {
		radar_mgr_worker_run();
	} else if (data[0] == 0x00) {
		radar_mgr_worker_halt();
	}
	resp_para_samsung(PA_ONOFF_SET, (u8 *)&data[0], 1);
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t max_dist_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8  ret_para = 0;
	u16 val      = (data[1] << 8) | data[0];
	if (val < m_samsung_para.min_dis) {
		ret_para = 0xFF;
		resp_para_samsung(MAX_DIST_SET, (u8 *)&ret_para, 1);
		return CI_RESULT_FAIL;
	}
	m_samsung_para.max_dis = val;
	resp_para_samsung(MAX_DIST_SET, (u8 *)&ret_para, 1);
	m_flash_save_flag = 1;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t min_dist_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8  ret_para = 0;
	u16 val      = (data[1] << 8) | data[0];
	if (val > m_samsung_para.max_dis) {
		ret_para = 0xFF;
		resp_para_samsung(MIN_DIST_SET, (u8 *)&ret_para, 1);
		return CI_RESULT_FAIL;
	}
	m_samsung_para.min_dis = val;
	resp_para_samsung(MIN_DIST_SET, (u8 *)&ret_para, 1);
	m_flash_save_flag = 1;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t angle_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 ret_para = 0u;
	if (data[0] == 0u) {
		m_samsung_para.l_angle = data[1];
	} else if (data[0] == 1u) {
		m_samsung_para.r_angle = data[1];
	}
	resp_para_samsung(ANGLE_SET, (u8 *)&ret_para, 1);
	m_flash_save_flag = 1;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t obj_num_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 ret_para = 0;
	if (data[0] > 2) {
		ret_para = 0xFF;
		resp_para_samsung(OBJ_NUM_SET, (u8 *)&ret_para, 1);
		return CI_RESULT_FAIL;
	}
	m_samsung_para.tar_num = data[0];
	resp_para_samsung(OBJ_NUM_SET, (u8 *)&ret_para, 1);
	m_flash_save_flag = 1;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t level_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 ret_para          = 0;
	m_samsung_para.level = data[0];
	mdet_set_multitarget_sensitivity_delta(data[0]);
	resp_para_samsung(LEVEL_SET, (u8 *)&ret_para, 1);
	m_flash_save_flag = 1;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t frame_inter_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 ret_para              = 0;
	m_samsung_para.frame_inv = data[0];
	resp_para_samsung(FRAME_INTER_SET, (u8 *)&ret_para, 1);
	m_flash_save_flag = 1;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t all_para_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 ret_para = 0;
	if (size < 0x10) {
		ret_para = 0xFF;
		resp_para_samsung(ALL_PARA_SET, (u8 *)&ret_para, 1);
		return CI_RESULT_FAIL;
	}
	u32 baud_rate            = 0u;
	m_samsung_para.max_dis   = (data[1] << 8) | data[0];
	m_samsung_para.min_dis   = (data[3] << 8) | data[2];
	m_samsung_para.l_angle   = data[4];
	m_samsung_para.r_angle   = data[5];
	m_samsung_para.tar_num   = data[6];
	m_samsung_para.level     = data[7];
	m_samsung_para.frame_inv = data[8];
	m_samsung_para.keep_time = data[9];
	m_samsung_para.hold_dis  = data[10];
	m_samsung_para.hold_ang  = data[11];
	baud_rate = data[15] << 24 | data[14] << 16 | data[13] << 8 | data[12];
	m_samsung_para.baud_rate = baud_rate;

	mdet_set_multitarget_minholddistance_delta(m_samsung_para.hold_dis);
	mdet_set_multitarget_maxholdangle_delta(m_samsung_para.hold_ang);
	mdet_set_multitarget_keeptime_delta(m_samsung_para.keep_time);

	resp_para_samsung(ALL_PARA_SET, (u8 *)&ret_para, 1);
	uart_baudrate_reset(0, baud_rate);
	m_flash_save_flag = 1;
	para_save_to_flash();
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t data_report(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	if (data[0] == 0x01) {
		m_report_onoff = 1; // Enable report
	} else if (data[0] == 0x00) {
		m_report_onoff = 0; // Disable report
	}
	m_report_ctrl = 0u;
	resp_para_samsung(DATA_REPORT, (u8 *)&data[0], 1);
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t keep_time_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 ret_para              = 0u;
	m_samsung_para.keep_time = data[0];
	mdet_set_multitarget_keeptime_delta(data[0]);
	resp_para_samsung(KEEP_TIME_SET, &ret_para, 1);
	m_flash_save_flag = 1;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t get_chip_id(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 uuid[8] = {0};
	radar_drv_get_uuid(uuid);
	resp_para_samsung(GET_CHIP_ID, uuid, sizeof(uuid));
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t get_fw_ver(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	resp_para_samsung(GET_FW_VER, m_sw_ver, sizeof(m_sw_ver));
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t radar_reset(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	if (data[0] == 0x01) {
		m_report_onoff = 0u;
		radar_mgr_worker_halt();
		resp_para_samsung(RADAR_RESET, (u8 *)&data[0], 1);
		delay_ms(1);
		pmu_set_bootmode(PMU_BOOTMODE_FLASH);
		NVIC_SystemReset();
	}
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t ota_update(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	m_report_onoff = 0;
	u8 ret_para    = 0u;
	resp_para_samsung(OTA_UPDATE, &ret_para, 1);

	ci_dld_start(NULL, 0);

	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t save_to_flash(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8 ret_para = 0;
	if (data[0] == 0x01) {
		para_save_to_flash();
		resp_para_samsung(SAVE_TO_FLASH, &ret_para, 1);
	}
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t report_once(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	u8  idx         = 0;
	u8  min_obj     = 0;
	u16 snr         = 0;
	u8  invalid_num = 0;
	u8  para[40]    = {0};

	min_obj = (obj_num <= m_samsung_para.tar_num) ? obj_num : m_samsung_para.tar_num;

	/* Convert data format to x,y,speed,resolution */
	for (u8 i = 0; i < min_obj; i++) {
		/* Add obj check function */
		if (check_obj_is_valid(det_info.obj[i])) {
			++invalid_num;
			continue;
		}
		snr                = radar_multitarget_targetSNR_get(det_info.obj[i].objid);
		coords_point_t pos = {0};
		handle_coords_cal(det_info.obj[i].angle_val, det_info.obj[i].range_val, &pos);
		para[idx++] = i + 1 - invalid_num;
		para[idx++] = (det_info.obj[i].range_val >> 0) & 0xFF;
		para[idx++] = (det_info.obj[i].range_val >> 8) & 0xFF;
		para[idx++] = det_info.obj[i].velo_val;
		para[idx++] = det_info.obj[i].angle_val;
		para[idx++] = radar_multitarget_holdstatus_get(det_info.obj[i].objid) + 1; /* move type */
		para[idx++] = (snr > 255) ? 255 : snr;                                     /* snr */
		para[idx++] = (pos.x >> 0) & 0xFF;
		para[idx++] = (pos.x >> 8) & 0xFF;
		para[idx++] = (pos.y >> 0) & 0xFF;
		para[idx++] = (pos.y >> 8) & 0xFF;
	}
	upload_detect_info(para, min_obj - invalid_num);

	return CI_RESULT_SUCCESS;
}

/* Adapter Function Implementation --------------------------------------------------------------*/

static void ci_radar_ready_samsung(void)
{
	ci_send_bytes(m_ready_buf, 7);
}

static void report_to_buf(report_data_t *report, u8 num)
{
	u8 idx     = 0u;
	u8 buf[40] = {0};
	buf[idx++] = (report->head >> 8) & 0xFF;
	buf[idx++] = report->head & 0xFF;
	buf[idx++] = report->frame_id;
	buf[idx++] = report->length;

	if (num == 0) {
		buf[idx++] = report->data[0];
	} else {
		for (u8 i = 0; i < num * 11; i++) {
			buf[idx++] = report->data[i];
		}
	}

	u8 check   = calc_check_code(buf, idx);
	buf[idx++] = check;
	buf[idx++] = report->tail;
	ci_send_bytes(buf, idx);
}

static void upload_detect_info(u8 *para, u8 obj_num)
{
	u8            no_per[1]   = {0};
	report_data_t report_data = {0};
	report_data.head          = REPORT_FRAME_HEADER;
	report_data.frame_id      = m_frame_idx;
	if (obj_num == 0) {
		report_data.length = 1u;
		report_data.data   = no_per;
	} else {
		report_data.length = obj_num * 11;
		report_data.data   = para;
	}
	report_data.tail = REPORT_FRAME_TAIL;

	report_to_buf(&report_data, obj_num);
	m_frame_idx++;
	if (m_frame_idx > 0xFF) {
		m_frame_idx = 0;
	}
}

ATTR_RAM_SECTION static void ci_adapter_rx_cmd_proc(ci_port_ctx_t *ctx, u8 dat)
{
	switch (ctx->state) {
	case CI_STATE_HEAD:
		if (dat == 0x32 || dat == 0x58) {
			ctx->rx_buf[ctx->rx_idx++] = dat;
			if (++ctx->para_len == 2u) {
				ctx->state    = CI_STATE_CMD;
				ctx->para_len = 0;
			}
			if (OSAL_OK != osal_timer_start(&ctx->tm_timeout)) {
				ci_port_reset();
			}
		} else {
			ctx->para_len = 0;
			ctx->rx_idx   = 0;
		}
		break;

	case CI_STATE_CMD:
		ctx->rx_buf[ctx->rx_idx++] = dat;
		ctx->state                 = CI_STATE_PARA_LEN;
		break;

	case CI_STATE_PARA_LEN:
		ctx->rx_buf[ctx->rx_idx++] = dat;
		ctx->para_len              = dat;
		if (ctx->para_len == 0u) {
			ctx->state = CI_STATE_CHECK_CODE;
		} else {
			ctx->state = CI_STATE_PARA;
		}
		break;

	case CI_STATE_PARA:
		ctx->rx_buf[ctx->rx_idx++] = dat;
		ctx->para_len--;
		if (ctx->para_len == 0) {
			ctx->state = CI_STATE_CHECK_CODE;
		}
		break;

	case CI_STATE_CHECK_CODE:
		ctx->rx_buf[ctx->rx_idx++] = dat;
		ctx->state                 = CI_STATE_TAIL;
		break;

	case CI_STATE_TAIL:
		if (dat == 0x34) {
			ctx->rx_buf[ctx->rx_idx++] = dat;
			osal_msg_t msg;
			msg.id   = (u32)MSG_SYS_CI_FRAME_RECEIVED;
			msg.para = (u32)ctx->rx_buf;
			(void)osal_task_send_msg(MOD_SYS, &msg, OSAL_WAIT_FOREVER);

			ctx->state    = CI_STATE_HEAD;
			ctx->is_ready = 1;
			ctx->para_len = 0;
			osal_timer_stop(&ctx->tm_timeout);
		} else {
			ctx->para_len = 0;
			ctx->rx_idx   = 0;
			ctx->state    = CI_STATE_HEAD;
		}
		break;
	default:
		break;
	}
}

static void rx_buf_parser(cmd_t *frm, u8 *buf, u8 buf_len)
{
	frm->head     = (buf[1] << 8U) | buf[0];
	frm->id       = buf[2];
	frm->data_len = buf[3];
	frm->data     = &buf[4];
	frm->check    = buf[buf_len - 2];
	frm->tail     = buf[buf_len - 1];
}

static u8 frm_check_samsung(u8 *buf, u8 buf_len)
{
	u8 ret     = 0;
	u8 chk_sum = 0;
	u8 check_code = buf[buf_len - 2];

	chk_sum = calc_check_code(buf, buf_len - 2);
	if (chk_sum != check_code)
		ret = 1;

	return ret;
}

static void ci_adapter_rx_buf_proc(u8 *buf)
{
	cmd_t           cmd;
	u8              frame_id = buf[2];
	u8              buf_len  = buf[3] + 6;
	u16             ret_size;
	ci_cmd_result_t status = CI_RESULT_FAIL;

	if (frm_check_samsung(buf, buf_len)) {
		logw("[%s] check_num err.\r\n", __func__);
		return;
	}

	rx_buf_parser(&cmd, buf, buf_len);

	for (u8 i = 0U; i < ARRAY_SIZE(m_cmd_map); i++) {
		if ((frame_id == m_cmd_map[i].cid) && (NULL != m_cmd_map[i].func)) {
			status = m_cmd_map[i].func(cmd.data, buf[3], NULL, &ret_size);
			if (status != 0U)
				logw("[%s] samsung cmd proc err.\r\n", __func__);
			break;
		}
	}
}

static u8 check_obj_is_valid(multitarget_obj_info_t obj)
{
	u8 ret = 0;
	if (obj.range_val < m_samsung_para.min_dis || obj.range_val > m_samsung_para.max_dis) {
		return 1;
	}

	if (obj.angle_val >= 0 && obj.angle_val > m_samsung_para.r_angle) {
		return 1;
	}

	if (obj.angle_val < 0 && -obj.angle_val > m_samsung_para.l_angle) {
		return 1;
	}

	return ret;
}

/* Extended Function Implementations ------------------------------------------------------------*/

void flash_paras_init_samsung(void)
{
	samsung_para_t paras_flash = *flash_params;
	if (paras_flash.max_dis != 0xFFFF) {
		m_samsung_para.max_dis   = paras_flash.max_dis;
		m_samsung_para.min_dis   = paras_flash.min_dis;
		m_samsung_para.l_angle   = paras_flash.l_angle;
		m_samsung_para.r_angle   = paras_flash.r_angle;
		m_samsung_para.tar_num   = paras_flash.tar_num;
		m_samsung_para.level     = paras_flash.level;
		m_samsung_para.frame_inv = paras_flash.frame_inv;
		m_samsung_para.keep_time = paras_flash.keep_time;
		m_samsung_para.hold_dis  = paras_flash.hold_dis;
		m_samsung_para.hold_ang  = paras_flash.hold_ang;
		m_samsung_para.baud_rate = paras_flash.baud_rate;

		uart_baudrate_reset(0, m_samsung_para.baud_rate);
		mdet_set_multitarget_keeptime_delta(m_samsung_para.keep_time);
		mdet_set_multitarget_minholddistance_delta(m_samsung_para.hold_dis);
		mdet_set_multitarget_maxholdangle_delta(m_samsung_para.hold_ang);
	}
}

void ci_adapter_init_samsung_mult(void)
{
	ci_proc_t proc;
	proc.baudrate    = CUST_BAUDRATE;
	proc.rx_cmd_proc = ci_adapter_rx_cmd_proc;
	proc.rx_buf_proc = ci_adapter_rx_buf_proc;
	ci_adapter_init(&proc);
	ci_radar_ready_samsung();
}

void save_det_info_samsung(multitarget_det_info_t *info)
{
	u32 count = sizeof(multitarget_det_info_t);
	u8 *tmp   = (u8 *)&det_info;
	u8 *s     = (u8 *)info;
	if (info == NULL) {
		return;
	}

	while (count--) {
		*tmp++ = *s++;
	}
}

void ci_adapter_auto_report_samsung_mult(u8 type, const u8 *data, u8 len)
{
	UNUSED(type);
	UNUSED(len);

	u8  idx         = 0;
	u8  min_obj     = 0;
	u16 snr         = 0;
	u8  invalid_num = 0;
	u8  para[40]    = {0};

	save_det_info_samsung((multitarget_det_info_t *)data);
	obj_num = (det_info.obj_num > 2) ? 2 : det_info.obj_num;

	if (m_report_onoff == 0 || (++m_report_ctrl < m_samsung_para.frame_inv)) {
		return;
	}
	m_report_ctrl = 0u;

	min_obj = (obj_num <= m_samsung_para.tar_num) ? obj_num : m_samsung_para.tar_num;

	/* Convert data format to x,y,speed,resolution */
	for (u8 i = 0; i < min_obj; i++) {
		/* Add obj check function */
		if (check_obj_is_valid(det_info.obj[i])) {
			++invalid_num;
			continue;
		}
		snr                = radar_multitarget_targetSNR_get(det_info.obj[i].objid);
		coords_point_t pos = {0};
		handle_coords_cal(det_info.obj[i].angle_val, det_info.obj[i].range_val, &pos);
		para[idx++] = i + 1 - invalid_num;
		para[idx++] = (det_info.obj[i].range_val >> 0) & 0xFF;
		para[idx++] = (det_info.obj[i].range_val >> 8) & 0xFF;
		para[idx++] = det_info.obj[i].velo_val;
		para[idx++] = det_info.obj[i].angle_val;
		para[idx++] = radar_multitarget_holdstatus_get(det_info.obj[i].objid) + 1; /* move type */
		para[idx++] = (snr > 255) ? 255 : snr;                                     /* snr */
		para[idx++] = (pos.x >> 0) & 0xFF;
		para[idx++] = (pos.x >> 8) & 0xFF;
		para[idx++] = (pos.y >> 0) & 0xFF;
		para[idx++] = (pos.y >> 8) & 0xFF;
	}
	upload_detect_info(para, min_obj - invalid_num);
}

#endif /* defined(CFG_CI) */
