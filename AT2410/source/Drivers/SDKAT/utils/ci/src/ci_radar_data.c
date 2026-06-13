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

#include "ci_radar_data.h"
#include "ci_port.h"

static radar_data_t m_radar_data;

#define HEAD_SIZE (sizeof(radar_data_t) - 4U) /* head size without head and len */

static void set_radar_data_head(radar_data_t *data, u16 payload_len, u8 type, u8 ver)
{
	data->head[0] = 0x5A;
	data->head[1] = 0xA5;
	data->len = HEAD_SIZE + payload_len; /* fixed len + payload len */
	data->type = type;
	data->version = ver;
}

static void set_radar_data_checksum(radar_data_t *data, const u8 *payload)
{
	u8 *head_data = (u8 *)data;
	u8 head_len = HEAD_SIZE;
	u16 payload_len = data->len - head_len;
	u32 checksum = 0U;

	data->checksum = 0U;
	for (u8 i = 0U; i < head_len; i++) {
		checksum += head_data[i];
	}
	for (u32 i = 0; i < payload_len; i++) {
		checksum += payload[i];
	}
	data->checksum = checksum;
}

void ci_radar_data_send(u8 *data, u16 len, u8 type, u8 version)
{
	set_radar_data_head(&m_radar_data, len, type, version);
	set_radar_data_checksum(&m_radar_data, data);

	ci_send_bytes((u8 *)&m_radar_data, sizeof(radar_data_t));
	ci_send_bytes(data, len);
}
