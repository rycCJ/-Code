/**
 *******************************************************************************
 * @file    hal_uart_dma.h
 * @author  Airtouch Software Team
 * @brief   UART_DMA HAL Driver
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


#ifndef __HAL_UART_DMA_H__
#define __HAL_UART_DMA_H__

#ifdef __cplusplus
extern "C" {
#endif

/**
 * @addtogroup AT_HAL_DRIVER
 * @{
 */

/**
 * @defgroup HAL_UART_DMA UART
 * @brief UART_DMA HAL Driver
 * @{
 */

/* Includes ------------------------------------------------------------------*/

#include "uart.h"
#include "hal_dma.h"
#include "hal_uart.h"

/* Data Types ----------------------------------------------------------------*/

typedef struct {
	uart_id_t      id;
	u8             padding[3];
	uart_cfg_t     cfg;
	dma_handle_t   *hdmatx;
	dma_handle_t   *hdmarx;
} uart_handle_t;

/* Function Declarations -----------------------------------------------------*/

u8 hal_uart_dmatx_init(u8 uart_id, u8 dma_channel, dma_handle_t *dhandle, uart_handle_t *uhandle, void (*callback)(struct __dma_handle_t *hdma));
u8 hal_uart_dmarx_init(u8 uart_id, u8 dma_channel, dma_handle_t *dhandle, uart_handle_t *uhandle, void (*callback)(struct __dma_handle_t *hdma));

/**
 * @brief UART DMA transmission
 *
 * @param huart UART handle
 * @param tx_data Pointer to transmission data buffer
 * @param size The amount of data to be sent
 * @return u8 HAL status
 */
u8 hal_uart_transmit_dma(uart_handle_t *huart, const u8 *tx_data, u16 size);

/**
 * @brief UART DMA reception
 *
 * @param huart UART handle
 * @param tx_data Pointer to reception data buffer
 * @param size The amount of data to be received
 * @return u8 HAL status
 */
u8 hal_uart_receive_dma(uart_handle_t *huart, u8 *rx_data, u16 size);

/**
 * @brief UART DMA interrupt transmission
 *
 * @param huart UART handle
 * @param tx_data Pointer to transmission data buffer
 * @param size The amount of data to be sent
 * @return u8 HAL status
 */
u8 hal_uart_transmit_dma_it(uart_handle_t *huart, u8 *tx_data, u16 size);

/**
 * @brief UART DMA interrupt  reception
 *
 * @param huart UART handle
 * @param tx_data Pointer to reception data buffer
 * @param size The amount of data to be received
 * @return u8 HAL status
 */
u8 hal_uart_receive_dma_it(uart_handle_t *huart, u8 *rx_data, u16 size);

#ifdef __cplusplus
}
#endif

#endif /* !__HAL_UART_DMA_H__ */
