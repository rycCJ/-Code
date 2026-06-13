#include "at_malloc.h"
#include "at_malloc_defs.h"
#include "atlog.h"
#include "ci_main.h"
#include "ci_ulp.h"
#include "ci_ulp_cmd_proc.h"
#include "clock.h"
#include "common.h"
#include "gpio.h"
#include "hal_clock.h"
#include "hal_dualtimer.h"
#include "hal_fft.h"
#include "hal_radar.h"
#include "hal_timer.h"
#include "hal_uart.h"
#include "handle_mdet_info.h"
#include "jiffies.h"
#include "memory_map.h"
#include "pmu.h"
#include "radar_hw_init.h"
#include "radar_profile_init.h"
#include "spi_flash_drv.h"
#include "switch_tm.h"
#include "sys_timer.h"
#include "target_config.h"
#include "ulp_mem.h"
#include "version.h"
#include <stdlib.h>
#include <string.h>
#include "self_check.h"

#if defined(CFG_EOL_TESTMOD) && defined(CFG_CI) && defined(ULP_PROG_1)
#include "app_eol.h"
#endif

#if defined(CFG_APP_PRESENCE_ULP)
#include "app_presence_ulp.h"
#if defined(CFG_CI)
#include "app_presence_ci.h"
#endif
#endif

#if defined(ULP_PROG_1) && defined(CFG_EXTI_ULP)
#include "k_msg.h"
#include "ci_main.h"
#include "jiffies.h"
#include "sys_timer.h"
#include "osal_timer.h"
#endif

#if defined(ULP_PROG_1) && defined(CFG_OTA)
#include "k_msg.h"
#include "ci_main.h"
#include "ci_port.h"
#include "jiffies.h"
#include "sys_timer.h"
#include "osal_timer.h"
#include "ymodem.h"
#include "ci_dld.h"
#include "force_jump.h"
#endif

/* Configurable ----------------------------------------------------------------------------------*/

#define SWITCH_TM1_CNT_MIN  (5U)
#define SWITCH_TM1_CNT_MAX  (7U)
#define SWITCH_TM_CLR_TO_MS (15000U)

/* Private Variables -----------------------------------------------------------------------------*/

#if defined(ULP_PROG_2) && defined(CFG_CI)
static u8 m_sys_state;
#endif

/* Private Functions -----------------------------------------------------------------------------*/

#ifdef CFG_SWITCH_TM
static void switch_tm_entry(void)
{
	u8 tm_cnt;

	logi("%s\r\n", __func__);

	tm_cnt = switch_tm_proc(SWITCH_TM_CLR_TO_MS);

	if ((tm_cnt >= SWITCH_TM1_CNT_MIN) && (tm_cnt <= SWITCH_TM1_CNT_MAX)) {
		ci_ulp_start();
	} else if (tm_cnt > SWITCH_TM1_CNT_MAX) {
		(void)tm_clr_powerup_time();
		logi("clr nv data\r\n");
	} else {
		/* Nothing */
	}
}
#endif /* CFG_SWITCH_TM */

/* Function Implementations ----------------------------------------------------------------------*/

static void pre_init(void)
{
#if defined(ULP_PROG_2) && defined(CFG_CI)
	ci_radar_int_init();
	m_sys_state = gpio_get_value(RADAR_INT_PIN);
#endif
}

static void mcu_init(void)
{
	hal_clk_init(SYS_FLASH_CLK_SEL);
	/* Only power consumption is affected by osc_en, but function and rf are not affected */
	pmu_por_osc_disable();
	pmu_mode_set(PMU_MODE_SEL);

#ifdef ULP_PROG_1
	pmu_bor_set(0x20, true);
#endif
	hal_dualtimer_init();
#ifdef CFG_POWER_DRIVE_LOW
	pmu_version_id_t ver = pmu_version_id_get();
	if (ver == PMU_CHIP_U01_A || ver == PMU_CHIP_U01_B ||
		ver == PMU_CHIP_U02_A || ver == PMU_CHIP_U02_B) {
		dcdc_vout_jump(0x3);
	}
#endif
    
    #ifdef ULP_PROG_1 //初始化OUT端口电平
    gpio_set_pinmux(RADAR_OUT_PIN, 1);
	gpio_set_direction(RADAR_OUT_PIN, GPIO_DIR_OUTPUT);
    #if defined(ULP_PROG_1) && defined(CFG_PWRON_SELF_CHECK)
    selfChkProc();
    #endif
    #endif
}


#ifdef ULP_PROG_1

extern const int ramrun_image_len;
extern const unsigned char ramrun_image[];
#ifdef PARA_RAMRUN_BOOTMODE_ADDR
#define RAMRUN_BOOTMODE_ADDR    PARA_RAMRUN_BOOTMODE_ADDR
#else
#define RAMRUN_BOOTMODE_ADDR    (0x2000c000)
#endif

u8 bootmode_check(void)
{
	u8 btm = pmu_get_bootmode();

	switch (btm) {
	case PMU_BOOTMODE_INIT:
	case PMU_BOOTMODE_FLASH:
		logi("\n flash run %d ...\r\n", btm);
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
		logi("\n sram run %d ...\r\n", btm);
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

static void platform_init(void)
{
	mcu_init();

#if defined(ULP_PROG_2) && defined(CFG_CI)
	if (1U == m_sys_state) {
		ci_ulp_cmd_main();
		/* NOTE will sleep in ci_ulp_cmd_main */
		exit(0);
	}
#endif

#if defined(ULP_PROG_1) || defined(CFG_LOG)
	app_presence_log_uart_init();
	set_log_level(LOG_DEFAULT_LEVEL);
#endif

#if defined(ULP_PROG_1)
	show_version();
	ulp_mem_init();
	bootmode_check();
	pmu_set_dvs(1);
#ifdef CFG_CI
	k_msg_init();
	sys_tick_init();
	sys_timer_init();
	ci_main_init();

	ci_ulp_active_timer_start();
#endif
#endif /* ULP_PROG_1 */
}

#if defined(ULP_PROG_1) && defined(CFG_CI) /* CI depends on CFG_OTA or CFG_EOL_TESTMOD */
static void ci_config_proc(void)
{
#ifdef CFG_SWITCH_TM
	switch_tm_entry();
#endif
	for (;;) {
		k_msg_loop();
		if (1U == ci_ulp_exit_confirm()) {
			logi("ci ulp exit!\r\n");
			break; /* None ci event, just break this loop. */
		}
        #ifdef CFG_PWRON_SELF_CHECK
        selfChkProc();
        #endif
	}
}
#endif /* ULP_PROG_1 && CFG_CI */

static void app_proc(void)
{
	app_presence_ulp_init();
	app_presence_ulp_proc();
	app_presence_enter_sleep();
}

static void enter_sleep(void)
{
#ifdef ULP_PROG_1
	pmu_enable_gpio_wakeup(1U << (u8)(RADAR_INT_PIN - GPIO_AON_0));
#endif
	pmu_enter_sleep();
}

/*------------------------------------------  MAIN  ----------------------------------------------*/

int main(void)
{   
	pre_init();
	platform_init();
	radar_hw_init();
    
    #if defined(ULP_PROG_1) && defined(CFG_CI) /* CI depends on CFG_OTA or CFG_EOL_TESTMOD */
    app_presence_ci_init();
    ci_config_proc();
    #endif /* ULP_PROG_1 && CFG_CI */  
    
    #if defined(ULP_PROG_1) && defined(CFG_PWRON_SELF_CHECK)
    while (selfChkProc() != 0) {
        ;
    }
    #endif
    
	app_proc();
	pmu_dcdc_deinit();
	enter_sleep();

	return 0;
}
