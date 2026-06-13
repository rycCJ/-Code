#ifndef __CI_ULP_CMD_PROC_H__
#define __CI_ULP_CMD_PROC_H__

#ifdef __cplusplus
extern "C" {
#endif

#include "at_types.h"

void ci_ulp_cmd_main(void);
void ci_ulp_cmd_proc(const u8 *data, u8 size);
void ci_ulp_cmd_port_init(u8 rx_en, u8 tx_en);

void ci_radar_int_init(void);

/**
 * @brief check if a cmd is valid
 *
 * @param data cmd data buffer
 * @param size cmd data length
 * @return u8 error number defined by user
 */
u8 ci_ulp_cmd_check(const u8 *data, u8 size);

void ci_ulp_cmd_resp_fail_status(u8 status);
void ci_ulp_cmd_resp_data(const u8 *data, u8 size);

#ifdef __cplusplus
}
#endif

#endif /* !__CI_ULP_CMD_PROC_H__ */
