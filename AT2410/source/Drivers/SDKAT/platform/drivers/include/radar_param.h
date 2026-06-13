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
#ifndef __RADAR_PARAM_H__
#define __RADAR_PARAM_H__

// #define ADC_TIME_UNIT 	(1.667)   /**< unit ns */

#define CHIRP_PROFILE_NUM (8U)
#define TX_PROFILE_NUM    (8U)
#define SUB_FRAME_NUM     (8U)

#define START_FREQ_UNIT (1000U) /**< unit KHz */
#define STEP_FREQ_UNIT  (1U)    /**< unit KHz */
#define JUMP_FREQ_UNIT  (1000U) /**< unit KHz */

#define CHIRP_TIME_UNIT          (12.02)      /**< unit ns */
#define SUBFRAME_TIME_UNIT       (1)          /**< unit us */
#define SUBFRAME_TIME_RESOLUTION (24.62)      /**< unit us */
#define SUBFRAME_INTERVAL_MIN    (0)          /**< unit us */
#define SUBFRAME_INTERVAL_MAX    (1613471.7)  /**< unit us */
#define FRAME_TIME_UNIT          (1)          /**< unit us */
#define FRAME_TIME_RESOLUTION    (196.9)      /**< unit us */
#define FRAME_INTERVAL_MIN       (0)          /**< unit us */
#define FRAME_INTERVAL_MAX       (12903841.5) /**< unit us */

#define FASTON_TIME_MIN    (20U)                             /**< unit 0.1us */
#define IF_SETUP_TIME      (30U)                             /**< unit 0.1us */
#define IDLE_TIME_MIN      (FASTON_TIME_MIN + IF_SETUP_TIME) /**< unit 0.1us */
#define IDLE_TIME_TICK_MIN (IDLE_TIME_MIN << 3)              /**< unit 12.02ns */

#endif /* __RADAR_PARAM_H__ */
