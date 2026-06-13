/**
 * Copyright (c) 2025, Airtouching Intelligence Technology.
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
/*******************************************************************************
**                     Includes                                               **
*******************************************************************************/
//standard library
#include <stdio.h>
#include <string.h>

//Hardware Abstraction Layer
#include "hal_clock.h"
#include "hal_uart.h"
#include "hal_dualtimer.h"
#include "hal_fft.h"
#include "hal_radar.h"

//LL library
#include "pmu.h"

#include "atlog.h"
#include "at_malloc.h"
#include "common.h"
#include "radar_fmcw.h"
#include "at_malloc_defs.h"

#include "range_fft_ulp_main.h"
#include "cfg_radar_profile.h"

/*******************************************************************************
**                     Defines                                                **
*******************************************************************************/
#define FRAME_INTERVAL_MS         (333)

#define SLEEP_DELAY_TIME_MS       3		/* For fake radar_algo_process */

/* retention memory structure definition. */
typedef struct deep_sleep_ret_mem {
	u32 rx_subfrm_id;
} deep_sleep_ret_mem_t;

/*******************************************************************************
**                     Global variable                                        **
*******************************************************************************/

/*******************************************************************************
**                     Private variable                                       **
*******************************************************************************/
static u16 g_radar_buffer[FRAME_HEADER_LEN + OUT_DAT_SIZE / 2 ] FFT_BUF_ATTRIBUTES = {0};
static u16 *fft_output_buffer = NULL;

static radar_frame_hdr_t *frame_header =  (radar_frame_hdr_t*)g_radar_buffer;

static volatile enum_fifo_wp_status fifo_state = DEV_FIFO_WP_NA;

/*******************************************************************************
**                      Private Function Definitions                           **
*******************************************************************************/
/* Hardware initialization group */
static void platform_init(void);
__STATIC_INLINE void mcu_init(void);
static void app_sensor_log_uart_init(void);

static u8 bootmode_check(void);

static void radar_hw_rf_init(void);
static void radar_hw_dpu_init(void);
static void radar_hw_init(void);

/* Power management group */
static void wakeup_timer_setup(void);

/* data handling group */
static void adc_fft_win_cfg(void);
static void fft_half_isr(void);
static void fft_end_isr(void);
static u32  get_current_data_addr(void);
static int  app_radar_start(void);
static int  app_radar_result(void);

static int deep_sleep_ret_mem_init(void);
static int deep_sleep_ret_mem_load(void);
static int deep_sleep_ret_mem_save(void);

/*******************************************************************************
**                      Global Function Definitions                           **
*******************************************************************************/
int main(void)
{
//Step1:system initialization
	platform_init();
	radar_hw_init();

//Step2:Radar data acquisition
	app_radar_start();
	while (app_radar_result() != 0) {
		__WFI();	// Wait for interrupt wake up
	}

	/*
	warning : Please do not put any operation unrelated to rf between hal_radar_start and hal_radar_stop
	*/
	hal_radar_stop();

//Step3:process_radar_data
	delay_ms(SLEEP_DELAY_TIME_MS);	/* For fake radar_algo_process */

	deep_sleep_ret_mem_save();

//Step4:Low power management
	wakeup_timer_setup();

	pmu_dcdc_deinit();
	pmu_enter_sleep();
	/* It will enter the sleep mode and run again after being awakened by the timer */
	for (;;) {}
}

/*******************************************************************************
**                      Private Function Definitions                           **
*******************************************************************************/
static void platform_init(void)
{
	mcu_init();

#if defined(ULP_PROG_1) || defined(CFG_LOG)
	app_sensor_log_uart_init();
	set_log_level(LOG_DEFAULT_LEVEL);
#endif

#ifdef ULP_PROG_1
	printf("ULP FlashRun -- %s, %s \r\n", __DATE__, __TIME__);
	ulp_mem_init();
	bootmode_check();
	pmu_set_dvs(1);
	if(0u != deep_sleep_ret_mem_init())
	{
		printf("Error: deep_sleep_ret_mem_init!!! \r\n");
		while(1);
	}
#endif /* ULP_PROG_1 */

#ifdef ULP_PROG_2
	//printf("ULP RamRun -- %s, %s \r\n", __DATE__, __TIME__);
	deep_sleep_ret_mem_load();
#endif
}

 __STATIC_INLINE void mcu_init(void)
{
	/* System clock initialization */
	hal_clk_init(SYS_FLASH_CLK_SEL);
	/* Only power consumption is affected by osc_en, but function and rf are not affected */
	pmu_por_osc_disable();
	pmu_mode_set(PMU_MODE_SEL);

	hal_dualtimer_init();
}

static void app_sensor_log_uart_init(void)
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

#ifdef ULP_PROG_1
extern const int ramrun_image_len;
extern const unsigned char ramrun_image[];
#ifdef PARA_RAMRUN_BOOTMODE_ADDR
#define RAMRUN_BOOTMODE_ADDR    PARA_RAMRUN_BOOTMODE_ADDR
#else
#define RAMRUN_BOOTMODE_ADDR    (0x20008000) 	/* Set the startup address if boot from a specified address. */
#endif

static u8 bootmode_check(void)
{
	u8 btm = pmu_get_bootmode();

	switch (btm) {
	case PMU_BOOTMODE_INIT:
	case PMU_BOOTMODE_FLASH:
#ifdef ULP_PROG_1
		memcpy((void *)RAMRUN_BOOTMODE_ADDR, (void *)ramrun_image, ramrun_image_len);
		pmu_set_bootmode(PMU_BOOTMODE_ADDR);
		pmu_set_boot_addr(RAMRUN_BOOTMODE_ADDR);

		/* enable sram retention */
		pmu_set_retention(1);
		pmu_retention_select(PMU_RETENTION_ALL);
#endif
		break;

	case PMU_BOOTMODE_SRAM1:
		break;

	case PMU_BOOTMODE_ADDR:
		logi("\n addr run %d ...\r\n", btm);
		break;
	default:
		pmu_set_bootmode(PMU_BOOTMODE_INIT);
		break;
	}

	return btm;
}
#endif

static void radar_hw_rf_init(void)
{
	fft_output_buffer = &g_radar_buffer[FRAME_HEADER_LEN];

#ifdef ULP_PROG_1
	radar_fmcw_cfg();

	/* Initialize this parameter ，because 0x20020000 was overwritten in dc_cal */
	frame_header->radar_common_cfg.rxSubFrameId = 0U;

	adc_fft_win_cfg();

	adc_range_fft_para_t fft_cfg = {0};
	fft_cfg.enable =  1;
#ifdef FFT_DC_CUT_ENABLE
	fft_cfg.dc_cut = 1;
#endif
	fft_cfg.num_adc_ch = FFT_MONO_ADC_CH;
#if FFT_NUM_ADC_CH == 2
	fft_cfg.num_adc_ch = FFT_DUAL_ADC_CH;
#endif
	fft_cfg.shift_value = 0x4;
	fft_cfg.fft_point = FFT_SIZE;
	fft_cfg.nframe = FFT_NFRAME;
	fft_cfg.rfft_upper_rb = FFT_OUT_VALID_RB;
	fft_cfg.in_frame_size = FFT_INPUT_SIZE;
	fft_cfg.out_buf = (u32)fft_output_buffer;
	fft_cfg.half_int_en = 0;
	fft_cfg.end_callback = fft_end_isr;
	fft_cfg.half_callback = fft_half_isr;

	hal_fft_set_config(FFT_IDX_CONFIG_ADC_RANGE_FFT,(void*)&fft_cfg);
#else
	(void)hal_radar_burst_init(RADAR_PRF_RFE_RX_NUM);

#ifdef CFG_RADAR_CHIRP_SWCTRL_EN
	hal_radar_chirp_swctrl_init();
#else
	radar_irq_enable(false, RADAR_IRQ_FRAME_START);
#endif /* #ifdef CFG_RADAR_CHIRP_SWCTRL_EN */
#endif

	hal_radar_ulp_start();
}

static void radar_hw_dpu_init(void)
{
#ifdef ULP_PROG_1
	hal_fft_init();
#else
	hal_fft_ulp_init();
	hal_fft_notify_set(FFT_ADC_RANGE_FFT_MODE,NULL,fft_end_isr);
#endif
}

static void radar_hw_init(void)
{
	radar_hw_dpu_init();
	radar_hw_rf_init();
}

static void wakeup_timer_setup(void)
{
	pmu_set_wakeup_time(FRAME_INTERVAL_MS);
	pmu_enable_wakeup_source(PMU_WAKEUP_TIMER);
}

static void fft_end_isr(void)
{
	fifo_state = DEV_FIFO_WP_END;
	frame_header->radar_common_cfg.rxSubFrameId++;
}

static void fft_half_isr(void)
{
	fifo_state = DEV_FIFO_WP_HALF;
}

static u32 get_current_data_addr(void)
{
	u32 d_update = 0;

	critical_section_start();
	if(fifo_state != DEV_FIFO_WP_NA) {
		d_update = (u32)fft_output_buffer;
	}
	critical_section_end();

	return d_update;
}

static int app_radar_start(void)
{
	hal_radar_start();

	return 0;
}

/**
 * @brief Check Radar DSP result.
 *
 * @return 0 on success; -1 on failure.
 */
int app_radar_result(void)
{
	u32 rdat_dat = 0;
	s32 ret = -1;

	rdat_dat = get_current_data_addr();
	if (rdat_dat != 0) {

		ret = 0;
	}

	return ret;
}

static int deep_sleep_ret_mem_init(void)
{
	void *ptr = NULL;

	/* ULP_MEM_TEST01_ID for radar frame header retention memory. */
	ptr = at_malloc_pool(AT_MEM_POOL_0_ID, sizeof(deep_sleep_ret_mem_t));
	if (NULL == ptr) {
		printf("Error: at_malloc_pool POOL 0 for %d bytes!!!\r\n", sizeof(deep_sleep_ret_mem_t));
		return -1;
	}
	ulp_mem_set_addr(ULP_MEM_AT_ID_1, (u32)ptr);

	return 0;
}

static int deep_sleep_ret_mem_load(void)
{
	deep_sleep_ret_mem_t *ptr = NULL;

	ptr = (deep_sleep_ret_mem_t *)ulp_mem_get_addr(ULP_MEM_AT_ID_1);
	frame_header->radar_common_cfg.rxSubFrameId = ptr->rx_subfrm_id;

	printf("%s, rxSubFrameId = %d.\r\n", __func__, ptr->rx_subfrm_id);

	return 0;
}

static int deep_sleep_ret_mem_save(void)
{
	deep_sleep_ret_mem_t *ptr = NULL;

	ptr = (deep_sleep_ret_mem_t *)ulp_mem_get_addr(ULP_MEM_AT_ID_1);
	ptr->rx_subfrm_id = frame_header->radar_common_cfg.rxSubFrameId;

	//printf("%s, rxSubFrameId = %d.\r\n", __func__, ptr->rx_subfrm_id);

	return 0;
}

static void adc_fft_win_cfg(void)
{
	fft_win_para_t win_cfg = {
#ifdef WIN_ENABLE
		.enable = 1,
		.waddr    = (u32)win,
#else
		.enable = 0,
		.waddr    = (u32)NULL,
#endif
		.fft_mode = FFT_ADC_RANGE_FFT_MODE,
	};

	hal_fft_set_config(FFT_IDX_CONFIG_ADC_WIN,(void*)&win_cfg);
}
