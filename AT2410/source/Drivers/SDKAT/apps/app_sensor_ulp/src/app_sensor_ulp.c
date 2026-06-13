#include <string.h>
#include "clock.h"
#include "pmu.h"
#include "gpio.h"
#include "hal_radar.h"
#include "hal_uart.h"
#include "radar_out.h"
#include "common.h"
#include "at_malloc.h"
#include "at_malloc_defs.h"
#include "handle_mdet_info.h"
#include "app_sensor_ulp.h"
#include "output_config.h"
#include "target_config.h"
#include "atlog.h"
#include "ulp_mem.h"
#include "app_sensor_settings.h"
#include "hal_random.h"

#if defined(CFG_OTA) && defined(ULP_PROG_2)
#include "force_jump.h"
#endif
#include "radar_hw_init.h"

#if defined(CFG_PWRON_SELF_CHECK)
#include "self_check.h"
#endif

#if defined(ULP_PROG_1) || defined(ULP_PROG_2)
#include "ci_auto_report.h"
#endif

/* Configurable ----------------------------------------------------------------------------------*/

//#define DBG_DET_CNT /* count the number of triggers */

#ifdef CFG_DUMP_FMCW_DATA
#define DBG_OUTPUT_DELAY_MS  15
#else
#define DBG_OUTPUT_DELAY_MS  0
#endif

/**
 * @brief app sensor ulp context
 */
typedef struct {
	void *md_hdl;
	u32   sensor_wakeup_frame_ival;
#ifdef DBG_DET_CNT
	u32 det_cnt; /* count every frames */
	u32 prev_fid; /* previous frame id */
	u32 det_discont_cnt; /* count discontinuous frames */
#endif

#ifdef CFG_OTA
	u32 ota_ready_to_dld;    /**< 0 -- not ready; 1 -- read */
	u32 ota_pin_trigger_cnt; /**< OTA pin trigger count, for time measurement */
#endif

#ifdef CFG_PWRON_SELF_CHECK
	u32 ulp_self_check_state;
#endif
} sensor_ulp_ctx_t;

/* Private Variables -----------------------------------------------------------------------------*/

static sensor_ulp_ctx_t *m_sensor_ctx = NULL;
static radar_out_cfg_t *radar_out_cfg = NULL;

/* Function Implementations ----------------------------------------------------------------------*/
static void output_io_config(gpio_pin_t gpio)
{
	gpio_set_pinmux(gpio, 1);
	gpio_set_direction(gpio, GPIO_DIR_OUTPUT);
}

static void sensor_ulp_frame_val_set(u32 frame_ival_ms)
{
	m_sensor_ctx->sensor_wakeup_frame_ival = frame_ival_ms;

#if defined(ULP_PROG_1) || defined(ULP_PROG_2)
	ci_auto_report_set_tick_ms(frame_ival_ms);
#endif
}

static void sensor_ulp_fps_init(u32 fps)
{
	u32 frame_ival_ms;

	switch (fps) {
	case SENSOR_ULP_DET_FPS_1HZ:
		frame_ival_ms =  1000;
		radar_ulp_md_fps_cfg(m_sensor_ctx->md_hdl,MDET_ULP_FPS_1HZ,MDET_ULP_FPS_1HZ);
		break;

	case SENSOR_ULP_DET_FPS_2HZ:
		frame_ival_ms =  500;
		radar_ulp_md_fps_cfg(m_sensor_ctx->md_hdl,MDET_ULP_FPS_2HZ,MDET_ULP_FPS_2HZ);
		break;

	case SENSOR_ULP_DET_FPS_3HZ:
		frame_ival_ms =  333;
		radar_ulp_md_fps_cfg(m_sensor_ctx->md_hdl,MDET_ULP_FPS_3HZ,MDET_ULP_FPS_3HZ);
		break;

	case SENSOR_ULP_DET_FPS_4HZ:
		frame_ival_ms = 250;
		radar_ulp_md_fps_cfg(m_sensor_ctx->md_hdl,MDET_ULP_FPS_4HZ,MDET_ULP_FPS_4HZ);
		break;

	case SENSOR_ULP_DET_FPS_8HZ:
		frame_ival_ms = 125;
		radar_ulp_md_fps_cfg(m_sensor_ctx->md_hdl,MDET_ULP_FPS_8HZ,MDET_ULP_FPS_8HZ);
		break;

	case SENSOR_ULP_DET_FPS_10HZ:
		frame_ival_ms = 100;
		radar_ulp_md_fps_cfg(m_sensor_ctx->md_hdl,MDET_ULP_FPS_10HZ,MDET_ULP_FPS_10HZ);
		break;

	case SENSOR_ULP_DET_FPS_20HZ:
		frame_ival_ms = 50;
		radar_ulp_md_fps_cfg(m_sensor_ctx->md_hdl,MDET_ULP_FPS_20HZ,MDET_ULP_FPS_20HZ);
		break;

	case SENSOR_ULP_DYNAMIC_DET_FPS_1HZ_4HZ:
		frame_ival_ms = 250;
		radar_ulp_md_fps_cfg(m_sensor_ctx->md_hdl,MDET_ULP_FPS_1HZ,MDET_ULP_FPS_4HZ);
		break;

	case SENSOR_ULP_DYNAMIC_DET_FPS_2HZ_4HZ:
		frame_ival_ms = 250;
		radar_ulp_md_fps_cfg(m_sensor_ctx->md_hdl,MDET_ULP_FPS_2HZ,MDET_ULP_FPS_4HZ);
		break;

	case SENSOR_ULP_DYNAMIC_DET_FPS_1HZ_3HZ:
		frame_ival_ms = 333;
		radar_ulp_md_fps_cfg(m_sensor_ctx->md_hdl,MDET_ULP_FPS_1HZ,MDET_ULP_FPS_3HZ);
		break;

	case SENSOR_ULP_DYNAMIC_DET_FPS_2HZ_3HZ:
		frame_ival_ms = 333;
		radar_ulp_md_fps_cfg(m_sensor_ctx->md_hdl,MDET_ULP_FPS_2HZ,MDET_ULP_FPS_3HZ);
		break;
	}

	sensor_ulp_frame_val_set(frame_ival_ms);

#ifdef RADAR_OUT_EN
	/* context initialization */
	radar_out_interval_set(radar_out_cfg, frame_ival_ms);
	radar_out_cfg_init(radar_out_cfg);
	radar_out_gpio_set(radar_out_cfg, RADAR_OUT_PIN);
#endif
}

static void sensor_ulp_frame_chirp_init(u32 chirp_num)
{
	switch (chirp_num) {
	case SENSOR_ULP_DET_FRAME_1CHIRP:
		radar_rf_low_chirp_cfg();
		radar_ulp_md_chirp_num_cfg(m_sensor_ctx->md_hdl,1,1);
		break;

	case SENSOR_ULP_DET_FRAME_8CHIRP:
		radar_rf_high_chirp_cfg();
		radar_ulp_md_chirp_num_cfg(m_sensor_ctx->md_hdl,8,8);
		break;
	}
}

static void sensor_ulp_ctx_init(void)
{
#ifdef ULP_PROG_1
	/* context memory malloc */
	m_sensor_ctx = (sensor_ulp_ctx_t *)at_malloc_pool(AT_MEM_POOL_0_ID, sizeof(sensor_ulp_ctx_t));
	ulp_mem_set_addr(ULP_MEM_AT_ID_4, (u32)m_sensor_ctx);

	radar_out_cfg = (radar_out_cfg_t *)at_malloc_pool(AT_MEM_POOL_0_ID, sizeof(radar_out_cfg_t));
	ulp_mem_set_addr(ULP_MEM_AT_ID_5, (u32)radar_out_cfg);


#ifdef DBG_DET_CNT
	m_sensor_ctx->det_cnt = 0;
	m_sensor_ctx->prev_fid = 0xffffffff;
	m_sensor_ctx->det_discont_cnt = 0;
#endif

#ifdef CFG_PWRON_SELF_CHECK
	m_sensor_ctx->ulp_self_check_state = SC_ULP_STATUS_HIGH;
#endif

#endif

#ifdef ULP_PROG_2
	m_sensor_ctx = (sensor_ulp_ctx_t *)ulp_mem_get_addr(ULP_MEM_AT_ID_4);
	radar_out_cfg = (radar_out_cfg_t *)ulp_mem_get_addr(ULP_MEM_AT_ID_5);
#ifdef CFG_PWRON_SELF_CHECK
	self_check_ulp_stute_init(&m_sensor_ctx->ulp_self_check_state);
#endif
#endif
}

static void radar_algo_init(void)
{
#ifdef ULP_PROG_1
	sensor_radar_setting_t *det_cfg = (sensor_radar_setting_t*)app_sensor_ulp_setting_get();

	m_sensor_ctx->md_hdl = radar_ulp_md_instance_get();
	ulp_mem_set_addr(ULP_MEM_AT_ID_3, (u32)m_sensor_ctx->md_hdl);

	sensor_ulp_fps_init(PARA_DET_FRAME_RATE);
	sensor_ulp_frame_chirp_init(PARA_DET_FRAME_CHIRP);

	radar_fmcw_ulp_md_init(m_sensor_ctx->md_hdl);

#ifdef PN_THRESHOLD_EN
	radar_fmcw_md_set_pn_mode(m_sensor_ctx->md_hdl, 1);
#endif
	radar_fmcw_md_set_det_delta(m_sensor_ctx->md_hdl, MD_PROFILE_BASELINE, det_cfg->delta_sto);
	radar_fmcw_md_set_sensitivity(m_sensor_ctx->md_hdl,MD_PROFILE_BASELINE, det_cfg->sensitivity);
	radar_fmcw_md_set_undet_delta(m_sensor_ctx->md_hdl, MD_PROFILE_BASELINE, det_cfg->delta_sta);
#ifdef CFG_MICRO_DET
	radar_fmcw_md_set_sensitivity(m_sensor_ctx->md_hdl,MD_PROFILE_EXTENDED, det_cfg->micro_sensitivity);
	radar_fmcw_md_set_det_delta(m_sensor_ctx->md_hdl, MD_PROFILE_EXTENDED, det_cfg->micro_delta_sto);
	radar_fmcw_md_set_undet_delta(m_sensor_ctx->md_hdl,MD_PROFILE_EXTENDED,det_cfg->micro_delta_sta);
#endif

#ifdef CFG_PRESENCE_DET
	radar_fmcw_md_set_sensitivity(m_sensor_ctx->md_hdl,MD_PROFILE_HIGH, det_cfg->bhr_sensitivity);
	radar_fmcw_md_set_det_delta(m_sensor_ctx->md_hdl, MD_PROFILE_HIGH, det_cfg->bhr_delta_sto);
	radar_fmcw_md_set_undet_delta(m_sensor_ctx->md_hdl, MD_PROFILE_HIGH, det_cfg->bhr_delta_sta);
#endif
#ifdef PARA_MOT_RANGE_RT_LEVEL
	radar_ulp_md_rt_level_cfg(m_sensor_ctx->md_hdl,PARA_MOT_RANGE_RT_LEVEL);
#endif
#ifdef PHASE_SHIFT_180DEGREE_EN
	radar_fmcw_rx1_phase_180_degree_shift(); /* enable rx1 phase shift 180 */
#endif

#ifdef ANGLE_FILTER_EN
	radar_fmcw_md_set_angle_filter(m_sensor_ctx->md_hdl, 1);
#endif
#endif //ULP_PROG_1 end
	m_sensor_ctx->md_hdl = ulp_mem_get_addr(ULP_MEM_AT_ID_3);
	radar_ulp_md_frame_ival_set(m_sensor_ctx->md_hdl,sensor_ulp_frame_val_set);

#ifdef CFG_DUMP_FMCW_DATA
	radar_fmcw_md_ulp_ca(m_sensor_ctx->md_hdl, output_port_send_data);
#endif
}

static u32 radar_algo_process(void)
{
	u32 ret = radar_fmcw_md_perform(m_sensor_ctx->md_hdl);
	return ret;
}

static void radar_algo_det_info(void)
{
	fmcw_det_info_t info = {0};

	radar_fmcw_md_det_info(m_sensor_ctx->md_hdl, &info);

	handle_mdet_info_mot(&info);
}

#ifdef DBG_DET_CNT
static void radar_det_trigger_info(void)
{
	fmcw_det_info_t info = {0};

	radar_fmcw_md_det_info(m_sensor_ctx->md_hdl, &info);
	m_sensor_ctx->det_cnt++;

	app_sensor_log_uart_init();
	if ((m_sensor_ctx->prev_fid + 1) != info.frame_idx) {
		m_sensor_ctx->det_discont_cnt++;
		at_printf("\r\n\ndetect_time: %d\r\n", m_sensor_ctx->det_discont_cnt);
	}
	m_sensor_ctx->prev_fid = info.frame_idx;

	at_printf("dcnt=%d, dist=%dcm, fid=%d\n\r", m_sensor_ctx->det_cnt, info.range_val/10, info.frame_idx);

	while (uart_get_status(UART_LOG_PORT, UART_BUSY) != 0U);
}
#endif

__STATIC_INLINE void det_info_upload(u32 det_val)
{

	radar_algo_det_info();

#ifdef DBG_DET_CNT
	radar_det_trigger_info();
#endif
}

static void wakeup_timer_setup(u32 frame_ival)
{
#if defined (CFG_FRAME_INTERVAL_RANDOM_ULP)
	hal_random_seed_init();
	u32 frame_interval = 0;
	u32 cycle = 0;
	cycle = hal_get_random_num(0,FRM_INTVL_STEP_CNT);
	frame_interval = (frame_ival - DBG_OUTPUT_DELAY_MS) * (SLEEP_CLOCK_FREQ / 1000U) + cycle;
	pmu_wakeup_tick_set(frame_interval);
#else
	pmu_set_wakeup_time((frame_ival - DBG_OUTPUT_DELAY_MS) > 0 ? (frame_ival - DBG_OUTPUT_DELAY_MS) : DBG_OUTPUT_DELAY_MS);
#endif
	pmu_enable_wakeup_source(PMU_WAKEUP_TIMER);
}

void app_sensor_log_uart_init(void)
{
	static u8 init_flag = 0;

	if (init_flag == 0) {
		uart_cfg_t uart_cfg = {0};

		uart_cfg.baud_rate = UART_LOG_BAUDRATE;
		uart_cfg.parity = UART_PARITY_DISABLE;
		uart_cfg.stop_bits = UART_STOP_BITS_1;
		uart_cfg.data_width = UART_DATA_WIDTH_8BIT;
		uart_cfg.fifo_cfg.fifo_en = 1U;
		hal_uart_init(UART_LOG_PORT, &uart_cfg);
		init_flag = 1;
	}
}

void app_sensor_ulp_init(void)
{
#ifdef CFG_DUMP_FMCW_DATA
	output_dma_config();
#endif
#ifdef ULP_PROG_1
	output_io_config(RADAR_OUT_PIN);
#endif

	sensor_ulp_ctx_init();

	radar_algo_init();

#if defined(ULP_PROG_2) && defined(CFG_PWRON_SELF_CHECK)
	self_check_ulp_entry(PARA_SELF_CHECK_LOOP_CNT, PARA_SELF_CHECK_ON_TIME_MS, PARA_SELF_CHECK_OFF_TIME_MS);
#endif
}

 void app_sensor_enter_sleep(void)
{
	critical_section_start();
#if defined(ULP_PROG_1)
	wakeup_timer_setup(20);
#else
	wakeup_timer_setup(m_sensor_ctx->sensor_wakeup_frame_ival);
	radar_out_interval_set(radar_out_cfg, m_sensor_ctx->sensor_wakeup_frame_ival);
#endif
	critical_section_end();
}

void app_sensor_ulp_proc(void)
{
	u32 det_val = 0;
#ifdef ULP_PROG_2
	det_val = radar_algo_process();

#ifdef RADAR_OUT_EN
	if (det_val) {
		radar_out_ulp_on(radar_out_cfg);
	} else {
		radar_out_ulp_off(radar_out_cfg);
	}
#endif

#if !defined(CFG_DUMP_FMCW_DATA)
	if(det_val) {
		det_info_upload(det_val);
	}
#endif

#ifdef CFG_DUMP_FMCW_DATA
	delay_ms(DBG_OUTPUT_DELAY_MS);
#endif
#endif /* ULP_PROG_2 */

}
