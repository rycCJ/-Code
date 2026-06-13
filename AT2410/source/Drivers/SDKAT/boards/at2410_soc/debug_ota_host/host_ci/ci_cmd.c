/**
 *******************************************************************************
 * @file    host_ci_cmd.c
 * @author  Airtouch Software Team
 * @brief   Firmware Software version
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

#include "at2410.h"
#include "ci_cmd.h"
#include "ci_port.h"


u16 get_check_code(const ci_ctrl_frm_t *p)
{
	u16 cc = 0;
	int i = 0;

	cc = p->head + (p->cmd_grp<<5 | p->cmd) + p->para_len;
	for (i = 0; i < p->para_len; i++) {
		cc += p->para[i];
	}

	return cc;
}

static void ci_write_frm(ci_ctrl_frm_t *p)
{
	u8 buf[128] = { 0 };

	u8 idx = 0;
	int i = 0;

	buf[idx++] = p->head;
	buf[idx++] = p->cmd_grp << 5 | p->cmd;
	buf[idx++] = p->para_len;
	for (i = 0; i < p->para_len; i++) {
		buf[idx++] = p->para[i];
	}

	p->check_code = get_check_code(p);

	/* check code low byte first */
	buf[idx++] = (u8)p->check_code;
	buf[idx++] = (u8)(p->check_code >> 8);

	ci_send_bytes(buf, idx);
}

u8 ci_frm_parser(ci_ctrl_frm_t *frm, u8 *buf)
{
	u8 ret = 0;
	u16 cc = 0;

	frm->head = buf[0];
	frm->cmd = buf[1]&0x1f;
	frm->cmd_grp = buf[1] >> 5;
	frm->para_len = buf[2];
	frm->para = &buf[3];
	frm->check_code = (buf[3+frm->para_len+1] << 8) | buf[3+frm->para_len];

	cc = get_check_code(frm);
	if (cc != frm->check_code) {
		ret = 1;
	}

	return ret;
}

u8 ci_get_resp(u8 cmd, u32 timeout)
{
	u8 ret = 0;

	while (timeout--) {
		if (ci_port_data_is_ready() == 1) {
			ci_ctrl_frm_t ci_frm;
			ret = ci_frm_parser(&ci_frm, ci_port_get_buf());
			if ((ci_frm.cmd_grp << 5 | ci_frm.cmd) == cmd) {
				if (ci_frm.para_len != 0) {
					ret = ci_frm.para[0];
					break;
				}
			}
			ci_port_reset();
		}

		/*if (m_resp_frm.head != 0) {
			if ((m_resp_frm.cmd_grp << 5 | m_resp_frm.cmd) == cmd) {
				if (m_resp_frm.para_len != 0)
					ret = m_resp_frm.para[0];
			}

			m_resp_frm.head = 0;
		}*/
		//Delay(1);

		delay_ms(1);
	}

	return ret;
}

#define RESP_PARA_MAX			1 /* fixed size: 1 bytes */

static u8 para_buf[RESP_PARA_MAX] = { 0 };
static ci_ctrl_frm_t m_resp_frm = {
	0, 0, 0, 0, para_buf, 0
};

u8 ci_resp_proc(const ci_ctrl_frm_t *p)
{
	u8 i = 0;

	m_resp_frm.head = p->head;
	m_resp_frm.cmd = p->cmd;
	m_resp_frm.cmd_grp = p->cmd_grp;
	m_resp_frm.para_len = p->para_len;

	for (i = 0; i < p->para_len && i < RESP_PARA_MAX; i++) {
		m_resp_frm.para[i] = p->para[i];
	}

	m_resp_frm.check_code = p->check_code;

	/* printf("ci resp: 0x%x, 0x%x, 0x%x, 0x%x\r\n",
		p->head, p->cmd_grp<<5 | p->cmd, p->para_len, p->para[0]); */

	return 0;
}
