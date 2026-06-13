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
/* 0-4*/  57.09f, 57.49f, 57.23f, 55.5f, 53.62f, \
/* 5-9*/  53.27f, 53.46f, 52.26f, 51.f, 50.07f, \
/* 10-14*/  50.57f, 50.46f, 49.04f, 48.46f, 48.36f, \
/* 15-19*/  47.5f, 46.93f, 47.32f, 50.71f, 51.93f, \
/* 20-24*/  46.95f, 47.f, 46.38f, 46.08f, 46.27f, \
/* 25-29*/  46.03f, 45.6f, 46.21f, 46.13f, 45.9f, \
/* 30-34*/  46.29f, 45.63f, 43.8f, 43.62f, 43.22f, \
/* 35-39*/  43.35f, 43.39f, 43.17f, 42.9f, 42.73f, \
/* 40-44*/  42.68f, 42.58f, 42.52f, 42.42f, 42.75f, \
/* 45-49*/  43.47f, 42.51f, 42.63f, 42.66f, 42.15f, \
 	/* 50-54 */  42.0f,  42.0f,  42.0f,  42.0f,  42.0f,  \
 	/* 55-59 */  42.0f,  42.0f,  42.0f,  42.0f,  42.0f,  \
 	/* 60-64 */  42.0f,  42.0f,  42.0f,  42.0f,  42.0f,  \
 	/* 65-49 */  42.0f,  42.0f,  42.0f,  42.0f,  42.0f,  \
 	/* 70-74 */  42.0f,  42.0f,  42.0f,  42.0f,  42.0f,  \
 	/* 75-79 */  42.0f,  42.0f,  42.0f,  42.0f,  42.0f,  \
 	/* 80-84 */  42.0f,  42.0f,  42.0f,  42.0f,  42.0f,  \
 	/* 85-89 */  42.0f,  42.0f,  42.0f,  42.0f,  42.0f,  \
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
	 /* 0-4   */ 57.00f,54.50f,51.86f,51.38f,50.87f, \
	 /* 5-9   */ 50.57f,50.31f,49.48f,49.12f,48.36f, \
	 /* 10-14 */ 48.67f,48.11f,47.60f,46.72f,46.58f, \
	 /* 15-19 */ 46.37f,45.83f,45.14f,44.96f,44.01f, \
	 /* 20-24 */ 43.23f,43.0f, 43.0f, 43.0f, 43.0f, \
	 /* 25-29 */ 41.0f, 41.0f, 41.0f, 41.0f, 41.0f, \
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
