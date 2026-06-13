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

#ifndef __EFUSE_H__
#define __EFUSE_H__

#ifdef __cplusplus
extern "C" {
#endif
/*******************************************************************************
**                     Includes                                                  **
*******************************************************************************/
#include "at_types.h"
/*******************************************************************************
**                     Defines                                                  **
*******************************************************************************/


/*******************************************************************************
**                      Global Function Definitions                           **
*******************************************************************************/
/**
 * @brief read efuse by byte.
 * @param offset :This parameter can be one of the following values:
 *        @arg @ref 0~15 : efuse_rdata_0~efuse_rdata_15
 * @return value of efuse_rdata_offset.
 */
u8 efuse_read_byte(u8 offset);

/**
 * @brief write efuse by byte.
 * @param offset :This parameter can be one of the following values:
 *        @arg @ref 0~15 : efuse_wdata_0~efuse_wdata_15
 * @param dat :Data to be written(u8)
 * @return none.
 */
void efuse_write_byte(u8 offset, u8 dat);

/**
 * @brief read xtal_freq.
 * @param none
 * @return xtal_freq: 0: 32MHz Crystal , 1: 26MHz Crystal.
 */
u8 efuse_read_xtal_freq(void);

/**
 * @brief read pmu_mode.
 * @param none
 * @return pmu_mode: 0: dcdc mode , 1: ldo mode.
 */
u8 efuse_read_pmu_mode(void);

#ifdef __cplusplus
}
#endif
#endif
