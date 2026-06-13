/**
 *******************************************************************************
 * @file    ci_auto_report.h
 * @author  Airtouch Software Team
 * @brief   ULP commands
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

#ifndef __CI_AUTO_REPORT_H__
#define __CI_AUTO_REPORT_H__

#ifdef __cplusplus
extern "C" {
#endif

/* Includes --------------------------------------------------------------------------------------*/
#include "at_types.h"
#include "hal_uart.h"

#define CI_AUTO_REPORT_BUF_SIZE (64U)
#define CI_AUTO_REPORT_BUF_NUM  (4U) /* keep one more than max used */

/* Ci Para Cmd Id --------------------------------------------------------------------------------*/

#define AUTO_REPORT_CTRL               0x00
#define AUTO_REPORT_GET_OR_SET         0x60

/* Data Types -------------------------------------------------------------------------------------*/

/* Functions --------------------------------------------------------------------------------------*/

void ci_auto_report_init(uart_id_t idn, u32 baudrate);

/**
 * @brief Auto report data
 *
 * @param idn see @ref uart_id_t
 * @param data data buffer
 * @param size data size
 */
void ci_auto_report_data(uart_id_t idn, const u8 *data, u16 size);

void ci_auto_report_buf_set(const u8 *buf, u16 len);
void ci_auto_report_start(void);
void auto_report_resp_para(u8 type, const u8 *para, u8 len);
void auto_report_send(const u8 *buf, u16 len);
void ci_auto_report_info_stop(void);
void ci_auto_report_info_init(void);
void ci_auto_report_set_tick_ms(u32 tick_ms);

#ifdef __cplusplus
}
#endif

#endif
