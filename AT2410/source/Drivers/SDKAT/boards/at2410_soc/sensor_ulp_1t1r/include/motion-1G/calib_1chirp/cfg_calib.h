/**
 *******************************************************************************
 * @file    cfg_calib.h
 * @author  Airtouch Software Team
 * @brief   MDET FMCW calibration configuration of the current project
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

#ifndef __CFG_CALIB__
#define __CFG_CALIB__

#ifdef __cplusplus
extern "C" {
#endif

/**
 * @addtogroup AT2410_APP_LAMPS_OS
 * @{
 */

/**
 * @defgroup TGT_CFG_CALIB Noise Filter
 * @brief Calibrate the noise floor parameters on different board if needed.
 * @{
 */

/**
 * @brief Calibration parameters for MDET FMCW.
 */
#define CFG_CALIB_MDET_FMCW_PARAM           \
{                                           \
        CFG_MDET_FMCW_BOARD_NF_BASE_PROF_PARAM, \
        CFG_MDET_FMCW_BOARD_NF_EXT_PROF_PARAM,  \
        CFG_MDET_FMCW_BOARD_NF_HIGH_PROF_PARAM, \
}

/**
 * @brief Noise Filter Base Profile Parameters
 */

#define CFG_MDET_FMCW_BOARD_NF_BASE_PROF_PARAM   \
{  \
	/* 0-4   */ 53.76f, 50.54f, 48.90f, 49.66f, 51.48f, \
	/* 5-9   */ 51.78f, 51.27f, 52.17f, 53.63f, 55.24f, \
	/* 10-14 */ 53.60f, 54.33f, 58.19f, 58.15f, 56.86f, \
	/* 15-19 */ 57.43f, 55.72f, 60.69f, 60.72f, 54.67f, \
	/* 20-24 */ 56.52f, 61.28f, 63.98f, 59.91f, 56.31f, \
	/* 25-29 */ 59.84f, 60.84f, 57.00f, 57.49f, 58.05f, \
	/* 30-34 */ 59.62f, 53.17f, 53.10f, 57.59f, 55.66f, \
	/* 35-39 */ 56.69f, 52.80f, 53.07f, 51.32f, 51.16f, \
	/* 40-44 */ 54.10f, 51.63f, 56.86f, 51.81f, 59.89f, \
	/* 45-49*/  59.05f, 53.77f, 52.50f, 52.91f, 54.03f, \
	/* 50-54*/  53.43f, 51.95f, 57.82f, 57.40f, 54.68f, \
	/* 55-59 */ 52.05f, 51.49f, 50.29f, 50.11f, 52.05f, \
	/* 60-64 */ 50.46f, 48.98f, 50.17f, 48.63f, 46.16f, \
	/* 65-69 */ 47.54f, 47.82f, 47.00f, 47.49f, 47.76f, \
	/* 70-74 */ 47.57f, 46.81f, 46.57f, 46.12f, 45.61f, \
	/* 75-79 */ 45.10f, 45.14f, 45.68f, 45.15f, 44.60f, \
 }
/**
 * @brief Noise Filter Extend Profile Parameters
 */
#define CFG_MDET_FMCW_BOARD_NF_EXT_PROF_PARAM    \
{  \
        /* 0-4   */  64, 32, 32, 32, 32, \
        /* 5-9   */  32, 28, 24, 24, 24, \
        /* 10-14 */  24, 22, 20, 18, 16, \
        /* 15-19 */  18, 16, 14, 10, 10, \
        /* 20-24 */  8,  8,  8,  8,  8,  \
        /* 25-29 */  8,  8,  8,  8,  8,  \
        /* 30-34 */  7,  7,  7,  7,  7,  \
        /* 35-39 */  6,  6,  6,  6,  6,  \
        /* 40-44 */  5,  5,  5,  5,  5,  \
        /* 45-49 */  5,  5,  5,  5,  5,  \
        /* 50-54 */  5,  5,  5,  5,  5,  \
        /* 55-59 */  5,  5,  5,  5,  5,  \
        /* 60-64 */  5,  5,  5,  5,  5,  \
        /* 65-49 */  5,  5,  5,  5,  5,  \
        /* 70-74 */  5,  5,  5,  5,  5,  \
        /* 75-79 */  5,  5,  5,  5,  5,  \
        /* 80-84 */  5,  5,  5,  5,  5,  \
        /* 85-89 */  5,  5,  5,  5,  5,  \
        /* 90-94 */  5,  5,  5,  5,  5,  \
        /* 95-99 */  5,  5,  5,  5,  5,  \
}
/**
 * @brief Noise Filter High Profile Parameters
 */

#define CFG_MDET_FMCW_BOARD_NF_HIGH_PROF_PARAM    \
{                                                                                                 \
         /* 0-4   */    45.0f, 47.0f, 38.1f, 37.0f, 37.0f,  \
         /* 5-9   */    37.0f, 37.0f, 37.5f, 37.5f, 37.5f,  \
         /* 10-14 */    37.5f, 37.5f, 38.0f, 38.5f, 39.0f,  \
         /* 15-20 */    39.5f, 40.0f, 40.0f, 40.0f, 40.0f,  \
         /* 21-24 */    40.0f, 40.0f, 40.0f, 40.0f, 40.0f,  \
         /* 25-29 */    40.0f, 40.0f, 40.0f, 40.0f, 40.0f,  \
         /* 30-34 */    40.0f, 40.0f, 40.0f, 40.0f, 40.0f,  \
         /* 35-39 */    40.0f, 40.0f, 40.0f, 40.0f, 40.0f,  \
         /* 40-44 */    40.0f, 40.0f, 40.0f, 40.0f, 40.0f,  \
         /* 45-49 */    40.0f, 40.0f, 40.0f, 40.0f, 40.0f,  \
}

// TGT_CFG_CALIB
/**
 * @}
 */

// AT2410_APP_LAMPS_OS
/**
 * @}
 */

#ifdef __cplusplus
}
#endif

#endif /* !__CFG_CALIB__ */
