/**
 *******************************************************************************
 * @file    app_presence_ulp.h
 * @author  Airtouch Software Team
 * @brief   User process the motion detection information on their own.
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

#ifndef __APP_PRESENCE_ULP_H__
#define __APP_PRESENCE_ULP_H__

#ifdef __cplusplus
extern "C" {
#endif

#include "at_types.h"
typedef enum {
	PRESENCE_ULP_DET_FPS_1HZ,
	PRESENCE_ULP_DET_FPS_2HZ,
	PRESENCE_ULP_DET_FPS_3HZ,
	PRESENCE_ULP_DET_FPS_4HZ,
	PRESENCE_ULP_DYNAMIC_DET_FPS_1HZ_4HZ,
	PRESENCE_ULP_DYNAMIC_DET_FPS_2HZ_4HZ,
	PRESENCE_ULP_DYNAMIC_DET_FPS_1HZ_3HZ,
	PRESENCE_ULP_DYNAMIC_DET_FPS_2HZ_3HZ,
} presence_ulp_frame_rate_t;

#define   PRESENCE_ULP_DET_FRAME_1CHIRP    1
#define   PRESENCE_ULP_DET_FRAME_8CHIRP    8


void app_presence_log_uart_init(void);

void app_presence_ulp_init(void);
void app_presence_ulp_proc(void);
void app_presence_enter_sleep(void);
#ifdef __cplusplus
}
#endif

#endif /* !__APP_PRESENCE_ULP_H__ */
