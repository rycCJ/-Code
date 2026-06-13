
#include "clock.h"
#include "hal_uart.h"

#define UART_PORT               UART_ID_0
#define UART_BAUDRATE           UART_BAUD_RATE_921600

static const u8 info[] = "\r\n*** example code: uart interrupt. ***\r\n";

static void uart_rx_hdl(void)
{
	u8 byte;

	byte = uart_recv_byte(UART_PORT);
	(void)uart_send_byte(UART_PORT, byte);
}

s32 main(void)
{
	uart_cfg_t cfg;

	clock_init();

	cfg.data_width = UART_DATA_WIDTH_8BIT;
	cfg.parity = UART_PARITY_DISABLE;
	cfg.stop_bits = UART_STOP_BITS_1;
	cfg.baud_rate = UART_BAUDRATE;
	cfg.fifo_cfg.fifo_en = 1U; /* default enable */
	cfg.irq_enable = 1U;
	(void)hal_uart_init(UART_PORT, &cfg);

	uart_send_str(UART_PORT, (u8 *)info);

	uart_set_hdl(UART_PORT, UART_RX_INTR, uart_rx_hdl);
	uart_irq_enable(UART_PORT, UART_RX_INTR);

	for (;;) {}
}
