/**
 *******************************************************************************
 * @file    hal_uart_dma.c
 * @author  Airtouch Software Team
 * @brief   UART_DMA HAL driver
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

#include "hal_uart_dma.h"
#include "at_error.h"
#include "hal_def.h"
#include "hal_dma.h"

static const u32 uart_rx_dma_interface[] = {DMA_HANDSHAKE_IF_UART0_RX, DMA_HANDSHAKE_IF_UART1_RX, DMA_HANDSHAKE_IF_UART2_RX};
static const u32 uart_tx_dma_interface[] = {DMA_HANDSHAKE_IF_UART0_TX, DMA_HANDSHAKE_IF_UART1_TX, DMA_HANDSHAKE_IF_UART2_TX};

u8 hal_uart_dmatx_init(u8 uart_id, u8 dma_channel, dma_handle_t *dhandle, uart_handle_t *uhandle, void (*callback)(struct __dma_handle_t *hdma))
{
	hal_dma_init_struct_init(&dhandle->init);
	dhandle->instance                     = DMA1;
	dhandle->init.channel                 = dma_channel;
	dhandle->init.transfer_type           = DMA_TRANSFER_TYPE_ROW1;
	dhandle->init.config.channel_priority = DMA_CHAN_PRIORITY_0;
	dhandle->init.control.int_en          = 1;
	dhandle->init.control.tt_fc           = DMA_TT_M2P_FC_DMA;

	dhandle->init.control.src_tr_width = DMA_TR_WIDTH_8_BITS;
	dhandle->init.control.dst_tr_width = DMA_TR_WIDTH_8_BITS;

	dhandle->init.control.src_addr_inc = DMA_ADDR_INCREMENT;
	dhandle->init.control.dst_addr_inc = DMA_ADDR_NO_CHANGE;

	dhandle->init.control.src_burst_size = DMA_BURST_SIZE_1_ITEMS;
	dhandle->init.control.dst_burst_size = DMA_BURST_SIZE_1_ITEMS;

	dhandle->init.config.dst_handshake_type = DMA_HANDSHAKE_TYPE_HARDWARE;
	dhandle->init.config.dst_handshake_interface = uart_tx_dma_interface[uart_id];
	if(HAL_OK != hal_dma_init(dhandle)) {
		return HAL_ERROR;
	}
	NVIC_EnableIRQ(DMA_IRQn);

	uhandle->id = uart_id;
	__HAL_LINKDMA(uhandle, hdmatx, *dhandle);
	hal_dma_register_callbacks(dhandle, HAL_DMA_XFER_CPLT_CB_ID, callback);
	return HAL_OK;
}

u8 hal_uart_dmarx_init(u8 uart_id, u8 dma_channel, dma_handle_t *dhandle, uart_handle_t *uhandle, void (*callback)(struct __dma_handle_t *hdma))
{
	hal_dma_init_struct_init(&dhandle->init);
	dhandle->instance                     = DMA1;
	dhandle->init.channel                 = dma_channel;
	dhandle->init.transfer_type           = DMA_TRANSFER_TYPE_ROW1;
	dhandle->init.config.channel_priority = DMA_CHAN_PRIORITY_0;
	dhandle->init.control.int_en          = 1;
	dhandle->init.control.tt_fc           = DMA_TT_P2M_FC_DMA;

	dhandle->init.control.src_tr_width = DMA_TR_WIDTH_8_BITS;
	dhandle->init.control.dst_tr_width = DMA_TR_WIDTH_8_BITS;

	dhandle->init.control.src_addr_inc = DMA_ADDR_NO_CHANGE;
	dhandle->init.control.dst_addr_inc = DMA_ADDR_INCREMENT;

	dhandle->init.control.src_burst_size = DMA_BURST_SIZE_1_ITEMS;
	dhandle->init.control.dst_burst_size = DMA_BURST_SIZE_1_ITEMS;

	dhandle->init.config.src_handshake_type      = DMA_HANDSHAKE_TYPE_HARDWARE;
	dhandle->init.config.src_handshake_interface = uart_rx_dma_interface[uart_id];
	if(HAL_OK != hal_dma_init(dhandle)) {
		return HAL_ERROR;
	}
	NVIC_EnableIRQ(DMA_IRQn);

	uhandle->id = uart_id;
	__HAL_LINKDMA(uhandle, hdmarx, *dhandle);
	hal_dma_register_callbacks(dhandle, HAL_DMA_XFER_CPLT_CB_ID, callback);
	return HAL_OK;
}

u8 hal_uart_transmit_dma(uart_handle_t *huart, const u8 *tx_data, u16 size)
{
	if (huart->id >= UART_ID_QTY) {
		return E_ID;
	}

	if(HAL_OK != hal_dma_start(huart->hdmatx, (uint32)&tx_data[0], uart_get_dr_addr(huart->id), size, 1)) {
		return E_BUSY;
	}

	return E_OK;
}

u8 hal_uart_receive_dma(uart_handle_t *huart, u8 *rx_data, u16 size)
{
	if (huart->id >= UART_ID_QTY) {
		return E_ID;
	}

	if(HAL_OK != hal_dma_start(huart->hdmarx, uart_get_dr_addr(huart->id), (uint32)&rx_data[0], size, 1)) {
		return E_BUSY;
	}

	return E_OK;
}

u8 hal_uart_transmit_dma_it(uart_handle_t *huart, u8 *tx_data, u16 size)
{
	if (huart->id >= UART_ID_QTY) {
		return E_ID;
	}

	if(HAL_OK != hal_dma_start_it(huart->hdmatx, (uint32)&tx_data[0], uart_get_dr_addr(huart->id), size, 1)) {
		return E_BUSY;
	}

	return E_OK;
}

u8 hal_uart_receive_dma_it(uart_handle_t *huart, u8 *rx_data, u16 size)
{
	if (huart->id >= UART_ID_QTY) {
		return E_ID;
	}

	if(HAL_OK != hal_dma_start_it(huart->hdmarx, uart_get_dr_addr(huart->id), (uint32)&rx_data[0], size, 1)) {
		return E_BUSY;
	}

	return E_OK;
}
