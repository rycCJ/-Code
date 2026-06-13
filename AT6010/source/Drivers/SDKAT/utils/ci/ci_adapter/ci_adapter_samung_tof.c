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

#include "at_chips.h"
#include "ci_adapter.h"
#include "ci_cmd.h"
#include "mdet_fmcw.h"
#include "osal.h"
#include "radar_mgr.h"
#include "sys_msg.h"
#include "version.h"

#if defined(CFG_CI)

/* Constants -------------------------------------------------------------------------------------*/

#define BAUDRATE    19200U
#define SW_VER_CUST 0U

/* Data Types ------------------------------------------------------------------------------------*/

#pragma pack(1)

typedef struct {
	u8 head;
	u8 para[4];
	u8 tail;
} cmd_t;

#pragma pack()

typedef struct {
	u32 cmd_para;
	ci_cmd_func_t func;
} cmd_cfg_t;

/* Private Function Declarations -----------------------------------------------------------------*/

static ci_cmd_result_t cmd_detect_info_upload_start(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static ci_cmd_result_t cmd_detect_info_upload_stop(const u8 *data, u16 size, u8 *ret, u16 *ret_size);
static void upload_detect_info(void);

/* Private Variables -----------------------------------------------------------------------------*/

static osal_timer_t m_tm_detect_info_upload;

static const cmd_cfg_t m_cmd_map[] = {
        {0x53545254U, cmd_detect_info_upload_start},
	{0x53544F50U, cmd_detect_info_upload_stop}
};

/* Function Implementations ----------------------------------------------------------------------*/

static u8 get_request_checksum(const u8 *data, u8 len)
{
	u8 chksum = 0U;
	for (u8 i = 0U; i < len; i++) {
		chksum += data[i];
	}
	return (chksum ^ 0xFFU) + 1U;
}

static void detect_info_upload_cb(void *arg)
{
	UNUSED(arg);
	upload_detect_info();
}

static ci_cmd_result_t cmd_detect_info_upload_start(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	UNUSED(data);
	UNUSED(size);
	UNUSED(ret);
	if (m_tm_detect_info_upload.handle == NULL) {
		OSAL_ASSERT_ERR(osal_timer_create(&m_tm_detect_info_upload, OSAL_TIMER_MODE_PERIODIC,
		                                  detect_info_upload_cb, NULL, 50U),
		                "create detect info upload timer failed\r\n");
	}
	if (osal_timer_is_active(&m_tm_detect_info_upload) == 0U) {
		OSAL_ASSERT_ERR(osal_timer_start(&m_tm_detect_info_upload),
		                "start detect info upload timer failed\r\n");
	}
	*ret_size = 0U;
	return CI_RESULT_SUCCESS;
}

static ci_cmd_result_t cmd_detect_info_upload_stop(const u8 *data, u16 size, u8 *ret, u16 *ret_size)
{
	UNUSED(data);
	UNUSED(size);
	UNUSED(ret);
	if (m_tm_detect_info_upload.handle != NULL) {
		OSAL_ASSERT_ERR(osal_timer_delete(&m_tm_detect_info_upload),
		                "stop detect info upload timer failed\r\n");
		m_tm_detect_info_upload.handle = NULL;
	} else {
		osal_timer_start(&m_tm_detect_info_upload);
	}
	*ret_size = 0U;
	return CI_RESULT_SUCCESS;
}

static void upload_detect_info(void)
{
	u8 resp_buf[64];
	u16 len = 0U;
	fmcw_det_info_t det_info = {0U};

	radar_mgr_mdet_info_get(&det_info);

	len += sprintf((char *)resp_buf, "%u,%u,%u,%u", det_info.range_val, 30000U, 0U, 0U);
	u8 lrc = get_request_checksum((u8 *)resp_buf, len);
	len += sprintf((char *)resp_buf + len, ",%X\r\n", lrc);

	ci_send_bytes(resp_buf, len);
}

/* Adapter Function Implementations -------------------------------------------------------------*/

/**
 * @brief RX command process for CI adapter
 *
 * @param ctx
 * @param dat
 */
ATTR_RAM_SECTION void ci_rx_cmd_proc_samsung_tof(ci_port_ctx_t *ctx, u8 dat)
{
	ctx->rx_buf[ctx->rx_idx++] = dat;
	switch (ctx->state) {
	case CI_STATE_HEAD:
		if ((ctx->rx_idx == 1U) && (dat == 0x02U)) {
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
		if (5U == ctx->rx_idx) {
			ctx->state = CI_STATE_TAIL;
		}
		break;
	case CI_STATE_TAIL:
		if (dat == 0x03U) {
			osal_msg_t msg;
			msg.id = (u32)MSG_SYS_CI_FRAME_RECEIVED;
			msg.para = (u32)ctx->rx_buf;
			(void)osal_task_send_msg(MOD_SYS, &msg, OSAL_WAIT_FOREVER);

			ctx->state = CI_STATE_HEAD;
			ctx->is_ready = 1;
#ifdef CI_RECV_TIMEOUT_EN
			osal_timer_stop(&ctx->tm_timeout);
#endif
		}
		break;
	default:
		break;
	}
}

/**
 * @brief Command Parse and execution for CI adapter
 *
 * @param buf command data buffer
 */
void ci_rx_buf_proc_samsung_tof(u8 *buf)
{
	cmd_t *cmd = (cmd_t *)buf;

	if ((cmd->head != 0x02U) || (cmd->tail != 0x03U)) {
		/* Not a valid request cmd, directly end */
		return;
	}

	ci_cmd_result_t status = CI_RESULT_FAIL;
	u16 ret_size;
	u32 cmd_id = (cmd->para[0] << 24) | (cmd->para[1] << 16) | (cmd->para[2] << 8) | cmd->para[3];
	for (u8 i = 0U; i < ARRAY_SIZE(m_cmd_map); i++) {
		if ((cmd_id == m_cmd_map[i].cmd_para) && (NULL != m_cmd_map[i].func)) {
			status = m_cmd_map[i].func(NULL, 0U, NULL, &ret_size);
			break;
		}
	}
}

void ci_adapter_init_samsung_tof(void)
{
	ci_proc_t proc;
	proc.baudrate = BAUDRATE;
	proc.rx_cmd_proc = ci_rx_cmd_proc_samsung_tof;
	proc.rx_buf_proc = ci_rx_buf_proc_samsung_tof;
	ci_adapter_init(&proc);
	logi("ci mode samsung tof, :baudrate: %d\r\n", proc.baudrate);
}

#endif /* defined(CFG_CI) */
