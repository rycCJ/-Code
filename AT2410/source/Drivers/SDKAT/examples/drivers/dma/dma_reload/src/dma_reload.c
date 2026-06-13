/**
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
#include "hal_dma.h"
#include "hal_dualtimer.h"
#include "hal_uart.h"
#include <stdio.h>

#define DMA_CH      DMA_CHANNEL_0
#define UART_PORT   UART_ID_0
#define RX_BUF_SIZE 64

static dma_handle_t hdma;

static u8 info[] = "\r\n*** example code: dma reload. ***\r\n";
static volatile u8 rx_buf[RX_BUF_SIZE];
static volatile u32 last_addr = 0;

int main(void)
{
	uart_cfg_t cfg = {0U};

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

	printf("%s", info);
	delay_ms(100);

	/* UART rx config */
	hal_dma_init_struct_init(&hdma.init);
	hdma.instance = DMA1;
	hdma.init.channel = DMA_CH;
	hdma.init.transfer_type = DMA_TRANSFER_TYPE_ROW4;
	hdma.init.config.channel_priority = DMA_CHAN_PRIORITY_0;
	hdma.init.control.int_en = 0;
	hdma.init.control.tt_fc = DMA_TT_P2M_FC_DMA;

	hdma.init.control.src_tr_width = DMA_TR_WIDTH_8_BITS;
	hdma.init.control.dst_tr_width = DMA_TR_WIDTH_8_BITS;

	hdma.init.control.src_addr_inc = DMA_ADDR_NO_CHANGE;
	hdma.init.control.dst_addr_inc = DMA_ADDR_INCREMENT;

	hdma.init.control.src_burst_size = DMA_BURST_SIZE_1_ITEMS;
	hdma.init.control.dst_burst_size = DMA_BURST_SIZE_1_ITEMS;

	hdma.init.config.src_handshake_type = DMA_HANDSHAKE_TYPE_HARDWARE;
	hdma.init.config.src_handshake_interface = DMA_HANDSHAKE_IF_UART0_RX;

	hdma.init.config.src_reload_en = 1;
	hdma.init.config.dst_realod_en = 1;

	if (HAL_OK != hal_dma_init(&hdma)) {
		return HAL_ERROR;
	}

	last_addr = (u32)rx_buf;
	hal_dma_start(&hdma, uart_get_dr_addr(UART_PORT), (uint32)rx_buf, RX_BUF_SIZE, 1);

	for (;;) {
		delay_ms(2000);
		u32 dar = dma_get_dst_addr(DMA1, DMA_CH);
		if (dar > last_addr) {
			u32 len = dar - last_addr;
			printf("===> received %u bytes\r\n", len);
			hal_uart_send_wait(UART_PORT, (u8 *)last_addr, (u16)len, 0xFFFFFFFF);
			last_addr = dar;
		} else if ((dar <= last_addr) && dma_get_raw_block(DMA1, DMA_CH)) {
			u32 len = RX_BUF_SIZE - last_addr + dar;
			u32 tail_len = (u32)rx_buf + RX_BUF_SIZE - last_addr;
			printf("===> received %u bytes\r\n", len);
			hal_uart_send_wait(UART_PORT, (u8 *)last_addr, (u16)tail_len, 0xFFFFFFFF);
			hal_uart_send_wait(UART_PORT, (u8 *)rx_buf, (u16)(len - tail_len), 0xFFFFFFFF);
			last_addr = dar;
			dma_clear_it_block(DMA1, DMA_CH);
		} else {
			printf("--- no data received\r\n");
		}
	}
}
