/**
 *******************************************************************************
 * @file    ci_osal_report.c
 * @author  Airtouch Software Team
 * @brief   User process the motion detection information on their own.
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

#include "ci_period_report.h"
#include "radar_mgr.h"
#include "osal.h"
#include "ci_port.h"
#include "common.h"
#include "atlog.h"
#include "radar.h"

#define CI_REPORT_DELAY_MS  10
#define STAGGER_RADAR       0U  /* Default: Do not stagger with radar scanning */

static osal_timer_t m_tm_detect_info_upload;
static report_data_generator_t s_data_generator = NULL;

static void ci_period_report_upload_data(void)
{
	if (s_data_generator == NULL) {
		logw("No data generator registered!\n");
		return;
	}

	u8 buf[REPORT_MAX_DATA_LEN];
	u16 len = s_data_generator(buf, sizeof(buf));

	if (len > 0) {
		if (STAGGER_RADAR) {
			while (radar_rf_status_get()) {
				osal_msleep(CI_REPORT_DELAY_MS);
			}
			ci_send_bytes(buf, len);
			logi("Data sent after waiting, RF status:%d\n", radar_rf_status_get());
		} else {
			ci_send_bytes(buf, len);
		}
	}
}

static void ci_period_report_upload_cb(void *arg)
{
	UNUSED(arg);
	ci_period_report_upload_data();
}

void ci_period_report_upload_register(report_data_generator_t generator)
{
	s_data_generator = generator;
}

void ci_period_report_upload_start(u32 interval)
{
	if (m_tm_detect_info_upload.handle == NULL) {
		OSAL_ASSERT_ERR(osal_timer_create(&m_tm_detect_info_upload, OSAL_TIMER_MODE_PERIODIC,
		                                  ci_period_report_upload_cb, NULL, interval),
		                "create timer failed");
	}
	if (osal_timer_is_active(&m_tm_detect_info_upload) == 0U) {
	OSAL_ASSERT_ERR(osal_timer_start(&m_tm_detect_info_upload), "start timer failed");
	}
}

void ci_period_report_upload_stop(void)
{
	if (m_tm_detect_info_upload.handle != NULL) {
	OSAL_ASSERT_ERR(osal_timer_delete(&m_tm_detect_info_upload), "stop timer failed");
	m_tm_detect_info_upload.handle = NULL;
	} else {
	osal_timer_start(&m_tm_detect_info_upload);
	}
}
