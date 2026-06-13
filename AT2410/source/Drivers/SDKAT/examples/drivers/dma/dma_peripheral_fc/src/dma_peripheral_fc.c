/**
 * Copyright (c) 2022, Airtouching Intelligence Technology.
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

#include "clock.h"
#include "hal_dualtimer.h"
#include "hal_dma.h"
#include "hal_uart.h"
#include <stdio.h>

#define DMA_CH      DMA_CHANNEL_0
#define UART_PORT   UART_ID_0

static dma_handle_t hdma;

static u8 info[] = "\r\n*** example code: dma periheral fc ***\r\n";
static u8 rx_buf;

int main(void)
{
	uart_cfg_t cfg;

	clock_init();
	sys_clk_enable_dualtimer();
	sys_clk_enable_dma();
	hal_dualtimer_init();

	cfg.baud_rate = UART_BAUD_RATE_921600;
	cfg.data_width = UART_DATA_WIDTH_8BIT;
	cfg.stop_bits = UART_STOP_BITS_1;
	cfg.parity = UART_PARITY_DISABLE;
	cfg.irq_enable = 0U;

	cfg.fifo_cfg.fifo_en = 1U;
	cfg.dma_mode = 1U;
	(void)hal_uart_init(UART_PORT, &cfg);

	hal_dma_init_struct_init(&hdma.init);
	hdma.instance                     = DMA1;
	hdma.init.channel                 = DMA_CH;
	hdma.init.transfer_type           = DMA_TRANSFER_TYPE_ROW1;
	hdma.init.config.channel_priority = DMA_CHAN_PRIORITY_0;
	hdma.init.control.int_en          = 0;
	hdma.init.control.tt_fc           = DMA_TT_P2M_FC_SRC_PER;  /**< Transfer type: Peripheral to Memory;     Flow contorl: Source Peripheral */

	hdma.init.control.src_tr_width = DMA_TR_WIDTH_8_BITS;
	hdma.init.control.dst_tr_width = DMA_TR_WIDTH_8_BITS;

	hdma.init.control.src_addr_inc = DMA_ADDR_NO_CHANGE;
	hdma.init.control.dst_addr_inc = DMA_ADDR_NO_CHANGE;

	hdma.init.control.src_burst_size = DMA_BURST_SIZE_1_ITEMS;
	hdma.init.control.dst_burst_size = DMA_BURST_SIZE_1_ITEMS;

	hdma.init.config.src_handshake_type = DMA_HANDSHAKE_TYPE_HARDWARE;
	hdma.init.config.src_handshake_interface = DMA_HANDSHAKE_IF_UART0_RX;
	if(HAL_OK != hal_dma_init(&hdma)) {
		return HAL_ERROR;
	}
	printf("%s", info);

	/* Source Peripheral Flow contorl, data_length invalid */
	hal_dma_start_it(&hdma, uart_get_dr_addr(UART_PORT), (uint32)&rx_buf, 0, 1);
	while (1) {
		if (rx_buf != 0) {
			printf("%c", rx_buf);
			rx_buf = 0;
		}
	}
}
