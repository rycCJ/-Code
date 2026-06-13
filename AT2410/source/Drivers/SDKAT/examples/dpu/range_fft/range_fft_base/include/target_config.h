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
 
/**
 * @defgroup APP_BOARD_DUMP_CFG Application Board Dump Configuration
 * @{
 */
#define UART_LOG_PORT         UART_ID_0
#define UART_LOG_BAUDRATE     UART_BAUD_RATE_921600

#define UART_DUMP_PORT        UART_ID_0
#define UART_DUMP_BAUDRATE    UART_BAUD_RATE_921600 // 若UART_DUMP_PORT与UART_LOG_PORT相同，则此波特率配置不生效
/**
* @}
*/
 
/**
 * @defgroup HAVE_TARGET_CONFIG_H
 * @{
 */
#ifdef HAVE_TARGET_CONFIG_H
#define FRAME_TRIGGER_BY_SOFT           //Frame Trigger by calling radar_frame_start() function
//#define CFG_FRAME_INTERVAL_RANDOM       /* random delay before every frame */
//#define CFG_RADAR_RANDOM
//#define CFG_RADAR_CHIRP_SWCTRL_EN /* Closing the LO/Rx/PLL module when chirp gap by software ctrl, \
                                     not defining this macro will default to Fall-time strategy strategy.*/

#if defined (CFG_FRAME_INTERVAL_RANDOM)
#define FIRST_FRM_DELAY_0               (250) /* in us */
#define FIRST_FRM_DELAY_1               (500) /* in us */
#define FRM_INTVL_STEP                  (100) /* in us */
#define FRM_INTVL_STEP_CNT              (10)
#endif

//#define PHASE_SHIFT_180DEGREE_EN

/**
 * @}
 */
#endif /* HAVE_TARGET_CONFIG_H */



#ifdef __cplusplus
}
#endif

#endif /* !__TARGET_CONFIG_H__ */
