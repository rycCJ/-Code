#ifndef __OTA_HOST_CLI_CB_H__
#define __OTA_HOST_CLI_CB_H__

#ifdef __cplusplus
extern "C" {
#endif

#include "ota_host_cli.h"

void cli_ci_sys_version_cb(ci_ver_struct *ver);

void cli_ci_dbg_reg_read_cb(u32 addr, u32 val);

void cli_ci_dbg_mem_read_cb(u32 addr, u32 val);

void cli_ci_dbg_flash_read_cb(u32 addr, u32 val);

/* Download command callbacks --------------------------------------------------------------------*/

void cli_ci_dld_reset_cb(u8 result);

void cli_ci_dld_config_cb(u8 result);

void cli_ci_dld_erase_cb(u8 result);

void cli_ci_dld_start_cb(u8 result);

#ifdef __cplusplus
}
#endif

#endif /* !__OTA_HOST_CLI_CB_H__ */
