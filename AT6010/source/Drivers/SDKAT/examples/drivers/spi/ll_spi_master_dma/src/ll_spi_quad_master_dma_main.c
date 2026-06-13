#include "at6010.h"
#include "atlog.h"
#include "clock.h"
#include "dma.h"
#include "gpio.h"
#include "hal_uart.h"
#include "spi.h"
#include <stdio.h>

/* Global Variables ----------------------------------------------------------*/
u8 dma_ch = LL_DMA_CHANNEL_0;
u8 buf[512];

/* Private Variables ---------------------------------------------------------*/


/* Private Function Declarations ---------------------------------------------*/



/* Main Entry ----------------------------------------------------------------*/
int main(void)
{
	clock_init();
	clk_mcu_set(CLK_SRC_PLL, 80000000U);

	sys_clk_disable_dma();
	sys_clk_enable_dma();
	sys_clk_disable_spi0();
	sys_clk_enable_spi0();
	sys_clk_enable_gpio();

	uart_cfg_t uart_cfg;
	uart_cfg.baud_rate = UART_BAUD_RATE_921600;
	uart_cfg.parity = UART_PARITY_DISABLE;
	uart_cfg.stop_bits = UART_STOP_BITS_1;
	uart_cfg.data_width = UART_DATA_WIDTH_8BIT;
	uart_cfg.fifo_cfg.fifo_en = 1U;
	(void)hal_uart_init(UART_ID_0, &uart_cfg);

	printf("***** example: ll spi quad master dma *****\r\n");
	/****************************  demo  **************************************/

	for (u32 i = 0; i < 512; i++) {
		buf[i] = i;
	}

	gpio_cfg_t gpio_cfg;
	gpio_cfg.mode = GPIO_MODE_AF;
	gpio_cfg.pull = GPIO_PULL_NONE;
	gpio_cfg.af = GPIO_AON5_AF1_SPI_IO2;
	gpio_init(GPIO_AON_5, &gpio_cfg);
	gpio_cfg.af = GPIO_AON6_AF1_SPI_IO3;
	gpio_init(GPIO_AON_6, &gpio_cfg);

	gpio_cfg.mode = GPIO_MODE_INPUT;
	gpio_cfg.pull = GPIO_PULL_DOWN;
	gpio_init(GPIO_MCU_4, &gpio_cfg);
	gpio_init(GPIO_MCU_5, &gpio_cfg);

	spi_set_slave_select_toggle_enable(SPI0, LL_SPI_SLAVE_SELECT_TGL_DISABLE);
	spi_set_data_frame_size(SPI0, LL_SPI_DFS_8_BITS);
	spi_set_transfer_mode(SPI0, LL_SPI_TMODE_TX_ONLY);
	spi_set_clock_phase(SPI0, LL_SPI_CLK_PHASE_FIRST_EDGE);
	spi_set_clock_polarity(SPI0, LL_SPI_CLK_POLARITY_LOW);
	spi_set_frame_protocol(SPI0, LL_SPI_FRAME_PROTOCOL_MOTOROLA_SPI);
	spi_set_work_mode(SPI0, LL_SPI_WORK_MODE_MASTER);
	spi_set_sckdiv(SPI0, 40);

	spi_tx_dma_enable(SPI0, 1);
	spi_rx_dma_enable(SPI0, 1);
	spi_set_tx_dma_data_lvl(SPI0, 8);
	spi_set_rx_dma_data_lvl(SPI0, 8);

	spi_set_spi_frame_format(SPI0, LL_SPI_SPI_FRAME_FORMAT_QUAD);
	spi_set_trans_type(SPI0, LL_SPI_INST_FRF_ADDR_FRF);
	spi_set_wait_cycles(SPI0, 0);
	spi_set_instruction_length_bits(SPI0, LL_SPI_INSTRUCTION_LEN_0_BITS);
	spi_set_addr_length(SPI0, LL_SPI_ADDR_LEN_0_BITS);

	spi_enable(SPI0);
	spi_enable_slave(SPI0);

	dma_set_src_addr(DMA1, dma_ch, (u32)buf);
	dma_set_src_tr_width(DMA1, dma_ch, LL_DMA_TR_WIDTH_8_BITS);
	dma_set_src_addr_inc(DMA1, dma_ch, LL_DMA_ADDR_INCREMENT);
	dma_set_src_burst_length(DMA1, dma_ch, LL_DMA_BURST_8_ITEMS);

	dma_set_dst_addr(DMA1, dma_ch, spi_get_dr_addr(SPI0));
	dma_set_dst_tr_width(DMA1, dma_ch, LL_DMA_TR_WIDTH_8_BITS);
	dma_set_dst_addr_inc(DMA1, dma_ch, LL_DMA_ADDR_NO_CHANGE);
	dma_set_dst_burst_length(DMA1, dma_ch, LL_DMA_BURST_8_ITEMS);
	dma_set_dst_handshake_type(DMA1, dma_ch, LL_DMA_HANDSHAKE_TYPE_HARDWARE);
	dma_set_dst_handshake_if(DMA1, dma_ch, LL_DMA_HANDSHAKE_IF_SPI0_TX);

	dma_set_flowctrl(DMA1, dma_ch, LL_DMA_TT_M2P_FC_DMA);
	dma_set_block_transfer_size(DMA1, dma_ch, 512);

	dma_enable_global(DMA1);
	dma_enable_channel(DMA1, dma_ch);

	printf("wait dma done...........\r\n");

	while (0U != dma_is_active_channel(DMA1, dma_ch)) {}

	printf("---------------------------  END  -------------------------\r\n");
	for (;;) {}
}
