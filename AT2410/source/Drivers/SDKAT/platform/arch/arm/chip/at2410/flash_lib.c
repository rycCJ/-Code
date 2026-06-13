/*************************************************************************
 @Author: Sissy Tan
 @Created Time : Wed Jul 12 20:22:32 2023
 @File Name: flash_lib.c
 @Description:
 ************************************************************************/

#include <stdio.h>
#include "uart_stdout.h"

#include "globals_macro.h"

#include "spiflash_top.h"

void flash_write_enable ()
{
    unsigned int      data;
    unsigned int      busy;

    printf("flash : tx_cmd = WERN\n");
    hwp_spiflash_top->tx_cmd_addr = TX_CMD_ADDR_CMD(0x06);

    busy = 1;
    while (busy) {
        data = hwp_spiflash_top->spiflash_top_status;
        busy = data & SPIFLASH_TOP_STATUS_BUSY_MSK;
        printf("status : 0x%x, busy : 0x%d\n", data, busy);
    }
}

void flase_erase(unsigned int addr)
{
	unsigned int data;
	unsigned int busy;
	unsigned int wel;
	unsigned int wip;

	//***************************************
	//*** WERN
	//***************************************
	printf("flash : tx_cmd = WERN\r\n");
	hwp_spiflash_top->tx_cmd_addr = TX_CMD_ADDR_CMD(0x06);

	busy = 1;
	while (busy) {
		data = hwp_spiflash_top->spiflash_top_status;
		busy = data & SPIFLASH_TOP_STATUS_BUSY_MSK;
		printf("status : 0x%x, busy : 0x%d\r\n", data, busy);
	}

	wel = 0;
	while (wel==0) {
		printf("flash : read flash status register\r\n");
		hwp_spiflash_top->tx_cmd_addr = TX_CMD_ADDR_CMD(0x05);

		busy = 1;
		while (busy) {
			data = hwp_spiflash_top->spiflash_top_status;
			busy = data & SPIFLASH_TOP_STATUS_BUSY_MSK;
			printf("status : 0x%x, busy : 0x%d\r\n", data, busy);
		}

		data = hwp_spiflash_top->rx_fifo_data;
		wel = data & 0x2;
		printf("status : 0x%x, wel : 0x%d\r\n", data, wel);
	}

    //***************************************
    //*** Erase
    //***************************************
	printf("\nflash : tx_cmd = ERASE\r\n");
	hwp_spiflash_top->tx_cmd_addr = TX_CMD_ADDR_CMD(0x20) |
										TX_CMD_ADDR_ADDR(addr) ;

	busy = 1;
	while (busy) {
	    data = hwp_spiflash_top->spiflash_top_status;
	    busy = data & SPIFLASH_TOP_STATUS_BUSY_MSK;
	    printf("status : 0x%x, busy : 0x%d\r\n", data, busy);
	}

	//***************************************
	//*** check WIP - Write In Progress
	//***************************************
	printf("\nflash : wait WIP\r\n");
	wip = 1;
	while (wip) {
		printf("flash : read flash status register\r\n");
		hwp_spiflash_top->tx_cmd_addr = TX_CMD_ADDR_CMD(0x05);

		busy = 1;
		while (busy) {
			data = hwp_spiflash_top->spiflash_top_status;
			busy = data & SPIFLASH_TOP_STATUS_BUSY_MSK;
			printf("status : 0x%x, busy : 0x%d\r\n", data, busy);
		}

		data = hwp_spiflash_top->rx_fifo_data;
		wip = data & 0x1;
		printf("status : 0x%x, wip : 0x%d\r\n", data, wip);
	}
}
