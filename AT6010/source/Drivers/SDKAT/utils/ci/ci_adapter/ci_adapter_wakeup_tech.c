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

#include "app_bsd.h"
#include "at_chips.h"
#include "ci_adapter.h"
#include "ci_cmd.h"
#include "version.h"
#include "radar_mgr.h"
#ifdef CFG_OS
#include "osal_task.h"
#include "sys_msg.h"
#endif

#if defined(CFG_CI) && defined(CFG_CUST_WAKEUP_TECH)

/* Constants -------------------------------------------------------------------------------------*/

#define CI_BAUDRATE_CUST 115200U
#define SW_VER_CUST      0U

/* Data Types ------------------------------------------------------------------------------------*/

#pragma pack(1)

typedef struct {
	u8 head[2];
	u8 payload_len;
	u8 cmd_type;
	u8 id;
	u8 DID;
	u8 para[4];
	u16 chksum;
} cmd_t;

typedef cmd_t resp_t;

#pragma pack()

typedef struct {
	u16 cmd_id;
	u8 sid;
	ci_cmd_func_t func;
} cmd_cfg_t;

/* Private Function Declarations -----------------------------------------------------------------*/

static ci_cmd_result_t cmd_detect_info_upload_enable(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t cmd_get_version(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t cmd_start_speed_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t cmd_start_speed_get(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t cmd_angle_calibration_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t cmd_angle_calibration_get(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static void upload_warning_info(void);
static void upload_object_distance(void);
static ci_cmd_result_t cmd_body_info_upload(const u8 *data, u16 size, u8 *ret, u16 *ret_size);

/* Private Variables -----------------------------------------------------------------------------*/

static u8 m_start_speed;
static u8 m_angle_calibration;
static u8 m_left_turn_signal;
static u8 m_right_turn_signal;

static osal_timer_t m_tm_detect_info_upload;

static const cmd_cfg_t m_cmd_map[] = {
        {0x1224,  0x52, cmd_detect_info_upload_enable},
        {0x1105,  0x52, cmd_get_version              },
        {0x1209,  0x52, cmd_start_speed_set          },
        {0x1109,  0x51, cmd_start_speed_get          },
        {0x120A,  0x52, cmd_angle_calibration_set    },
        {0x110A,  0x51, cmd_angle_calibration_get    },
        {0x1228U, 0x11, cmd_body_info_upload         }
};

/* Function Implementations ----------------------------------------------------------------------*/

static u16 get_request_checksum(const u8 *data, u8 len)
{
	u16 chksum = 0U;
	for (u8 i = 2U; i < 10U; i++) {
		chksum += data[i];
	}
	return chksum;
}

static void cmd_decorate_checksum(resp_t *cmd_resp)
{
	u8 *cmd_buf = (u8 *)cmd_resp;
	u16 checksum = 0U;
	for (u8 i = 2U; i < 10U; i++) {
		checksum += cmd_buf[i];
	}
	cmd_resp->chksum = checksum;
}

static void cmd_decorate_padding(resp_t *cmd_resp)
{
	u8 *para_buf = (u8 *)cmd_resp->para;
	for (u8 i = cmd_resp->payload_len - 3U; i < 4U; i++) {
		para_buf[i] = 0x55U;
	}
}

static void detect_info_upload_cb(void *arg)
{
	UNUSED(arg);
	upload_warning_info();
	upload_object_distance();
}

static ci_cmd_result_t cmd_detect_info_upload_enable(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	UNUSED(ret);
	if (size < 1U) {
		return CI_RESULT_FAIL;
	}
	if (data[0] == 0x01U) {
		OSAL_ASSERT_ERR(osal_timer_start(&m_tm_detect_info_upload),
		                "start detect info upload timer failed\r\n");
	} else {
		OSAL_ASSERT_ERR(osal_timer_stop(&m_tm_detect_info_upload), "stop detect info upload timer failed\r\n");
	}
	*ret_size = 0U;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t cmd_get_version(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	UNUSED(data);
	UNUSED(size);
	*ret_size = 4U;
	ret[0] = SW_VER_MAJOR;
	ret[1] = SW_VER_MINOR;
	ret[2] = SW_VER_REVISION;
	ret[3] = SW_VER_CUST;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t cmd_start_speed_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	UNUSED(ret);
	if (size < 1U) {
		return CI_RESULT_FAIL;
	}
	m_start_speed = data[0];
	*ret_size = 0U;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t cmd_start_speed_get(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	UNUSED(data);
	UNUSED(size);
	*ret_size = 1U;
	ret[0] = m_start_speed;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t cmd_angle_calibration_set(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	UNUSED(ret);
	if (size < 1U) {
		return CI_RESULT_FAIL;
	}
	m_angle_calibration = data[0];
	*ret_size = 0U;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t cmd_angle_calibration_get(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	UNUSED(data);
	UNUSED(size);
	*ret_size = 1U;
	ret[0] = m_angle_calibration;
	return CI_RESULT_SUCCESS;
}

static void upload_warning_info(void)
{
	u8 resp_buf[12];
	resp_t *resp = (resp_t *)resp_buf;

	bsd_det_info_t *bsd_info = app_bsd_info_get();
	u8 has_left = 0U;
	u8 has_right = 0U;
	u8 has_middle = 0U;
	fmcw_det_info_t det;
	radar_mgr_mdet_info_get(&det);

	if (det.range_val > 0U) {
		for (u8 i = 0U; i < bsd_info->obj_num; i++) {
			if (bsd_info->obj[i].angle_val > 5) {
				has_left = 1U;
			}
			if (bsd_info->obj[i].angle_val < -5) {
				has_right = 1U;
			}
			if (-5 < bsd_info->obj[i].angle_val && bsd_info->obj[i].angle_val < 5) {
				has_middle = 1U;
			}
		}
	}

	resp->head[0] = 0x80U;
	resp->head[1] = 0x05U;
	resp->payload_len = 7U;
	resp->cmd_type = 0x11U;
	resp->id = 0x10U;
	resp_buf[5] = (has_middle << 4) | (has_left << 1) | has_right; /* first warning */
	resp_buf[6] = (has_middle << 4) | (has_left << 1) | has_right; /* second warning */
	resp_buf[7] = m_start_speed;               /* bsd cvw start speed */
	resp_buf[8] = 0x00U;                       /* current speed */
	resp_buf[9] = m_angle_calibration;         /* angle calibration */
	cmd_decorate_padding(resp);
	cmd_decorate_checksum(resp);
	ci_send_bytes(resp_buf, 12U);
}

static void upload_object_distance(void)
{
	u8 resp_buf[12];
	resp_t *resp = (resp_t *)resp_buf;

	bsd_det_info_t *bsd_info = app_bsd_info_get();
	u8 left_range = 0x64U;
	u8 right_range = 0x64U;
	u8 middle_range = 0x64U;
	u8 distance_limit = 0x1EU;
	fmcw_det_info_t det;
	radar_mgr_mdet_info_get(&det);

	if (det.range_val > 0U) {
		for (u8 i = 0U; i < bsd_info->obj_num; i++) {
			if (bsd_info->obj[i].angle_val > 5) {
				if (bsd_info->obj[i].range_val < distance_limit) {
					left_range = bsd_info->obj[i].range_val;
				}
			}
			if (bsd_info->obj[i].angle_val < -5) {
				if (bsd_info->obj[i].range_val < distance_limit) {
					right_range = bsd_info->obj[i].range_val;
				}
			}
			if (-5 < bsd_info->obj[i].angle_val && bsd_info->obj[i].angle_val < 5) {
				if (bsd_info->obj[i].range_val < distance_limit) {
					middle_range = bsd_info->obj[i].range_val;
				}
			}
		}
	}


	resp->head[0] = 0xA0U;
	resp->head[1] = 0x04U;
	resp_buf[2] = left_range; /* TODO left distance */
	resp_buf[3] = right_range; /* TODO right distance */
	resp_buf[4] = middle_range; /* TODO middle distance */
	for (u8 i = 5U; i < 10; i++) {
		resp_buf[i] = 0x00U; /* blank */
	}
	cmd_decorate_checksum(resp);
	ci_send_bytes(resp_buf, 12U);
}

static ci_cmd_result_t cmd_body_info_upload(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	if (size < 4U) {
		return CI_RESULT_FAIL;
	}
	m_left_turn_signal = data[2];
	m_right_turn_signal = data[3];
	*ret_size = 4U;
	ret[0] = 0U;
	ret[1] = 0U;
	ret[2] = m_left_turn_signal;
	ret[3] = m_right_turn_signal;
	return CI_RESULT_SUCCESS;
}

ATTR_RAM_SECTION void ci_rx_cmd_proc_wakeup_tech(ci_port_ctx_t *ctx, u8 dat)
{
	ctx->rx_buf[ctx->rx_idx++] = dat;
	switch (ctx->state) {
	case CI_STATE_HEAD:
		if ((ctx->rx_idx == 1U) && (dat == 0xDFU)) {
			/* continue receiving second head */
		} else if ((ctx->rx_idx == 2U) && (dat == 0x07U)) {
			ctx->state = CI_STATE_PARA;
#ifdef CI_RECV_TIMEOUT_EN
			if (OSAL_OK != osal_timer_start(&ctx->tm_timeout)) {
				ci_port_reset();
			}
#endif
		} else {
			ctx->rx_idx = 0;
		}
		break;
	case CI_STATE_PARA:
		if (10U == ctx->rx_idx) {
			ctx->state = CI_STATE_CHECK_CODE;
			ctx->para_len = 0U;
		}
		break;
	case CI_STATE_CHECK_CODE:
		ctx->para_len++; /* record check code byte */
		if (ctx->para_len >= 2U) {
#ifdef CFG_OS
			osal_msg_t msg;
			msg.id = (u32)MSG_SYS_CI_FRAME_RECEIVED;
			msg.para = (u32)ctx->rx_buf;
			(void)osal_task_send_msg(MOD_SYS, &msg, OSAL_WAIT_FOREVER);
#endif /* #ifdef CFG_OS */
			ctx->state = CI_STATE_HEAD;
			ctx->is_ready = 1;
			ctx->para_len = 0;

#ifdef CI_RECV_TIMEOUT_EN
			osal_timer_stop(&ctx->tm_timeout);
#endif
		}
		break;

	default:
		break;
	}
}

void ci_rx_buf_proc_wakeup_tech(u8 *buf)
{
	u8 resp_buf[12];
	resp_t *resp = (resp_t *)resp_buf;
	cmd_t *cmd = (cmd_t *)buf;

	if ((cmd->head[0] != 0xDFU) || (cmd->head[1] != 0x07U) || (cmd->id != 0x10U) ||
	    (cmd->chksum != get_request_checksum(buf, 12U))) {
		/* Not a valid request cmd, directly end */
		return;
	}

	ci_cmd_result_t status = CI_RESULT_FAIL;
	u16 ret_size;
	u16 cmd_id = (cmd->cmd_type << 8) | cmd->DID;
	for (u8 i = 0U; i < ARRAY_SIZE(m_cmd_map); i++) {
		if ((cmd_id == m_cmd_map[i].cmd_id) && (NULL != m_cmd_map[i].func)) {
			status = m_cmd_map[i].func(cmd->para, cmd->payload_len - 3U, resp->para, &ret_size);
			resp->cmd_type = m_cmd_map[i].sid;
			break;
		}
	}

	if (CI_RESULT_SUCCESS == status) {
		resp->head[0] = 0x60U;
		resp->head[1] = 0x07U;
		resp->id = cmd->id;
		resp->DID = (cmd_id == 0x1228U) ? 0U : cmd->DID;
		resp->payload_len = ret_size + 3U;
		cmd_decorate_padding(resp);
		cmd_decorate_checksum(resp);
		ci_send_bytes(resp_buf, 12U);
	}
}

void ci_adapter_init_wakeup_tech(void)
{
	ci_proc_t proc;
	proc.baudrate = CI_BAUDRATE_CUST;
	proc.rx_cmd_proc = ci_rx_cmd_proc_wakeup_tech;
	proc.rx_buf_proc = ci_rx_buf_proc_wakeup_tech;
	ci_adapter_init(&proc);
	logi("ci mode wakeup tech, baudrate: %d\r\n", proc.baudrate);

	OSAL_ASSERT_ERR(
	        osal_timer_create(&m_tm_detect_info_upload, OSAL_TIMER_MODE_PERIODIC, detect_info_upload_cb, NULL, 80U),
	        "create detect info upload timer failed\r\n");
	OSAL_ASSERT_ERR(osal_timer_start(&m_tm_detect_info_upload), "start detect info upload timer failed\r\n");
}

#endif /* defined(CFG_CI) && defined(CFG_CUST_WAKEUP_TECH) */
