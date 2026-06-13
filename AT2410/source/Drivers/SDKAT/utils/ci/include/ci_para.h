/**
 *******************************************************************************
 * @file    ci_cmd.h
 * @author  Airtouch Software Team
 * @brief   Firmware Software version
 *******************************************************************************
 * @copyright Copyright (c) 2025, Airtouching Intelligence Technology.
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
 
#ifndef __CI_PARA_H__
#define __CI_PARA_H__

#ifdef __cplusplus
extern "C" {
#endif

/**
 * @defgroup CI_PARA CI Parameter Managements
 * @brief Parameter configuration and handler registration
 * @{
 */

/* Includes ------------------------------------------------------------------*/
#include "ci_cmd.h"

/* Constants -----------------------------------------------------------------*/

/* Data Types ----------------------------------------------------------------*/
typedef struct {
    u8 *data_ptr;
    u8 data_len;
} ci_para_data_t;
typedef ci_para_data_t (*func_para_get_t) (void);
typedef ci_para_data_t (*func_para_set_t) (const u8 *para, u8 len);
typedef struct {
	u8 id;
	func_para_get_t get_handler;
	func_para_set_t set_handler;
} ci_para_tbl_t;

/* Function Declarations -----------------------------------------------------*/
u8 ci_cmd_para_get(const u8 *p, u8 len);
u8 ci_cmd_para_set(const u8 *p, u8 len);
u8 ci_para_register(u8 id, func_para_get_t handler_get, func_para_set_t handler_set);

/**
 * @}
 */

#ifdef __cplusplus
}
#endif

#endif /* __CI_PARA_H__ */
