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

#include "ci_cmd.h"
#include "ci_port.h"
#include "efuse.h"

#if !defined(ULP_PROG_2)
#ifdef CORTEX_M0PLUS
#include "CMSDK_CM0plus.h"
#include "core_cm0plus.h"
#endif
#include "atlog.h"
#ifdef CFG_NO_RADAR_PROFILE
#include "cfg_radar_profile_temp.h"
#else
#include "cfg_radar_profile.h"
#endif
#include "chip_defs.h"
#include "ci_dld.h"
#include "ci_main.h"
#include "ci_para.h"
#include "ci_ulp.h"
#include "common.h"
#include "crc.h"
#include "hal_light.h"
#include "hal_ls.h"
#include "hal_radar.h"
#include "jiffies.h"
#include "mdet_fmcw.h"
#include "mmdefs.h"
#include "pmu.h"
#include "radar.h"
#include "radar_mgr.h"
#include "spi_flash_drv.h"
#include "string.h"
#include "target_config.h"
#include "user_setting.h"
#include "version.h"
#ifdef CFG_CI_MESH
#include "cimesh_api.h"
#endif
#ifdef CFG_APP_LIGHT
#include "app_light.h"
#endif
#ifdef CFG_APP_HTM
#include "app_htm.h"
#endif
#ifdef CFG_EOL_TESTMOD
#include "ci_eol.h"
#include "gpio.h"
#include "osal_time.h"
#include "radar.h"
#include "sys_data.h"
#endif
#ifdef CFG_APP_SENSOR_ULP
#include "app_sensor_ci.h"
#include "app_sensor_settings.h"
#endif

#ifdef CFG_APP_PRESENCE_ULP
#include "app_presence_ci.h"
#include "app_presence_settings.h"
#endif

#ifdef CFG_APP_XIAOMI_CASCADE
#include "ci_cascade.h"
#endif

#ifdef CFG_APP_IPC_ULP
#include "app_ipc_ci.h"
#endif
#endif /* !ULP_PROG_2 */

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
#if !defined(ULP_PROG_2)

/**
 * Initial start address for programming, the program address will
 * be set by the function of prepare_download.
 */
#define PROG_SRAM_START_ADDR 0x20004000

#define MEM_READ_U32(addr)   (*(volatile u32 *)(addr))
/**
 * @}
 */

typedef u8 (*func_ci_cmd_hdl)(const u8 *para, u8 len);

typedef struct {
	u8              cmdi;
	func_ci_cmd_hdl xhdl;
} ci_cmd_tbl_t;

typedef enum {
	CI_PROG_SRAM  = 0,
	CI_PROG_FLASH = 1
} ci_prog_mod_t;

typedef struct {
	u16 det_mot_min;
	u16 det_mot_max;
	u16 det_micro_min;
	u16 det_micro_max;
	u16 det_bhr_min;
	u16 det_bhr_max;
	u16 det_swp_bw;
} mdet_bound_cfg;

typedef struct {
	u16 mot_det_sta;
	u16 mot_det_sto;
	u8  mot_det_sl;
	u8  max_mov_sen_lv;

	u16 micro_det_sta;
	u16 micro_det_sto;
	u8  micro_det_sl;
	u8  reserved1;

	u16 bhr_det_sta;
	u16 bhr_det_sto;
	u8  bhr_det_sl;
	u8  max_bhr_sen_lv;
} mdet_default_cfg;

typedef struct {
	u16 freq_start;
	u16 bandwidth;
	u8  antenna_t;
	u8  antenna_r;
	u16 chirp_num;
	u16 chirp_size;
	u8  sample_rate;
	u8  reserved0;
} radar_cfg_info_struct;

/* CI User Setting ------------------------------------------------------------------------------*/
#ifdef CFG_USER_SETTING

#define RAD_DET_MOT_STA   0
#define RAD_DET_MOT_STO   650
#define RAD_DET_MOT_SL    2

#define RAD_DET_MICRO_STA 0
#define RAD_DET_MICRO_STO 600
#define RAD_DET_MICRO_SL  2

#define RAD_DET_BHR_STA   0
#define RAD_DET_BHR_STO   600
#define RAD_DET_BHR_SL    1

static volatile ci_setting_cfg_t m_setting_cfg = {
    .save_flag = 0,
    .lot_s     = PARA_LIGHT_ON_TIME_MS / 1000,
    .rdr_onoff = 1u,
#ifdef CFG_CUST_VATTI
    .ci_bdr = 9600,
#else
    .ci_bdr = UART_CI_BAUDRATE,
#endif

#ifdef CFG_LS
    .lux = PARA_LS_THRESHOLD,
#endif

    .mot_det_sta = RAD_DET_MOT_STA,
    .mot_det_sto = RAD_DET_MOT_STO,
    .mot_det_sl  = RAD_DET_MOT_SL,

#ifdef CFG_PRESENCE_DET
    .bhr_dist_lv = PARA_BHR_DIST_LV,
    .bhr_det_sta = RAD_DET_BHR_STA,
    .bhr_det_sto = RAD_DET_BHR_STO,
    .bhr_det_sl  = RAD_DET_BHR_SL,
#endif

#if defined(CFG_APP_HANDSWEEP)
    .handsweep_range = HSP_RANGE,
    .handsweep_sweep = HSP_SWEEP,
    .handsweep_angle = HSP_ANGLE,
    .hsp_per_range   = HSP_PER_RANGE,
    .hsp_per_lev     = HSP_PER_LEV,
#endif

#ifdef CFG_APP_MULTITARGET
    .move_thre  = 78125 >> 1,
    .keep_time  = 60,
    .micro_ssty = 1,
    .bhr_thre   = 500000,
    .bhr_onoff  = 1,
    .angle_max  = 65,
    .dis_max    = 9,
    .tar_num    = 3,
#endif

};

typedef struct {
	const char *name;
	u8          val_len;
	u16         offset;
} setting_cfg_item_t;

static const setting_cfg_item_t m_setting_cfg_items[] = {
    {CI_CFG_SAVE_NAME,       1u, offsetof(ci_setting_cfg_t, save_flag)      },
    {CI_LOT_NAME,            2u, offsetof(ci_setting_cfg_t, lot_s)          },

    {CI_RADAR_ONOFF_NAME,    1u, offsetof(ci_setting_cfg_t, rdr_onoff)      },
    {CI_BDR_NAME,            4u, offsetof(ci_setting_cfg_t, ci_bdr)         },

#ifdef CFG_LS
    {CI_LUX_NAME,            2u, offsetof(ci_setting_cfg_t, lux)            },
#endif

    {CI_DET_MOT_START,       2u, offsetof(ci_setting_cfg_t, mot_det_sta)    },
    {CI_DET_MOT_STOP,        2u, offsetof(ci_setting_cfg_t, mot_det_sto)    },
    {CI_DET_SSTV_LEV,        1u, offsetof(ci_setting_cfg_t, mot_det_sl)     },

#ifdef CFG_MICRO_DET
    {CI_DET_MICRO_MOT_START, 2u, offsetof(ci_setting_cfg_t, micro_det_sta)  },
    {CI_DET_MICRO_MOT_STOP,  2u, offsetof(ci_setting_cfg_t, micro_det_sto)  },
    {CI_DET_MICRO_SSTV_LEV,  1u, offsetof(ci_setting_cfg_t, micro_det_sl)   },
#endif

#ifdef CFG_PRESENCE_DET
    {CI_BHR_DIST_NAME,       1u, offsetof(ci_setting_cfg_t, bhr_dist_lv)    },
    {CI_DET_BHR_START,       2u, offsetof(ci_setting_cfg_t, bhr_det_sta)    },
    {CI_DET_BHR_STOP,        2u, offsetof(ci_setting_cfg_t, bhr_det_sto)    },
    {CI_DET_BHR_SSTV_LEV,    1u, offsetof(ci_setting_cfg_t, bhr_det_sl)     },
#endif

#ifdef CFG_APP_HANDSWEEP
    {HAND_RANGE,             4u, offsetof(ci_setting_cfg_t, handsweep_range)},
    {HAND_SWEEP,             4u, offsetof(ci_setting_cfg_t, handsweep_sweep)},
    {HAND_ANGLE,             4u, offsetof(ci_setting_cfg_t, handsweep_angle)},
    {HADN_PER_RANGE,         4u, offsetof(ci_setting_cfg_t, hsp_per_range)  },
    {HAND_PER_LEVEL,         4u, offsetof(ci_setting_cfg_t, hsp_per_lev)    },
#endif
};
#endif /* !CFG_USER_SETTING */

/* Cmd Functions ------------------------------------------------------------------------------*/
static inline bool check_reg_addr(u32 addr)
{
	return ((addr >= MM_REG_START) && (addr <= MM_REG_END));
}

void *ci_user_setting_ctx_get(void)
{
	return (void *)&m_setting_cfg;
}

static u8 ci_set_baud(const u8 *p, u8 len)
{
	u32 baudrate = 0;
	u32 val      = 0;

	if ((p == 0) || (len < 4)) {
		val = CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_SET_BAUD, (u8 *)&val, 1);
		return 0xff;
	}

	baudrate = (u32)(p[3] << 24 | p[2] << 16 | p[1] << 8 | p[0]);

	cmd_resp_para(CI_SET_BAUD, (u8 *)&val, 1);

#ifdef CFG_USER_SETTING
	m_setting_cfg.ci_bdr = baudrate;
#endif

	uart_baudrate_reset(UART_CI_PORT, baudrate);

	return 0;
}

static u8 ci_reg_w(const u8 *p, u8 len)
{
	u32 reg      = 0;
	u32 val      = 0;
	u8  ret_para = CI_ERR_NO;

	if ((p == 0) || (len < 8)) {
		val = CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_REG_W, (u8 *)&val, 1);
		return 0xff;
	}

	/* little-endian. */
	reg = (u32)(p[3] << 24 | p[2] << 16 | p[1] << 8 | p[0]);
	val = (u32)(p[7] << 24 | p[6] << 16 | p[5] << 8 | p[4]);

#ifdef CI_DBG_EN
	printf("\r\nci_reg_w: 0x%x, 0x%x", reg, val);
#endif

	if (check_reg_addr(reg)) {
		*((volatile u32 *)reg) = val;
	}

	cmd_resp_para(CI_REG_W, &ret_para, 1);

	return 0;
}

static u8 ci_reg_r(const u8 *p, u8 len)
{
	u32 reg = 0;
	u32 val = 0;

	if ((p == 0) || (len < 4)) {
		val = CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_REG_R, (u8 *)&val, 1);
		return 0xff;
	}

	reg = (u32)(p[3] << 24 | p[2] << 16 | p[1] << 8 | p[0]);

#ifdef CI_DBG_EN
	printf("\r\nci_reg_r: 0x%x", reg);
#endif

	if (check_reg_addr(reg)) {
		val = *((volatile u32 *)reg);
	}

	cmd_resp_para(CI_REG_R, (u8 *)&val, 4);

	return 0;
}

static u8 ci_cfg_paras_get(const u8 *p, u8 len)
{
	u8 select  = p[0];
	u8 ret_val = 0u;
	switch (select) {
	case 0:
		ret_val = (efuse_read_byte(0) >> 5);
		break;
	default:
		break;
	}
	cmd_resp_para(CI_CFG_PARA_GET, (u8 *)&ret_val, 1);

	return 0;
}

static u8 ci_mem_w(const u8 *p, u8 len)
{
	u32 addr     = 0;
	u32 val      = 0;
	u8  ret_para = CI_ERR_NO;

	if ((p == 0) || (len < 8)) {
		val = CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_MEM_W, (u8 *)&val, 1);
		return 0xff;
	}

	addr = (u32)(p[3] << 24 | p[2] << 16 | p[1] << 8 | p[0]);
	val  = (u32)(p[7] << 24 | p[6] << 16 | p[5] << 8 | p[4]);

#ifdef CI_DBG_EN
	printf("\r\nci_mem_w: 0x%x, 0x%x", addr, val);
#endif

	*((u32 *)addr) = val;

	cmd_resp_para(CI_MEM_W, &ret_para, 1);

	return 0;
}

static u8 ci_mem_r(const u8 *p, u8 len)
{
	u32 addr = 0;
	u32 val  = 0;

	if ((p == 0) || (len < 4)) {
		val = CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_MEM_R, (u8 *)&val, 1);
		return 0xff;
	}

	addr = (u32)(p[3] << 24 | p[2] << 16 | p[1] << 8 | p[0]);

#ifdef CI_DBG_EN
	printf("\r\nci_mem_r: 0x%x", addr);
#endif

	val = MEM_READ_U32(addr);
	cmd_resp_para(CI_MEM_R, (u8 *)&val, 4);

	return 0;
}

static u8 ci_flash_w(const u8 *p, u8 len)
{
	u32       addr      = 0;
	u32       pack_size = len - 4;
	u32       val;
	const u8 *pbuf     = p + 4;
	u8        ret_para = CI_ERR_NO;

	if ((p == 0) || (len < 8)) {
		val = CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_FLASH_W, (u8 *)&val, 1);
		return 0xff;
	}

	addr = (u32)(p[3] << 24 | p[2] << 16 | p[1] << 8 | p[0]);

#ifdef CI_DBG_EN
	printf("\r\nci_flash_w: 0x%x, 0x%x", addr, pack_size);
#endif

	spi_flash_write(addr, pack_size, &val, pbuf);

	cmd_resp_para(CI_FLASH_W, &ret_para, 1);

	return 0;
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

#ifdef CI_DBG_EN
	printf("\r\nci_sys_reset, 0x%x", mod);
#endif

	if (mod > 0) {
		cmd_resp_para(CI_SYS_RESET, &val, 1);
		delay_ms(10);
        
        radar_frame_stop();//停止扫频        
        __NVIC_DisableAllIRQs();//禁止所有NVIC中断
        critical_section_start();//禁止总中断
        sysClkReset();//恢复系统时钟
		pmu_set_bootmode(PMU_BOOTMODE_INIT);//从BootRom启动，启动后支持用AT_download_tool.exe下载固件
		//pmu_set_bootmode(PMU_BOOTMODE_FLASH);//跳过BootRom直接从Flash启动

		NVIC_SystemReset();
	} else {
		val = CI_ERR_PARA_ERR;
		cmd_resp_para(CI_SYS_RESET, &val, 1);
	}

	return 0;
}

static u8 do_erase_flash(const u8 *p, u8 len)
{
	u32 start_sec = 0x0;
	u32 sec_num   = 0;
	u8  val       = CI_ERR_NO;

	if ((p == 0) || (len < 4)) {
		val = CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_DO_ERASE_FLS, &val, 1);
		return 0xff;
	}

	start_sec = (u32)((p[1] << 8) | p[0]);
	sec_num   = (u32)((p[3] << 8) | p[2]);

	if ((sec_num > 0) && (sec_num < 0xffff)) {
		/* convert to addr. */
		start_sec *= FLASH_ERASE_UNIT;
		sec_num   *= FLASH_ERASE_UNIT;
		sec_num   += start_sec;

		spi_flash_erase(start_sec, sec_num);
	} else if (sec_num == 0xffff) {
		spi_flash_erase(0x0, FLASH_MAX_SIZE);
	}

	cmd_resp_para(CI_DO_ERASE_FLS, &val, 1);

	return 0;
}

static u8 ci_reg_w_ext(const u8 *p, u8 len)
{
	u32 reg      = 0;
	u64 val      = 0;
	u8  ret_para = CI_ERR_NO;
	u8  w_size   = 0;

	if ((p == 0) || (len < 6)) {
		val = CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_REG_W_EXT, (u8 *)&val, 1);
		return 0xff;
	}

	/* little-endian. */
	w_size = p[0];
	reg    = (u32)(p[4] << 24 | p[3] << 16 | p[2] << 8 | p[1]);
	switch (w_size) {
	case 1: /* u8 */
		val = (p[5]) & 0xffull;
		MEM8_WRITE(reg, (u8)val);
		break;
	case 2: /* u16 */
		val = (u64)(p[6] << 8 | p[5]) & 0xffffull;
		MEM16_WRITE(reg, (u16)val);
		break;
	case 4: /* u32 */
		val = (u64)(p[8] << 24 | p[7] << 16 | p[6] << 8 | p[5]) & 0xffffffffull;
		MEM_WRITE(reg, (u32)val);
		break;
	case 8: /* u64 */
		val  = (u64)(p[8] << 24 | p[7] << 16 | p[6] << 8 | p[5]) & 0xffffffffull;
		val |= ((u64)p[12] << 56 | (u64)p[11] << 48 | (u64)p[10] << 40 | (u64)p[9] << 32);
		MEM64_WRITE(reg, val);
		break;
	default:
		ret_para = CI_ERR_PARA_LEN_INVLD;
		break;
	}

#ifdef CI_DBG_EN
	printf("\r\n ci_reg_w_ext: 0x%x, 0x%x%x", reg, (u32)(val >> 32), (u32)val);
#endif

	cmd_resp_para(CI_REG_W_EXT, &ret_para, 1);

	return 0;
}

static u8 ci_reg_r_ext(const u8 *p, u8 len)
{
	u32 reg    = 0;
	u64 val    = 0;
	u8  r_size = 0;

	if ((p == 0) || (len < 5)) {
		val = CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_REG_R_EXT, (u8 *)&val, 1);
		return 0xff;
	}

	/* little-endian. */
	r_size = p[0];
	reg    = (u32)(p[4] << 24 | p[3] << 16 | p[2] << 8 | p[1]);
	switch (r_size) {
	case 1: /* u8 */
		val = MEM8_READ(reg) & 0xffull;
		break;
	case 2: /* u16 */
		val = MEM16_READ(reg) & 0xffffull;
		break;
	case 4: /* u32 */
		val = MEM_READ(reg) & 0xffffffffull;
		break;
	case 8: /* u64 */
		val = MEM64_READ(reg);
		break;
	default:
		r_size = 4;
		val    = 0xefefefef;
		break;
	}

#ifdef CI_DBG_EN
	printf("\r\n ci_reg_r_ext: 0x%x", reg);
#endif

	cmd_resp_para(CI_REG_R_EXT, (u8 *)&val, r_size);

	return 0;
}

#if CI_CMD_TBL_SEL == CI_CMD_TBL_NORMAL

static u8 ci_mdet_info_log_rsp(const u8 *p, u8 len)
{
	UNUSED(*p);
	UNUSED(len);
	u8              size     = 0;
	fmcw_det_info_t det_info = {0};

	radar_mgr_mdet_info_get(&det_info);
	size = sizeof(fmcw_det_info_t);
	cmd_resp_para(CI_MDET_INFO, (u8 *)&det_info, size);

	return 0u;
}
#endif /* CI_CMD_TBL_SEL == CI_CMD_TBL_NORMAL */

static u8 ci_uuid_get(const u8 *p, u8 len)
{
	u8 ret = CI_ERR_NO;
	u8 uuid[8];

	if ((NULL == p) || (0 != len)) {
		return CI_ERR_PARA_LEN_INVLD;
	}
	radar_drv_get_uuid(uuid);
	cmd_resp_para(CI_UUID_GET, (u8 *)uuid, sizeof(uuid));
	return ret;
}

static u8 ci_compltm_get(const u8 *p, u8 len)
{
	u8 rsp_data[32];

	if ((NULL == p) || (0u != len)) {
		return CI_ERR_PARA_LEN_INVLD;
	}
	memset(rsp_data, 0, sizeof(rsp_data));
	sprintf((char *)rsp_data, "%s %s", __DATE__, __TIME__);
	cmd_resp_para(CI_HOST_COMPLTM_GET, rsp_data, sizeof(rsp_data));
	return CI_ERR_NO;
}

#ifdef CFG_RADAR_STAGE_SUPPORT
static u8 ci_mdet_info_pwr_rsp(const u8 *p, u8 len)
{
	UNUSED(len);
	mdet_set_m_info_onoff_pwr_flag(p[0]);

#ifdef CI_DBG_EN
	printf("\r\n info_onoff_pwr_flag: 0x%x", mdet_get_m_info_onoff_pwr_flag());
#endif
	return 0u;
}
#endif /* #ifdef CFG_RADAR_STAGE_SUPPORT */

static u8 ci_alg_type_query_rsp(const u8 *p, u8 len)
{
	UNUSED(*p);
	UNUSED(len);
	u8 type = 2;

	cmd_resp_para(CI_ALG_TYPE_QUERY, (u8 *)&type, 1);
	return 0;
}

static u16 count_used_bw(radar_chirp_profile_t chirp_cfg)
{
	u32 used_bw       = chirp_cfg.rise_step_freq_khz * chirp_cfg.rise_step_num / 1000;
	u32 sample_points = 1202 * chirp_cfg.rise_step_num * 104 / 1000000;
	used_bw           = 256000 / sample_points * used_bw / 1000;

	return (u16)used_bw;
}

static u8 ci_mdet_get_bound_value(const u8 *p, u8 len)
{
	UNUSED(*p);
	UNUSED(len);
#ifdef CFG_APP_LIGHT
	mdet_bound_cfg cfg = {0};
	cfg.det_mot_min    = RAD_DET_DIST_START;
	cfg.det_mot_max    = RAD_DET_MOT_MAX;

	cfg.det_micro_min = RAD_DET_DIST_START;
	cfg.det_micro_max = RAD_DET_MICRO_MAX;

	cfg.det_bhr_min = RAD_DET_DIST_START;
	cfg.det_bhr_max = RAD_DET_BHR_MAX;

	radar_chirp_profile_t chirp_cfg = RADAR_PRF_CHIRP_7;
	u16                   bw        = count_used_bw(chirp_cfg); // used bw, unit MHz
	cfg.det_swp_bw                  = bw;

	cmd_resp_para(CI_MDET_BOUND_CFG_GET, (u8 *)&cfg, sizeof(mdet_bound_cfg));
#endif
	return 0;
}

#if CI_CMD_TBL_SEL == CI_CMD_TBL_NORMAL
static u8 ci_mdet_get_default_value(const u8 *p, u8 len)
{
	UNUSED(*p);
	UNUSED(len);
	mdet_default_cfg cfg = {0};

	cfg.micro_det_sl = 0xff; // set micro to invalid value
	cfg.bhr_det_sl   = 0xff; // set bhr to invalid value

	cfg.mot_det_sta    = radar_mgr_mdet_undet_delta_get();
	cfg.mot_det_sto    = radar_mgr_mdet_delta_get();
	cfg.mot_det_sl     = radar_mgr_mdet_sen_lev_get();
	cfg.max_mov_sen_lv = radar_max_mov_sen_lev_get();
	cfg.max_bhr_sen_lv = radar_max_bhr_sen_lev_get();

#if defined(CFG_USER_SETTING)
	m_setting_cfg.mot_det_sta = cfg.mot_det_sta;
	m_setting_cfg.mot_det_sto = cfg.mot_det_sto;
	m_setting_cfg.mot_det_sl  = cfg.mot_det_sl;

#ifdef CFG_PRESENCE_DET
	m_setting_cfg.bhr_det_sta = cfg.bhr_det_sta = radar_mgr_bhr_undet_delta_get();
	m_setting_cfg.bhr_det_sto = cfg.bhr_det_sto = radar_mgr_bhr_delta_get();
	m_setting_cfg.bhr_det_sl = cfg.bhr_det_sl = radar_mgr_bhr_sen_lev_get();
#endif

#endif /* !CFG_USER_SETTING */

	cmd_resp_para(CI_MDET_DEFAULT_CFG_GET, (u8 *)&cfg, sizeof(mdet_default_cfg));
	return 0u;
}

static u8 ci_mdet_delta_set(const u8 *p, u8 len)
{
	u8  ret, ret_para;
	u16 val;

	if ((p == NULL) || (len != 2u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		val = (u16)(((u16)p[1] << 8) | p[0]);
		radar_mgr_mdet_delta_set(val);
#ifdef CFG_USER_SETTING
		m_setting_cfg.mot_det_sto = val;
#endif
		ret_para = (u8)CI_ERR_NO;
		ret      = 0u;
	}

	cmd_resp_para(CI_MDET_DELTA_SET, &ret_para, 1u);

	return ret;
}

static u8 ci_mdet_undet_delta_set(const u8 *p, u8 len)
{
	u8  ret, ret_para;
	u16 val = 0;

	if ((p == NULL) || (len != 2u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		val = (u16)(((u16)p[1] << 8) | p[0]);
		radar_mgr_mdet_undet_delta_set(val);
#ifdef CFG_USER_SETTING
		m_setting_cfg.mot_det_sta = val;
#endif
		ret_para = (u8)CI_ERR_NO;
		ret      = 0u;
	}

	cmd_resp_para(CI_MDET_UNDET_DELTA_SET, &ret_para, 1u);
	return ret;
}

static u8 ci_mdet_gain_lev_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;

	if ((p == NULL) || (len != 1u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		u8 max_lev = radar_max_mov_sen_lev_get();
		if (p[0] >= max_lev) {
			ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
			ret      = 0xFFu;
		} else {
			radar_mgr_mdet_sen_lev_set(p[0]);
#ifdef CFG_USER_SETTING
			m_setting_cfg.mot_det_sl = p[0];
#endif
			ret_para = (u8)CI_ERR_NO;
			ret      = 0u;
		}
	}

	cmd_resp_para(CI_MDET_SSTV_LEV_SET, &ret_para, 1u);
	return ret;
}

#ifdef CFG_PRESENCE_DET
static u8 ci_bhr_undet_delta_set(const u8 *p, u8 len)
{
	u8  ret, ret_para;
	u16 val;

	if ((p == NULL) || (len < 1u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		val = (u16)(((u16)p[1] << 8) | p[0]);
		radar_mgr_bhr_undet_delta_set(val);
#ifdef CFG_USER_SETTING
		m_setting_cfg.bhr_det_sta = val;
#endif
		ret_para = (u8)CI_ERR_NO;
		ret      = 0u;
	}

	cmd_resp_para(CI_BHR_UNDET_DELTA_SET, &ret_para, 1u);
	return ret;
}

static u8 ci_bhr_delta_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;

	if ((p == NULL) || (len < 1u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		u16 val = (u16)((u16)p[1] << 8) | p[0];
		radar_mgr_bhr_delta_set(val);
#ifdef CFG_USER_SETTING
		m_setting_cfg.bhr_det_sto = val;
#endif
		ret_para = (u8)CI_ERR_NO;
		ret      = 0u;
	}

	cmd_resp_para(CI_BHR_DELTA_SET, &ret_para, 1u);
	return ret;
}

static u8 ci_bhr_gain_lev_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;

	if ((p == NULL) || (len != 1u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		u8 max_lev = radar_max_bhr_sen_lev_get();
		if (p[0] >= max_lev) {
			ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
			ret      = 0xFFu;
		} else {
			radar_mgr_bhr_sen_lev_set(p[0]);
#ifdef CFG_USER_SETTING
			m_setting_cfg.bhr_det_sl = p[0];
#endif
			ret_para = (u8)CI_ERR_NO;
			ret      = 0u;
		}
	}

	cmd_resp_para(CI_BHR_SSTV_SET, &ret_para, 1u);
	return ret;
}

static u8 ci_bhr_dist_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;

	if ((p == NULL) || (len < 1u) || (p[0] >= RAD_BHR_DIST_LV_MAX)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_mgr_bhr_user_cfg_set(p[0]);
#ifdef CFG_USER_SETTING
		m_setting_cfg.bhr_dist_lv = p[0];
#endif
		ret_para = (u8)CI_ERR_NO;
		ret      = 0u;
	}

	cmd_resp_para(CI_BHR_DIST_SET, &ret_para, 1u);
	return ret;
}

static u8 ci_bhr_dist_get(const u8 *p, u8 len)
{
	u8 ret_para;

	(void)*p;
	(void)len;
	ret_para = radar_mgr_bhr_user_cfg_get();
	cmd_resp_para(CI_BHR_DIST_GET, &ret_para, 1u);

	return 0u;
}
#endif /* !CFG_PRESENCE_DET */

static u8 ci_mdet_delta_get(const u8 *p, u8 len)
{
	u16 val;
	u8  buf[2];

	(void)*p;
	(void)len;
	val    = radar_mgr_mdet_delta_get();
	buf[0] = (u8)(val & 0x00FFu);
	buf[1] = (u8)((val & 0xFF00u) >> 8);

	cmd_resp_para(CI_MDET_DELTA_GET, buf, 2u);

	return 0u;
}

static u8 ci_radar_param_cfg_set(const u8 *p, u8 len)
{
	u8  ret      = CI_ERR_NO;
	u8  chirp_id = 0u, param = 0u;
	u32 val = 0;

	if ((p == NULL) || (len != 5)) {
		ret = (u8)CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_RADAR_PARAM_CFG_SET, &ret, 1u);
		return ret;
	}

	param = p[0];
	val   = (u32)(p[4] << 24 | p[3] << 16 | p[2] << 8 | p[1]);

	if (param < RADAR_PRM_QTY) {
		hal_radar_param_set(param, val);
	} else if (0x64 <= param) {
		param    -= 0x64;
		chirp_id  = (val >> 28) & 0x0F;
		val      &= 0x0FFFFFFF; // clear the chirp_id bits
		hal_radar_wave_param_set(param, chirp_id, val);
	} else {
		ret = (u8)CI_ERR_PARA_LEN_INVLD;
	}

	cmd_resp_para(CI_RADAR_PARAM_CFG_SET, &ret, 1u);
	return ret;
}

static u8 ci_radar_param_cfg_get(const u8 *p, u8 len)
{
	u8  ret      = CI_ERR_NO;
	u8  chirp_id = 0u, param = 0u;
	u32 val    = 0;
	u8  buf[5] = {0};

	if (len != 2u || p == NULL) {
		ret = (u8)CI_ERR_PARA_LEN_INVLD;
		cmd_resp_para(CI_RADAR_PARAM_CFG_GET, &ret, 1u);
		return ret;
	}
	param    = p[0];
	chirp_id = p[1];

	if (param < RADAR_PRM_QTY) {
		hal_radar_param_get(param, &val);
	} else if (0x64 <= param) {
		param -= 0x64;
		hal_radar_wave_param_get(param, chirp_id, &val);
		val = ((chirp_id & 0xf) << 28) | val;
	} else {
	}

	buf[0] = p[0];
	buf[1] = (u8)(val & 0xFFu);
	buf[2] = (u8)((val >> 8) & 0xFFu);
	buf[3] = (u8)((val >> 16) & 0xFFu);
	buf[4] = (u8)((val >> 24) & 0xFFu);
	cmd_resp_para(CI_RADAR_PARAM_CFG_GET, buf, sizeof(buf));
	return ret;
}

#ifdef CFG_APP_HANDSWEEP
static u8 ci_hsp_range_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	if (p == NULL || len != 1u || p[0] >= 3u) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_fmcw_md_param_special_cfg(MD_HANDSWEEP_RB_DELTA, p[0]);
		m_setting_cfg.handsweep_range = p[0];
		ret_para                      = (u8)CI_ERR_NO;
		ret                           = 0u;
	}

	cmd_resp_para(CI_HSP_RANGE_SET, &ret_para, 1u);
	return ret;
}

static u8 ci_hsp_range_get(const u8 *p, u8 len)
{
	u8 ret_para;
	(void)*p;
	(void)len;
	ret_para = m_setting_cfg.handsweep_range;
	cmd_resp_para(CI_HSP_RANGE_GET, &ret_para, 1u);

	return 0u;
}

static u8 ci_hsp_sweep_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	if (p == NULL || len != 1u) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_fmcw_md_param_special_cfg(MD_HANDSWEEP_VB_DELTA, p[0]);
		m_setting_cfg.handsweep_sweep = p[0];
		ret_para                      = (u8)CI_ERR_NO;
		ret                           = 0u;
	}

	cmd_resp_para(CI_HSP_SWEEP_SET, &ret_para, 1u);
	return ret;
}

static u8 ci_hsp_sweep_get(const u8 *p, u8 len)
{
	u8 ret_para;
	(void)*p;
	(void)len;
	ret_para = m_setting_cfg.handsweep_sweep;
	cmd_resp_para(CI_HSP_SWEEP_GET, &ret_para, 1u);

	return 0u;
}

static u8 ci_hsp_angle_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	if (p == NULL || len != 1u || p[0] > 0x96) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_fmcw_md_param_special_cfg(MD_HANDSWEEP_ANGLE_DELTA, p[0]);
		m_setting_cfg.handsweep_angle = p[0];
		ret_para                      = (u8)CI_ERR_NO;
		ret                           = 0u;
	}

	cmd_resp_para(CI_HSP_ANGLE_SET, &ret_para, 1u);
	return ret;
}

static u8 ci_hsp_angle_get(const u8 *p, u8 len)
{
	u8 ret_para;
	(void)*p;
	(void)len;
	ret_para = m_setting_cfg.handsweep_angle;
	cmd_resp_para(CI_HSP_ANGLE_GET, &ret_para, 1u);

	return 0u;
}

static u8 ci_hsp_per_range_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	if (p == NULL || len != 1u || p[0] > 190) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_fmcw_md_param_special_cfg(MD_HANDSWEEP_MICROMOVE_RB_DELTA, p[0] * 100);
		m_setting_cfg.hsp_per_range = p[0];
		ret_para                    = (u8)CI_ERR_NO;
		ret                         = 0u;
	}

	cmd_resp_para(CI_HSP_PER_RANGE_SET, &ret_para, 1u);
	return ret;
}

static u8 ci_hsp_per_range_get(const u8 *p, u8 len)
{
	u8 ret_para;
	(void)*p;
	(void)len;
	ret_para = m_setting_cfg.hsp_per_range;
	cmd_resp_para(CI_HSP_PER_RANGE_GET, &ret_para, 1u);

	return 0u;
}

static u8 ci_hsp_per_lev_set(const u8 *p, u8 len)
{
	u8  ret, ret_para;
	u16 lev = 0;
	if (p == NULL || len != 2u || ((p[1] << 8 | p[0]) > 0xC350) || ((p[1] << 8 | p[0]) < 0x1F4)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		lev = p[1] << 8 | p[0];
		radar_fmcw_md_param_special_cfg(MD_HANDSWEEP_MICROMOVE_BGNOISE_DELTA, lev);
		m_setting_cfg.hsp_per_lev = lev;
		ret_para                  = (u8)CI_ERR_NO;
		ret                       = 0u;
	}

	cmd_resp_para(CI_HSP_PER_LEV_SET, &ret_para, 1u);
	return ret;
}

static u8 ci_hsp_per_lev_get(const u8 *p, u8 len)
{
	u8 ret_para[2];
	(void)*p;
	(void)len;
	ret_para[0] = m_setting_cfg.hsp_per_lev & 0xFF;
	ret_para[1] = (m_setting_cfg.hsp_per_lev >> 8) & 0xFF;
	cmd_resp_para(CI_HSP_PER_LEV_GET, ret_para, 2u);

	return 0u;
}
#endif
#endif /* CI_CMD_TBL_SEL == CI_CMD_TBL_NORMAL */

/**
 * @brief Set lighting duration, unit: S
 *
 * @param p
 * @param len
 * @return u8
 */
static u8 ci_lot_set(const u8 *p, u8 len)
{
	u8 ret = 0;
#ifdef CFG_APP_LIGHT
	u8  ret_para;
	u16 lot;

	if ((p == NULL) || (len != 2u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		lot = (u16)((u16)p[1] << 8) | p[0];
		lot = (lot == 0u) ? 1u : lot;
#ifdef CFG_APP_LIGHT
		app_light_set_lot((u32)lot * 1000u);
#endif
#ifdef CFG_USER_SETTING
		m_setting_cfg.lot_s = lot;
#endif
		ret_para = (u8)CI_ERR_NO;
		ret      = 0u;
	}

	cmd_resp_para(CI_LOT_SET, &ret_para, 1u);
#endif /* !CFG_APP_LIGHT */
	return ret;
}

static u8 ci_lot_get(const u8 *p, u8 len)
{
#ifdef CFG_APP_LIGHT
	u32 lot;
	u8  buf[2];

	(void)*p;
	(void)len;
	lot     = app_light_get_lot();
	lot    /= 1000u;
	buf[0]  = (u8)(lot & 0x00FFu);
	buf[1]  = (u8)(lot >> 8);

	cmd_resp_para(CI_LOT_GET, buf, 2u);
#endif
	return 0u;
}

#ifdef CFG_LS

/**
 * @brief Set the threshold of Light Sensor.
 *
 * @param p
 * @param len
 * @return u8
 */
static u8 ci_lux_set(const u8 *p, u8 len)
{
	u8  ret, ret_para;
	u16 lux;

	if ((p == NULL) || (len != 2u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		lux = ((u16)p[1] << 8) | p[0];
		hal_ls_set_threshold(lux);
#ifdef CFG_USER_SETTING
		m_setting_cfg.lux = lux;
#endif
		ret_para = (u8)CI_ERR_NO;
		ret      = 0u;
	}

	cmd_resp_para(CI_LUX_SET, &ret_para, 1u);

	return ret;
}

/**
 * @brief Get the threshold of Light Sensor.
 *
 * @param p
 * @param len
 * @return u8
 */
static u8 ci_lux_get(const u8 *p, u8 len)
{
	u16 lux;
	u8  buf[2];

	(void)*p;
	(void)len;
	lux    = hal_ls_get_threshold();
	buf[0] = (u8)(lux & 0x00FFu);
	buf[1] = (u8)((lux & 0xFF00u) >> 8);

	cmd_resp_para(CI_LUX_GET, buf, 2u);

	return 0u;
}
#endif

static u8 ci_light_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;

	if ((p == NULL) || (len != 1u) || (p[0] > 1u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		hal_light_set(LIGHT_PRIMARY, p[0]);
		ret_para = (u8)CI_ERR_NO;
		ret      = 0u;
	}

	cmd_resp_para(CI_LIGHT_SET, &ret_para, 1u);
	return ret;
}

#ifdef CFG_LED_PWM
static u8 ci_pwm_set(const u8 *p, u8 len)
{
	u8  ret, ret_para;
	u16 pwm;

	if ((p == NULL) || (len != 2u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		pwm = ((u16)p[1] << 8) | p[0];
		pwm = (pwm > 1000u) ? 1000u : pwm;
		hal_pwm_duty_set(LIGHT_PRIMARY, pwm);
		ret_para = (u8)CI_ERR_NO;
		ret      = 0u;
	}

	cmd_resp_para(CI_PWM_SET, &ret_para, 1u);

	return ret;
}
#endif

static u8 ci_radar_get(const u8 *p, u8 len)
{
	u8 ret_para;

	(void)*p;
	(void)len;
	ret_para = radar_mgr_get_pwr_status();
	cmd_resp_para(CI_RADAR_GET, &ret_para, 1u);

	return 0u;
}

static u8 ci_radar_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;

	if ((p == NULL) || (len != 1u) || (p[0] > 1u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_mgr_rf_pwr_set(p[0]);
		if (p[0] == 0) {
			hal_light_set(LIGHT_PRIMARY, p[0]);
		}
		ret_para = (u8)CI_ERR_NO;
		ret      = 0u;
	}

#ifdef CFG_USER_SETTING
	m_setting_cfg.rdr_onoff = p[0];
#endif

	cmd_resp_para(CI_RADAR_SET, &ret_para, 1u);

	return ret;
}

#ifdef CFG_USER_SETTING
u8 ci_setting_get(ci_setting_cfg_t *cfg)
{
	u8  buf[CI_PARA_SIZE] = {0u}, ret = 0u;
	u32 cnt = sizeof(m_setting_cfg_items) / sizeof(setting_cfg_item_t);
	s32 len = 0u;

	for (u8 i = 0u; i < cnt; i++) {
		ret = user_setting_get(m_setting_cfg_items[i].name, (char *)buf, &len);
		if ((ret != USER_SETTING_STATUS_SUCCESS) || (len != m_setting_cfg_items[i].val_len)) {
			ret = (i + 1u);
			break;
		}
		memcpy((u8 *)((u32)cfg + m_setting_cfg_items[i].offset), &buf, (u32)len);
	}

	return ret;
}

__STATIC_INLINE u8 ci_setting_check(const ci_setting_cfg_t *cfg_cur, const ci_setting_cfg_t *cfg_new)
{
	return ((cfg_cur->save_flag == cfg_new->save_flag) && (cfg_cur->lot_s == cfg_new->lot_s) &&
	        (cfg_cur->rdr_onoff == cfg_new->rdr_onoff) && (cfg_cur->ci_bdr == cfg_new->ci_bdr) &&
#ifdef CFG_APP_HANDSWEEP
	        (cfg_cur->handsweep_angle == cfg_new->handsweep_angle) &&
	        (cfg_cur->handsweep_sweep == cfg_new->handsweep_sweep) &&
	        (cfg_cur->handsweep_range == cfg_new->handsweep_range) &&
	        (cfg_cur->hsp_per_range == cfg_new->hsp_per_range) && (cfg_cur->hsp_per_lev == cfg_new->hsp_per_lev) &&
#endif
#ifdef CFG_LS
	        (cfg_cur->lux == cfg_new->lux) &&
#endif

	        (cfg_cur->mot_det_sta == cfg_new->mot_det_sta) && (cfg_cur->mot_det_sto == cfg_new->mot_det_sto) &&
	        (cfg_cur->mot_det_sl == cfg_new->mot_det_sl) &&
#ifdef CFG_MICRO_DET
	        (cfg_cur->micro_det_sta == cfg_new->micro_det_sta) &&
	        (cfg_cur->micro_det_sto == cfg_new->micro_det_sto) &&
	        (cfg_cur->micro_det_sl == cfg_new->micro_det_sl) &&
#endif

#ifdef CFG_PRESENCE_DET
	        (cfg_cur->bhr_dist_lv == cfg_new->bhr_dist_lv) && (cfg_cur->bhr_det_sta == cfg_new->bhr_det_sta) &&
	        (cfg_cur->bhr_det_sto == cfg_new->bhr_det_sto) && (cfg_cur->bhr_det_sl == cfg_new->bhr_det_sl) &&
#endif
	        (1))
	           ? 0u
	           : 1u;
}

static u8 ci_setting_set(const ci_setting_cfg_t *cfg)
{
	u8  ret = 0u;
	u32 cnt = sizeof(m_setting_cfg_items) / sizeof(setting_cfg_item_t);

	for (u8 i = 0u; i < cnt; i++) {
		ret = (u8)user_setting_set(m_setting_cfg_items[i].name,
		                           (char *)((u32)cfg + m_setting_cfg_items[i].offset),
		                           m_setting_cfg_items[i].val_len);
		if (ret != USER_SETTING_STATUS_SUCCESS) {
			ret = (i + 1u);
			break;
		}
	}

	return ret;
}

void ci_setting_load(void)
{
	u8  buf[1];
	s32 len;

	user_setting_init();
	if ((s32)USER_SETTING_STATUS_SUCCESS == user_setting_get(CI_CFG_SAVE_NAME, (char *)buf, &len)) {
		if (buf[0] == CI_SETTING_FLAG_MAGIC) {
			if (0u == ci_setting_get((ci_setting_cfg_t *)&m_setting_cfg)) {
#if CI_CMD_TBL_SEL == CI_CMD_TBL_NORMAL
				radar_mgr_mdet_delta_set(m_setting_cfg.mot_det_sto);
				radar_mgr_mdet_undet_delta_set(m_setting_cfg.mot_det_sta);
				radar_mgr_mdet_sen_lev_set(m_setting_cfg.mot_det_sl);

				m_setting_cfg.lot_s = (0u == m_setting_cfg.lot_s) ? 1u : m_setting_cfg.lot_s;
				radar_mgr_rf_pwr_set(m_setting_cfg.rdr_onoff);
				uart_baudrate_reset(UART_CI_PORT, m_setting_cfg.ci_bdr);
#ifdef CFG_APP_LIGHT
				app_light_set_lot((u32)m_setting_cfg.lot_s * 1000u);
#endif

#ifdef CFG_LS
				hal_ls_set_threshold(m_setting_cfg.lux);
#endif

#ifdef CFG_PRESENCE_DET
				radar_mgr_bhr_delta_set(m_setting_cfg.bhr_det_sto);
				radar_mgr_bhr_undet_delta_set(m_setting_cfg.bhr_det_sta);
				radar_mgr_bhr_sen_lev_set(m_setting_cfg.bhr_det_sl);
				// logi("bhr:%d,%d,%d\n\r",m_setting_cfg.bhr_det_sto,m_setting_cfg.bhr_det_sta,m_setting_cfg.bhr_dist_lv);
#endif
#ifdef CFG_APP_HANDSWEEP
				radar_fmcw_md_param_special_cfg(MD_HANDSWEEP_RB_DELTA, m_setting_cfg.handsweep_range);
				radar_fmcw_md_param_special_cfg(MD_HANDSWEEP_VB_DELTA, m_setting_cfg.handsweep_sweep);
				radar_fmcw_md_param_special_cfg(MD_HANDSWEEP_ANGLE_DELTA, m_setting_cfg.handsweep_angle);
				radar_fmcw_md_param_special_cfg(MD_HANDSWEEP_MICROMOVE_RB_DELTA, m_setting_cfg.hsp_per_range * 100);
				radar_fmcw_md_param_special_cfg(MD_HANDSWEEP_MICROMOVE_BGNOISE_DELTA, m_setting_cfg.hsp_per_lev);
#endif
#endif /* CI_CMD_TBL_SEL == CI_CMD_TBL_NORMAL */
			} else {
				loge("ci check magic code error!\r\n");
			}
		}
	} else {
		loge("ci setting read error!\r\n");
	}
}

s8 ci_setting_save(void)
{
	ci_setting_cfg_t cfg_cur = {0u};
	u8               ci_set_ret;

	ci_set_ret = ci_setting_get(&cfg_cur);

	if ((0u == ci_set_ret) && (0u == ci_setting_check(&cfg_cur, (ci_setting_cfg_t *)&m_setting_cfg))) {
		logi("ci setting not changed, ret=%d\r\n", ci_set_ret);
		return 0;
	}
	ci_set_ret = ci_setting_set((ci_setting_cfg_t *)&m_setting_cfg);
	if (0u == ci_set_ret) {
		int store_ret = 0;
		store_ret     = user_setting_store();
		if (0 == store_ret) {
#ifdef CFG_LS
			logi("set save_flag=%d, lot_s=%d, lux=%d\r\n", m_setting_cfg.save_flag, m_setting_cfg.lot_s,
			     m_setting_cfg.lux);
#else
			logi("set save_flag=%d, lot_s=%d\r\n", m_setting_cfg.save_flag, m_setting_cfg.lot_s);
#endif
			return 0;
		}
		loge("ci setting save error.\r\n");
		return -1;
	}
	loge("ci setting save error.\r\n");
	return -1;
}

static u8 ci_cfg_save_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;

	if ((p == NULL) || (len != 1u) || (p[0] > 1u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		m_setting_cfg.save_flag = (1u == p[0]) ? CI_SETTING_FLAG_MAGIC : 0u;
		ret                     = (u8)ci_setting_save();
		if (0 == ret) {
			ret_para = (u8)CI_ERR_NO;
			ret      = 0x0;
		} else {
			ret_para = (u8)CI_ERR_INVALID;
			ret      = 0xFFu;
		}
	}
	cmd_resp_para(CI_CFG_SAVE_SET, &ret_para, 1u);
	return ret;
}

static u8 ci_cfg_save_get(const u8 *p, u8 len)
{
	u8 ret_para = 0;

	(void)*p;
	(void)len;

	ret_para = (CI_SETTING_FLAG_MAGIC == m_setting_cfg.save_flag) ? 1u : 0u;
	cmd_resp_para(CI_CFG_SAVE_GET, &ret_para, 1u);

	return 0u;
}

u8 ci_user_setting_clear(const u8 *p, u8 len)
{
	u8 ret, ret_para;

	if ((p == NULL) || (len != 1u)) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		switch (p[0]) {
		case 0u:
			(void)user_setting_delete_all();
			ret_para = (u8)CI_ERR_NO;
			ret      = 0u;
			break;
		case 1u:
			(void)user_setting_erase();
			ret_para = (u8)CI_ERR_NO;
			ret      = 0u;
			break;
		case 2u:
			(void)user_setting_delete_all();
			(void)user_setting_erase();
			ret_para = (u8)CI_ERR_NO;
			ret      = 0u;
			break;
		default:
			ret_para = (u8)CI_ERR_PARA_ERR;
			ret      = 0xFFu;
			break;
		}
	}
#if !defined(CFG_CUST_VATTI)
	cmd_resp_para(CI_USER_SETTING_CLEAR, &ret_para, 1u);
#endif

	return ret;
}
#endif /* CFG_USER_SETTING */

#ifdef CFG_APP_HTM
extern void app_htm_wakeup_end(void *arg);

static u8 ci_htm_measure_start(const u8 *p, u8 len)
{
	logi("ci_htm_measure_start\r\n");

	app_htm_det_start();

	return 0;
}

static u8 ci_htm_wakeup_end(const u8 *p, u8 len)
{
	logi("ci_htm_wakeup_end\r\n");

	app_htm_wakeup_end(NULL);

	return 0;
}

#endif

static u8 ci_version_query_rsp(const u8 *p, u8 len)
{
	UNUSED(*p);
	UNUSED(len);
	ci_ver_struct ver_rsp = {0};
	u8            ver_len = 0;

	ver_rsp.sw_ver_major    = SW_VER_MAJOR;
	ver_rsp.sw_ver_minor    = SW_VER_MINOR;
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

static u8 ci_radar_config_info_rsp(const u8 *p, u8 len)
{
	UNUSED(*p);
	UNUSED(len);
	radar_cfg_info_struct config_rsp = {0};
	u8                    ver_len    = 0;

	radar_chirp_profile_t chirp_cfg = RADAR_PRF_CHIRP_7;
	u32                   used_bw   = chirp_cfg.rise_step_freq_khz * chirp_cfg.rise_step_num / 1000;
	config_rsp.freq_start           = (u16)chirp_cfg.start_freq_mhz;
	config_rsp.bandwidth            = (u16)used_bw;

	config_rsp.antenna_t = 1;
	if (RADAR_PRF_RFE_RX_NUM == RADAR_RX_NUM_1) {
		config_rsp.antenna_r = 1;
	} else {
		config_rsp.antenna_r = 2;
	}
	config_rsp.chirp_num = (u16)chirp_cfg.chirp_num;

	radar_filter_profile_t filter_cfg = RADAR_PRF_FILTER;
	config_rsp.chirp_size             = filter_cfg.chirp_size;

	if (filter_cfg.rate == RADAR_ADC_RATE_10P4M) {
		config_rsp.sample_rate = 104;
	} else {
		config_rsp.sample_rate = 52;
	}

	ver_len = sizeof(radar_cfg_info_struct);
	cmd_resp_para(CI_RADAR_CONFIG_INFO, (u8 *)&config_rsp, (u8)ver_len);

	return 0u;
}

/* Mult ci cmd --------------------------------------------------------------------------------------*/
#ifdef CFG_APP_MULTITARGET
static u8 ci_mult_range_set(const u8 *p, u8 len)
{
	u8  ret, ret_para;
	u32 threshold = 0;
	if (p == NULL || len != 4u) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		threshold = (u32)p[0] | ((u32)p[1] << 8) | ((u32)p[2] << 16) | ((u32)p[3] << 24);
		radar_fmcw_md_param_special_cfg(MD_MULTITARGET_THRESHOLD_DELTA, threshold);
		m_setting_cfg.move_thre = threshold;
		ret_para                = (u8)CI_ERR_NO;
		ret                     = 0u;
	}

	cmd_resp_para(CI_MULT_MOVE_THRE, &ret_para, 1u);
	return ret;
}

static u8 ci_mult_keep_time_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	if (p == NULL || len != 1u) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_fmcw_md_param_special_cfg(MD_MULTITARGET_KEEPTIME_DELTA, p[0]);
		m_setting_cfg.keep_time = p[0];
		ret_para                = (u8)CI_ERR_NO;
		ret                     = 0u;
	}

	cmd_resp_para(CI_MULT_KEEP_TIME, &ret_para, 1u);
	return ret;
}

static u8 ci_mult_micro_ssty_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	if (p == NULL || len != 1u || p[0] >= 3u) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_fmcw_md_param_special_cfg(MD_MULTITARGET_KEEPLEVEL_DELTA, p[0]);
		m_setting_cfg.micro_ssty = p[0];
		ret_para                 = (u8)CI_ERR_NO;
		ret                      = 0u;
	}

	cmd_resp_para(CI_MULT_MICRO_SSTY, &ret_para, 1u);
	return ret;
}

static u8 ci_mult_bhr_thre_set(const u8 *p, u8 len)
{
	u8  ret, ret_para;
	u32 bhr_threshold = 0;
	if (p == NULL || len != 4u) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		bhr_threshold = (u32)p[0] | ((u32)p[1] << 8) | ((u32)p[2] << 16) | ((u32)p[3] << 24);
		radar_fmcw_md_param_special_cfg(MD_MULTITARGET_VITALTHRESHOLD_DELTA, bhr_threshold);
		m_setting_cfg.bhr_thre = bhr_threshold;
		ret_para               = (u8)CI_ERR_NO;
		ret                    = 0u;
	}

	cmd_resp_para(CI_MULT_BHR_THRE, &ret_para, 1u);
	return ret;
}

static u8 ci_mult_bhr_onoff_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	if (p == NULL || len != 1u) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_fmcw_md_param_special_cfg(MD_MULTITARGET_BHR_DET_EN, p[0]);
		m_setting_cfg.bhr_onoff = p[0];
		ret_para                = (u8)CI_ERR_NO;
		ret                     = 0u;
	}

	cmd_resp_para(CI_MULT_BHR_ONOFF, &ret_para, 1u);
	return ret;
}

static u8 ci_mult_angle_max_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	if (p == NULL || len != 1u || p[0] > 90u) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_fmcw_md_param_special_cfg(MD_MULTITARGET_MAXANGLE_DELTA, p[0]);
		m_setting_cfg.angle_max = p[0];
		ret_para                = (u8)CI_ERR_NO;
		ret                     = 0u;
	}

	cmd_resp_para(CI_MULT_ANGLE_MAX, &ret_para, 1u);
	return ret;
}

static u8 ci_mult_dis_max_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	if (p == NULL || len != 1u) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_fmcw_md_param_special_cfg(MD_MULTITARGET_MAXDISTANCE_DELTA, p[0]);
		m_setting_cfg.dis_max = p[0];
		ret_para              = (u8)CI_ERR_NO;
		ret                   = 0u;
	}

	cmd_resp_para(CI_MULT_DIS_MAX, &ret_para, 1u);
	return ret;
}

static u8 ci_mult_tar_num_set(const u8 *p, u8 len)
{
	u8 ret, ret_para;
	if (p == NULL || len != 1u || p[0] > 3u) {
		ret_para = (u8)CI_ERR_PARA_LEN_INVLD;
		ret      = 0xFFu;
	} else {
		radar_fmcw_md_param_special_cfg(MD_MULTITARGET_MAXOBJTRK_DELTA, p[0]);
		m_setting_cfg.tar_num = p[0];
		ret_para              = (u8)CI_ERR_NO;
		ret                   = 0u;
	}

	cmd_resp_para(CI_MULT_TAR_NUM, &ret_para, 1u);
	return ret;
}
#endif

/* Cmd Array --------------------------------------------------------------------------------------*/

#if CI_CMD_TBL_SEL == CI_CMD_TBL_ULP
static const ci_cmd_tbl_t m_ci_cmd_tbl[] = {
    /* common command. */
    {CI_REG_W,                     ci_reg_w                             },
    {CI_REG_R,                     ci_reg_r                             },
    {CI_MEM_W,                     ci_mem_w                             },
    {CI_MEM_R,                     ci_mem_r                             },
    {CI_SYS_RESET,                 ci_sys_reset                         },
    {CI_FLASH_W,                   ci_flash_w                           },
    {CI_SET_BAUD,                  ci_set_baud                          },

#if CI_CMD_TBL_SEL == CI_CMD_TBL_NORMAL
    /* radar profile config */
    {CI_RADAR_PARAM_CFG_SET,       ci_radar_param_cfg_set               },
    {CI_RADAR_PARAM_CFG_GET,       ci_radar_param_cfg_get               },
#endif  /* CI_CMD_TBL_SEL == CI_CMD_TBL_NORMAL */

#if defined(CFG_APP_SENSOR_ULP)
    {CI_MDET_DELTA_SET,            app_sensor_ci_mdet_delta_set         },
    {CI_MDET_DELTA_GET,            app_sensor_ci_mdet_delta_get         },
    {CI_MDET_SSTV_LEV_SET,         app_sensor_ci_mdet_gain_lev_set      },
    {CI_MDET_SSTV_LEV_GET,         app_sensor_ci_mdet_gain_lev_get      },
#ifdef CFG_MICRO_DET
    {CI_MICRO_DELTA_SET,           app_sensor_ci_micro_mdet_delta_set   },
    {CI_MICRO_DELTA_GET,           app_sensor_ci_micro_mdet_delta_get   },
    {CI_MICRO_SSTV_SET,            app_sensor_ci_micro_mdet_gain_lev_set},
    {CI_MICRO_SSTV_LEV_GET,        app_sensor_ci_micro_mdet_gain_lev_get},
#endif
#endif
#ifdef CFG_APP_PRESENCE_ULP
    {CI_MDET_DELTA_SET,            app_presence_ci_mdet_delta_set       },
    {CI_MDET_DELTA_GET,            app_presence_ci_mdet_delta_get       },
    {CI_MDET_SSTV_LEV_SET,         app_presence_ci_mdet_gain_lev_set    },
    {CI_MDET_SSTV_LEV_GET,         app_presence_ci_mdet_gain_lev_get    },
    {CI_BHR_DELTA_SET,             app_presence_ci_bhr_delta_set        },
    {CI_BHR_DELTA_GET,             app_presence_ci_bhr_delta_get        },
    {CI_BHR_SSTV_SET,              app_presence_ci_bhr_gain_lev_set     },
    {CI_BHR_SSTV_LEV_GET,          app_presence_ci_bhr_gain_lev_get     },
#endif
#ifdef CFG_APP_IPC_ULP
    {CI_MDET_SSTV_LEV_SET,         app_ipc_ci_mdet_gain_lev_set         },
    {CI_MDET_SSTV_LEV_GET,         app_ipc_ci_mdet_gain_lev_get         },
#endif
#ifdef CFG_USER_SETTING
    {CI_CFG_SAVE_SET,              ci_cfg_save_set                      },
    {CI_CFG_SAVE_GET,              ci_cfg_save_get                      },
    {CI_USER_SETTING_CLEAR,        ci_user_setting_clear                },
#endif
#ifdef CFG_OTA
    /* Download file commands */
    {CI_DLD_START,                 ci_dld_start                         },
#endif

#ifdef CFG_EOL_TESTMOD
    {CI_EOL_ENTRY_TESTMOD,         ci_eol_test_mode_entry               },
    {CI_EOL_SNR_GET,               ci_eol_test_snr_get                  },
    {CI_EOL_GPIO_TEST,             ci_eol_test_mode_gpio_test           },
    {CI_EOL_LOCALE_FFT_DUMP,       ci_eol_test_mode_locale_fft_get      },
    {CI_EOL_PHASECAL_LOCALE_SET,   ci_eol_test_mode_antphase_calib      },
    {CI_EOL_PHASECAL_RES_R,        ci_eol_test_mode_calres_read         },
    {CI_EOL_PHASECAL_RES_W,        ci_eol_test_mode_calres_write        },
    {CI_EOL_PHASECAL_APPLY_TGTGET, ci_eol_test_mode_calres_apply_tgtget },
    {CI_EOL_IO_OUT_SET,            ci_eol_test_mode_io_out_set          },
    {CI_EOL_PWRLVL_SET,            ci_eol_test_mode_pwrlvl_set          },
    {CI_EOL_SELF_CHECK,            ci_eol_test_mode_slfchk              },
    {CI_EOL_RFTX_ONOFF,            ci_eol_test_mode_rftx_onoff          },
    {CI_EOL_EXIT_TESTMOD,          ci_eol_test_mode_exit                },
    {CI_EOL_CAL_BG,                ci_eol_test_mode_cal_background      },
    {CI_EOL_CW_ENTRY,              ci_eol_test_mode_cw_entry            },
    {CI_EOL_CW_EXIT,               ci_eol_test_mode_cw_exit             },
    {CI_EOL_RB_GET,                ci_eol_rb_get                        },
    {CI_EOL_DYNAMIC_NOISE_GET,     ci_eol_dynamic_noise_get             },
    {CI_EOL_STATIC_NOISE_GET,      ci_eol_static_noise_get              },
    {CI_EOL_GAIN_CFG,              ci_eol_gain_cfg                      },
#ifdef CFG_LS
    {CI_EOL_LS_VOLT_GET,           ci_eol_ls_voltage_get                },
#endif  /** CFG_LS */
#endif  /** CFG_EOL_TESTMOD */
    {CI_HOST_COMPLTM_GET,          ci_compltm_get                       },
    {CI_UUID_GET,                  ci_uuid_get                          },
    {CI_VER_GET,                   ci_version_query_rsp                 },
#if defined(ULP_PROG_1)
    {CI_HOST_ACK,                  ci_cmd_host_ack                      },
#endif
    {0xff,                         NULL                                 },
};

#else /* normal ci command tables */

static const ci_cmd_tbl_t m_ci_cmd_tbl[] = {
    /* common command. */
    {CI_REG_W,                     ci_reg_w                            },
    {CI_REG_R,                     ci_reg_r                            },
    {CI_CFG_PARA_GET,              ci_cfg_paras_get                    },
    {CI_MEM_W,                     ci_mem_w                            },
    {CI_MEM_R,                     ci_mem_r                            },
    {CI_SYS_RESET,                 ci_sys_reset                        },
    {CI_FLASH_W,                   ci_flash_w                          },
    {CI_REG_W_EXT,                 ci_reg_w_ext                        },
    {CI_REG_R_EXT,                 ci_reg_r_ext                        },
    {CI_SET_BAUD,                  ci_set_baud                         },
    {CI_CMD_PARA_GET,              ci_cmd_para_get                     },
    {CI_CMD_PARA_SET,              ci_cmd_para_set                     },

    /* basic command for setting */
    {CI_LOT_SET,                   ci_lot_set                          },
    {CI_LOT_GET,                   ci_lot_get                          },
    {CI_MDET_DELTA_SET,            ci_mdet_delta_set                   },
    {CI_MDET_DELTA_GET,            ci_mdet_delta_get                   },

    /* radar profile config */
    {CI_RADAR_PARAM_CFG_SET,       ci_radar_param_cfg_set              },
    {CI_RADAR_PARAM_CFG_GET,       ci_radar_param_cfg_get              },

#ifdef CFG_OTA
    /* Download file commands */
    {CI_DLD_START,                 ci_dld_start                        },
#endif

#ifdef CFG_LS
    {CI_LUX_SET,                   ci_lux_set                          },
    {CI_LUX_GET,                   ci_lux_get                          },
#endif

    {CI_LIGHT_SET,                 ci_light_set                        },

#ifdef CFG_LED_PWM
    {CI_PWM_SET,                   ci_pwm_set                          },
#endif

#ifdef CFG_PRESENCE_DET
    {CI_BHR_DIST_SET,              ci_bhr_dist_set                     },
    {CI_BHR_DIST_GET,              ci_bhr_dist_get                     },
#endif
    {CI_RADAR_GET,                 ci_radar_get                        },
    {CI_RADAR_SET,                 ci_radar_set                        },

/* extend command. */
#ifdef CFG_USER_SETTING
    {CI_CFG_SAVE_SET,              ci_cfg_save_set                     },
    {CI_CFG_SAVE_GET,              ci_cfg_save_get                     },
    {CI_USER_SETTING_CLEAR,        ci_user_setting_clear               },
#endif /* !CFG_USER_SETTING */

    {CI_DO_ERASE_FLS,              do_erase_flash                      },
    {CI_ALG_TYPE_QUERY,            ci_alg_type_query_rsp               },
    {CI_MDET_INFO,                 ci_mdet_info_log_rsp                },
    {CI_MDET_BOUND_CFG_GET,        ci_mdet_get_bound_value             },
    {CI_MDET_DEFAULT_CFG_GET,      ci_mdet_get_default_value           },
    //{ CI_MDET_DELTA_SET, ci_mdet_delta_set},
    {CI_MDET_UNDET_DELTA_SET,      ci_mdet_undet_delta_set             },
    {CI_MDET_SSTV_LEV_SET,         ci_mdet_gain_lev_set                },
#ifdef CFG_PRESENCE_DET
    {CI_BHR_DELTA_SET,             ci_bhr_delta_set                    },
    {CI_BHR_UNDET_DELTA_SET,       ci_bhr_undet_delta_set              },
    {CI_BHR_SSTV_SET,              ci_bhr_gain_lev_set                 },
#endif

#ifdef CFG_CI_MESH
    {CI_MESH_PROBE,                mesh_node_probe                     },
    {CI_MESH_LAMP_ONOFF_SET,       mesh_node_lamp_set                  },
    {CI_MESH_LAMP_FLSH_SWITCH,     mesh_node_lamp_flash_set            },
    {CI_MESH_NODE_INFO_SET,        mesh_node_info_set                  },
    {CI_MESH_SENSOR_ONOFF_SET,     mesh_node_sensor_onoff_set          },
    {CI_MESH_NETWK_ONOFF_SET,      mesh_network_onoff_set              },
    {CI_MESH_INDCD_BRTNESS_SET,    mesh_node_induced_brightness_set    },
    {CI_MESH_SLP_BRTNESS_SET,      mesh_node_sleep_brightness_set      },
    {CI_MESH_LGT_DELAY_TM_SET,     mesh_node_light_delay_time_set      },
    {CI_MESH_NGBR_GRPNOTC_SET,     mesh_node_nghbr_grp_notice_set      },
    {CI_MESH_ALL_CFGDATA_SET,      mesh_node_all_cfgdata_set           },
#endif

#ifdef CFG_APP_HTM
    {CI_HTM_MEASURE_START,         ci_htm_measure_start                },
    {CI_HTM_WAKEUP_END,            ci_htm_wakeup_end                   },
#endif

#ifdef CFG_EXTI_ULP
    {CI_ULP_SET_ACTIVE_TIME,       ci_cmd_ulp_active_time_set          },
    {CI_ULP_EXTI_REG_READ,         ci_ulp_exit_reg_read                },
    {CI_ULP_EXTI_REG_WRITE,        ci_ulp_exit_reg_write               },
#endif

#ifdef CFG_EOL_TESTMOD
    {CI_EOL_ENTRY_TESTMOD,         ci_eol_test_mode_entry              },
    {CI_EOL_SNR_GET,               ci_eol_test_snr_get                 },
    {CI_EOL_GPIO_TEST,             ci_eol_test_mode_gpio_test          },
    {CI_EOL_LOCALE_FFT_DUMP,       ci_eol_test_mode_locale_fft_get     },
    {CI_EOL_PHASECAL_LOCALE_SET,   ci_eol_test_mode_antphase_calib     },
    {CI_EOL_PHASECAL_RES_R,        ci_eol_test_mode_calres_read        },
    {CI_EOL_PHASECAL_RES_W,        ci_eol_test_mode_calres_write       },
    {CI_EOL_PHASECAL_APPLY_TGTGET, ci_eol_test_mode_calres_apply_tgtget},
    {CI_EOL_IO_OUT_SET,            ci_eol_test_mode_io_out_set         },
    {CI_EOL_PWRLVL_SET,            ci_eol_test_mode_pwrlvl_set         },
    {CI_EOL_SELF_CHECK,            ci_eol_test_mode_slfchk             },
    {CI_EOL_RFTX_ONOFF,            ci_eol_test_mode_rftx_onoff         },
    {CI_EOL_EXIT_TESTMOD,          ci_eol_test_mode_exit               },
    {CI_EOL_CAL_BG,                ci_eol_test_mode_cal_background     },
    {CI_EOL_CW_ENTRY,              ci_eol_test_mode_cw_entry           },
    {CI_EOL_CW_EXIT,               ci_eol_test_mode_cw_exit            },
    {CI_EOL_LS_VOLT_GET,           ci_eol_ls_voltage_get               },
    {CI_EOL_RB_GET,                ci_eol_rb_get                       },
    {CI_EOL_DYNAMIC_NOISE_GET,     ci_eol_dynamic_noise_get            },
    {CI_EOL_STATIC_NOISE_GET,      ci_eol_static_noise_get             },
    {CI_EOL_GAIN_CFG,              ci_eol_gain_cfg                     },
#endif
    {CI_UUID_GET,                  ci_uuid_get                         },
    {CI_HOST_COMPLTM_GET,          ci_compltm_get                      },
#ifdef CFG_RADAR_STAGE_SUPPORT
    {CI_MDET_INFO_PWR,             ci_mdet_info_pwr_rsp                },
#endif

    {CI_VER_GET,                   ci_version_query_rsp                },
    {CI_RADAR_CONFIG_INFO,         ci_radar_config_info_rsp            },
#ifdef CFG_APP_HANDSWEEP
    {CI_HSP_RANGE_SET,             ci_hsp_range_set                    },
    {CI_HSP_RANGE_GET,             ci_hsp_range_get                    },
    {CI_HSP_SWEEP_SET,             ci_hsp_sweep_set                    },
    {CI_HSP_SWEEP_GET,             ci_hsp_sweep_get                    },
    {CI_HSP_ANGLE_SET,             ci_hsp_angle_set                    },
    {CI_HSP_ANGLE_GET,             ci_hsp_angle_get                    },
    {CI_HSP_PER_RANGE_SET,         ci_hsp_per_range_set                },
    {CI_HSP_PER_RANGE_GET,         ci_hsp_per_range_get                },
    {CI_HSP_PER_LEV_SET,           ci_hsp_per_lev_set                  },
    {CI_HSP_PER_LEV_GET,           ci_hsp_per_lev_get                  },
#endif

#ifdef CFG_APP_MULTITARGET
    {CI_MULT_MOVE_THRE,            ci_mult_range_set                   },
    {CI_MULT_KEEP_TIME,            ci_mult_keep_time_set               },
    {CI_MULT_MICRO_SSTY,           ci_mult_micro_ssty_set              },
    {CI_MULT_BHR_THRE,             ci_mult_bhr_thre_set                },
    {CI_MULT_BHR_ONOFF,            ci_mult_bhr_onoff_set               },
    {CI_MULT_ANGLE_MAX,            ci_mult_angle_max_set               },
    {CI_MULT_DIS_MAX,              ci_mult_dis_max_set                 },
    {CI_MULT_TAR_NUM,              ci_mult_tar_num_set                 },
#endif

#ifdef CFG_APP_XIAOMI_CASCADE
    {CI_CASCADE_INFO,              ci_cascade_recv                     },
#endif
    {0xff,                         NULL                                },
};
#endif /* defined(CFG_CUST_ANKER) || defined(CFG_APP_HTM_ULP) */

#define CMD_TBL_SIZE (sizeof(m_ci_cmd_tbl) / sizeof(ci_cmd_tbl_t))

/* Cmd Process Functions --------------------------------------------------------------------*/
u8 ci_cmd_proc(const ci_ctrl_frm_t *p)
{
#if 1
	u8 i    = 0;
	u8 cmdi = (u8)(p->cmd_grp << 5) | p->cmd;

	while (m_ci_cmd_tbl[i].cmdi != 0xffu) {
		if (m_ci_cmd_tbl[i].cmdi == cmdi) {
			if (m_ci_cmd_tbl[i].xhdl != NULL) {
				if (0u != (m_ci_cmd_tbl[i].xhdl)(p->para, p->para_len)) {
					logw("[%s]ci cmd proc failed.\r\n", __func__);
				}
			}
		}
		i++;
	}
#else
	switch (p->cmd_grp) {
	case 0x0:
		ci_common_cmd_proc(p);
		break;

	case 0x01:
		ci_download_cmd_proc(p);
		break;

	default:
		break;
	}
#endif

	return 0;
}

u8 ci_frm_parser(ci_ctrl_frm_t *frm, u8 *buf)
{
	u8  ret = 0;
	u16 cc  = 0;

	frm->head       = buf[0];
	frm->cmd        = buf[1] & 0x1f;
	frm->cmd_grp    = buf[1] >> 5;
	frm->para_len   = buf[2];
	frm->para       = &buf[3];
	frm->check_code = (u16)((buf[3 + frm->para_len + 1] << 8) | buf[3 + frm->para_len]);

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

#define RESP_PARA_MAX 1 /* fixed size: 1 bytes */

static u8            para_buf[RESP_PARA_MAX] = {0};
static ci_ctrl_frm_t m_resp_frm              = {0, 0, 0, 0, para_buf, 0};

u8 ci_resp_proc(const ci_ctrl_frm_t *p)
{
	u8 i = 0;

	m_resp_frm.head     = p->head;
	m_resp_frm.cmd      = p->cmd;
	m_resp_frm.cmd_grp  = p->cmd_grp;
	m_resp_frm.para_len = p->para_len;

	for (i = 0; i < p->para_len && i < RESP_PARA_MAX; i++) {
		m_resp_frm.para[i] = p->para[i];
	}

	m_resp_frm.check_code = p->check_code;

	return 0;
}
#endif /* !ULP_PROG_2 */
#endif /* !CFG_CI */

u16 get_check_code(const ci_ctrl_frm_t *p)
{
	u16 cc = 0;
	int i  = 0;

	cc = (u16)(p->head + (p->cmd_grp << 5 | p->cmd) + p->para_len);
	for (i = 0; i < p->para_len; i++) {
		cc += p->para[i];
	}

	return cc;
}

static void ci_write_frm(ci_ctrl_frm_t *p)
{
	u8 buf[200] = {0};

	u8  idx = 0;
	int i   = 0;

	buf[idx++] = p->head;
	buf[idx++] = (u8)(p->cmd_grp << 5 | p->cmd);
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
	ci_ctrl_frm_t sfrm = {0};

	sfrm.head     = 0x59;
	sfrm.cmd      = cmdi & 0x1f;
	sfrm.cmd_grp  = (cmdi >> 5) & 0x07;
	sfrm.para_len = len;
	if (len != 0) {
		sfrm.para = para;
	}

	ci_write_frm(&sfrm);
}

void cmd_send_para(u8 cmdi, u8 *para, u8 len)
{
	ci_ctrl_frm_t sfrm = {0};

	sfrm.head     = 0x58;
	sfrm.cmd      = cmdi & 0x1f;
	sfrm.cmd_grp  = (cmdi >> 5) & 0x07;
	sfrm.para_len = len;
	if (len != 0) {
		sfrm.para = para;
	}

	ci_write_frm(&sfrm);
}
