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
#include "atlog.h"
#include "ci_auto_report.h"
#include "ci_cmd.h"
#include "ci_ulp_adapter.h"
#include "gpio.h"
#include "handle_mdet_info.h"
#include "mdet_fmcw.h"
#include "target_config.h"
#include "uart.h"
#include "version.h"

#define DEFAULT_REPORT_HEAD 0x5A
#define M_RESP_BUF_LEN      (1 + 1 + 255 + 1)

typedef u8 (*func_ci_cmd_hdl)(const u8 *para, u8 len);

typedef struct {
	u8 cmdi;
	func_ci_cmd_hdl xhdl;
} ci_cmd_tbl_t;

#if (PARA_CI_PORT == CI_PORT_I2C)
static u8 m_tx_buf[256];
static u8 m_tx_cnt;

u8 *ci_resp_buf_get(void)
{
	return m_tx_buf;
}

u8 ci_resp_buf_cnt(void)
{
	return m_tx_cnt;
}

#endif

#ifdef DET_INFO_NOTIFY_PIN
void radar_out_high(void)
{
	gpio_set_pinmux(DET_INFO_NOTIFY_PIN, 1U);
	gpio_direction_output(DET_INFO_NOTIFY_PIN, 1U);
}

void radar_out_low(void)
{
	gpio_set_value(DET_INFO_NOTIFY_PIN, 0U);
	gpio_set_direction(DET_INFO_NOTIFY_PIN, 0U);
}

u8 is_radar_out_idle(void)
{
	return 1U ^ gpio_get_value(DET_INFO_NOTIFY_PIN);
}
#endif

__STATIC_INLINE void uart_write(void *buf, u32 len)
{
	uart_send_bs(UART_CI_PORT, buf, len);
	while (uart_get_status(UART_CI_PORT, UART_TX_BUF_EMPTY) == 0U) {}
}

static u16 get_ci_check_code(const ci_ctrl_frm_t *p)
{
	u16 cc = 0;
	int i  = 0;

	cc = p->head + (p->cmd_grp << 5 | p->cmd) + p->para_len;
	for (i = 0; i < p->para_len; i++) {
		cc += p->para[i];
	}

	return cc;
}

static void ci_write_frm(ci_ctrl_frm_t *p)
{
	u8 buf[128] = {0};

	u8 idx = 0;
	int i  = 0;

	buf[idx++] = p->head;
	buf[idx++] = p->cmd_grp << 5 | p->cmd;
	buf[idx++] = p->para_len;
	for (i = 0; i < p->para_len; i++) {
		buf[idx++] = p->para[i];
	}

	p->check_code = get_ci_check_code(p);

	/* check code low byte first */
	buf[idx++] = (u8)p->check_code;
	buf[idx++] = (u8)(p->check_code >> 8);

#if (PARA_CI_PORT == CI_PORT_I2C)
	//memcpy(m_tx_buf, buf, idx);
	for (u8 i = 0; i < idx; i++) {
		m_tx_buf[i] = buf[i];
	}
	m_tx_cnt = idx;
#else
	uart_write(buf, idx);
#endif

}

static void ci_resp_para(u8 cmdi, const u8 *para, u8 len)
{
	ci_ctrl_frm_t sfrm = {0};

	sfrm.head     = 0x59;
	sfrm.cmd      = cmdi & 0x1f;
	sfrm.cmd_grp  = (cmdi >> 5) & 0x07;
	sfrm.para_len = len;
	if (len != 0) {
		sfrm.para = (u8 *)para;
	}

	ci_write_frm(&sfrm);
}

static u8 parse_ci_frm(ci_ctrl_frm_t *frm, const u8 *buf)
{
	u8 ret = 0;
	u16 cc = 0;

	frm->head       = buf[0];
	frm->cmd        = buf[1] & 0x1f;
	frm->cmd_grp    = buf[1] >> 5;
	frm->para_len   = buf[2];
	frm->para       = (u8 *)&buf[3];
	frm->check_code = (buf[3 + frm->para_len + 1] << 8) | buf[3 + frm->para_len];

	cc = get_ci_check_code(frm);
	if (cc != frm->check_code) {
		ret = 1;
	}

	return ret;
}

static u8 cmd_get_version(const u8 *data, u8 size)
{
	UNUSED(data);
	UNUSED(size);
	u8 product_name[8] = {SW_VER_MAJOR, SW_VER_MINOR, SW_VER_REVISION};
	ci_ulp_cmd_resp_data_airtouch(CI_VER_GET, product_name, 8U);

	return 0U;
}

static const ci_cmd_tbl_t m_cmd_map[] = {
        {CI_VER_GET, cmd_get_version}
};

void ci_ulp_cmd_proc_airtouch(const u8 *data, u8 size)
{
	u8 err;
	ci_ctrl_frm_t ci_frm;
	err     = parse_ci_frm(&ci_frm, data);
	u8 cmdi = (ci_frm.cmd_grp << 5) | ci_frm.cmd;

	if ((err == 0U) && (ci_frm.head == CI_CTRL_FRM_HEAD)) {
		for (u8 i = 0U; i < ARRAY_SIZE(m_cmd_map); i++) {
			if ((cmdi == m_cmd_map[i].cmdi) && (NULL != m_cmd_map[i].xhdl)) {
				(void)(m_cmd_map[i].xhdl)(ci_frm.para, ci_frm.para_len);
				break;
			}
		}
	}
}

void ci_ulp_auto_report_airtouch(u8 type, const u8 *para, u8 len)
{
	u16 idx = 0;
	u8 chk  = 0;
	u8 resp_buf[M_RESP_BUF_LEN];

	resp_buf[idx++] = DEFAULT_REPORT_HEAD;
	resp_buf[idx++] = 1 + len;
	resp_buf[idx++] = type;

	for (u16 i = 0; i < len; i++) {
		resp_buf[idx++] = para[i];
	}

	for (u16 i = 0; i < idx; i++) {
		chk += resp_buf[i];
	}
	resp_buf[idx++] = chk;

	auto_report_send(resp_buf, idx);
}

void ci_ulp_cmd_resp_data_airtouch(u8 cmdi, const u8 *data, u8 size)
{
#ifdef DET_INFO_NOTIFY_PIN
	if (1U == is_radar_out_idle()) {
		radar_out_high();
		delay_ms(5U);
#endif
		ci_resp_para(cmdi, data, size);
#ifdef DET_INFO_NOTIFY_PIN
		delay_ms(1U);
		radar_out_low();
	}
#endif
}

