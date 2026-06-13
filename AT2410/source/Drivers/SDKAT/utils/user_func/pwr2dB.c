/**
 * Copyright (c) 2023, Airtouching Intelligence Technology.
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

#include "ci_cmd.h"
#include "stdint.h"
#include "mdet_fmcw.h"


static int32_t q32_log10(int64_t x)
{
    if (x <= 1) return 0;

    int64_t exponent = 0;
    int64_t mantissa = x;

    while (mantissa >= (2 * (1 << 16))) {
        mantissa >>= 1;
        exponent++;
    }
    while (mantissa < (1 << 16)) {
        mantissa <<= 1;
        exponent--;
    }

    int64_t m_minus_one = mantissa - (1 << 16);
    int64_t x_val = m_minus_one;

    int32_t a0 = 0;
    int32_t a1 = 28462;
    int32_t a2 = -14231;
    int32_t a3 = 9487;
    int32_t a4 = -7115;
    int32_t a5 = 5692;

    int64_t result = a5;
    result = (result * x_val) >> 16;
    result += a4;
    result = (result * x_val) >> 16;
    result += a3;
    result = (result * x_val) >> 16;
    result += a2;
    result = (result * x_val) >> 16;
    result += a1;
    result = (result * x_val) >> 16;
    result += a0;

    return result + exponent * 19728;
}

void get_mov_and_bhr_pwr_db(u8* pwr)
{
	u32* radar_data_ps = get_pwr_data();
	u16 rb_size = RADAR_MAX_RB;
	for (int i = 0; i < rb_size; i += 1) {
		u32 mov_pwr = (u32)*(radar_data_ps + i);
		u32 bhr_pwr = (u32)*(radar_data_ps + i + 2 * RADAR_MAX_RB);
		int32 log_res_mov = q32_log10(((int64_t)(mov_pwr)) << 16);
		int32 log_res_bhr = q32_log10(((int64_t)(bhr_pwr)) << 16);
		pwr[i] = (u8)(((u32)10 * log_res_mov) >> 16);
		pwr[i + RADAR_MAX_RB] = (u8)(((u32)10 * log_res_bhr) >> 16);
	}
}