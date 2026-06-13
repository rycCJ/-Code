
#include "uart.h"
#include "clock.h"
#include "hal_uart.h"
#include "at2410.h"

#define UART_SAMPLE             UART_ID_0

static volatile u8 rx_idle_flag;

static void uart_rx_idle_hdl(void)
{
	rx_idle_flag = 1U;
	uart_irq_disable(UART_SAMPLE, UART_RX_IDLE_INTR);
}

int main(void)
{
	uart_cfg_t cfg;
	u8 recv_byte;

	u8 info[] = "\r\n*** example code: uart rx idle. ***\r\n";

	clock_init();

	cfg.baud_rate = UART_BAUD_RATE_921600;
	cfg.parity = UART_PARITY_DISABLE;
	cfg.stop_bits = UART_STOP_BITS_1;
	cfg.data_width = UART_DATA_WIDTH_8BIT;
	cfg.fifo_cfg.fifo_en = 1U;
	cfg.fifo_cfg.rx_fifo_level = UART_RX_FIFO_FULL_2;

	cfg.irq_enable = 1U;

	(void)hal_uart_init(UART_SAMPLE, &cfg);

	uart_send_str(UART_SAMPLE, info);

	uart_set_hdl(UART_SAMPLE, UART_RX_IDLE_INTR, uart_rx_idle_hdl);

	uart_irq_enable(UART_SAMPLE, UART_RX_IDLE_INTR);


	for (;;) {
		while (rx_idle_flag == 0U) {}

		rx_idle_flag = 0U;
		while (0U == uart_get_status(UART_SAMPLE, UART_RX_BUF_EMPTY)) {
			recv_byte = uart_recv_byte(UART_SAMPLE);
			(void)uart_send_byte(UART_SAMPLE, recv_byte);
		}
		uart_irq_enable(UART_SAMPLE, UART_RX_IDLE_INTR);
	}
}
