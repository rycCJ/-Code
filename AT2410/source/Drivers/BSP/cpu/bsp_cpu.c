#include "bsp_cpu.h"

#include "pmu.h"
#include "radar.h"
#include "clock.h"
#include "radar_frame.h"
#include "spi_flash_drv.h"
#include "hal_dualtimer.h"

/**
 * 函数名称: bsp_reboot
 * 功能描述: 系统复位
 * 输入参数: nms -- 等待毫秒数(0则不延时等待)
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_reboot(const uint32_t nms)
{
    if (nms > 0) {
        /* 延时nms */
        bsp_delay_ms(nms);
    }

    /* 停止扫频 */
    radar_frame_stop();
    /* 禁止所有NVIC中断 */
    __NVIC_DisableAllIRQs();
    /* 禁止总中断 */
    critical_section_start();
    /* 恢复系统时钟 */
    sysClkReset();

    #if 0
    /* 从BootRom启动，启动后支持用AT_download_tool.exe下载固件 */
    pmu_set_bootmode(PMU_BOOTMODE_INIT);
    #else
    /* 跳过BootRom直接从Flash启动 */
    pmu_set_bootmode(PMU_BOOTMODE_FLASH);
    #endif

    /* 系统软复位 */
    NVIC_SystemReset();
}

/**
 * 函数名称: bsp_delay_us
 * 功能描述: 微秒级延时函数
 * 输入参数: nus -- 延时微秒数
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_delay_us(uint32_t nus)
{
    hal_dualtimer_delay_us(nus);
}

/**
 * 函数名称: bsp_delay_ms
 * 功能描述: 毫秒级延时函数
 * 输入参数: nms -- 延时毫秒数
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_delay_ms(uint32_t nms)
{
    hal_dualtimer_delay_ms(nms);
}

/**
 * 函数名称: bsp_cpu_serial
 * 功能描述: 获取CPU序列码
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 成功CPU序列码，否则返回NULL
 * 其他说明: 无
 */
const char *bsp_cpu_serial(void)
{
    uint8_t op_mode = 0/*3*/;
    static char initined = 0;
    static char uuid[18] = {0, };

    if (initined == 0) {
        initined = 1;

        unsigned long long ullUid = 0;

        critical_section_start();
        spifls_host_clear_fifo_data(TRUE, TRUE);
        spifls_host_send_cmd(0x4B, 0, op_mode, 8);
        spifls_host_get_rx_data((u8 *)&ullUid, 8);
        critical_section_end();

        snprintf(uuid, sizeof(uuid) - 1, "%016llX", ullUid);
    }

    return uuid;
}
