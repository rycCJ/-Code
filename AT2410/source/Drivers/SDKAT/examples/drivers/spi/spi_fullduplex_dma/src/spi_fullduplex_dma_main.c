/**
*******************************************************************************
* @file    spi_fullduplex_dma_main.c
* @author  Airtouch Software Team
* @brief   This sample code shows how to use SPI HAL API to transmit and
*          receive a data buffer with a communication process based on DMA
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
#include "hal_uart.h"
#include "hal_dualtimer.h"
#include "atlog.h"
#include "spi_fullduplex_dma_main.h"
#include "string.h"

/* Private Constants ---------------------------------------------------------*/

/**
 * @def BOARD_SPI_MASTER
 * @brief Define the board role is master. If commented, the board role is slave.
 */
#define BOARD_SPI_MASTER

/**
 * @def BUFFER_SIZE
 * @brief Define SPI TX && RX buffer size
 */
#define BUF_CNT                 (512)

/* Function Declarations -----------------------------------------------------*/
void  app_spi_mspinit_callback(spi_handle_t *hspi);
void  app_spi_txrx_cplt_callback(spi_handle_t *hspi);
void  app_spi_err_callback(spi_handle_t *hspi);

void  app_init_buffer_u8(u8 *txbuf, u8 *rxbuf, u32 len);
int32 app_cmp_buffer_u8(u8 *txbuf, u8 *rxbuf, u32 len);


/* Global Variables ----------------------------------------------------------*/

spi_handle_t spi_handle_dma;
dma_handle_t hdma_spitx;
dma_handle_t hdma_spirx;

unsigned long tx_buffer[BUF_CNT];
unsigned long rx_buffer[BUF_CNT];
static u8 app_spi_txrx_flag = 0;
static u8 app_spi_err_flag = 0;
static u32 app_pass_cnt = 0;

/*---------------------------------  MAIN  -----------------------------------*/
int main(void)
{
	hal_status_t hal_status;
    int i = 0;

    clock_init();
	clk_mcu_set(CLK_SRC_PLL, 104000000U);
	hal_dualtimer_init();

	uart_cfg_t uart_cfg;
	uart_cfg.baud_rate = UART_BAUD_RATE_921600;
	uart_cfg.parity = UART_PARITY_DISABLE;
	uart_cfg.stop_bits = UART_STOP_BITS_1;
	uart_cfg.data_width = UART_DATA_WIDTH_8BIT;
	uart_cfg.fifo_cfg.fifo_en = 1U;
	(void)hal_uart_init(UART_ID_0, &uart_cfg);
	set_log_level(LOG_PRT_LEV_INFO);

	logi("\r\n");
    #if defined(BOARD_SPI_MASTER)
    logi("#     #                                  \r\n");
    logi("##   ##   ##    ####  ##### ###### ##### \r\n");
    logi("# # # #  #  #  #        #   #      #    #\r\n");
    logi("#  #  # #    #  ####    #   #####  #    #\r\n");
    logi("#     # ######      #   #   #      ##### \r\n");
    logi("#     # #    # #    #   #   #      #   # \r\n");
    logi("#     # #    #  ####    #   ###### #    #\r\n");
    logi("                                         \r\n");
    #else
    logi(" #####                              \r\n");
    logi("#     # #        ##   #    # ###### \r\n");
    logi("#       #       #  #  #    # #      \r\n");
    logi(" #####  #      #    # #    # #####  \r\n");
    logi("      # #      ###### #    # #      \r\n");
    logi("#     # #      #    #  #  #  #      \r\n");
    logi(" #####  ###### #    #   ##   ###### \r\n");
    logi("                                    \r\n");
    #endif
	logi("Build: %s %s\r\n", __DATE__, __TIME__);


	/* SPI handle init */
	spi_handle_dma.instance = SPI0;
	spi_handle_dma.init.dfs = SPI_DFS_8_BIT;
	spi_handle_dma.init.baudrate = 26 * 1000000UL; /* SPI baud */
	spi_handle_dma.init.clk_pol = SPI_CLK_POL_HIGH;
    
    #if defined(BOARD_SPI_MASTER)
    spi_handle_dma.init.mode = SPI_MODE_MASTER;
	spi_handle_dma.init.tmod = SPI_TMOD_TX_RX;
	spi_handle_dma.init.clk_pha = SPI_CLK_PHA_2EDGE;
    #else
    spi_handle_dma.init.mode = SPI_MODE_SLAVE;
	spi_handle_dma.init.tmod = SPI_TMOD_TX_ONLY;
    spi_handle_dma.init.clk_pha = SPI_CLK_PHA_1EDGE;
    #endif
    
	spi_handle_dma.init.frame_protocol = SPI_FRAME_PROTOCOL_MOTOROLA_SPI;
	spi_handle_dma.init.spi_frf = SPI_FRF_STANDARD;	
    spi_handle_dma.msp_init_callback = app_spi_mspinit_callback;

	hal_status = hal_spi_init(&spi_handle_dma);
	if (HAL_OK != hal_status) {
		loge("Error: hal_spi_init, status = %u\r\n", hal_status);
		while (1);
	}

	/* Register SPI callback */
    spi_handle_dma.tx_cplt_callback = app_spi_txrx_cplt_callback;
    spi_handle_dma.txrx_cplt_callback = app_spi_txrx_cplt_callback;
    spi_handle_dma.error_callback = app_spi_err_callback;
    
    for (i = 0; i < (sizeof(tx_buffer) / sizeof(tx_buffer[0])); i++) {
        tx_buffer[i] = i;
    }

	while (1) {
		app_spi_txrx_flag = 0;
		app_spi_err_flag = 0;

		/* start communication  */
        if (spi_handle_dma.init.tmod == SPI_TMOD_TX_ONLY) {
            hal_status = hal_spi_transmit_dma(&spi_handle_dma, (uint8 *)tx_buffer, sizeof(tx_buffer));
        } else if (spi_handle_dma.init.tmod == SPI_TMOD_TX_RX) {
            hal_status = hal_spi_transmit_receive_dma(&spi_handle_dma, (uint8 *)tx_buffer, (uint8 *)rx_buffer, sizeof(tx_buffer));
        }
		if (HAL_OK != hal_status) {
			loge("Error: hal_spi_init, status = %u\r\n", hal_status);
			delay_ms(100);
		}
        
        if (spi_handle_dma.init.tmod == SPI_TMOD_TX_ONLY) {
            continue;
        }
        
		while ((app_spi_txrx_flag == 0) && (app_spi_err_flag == 0));/* Wait TxRx complete or Error */
		if (0 != memcmp((u8 *)tx_buffer, (u8 *)rx_buffer, sizeof(tx_buffer))) {/* compare TX && RX buffer */
			loge("Error: app_cmp_buffer_u8\r\n");
			delay_ms(100);
		}
	}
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

    #if 0 /* 1 for using PA0/PA1 as SPI MOSI/MISO */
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

    sys_clk_enable_dma();/* Enable DMA clock */
    if (hspi->init.tmod != SPI_TMOD_TX_ONLY) { /* SPI Rx DMA */
        hal_dma_init_struct_init(&hdma_spirx.init);
        hdma_spirx.instance                     = DMA1;
        hdma_spirx.init.channel                 = DMA_CHANNEL_3;
        hdma_spirx.init.transfer_type           = DMA_TRANSFER_TYPE_ROW1;
        hdma_spirx.init.config.channel_priority = DMA_CHAN_PRIORITY_0;
        hdma_spirx.init.control.tt_fc           = DMA_TT_P2M_FC_DMA;

        hdma_spirx.init.control.src_tr_width = DMA_TR_WIDTH_8_BITS;
        hdma_spirx.init.control.dst_tr_width = DMA_TR_WIDTH_8_BITS;

        hdma_spirx.init.control.src_addr_inc = DMA_ADDR_NO_CHANGE;
        hdma_spirx.init.control.dst_addr_inc = DMA_ADDR_INCREMENT;

        hdma_spirx.init.control.src_burst_size = DMA_BURST_SIZE_1_ITEMS;
        hdma_spirx.init.control.dst_burst_size = DMA_BURST_SIZE_1_ITEMS;

        hdma_spirx.init.config.src_handshake_type      = DMA_HANDSHAKE_TYPE_HARDWARE;
        hdma_spirx.init.config.src_handshake_interface = DMA_HANDSHAKE_IF_SPI0_RX;
        
        if (hal_dma_init(&hdma_spirx) != HAL_OK) {
            logi("Error: failed to init DMA for SPI RX !!!\r\n");
            while(1);
        }
        __HAL_LINKDMA(hspi, hdmarx, hdma_spirx);
    }

    if (hspi->init.tmod != SPI_TMOD_RX_ONLY) { /* SPI Tx DMA */
        hal_dma_init_struct_init(&hdma_spitx.init);
        hdma_spitx.instance                     = DMA1;
        hdma_spitx.init.channel                 = DMA_CHANNEL_0;
        hdma_spitx.init.transfer_type           = DMA_TRANSFER_TYPE_ROW1;
        hdma_spitx.init.config.channel_priority = DMA_CHAN_PRIORITY_0;
        hdma_spitx.init.control.tt_fc           = DMA_TT_M2P_FC_DMA;

        hdma_spitx.init.control.src_tr_width = DMA_TR_WIDTH_8_BITS;
        hdma_spitx.init.control.dst_tr_width = DMA_TR_WIDTH_8_BITS;

        hdma_spitx.init.control.src_addr_inc = DMA_ADDR_INCREMENT;
        hdma_spitx.init.control.dst_addr_inc = DMA_ADDR_NO_CHANGE;

        hdma_spitx.init.control.src_burst_size = DMA_BURST_SIZE_1_ITEMS;
        hdma_spitx.init.control.dst_burst_size = DMA_BURST_SIZE_1_ITEMS;

        hdma_spitx.init.config.dst_handshake_type      = DMA_HANDSHAKE_TYPE_HARDWARE;
        hdma_spitx.init.config.dst_handshake_interface = DMA_HANDSHAKE_IF_SPI0_TX;
        
        if (hal_dma_init(&hdma_spitx) != HAL_OK) {
            logi("Error: failed to init DMA for SPI TX !!!\r\n");
            while(1);
        }
        __HAL_LINKDMA(hspi, hdmatx, hdma_spitx);
    }

	// NVIC: DMA, SPI0
	NVIC_EnableIRQ(DMA_IRQn);
	NVIC_EnableIRQ(SPI0_IRQn);
}

void  app_spi_txrx_cplt_callback(spi_handle_t *hspi)
{
	if (hspi == &spi_handle_dma) {
		app_spi_txrx_flag = 1;
	}
}

void  app_spi_err_callback(spi_handle_t *hspi)
{
	if (hspi == &spi_handle_dma) {
		app_spi_err_flag = 1;
	}
}