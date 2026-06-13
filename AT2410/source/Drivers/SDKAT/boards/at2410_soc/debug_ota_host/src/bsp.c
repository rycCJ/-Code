/**
 *******************************************************************************
 * @file    bsp.c
 * @author  Airtouch Software Team
 * @brief   BSP function implementations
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

/* Includes --------------------------------------------------------------------------------------*/

#include "clock.h"
#include "hal_clock.h"
#include "hal_uart.h"
#include "hal_dualtimer.h"
#include "hal_common.h"
#include "bsp.h"

#include "ci_main.h"

/* Constants -------------------------------------------------------------------------------------*/

#define CLK_TYPE              CLK_SYS_52M_FLASH_52M_HZ

#ifndef UART_LOG_PORT
#define UART_LOG_PORT         UART_ID_0
#endif

#ifndef UART_LOG_BAUDRATE
#define UART_LOG_BAUDRATE     921600
#endif


/* Functions -------------------------------------------------------------------------------------*/

void bsp_init(void)
{
	uart_cfg_t uart_cfg;

	hal_clk_init(CLK_TYPE);

	sys_clk_enable_gpio();

	hal_dualtimer_init();

	/* LOG UART init */
	uart_cfg.baud_rate = UART_LOG_BAUDRATE;
	uart_cfg.parity = UART_PARITY_DISABLE;
	uart_cfg.stop_bits = UART_STOP_BITS_1;
	uart_cfg.data_width = UART_DATA_WIDTH_8BIT;
	uart_cfg.irq_enable = 0;
	uart_cfg.fifo_cfg.fifo_en = 1U;
	(void)hal_uart_init(UART_LOG_PORT, &uart_cfg);

	/* CI Init */
	ci_main_init();
}
