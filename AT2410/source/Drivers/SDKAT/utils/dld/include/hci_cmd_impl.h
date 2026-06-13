/**
 *******************************************************************************
 * @file    hci_cmd_impl.h
 * @author  Airtouch Software Team
 * @brief   cascade hci_cmd_impl
 *******************************************************************************
 * @copyright Copyright (c) 2024, Airtouching Intelligence Technology.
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
 *    Intelligence Technology integrated circuit in a product or a software update
 *    for such product, must reproduce the above copyright notice, this list of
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

#ifndef HCI_CMD_IMPL_H__
#define HCI_CMD_IMPL_H__
/*******************************************************************************
**                     Includes                                               **
*******************************************************************************/
#include "uart.h"
#include "hal_uart.h"
#include "reg_uart.h"
#include "memory_map.h"

#include "jiffies.h"
#include "common.h"

#ifdef CORTEX_M0PLUS
#include "CMSDK_CM0plus.h"
#include "core_cm0plus.h"
#endif

/* user */
#include "boot_hci_cmd.h"

/*******************************************************************************
**                      Global Variable Definitions                          **
*******************************************************************************/

#define HAL_UART_RX_BUF_MAX (100u)
#define HAL_UART_TX_BUF_MAX (1040u)

#define DLD_PORT UART_ID_2 	/* Master uses UART_ID_2 to burn the Slave ,No modification */

/**
 * @defgroup STR_CASCADE_FLOW
 * @{
 */
#define STR_NAK                               (const u8 *)"NAK\r\n"
#define STR_START_SRAM                        (const u8 *)"S\r\n"
#define STR_START_FLASH                       (const u8 *)"F\r\n"
#define STR_ACK                               (const u8 *)"ACK\r\n"
#define STR_SLAVE_INIT_FINISH                 (const u8 *)"S_INIT_F"
#define STR_LO_OUT_INIT_FINISH                (const u8 *)"LO_OUT_F"
#define STR_FRM_1_REG_TRIGER_MOD_FINISH       (const u8 *)"TRIGER_MOD_F"
 /**
 * @}
 */

/**
 * @defgroup CASCADE_FLOW
 * @{
 */
typedef enum {
	DLD_FLOW_DO_RESET,
	DLD_FLOW_PREPARE_DOWNLOAD,
	DLD_FLOW_DO_ERASE_FLASH,
	DLD_FLOW_DO_PROGRAM,
	DLD_FLOW_SEND_FILE,
	DLD_FLOW_SEND_DATA_FINISH,
	DLD_FLOW_DO_VERIFY,
	DLD_FLOW_MEM_DUMP_CHECK,
	DLD_FLOW_GO_RUN,
	DLD_FLOW_GO_FINISH
} dld_flow_t;
 /**
 * @}
 */

#if HAL_UART_RX_BUF_MAX <= 256u
typedef u8 rx_index_t;
#else
typedef u16 rx_index_t;
#endif
#if HAL_UART_TX_BUF_MAX <= 256u
typedef u8 tx_index_t;
#else
typedef u16 tx_index_t;
#endif

typedef struct {
	u8 rxBuf[HAL_UART_RX_BUF_MAX];
	rx_index_t rxHead;
	rx_index_t rxTail;

	u8 txBuf[HAL_UART_TX_BUF_MAX];
	tx_index_t txHead;
	tx_index_t txTail;

	uart_hdl_t hdl;
} uart_buf_t;

/*******************************************************************************
**                      Global Function Definitions                           **
*******************************************************************************/
/**
 * @defgroup  dld_hci_flow download firmware by HCI
 * @{
 */
s32 hci_do_reset(u8 port, u8 mod);
s32 hci_prepare_download(u8 port, u8 mod, u32 addr, u32 crc);
s32 hci_do_erase_flash(u8 port, u16 start_addr, u16 sec_num);
s32 hci_do_program(u8 port);
s32 hci_send_data_pack(u8 port, u16 size);
s32 hci_send_data_finish(u8 port);
s32 hci_do_verify(u8 port, u8 mod);
s32 hci_go_run(u8 port, u8 dat);
 /**
 * @}
 */

/**
 * @brief Uart receives by byte.
 *
 * @param
 *
 * @return
 */
u16 uart_recv_bs(uart_id_t idn, u8 *buf, u16 len);

/**
 * @brief Uart waits for the string for ms milliseconds.
 *
 * @param
 *
 * @return
 */
bool uart_wait_str(u8 port, const u8 *str, u32 ms);


/**
 * @brief Uart callback.
 *
 * @param
 *
 * @return
 */
void uart_rx_hdl(void);

#endif /* HCI_CMD_IMPL_H__ */

