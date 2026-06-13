#include "spi_fullduplex_dma_main.h"

void SPI0_Handler(void);
void DMA_Handler(void);

void SPI0_Handler(void)
{
	hal_spi_irq_handler(&spi_handle_dma);
}


void DMA_Handler(void)
{
	//hal_dma_irq_handler(&hdma_spirx);
	//hal_dma_irq_handler(&hdma_spitx);

    if (spi_handle_dma.init.tmod != SPI_TMOD_TX_ONLY) {
        hal_dma_irq_handler(&hdma_spirx);
    }
    
    if (spi_handle_dma.init.tmod != SPI_TMOD_RX_ONLY) {
        hal_dma_irq_handler(&hdma_spitx);
    }
}
