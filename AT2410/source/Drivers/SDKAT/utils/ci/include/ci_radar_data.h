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

#ifndef __CI_RADAR_DATA_H__
#define __CI_RADAR_DATA_H__

#include "at_types.h"

/**
 * @defgroup RADAR_DATA_TYPE
 * @brief DMA Radar Data Type.
 * @{
 */
#define RADAR_DATA_TYPE_RAWDATA  0x1
#define RADAR_DATA_TYPE_RANGEFFT 0x2
#define RADAR_DATA_TYPE_2DFFT    0x3
#define RADAR_DATA_TYPE_RB_POWER 0x5
/**
 * @}
 */

/**
 * Frame version
 */
#define RADAR_DATA_TYPE_RB_POWER_VERSION 0x01

/**
 * RB Bit Flag.
 */
#define RB_BITFLAG_MOTION_POWER (0x1U << 0) /* motion power */
#define RB_BITFLAG_MOTION_THRSD (0x1U << 1) /* motion threshold */
#define RB_BITFLAG_RESPIR_POWER (0x1U << 2) /* respiration power */
#define RB_BITFLAG_RESPIR_THRSD (0x1U << 3) /* respiration threshold */

#pragma pack(1)

typedef struct {
	u8 head[2];   /* fixed value: 0x5A, 0xA5 */
	u16 len;      /* following data length in byte.  */
	u8 type;      /* type of data frame @ref RADAR_DATA_TYPE */
	u8 version;   /* version of data frame */
	u32 checksum; /* sum of all other bytes */
	u8 payload[0];
} radar_data_t;

typedef struct {
	u16 rb_num;
	u16 rvd;
	// u8 rb_bitflag; /* ref RB bitflag definition. */
	u32 rb_pwr_data[0];
} rb_power_t;

#pragma pack()

/**
 * @brief Send radar data by CI.
 *
 * @param data
 * @param len
 * @param type @ref RADAR_DATA_TYPE
 * @param version
 * @return none
 */
void ci_radar_data_send(u8 *data, u16 len, u8 type, u8 version);

#endif
