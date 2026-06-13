/**
 *******************************************************************************
 * @file    hal_1wire_pulse.c
 * @author  Airtouch Software Team
 * @brief   HAL communication with 1-wire pulse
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

#include "hal_1wire_pulse.h"
#include "at_chips.h"
#include "at_common.h"
#include "hal_timer.h"

#define START_PULSE_WIDTH_US       (50U * 1000U)
#define START_PULSE_WIDTH_ERROR_US (5U * 1000U)
#define DATA_PULSE_WIDTH_US        (5U * 1000U)
#define DATA_PULSE_WIDTH_ERROR_US  (2U * 1000U)
#define STOP_PULSE_WIDTH_US        (11U * 1000U)
#define ACK_PULSE_WIDTH_US         (10U * 1000U)

#define DBG_TEST_PIN GPIO_MCU_1

typedef enum {
	WIRE_PULSE_STATE_IDLE,
	WIRE_PULSE_STATE_START,
	WIRE_PULSE_STATE_DATA_0,
	WIRE_PULSE_STATE_DATA_1,
	WIRE_PULSE_STATE_ACK
} wire_pulse_state_t;

static gpio_pin_t m_wire_pulse_pin;
static volatile wire_pulse_state_t m_wire_pulse_state;
static volatile u32 m_wire_pulse_last_tick;
static volatile u32 m_wire_pulse_cnt;
static volatile hal_1wire_pulse_cb_t m_wire_pulse_cb;
static timer_id_t m_wire_pulse_timer;

__STATIC_INLINE bool in_range(u32 value, u32 expect, u32 error)
{
	return (value >= (expect - error)) && (value <= (expect + error));
}

static void wire_pulse_stop_hdl(void *arg)
{
	UNUSED(arg);

#ifdef DBG_TEST_PIN
	gpio_toggle(DBG_TEST_PIN);
#endif
	switch (m_wire_pulse_state) {
	case WIRE_PULSE_STATE_ACK:
		hal_timer_stop(m_wire_pulse_timer);
		gpio_set_value(m_wire_pulse_pin, 0U);
		gpio_set_direction(m_wire_pulse_pin, GPIO_DIR_INPUT);
		gpio_irq_enable(m_wire_pulse_pin);
		if (m_wire_pulse_cb) {
			m_wire_pulse_cb((u16)m_wire_pulse_cnt);
		}
		m_wire_pulse_state = WIRE_PULSE_STATE_IDLE;
		break;
	case WIRE_PULSE_STATE_DATA_0:
		gpio_irq_disable(m_wire_pulse_pin);
		gpio_set_direction(m_wire_pulse_pin, GPIO_DIR_OUTPUT);
		gpio_set_value(m_wire_pulse_pin, 1U);
		hal_timer_set(m_wire_pulse_timer, ACK_PULSE_WIDTH_US, wire_pulse_stop_hdl);
		hal_timer_start(m_wire_pulse_timer);
		m_wire_pulse_state = WIRE_PULSE_STATE_ACK;
		break;
	case WIRE_PULSE_STATE_IDLE:
	case WIRE_PULSE_STATE_START:
	case WIRE_PULSE_STATE_DATA_1:
		hal_timer_stop(m_wire_pulse_timer);
		gpio_set_direction(m_wire_pulse_pin, GPIO_DIR_INPUT);
		m_wire_pulse_state = WIRE_PULSE_STATE_IDLE;
		break;
	}
}

static void wire_pulse_hdl(void)
{
	u8 level = gpio_get_value(m_wire_pulse_pin);
	gpio_irq_clr_flag(m_wire_pulse_pin);

#ifdef DBG_TEST_PIN
	gpio_toggle(DBG_TEST_PIN);
#endif

	u32 tick = hal_timer_value_get(m_wire_pulse_timer);
	u32 width = hal_timer_ticks_to_us(m_wire_pulse_timer, m_wire_pulse_last_tick - tick);

	switch (m_wire_pulse_state) {
	case WIRE_PULSE_STATE_IDLE:
		if (level == 1) {
			hal_timer_set(m_wire_pulse_timer, START_PULSE_WIDTH_US << 2, wire_pulse_stop_hdl);
			hal_timer_start(m_wire_pulse_timer);
			m_wire_pulse_state = WIRE_PULSE_STATE_START;
		}
		break;
	case WIRE_PULSE_STATE_START:
		if ((level == 0) && in_range(width, START_PULSE_WIDTH_US, START_PULSE_WIDTH_ERROR_US)) {
			m_wire_pulse_state = WIRE_PULSE_STATE_DATA_0;
			m_wire_pulse_cnt = 0;
		} else {
			m_wire_pulse_state = WIRE_PULSE_STATE_IDLE;
		}
		break;
	case WIRE_PULSE_STATE_DATA_0:
		if ((level == 1) && in_range(width, DATA_PULSE_WIDTH_US, DATA_PULSE_WIDTH_ERROR_US)) {
			m_wire_pulse_state = WIRE_PULSE_STATE_DATA_1;
		} else {
			m_wire_pulse_state = WIRE_PULSE_STATE_IDLE;
		}
		break;
	case WIRE_PULSE_STATE_DATA_1:
		if ((level == 0) && in_range(width, DATA_PULSE_WIDTH_US, DATA_PULSE_WIDTH_ERROR_US)) {
			m_wire_pulse_cnt++;
			m_wire_pulse_state = WIRE_PULSE_STATE_DATA_0;
			hal_timer_set(m_wire_pulse_timer, STOP_PULSE_WIDTH_US, wire_pulse_stop_hdl);
			hal_timer_start(m_wire_pulse_timer);
		} else {
			m_wire_pulse_state = WIRE_PULSE_STATE_IDLE;
		}
		break;
	case WIRE_PULSE_STATE_ACK:
		m_wire_pulse_state = WIRE_PULSE_STATE_IDLE;
		break;
	}
	m_wire_pulse_last_tick = hal_timer_value_get(m_wire_pulse_timer);
}

u8 hal_1wire_pulse_init(gpio_pin_t pin)
{
	if (E_OK != hal_timer_get_free(&m_wire_pulse_timer)) {
		return E_BUSY;
	}
	timer_cfg_t cfg = {
		.source = TIMER_SOURCE_SYSTEM,
		.value_mode = TIMER_VALUE_DEC,
		.start = 0,
		.irq_en = 1,
		.cb = wire_pulse_stop_hdl,
		.reload = TIMER_VALUE_MAX
	};
	hal_timer_init(m_wire_pulse_timer, &cfg);

	m_wire_pulse_pin = pin;
	gpio_set_pinmux(pin, 1U);
	gpio_set_direction(pin, GPIO_DIR_INPUT);
	gpio_set_pull_down(pin, 1U);
	gpio_set_pull_up(pin, 0U);

	gpio_set_irq_type(pin, IRQ_TYPE_EDGE_BOTH);
	gpio_irq_set_hdl(pin, wire_pulse_hdl);
	gpio_irq_enable(pin);

	NVIC_EnableIRQ(GPIO_IRQn);

#ifdef DBG_TEST_PIN
	gpio_toggle_init(DBG_TEST_PIN);
#endif
	return E_OK;
}

void hal_1wire_pulse_deinit(void)
{
	gpio_irq_disable(m_wire_pulse_pin);
	gpio_irq_set_hdl(m_wire_pulse_pin, NULL);
	gpio_set_direction(m_wire_pulse_pin, GPIO_DIR_INPUT);
	gpio_set_pull_down(m_wire_pulse_pin, 0U);
	gpio_set_pull_up(m_wire_pulse_pin, 0U);
	gpio_set_pinmux(m_wire_pulse_pin, 0U);

	hal_timer_deinit(m_wire_pulse_timer);
}

void hal_1wire_pulse_callback_set(hal_1wire_pulse_cb_t cb)
{
	m_wire_pulse_cb = cb;
}
