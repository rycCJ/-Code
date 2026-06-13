/**
 *******************************************************************************
 * @file    ci_para.c
 * @author  Airtouch Software Team
 * @brief   Firmware Software version
 *******************************************************************************
 * @copyright Copyright (c) 2025, Airtouching Intelligence Technology.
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

#include "ci_para.h"
#include "ci_port.h"
#include "ci_cmd.h"
#include <string.h>

#define CI_PARA_TBL_MAX_SIZE 255U

static ci_para_tbl_t m_ci_para_tbl[CI_PARA_TBL_MAX_SIZE] = {
        {0xffu, NULL, NULL},
};

static s16 ci_get_max_command_index(void)
{
	s16 max_index = 0;

	while ((max_index < CI_PARA_TBL_MAX_SIZE) && (m_ci_para_tbl[max_index].id != 0xFFu)) {
		max_index++;
	}

	if (max_index >= CI_PARA_TBL_MAX_SIZE) {
		return -1;
	}

	return (max_index >= 1) ? (max_index - 1) : max_index;
}

static u8 ci_para_tbl_insert(u8 id, func_para_get_t get_h, func_para_set_t set_h)
{
	s16 max_index = ci_get_max_command_index();

	if (max_index == -1) {
		return 1u;
	}

	m_ci_para_tbl[max_index].id = id;
	m_ci_para_tbl[max_index].get_handler = get_h;
	m_ci_para_tbl[max_index].set_handler = set_h;

	m_ci_para_tbl[max_index + 1].id = 0xFFu;
	m_ci_para_tbl[max_index + 1].get_handler = NULL;
	m_ci_para_tbl[max_index + 1].set_handler = NULL;

	return 0u;
}

static void ci_para_response_send(u8 cmd, u8 id, ci_para_data_t ci_data)
{
	u8 temp_para[255];
	u8 total_len = 1u + ci_data.data_len;

	temp_para[0] = id;
	memcpy(&temp_para[1], ci_data.data_ptr, ci_data.data_len);
	cmd_resp_para(cmd, temp_para, total_len);
}

u8 ci_cmd_para_get(const u8 *p, u8 len)
{
	u8 i = 0u;
	UNUSED(len);

	for (i = 0; m_ci_para_tbl[i].id != 0xffu; i++) {
		if ((m_ci_para_tbl[i].id == p[0]) && (m_ci_para_tbl[i].get_handler != NULL)) {
			ci_para_response_send(CI_CMD_PARA_GET, p[0], m_ci_para_tbl[i].get_handler());
			break;
		}
	}

	return 0u;
}

u8 ci_cmd_para_set(const u8 *p, u8 len)
{
	u8 i = 0u;

	for (u8 i = 0u; m_ci_para_tbl[i].id != 0xffu; i++) {
		if ((m_ci_para_tbl[i].id == p[0]) && (m_ci_para_tbl[i].set_handler != NULL)) {
			ci_para_response_send(CI_CMD_PARA_SET, p[0], m_ci_para_tbl[i].set_handler(p, len));
			break;
		}
	}

	return 0u;
}

u8 ci_para_register(u8 id, func_para_get_t get_h, func_para_set_t set_h)
{
	if ((id == 0xFFu) || ((get_h == NULL) && (set_h == NULL))) {
		return 1u;
	}

	return ci_para_tbl_insert(id, get_h, set_h);
}
