#ifndef __OTA_HOST_CLI_H__
#define __OTA_HOST_CLI_H__

#ifdef __cplusplus
extern "C" {
#endif

/* Includes --------------------------------------------------------------------------------------*/

#include "at_common.h"

/* Data Types ------------------------------------------------------------------------------------*/

typedef struct _ci_ver_struct {
	u8 sw_ver_major;
	u8 sw_ver_minor;
	u8 sw_ver_revision;
	u8 cust_ver_major;
	u8 cust_ver_minor;
	u8 hw_ver_major;
	u8 hw_ver_minor;
	u8 reserved;
} ci_ver_struct;

/* Function Declarations -------------------------------------------------------------------------*/

void ota_host_cli_register(void);

#ifdef __cplusplus
}
#endif

#endif /* !__OTA_HOST_CLI_H__ */
