/**
 *******************************************************************************
 * @file    ci_auto_report.c
 * @author  Airtouch Software Team
 * @brief   CI commands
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

/* Includes --------------------------------------------------------------------------------------*/

#include "ci_auto_report.h"
#include "ci_adapter.h"
#include "at_error.h"
#include "atlog.h"
#include "hal_uart_dma.h"
#include "ci_para.h"
#include "target_config.h"
#include "osal_time.h"
#include "at_malloc.h"
#ifdef DET_INFO_NOTIFY_PIN
#include "gpio.h"
#endif
#if defined(ULP_PROG_1) || defined(ULP_PROG_2)
#include "ulp_mem.h"
#include "at_malloc_defs.h"
#include "ci_ulp_adapter.h"
#else
#include "osal.h"
#endif

typedef struct {
	u8 len;
	u8 buf[CI_AUTO_REPORT_BUF_SIZE];
} report_buf_t;

typedef struct {
	u8 head;
	u8 tail;
	u8 transmitting;
	report_buf_t buf[CI_AUTO_REPORT_BUF_NUM];
} report_fifo_t;

dma_handle_t ci_hdma_tx;
static report_fifo_t m_report_fifo;
static uart_handle_t m_uart_handle;
static u8 m_report_stop;
static u8 m_auto_report_interval = 0;
static u32 m_tick_ms = 1U;
#if defined(ULP_PROG_1) || defined(ULP_PROG_2)
static u32 *m_report_tick; /* [0] last, [1] current */
#else
static u32 m_last_report_time;
#endif

/* Private Functions --------------------------------------------------------------------------------------*/

static void ci_auto_report_dma_tx_callback(dma_handle_t *hdma)
{
	if (hdma == &ci_hdma_tx) {
		m_report_fifo.buf[m_report_fifo.tail].len = 0U;
		m_report_fifo.tail = (m_report_fifo.tail + 1U) % CI_AUTO_REPORT_BUF_NUM;
		m_report_fifo.transmitting = 0U;
	}
}

static ci_para_data_t ci_auto_report_get(void)
{
	ci_para_data_t ret;

	ret.data_ptr = &m_report_stop;
	ret.data_len = 1;

	return ret;
}

static ci_para_data_t ci_auto_report_set(const u8 *p, u8 len)
{
	if (len != 2u || p[1] > 1u) {
		ci_para_data_t ret;

		ret.data_ptr = (u8 *)&p[1];
		ret.data_len = 1;

		return ret;
	}
	m_report_stop = p[1];

	return ci_auto_report_get();
}

static ci_para_data_t m_auto_report_interval_get(void)
{
	static u8 data;
	ci_para_data_t ret;

	data = m_auto_report_interval;
	ret.data_ptr = &data;
	ret.data_len = 1;
	return ret;
}

static ci_para_data_t m_auto_report_interval_set(const u8 *p, u8 len)
{
	if (len >= 2) {
		m_auto_report_interval = p[1];
	}
	return m_auto_report_interval_get();
}

static bool report_interval_reached(void)
{
	bool ret = FALSE;
	u32 current;
	u32 last;
	u32 interval;
	u32 *p_last;

	if (m_auto_report_interval == 0) {
		return FALSE;
	}
#if defined(ULP_PROG_1) || defined(ULP_PROG_2)
	current = m_report_tick[0];
	last = m_report_tick[1];
	p_last = &m_report_tick[1];
#else
	current = osal_time_get_ms();
	last = m_last_report_time;
	p_last = &m_last_report_time;
#endif

	interval = (current > last) ? (current - last) : (0xFFFFFFFFU - current + last);
	interval *= m_tick_ms;
	if (interval > m_auto_report_interval) {
		*p_last = current;
		ret = TRUE;
	}
	return ret;
}

static void report_time_init(void)
{
	if (m_auto_report_interval == 0) {
		return;
	}
#ifdef ULP_PROG_1
	m_report_tick = (u32 *)at_malloc_pool(AT_MEM_POOL_0_ID, sizeof(u32) * 2U);
	ulp_mem_set_addr(ULP_MEM_USER_ID_16, (u32)m_report_tick);
	m_report_tick[0] = 0U;
	m_report_tick[1] = 0U;
#endif

#ifdef ULP_PROG_2
	m_report_tick = (u32 *)ulp_mem_get_addr(ULP_MEM_USER_ID_16);
	m_report_tick[1]++;
#endif
}

/* Global Functions --------------------------------------------------------------------------------------*/
void ci_auto_report_init(uart_id_t idn, u32 baudrate)
{
	if (HAL_UART_STATE_RESET == hal_uart_state_get(idn)) {
		uart_cfg_t uart_cfg = {0};
		uart_cfg.baud_rate = baudrate;
		uart_cfg.parity = UART_PARITY_DISABLE;
		uart_cfg.stop_bits = UART_STOP_BITS_1;
		uart_cfg.data_width = UART_DATA_WIDTH_8BIT;
		uart_cfg.dma_mode = 1U;
		uart_cfg.fifo_cfg.fifo_en = 1U;
		(void)hal_uart_init(idn, &uart_cfg);
	}

	ci_para_register(AUTO_REPORT_CTRL, ci_auto_report_get, ci_auto_report_set);
}

void ci_auto_report_data(uart_id_t idn, const u8 *data, u16 size)
{
#if defined(ULP_PROG_2) && defined(DET_INFO_NOTIFY_PIN)
	gpio_set_pinmux(DET_INFO_NOTIFY_PIN, 1U);
	gpio_direction_output(DET_INFO_NOTIFY_PIN, 1U);
	delay_ms(5U);
#endif
	hal_uart_send_wait(idn, data, size, 0xFFFFFFFFU);

#if defined(ULP_PROG_2) && defined(DET_INFO_NOTIFY_PIN)
	delay_ms(1U);
	gpio_set_value(DET_INFO_NOTIFY_PIN, 0U);
	gpio_set_direction(DET_INFO_NOTIFY_PIN, 0U);
#endif
}

void ci_auto_report_buf_set(const u8 *buf, u16 len)
{
	u8 next_head = (m_report_fifo.head + 1U) % CI_AUTO_REPORT_BUF_NUM;
	if (next_head == m_report_fifo.tail) {
		/* FIFO full */
		return;
	}
	u16 copy_len = (len > CI_AUTO_REPORT_BUF_SIZE) ? CI_AUTO_REPORT_BUF_SIZE : len;
	for (u16 i = 0U; i < copy_len; i++) {
		m_report_fifo.buf[m_report_fifo.head].buf[i] = buf[i];
	}
	m_report_fifo.buf[m_report_fifo.head].len = copy_len;
	m_report_fifo.head = next_head;
}

void ci_auto_report_start(void)
{
	if ((0U == m_report_fifo.transmitting) && (m_report_fifo.head != m_report_fifo.tail) &&
	    (m_report_fifo.buf[m_report_fifo.tail].len > 0U)) {
		u32 dma_ch;
		if (E_OK == dma_get_free_channel(DMA1, &dma_ch)) {
			m_report_fifo.transmitting = 1U;
			hal_uart_dmatx_init(UART_CI_PORT, dma_ch, &ci_hdma_tx, &m_uart_handle,
			                    ci_auto_report_dma_tx_callback);
			hal_uart_transmit_dma_it(&m_uart_handle, m_report_fifo.buf[m_report_fifo.tail].buf,
			                         m_report_fifo.buf[m_report_fifo.tail].len);
		}
	}
}

void ci_auto_report_info_stop(void)
{
	m_report_stop = 1U;
}

void ci_auto_report_info_init(void)
{
	if (m_auto_report_interval > 0U) {
		report_time_init();
	}
}

void auto_report_send(const u8* buf, u16 len)
{
	ci_para_register(AUTO_REPORT_GET_OR_SET, m_auto_report_interval_get, m_auto_report_interval_set);
	ci_auto_report_init(UART_CI_PORT, UART_CI_BAUDRATE);

#if defined(CFG_APP_MULTITARGET) || defined(CFG_AUTO_REPORT_DELAYED)
	ci_auto_report_buf_set(buf, len);
#else
	ci_auto_report_data(UART_CI_PORT, buf, len);
#endif
}

/**
 * @brief
 *
 * @param type see @ref det_result_type_t
 * @param para
 * @param len
 */
void auto_report_resp_para(u8 type, const u8* para, u8 len)
{
#ifndef CFG_DET_INFO_OUT
	/* No need to output, directly exit */
	return;
#endif
	if (1U == m_report_stop) {
		return;
	}

	if (m_auto_report_interval > 0U && FALSE == report_interval_reached()) {
		return;
	}

#if defined(ULP_PROG_1) || defined(ULP_PROG_2)
	ci_ulp_auto_report_proc(type, para, len);
#else
	ci_auto_report_proc(type, para, len);
#endif
}

#if defined(ULP_PROG_1) || defined(ULP_PROG_2)
void ci_auto_report_set_tick_ms(u32 tick_ms)
{
	m_tick_ms = tick_ms;
}
#endif
