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

#include "at_common.h"
#include "gpio.h"
#include "hal_1wire_pulse.h"
#include "hal_clock.h"
#include "hal_uart.h"
#include "jiffies.h"

#define SINGLE_WIRE_PULSE_PIN GPIO_MCU_7

static volatile u8 m_pulse_cnt = 0;

static void scancode_hdl(u16 code)
{
	m_pulse_cnt++;
	printf("received code 0x%u\r\n", code);
}

s32 main(void)
{
	uart_cfg_t cfg;

	hal_clk_init(CLK_SYS_52M_FLASH_52M_HZ);

	cfg.baud_rate = UART_BAUD_RATE_921600;
	cfg.parity = UART_PARITY_DISABLE;
	cfg.stop_bits = UART_STOP_BITS_1;
	cfg.data_width = UART_DATA_WIDTH_8BIT;
	cfg.irq_enable = 0U;
	cfg.fifo_cfg.fifo_en = 1U;
	(void)hal_uart_init(UART_ID_0, &cfg);

	printf("*** example code: single_wire_pulse communication. ***\r\n");
	printf("Build: %s %s\r\n", __DATE__, __TIME__);

	if (E_OK != hal_1wire_pulse_init(SINGLE_WIRE_PULSE_PIN)) {
		printf("hal_1wire_init failed\r\n");
	}
	hal_1wire_pulse_callback_set(scancode_hdl);

	for (;;) {
		if (10U <= m_pulse_cnt) {
			hal_1wire_pulse_deinit();
			m_pulse_cnt = 0;
			printf("hal_1wire_deinit\r\n");
		}
	}
}
