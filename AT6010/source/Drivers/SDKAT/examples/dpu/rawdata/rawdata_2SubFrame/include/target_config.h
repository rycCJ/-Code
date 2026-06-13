/**
 *******************************************************************************
 * @file    target_config.h
 * @author  Airtouch Software Team
 * @brief   target configuration of the current project
 *******************************************************************************
 * @copyright Copyright (c) 2023, Airtouching Intelligence Technology.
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
 ******************************************************************************/

#ifndef __TARGET_CONFIG_H__
#define __TARGET_CONFIG_H__

#ifdef __cplusplus
extern "C" {
#endif

/**
 * @defgroup AT6010_APP_LAMPS_OS Application: Lamps with OS
 * @details A lamp demo.
 * @{
 */

/**
 * @brief Chip Selection
 */
#ifndef CHIP_AT6010_U01
#define CHIP_AT6010_U01
#endif

//#define FRAME_TRIGGER_BY_SOFT //Frame Trigger by calling radar_frame_start() function

/**
 * @defgroup APP_BOARD_CONFIG Application Board Configuration
 * @{
 */
#define SYS_FLASH_CLK_SEL     CLK_SYS_80M_FLASH_80M_HZ

/**
 * @defgroup APP_BOARD_LOG_CFG Application Board Log Configuration
 * @{
 */
#define UART_LOG_PORT         UART_ID_0
#define UART_LOG_BAUDRATE     UART_BAUD_RATE_5000000
#define UART1_PINMUX_SEL_X    UART1_PINMUX_SEL_3
/**
 * @}
 */

/**
 * @defgroup APP_BOARD_DUMP_CFG Application Board Dump Configuration
 * @{
 */
#define UART_DUMP_PORT        UART_ID_0
#define UART_DUMP_BAUDRATE    UART_BAUD_RATE_5000000
#define UART0_PINMUX_SEL_X    UART0_PINMUX_SEL_0
/**
 * @}
 */


/**
 * @}
 */


/**
 * Parameter configuration
 */


#ifdef __cplusplus
}
#endif

#endif /* !__TARGET_CONFIG_H__ */
