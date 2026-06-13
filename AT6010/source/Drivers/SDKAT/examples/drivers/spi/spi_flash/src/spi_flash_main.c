#include "at6010.h"
#include "at_common.h"
#include "atlog.h"
#include "clock.h"
#include "hal_spi.h"
#include "hal_spi_flash.h"
#include "hal_uart.h"
#include "p25q21h.h"
#include <stdio.h>
#include "gpio.h"
#include "cache_drv.h"
#include "hal_dualtimer.h"

/* Macro Definition --------------------------------------------------------*/
#define LENGTH     256
#define FLASH_ADDR 0x000400

#define STAD_MODE  1U
#define DUAL_MODE  2U
#define QUAD_MODE  3U

#define MODE_SEL   QUAD_MODE /* Check the chip manual to see if this mode is supported */

/* Global Variables --------------------------------------------------------*/

/* Private Variables -------------------------------------------------------*/
static u8 rx_buf[10]            = {0};
static u8 send_buf[LENGTH + 10] = {0};
static u8 recv_buf[LENGTH + 10] = {0};

static spi_handle_t m_spi_handle;

/* Private Function Definition ---------------------------------------------*/
static void spi_pin_init(void)
{
	gpio_cfg_t gpio_cfg = {0};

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

	/* SPI MOSI pin */
	gpio_cfg.af = GPIO_MCU2_AF0_SPI_IO0;
	gpio_init(GPIO_MCU_2, &gpio_cfg);

	/* SPI MISO pin */
	gpio_cfg.af = GPIO_MCU3_AF0_SPI_IO1;
	gpio_init(GPIO_MCU_3, &gpio_cfg);
}

static void spi_cfg_init(void)
{
	m_spi_handle.init.mode           = SPI_MODE_MASTER;
	m_spi_handle.instance            = SPI0;
	m_spi_handle.init.tmod           = SPI_TMOD_TX_RX;
	m_spi_handle.init.dfs            = SPI_DFS_8_BIT;
	m_spi_handle.init.baudrate       = 4 * 1000000;
	m_spi_handle.init.clk_pol        = SPI_CLK_POL_HIGH;
	m_spi_handle.init.clk_pha        = SPI_CLK_PHA_2EDGE;
	m_spi_handle.init.inst_length    = SPI_DUAL_QUAD_INST_LEN_8_BIT;
	m_spi_handle.init.addr_length    = SPI_DUAL_QUAD_ADDR_LEN_24_BIT;
	m_spi_handle.init.frame_protocol = SPI_FRAME_PROTOCOL_MOTOROLA_SPI;
	m_spi_handle.init.spi_frf        = SPI_FRF_STANDARD;
}

static void uart_cfg_init(void)
{
	uart_cfg_t uart_cfg;
	uart_cfg.baud_rate        = UART_BAUD_RATE_921600;
	uart_cfg.parity           = UART_PARITY_DISABLE;
	uart_cfg.stop_bits        = UART_STOP_BITS_1;
	uart_cfg.data_width       = UART_DATA_WIDTH_8BIT;
	uart_cfg.fifo_cfg.fifo_en = 1U;
	(void)hal_uart_init(UART_ID_0, &uart_cfg);
	set_log_level(LOG_PRT_LEV_INFO);
}

/* Main Entry ----------------------------------------------------------------*/
int main(void)
{
	clock_init();
	clk_mcu_set(CLK_SRC_PLL, 80000000U);
	hal_dualtimer_init();

	/* UART init */
	uart_cfg_init();

	/* SPI init */
	spi_pin_init();
	spi_cfg_init();
	hal_spi_flash_init(&m_spi_handle);

	logi("----------  spi flash run  ----------\r\n");
	/* 1. Get Flash ID */
	P25Q21H_read_id(m_spi_handle.instance, rx_buf);
	for (u8 i = 0; i < 3; i++) {
		printf("%x ", rx_buf[i]);
	}
	printf("\r\n");

	/* 2. Write LENGTH bytes to flash FLASH_ADDR */
	/* 2.1 Prepare data */
	for (u16 i = 0; i < LENGTH; i++) {
		send_buf[i] = i;
	}
	/* 2.2 Erase flash */
	P25Q21H_write_enable(m_spi_handle.instance, rx_buf);
	P25Q21H_erase_4k(m_spi_handle.instance, FLASH_ADDR, rx_buf);
	while (!P25Q21H_is_free(m_spi_handle.instance)) {
		hal_dualtimer_delay_ms(2);
	}
	/* 2.3 Write data */
	P25Q21H_write_enable(m_spi_handle.instance, rx_buf);
#if (MODE_SEL == STAD_MODE)
	P25Q21H_write_data(m_spi_handle.instance, FLASH_ADDR, send_buf, LENGTH);
#elif (MODE_SEL == DUAL_MODE)
	P25Q21H_dual_write_data(m_spi_handle.instance, FLASH_ADDR, send_buf, LENGTH);
#else
	/* NOTE: QE is a non-volatile read-write bit and only needs to be executed once */
//	P25Q21H_enable_quad_mode(m_spi_handle.instance, 1);
//	hal_dualtimer_delay_ms(20);
//	P25Q21H_write_enable(m_spi_handle.instance, rx_buf);
	P25Q21H_quad_write_data(m_spi_handle.instance, FLASH_ADDR, send_buf, LENGTH);
#endif
	/* Wait P25Q21H free, please refer to the chip data manual for the specific time */
	hal_dualtimer_delay_ms(8);

	/* 3. Read and print data */
	/* 3.1 read data */
#if (MODE_SEL == STAD_MODE)
	P25Q21H_read_data(m_spi_handle.instance, FLASH_ADDR, recv_buf, LENGTH);
#elif (MODE_SEL == DUAL_MODE)
	P25Q21H_dual_read_data(m_spi_handle.instance, FLASH_ADDR, recv_buf, LENGTH);
#else
	P25Q21H_quad_read_data(m_spi_handle.instance, FLASH_ADDR, recv_buf, LENGTH);
#endif
	/* 3.2 print data */
	for (u16 i = 0; i < LENGTH; i++) {
		printf("%x ", recv_buf[i]);
	}

	printf("\r\n---------------------------  END  -------------------------\r\n");
	for (;;) { }
}
