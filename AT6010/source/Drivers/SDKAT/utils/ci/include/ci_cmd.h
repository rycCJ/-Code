/**
 *******************************************************************************
 * @file    ci_cmd.h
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

#ifndef __CI_CMD_H__
#define __CI_CMD_H__

#ifdef __cplusplus
extern "C" {
#endif

#include "at_types.h"
#include "ci_main.h"

#define CI_SETTING_FLAG_MAGIC       (0xC8u)

/**
 * @defgroup CI_CMD_GROUP_0
 */
#define CI_REG_W                       0x00
#define CI_REG_R                       0x01
#define CI_LOT_SET                     0x04
#define CI_LOT_GET                     0x05
#define CI_LUX_SET                     0x06
#define CI_LUX_GET                     0x07
#define CI_CFG_SAVE_SET                0x08
#define CI_CFG_SAVE_GET                0x09
#define CI_LIGHT_SET                   0x0A
#define CI_PWM_SET                     0x0B
#define CI_BHR_DIST_SET                0x0C
#define CI_BHR_DIST_GET                0x0D
#define CI_MICRODET_DIST_SET           0x0E
#define CI_MICRODET_DIST_GET           0x0F

/**
 * @defgroup CI_CMD_GROUP_1
 */
#define CI_MEM_W                       0x10
#define CI_MEM_R                       0x11
#define CI_FLASH_R                     0x12
#define CI_SYS_RESET                   0x13
#define CI_FLASH_W                     0x14
#define CI_USER_SETTING_CLEAR          0x15
#define CI_REG_W_EXT                   0x17
#define CI_REG_R_EXT                   0x18
#define CI_SET_BAUD                    0x19

/**
 * @defgroup CI_CMD_GROUP_2
 */
#define CI_DO_RESET                    0x20
#define CI_PREPARE_DOWN                0x21
#define CI_DO_ERASE_FLS                0x22
#define CI_DO_PROG                     0x23
#define CI_SEND_D_PACK                 0x24
#define CI_SEND_D_FINISH               0x25
#define CI_DO_VERIFY                   0x26
#define CI_GO_RUN                      0x27


/**
 * @defgroup CI_CMD_GROUP_3
 */
#define CI_MDET_INFO                   0x30
#define CI_ALG_TYPE_QUERY              0x31
#define CI_MDET_BOUND_CFG_GET          0x32
#define CI_MDET_DEFAULT_CFG_GET        0x33
#define CI_MDET_UNDET_DELTA_SET        0x34
#define CI_MDET_SSTV_LEV_SET           0x35
#define CI_MICRO_DELTA_SET             0x36
#define CI_MICRO_UNDET_DELTA_SET       0x37
#define CI_MICRO_SSTV_SET              0x38
#define CI_BHR_DELTA_SET               0x39
#define CI_BHR_UNDET_DELTA_SET         0x3A
#define CI_BHR_SSTV_SET                0x3B
#define CI_MDET_INFO_PWR               0x3C
#define CI_POD_PARAM_SET               0x3E

/**
 * @defgroup CI_CMD_GROUP_4
 */

/**
 * @defgroup CI_CMD_GROUP_5
 */
#define CI_MESH_PROBE                  0x50
#define CI_MESH_LAMP_ONOFF_SET         0x51
#define CI_MESH_LAMP_FLSH_SWITCH       0x52
#define CI_MESH_NODE_INFO_SET          0x53
#define CI_MESH_SENSOR_ONOFF_SET       0x54
#define CI_MESH_NETWK_ONOFF_SET        0x55
#define CI_MESH_INDCD_BRTNESS_SET      0x56
#define CI_MESH_SLP_BRTNESS_SET        0x57
#define CI_MESH_LGT_DELAY_TM_SET       0x58
#define CI_MESH_NGBR_GRPNOTC_SET       0x59
#define CI_MESH_ALL_CFGDATA_SET        0x5A

/**
 * @defgroup CI_CMD_GROUP_6
 */

/**
 * @defgroup CI_CMD_GROUP_7
 */
#define CI_HTM_MEASURE_START           0x70
#define CI_HTM_WAKEUP_END              0x71


/**
 * @defgroup CI_CMD_GROUP_8, CI_DLD Download file commands
 * @brief Download file while SDK is running.
 * @details Only the following partition is allowed: new firmware, system data, user data.
 */
#define CI_DLD_RESET                   0x80
#define CI_DLD_CONFIG                  0x81
#define CI_DLD_ERASE                   0x82
#define CI_DLD_START                   0x83 /**< Receiver starts Ymodem receive process */
#define CI_DLD_PACKING                 0x84
#define CI_DLD_FINISH                  0x85
#define CI_DLD_VERIFY                  0x86

/**
 * @defgroup CI_CMD_GROUP_9, ULP Commands
 */
#define CI_ULP_SET_ACTIVE_TIME         0x90
#define CI_ULP_EXTI_REG_READ           0x91
#define CI_ULP_EXTI_REG_WRITE          0x92

/**
 * @defgroup CI_CMD_GROUP_A
 */
#define CI_CMD_PARA_GET                0xA0
#define CI_CMD_PARA_SET                0xA1



/**
 * @defgroup CI_CMD_GROUP_B
 */

/**
 * @defgroup CI_CMD_GROUP_C
 */

/**
 * @defgroup CI_CMD_GROUP_D
 */
#define CI_RADAR_GET                   0xD0
#define CI_RADAR_SET                   0xD1
#define CI_MDET_DELTA_SET              0xD2
#define CI_MDET_DELTA_GET              0xD3

/**
 * @defgroup CI_CMD_GROUP_E & F
 */
#define CI_HOST_ACK                    0xE0
#ifdef CFG_EOL_TESTMOD
#define CI_EOL_ENTRY_TESTMOD           0xE1
#define CI_EOL_SNR_GET                 0xE2
#define CI_EOL_GPIO_TEST               0xE3
#define CI_EOL_LOCALE_FFT_DUMP         0xE5
#define CI_EOL_PHASECAL_LOCALE_SET     0xE7
#define CI_EOL_PHASECAL_RES_R          0xE8
#define CI_EOL_PHASECAL_RES_W          0xE9
#define CI_EOL_PHASECAL_APPLY_TGTGET   0xEA
#define CI_EOL_IO_OUT_SET              0xEB
#define CI_EOL_PWRLVL_SET              0xEC
#define CI_EOL_SELF_CHECK              0xED
#define CI_EOL_RFTX_ONOFF              0xEE
#define CI_EOL_EXIT_TESTMOD            0xEF
#define CI_EOL_CAL_BG                  0xF1
#define CI_EOL_CW_ENTRY                0xf2
#define CI_EOL_CW_EXIT                 0xf3
#define CI_EOL_RB_GET                  0xF5
#define CI_EOL_DYNAMIC_NOISE_GET       0xF6
#define CI_EOL_STATIC_NOISE_GET        0xF7
#define CI_EOL_BW_SWITCH               0xF8
#endif
#define CI_HOST_COMPLTM_GET            0xE4
#define CI_UUID_GET                    0xE6

#define CI_RADAR_CONFIG_INFO           0xFA
#define CI_GET_RF_DATA                 0xFD
#define CI_VER_GET                     0xFE

typedef enum {
	CI_ERR_NO             = 0x00,

	CI_ERR_PARA_LEN_INVLD = 0x01,

	CI_ERR_PARA_ERR       = 0x02,

	CI_ERR_PROG_MOD_OUT   = 0x03,

	CI_ERR_ERASE          = 0x04,

	CI_ERR_FLASH_READ     = 0x05,

	CI_ERR_INVALID        = 0xff,
} ci_err_code_t;

typedef enum {
	CI_VERIF_NO           = 0x00,

	CI_VERIF_CRC16        = 0x01,

	CI_VERIF_CRC32        = 0x02,

	CI_VERIF_CKSUM        = 0x03,

	CI_VERIF_INVALID      = 0xff,
} ci_verif_mod_t;

typedef enum {
	CI_RESULT_SUCCESS,
	CI_RESULT_FAIL,
} ci_cmd_result_t;

/**
 * @brief ci cmd function type
 * @param data command data
 * @param size command data size
 * @param ret response data
 * @param ret_size response data size
 */
typedef ci_cmd_result_t (*ci_cmd_func_t)(const u8 *data, u16 size, u8 *ret, u16 *ret_size);

/**
 * @defgroup CI_PWR_PRIVATE_CONSTANTS CI pwr Private Constants
 * @{
 */
#ifdef CFG_APP_HTM
#define RADAR_MAX_RB         50
#else
#define RADAR_MAX_RB         30
#endif

#ifdef CFG_RADAR_STAGE_SUPPORT
typedef struct rb_pwr_data_t {
    u32 rb_pwr[2][RADAR_MAX_RB];
    u32 rb_resp_pwr[4][RADAR_MAX_RB];
}rb_pwr_data_t;
#endif
/**
 * @}
 */

typedef struct {
	u8  save_flag;           /**< A flag indicates the settings have been saved to flash */
	u16 lot_s;               /**< Lighting duration, unit: S */
	u8 rdr_onoff;
	u32 ci_bdr;

#ifdef CFG_LS
	u16 lux;                 /**< The threshold of Light Sensor, unit: LUX */
#endif

	u16 mot_det_sta;
	u16 mot_det_sto;
	u8  mot_det_sl;

#ifdef CFG_PRESENCE_DET
	u8  bhr_dist_lv;         /**< The distance level for breathing & heart-rate detection */
	u16 bhr_det_sta;
	u16 bhr_det_sto;
	u8  bhr_det_sl;
#endif
} ci_setting_cfg_t;

u16  get_check_code(const ci_ctrl_frm_t *p);
void cmd_resp_para(u8 cmdi, u8 *para, u8 len);
u8   ci_cmd_proc(const ci_ctrl_frm_t *p);
u8   ci_frm_parser(ci_ctrl_frm_t *frm, u8 *buf);
u8   ci_get_resp(u8 cmd, u32 timeout);
u8   ci_resp_proc(const ci_ctrl_frm_t *p);
void ci_setting_load(void);
s8 ci_setting_save(void);

/**
 * @}
 */

#ifdef __cplusplus
}
#endif

#endif /* !__CI_CMD_H__ */
