#include "spi_recv_unknown_length_main.h"

extern u8 tx_idx, rx_idx;
extern u8 tx_buf[], rx_buf[];

extern void handler_cb(void);

void SPI0_Handler(void)
{
	if (spi_is_active_it(SPI0, LL_SPI_IT_RX_FIFO_FULL)) {
		while (spi_get_status_rx_fifo_not_empty(SPI0)) {
			rx_buf[rx_idx++] = spi_read_data(SPI0);
		}

		handler_cb();
	}

}