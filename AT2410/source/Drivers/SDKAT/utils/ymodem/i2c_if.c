/**
 *******************************************************************************
 * @file    uart_if.c
 * @author  Airtouch Software Team
 * @brief   UART interface
 *******************************************************************************
 * @copyright Copyright (c) 2024, Airtouching Intelligence Technology.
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

#include "data_if.h"
#include "at_chips.h"
#include "fifo.h"
#include "ci_port.h"
#include "atlog.h"
#include "i2c_host.h"
#include "clock.h"

#if defined(CFG_OTA)
#if (PARA_CI_PORT == 1)

extern ci_port_ctx_t m_ci_ctxt;

/************ i2c init *************/
void ota_host_i2c_init(void)
{
	i2c_cfg_t cfg;
	cfg.mode = I2C_MODE_MASTER;
	cfg.sck = CI_PORT_I2C_SCK;
	i2c_init(CI_PORT_I2C_ID, &cfg);
}

void ota_slave_i2c_init(void)
{
	i2c_cfg_t cfg;
	i2c_hdl_t slave_hdl;

	sys_clk_disable_i2c();
	sys_clk_enable_i2c();

	cfg.mode = I2C_MODE_SLAVE;
	cfg.addr = PARA_CI_I2C_ADDR;
	i2c_init(CI_PORT_I2C_ID, &cfg);
}

void ota_i2c_deinit(void)
{
	ci_port_init();
}

#define HANDSHAKE_HEAD_READ_CTL     0u
#define HANDSHAKE_HEAD_WRITE_CTL    1u
#define HANDSHAKE_HEAD_DATA_0       0xA4
#define HANDSHAKE_HEAD_DATA_1       0xA5
#define HANDSHAKE_HEAD_SIZE         2u
#define HANDSHAKE_WAIT_MAX          10u


u8 compare_arrays(const u8* arr1, const u8* arr2, size_t size)
{
	for (size_t i = 0; i < size; i++) {
		if (arr1[i] != arr2[i]) {
			return 1; // Arrays are not equal
		}
	}
	return 0;
}

/** Rx(master) <===================================> Tx(slave)
 * 1. master =========[A4] [A5] =====> slave
 * 2. master <========[A4] [A5] ====== slave
 */
u8 i2c_master_handshake(void)
{
	u8 err = 1u;
	u8 handshake[HANDSHAKE_HEAD_SIZE] = {0u};
	u8 recv_buf[HANDSHAKE_HEAD_SIZE] = {0u};

	handshake[0] = HANDSHAKE_HEAD_DATA_0;
	handshake[1] = HANDSHAKE_HEAD_DATA_1;

	for(u8 err_cnt = 0; (err_cnt < HANDSHAKE_WAIT_MAX) && (err == 1u); err_cnt++) {

	/* send handshake */
	i2c_master_write_wait(CI_PORT_I2C_ID, PARA_CI_I2C_ADDR, handshake, HANDSHAKE_HEAD_SIZE);

		ytool_delay(2); /* wait for slave to process handshake */
		/* wait for ack */
		if (i2c_master_read_wait(CI_PORT_I2C_ID, PARA_CI_I2C_ADDR, recv_buf, HANDSHAKE_HEAD_SIZE) == I2C_ERR_NONE) {
			if(compare_arrays(handshake, recv_buf, HANDSHAKE_HEAD_SIZE) == 0u) {
				err = 0u; // success
			}
		}
	}
	return err;
}

u8 i2c_slave_handshake(void)
{
	u8 err = 1u;
	u8 recv_size = 0u;
	u8 handshake[HANDSHAKE_HEAD_SIZE] = {0u};
	u8 recv_buf[HANDSHAKE_HEAD_SIZE] = {0u};

	handshake[0] = HANDSHAKE_HEAD_DATA_0;
	handshake[1] = HANDSHAKE_HEAD_DATA_1;

	for(u8 i = 0; (i < HANDSHAKE_WAIT_MAX) && (err == 1); i++) {
		i2c_slave_read_wait(CI_PORT_I2C_ID, recv_buf, HANDSHAKE_HEAD_SIZE, &recv_size);
		if(compare_arrays(handshake, recv_buf, HANDSHAKE_HEAD_SIZE) == 0u) { /* compare header  */
			i2c_slave_write_wait(CI_PORT_I2C_ID, recv_buf, HANDSHAKE_HEAD_SIZE);
			err = 0u;
		}
	}
	return err;
}


ATTR_RAM_SECTION u8 slave_i2c_send_bs(const u8 *buf, u16 size)
{
	u8 ret = 1u;
	if(0u == i2c_slave_handshake()) {
		ret = (u8)i2c_slave_write_wait(CI_PORT_I2C_ID, buf, size);
	}
	return ret;
}


ATTR_RAM_SECTION u8 slave_i2c_recv_bs(u8 *buf, u16 size)
{
	u8 ret = 0u;
	u8 recv_size = 0u;
	if(0u == i2c_slave_handshake()) {
		ret = (u8)i2c_slave_read_wait(CI_PORT_I2C_ID, buf, size, &recv_size);
	}
	return ret;
}


ATTR_RAM_SECTION u8 master_i2c_send_bs(const u8 *buf, u16 size)
{
	u8 ret = 0u;
	if(0u == i2c_master_handshake()) {
		ret = (u8)i2c_master_write_wait(CI_PORT_I2C_ID, PARA_CI_I2C_ADDR, buf, size);
	} else {
		ret = 10u;
	}
	return ret;
}

ATTR_RAM_SECTION u8 master_i2c_recv_bs(u8 *buf, u16 size)
{
	u8 ret = 0u;
	if(0u == i2c_master_handshake()) {
		i2c_master_read_wait(CI_PORT_I2C_ID, PARA_CI_I2C_ADDR, buf, size);
	} else {
		ret = 1u;
	}
	return ret;
}

status_code_t slave_data_if_send_timeout(u8* buffer, u16 length)
{
	u8 err = 0u;
	if (buffer == NULL || length == 0) {
		return STATUS_ERROR;
	}

	/* send start */
	err = slave_i2c_send_bs(buffer, 1);
	if(err == 0) {
		/* send Pktidx + data + CRC */
		err = slave_i2c_send_bs(++buffer, length - 1);
	}

	return (err == 0) ? STATUS_OK : STATUS_ERROR;
}

ATTR_RAM_SECTION status_code_t slave_data_if_recv_timeout(u8* buffer, u16 length, u32 timeout)
{
	u16 recv_len = 0;
	u8  recv_ch = 0;
	u32 delay_cnt = 0;
	u8 err = 1u;

#if defined(CFG_OS)
	timeout /= 2;
#endif

	while (err!= 0) {
		err = slave_i2c_recv_bs(buffer, length);
		if (0 == err) {
		} else {
			if (delay_cnt >= timeout) {
				return STATUS_TIMEOUT;
			}
			ytool_delay(1);
			delay_cnt++;
		}
	}

	return STATUS_OK;
}

/**
  * @brief  Transmit a byte to the HyperTerminal
  * @param  data The byte to be sent
  * @retval status_code_t STATUS_OK if OK
  */
status_code_t slave_data_if_send_byte(u8 data)
{
	slave_i2c_send_bs(&data, 1);
	return STATUS_OK;
}

status_code_t master_data_if_send_timeout(u8* buffer, u16 length)
{
	if (buffer == NULL || length == 0) {
		return STATUS_ERROR;
	}

	slave_i2c_send_bs(buffer, length);

	return STATUS_OK;
}

ATTR_RAM_SECTION status_code_t master_data_if_recv_timeout(u8* buffer, u16 length, u32 timeout)
{
	u16 recv_len = 0;
	u32  recv_ch = 0;
	u32 delay_cnt = 0;
	u8 err = 1u;

#if defined(CFG_OS)
	timeout /= 2;
#endif

	delay_us(200);

	while (err!= 0) {
		err = master_i2c_recv_bs(buffer, length);
		if (0 == err) {
		} else {
			if (delay_cnt >= timeout) {
				return STATUS_TIMEOUT;
			}
			ytool_delay(1);
			delay_cnt++;
		}
	}

	return STATUS_OK;
}

/**
  * @brief  Transmit a byte to the HyperTerminal
  * @param  data The byte to be sent
  * @retval status_code_t STATUS_OK if OK
  */
status_code_t master_data_if_send_byte(u8 data)
{
	u8 err = 0u;
	err = master_i2c_send_bs(&data, 1);
	return STATUS_OK;
}

void data_if_flush_recvd(void)
{
	u32 ch;

	while(0 == fifo_dequeue(&m_ci_ctxt.m_dld_ctxt.m_dld_fifo, &ch));
}

#endif /* (PARA_CI_PORT == 1) */
#endif /* !CFG_OTA */
