#ifndef __OTA_HOST_CLI_IMPL_H__
#define __OTA_HOST_CLI_IMPL_H__

#ifdef __cplusplus
extern "C" {
#endif

/* Includes --------------------------------------------------------------------------------------*/

#include "at_common.h"

/* Function Declarations -------------------------------------------------------------------------*/

s32 cli_ci_dbg_reg_write(size_t argc, char **argv);
s32 cli_ci_dbg_reg_read(size_t argc, char **argv);
s32 cli_ci_dbg_mem_write(size_t argc, char **argv);
s32 cli_ci_dbg_mem_read(size_t argc, char **argv);
s32 cli_ci_dbg_flash_read(size_t argc, char **argv);

s32 cli_ci_sys_reset(size_t argc, char **argv);
s32 cli_ci_sys_version(size_t argc, char **argv);
s32 cli_ci_sys_baudrate_get(size_t argc, char **argv);
s32 cli_ci_sys_baudrate_set(size_t argc, char **argv);

/* Download Subcommands --------------------------------------------------------------------------*/

s32 cli_ci_dld_reset(size_t argc, char **argv);
s32 cli_ci_dld_config(size_t argc, char **argv);
s32 cli_ci_dld_erase(size_t argc, char **argv);
s32 cli_ci_dld_start(size_t argc, char **argv);

#ifdef __cplusplus
}
#endif

#endif /* !__OTA_HOST_CLI_IMPL_H__ */
