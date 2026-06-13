#include "at_types.h"
#include "ci_port.h"
#include "ci_cmd.h"
#include "string.h"
#include "ota_host_cli.h"
#include "ota_host_cli_cb.h"
#include "ota_host_cli_impl.h"

#include "FreeRTOS.h"
#include "task.h"

#include "atlog.h"
#include "common.h"
#include "i2c_host.h"

/* Constants -------------------------------------------------------------------------------------*/

#define CI_RETRY_MAX               10
#define CI_RETRY_INTERVAL          pdMS_TO_TICKS(1)

#define CI_SEND_BUF_SIZE           (3 + 255 + 2) /**< head(1B), cmd(1B), len(1B), payload(max 255), chk sum(2B)*/

#define CI_SYS_RESET_ARG           0x01 /**< ci_sys reset 必须携带一个参数，而且数值必须是 1            */


#define CI_BUF_POS_CMD             1 /**< cmd&& group position   */
#define CI_BUF_POS_PARALEN         2 /**< parameter len position */
#define CI_BUF_POS_PARA            3 /**< parameter position     */

/* Macros ----------------------------------------------------------------------------------------*/

#define CI_SEND_BUF_CLEAR()        do { m_ci_send_ctxt.wpos = 0; } while (0)

#define CI_SEND_BUF_ADD_BYTE(b)    do { m_ci_send_ctxt.wbuf[m_ci_send_ctxt.wpos++] = (b); } while (0)

#define CI_SEND_BUF_GET_BUF()      m_ci_send_ctxt.wbuf

#define CI_SEND_BUF_GET_SIZE()     m_ci_send_ctxt.wpos

// Convert a U8 byte stream to U32 data in little-endian format.
#define U8_BYTE_STREM_TO_U32(p)  (u32)(((p)[3] << 24) | ((p)[2] << 16) | ((p)[1] << 8 ) | (p)[0])

/* Data Types ------------------------------------------------------------------------------------*/

typedef struct {
	u16 wpos;                   /**< write position */
	u8  wbuf[CI_SEND_BUF_SIZE]; /**< send buffer    */
} ci_send_t;

/* Private Variables -----------------------------------------------------------------------------*/

static ci_send_t m_ci_send_ctxt = {
	.wpos = 0
};

/* Private Functions -----------------------------------------------------------------------------*/

/**
 * @brief 构造一个控制帧字节流，结果保存在全局变量 m_ci_send_ctxt 中
 *
 * @param cmd 命令，没有参数
 * @return 0 on success, others on failure.
 */
static s32 _ci_build_ctrl_frame_arg_none(u8 cmd)
{
	u16 chksum = 0;

	CI_SEND_BUF_CLEAR();

	CI_SEND_BUF_ADD_BYTE(CI_CTRL_FRM_HEAD);
	chksum += CI_CTRL_FRM_HEAD;

	CI_SEND_BUF_ADD_BYTE(cmd);
	chksum += cmd;

	CI_SEND_BUF_ADD_BYTE(0);
	chksum += 0;

	CI_SEND_BUF_ADD_BYTE(chksum & 0xFF);
	CI_SEND_BUF_ADD_BYTE((chksum >> 8) & 0xFF);

	return 0;
}

/**
 * @brief Build CI command with only one argument, which is u8 type.
 *
 * @param cmd
 * @param arg
 * @return 0 on success, others on failure.
 */
static s32 _ci_build_ctrl_frame_arg_u8(u8 cmd, u8 arg)
{
	u16 chksum = 0;

	CI_SEND_BUF_CLEAR();

	CI_SEND_BUF_ADD_BYTE(CI_CTRL_FRM_HEAD);
	chksum += CI_CTRL_FRM_HEAD;

	CI_SEND_BUF_ADD_BYTE(cmd);
	chksum += cmd;

	CI_SEND_BUF_ADD_BYTE(1 * sizeof(u8));
	chksum += 1 * sizeof(u8);

	CI_SEND_BUF_ADD_BYTE(arg);
	chksum += arg;

	CI_SEND_BUF_ADD_BYTE(chksum & 0xFF);
	CI_SEND_BUF_ADD_BYTE((chksum >> 8) & 0xFF);

	return 0;
}

/**
 * @brief Build CI command with only one argument, which is u16 type.
 *
 * @param cmd
 * @param arg
 * @return 0 on success, others on failure.
 */
static s32 _ci_build_ctrl_frame_arg_u16(u8 cmd, u16 arg)
{
	u16 chksum = 0;

	CI_SEND_BUF_CLEAR();

	CI_SEND_BUF_ADD_BYTE(CI_CTRL_FRM_HEAD);
	chksum += CI_CTRL_FRM_HEAD;

	CI_SEND_BUF_ADD_BYTE(cmd);
	chksum += cmd;

	CI_SEND_BUF_ADD_BYTE(1 * sizeof(u16));
	chksum += 1 * sizeof(u16);

	CI_SEND_BUF_ADD_BYTE((arg >> 0) & 0xFF);
	chksum += (arg >> 0) & 0xFF;

	CI_SEND_BUF_ADD_BYTE((arg >> 8) & 0xFF);
	chksum += (arg >> 8) & 0xFF;

	CI_SEND_BUF_ADD_BYTE((chksum >> 0) & 0xFF);
	CI_SEND_BUF_ADD_BYTE((chksum >> 8) & 0xFF);

	return 0;
}

/**
 * @brief Build CI command with only one argument, which is u32 type.
 *
 * @param cmd
 * @param arg
 * @return 0 on success, others on failure.
 */
static s32 _ci_build_ctrl_frame_arg_u32(u8 cmd, u32 arg)
{
	u16 chksum = 0;

	CI_SEND_BUF_CLEAR();

	CI_SEND_BUF_ADD_BYTE(CI_CTRL_FRM_HEAD);
	chksum += CI_CTRL_FRM_HEAD;

	CI_SEND_BUF_ADD_BYTE(cmd);
	chksum += cmd;

	CI_SEND_BUF_ADD_BYTE(1 * sizeof(u32));
	chksum += 1 * sizeof(u32);

	CI_SEND_BUF_ADD_BYTE((arg >> 0) & 0xFF);
	chksum += (arg >> 0) & 0xFF;

	CI_SEND_BUF_ADD_BYTE((arg >> 8) & 0xFF);
	chksum += (arg >> 8) & 0xFF;

	CI_SEND_BUF_ADD_BYTE((arg >> 16) & 0xFF);
	chksum += (arg >> 16) & 0xFF;

	CI_SEND_BUF_ADD_BYTE((arg >> 24) & 0xFF);
	chksum += (arg >> 24) & 0xFF;

	CI_SEND_BUF_ADD_BYTE((chksum >> 0) & 0xFF);
	CI_SEND_BUF_ADD_BYTE((chksum >> 8) & 0xFF);

	return 0;
}

/**
 * @brief Build CI command with 2 arguments, which are both u32 type.
 *
 * @param cmd
 * @param arg1
 * @param arg2
 * @return 0 on success, others on failure.
 */
static s32 _ci_build_ctrl_frame_args_u32_u32(u8 cmd, u32 arg1, u32 arg2)
{
	u16 chksum = 0;

	CI_SEND_BUF_CLEAR();

	CI_SEND_BUF_ADD_BYTE(CI_CTRL_FRM_HEAD);
	chksum += CI_CTRL_FRM_HEAD;

	CI_SEND_BUF_ADD_BYTE(cmd);
	chksum += cmd;

	CI_SEND_BUF_ADD_BYTE( 2 * sizeof(u32));
	chksum += 2 * sizeof(u32);

	CI_SEND_BUF_ADD_BYTE((arg1 >> 0) & 0xFF);
	chksum += (arg1 >> 0) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg1 >> 8) & 0xFF);
	chksum += (arg1 >> 8) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg1 >> 16) & 0xFF);
	chksum += (arg1 >> 16) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg1 >> 24) & 0xFF);
	chksum += (arg1 >> 24) & 0xFF;

	CI_SEND_BUF_ADD_BYTE((arg2 >> 0) & 0xFF);
	chksum += (arg2 >> 0) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg2 >> 8) & 0xFF);
	chksum += (arg2 >> 8) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg2 >> 16) & 0xFF);
	chksum += (arg2 >> 16) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg2 >> 24) & 0xFF);
	chksum += (arg2 >> 24) & 0xFF;

	CI_SEND_BUF_ADD_BYTE((chksum >> 0) & 0xFF);
	CI_SEND_BUF_ADD_BYTE((chksum >> 8) & 0xFF);

	return 0;
}

/**
 * @brief Build CI command with 3 arguments, which are all u32 type.
 *
 * @param cmd
 * @param arg1
 * @param arg2
 * @param arg3
 * @return 0 on success, others on failure.
 */
static s32 _ci_build_ctrl_frame_args_u32_u32_u32(u8 cmd, u32 arg1, u32 arg2, u32 arg3)
{
	u16 chksum = 0;

	CI_SEND_BUF_CLEAR();

	CI_SEND_BUF_ADD_BYTE(CI_CTRL_FRM_HEAD);
	chksum += CI_CTRL_FRM_HEAD;

	CI_SEND_BUF_ADD_BYTE(cmd);
	chksum += cmd;

	CI_SEND_BUF_ADD_BYTE(3 * sizeof(u32));
	chksum += 3 * sizeof(u32);

	CI_SEND_BUF_ADD_BYTE((arg1 >> 0) & 0xFF);
	chksum += (arg1 >> 0) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg1 >> 8) & 0xFF);
	chksum += (arg1 >> 8) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg1 >> 16) & 0xFF);
	chksum += (arg1 >> 16) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg1 >> 24) & 0xFF);
	chksum += (arg1 >> 24) & 0xFF;

	CI_SEND_BUF_ADD_BYTE((arg2 >> 0) & 0xFF);
	chksum += (arg2 >> 0) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg2 >> 8) & 0xFF);
	chksum += (arg2 >> 8) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg2 >> 16) & 0xFF);
	chksum += (arg2 >> 16) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg2 >> 24) & 0xFF);
	chksum += (arg2 >> 24) & 0xFF;

	CI_SEND_BUF_ADD_BYTE((arg3 >> 0) & 0xFF);
	chksum += (arg3 >> 0) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg3 >> 8) & 0xFF);
	chksum += (arg3 >> 8) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg3 >> 16) & 0xFF);
	chksum += (arg3 >> 16) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg3 >> 24) & 0xFF);
	chksum += (arg3 >> 24) & 0xFF;

	CI_SEND_BUF_ADD_BYTE((chksum >> 0) & 0xFF);
	CI_SEND_BUF_ADD_BYTE((chksum >> 8) & 0xFF);

	return 0;
}

/**
 * @brief Build CI command with 2 arguments, first one is u32 type, second is u8 * array, which has arrlen bytes.
 *
 * @param cmd
 * @param arg
 * @param array
 * @param arrlen
 * @return 0 on success, others on failure.
 */
static s32 _ci_build_ctrl_frame_args_u32_array(u8 cmd, u32 arg, u8 *array, u8 arrlen)
{
	u16 chksum = 0;

	if (NULL == array) {
		return -1;
	}

	CI_SEND_BUF_CLEAR();

	CI_SEND_BUF_ADD_BYTE(CI_CTRL_FRM_HEAD);
	chksum += CI_CTRL_FRM_HEAD;

	CI_SEND_BUF_ADD_BYTE(cmd);
	chksum += cmd;

	CI_SEND_BUF_ADD_BYTE(4 + arrlen);
	chksum += 4 + arrlen;

	CI_SEND_BUF_ADD_BYTE((arg >> 0) & 0xFF);
	chksum += (arg >> 0) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg >> 8) & 0xFF);
	chksum += (arg >> 8) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg >> 16) & 0xFF);
	chksum += (arg >> 16) & 0xFF;
	CI_SEND_BUF_ADD_BYTE((arg >> 24) & 0xFF);
	chksum += (arg >> 24) & 0xFF;

	for (u8 i = 0; i < arrlen; i++) {
		CI_SEND_BUF_ADD_BYTE(array[i]);
		chksum += array[i];
	}

	CI_SEND_BUF_ADD_BYTE((chksum >> 0) & 0xFF);
	CI_SEND_BUF_ADD_BYTE((chksum >> 8) & 0xFF);

	return 0;
}

/**
 * @brief Dump array in hex format.
 *
 * @param title A description for the buffer.
 * @param buf
 * @param len
 */
static void dump_hex_array(const char *title, u8 *buf, u16 len)
{
	if (NULL != title) {
		printf("%s: \r\n", title);
	}

	for (u16 i = 0; i < len; i++) {
		printf(" %02X, ", *(buf + i));
		if (i % 16 == 15) {
			printf("\r\n");
		}
	}
	printf("\r\n");
}

/* Global Functions ------------------------------------------------------------------------------*/

/**
 * @defgroup CLI_CI_DBG_CMDS CI debug commands
 * @details CLI commands which are converted to CI form.
 * @{
 */

s32 cli_ci_dbg_reg_write(size_t argc, char **argv)
{
	logi("%s\r\n", __FUNCTION__);
	return 0;
}

/**
 * @brief Debug usage. Register read.
 *
 * @param argc
 * @param argv register address, such as 0x40103C00
 * @return s32 0 on success, others on failure.
 */
s32 cli_ci_dbg_reg_read(size_t argc, char **argv)
{
	u32 reg_addr = 0;
	u32 reg_val = 0;
	s32 ci_retry_times = 0;
	u8 *ci_recv_buf = NULL;
	u16 ci_recv_len = 0;
	u8 *p_val = NULL;

	if (argc > 1) {
		reg_addr = str2num(argv[1]);

		ci_port_reset();

		_ci_build_ctrl_frame_arg_u32(CI_REG_R, reg_addr);
		ci_send_bytes((u8 *)CI_SEND_BUF_GET_BUF(), CI_SEND_BUF_GET_SIZE());

		while (ci_retry_times++ < CI_RETRY_MAX) {
			if (ci_port_data_is_ready()) {
				ci_recv_buf = ci_port_get_buf();
				ci_recv_len = ci_port_get_buf_size();

				p_val = ci_recv_buf + 3;
				reg_val = p_val[0] | (p_val[1] << 8) | (p_val[2] << 16) | (p_val[3] << 24);
				cli_ci_dbg_reg_read_cb(reg_addr, reg_val);

				// dump_hex_array("REG Read", ci_recv_buf, ci_recv_len);

				break;
			}

			vTaskDelay(CI_RETRY_INTERVAL);
		}
	}

	return 0;
}

s32 cli_ci_dbg_mem_write(size_t argc, char **argv)
{
	logi("%s\r\n", __FUNCTION__);
	return 0;
}

/**
 * @brief
 * Usage: ci_dbg mem_r 0x20000000
 * @param argc
 * @param argv
 * @return s32
 */
s32 cli_ci_dbg_mem_read(size_t argc, char **argv)
{
	s32 ci_retry_times = 0;
	u8 *ci_recv_buf = NULL;
	u16 ci_recv_len = 0;
	u32 addr = 0;
	u32 val = 0;

	if (argc != 2) {
		loge("Usage: ci_dbg mem_r addr\r\n");
		return -1;
	}

	addr = str2num(argv[1]);

	ci_port_reset();

	_ci_build_ctrl_frame_arg_u32(CI_MEM_R, addr);
	ci_send_bytes((u8 *)CI_SEND_BUF_GET_BUF(), CI_SEND_BUF_GET_SIZE());

	while(ci_retry_times++ < CI_RETRY_MAX) {
		if (ci_port_data_is_ready()) {
			ci_recv_buf = ci_port_get_buf();
			ci_recv_len = ci_port_get_buf_size();

			// dump_hex_array("MEM Read", ci_recv_buf, ci_recv_len);

			val = U8_BYTE_STREM_TO_U32(ci_recv_buf + 3);
			cli_ci_dbg_mem_read_cb(addr, val);
			break;
		}
		vTaskDelay(CI_RETRY_INTERVAL);
	}

	return 0;
}

/**
 * @brief Read one word from flash offset, which must be a multiple of 4.
 * Usage:
 * ci_dbg flash_r <offset>
 * @param argc
 * @param argv
 * @return s32
 */
s32 cli_ci_dbg_flash_read(size_t argc, char **argv)
{
	s32 ci_retry_times = 0;
	u8 *ci_recv_buf = NULL;
	u16 ci_recv_len = 0;
	u32 offset = 0;
	const u32 len = 4; // 4 bytes

	u8  result_len = 0;
	u32 result_val = 0;

	if (argc != 2) {
		loge("Usage: ci_dbg flash_r <offset>\r\n");
		return -1;
	}

	offset = str2num(argv[1]);
	offset &= 0xFFFFFFFC;

	_ci_build_ctrl_frame_arg_u32(CI_FLASH_R, offset);

	ci_port_reset();
	ci_send_bytes((u8 *)CI_SEND_BUF_GET_BUF(), CI_SEND_BUF_GET_SIZE());

	while (ci_retry_times++ < CI_RETRY_MAX) {
		if (ci_port_data_is_ready()) {
			ci_recv_buf = ci_port_get_buf();
			ci_recv_len = ci_port_get_buf_size();

			// dump_hex_array("FLASH Read resp", ci_recv_buf, ci_recv_len);

			// TODO: 执行成功，返回结果有4个字节；执行失败，返回结果只有1个字节
			result_len = *(ci_recv_buf + CI_BUF_POS_PARALEN);
			if (result_len == 4) {
				result_val = U8_BYTE_STREM_TO_U32(ci_recv_buf + 3);
				cli_ci_dbg_flash_read_cb(offset, result_val);
			} else {
				// flash read error
				loge("%s: error\r\n", __FUNCTION__);
			}

			break;
		}

		vTaskDelay(CI_RETRY_INTERVAL);
	}

	return 0;
}

/**
 * @}
 */

/**
 * @defgroup CLI_CI_SYS CI system commands
 * @details CLI commands which are converted to CI form.
 * @{
 */

s32 cli_ci_sys_reset(size_t argc, char **argv)
{
	s32 ci_retry_times = 0;
	u8 *ci_recv_buf = NULL;
	u16 ci_recv_len = 0;

	ci_port_reset();

	_ci_build_ctrl_frame_arg_u8(CI_SYS_RESET, CI_SYS_RESET_ARG);
	ci_send_bytes((u8 *)CI_SEND_BUF_GET_BUF(), CI_SEND_BUF_GET_SIZE());

	while (ci_retry_times++ < CI_RETRY_MAX) {
		if (ci_port_data_is_ready()) {
			ci_recv_buf = ci_port_get_buf();
			ci_recv_len = ci_port_get_buf_size();

			// dump_hex_array("RESET resp", ci_recv_buf, ci_recv_len);
			break;
		}

		vTaskDelay(CI_RETRY_INTERVAL);
	}

	return 0;
}

s32 cli_ci_sys_version(size_t argc, char **argv)
{
	s32 ci_retry_times = 0;
	u8 *ci_buf = NULL;
	u16 ci_buf_len = 0;

	_ci_build_ctrl_frame_arg_none(CI_VER_GET);

	ci_port_reset();
	ci_send_bytes((u8 *)CI_SEND_BUF_GET_BUF(), CI_SEND_BUF_GET_SIZE());

	// get ci response
	while (ci_retry_times++ < CI_RETRY_MAX) {
		if (ci_port_data_is_ready()) {
			ci_buf = ci_port_get_buf();
			ci_buf_len = ci_port_get_buf_size();

			// dump_hex_array("VERSION resp", ci_buf, ci_buf_len);
			ci_ver_struct *ver = (ci_ver_struct *)(ci_buf + 3);
			cli_ci_sys_version_cb(ver);

			break;
		}
		vTaskDelay(CI_RETRY_INTERVAL);
	}

	return 0;
}

s32 cli_ci_sys_baudrate_get(size_t argc, char **argv)
{
	logi("%s\r\n", __FUNCTION__);
	return 0;
}

s32 cli_ci_sys_baudrate_set(size_t argc, char **argv)
{
	logi("%s\r\n", __FUNCTION__);
	return 0;
}

/**
 * @}
 */

/* DLD subcmds -----------------------------------------------------------------------------------*/

/**
 * @brief no arguments
 *
 * @param argc
 * @param argv
 * @return s32
 */
#if !defined(OTA_HOST_I2C_DEBUG)
s32 cli_ci_dld_start(size_t argc, char **argv)
{
	s32 ci_retry_times = 0;
	u8 *ci_recv_buf = NULL;
	u16 ci_recv_len = 0;

	_ci_build_ctrl_frame_arg_none(CI_DLD_START);

	ci_port_reset();
	ci_send_bytes((u8 *)CI_SEND_BUF_GET_BUF(), CI_SEND_BUF_GET_SIZE());

	while (ci_retry_times++ < CI_RETRY_MAX) {
		if (ci_port_data_is_ready()) {
			ci_recv_buf = ci_port_get_buf();
			ci_recv_len = ci_port_get_buf_size();

			// dump_hex_array("CI_DLD_START resp", ci_recv_buf, ci_recv_len);

			u8 result = *(ci_recv_buf + 3);

			cli_ci_dld_start_cb(result);
			break;
		}

		vTaskDelay(CI_RETRY_INTERVAL);
	}

	return 0;
}

#else
s32 cli_ci_dld_start(size_t argc, char **argv)
{
	s32 ci_retry_times = 0;
	u8 *ci_recv_buf = NULL;
	u16 ci_recv_len = 0;
	u8 err = 0u;
	u8 rd_data[16] = {0U};

	_ci_build_ctrl_frame_arg_none(CI_DLD_START);

	ci_port_reset();
	ci_send_bytes((u8 *)CI_SEND_BUF_GET_BUF(), CI_SEND_BUF_GET_SIZE());

	delay_ms(5);
	while (ci_retry_times++ < CI_RETRY_MAX) {
		printf("i2c_master_read_wait\r\n");
		err = i2c_master_read_wait(I2C_ID_0, 0x39u, rd_data, 6U);
		if (err == 0) {
			ci_recv_buf = rd_data;

			u8 result = *(ci_recv_buf + 3);

			cli_ci_dld_start_cb(result);
			break;
		}

		vTaskDelay(CI_RETRY_INTERVAL);
	}

	return 0;
}
#endif
/**
 * @}
 */
