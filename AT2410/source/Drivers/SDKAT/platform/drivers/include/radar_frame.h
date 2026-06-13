/**
 * Copyright (c) 2022, Airtouching Intelligence Technology.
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
 *    Intelligence Technology integrated circuit in a product or a software update for
 *    such product, must reproduce the above copyright notice, this list of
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
 */
#ifndef __RADAR_FRAME_H__
#define __RADAR_FRAME_H__

#include "at_common.h"
#include "radar_param.h"

typedef enum {
	CHIRP_STBY = 0x0U,
	CHIRP_IDLE = 0x1U,
	CHIRP_RISE = 0x2U,
	CHIRP_JUMP = 0x3U,
	CHIRP_FALL = 0x4U,
	CHIRP_STOP = 0x5U,

	CHIRP_STATE_MAX = 0x7U,
} chirp_state_t;

typedef enum {
	TX_BPM_PHASE_SHIFTER_RANDOM = 0,
	TX_BPM_PHASE_SHIFTER_NOT_RANDOM = 1,
	TX_BPM_PHASE_0_DEGREE = 2,
	TX_BPM_STOP = 3
} tx_bpm_ctrl_t;

typedef enum {
	TX_PHASE_START_0_DEGREE = 0,
	TX_PHASE_START_180_DEGREE = 1
} tx_phase_shift_start_t;

typedef enum {
	TRIGGER_MODE_INTERNAL,
	TRIGGER_MODE_EXTERNAL
} trigger_mode_t;

typedef enum {
	FALL_MODE_LINEAR = 0,
	FALL_MODE_HALF = 1
} fall_mode_t;

typedef struct {
	u32 start_freq_mhz;     /**< Start frequency, unit @ref START_FREQ_UNIT */
	u32 chirp_num;          /**< Number of chirps repeated in this profile */
	u32 rise_step_time;     /**< Settling time for each rise step, unit @ref CHIRP_TIME_UNIT */
	u32 rise_step_freq_khz; /**< Step frequency of rising, unit @ref STEP_FREQ_UNIT */
	u32 rise_step_num;      /**< Step number of rising */
	fall_mode_t fall_mode;  /**< Falling mode selection */
	u32 fall_step_time;     /**< Settling time for each fall step, unit @ref CHIRP_TIME_UNIT */
	u32 fall_step_freq_khz; /**< Step frequency of falling, invalid in FALL_MODE_HALF, unit @ref STEP_FREQ_UNIT */
	u32 fall_step_num;      /**< Step number of falling */
	u32 idle_time;          /**< Idle time between chirps, unit @ref CHIRP_TIME_UNIT */
	u32 jump_to_freq_mhz;   /**< Frequency jump to before falling, 0 or invalid value will disable jump, unit @ref
	                              JUMP_FREQ_UNIT */
	u32 jump_wait_time;     /**< Waiting time after jump, unit @ref CHIRP_TIME_UNIT */
} chirp_profile_t;

typedef struct {
	u32 chirp_num;
	tx_bpm_ctrl_t tx_bpm;
	tx_phase_shift_start_t tx_phase;
} tx_profile_t;

typedef struct {
	u8 chirp_start_id;
	u8 chirp_end_id;
	u8 tx_start_id;
	u8 tx_end_id;
	u16 repeat_times;
	u8 bpm_en;
	u8 bpm_rst;
	u32 bpm_seed;
	u32 subfrm_delay_us; /**< Subframe delay of this subframe between different subframes switching, unit @ref
	                       SUBFRAME_TIME_UNIT, resolution @ref SUBFRAME_TIME_RESOLUTION */
} subframe_profile_t;

typedef struct {
	u32 repeat_times; /**< Frame number of repetitions, 65536 means never stop */
	u32 interval_us;  /**< Interval between frames, unit @ref FRAME_TIME_UNIT,
	                       resolution @ref FRAME_TIME_RESOLUTION */
	u32 bpm_seed;
	u8 subfrm_id[SUB_FRAME_NUM]; /**< Subframe id to be used, each subframe can be selected independently */
	u8 subfrm_num;               /**< Subframe sequence(subfrm_id[0]-subfrm_id[subfrm_num-1]) to be used, max 7 */
} frame_cfg_t;

void radar_chirp_profile_config(u8 id, const chirp_profile_t *cfg);
void radar_tx_profile_config(u8 id, const tx_profile_t *cfg);
u32 radar_tx_bpm_ctrl_get(u8 id);
void radar_tx_bpm_ctrl_set(u8 id, u32 tx_bpm);

u8 radar_subframe_chirp_start_get(u8 id);
u8 radar_subframe_chirp_end_get(u8 id);
u32 radar_subframe_repeat_times_get(u8 id);
void radar_subframe_repeat_times_set(u8 id, u32 repeat_times);
void radar_subframe_profile_config(u8 id, const subframe_profile_t *cfg);

u8 radar_subframe_id_get(u8 subfrm);
u8 radar_subframe_num_get(void);
void radar_subframe_num_set(u8 subfrm_num);
void radar_frame_config(const frame_cfg_t *cfg);

/**
 * @brief set chirp start frequency in MHz
 *
 * @param id Chirp profile ID, range 0-7
 * @param value start frequency in MHz.
 */
void radar_chirp_profile_start_freq_set(u8 id, u32 value);

/**
 * @brief set chirp start frequency in KHz
 *
 * @param id Chirp profile ID, range 0-7
 * @param value start frequency in KHz.
 */
void radar_chirp_profile_start_freq_khz_set(u8 id, u32 value);
u32 radar_chirp_profile_start_freq_khz_get(u8 id);
u32 radar_chirp_band_width_get(u8 id);

void radar_chirp_state_wait(chirp_state_t chirp_state_type);

void radar_frame_trigger_mode_set(trigger_mode_t mode);
void radar_frame_start(void);
void radar_frame_stop(void);
void radar_triger_en(void);

/**
 * @brief Set pa-on time before idle over.The larger value leads to later pa-on, which will reduce
 * some power consumption.
 *
 * @param ticks Delay time after falling over, unit 0.1 us
 */
void radar_faston_time_set(u8 ticks);

/**
 * @brief get current frame interval
 *
 * @return u32 frame interval(us)
 */
u32 radar_frame_interval_get(void);
void radar_frame_interval_set(u32 us);

void radar_frame_repeat_times_set(u32 value);
u32 radar_frame_repeat_times_get(void);

void radar_chirp_num_set(u8 id, u32 chirp_num);
u32 radar_chirp_num_get(u8 id);

u32 radar_frame_wf_frm_cnt_get(void);
void radar_frame_wf_frm_clear(void);

#endif
