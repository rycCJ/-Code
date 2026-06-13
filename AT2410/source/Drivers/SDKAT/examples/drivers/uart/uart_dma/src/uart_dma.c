/**
*******************************************************************************
* @file    uart_dma.c
* @author  Airtouch Software Team
* @brief   This sample code shows how to use AT2410 UART API to transmit and
*          receive a data buffer with a communication process based on DMA
*          transfer.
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
******************************************************************************/

#include "hal_uart.h"
#include "clock.h"
#include "uart.h"
#include "uart_dma.h"
#include "hal_def.h"
#include "hal_uart_dma.h"

#define UART_TRANSFER_SIZE (16U)
#define DMA_CH_RX DMA_CHANNEL_0
#define DMA_CH_TX DMA_CHANNEL_3
#define UART_PORT UART_ID_0

void dma_rx_cplt_callback(struct __dma_handle_t *hdma);
void dma_tx_cplt_callback(struct __dma_handle_t *hdma);
u8 uart_dmatx_init(void);
u8 uart_dmarx_init(void);
void buff_clear(u8* buf, u16 len);

static u8 rx_buf[UART_TRANSFER_SIZE];
static u8 tx_buf[] = "\r\n*** example code: uart dma. ***\r\n";
volatile static u8 dma_rx_cplt_flag = 0;
volatile static u8 dma_tx_cplt_flag = 0;

dma_handle_t hdma_tx;
dma_handle_t hdma_rx;
uart_handle_t huart_rx;
uart_handle_t huart_tx;

s32 main(void)
{
	uart_cfg_t cfg;

	clock_init();
	sys_clk_enable_dma();

	cfg.baud_rate = UART_BAUD_RATE_921600;
	cfg.data_width = UART_DATA_WIDTH_8BIT;
	cfg.stop_bits = UART_STOP_BITS_1;
	cfg.parity = UART_PARITY_DISABLE;
	cfg.irq_enable = 0U;

	cfg.fifo_cfg.fifo_en = 1U;
	cfg.dma_mode = 1U;
	(void)hal_uart_init(UART_PORT, &cfg);

	uart_dmarx_init();
	uart_dmatx_init();

	hal_dma_register_callbacks(&hdma_rx, HAL_DMA_XFER_CPLT_CB_ID, dma_rx_cplt_callback);
	hal_dma_register_callbacks(&hdma_tx, HAL_DMA_XFER_CPLT_CB_ID, dma_tx_cplt_callback);

	(void)hal_uart_transmit_dma_it(&huart_tx, tx_buf, sizeof(tx_buf) - 1);
	while (dma_tx_cplt_flag == 0U) {}
	dma_tx_cplt_flag = 0;

	for (;;)
	{
		(void)hal_uart_receive_dma_it(&huart_rx, rx_buf, UART_TRANSFER_SIZE);
		while (dma_rx_cplt_flag == 0U) {}
		dma_rx_cplt_flag = 0;
		printf("\r\ndma rx cplt!\r\n");

		(void)hal_uart_transmit_dma_it(&huart_tx, rx_buf,  UART_TRANSFER_SIZE);
		while (dma_tx_cplt_flag == 0U) {}
		dma_tx_cplt_flag = 0;
		printf("\r\ndma tx cplt!\r\n");

		buff_clear(rx_buf, UART_TRANSFER_SIZE);
	}
}

void buff_clear(u8* buf, u16 len)
{
	for (u16 i = len; i > 0;) {
		buf[--i] = 0x00;
	}
}

void dma_rx_cplt_callback(struct __dma_handle_t *hdma)
{
	if (hdma == &hdma_rx) {
		dma_rx_cplt_flag = 1;
	}
}

void dma_tx_cplt_callback(struct __dma_handle_t *hdma)
{
	if (hdma == &hdma_tx) {
		dma_tx_cplt_flag = 1;
	}
}

u8 uart_dmatx_init(void)
{
	hal_dma_init_struct_init(&hdma_tx.init);
	hdma_tx.instance                     = DMA1;
	hdma_tx.init.channel                 = DMA_CH_TX;
	hdma_tx.init.transfer_type           = DMA_TRANSFER_TYPE_ROW1;
	hdma_tx.init.config.channel_priority = DMA_CHAN_PRIORITY_0;
	hdma_tx.init.control.int_en          = 1;
	hdma_tx.init.control.tt_fc           = DMA_TT_M2P_FC_DMA;

	hdma_tx.init.control.src_tr_width = DMA_TR_WIDTH_8_BITS;
	hdma_tx.init.control.dst_tr_width = DMA_TR_WIDTH_8_BITS;

	hdma_tx.init.control.src_addr_inc = DMA_ADDR_INCREMENT;
	hdma_tx.init.control.dst_addr_inc = DMA_ADDR_NO_CHANGE;

	hdma_tx.init.control.src_burst_size = DMA_BURST_SIZE_1_ITEMS;
	hdma_tx.init.control.dst_burst_size = DMA_BURST_SIZE_1_ITEMS;

	hdma_tx.init.config.dst_handshake_type = DMA_HANDSHAKE_TYPE_HARDWARE;
	hdma_tx.init.config.dst_handshake_interface = DMA_HANDSHAKE_IF_UART0_TX;
	if(HAL_OK != hal_dma_init(&hdma_tx)) {
		return HAL_ERROR;
	}
	NVIC_EnableIRQ(DMA_IRQn);

	huart_tx.id = UART_PORT;
	__HAL_LINKDMA(&huart_tx, hdmatx, hdma_tx);
	return HAL_OK;
}

u8 uart_dmarx_init(void)
{
	hal_dma_init_struct_init(&hdma_rx.init);
	hdma_rx.instance                     = DMA1;
	hdma_rx.init.channel                 = DMA_CH_RX;
	hdma_rx.init.transfer_type           = DMA_TRANSFER_TYPE_ROW1;
	hdma_rx.init.config.channel_priority = DMA_CHAN_PRIORITY_0;
	hdma_rx.init.control.int_en          = 1;
	hdma_rx.init.control.tt_fc           = DMA_TT_P2M_FC_DMA;

	hdma_rx.init.control.src_tr_width = DMA_TR_WIDTH_8_BITS;
	hdma_rx.init.control.dst_tr_width = DMA_TR_WIDTH_8_BITS;

	hdma_rx.init.control.src_addr_inc = DMA_ADDR_NO_CHANGE;
	hdma_rx.init.control.dst_addr_inc = DMA_ADDR_INCREMENT;

	hdma_rx.init.control.src_burst_size = DMA_BURST_SIZE_1_ITEMS;
	hdma_rx.init.control.dst_burst_size = DMA_BURST_SIZE_1_ITEMS;

	hdma_rx.init.config.src_handshake_type      = DMA_HANDSHAKE_TYPE_HARDWARE;
	hdma_rx.init.config.src_handshake_interface = DMA_HANDSHAKE_IF_UART0_RX;
	if(HAL_OK != hal_dma_init(&hdma_rx)) {
		return HAL_ERROR;
	}
	NVIC_EnableIRQ(DMA_IRQn);

	huart_rx.id = UART_PORT;
	__HAL_LINKDMA(&huart_rx, hdmarx, hdma_rx);
	return HAL_OK;
}
