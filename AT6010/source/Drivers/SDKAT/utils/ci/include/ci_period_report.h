#ifndef __CI_PERIOD_REPORT_H__
#define __CI_PERIOD_REPORT_H__

#include "osal.h"

#define REPORT_MAX_DATA_LEN 64

typedef u16 (*report_data_generator_t)(u8 *buffer, u16 buf_size);
void ci_period_report_upload_register(report_data_generator_t generator);
void ci_period_report_upload_start(u32 interval_ms);
void ci_period_report_upload_stop(void);

#endif
