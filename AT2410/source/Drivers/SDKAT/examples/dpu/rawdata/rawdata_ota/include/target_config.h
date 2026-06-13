/**
 *******************************************************************************
 * @file    target_config.h
 * @author  Airtouch Software Team
 * @brief   target configuration of the current project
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

#define CHIP_AT2410_U03

#define CFG_LOG
#define CFG_CI
#define CFG_OTA
//#define CFG_FRAME_INTERVAL_RANDOM               /* random delay before every frame */
//#define CFG_RADAR_RANDOM
// #define CFG_RADAR_CHIRP_SWCTRL_EN /* Closing the LO/Rx/PLL module when chirp gap by software ctrl, \
                                     not defining this macro will default to Fall-time strategy strategy.*/

#ifdef HAVE_TARGET_CONFIG_H
/**
 * @defgroup APP_BOARD_DUMP_CFG Application Board Dump Configuration
 * @{
 */

#if defined (CFG_FRAME_INTERVAL_RANDOM)
#define FIRST_FRM_DELAY_0               (250) /* in us */
#define FIRST_FRM_DELAY_1               (500) /* in us */
#define FRM_INTVL_STEP                  (100) /* in us */
#define FRM_INTVL_STEP_CNT              (10)
#endif

/**
 * @}
 */
#endif /* HAVE_TARGET_CONFIG_H */

/**
 * @defgroup APP_BOARD_UARTX_PINMUX Application Board uartx pinmux sel Configuration
 * @{
 */
#define UART0_PINMUX_SEL_X    UART0_PINMUX_SEL_0
#define UART1_PINMUX_SEL_X    UART1_PINMUX_SEL_3
#define UART2_PINMUX_SEL_X    UART2_PINMUX_SEL_1
 /**
 * @}
 */
#define UART_CI_PORT                UART_ID_0
#define UART_CI_BAUDRATE            UART_BAUD_RATE_921600

#define UART_LOG_PORT               UART_ID_1
#define UART_LOG_BAUDRATE           UART_BAUD_RATE_921600

#define DUMP_PORT_SEL               UART_ID_0
#define UART_DUMP_BAUDRATE          UART_BAUD_RATE_3250000

#define LOG_DEFAULT_LEVEL           LOG_PRT_LEV_INFO

#define PARA_CI_PORT                CI_PORT_UART


#define PARA_ULP_PROG_1_ACTIVE_TIME 5


#define PARA_ALG_HEAP_SIZE              (0)       /**< Heap size for radar algorithm */

#define PARA_OS_HEAP_SIZE               (1024 * 6) /* Heap size for os tasks */

#if (defined CFG_ATMESH || defined CFG_SIGMESH || defined CFG_BT)
#define PARA_BT_HEAP_SIZE               (1024*11)  /* Heap size for bluetooth functions */
#else
#define PARA_BT_HEAP_SIZE               (0) /**< Heap size for bluetooth functions */
#endif

#define CFG_HEAP_SIZE (PARA_OS_HEAP_SIZE + PARA_ALG_HEAP_SIZE + PARA_BT_HEAP_SIZE) /**< Total heap size */


#ifdef __cplusplus
}
#endif

#endif /* !__TARGET_CONFIG_H__ */
