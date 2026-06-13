#include "ota_host_cli.h"
#include "ota_host_cli_cb.h"
#include "atlog.h"
#include "ymodem.h"
#include "ci_port.h"

#include "data_if.h"
#include "FreeRTOS.h"
#include "task.h"

extern const int ota_bin_len;

extern unsigned char ota_bin[107460];

/**
 * @defgroup OTA_HOST_CLI_CB_GRP OTA HOST CLI Callbacks
 * @details This file contains the default callbacks, but user can implement their own in other file.
 * @{
 */


__WEAK void cli_ci_sys_version_cb(ci_ver_struct *ver)
{
	if (NULL != ver) {
		logi("==========  Version Info  ==========\r\n");
		logi("sw_ver_major: %02X \r\n", ver->sw_ver_major);
		logi("sw_ver_minor: %02X \r\n", ver->sw_ver_minor);
		logi("sw_ver_revision: %02X \r\n", ver->sw_ver_revision);
		logi("cust_ver_major: %02X \r\n", ver->cust_ver_major);
		logi("cust_ver_minor: %02X \r\n", ver->cust_ver_minor);
		logi("hw_ver_major: %02X \r\n", ver->hw_ver_major);
		logi("hw_ver_minor: %02X \r\n", ver->hw_ver_minor);
		logi("reserved: %02X \r\n", ver->reserved);
		logi("====================================\r\n");
	}
}

__WEAK void cli_ci_dbg_mem_read_cb(u32 addr, u32 val)
{
	logi("MEM Read: 0x%08X --> 0x%08X\r\n", addr, val);
}

__WEAK void cli_ci_dbg_flash_read_cb(u32 addr, u32 val)
{
	logi("FLASH Read: 0x%08X --> 0x%08X\r\n", addr, val);
}

__WEAK void cli_ci_dbg_reg_read_cb(u32 addr, u32 val)
{
	logi("REG Read: 0x%08X --> 0x%08X\r\n", addr, val);
}


/* Download command callbacks --------------------------------------------------------------------*/

extern ci_port_ctx_t m_ci_ctxt;
#define OTA_BIN_ADDR            ota_bin
#define OTA_BIN_SIZE            ota_bin_len
#include "i2c_host.h"

void ymodem_send_task(void *arg)
{
	u8 status = 0;
#if (PARA_CI_PORT == 1)
	ota_slave_i2c_init();
#endif
	status = Ymodem_Transmit((uint8_t *)OTA_BIN_ADDR, (const uint8_t*) "ota.bin", OTA_BIN_SIZE);
	if (0 != status) {
		loge("\t FAIL: Ymodem TX Error = %u \r\n", status);
	} else {
		logi("\t PASS: Ymodem TX OK\r\n");
	}

	// cleanup
	m_ci_ctxt.m_dld_ctxt.m_ymodem_run = 0;
#if (PARA_CI_PORT == 1)
	ota_i2c_deinit();
#endif
	vTaskDelete(NULL);
}

__WEAK void cli_ci_dld_start_cb(u8 result)
{
	logi("chip dld start result: %u\r\n", result);

	if (0 == result) {

		fifo_init(&m_ci_ctxt.m_dld_ctxt.m_dld_fifo, (u8*)m_ci_ctxt.m_dld_ctxt.m_dld_buf, CI_DLD_BUF_SIZE * sizeof(u8), FIFO_WIDTH_8BITS);
		m_ci_ctxt.m_dld_ctxt.m_ymodem_run = 1;

		if (pdPASS != xTaskCreate(ymodem_send_task, "ymodem_send", 1024, NULL, 3, NULL)) {
			loge("create ymodem send task failed\r\n");
			m_ci_ctxt.m_dld_ctxt.m_ymodem_run = 0;
		}
	}
}

/**
 * @}
 */
