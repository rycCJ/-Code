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

#ifndef __CI_ADAPTER_H__
#define __CI_ADAPTER_H__

#include "ci_port.h"
#include "ci_auto_report.h"

typedef enum {
	CI_MODE_AIRTOUCH = 0,
	CI_MODE_HISENSE,
	CI_MODE_WAKEUP_TECH,
	CI_MODE_INVALID
} ci_mode_t;

typedef void (*ci_rx_cmd_proc_t)(ci_port_ctx_t *ctx, u8 dat);
typedef void (*ci_rx_buf_proc_t)(u8 *buf);
typedef void (*ci_auto_report_proc_t)(u8 type, const u8 *para, u8 len);

typedef struct {
	u32 baudrate;
	ci_rx_cmd_proc_t rx_cmd_proc;
	ci_rx_buf_proc_t rx_buf_proc;
	ci_auto_report_proc_t auto_report_proc;
} ci_proc_t;

void ci_rx_cmd_proc(ci_port_ctx_t *ctx, u8 dat);
void ci_rx_buf_proc(u8 *buf);

void ci_rx_cmd_proc_airtouch(ci_port_ctx_t *ctx, u8 dat);
void ci_rx_buf_proc_airtouch(u8 *buf);

void ci_auto_report_proc(u8 type, const u8 *para, u8 len);

#ifdef CFG_CUST_WAKEUP_TECH
void ci_rx_cmd_proc_wakeup_tech(ci_port_ctx_t *ctx, u8 dat);
void ci_rx_buf_proc_wakeup_tech(u8 *buf);
#endif

#ifdef CFG_CUST_HISENSE
void upload_init_status(u8 status);
void ci_adapter_init_hisense(void);
#endif

#ifdef CFG_CUST_FOTILE
void ci_report_data_update(u8 *data, u8 len);
void ci_adapter_init_fotile(void);
#endif

#ifdef CFG_CUST_MIDEA
void ci_adapter_init_midea(void);
void ci_adapter_auto_report_midea_air(u8 type, const u8 *data, u8 len);
#endif

#ifdef CFG_CUST_AUX
void ci_adapter_init_aux(void);
void ci_adapter_auto_report_aux(u8 type, const u8 *data, u8 len);
#endif

#ifdef CFG_CUST_VATTI
void ci_adapter_init_vatti(void);
void ci_report_data_update_vatti(u8 *data, u8 len);
#endif

void ci_normal_init(void);
void ci_adapter_init(const ci_proc_t *proc);
void ci_adapter_init_airtouch(void);

#ifdef CFG_CUST_AIRMATE
void ci_adapter_init_airmate(void);
void ci_adapter_auto_report_airmate(u8 type, const u8 *data, u8 len);
#endif

#ifdef CFG_CUST_HAIER_AC
void ci_adapter_init_haier_ac(void);
void ci_adapter_info_set_haier_ac(u8 type, const u8 *data, u8 len);
#endif

#ifdef CFG_CUST_MI_DUCT
void ci_adapter_init_mi_duct(void);
#endif

#endif

