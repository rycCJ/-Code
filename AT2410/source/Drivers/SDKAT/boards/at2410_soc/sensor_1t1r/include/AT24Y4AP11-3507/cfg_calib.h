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
#define CFG_MDET_FMCW_BOARD_NF_BASE_PROF_PARAM       \
{  \
	/* 0-4*/  66.73f, 66.14f, 69.36f, 68.37f, 66.82f, \
	/* 5-9*/  65.76f, 63.95f, 62.23f, 61.69f, 60.71f, \
	/* 10-14*/  59.14f, 58.91f, 58.52f, 57.15f, 57.08f, \
	/* 15-19*/  56.89f, 56.62f, 56.57f, 55.41f, 55.3f, \
	/* 20-24*/  54.3f, 54.26f, 53.17f, 53.09f, 52.07f, \
	/* 25-29*/  54.87f, 54.38f, 55.67f, 54.51f, 53.03f, \
	/* 30-34*/  53.05f, 51.63f, 52.93f, 55.9f, 53.37f, \
	/* 35-39*/  51.75f, 50.87f, 49.73f, 48.9f, 48.7f, \
	/* 40-44*/  50.25f, 49.5f, 48.78f, 48.58f, 51.66f, \
	/* 45-49*/  52.82f, 47.42f, 48.75f, 48.66f, 45.42f, \
	/* 50-54*/  59.39f, 60.47f, 67.67f, 62.03f, 59.33f, \
	/* 55-59*/  59.51f, 62.68f, 59.49f, 58.42f, 58.28f, \
	/* 60-64*/  58.15f, 58.47f, 58.2f, 57.81f, 57.39f, \
	/* 65-69*/  57.15f, 57.41f, 56.98f, 57.36f, 56.99f, \
	/* 70-74*/  56.89f, 56.07f, 55.41f, 55.64f, 55.f, \
	/* 75-79*/  55.05f, 54.27f, 54.f, 53.7f, 53.4f, \
	/* 80-84*/  53.7f, 53.05f, 52.81f, 52.21f, 53.33f, \
	/* 85-89*/  52.8f, 51.2f, 50.68f, 50.38f, 50.1f, \
	/* 90-94 */  42.0f,  42.0f,  42.0f,  42.0f,  42.0f,  \
	/* 95-99 */  42.0f,  42.0f,  42.0f,  42.0f,  42.0f,  \
}

/**
 * @brief Noise Filter Extend Profile Parameters
 */
#define CFG_MDET_FMCW_BOARD_NF_EXT_PROF_PARAM    \
{  \
	/* 0-4	 */  64, 32, 32, 32, 32, \
	/* 5-9	 */  32, 28, 24, 24, 24, \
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
{  \
	 /* 0-4   */ 66.00f,61.90f,65.81f,65.38f,65.17f, \
	 /* 5-9   */ 65.87f,65.71f,65.48f,65.12f,63.36f, \
	 /* 10-14 */ 63.67f,61.71f,57.60f,56.42f,56.58f, \
	 /* 15-19 */ 55.97f,51.83f,51.54f,51.36f,51.01f, \
	 /* 20-24 */ 49.23f,49.0f, 49.0f, 49.0f, 52.0f, \
	 /* 25-29 */ 55.0f, 55.0f, 67.0f, 47.0f, 47.0f, \
	 /* 30-34 */ 47.0f, 47.0f, 47.0f, 47.0f, 47.0f, \
	 /* 35-39 */ 47.0f, 47.0f, 47.0f, 47.0f, 47.0f, \
	 /* 40-44 */ 47.0f, 47.0f, 47.0f, 47.0f, 47.0f, \
	 /* 45-49 */ 47.0f, 47.0f, 47.0f, 47.0f, 47.0f, \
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
