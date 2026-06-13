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
#include "hal_dma.h"
#include "hal_uart.h"
#include <stdio.h>
#include "string.h"

/* Private Constants ---------------------------------------------------------*/
#define DMA_CH DMA_CHANNEL_0

#define ROW_CNT         (3U)
#define COL_CNT         (3U)
#define ITEM_BYTE_SIZE  (4U)

#define LLI_CNT         ROW_CNT

#define FORMAT_STR      "%02x "

/* Global Variables ----------------------------------------------------------*/

static u8 tx_buf[ROW_CNT][COL_CNT * ITEM_BYTE_SIZE];
static u8 rx_buf[COL_CNT][ROW_CNT * ITEM_BYTE_SIZE];

static u8 data = 0;

dma_link_list_t lli[LLI_CNT] = { 0U };

dma_handle_t hdmax;

volatile int dma_cplt_flag = 0;
volatile int dma_error_flag = 0;

/* Function Prototypes -------------------------------------------------------*/
void dma_cplt_callback(struct __dma_handle_t *hdma);
void dma_error_callback(struct __dma_handle_t *hdma);

/* Main Entry ----------------------------------------------------------------*/
int main(void)
{
	uart_cfg_t uart_cfg;
	hal_status_t retval;

	clock_init();

	uart_cfg.baud_rate = UART_BAUD_RATE_921600;
	uart_cfg.parity = UART_PARITY_DISABLE;
	uart_cfg.stop_bits = UART_STOP_BITS_1;
	uart_cfg.data_width = UART_DATA_WIDTH_8BIT;
	uart_cfg.fifo_cfg.fifo_en = 1U;
	(void)hal_uart_init(UART_ID_0, &uart_cfg);
	printf("example: %s\r\n", __FILE__);

	if (28U != sizeof(dma_link_list_t)) {
		printf("ERROR: lli is %u bytes, not aligned to 4 bytes!!!\r\n",
			(u32)sizeof(dma_link_list_t));
	}

	sys_clk_enable_dma();

	hal_dma_lli_struct_init(lli, LLI_CNT);

	memset(tx_buf, 0, sizeof(tx_buf));
	memset(rx_buf, 0, sizeof(rx_buf));

	for (u8 i = 0U; i < LLI_CNT; i++) {
		lli[i].src_addr = (u32)&tx_buf[i][0];
		lli[i].dst_addr = (u32)&rx_buf[0][i * ITEM_BYTE_SIZE];
		lli[i].control.dst_tr_width = DMA_TR_WIDTH_8_BITS;
		lli[i].control.src_tr_width = DMA_TR_WIDTH_8_BITS;
		lli[i].control.src_llp_en = 1;
		lli[i].control.dst_llp_en = 1;
		lli[i].control.block_size = COL_CNT * ITEM_BYTE_SIZE;
		lli[i].control.int_en = 1;
		lli[i].control.dst_scatter_en = 1;
	}


	lli[LLI_CNT - 1].control.src_llp_en = 0;
	lli[LLI_CNT - 1].control.dst_llp_en = 0;


	for (u8 i = 0U; i < ROW_CNT; i++) {
		for (u8 j = 0U; j < COL_CNT * ITEM_BYTE_SIZE; j++) {
			tx_buf[i][j] = (u8)data++;
		}
	}

	hal_dma_init_struct_init(&hdmax.init);
	hdmax.instance = DMA1;
	hdmax.init.channel = DMA_CH;
	hdmax.init.transfer_type = DMA_TRANSFER_TYPE_ROW10;
	hdmax.init.llp_loc = (u32)&lli[0];

	hdmax.init.dst_scatter_cnt = ITEM_BYTE_SIZE;
	hdmax.init.dst_scatter_interval = (ROW_CNT - 1) * ITEM_BYTE_SIZE;


	retval = hal_dma_init(&hdmax);

	hal_dma_register_callbacks(&hdmax, HAL_DMA_XFER_CPLT_CB_ID, dma_cplt_callback);
	hal_dma_register_callbacks(&hdmax, HAL_DMA_XFER_ERROR_CB_ID, dma_error_callback);
	NVIC_EnableIRQ(DMA_IRQn);
	retval = hal_dma_start_it(&hdmax, 0, 0, COL_CNT * ITEM_BYTE_SIZE, LLI_CNT);

	while (1) {
		if (dma_cplt_flag != 0U) {
			break;
		}

		if (dma_error_flag != 0U) {
			break;
		}
	}

	if (dma_error_flag != 0U) {
		printf("Error: DMA goes wrong state!!! \r\n");
		while (1);
	}

	printf("==========  DMA transfer tx_buf  ==========\r\n");
	for (u8 i = 0U; i < ROW_CNT; i++) {
		for (u8 j = 0U; j < COL_CNT * ITEM_BYTE_SIZE; j++) {
			printf(FORMAT_STR, tx_buf[i][j]);
		}
		printf("\r\n");
	}

	printf("==========  DMA transfer rx_buf  ==========\r\n");
	for (u8 i = 0U; i < COL_CNT; i++) {
		for (u8 j = 0U; j < ROW_CNT * ITEM_BYTE_SIZE; j++) {
			printf(FORMAT_STR, rx_buf[i][j]);
		}
		printf("\r\n");
	}

	for (;;) {}
}

/* Function Implementations --------------------------------------------------*/

void dma_cplt_callback(struct __dma_handle_t *hdma)
{
	if (hdma == &hdmax) {
		dma_cplt_flag = 1;
	}
}
void dma_error_callback(struct __dma_handle_t *hdma)
{
	if (hdma == &hdmax) {
		dma_error_flag = 1;
	}
}

