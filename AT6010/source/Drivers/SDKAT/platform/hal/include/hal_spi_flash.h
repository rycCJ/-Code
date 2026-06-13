/**
 *******************************************************************************
 * @file    hal_spi_flash.h
 * @author  Airtouch Software Team
 * @brief   SPI FLASH HAL Driver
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

#ifndef __HAL_SPI_FLASH_H__
#define __HAL_SPI_FLASH_H__

#ifdef __cplusplus
extern "C" {
#endif

#include "hal_spi.h"

void hal_spi_flash_init(spi_handle_t *hspi);

/*
 * @brief Write data to SPI flash
 * @param spix SPI instance
 * @param addr Address to write data
 * @param data Pointer to data buffer
 * @param write_len Length of data to write
 */
void hal_spi_flash_write_data(spi_base_t spix, u32 addr, u8 *data, u16 write_len);
void hal_spi_flash_write_dual(spi_base_t spix, u32 addr, u8 *data, u16 write_len);
void hal_spi_flash_write_quad(spi_base_t spix, u32 addr, u8 *data, u16 write_len);

/*
 * @brief Read data from SPI flash
 * @param spix SPI instance
 * @param addr Address to read data from
 * @param read_buf Pointer to buffer to store read data
 * @param read_len Length of data to read
 */
void hal_spi_flash_read(spi_base_t spix, u32 addr, u8 *read_buf, u8 read_len);

/*
 * @brief Read data from SPI flash in chunks
 * @param spix SPI instance
 * @param addr Address to read data from
 * @param read_buf Pointer to buffer to store read data
 * @param read_len Total length of data to read
 */
void hal_spi_flash_read_data(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len);
void hal_spi_flash_read_data_dual(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len);
void hal_spi_flash_read_data_quad(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len);

/*
 * @brief Write command to SPI flash
 * @param spix SPI instance
 * @param data Pointer to command data buffer
 * @param write_len Length of command data to write
 * @param recv_buf Pointer to buffer to store received data
 * @param recv_len Pointer to store length of received data
 */
void hal_spi_flash_write_cmd(spi_base_t spix, u8 *data, u8 write_len, u8 *recv_buf, u8 *recv_len);

#endif
