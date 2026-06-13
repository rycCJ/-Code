/**
 *******************************************************************************
 * @file    ci_cmd.c
 * @author  Airtouch Software Team
 * @brief   Firmware Software version
 *******************************************************************************
 * @copyright Copyright (c) 2024, Airtouching Intelligence Technology.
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

#ifdef CORTEX_M0PLUS
#include "CMSDK_CM0plus.h"
#include "core_cm0plus.h"
#endif
#include "ci_para.h"
#include "chip_defs.h"
#include "jiffies.h"
#include "ci_main.h"
#include "ci_cmd.h"
#include "ci_dld.h"
#include "ci_port.h"
#include "ci_ulp.h"
#include "spi_flash_drv.h"
#include "pmu.h"
#include "mmdefs.h"
//#include "crc.h"
#include "string.h"
#include "common.h"
#include "atlog.h"
#include "radar.h"
#include "radar_mgr.h"
//#include "mdet_fmcw.h"
#include "hal_ls.h"
#include "hal_light.h"
#include "user_setting.h"
#include "hal_radar.h"
#include "cfg_radar_profile.h"
#include "version.h"


#ifdef CFG_CI

#define CI_CMD_TBL_NORMAL 0
#define CI_CMD_TBL_ULP    1

#if defined(CFG_APP_DASHCAM_ULP) || defined(CFG_APP_IPC_ULP) || defined(CFG_APP_PRESENCE_ULP) || \
        defined(CFG_APP_SENSOR_ULP)
#define CI_CMD_TBL_SEL CI_CMD_TBL_ULP
#else
#define CI_CMD_TBL_SEL CI_CMD_TBL_NORMAL
#endif

/**
 * @}
 */

/**
 * @defgroup CI_CMD_PRIVATE_CONSTANTS CI CMD Private Constants
 * @{
 */
// #define CI_DBG_EN

/**
 * Initial start address for programming, the program address will
 * be set by the function of prepare_download.
 */
#define PROG_SRAM_START_ADDR        0x20004000

#define MEM_READ_U32(addr)          (*(volatile u32*)(addr))
/**
 * @}
 */

typedef u8 (*func_ci_cmd_hdl) (const u8 *para, u8 len);

typedef struct {
	u8 cmdi;
	func_ci_cmd_hdl xhdl;
} ci_cmd_tbl_t;

static inline bool check_reg_addr(u32 addr)
{
	return ((addr >= MM_REG_START) && (addr <= MM_REG_END));
}
u16 get_check_code(const ci_ctrl_frm_t *p)
{
	u16 cc = 0;
	int i = 0;

	cc = p->head + (p->cmd_grp<<5 | p->cmd) + p->para_len;
	for (i = 0; i < p->para_len; i++) {
		cc += p->para[i];
	}

	return cc;
}

static void ci_write_frm(ci_ctrl_frm_t *p)
{
	u8 buf[200] = { 0 };

	u8 idx = 0;
	int i = 0;

	buf[idx++] = p->head;
	buf[idx++] = p->cmd_grp << 5 | p->cmd;
	buf[idx++] = p->para_len;
	for (i = 0; i < p->para_len; i++) {
		buf[idx++] = p->para[i];
	}

	p->check_code = get_check_code(p);

	/* check code low byte first */
	buf[idx++] = (u8)p->check_code;
	buf[idx++] = (u8)(p->check_code >> 8);

	ci_send_bytes(buf, idx);
}

void cmd_resp_para(u8 cmdi, u8 *para, u8 len)
{
	ci_ctrl_frm_t sfrm = { 0 };

	sfrm.head = 0x59;
	sfrm.cmd = cmdi & 0x1f;
	sfrm.cmd_grp = (cmdi >> 5) & 0x07;
	sfrm.para_len = len;
	if (len != 0) {
		sfrm.para = para;
	}

	ci_write_frm(&sfrm);
}


u8 ci_sys_reset(const u8 *p, u8 len)
{
	u8 mod = 0;
	u8 val = CI_ERR_NO;
	
	if ((p == 0) || (len == 0)) {
		val = CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_SYS_RESET, &val, 1);
		return 0xff;
	}

	mod = p[0];

	if (mod > 0) {
		cmd_resp_para(CI_SYS_RESET, &val, 1);
		delay_ms(1);

		/* CI executes only in FlashRun, which ensures that boot device must be set to Flash */
		pmu_set_bootmode(PMU_BOOTMODE_FLASH);

		NVIC_SystemReset();// need debug,for reason
	} else {
		val = CI_ERR_PARA_ERR;
		cmd_resp_para(CI_SYS_RESET, &val, 1);
	}

	return 0;
}

static u8 ci_uuid_get(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;
	u8 uuid[8];

	return ret;
}


static u8 ci_version_query_rsp(const u8 *p, u8 len)
{
	ci_ver_struct ver_rsp = {0};
	u8 ver_len = 0;

	ver_rsp.sw_ver_major = SW_VER_MAJOR;
	ver_rsp.sw_ver_minor = SW_VER_MINOR;
	ver_rsp.sw_ver_revision = SW_VER_REVISION;

#if defined(CUST_VER_MAJOR) && defined(CUST_VER_MINOR)
	ver_rsp.cust_ver_major = CUST_VER_MAJOR;
	ver_rsp.cust_ver_minor = CUST_VER_MINOR;
#endif

#if defined(HW_VER_MAJOR) && defined(HW_VER_MINOR)
	ver_rsp.hw_ver_major = HW_VER_MAJOR;
	ver_rsp.hw_ver_minor = HW_VER_MINOR;
#endif

	ver_len = sizeof(ci_ver_struct);
	cmd_resp_para(CI_VER_GET, (u8 *)&ver_rsp, (u8)ver_len);

	return 0u;
}

static const ci_cmd_tbl_t m_ci_cmd_tbl[] = {

	{CI_DLD_START,   ci_dld_start         },
	{CI_SYS_RESET,   ci_sys_reset         },
	{ CI_UUID_GET,   ci_uuid_get          },
	{ CI_VER_GET,    ci_version_query_rsp },
	{ 0xff, NULL },
};

#define CMD_TBL_SIZE		(sizeof(m_ci_cmd_tbl) / sizeof(ci_cmd_tbl_t))

u8 ci_cmd_proc(const ci_ctrl_frm_t *p)
{
	u8 i = 0;
	u8 cmdi = (p->cmd_grp << 5) |p->cmd;

	while (m_ci_cmd_tbl[i].cmdi != 0xffu) {
		if (m_ci_cmd_tbl[i].cmdi == cmdi) {
			if (m_ci_cmd_tbl[i].xhdl != NULL) {
				if (0u != (m_ci_cmd_tbl[i].xhdl)(p->para, p->para_len)) {
				}
			}
		}
		i++;
	}
	return 0;
}

u8 ci_frm_parser(ci_ctrl_frm_t *frm, u8 *buf)
{
	u8 ret = 0;
	u16 cc = 0;

	frm->head = buf[0];
	frm->cmd = buf[1]&0x1f;
	frm->cmd_grp = buf[1] >> 5;
	frm->para_len = buf[2];
	frm->para = &buf[3];
	frm->check_code = (buf[3+frm->para_len+1] << 8) | buf[3+frm->para_len];

	cc = get_check_code(frm);
	if (cc != frm->check_code) {
		ret = 1;
	}

	return ret;
}

u8 ci_get_resp(u8 cmd, u32 timeout)
{
	u8 ret = 0;

	while (timeout--) {
		if (ci_port_data_is_ready() == 1) {
			ci_ctrl_frm_t ci_frm;
			ret = ci_frm_parser(&ci_frm, ci_port_get_buf());
			if ((ci_frm.cmd_grp << 5 | ci_frm.cmd) == cmd) {
				if (ci_frm.para_len != 0) {
					ret = ci_frm.para[0];
					break;
				}
			}
			ci_port_reset();
		}
		delay_ms(1);
	}

	return ret;
}

#define RESP_PARA_MAX			1 /* fixed size: 1 bytes */

static u8 para_buf[RESP_PARA_MAX] = { 0 };
static ci_ctrl_frm_t m_resp_frm = {
	0, 0, 0, 0, para_buf, 0
};

u8 ci_resp_proc(const ci_ctrl_frm_t *p)
{
	u8 i = 0;

	m_resp_frm.head = p->head;
	m_resp_frm.cmd = p->cmd;
	m_resp_frm.cmd_grp = p->cmd_grp;
	m_resp_frm.para_len = p->para_len;

	for (i = 0; i < p->para_len && i < RESP_PARA_MAX; i++) {
		m_resp_frm.para[i] = p->para[i];
	}

	m_resp_frm.check_code = p->check_code;

	return 0;
}

#endif /* !CFG_CI */
