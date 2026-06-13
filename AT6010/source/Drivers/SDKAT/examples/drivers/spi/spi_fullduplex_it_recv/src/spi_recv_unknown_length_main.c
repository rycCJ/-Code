/**
 *******************************************************************************
 * @file    spi_fullduplex_it_main.c
 * @author  Airtouch Software Team
 * @brief   This sample code shows how to use SPI HAL API to transmit and
 *          receive a data buffer with a communication process based on Interrupt
 *          transfer.
 *          The communication is done using 2 boards.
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

/* Includes ------------------------------------------------------------------*/

#include "clock.h"
#include "gpio.h"
#include "hal_spi.h"
#include "hal_uart.h"
#include "hal_dualtimer.h"
#include "spi_recv_unknown_length_main.h"

#include "spi.h"
#include "timer.h"
#include "hal_timer.h"
#include "string.h"

/* Private Constants ---------------------------------------------------------*/

/**
 * @def BOARD_SPI_MASTER
 * @brief Define the board role as master. If commented, the board role is slave.
 */

/**
 * @def BUFFER_SIZE
 * @brief Define SPI TX && RX buffer size
 */
#define BUFFER_SIZE                 (64)

/* Function Declarations -----------------------------------------------------*/

void  app_spi_mspinit_callback(spi_handle_t *hspi);

/* Global Variables ----------------------------------------------------------*/

spi_handle_t spi_handle_it;

u8 tx_idx, rx_idx;
u8 tx_buf[BUFFER_SIZE], rx_buf[BUFFER_SIZE];

void handler_cb(void)
{
	printf("send: ");
	for (u8 i = 0; i < tx_idx; i++) {
		printf("%x ", tx_buf[i]);
	}
	printf("\r\n");

	printf("recv: ");
	for (u8 i = 0; i < rx_idx; i++) {
		printf("%x ", rx_buf[i]);
		tx_buf[i] = rx_buf[i];
	}
	printf("\r\n");

	memset(&tx_buf[rx_idx], 0xff, (BUFFER_SIZE - rx_idx));

	if (spi_get_tx_fifo_level(SPI0) != 0) {
		spi_disable(SPI0);
		delay_ms(1);
		spi_enable(SPI0);
	}

	for (u8 i = 0; i < BUFFER_SIZE; i++) {
		spi_write_data(SPI0, tx_buf[i]);
	}

	rx_idx = 0;
	tx_idx = 0;
}

/*---------------------------------  MAIN  -----------------------------------*/

int main(void)
{
	hal_status_t hal_status;

	clock_init();
	clk_mcu_set(CLK_SRC_PLL, 80000000U);
	hal_dualtimer_init();

	uart_cfg_t uart_cfg;
	uart_cfg.baud_rate = UART_BAUD_RATE_921600;
	uart_cfg.parity = UART_PARITY_DISABLE;
	uart_cfg.stop_bits = UART_STOP_BITS_1;
	uart_cfg.data_width = UART_DATA_WIDTH_8BIT;
	uart_cfg.fifo_cfg.fifo_en = 1U;
	(void)hal_uart_init(UART_ID_0, &uart_cfg);

	printf("\r\n");

	printf(" #####                              \r\n");
	printf("#     # #        ##   #    # ###### \r\n");
	printf("#       #       #  #  #    # #      \r\n");
	printf(" #####  #      #    # #    # #####  \r\n");
	printf("      # #      ###### #    # #      \r\n");
	printf("#     # #      #    #  #  #  #      \r\n");
	printf(" #####  ###### #    #   ##   ###### \r\n");
	printf("                                    \r\n");

	printf("Build: %s %s\r\n", __DATE__, __TIME__);

	/* SPI handle init */
#if defined(BOARD_SPI_MASTER)
	spi_handle_it.init.mode = SPI_MODE_MASTER;
#else
	spi_handle_it.init.mode = SPI_MODE_SLAVE;
#endif

	spi_handle_it.instance = SPI0;
	spi_handle_it.init.tmod = SPI_TMOD_TX_RX;
	spi_handle_it.init.dfs = SPI_DFS_8_BIT;
	spi_handle_it.init.baudrate = 1 * 100000;
	spi_handle_it.init.clk_pol = SPI_CLK_POL_HIGH;
	spi_handle_it.init.clk_pha = SPI_CLK_PHA_1EDGE;
	spi_handle_it.init.frame_protocol = SPI_FRAME_PROTOCOL_MOTOROLA_SPI;
	spi_handle_it.init.spi_frf = SPI_FRF_STANDARD;
	spi_handle_it.init.sste = 0;

	hal_status = hal_spi_register_callback(&spi_handle_it, HAL_SPI_MSPINIT_CB_ID, app_spi_mspinit_callback);
	if (HAL_OK != hal_status) {
		printf("Error: hal_spi_register_callback, status = %u\r\n", hal_status);
		while (1);
	}

	hal_status = hal_spi_init(&spi_handle_it);
	if (HAL_OK != hal_status) {
		printf("Error: hal_spi_init, status = %u\r\n", hal_status);
		while (1);
	}

	spi_enable(SPI0);

	memset(tx_buf, 0xff, BUFFER_SIZE);

	/* write_to_fifo */
	for (u8 i = 0; i < BUFFER_SIZE; i++) {
		spi_write_data(SPI0, tx_buf[i]);
	}

	spi_enable_it_rx_fifo_full(SPI0);

	for (;;) {}
}

/* Function Implementations --------------------------------------------------*/

void app_spi_mspinit_callback(spi_handle_t *hspi)
{
	gpio_cfg_t gpio_cfg = { 0 };

	/* SPI clock init */
	sys_clk_enable_spi0();

	/* GPIO init */
	sys_clk_enable_gpio();

	gpio_cfg.mode = GPIO_MODE_AF;
	gpio_cfg.pull = GPIO_PULL_UP;

	/* SPI clock pin */
	gpio_cfg.af = GPIO_MCU0_AF0_SPI_CLK;
	gpio_init(GPIO_MCU_0, &gpio_cfg);

	/* SPI cs pin */
	gpio_cfg.af = GPIO_MCU1_AF0_SPI_CSN;
	gpio_init(GPIO_MCU_1, &gpio_cfg);

#ifdef BOARD_SPI_MASTER
	/* SPI MOSI pin */
	gpio_cfg.af = GPIO_AON0_AF1_SPI_IO0; /* MOSI -- GPIO_AON_0 */
	gpio_init(GPIO_AON_0, &gpio_cfg);

	/* SPI MISO pin */
	gpio_cfg.af = GPIO_AON1_AF1_SPI_IO1; /* MISO -- GPIO_AON_1 */
	gpio_init(GPIO_AON_1, &gpio_cfg);

	/* NOTE: force GPIO_MCU_2/3 --> GPIO or other alter functions. */
	gpio_cfg.mode = GPIO_MODE_OUTPUT;
	gpio_init(GPIO_MCU_2, &gpio_cfg);
	gpio_init(GPIO_MCU_3, &gpio_cfg);
#else
	/* SPI MOSI pin */
	gpio_cfg.af = GPIO_MCU2_AF0_SPI_IO0; /* MOSI -- GPIO_MCU_2 */
	gpio_init(GPIO_MCU_2, &gpio_cfg);

	/* SPI MISO pin */
	gpio_cfg.af = GPIO_MCU3_AF0_SPI_IO1; /* MISO -- GPIO_MCU_3 */
	gpio_init(GPIO_MCU_3, &gpio_cfg);
#endif

	// NOTE: enable SPI0 IRQ
	NVIC_EnableIRQ(SPI0_IRQn);

	printf("after enable SPI0_IRQn\r\n");
}
