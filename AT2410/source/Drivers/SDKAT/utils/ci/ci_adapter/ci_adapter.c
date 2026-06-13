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

#include "ci_adapter.h"
#include "at_chips.h"
#include "atlog.h"
#include "uart.h"

/* Constants -------------------------------------------------------------------------------------*/

/* Data Types ------------------------------------------------------------------------------------*/

/* Private Variables -----------------------------------------------------------------------------*/
static ci_proc_t m_ci_proc;

/* Private Function Declarations -----------------------------------------------------------------*/

/* Function Implementations ----------------------------------------------------------------------*/

ATTR_RAM_SECTION void ci_rx_cmd_proc(ci_port_ctx_t *ctx, u8 dat)
{
	m_ci_proc.rx_cmd_proc(ctx, dat);
}
#if defined(CFG_CI)
void ci_rx_buf_proc(u8 *buf)
{
	m_ci_proc.rx_buf_proc(buf);
	ci_port_reset();
}

void ci_normal_init(void)
{
#ifdef CFG_CUST_FOTILE
	ci_adapter_init_fotile();
#elif defined(CFG_CUST_MIDEA)
	ci_adapter_init_midea();
#elif defined(CFG_CUST_HISENSE)
	ci_adapter_init_hisense();
#elif defined(CFG_CUST_AUX)
	ci_adapter_init_aux();
#elif defined(CFG_CUST_VATTI)
	ci_adapter_init_vatti();
#elif defined(CFG_CUST_AIRMATE)
	ci_adapter_init_airmate();
#elif defined(CFG_CUST_HAIER_AC)
	ci_adapter_init_haier_ac();
#elif defined(CFG_CUST_MI_DUCT)
	ci_adapter_init_mi_duct();
#else
	ci_adapter_init_airtouch();
#endif
}

void ci_adapter_init(const ci_proc_t *proc)
{
	m_ci_proc = *proc;
	uart_baudrate_reset(UART_CI_PORT, proc->baudrate);
}

#endif /* !CFG_CI */

void ci_auto_report_proc(u8 type, const u8 *para, u8 len)
{
	if (m_ci_proc.auto_report_proc != NULL) {
	    m_ci_proc.auto_report_proc(type, para, len);
	}
}