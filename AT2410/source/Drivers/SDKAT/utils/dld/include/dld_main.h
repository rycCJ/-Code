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
#ifndef DLD_MAIN_H__
#define DLD_MAIN_H__

/*******************************************************************************
**                     Includes                                               **
*******************************************************************************/
#include "crc.h"

/* user */
#include "hci_cmd_impl.h"

/*******************************************************************************
**                      Global Variable Definitions                          **
*******************************************************************************/
typedef enum {
        DLD_ERR_NONE,
        DLD_ERR_TIMEOUT,
        DLD_ERR_FAIL
} dld_err_t;

typedef struct {
	u32 progs_val;
	u32 file_size;
	u32 file_crc;
	u8 *data;
} burn_info_struct;

/*******************************************************************************
**                      Global Function Definitions for MASTER                           **
*******************************************************************************/
/**
  \brief   dld_main
  \details None
  \param [in]    port  	UART_ID_1,or UART_ID_2,
  \param [in]    g_burn_info
  \return  None
 */
s32 dld_main(uart_id_t port, burn_info_struct *info);

#endif /* DLD_MAIN_H__ */
