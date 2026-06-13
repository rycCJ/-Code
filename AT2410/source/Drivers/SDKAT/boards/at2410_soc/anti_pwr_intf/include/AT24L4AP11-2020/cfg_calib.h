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
  /* 0-4 */  44.23f, 46.59f, 49.90f, 52.19f, 52.32f, \
  /* 5-9 */  52.57f, 51.65f, 48.58f, 46.09f, 43.01f, \
  /* 10-14 */  41.69f, 41.53f, 38.32f, 38.34f, 36.89f, \
  /* 15-19 */  35.29f, 34.40f, 31.73f, 29.65f, 28.21f, \
  /* 20-24 */  27.21f, 26.06f, 23.49f, 21.66f, 20.90f, \
  /* 25-29 */  46.61f, 46.84f, 46.53f, 45.45f, 45.16f, \
	/* 30-34*/  45.51f, 45.46f, 45.5f, 45.92f, 45.52f, \
	/* 35-39*/  45.32f, 45.53f, 45.33f, 45.16f, 45.1f, \
	/* 40-44*/  45.11f, 45.22f, 45.08f, 44.93f, 44.82f, \
	/* 45-49*/  44.87f, 44.8f, 44.77f, 45.08f, 44.5f, \
	/* 50-54*/  41.14f, 44.75f, 49.57f, 45.91f, 41.22f, \
	/* 55-59*/  44.2f, 51.61f, 49.65f, 42.53f, 42.04f, \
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
  /* 0-4 */  56.08f, 46.08f, 48.76f, 52.54f, 51.83f, \
  /* 5-9 */  51.25f, 49.92f, 47.38f, 44.93f, 42.74f, \
  /* 10-14 */  41.46f, 40.10f, 36.68f, 35.12f, 35.05f, \
  /* 15-19 */  33.99f, 32.16f,  28.87f, 28.96f,28.01f, \
	 /* 20-24 */ 41.23f,41.0f, 41.0f, 41.0f, 41.0f, \
	 /* 25-29 */ 41.0f, 41.0f, 41.0f, 41.0f, 41.0f, \
	 /* 30-34 */ 41.0f, 41.0f, 41.0f, 50.0f, 50.0f, \
	 /* 35-39 */ 41.0f, 41.0f, 41.0f, 41.0f, 50.0f, \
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
