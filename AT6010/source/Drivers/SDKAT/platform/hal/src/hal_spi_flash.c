/**
 *******************************************************************************
 * @file    hal_spi_flash.c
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

#include "hal_spi_flash.h"

#define READ_CONSTANT  0x3C

static void __hal_spi_flash_read(spi_base_t spix, u8 *read_buf, u16 read_len)
{
	u16 idx = 0;
	spi_enable_slave(spix);
	while (idx < read_len) {
		if (spi_get_status_rx_fifo_not_empty(spix)) {
			read_buf[idx++] = spi_read_data(spix);
		}
	}
	spi_disable_slave(spix);
	spi_disable(spix);
}

void hal_spi_flash_read_data_dual(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len)
{
	spi_set_transfer_mode(spix, LL_SPI_TMODE_RX_ONLY);
	spi_set_spi_frame_format(spix, LL_SPI_SPI_FRAME_FORMAT_DUAL);
	spi_set_trans_type(spix, LL_SPI_INST_SPI_ADDR_SPI);
	spi_set_number_of_data_frames(spix, read_len);
	spi_set_wait_cycles(spix, 8);

	spi_enable(spix);
	spi_write_data(spix, 0x3B);
	spi_write_data(spix, addr);

	__hal_spi_flash_read(spix, read_buf, read_len);
}

void hal_spi_flash_read_data_quad(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len)
{
	spi_set_transfer_mode(spix, LL_SPI_TMODE_RX_ONLY);
	spi_set_spi_frame_format(spix, LL_SPI_SPI_FRAME_FORMAT_QUAD);
	spi_set_trans_type(spix, LL_SPI_INST_SPI_ADDR_SPI);
	spi_set_number_of_data_frames(spix, read_len);
	spi_set_wait_cycles(spix, 8);

	spi_enable(spix);
	spi_write_data(spix, 0x6B);
	spi_write_data(spix, addr);

	__hal_spi_flash_read(spix, read_buf, read_len);
}

static void __hal_spi_flash_write(spi_base_t spix, const u8 *data, u16 write_len)
{
	u16 num = 0;
	spi_enable_slave(spix);
	while (1) {
		if (num >= write_len) break;
		if (spi_get_status_tx_fifo_not_full(spix)) {
			spi_write_data(spix, data[num]);
			num++;
		}
	}
	while (!spi_get_status_tx_fifo_empty(spix)) {};
	while (spi_get_status_busy(spix)) {};
	spi_disable_slave(spix);
	spi_disable(spix);
}

void hal_spi_flash_write_quad(spi_base_t spix, u32 addr, u8 *data, u16 write_len)
{
	spi_set_transfer_mode(spix, LL_SPI_TMODE_TX_ONLY);
	spi_set_spi_frame_format(spix, LL_SPI_SPI_FRAME_FORMAT_QUAD);
	spi_set_trans_type(spix, LL_SPI_INST_SPI_ADDR_SPI);
	spi_set_wait_cycles(spix, 0);

	spi_enable(spix);
	spi_write_data(spix, 0x32);
	spi_write_data(spix, addr);

	__hal_spi_flash_write(spix, data, write_len);
}

void hal_spi_flash_write_dual(spi_base_t spix, u32 addr, u8 *data, u16 write_len)
{
	spi_set_transfer_mode(spix, LL_SPI_TMODE_TX_ONLY);
	spi_set_spi_frame_format(spix, LL_SPI_SPI_FRAME_FORMAT_DUAL);
	spi_set_trans_type(spix, LL_SPI_INST_SPI_ADDR_SPI);
	spi_set_wait_cycles(spix, 0);

	spi_enable(spix);
	spi_write_data(spix, 0xA2);
	spi_write_data(spix, addr);

	__hal_spi_flash_write(spix, data, write_len);
}

void hal_spi_flash_write_data(spi_base_t spix, u32 addr, u8 *data, u16 write_len)
{
	spi_enable(spix);
	spi_write_data(spix, 0x02);
	spi_write_data(spix, (addr >> 16) & 0xFF);
	spi_write_data(spix, (addr >> 8) & 0xFF);
	spi_write_data(spix, (addr >> 0) & 0xFF);
	
	__hal_spi_flash_write(spix, data, write_len);
}

void hal_spi_flash_read(spi_base_t spix, u32 addr, u8 *read_buf, u8 read_len)
{
	spi_enable(spix);
	spi_write_data(spix, 0x03);
	spi_write_data(spix, (addr >> 16) & 0xFF);
	spi_write_data(spix, (addr >> 8) & 0xFF);
	spi_write_data(spix, (addr >> 0) & 0xFF);
	for (u8 i = 0; i < read_len; i++) {
		spi_write_data(spix, 0xFF);
	}
	spi_enable_slave(spix);
	while (!spi_get_status_tx_fifo_empty(spix)) {};
	while (spi_get_status_busy(spix)) {};
	for (u8 j = 0 ; j < 4; j++) {
		spi_read_data(spix);
	}
	for (u8 i = 0; i < read_len; i++) {
		read_buf[i] = spi_read_data(spix);
	}
	spi_disable_slave(spix);
	spi_disable(spix);
}

void hal_spi_flash_read_data(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len)
{
	u8 i = 0;
	u16 nop_num = 0;
	u8 loop_num = read_len / READ_CONSTANT;
	u8 rese_num = read_len % READ_CONSTANT;
	for (i = 0; i < loop_num; i++) {
		hal_spi_flash_read(spix, addr + i * READ_CONSTANT, read_buf + i * READ_CONSTANT, READ_CONSTANT);
	}
	if (rese_num != 0) {
		hal_spi_flash_read(spix, addr + loop_num * READ_CONSTANT, read_buf + loop_num * READ_CONSTANT, rese_num);
	}
}

void hal_spi_flash_write_cmd(spi_base_t spix, u8 *data, u8 write_len, u8 *recv_buf, u8 *recv_len)
{
	u8 idx = 0;
	spi_enable(spix);

	for (u8 i = 0; i < write_len; i++) {
		spi_write_data(spix, data[i]);
	}
	spi_enable_slave(spix);
	while (!spi_get_status_tx_fifo_empty(spix)) {};
	while (spi_get_status_busy(spix)) {};
	*recv_len = spi_get_rx_fifo_level(spix) - 1;
	spi_read_data(spix);
	while (spi_get_status_rx_fifo_not_empty(spix)) {
		recv_buf[idx++] = spi_read_data(spix);
	}
	spi_disable_slave(spix);
	spi_disable(spix);
}

void hal_spi_flash_init(spi_handle_t *hspi)
{
	hal_spi_init(hspi);
}
