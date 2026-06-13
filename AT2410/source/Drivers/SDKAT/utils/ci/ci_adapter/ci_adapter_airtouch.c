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
#include "ci_main.h"
#include "mdet_fmcw.h"
#ifdef CFG_OS
#include "osal_task.h"
#include "sys_msg.h"
#endif
#include "i2c_host.h"

#if defined(ULP_PROG_1)
#include "ci_ulp.h"
#endif

#if defined(CFG_CI)

/* Constants -------------------------------------------------------------------------------------*/
#define AUTO_REPORT_HEAD 0x5A
#define G_RESP_BUF_LEN   (1 + 1 + 255 + 1)

/* Data Types ------------------------------------------------------------------------------------*/

/* Private Variables -----------------------------------------------------------------------------*/

/* Private Function Declarations -----------------------------------------------------------------*/

/* Function Implementations ----------------------------------------------------------------------*/

ATTR_RAM_SECTION void ci_rx_cmd_proc_airtouch(ci_port_ctx_t *ctx, u8 dat)
{
	switch (ctx->state) {
	case CI_STATE_HEAD:
		if ((dat == CI_CTRL_FRM_HEAD) || (dat == CI_RESP_FRM_HEAD)) {
			ctx->rx_buf[ctx->rx_idx++] = dat;
			ctx->state                 = CI_STATE_CMD;
#ifdef CI_RECV_TIMEOUT_EN
			if (OSAL_OK != osal_timer_start(&ctx->tm_timeout)) {
				ci_port_reset();
			}
#endif
		}
		break;

	case CI_STATE_CMD:
		ctx->rx_buf[ctx->rx_idx++] = dat;
		ctx->state                 = CI_STATE_PARA_LEN;
		break;

	case CI_STATE_PARA_LEN:
		ctx->rx_buf[ctx->rx_idx++] = dat;
		ctx->para_len              = dat;
		if (dat != 0) {
			ctx->state = CI_STATE_PARA;
		} else {
			ctx->state = CI_STATE_CHECK_CODE;
		}
		break;

	case CI_STATE_PARA:
		ctx->rx_buf[ctx->rx_idx++] = dat;
		if (ctx->rx_idx - 3 >= ctx->para_len) {
			ctx->state    = CI_STATE_CHECK_CODE;
			ctx->para_len = 0;
		}
		break;

	case CI_STATE_CHECK_CODE:
		ctx->para_len++; /* record check code byte */
		ctx->rx_buf[ctx->rx_idx++] = dat;
		if (ctx->para_len >= 2U) {
#ifdef CFG_OS
			osal_msg_t msg;
			msg.id   = (u32)MSG_SYS_CI_FRAME_RECEIVED;
			msg.para = (u32)ctx->rx_buf;
			(void)osal_task_send_msg(MOD_SYS, &msg, OSAL_WAIT_FOREVER);
			/* TODO return not handled cause in isr */
#else
			msg_t msg;
			msg.para = ctx->rx_buf;
			k_msg_post(MSG_ID_CI, &msg);
#endif /* #ifdef CFG_OS */
			ctx->state    = CI_STATE_HEAD;
			ctx->is_ready = 1;
			ctx->para_len = 0;

#ifdef CI_RECV_TIMEOUT_EN
			osal_timer_stop(&ctx->tm_timeout);
#endif

#if PARA_CI_PORT == CI_PORT_I2C
			i2c_slave_read_int_stop(CI_PORT_I2C_ID);
#endif
		}
		break;

	default:
		break;
	}
}

void ci_rx_buf_proc_airtouch(u8 *buf)
{
	u8 err;
	ci_ctrl_frm_t ci_frm;

	err = ci_frm_parser(&ci_frm, buf);
	if (err == 0U) {
#if defined(ULP_PROG_1)
		/* update ulp flash timer */
		ulp_prog1_refresh_active_timer(PARA_ULP_PROG_1_ACTIVE_TIME, REFRESH_MODE_RELOAD);
#endif

		if (ci_frm.head == CI_CTRL_FRM_HEAD) {
			(void)ci_cmd_proc(&ci_frm);
		} else if (ci_frm.head == CI_RESP_FRM_HEAD) {
			(void)ci_resp_proc(&ci_frm);
		} else {
			/* Invalid head */
		}
	}
}

void ci_adapter_auto_report_airtouch(u8 type, const u8 *para, u8 len)
{
	u16 idx = 0;
	u8 chk  = 0;
	u8 resp_buf[G_RESP_BUF_LEN];

	resp_buf[idx++] = AUTO_REPORT_HEAD;
	resp_buf[idx++] = 1 + len;
	resp_buf[idx++] = type;

	for (u16 i = 0; i < len; i++) {
		resp_buf[idx++] = para[i];
	}
#ifdef CFG_APP_MULTITARGET
	resp_buf[4] |= (u8)radar_multitarget_ErrorFlag_get();
#endif
	for (u16 i = 0; i < idx; i++) {
		chk += resp_buf[i];
	}
	resp_buf[idx++] = chk;

	auto_report_send(resp_buf, idx);
}

void ci_adapter_init_airtouch(void)
{
	ci_proc_t proc;
	proc.baudrate         = UART_CI_BAUDRATE;
	proc.rx_cmd_proc      = ci_rx_cmd_proc_airtouch;
	proc.rx_buf_proc      = ci_rx_buf_proc_airtouch;
	proc.auto_report_proc = ci_adapter_auto_report_airtouch;
	ci_adapter_init(&proc);
}

#endif /* defined(CFG_CI) && defined(CFG_CUST_WAKEUP_TECH) */
