/**
 * Copyright (c) 2024, Airtouching Intelligence Technology.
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
 */
#ifndef __BOOT_HCI_CMD_H__
#define __BOOT_HCI_CMD_H__
/*******************************************************************************
**                     Includes                                                  **
*******************************************************************************/
#include "at_types.h"

/*******************************************************************************
**                      Global Variable Definitions                          **
*******************************************************************************/
/**
 * @defgroup FIRWARE_DOWNLOAD_COMMAND
 * @{
 */
#define BOOT_HCI_DO_RESET               0x20
#define BOOT_HCI_PREPARE_DOWN           0x21
#define BOOT_HCI_DO_ERASE_FLS           0x22
#define BOOT_HCI_DO_PROG                0x23
#define BOOT_HCI_SEND_D_PACK            0x24
#define BOOT_HCI_SEND_D_FINISH          0x25
#define BOOT_HCI_DO_VERIFY              0x26
#define BOOT_HCI_GO_RUN                 0x27
 /**
 * @}
 */

typedef enum {
	BOOT_VERIF_NO = 0x0,
	BOOT_VERIF_CRC16 = 0x01,
	BOOT_VERIF_CRC32 = 0x02,
	BOOT_VERIF_CKSUM = 0x03,

	BOOT_VERIF_INVALID = 0xff
} boot_verif_mod_t;

#define CI_CTRL_FRM_HEAD			(0x58)
#define CI_RESP_FRM_HEAD			(0x59)

typedef struct {
	u8 head;
	u8 cmd: 5;
	u8 cmd_grp: 3;
	u8 para_len;
	u8 *para;
	u16 check_code;
} boot_hci_ctrl_frm_t;

/*******************************************************************************
**                      Global Function Definitions                           **
*******************************************************************************/

#endif /* __BOOT_HCI_CMD_H__ */
