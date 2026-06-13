
#include <stdio.h>
#include "clock.h"
#include "hal_uart.h"
#include "at2410.h"

#define UART_SAMPLE   UART_ID_0
#define UART_BAUDRATE UART_BAUD_RATE_921600

static u32 rx_cnt, tx_cnt;
static u8 buf[256];

static void uart_tx_hdl(void)
{
	(void)printf("received %u byte.\r\n", rx_cnt);
	while ((0U == uart_get_status(UART_SAMPLE, UART_TX_BUF_FULL)) && (tx_cnt < rx_cnt)) {
		(void)uart_send_byte(UART_SAMPLE, buf[tx_cnt]);
		tx_cnt++;
	}
	if (tx_cnt >= rx_cnt) {
		(void)printf("\r\ntransmitted %u byte.\r\n", tx_cnt);
		tx_cnt = 0U;
		rx_cnt = 0U;
		uart_irq_disable(UART_SAMPLE, UART_TX_EMPTY_INTR);
		NVIC_ClearPendingIRQ(UART0_IRQn);
	}
}

static void uart_rx_hdl(void)
{
	while (0U == uart_get_status(UART_SAMPLE, UART_RX_BUF_EMPTY)) {
		buf[rx_cnt] = uart_recv_byte(UART_SAMPLE);
		rx_cnt++;
	}
	uart_irq_enable(UART_SAMPLE, UART_TX_EMPTY_INTR);
}

s32 main(void)
{
	uart_cfg_t uart_cfg;

	u8 info[] = "\r\n*** example code: uart fifo. ***\r\n";

	clock_init();

	uart_cfg.baud_rate = UART_BAUD_RATE_921600;
	uart_cfg.parity = UART_PARITY_DISABLE;
	uart_cfg.stop_bits = UART_STOP_BITS_1;
	uart_cfg.data_width = UART_DATA_WIDTH_8BIT;

	uart_cfg.fifo_cfg.rx_fifo_level = UART_RX_FIFO_CHAR_1;
	uart_cfg.fifo_cfg.tx_fifo_level = UART_TX_FIFO_EMPTY;
	uart_cfg.fifo_cfg.fifo_en = 1U;

	uart_cfg.irq_enable = 1U;

	(void)hal_uart_init(UART_SAMPLE, &uart_cfg);

	uart_send_str(UART_SAMPLE, info);

	uart_set_hdl(UART_SAMPLE, UART_RX_INTR, uart_rx_hdl);
	uart_set_hdl(UART_SAMPLE, UART_TX_EMPTY_INTR, uart_tx_hdl);
	uart_irq_enable(UART_SAMPLE, UART_RX_INTR);

	for (;;) {}
}
