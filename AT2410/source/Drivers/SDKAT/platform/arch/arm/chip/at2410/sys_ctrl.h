#ifndef _SYS_CTRL_H_
#define _SYS_CTRL_H_

#include "globals_macro.h"

#define REG_SYS_CTRL_BASE            0x40105000

typedef struct
{
    REG32        rst_info;    // 0x0
    REG32        pmu_ctrl;    // 0x4
    REG32        clk_div_mcu;    // 0x8
    REG32        clk_div_sclk;    // 0xc
    REG32        clk_div_spi_0;    // 0x10
    REG32        clk_div_spi_1;    // 0x14
    REG32        clk_div_even_32k;    // 0x18
    REG32        clk_gate_ahb;    // 0x1c
    REG32        clk_gate_apb;    // 0x20
    REG32        soft_reset_ahb;    // 0x24
    REG32        soft_reset_apb;    // 0x28
    REG32        sys_ctrl_status;    // 0x2c
    REG32        iomux_sel;    // 0x30
    REG32        gpio_mcu_sel;    // 0x34
    REG32        debug_mcu;    // 0x38
    REG32        gpio_mcu_0_3;    // 0x3c
    REG32        gpio_mcu_4_7;    // 0x40
    REG32        gpio_mcu_8_11;    // 0x44
    REG32        gpio_mcu_12_15;    // 0x48
    REG32        gpio_mcu_16_19;    // 0x4c
    REG32        gpio_status;    // 0x50
    REG32        bus_ctrl;    // 0x54
    REG32        mem_ctrl_0;    // 0x58
    REG32        mem_ctrl_1;    // 0x5c
} HWP_SYS_CTRL_T;

#define hwp_sys_ctrl        ((HWP_SYS_CTRL_T*)REG_SYS_CTRL_BASE)

// 0x0, rst_info
#define RST_INFO_OFFSET        0x0
#define RST_INFO_SYS_POS        0
#define RST_INFO_SYS_RST        0x0
#define RST_INFO_SYS_MSK        ( 0x1 << 0 )
#define RST_INFO_SYS(x)          ( ((x) & 0x1) << 0 )
#define RST_INFO_WDG_POS        1
#define RST_INFO_WDG_RST        0x0
#define RST_INFO_WDG_MSK        ( 0x1 << 1 )
#define RST_INFO_WDG(x)          ( ((x) & 0x1) << 1 )
#define RST_INFO_LOCKUP_POS        2
#define RST_INFO_LOCKUP_RST        0x0
#define RST_INFO_LOCKUP_MSK        ( 0x1 << 2 )
#define RST_INFO_LOCKUP(x)          ( ((x) & 0x1) << 2 )

// 0x4, pmu_ctrl
#define PMU_CTRL_OFFSET        0x4
#define PMU_CTRL_CM0P_PMU_EN_POS        0
#define PMU_CTRL_CM0P_PMU_EN_RST        0x0
#define PMU_CTRL_CM0P_PMU_EN_MSK        ( 0x1 << 0 )
#define PMU_CTRL_CM0P_PMU_EN(x)          ( ((x) & 0x1) << 0 )
#define PMU_CTRL_LOCKUP_RST_EN_POS        1
#define PMU_CTRL_LOCKUP_RST_EN_RST        0x0
#define PMU_CTRL_LOCKUP_RST_EN_MSK        ( 0x1 << 1 )
#define PMU_CTRL_LOCKUP_RST_EN(x)          ( ((x) & 0x1) << 1 )
#define PMU_CTRL_CLK_ADC_INV_POS        2
#define PMU_CTRL_CLK_ADC_INV_RST        0x1
#define PMU_CTRL_CLK_ADC_INV_MSK        ( 0x1U << 2 )
#define PMU_CTRL_CLK_ADC_INV(x)          ( ((x) & 0x1U) << 2 )
#define PMU_CTRL_CLK_SDM_INV_POS        3
#define PMU_CTRL_CLK_SDM_INV_RST        0x0
#define PMU_CTRL_CLK_SDM_INV_MSK        ( 0x1U << 3 )
#define PMU_CTRL_CLK_SDM_INV(x)          ( ((x) & 0x1U) << 3 )
#define PMU_CTRL_RVD_POS        4
#define PMU_CTRL_RVD_RST        0xfff0000
#define PMU_CTRL_RVD_MSK        ( 0xfffffff << 4 )
#define PMU_CTRL_RVD(x)          ( ((x) & 0xfffffff) << 4 )

// 0x8, clk_div_mcu
#define CLK_DIV_MCU_OFFSET        0x8
#define CLK_DIV_MCU_DIV_BYPASS_XTAL_POS        0
#define CLK_DIV_MCU_DIV_BYPASS_XTAL_RST        0x1
#define CLK_DIV_MCU_DIV_BYPASS_XTAL_MSK        ( 0x1U << 0 )
#define CLK_DIV_MCU_DIV_BYPASS_XTAL(x)          ( ((x) & 0x1) << 0 )
#define CLK_DIV_MCU_DIV_LOAD_XTAL_POS        1
#define CLK_DIV_MCU_DIV_LOAD_XTAL_RST        0x0
#define CLK_DIV_MCU_DIV_LOAD_XTAL_MSK        ( 0x1U << 1 )
#define CLK_DIV_MCU_DIV_LOAD_XTAL(x)          ( ((x) & 0x1) << 1 )
#define CLK_DIV_MCU_DIV_EN_XTAL_POS        2
#define CLK_DIV_MCU_DIV_EN_XTAL_RST        0x0
#define CLK_DIV_MCU_DIV_EN_XTAL_MSK        ( 0x1 << 2 )
#define CLK_DIV_MCU_DIV_EN_XTAL(x)          ( ((x) & 0x1) << 2 )
#define CLK_DIV_MCU_DIV_XTAL_POS        4
#define CLK_DIV_MCU_DIV_XTAL_RST        0x2
#define CLK_DIV_MCU_DIV_XTAL_MSK        ( 0x3ffU << 4 )
#define CLK_DIV_MCU_DIV_XTAL(x)          ( ((x) & 0x3ffU) << 4 )
#define CLK_DIV_MCU_DIV_BYPASS_PLL_POS        16
#define CLK_DIV_MCU_DIV_BYPASS_PLL_RST        0x0
#define CLK_DIV_MCU_DIV_BYPASS_PLL_MSK        ( 0x1U << 16 )
#define CLK_DIV_MCU_DIV_BYPASS_PLL(x)          ( ((x) & 0x1) << 16 )
#define CLK_DIV_MCU_DIV_LOAD_PLL_POS        17
#define CLK_DIV_MCU_DIV_LOAD_PLL_RST        0x0
#define CLK_DIV_MCU_DIV_LOAD_PLL_MSK        ( 0x1U << 17 )
#define CLK_DIV_MCU_DIV_LOAD_PLL(x)          ( ((x) & 0x1) << 17 )
#define CLK_DIV_MCU_DIV_EN_PLL_POS        18
#define CLK_DIV_MCU_DIV_EN_PLL_RST        0x1
#define CLK_DIV_MCU_DIV_EN_PLL_MSK        ( 0x1 << 18 )
#define CLK_DIV_MCU_DIV_EN_PLL(x)          ( ((x) & 0x1) << 18 )
#define CLK_DIV_MCU_DIV_PLL_POS        20
#define CLK_DIV_MCU_DIV_PLL_RST        0x5
#define CLK_DIV_MCU_DIV_PLL_MSK        ( 0xffU << 20 )
#define CLK_DIV_MCU_DIV_PLL(x)          ( ((x) & 0xffU) << 20 )
#define CLK_DIV_MCU_CLK_XTAL_SEL_POS        28
#define CLK_DIV_MCU_CLK_XTAL_SEL_RST        0x1
#define CLK_DIV_MCU_CLK_XTAL_SEL_MSK        ( 0x1U << 28 )
#define CLK_DIV_MCU_CLK_XTAL_SEL(x)          ( ((x) & 0x1) << 28 )
#define CLK_DIV_MCU_CLK_PLL_SEL_POS        29
#define CLK_DIV_MCU_CLK_PLL_SEL_RST        0x0
#define CLK_DIV_MCU_CLK_PLL_SEL_MSK        ( 0x1U << 29 )
#define CLK_DIV_MCU_CLK_PLL_SEL(x)          ( ((x) & 0x1) << 29 )
#define CLK_DIV_MCU_CLK_EN_POS        30
#define CLK_DIV_MCU_CLK_EN_RST        0x1
#define CLK_DIV_MCU_CLK_EN_MSK        ( 0x1 << 30 )
#define CLK_DIV_MCU_CLK_EN(x)          ( ((x) & 0x1) << 30 )
#define CLK_DIV_MCU_RVD_POS        31
#define CLK_DIV_MCU_RVD_RST        0x0
#define CLK_DIV_MCU_RVD_MSK        ( 0x1 << 31 )
#define CLK_DIV_MCU_RVD(x)          ( ((x) & 0x1) << 31 )

// 0xc, clk_div_sclk
#define CLK_DIV_SCLK_OFFSET        0xc
#define CLK_DIV_SCLK_DIV_BYPASS_XTAL_POS        0
#define CLK_DIV_SCLK_DIV_BYPASS_XTAL_RST        0x1
#define CLK_DIV_SCLK_DIV_BYPASS_XTAL_MSK        ( 0x1U << 0 )
#define CLK_DIV_SCLK_DIV_BYPASS_XTAL(x)          ( ((x) & 0x1) << 0 )
#define CLK_DIV_SCLK_DIV_LOAD_XTAL_POS        1
#define CLK_DIV_SCLK_DIV_LOAD_XTAL_RST        0x0
#define CLK_DIV_SCLK_DIV_LOAD_XTAL_MSK        ( 0x1U << 1 )
#define CLK_DIV_SCLK_DIV_LOAD_XTAL(x)          ( ((x) & 0x1) << 1 )
#define CLK_DIV_SCLK_DIV_EN_XTAL_POS        2
#define CLK_DIV_SCLK_DIV_EN_XTAL_RST        0x0
#define CLK_DIV_SCLK_DIV_EN_XTAL_MSK        ( 0x1 << 2 )
#define CLK_DIV_SCLK_DIV_EN_XTAL(x)          ( ((x) & 0x1) << 2 )
#define CLK_DIV_SCLK_DIV_XTAL_POS        4
#define CLK_DIV_SCLK_DIV_XTAL_RST        0x2
#define CLK_DIV_SCLK_DIV_XTAL_MSK        ( 0x3ffU << 4 )
#define CLK_DIV_SCLK_DIV_XTAL(x)          ( ((x) & 0x3ffU) << 4 )
#define CLK_DIV_SCLK_DIV_BYPASS_PLL_POS        16
#define CLK_DIV_SCLK_DIV_BYPASS_PLL_RST        0x0
#define CLK_DIV_SCLK_DIV_BYPASS_PLL_MSK        ( 0x1U << 16 )
#define CLK_DIV_SCLK_DIV_BYPASS_PLL(x)          ( ((x) & 0x1) << 16 )
#define CLK_DIV_SCLK_DIV_LOAD_PLL_POS        17
#define CLK_DIV_SCLK_DIV_LOAD_PLL_RST        0x0
#define CLK_DIV_SCLK_DIV_LOAD_PLL_MSK        ( 0x1U << 17 )
#define CLK_DIV_SCLK_DIV_LOAD_PLL(x)          ( ((x) & 0x1) << 17 )
#define CLK_DIV_SCLK_DIV_EN_PLL_POS        18
#define CLK_DIV_SCLK_DIV_EN_PLL_RST        0x1
#define CLK_DIV_SCLK_DIV_EN_PLL_MSK        ( 0x1 << 18 )
#define CLK_DIV_SCLK_DIV_EN_PLL(x)          ( ((x) & 0x1) << 18 )
#define CLK_DIV_SCLK_DIV_PLL_POS        20
#define CLK_DIV_SCLK_DIV_PLL_RST        0x3
#define CLK_DIV_SCLK_DIV_PLL_MSK        ( 0xffU << 20 )
#define CLK_DIV_SCLK_DIV_PLL(x)          ( ((x) & 0xffU) << 20 )
#define CLK_DIV_SCLK_CLK_EN_POS        28
#define CLK_DIV_SCLK_CLK_EN_RST        0x1
#define CLK_DIV_SCLK_CLK_EN_MSK        ( 0x1 << 28 )
#define CLK_DIV_SCLK_CLK_EN(x)          ( ((x) & 0x1) << 28 )
#define CLK_DIV_SCLK_RVD_POS        29
#define CLK_DIV_SCLK_RVD_RST        0x1
#define CLK_DIV_SCLK_RVD_MSK        ( 0x7 << 29 )
#define CLK_DIV_SCLK_RVD(x)          ( ((x) & 0x7) << 29 )

// 0x10, clk_div_spi_0
#define CLK_DIV_SPI_0_OFFSET        0x10
#define CLK_DIV_SPI_0_DIV_BYPASS_XTAL_POS        0
#define CLK_DIV_SPI_0_DIV_BYPASS_XTAL_RST        0x1
#define CLK_DIV_SPI_0_DIV_BYPASS_XTAL_MSK        ( 0x1 << 0 )
#define CLK_DIV_SPI_0_DIV_BYPASS_XTAL(x)          ( ((x) & 0x1) << 0 )
#define CLK_DIV_SPI_0_DIV_LOAD_XTAL_POS        1
#define CLK_DIV_SPI_0_DIV_LOAD_XTAL_RST        0x0
#define CLK_DIV_SPI_0_DIV_LOAD_XTAL_MSK        ( 0x1 << 1 )
#define CLK_DIV_SPI_0_DIV_LOAD_XTAL(x)          ( ((x) & 0x1) << 1 )
#define CLK_DIV_SPI_0_DIV_EN_XTAL_POS        2
#define CLK_DIV_SPI_0_DIV_EN_XTAL_RST        0x0
#define CLK_DIV_SPI_0_DIV_EN_XTAL_MSK        ( 0x1 << 2 )
#define CLK_DIV_SPI_0_DIV_EN_XTAL(x)          ( ((x) & 0x1) << 2 )
#define CLK_DIV_SPI_0_DIV_XTAL_POS        4
#define CLK_DIV_SPI_0_DIV_XTAL_RST        0x2
#define CLK_DIV_SPI_0_DIV_XTAL_MSK        ( 0x3ff << 4 )
#define CLK_DIV_SPI_0_DIV_XTAL(x)          ( ((x) & 0x3ff) << 4 )
#define CLK_DIV_SPI_0_DIV_BYPASS_PLL_POS        16
#define CLK_DIV_SPI_0_DIV_BYPASS_PLL_RST        0x0
#define CLK_DIV_SPI_0_DIV_BYPASS_PLL_MSK        ( 0x1 << 16 )
#define CLK_DIV_SPI_0_DIV_BYPASS_PLL(x)          ( ((x) & 0x1) << 16 )
#define CLK_DIV_SPI_0_DIV_LOAD_PLL_POS        17
#define CLK_DIV_SPI_0_DIV_LOAD_PLL_RST        0x0
#define CLK_DIV_SPI_0_DIV_LOAD_PLL_MSK        ( 0x1 << 17 )
#define CLK_DIV_SPI_0_DIV_LOAD_PLL(x)          ( ((x) & 0x1) << 17 )
#define CLK_DIV_SPI_0_DIV_EN_PLL_POS        18
#define CLK_DIV_SPI_0_DIV_EN_PLL_RST        0x1
#define CLK_DIV_SPI_0_DIV_EN_PLL_MSK        ( 0x1 << 18 )
#define CLK_DIV_SPI_0_DIV_EN_PLL(x)          ( ((x) & 0x1) << 18 )
#define CLK_DIV_SPI_0_DIV_PLL_POS        20
#define CLK_DIV_SPI_0_DIV_PLL_RST        0x3
#define CLK_DIV_SPI_0_DIV_PLL_MSK        ( 0xff << 20 )
#define CLK_DIV_SPI_0_DIV_PLL(x)          ( ((x) & 0xff) << 20 )
#define CLK_DIV_SPI_0_CLK_EN_POS        28
#define CLK_DIV_SPI_0_CLK_EN_RST        0x1
#define CLK_DIV_SPI_0_CLK_EN_MSK        ( 0x1 << 28 )
#define CLK_DIV_SPI_0_CLK_EN(x)          ( ((x) & 0x1) << 28 )
#define CLK_DIV_SPI_0_RVD_POS        29
#define CLK_DIV_SPI_0_RVD_RST        0x1
#define CLK_DIV_SPI_0_RVD_MSK        ( 0x7 << 29 )
#define CLK_DIV_SPI_0_RVD(x)          ( ((x) & 0x7) << 29 )

// 0x14, clk_div_spi_1
#define CLK_DIV_SPI_1_OFFSET        0x14
#define CLK_DIV_SPI_1_DIV_BYPASS_XTAL_POS        0
#define CLK_DIV_SPI_1_DIV_BYPASS_XTAL_RST        0x1
#define CLK_DIV_SPI_1_DIV_BYPASS_XTAL_MSK        ( 0x1 << 0 )
#define CLK_DIV_SPI_1_DIV_BYPASS_XTAL(x)          ( ((x) & 0x1) << 0 )
#define CLK_DIV_SPI_1_DIV_LOAD_XTAL_POS        1
#define CLK_DIV_SPI_1_DIV_LOAD_XTAL_RST        0x0
#define CLK_DIV_SPI_1_DIV_LOAD_XTAL_MSK        ( 0x1 << 1 )
#define CLK_DIV_SPI_1_DIV_LOAD_XTAL(x)          ( ((x) & 0x1) << 1 )
#define CLK_DIV_SPI_1_DIV_EN_XTAL_POS        2
#define CLK_DIV_SPI_1_DIV_EN_XTAL_RST        0x0
#define CLK_DIV_SPI_1_DIV_EN_XTAL_MSK        ( 0x1 << 2 )
#define CLK_DIV_SPI_1_DIV_EN_XTAL(x)          ( ((x) & 0x1) << 2 )
#define CLK_DIV_SPI_1_DIV_XTAL_POS        4
#define CLK_DIV_SPI_1_DIV_XTAL_RST        0x2
#define CLK_DIV_SPI_1_DIV_XTAL_MSK        ( 0x3ff << 4 )
#define CLK_DIV_SPI_1_DIV_XTAL(x)          ( ((x) & 0x3ff) << 4 )
#define CLK_DIV_SPI_1_DIV_BYPASS_PLL_POS        16
#define CLK_DIV_SPI_1_DIV_BYPASS_PLL_RST        0x0
#define CLK_DIV_SPI_1_DIV_BYPASS_PLL_MSK        ( 0x1 << 16 )
#define CLK_DIV_SPI_1_DIV_BYPASS_PLL(x)          ( ((x) & 0x1) << 16 )
#define CLK_DIV_SPI_1_DIV_LOAD_PLL_POS        17
#define CLK_DIV_SPI_1_DIV_LOAD_PLL_RST        0x0
#define CLK_DIV_SPI_1_DIV_LOAD_PLL_MSK        ( 0x1 << 17 )
#define CLK_DIV_SPI_1_DIV_LOAD_PLL(x)          ( ((x) & 0x1) << 17 )
#define CLK_DIV_SPI_1_DIV_EN_PLL_POS        18
#define CLK_DIV_SPI_1_DIV_EN_PLL_RST        0x1
#define CLK_DIV_SPI_1_DIV_EN_PLL_MSK        ( 0x1 << 18 )
#define CLK_DIV_SPI_1_DIV_EN_PLL(x)          ( ((x) & 0x1) << 18 )
#define CLK_DIV_SPI_1_DIV_PLL_POS        20
#define CLK_DIV_SPI_1_DIV_PLL_RST        0x3
#define CLK_DIV_SPI_1_DIV_PLL_MSK        ( 0xff << 20 )
#define CLK_DIV_SPI_1_DIV_PLL(x)          ( ((x) & 0xff) << 20 )
#define CLK_DIV_SPI_1_CLK_EN_POS        28
#define CLK_DIV_SPI_1_CLK_EN_RST        0x1
#define CLK_DIV_SPI_1_CLK_EN_MSK        ( 0x1 << 28 )
#define CLK_DIV_SPI_1_CLK_EN(x)          ( ((x) & 0x1) << 28 )
#define CLK_DIV_SPI_1_RVD_POS        29
#define CLK_DIV_SPI_1_RVD_RST        0x1
#define CLK_DIV_SPI_1_RVD_MSK        ( 0x7 << 29 )
#define CLK_DIV_SPI_1_RVD(x)          ( ((x) & 0x7) << 29 )

// 0x18, clk_div_even_32k
#define CLK_DIV_EVEN_32K_OFFSET        0x18
#define CLK_DIV_EVEN_32K_DIV_BYPASS_POS        0
#define CLK_DIV_EVEN_32K_DIV_BYPASS_RST        0x0
#define CLK_DIV_EVEN_32K_DIV_BYPASS_MSK        ( 0x1 << 0 )
#define CLK_DIV_EVEN_32K_DIV_BYPASS(x)          ( ((x) & 0x1) << 0 )
#define CLK_DIV_EVEN_32K_DIV_LOAD_POS        1
#define CLK_DIV_EVEN_32K_DIV_LOAD_RST        0x0
#define CLK_DIV_EVEN_32K_DIV_LOAD_MSK        ( 0x1 << 1 )
#define CLK_DIV_EVEN_32K_DIV_LOAD(x)          ( ((x) & 0x1) << 1 )
#define CLK_DIV_EVEN_32K_DIV_EN_POS        2
#define CLK_DIV_EVEN_32K_DIV_EN_RST        0x1
#define CLK_DIV_EVEN_32K_DIV_EN_MSK        ( 0x1 << 2 )
#define CLK_DIV_EVEN_32K_DIV_EN(x)          ( ((x) & 0x1) << 2 )
#define CLK_DIV_EVEN_32K_DIV_POS        4
#define CLK_DIV_EVEN_32K_DIV_RST        0x1f3
#define CLK_DIV_EVEN_32K_DIV_MSK        ( 0xfff << 4 )
#define CLK_DIV_EVEN_32K_DIV(x)          ( ((x) & 0xfff) << 4 )
#define CLK_DIV_EVEN_32K_RVD_POS        16
#define CLK_DIV_EVEN_32K_RVD_RST        0xff00
#define CLK_DIV_EVEN_32K_RVD_MSK        ( 0xffff << 16 )
#define CLK_DIV_EVEN_32K_RVD(x)          ( ((x) & 0xffff) << 16 )

// 0x1c, clk_gate_ahb
#define CLK_GATE_AHB_OFFSET        0x1c
#define CLK_GATE_AHB_HCLK_DMA_EN_POS        0
#define CLK_GATE_AHB_HCLK_DMA_EN_RST        0x0
#define CLK_GATE_AHB_HCLK_DMA_EN_MSK        ( 0x1 << 0 )
#define CLK_GATE_AHB_HCLK_DMA_EN(x)          ( ((x) & 0x1) << 0 )
#define CLK_GATE_AHB_HCLK_ROM_EN_POS        1
#define CLK_GATE_AHB_HCLK_ROM_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_ROM_EN_MSK        ( 0x1 << 1 )
#define CLK_GATE_AHB_HCLK_ROM_EN(x)          ( ((x) & 0x1) << 1 )
#define CLK_GATE_AHB_HCLK_CACHE_EN_POS        2
#define CLK_GATE_AHB_HCLK_CACHE_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_CACHE_EN_MSK        ( 0x1 << 2 )
#define CLK_GATE_AHB_HCLK_CACHE_EN(x)          ( ((x) & 0x1) << 2 )
#define CLK_GATE_AHB_HCLK_FLASH_EN_POS        3
#define CLK_GATE_AHB_HCLK_FLASH_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_FLASH_EN_MSK        ( 0x1 << 3 )
#define CLK_GATE_AHB_HCLK_FLASH_EN(x)          ( ((x) & 0x1) << 3 )
#define CLK_GATE_AHB_HCLK_SRAM_0_EN_POS        4
#define CLK_GATE_AHB_HCLK_SRAM_0_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_SRAM_0_EN_MSK        ( 0x1 << 4 )
#define CLK_GATE_AHB_HCLK_SRAM_0_EN(x)          ( ((x) & 0x1) << 4 )
#define CLK_GATE_AHB_HCLK_SRAM_1_EN_POS        5
#define CLK_GATE_AHB_HCLK_SRAM_1_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_SRAM_1_EN_MSK        ( 0x1 << 5 )
#define CLK_GATE_AHB_HCLK_SRAM_1_EN(x)          ( ((x) & 0x1) << 5 )
#define CLK_GATE_AHB_HCLK_SRAM_2_EN_POS        6
#define CLK_GATE_AHB_HCLK_SRAM_2_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_SRAM_2_EN_MSK        ( 0x1 << 6 )
#define CLK_GATE_AHB_HCLK_SRAM_2_EN(x)          ( ((x) & 0x1) << 6 )
#define CLK_GATE_AHB_HCLK_SRAM_3_EN_POS        7
#define CLK_GATE_AHB_HCLK_SRAM_3_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_SRAM_3_EN_MSK        ( 0x1 << 7 )
#define CLK_GATE_AHB_HCLK_SRAM_3_EN(x)          ( ((x) & 0x1) << 7 )
#define CLK_GATE_AHB_HCLK_RADAR_EN_POS        8
#define CLK_GATE_AHB_HCLK_RADAR_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_RADAR_EN_MSK        ( 0x1 << 8 )
#define CLK_GATE_AHB_HCLK_RADAR_EN(x)          ( ((x) & 0x1) << 8 )
#define CLK_GATE_AHB_HCLK_SPI_0_EN_POS        9
#define CLK_GATE_AHB_HCLK_SPI_0_EN_RST        0x0
#define CLK_GATE_AHB_HCLK_SPI_0_EN_MSK        ( 0x1 << 9 )
#define CLK_GATE_AHB_HCLK_SPI_0_EN(x)          ( ((x) & 0x1) << 9 )
#define CLK_GATE_AHB_HCLK_SPI_1_EN_POS        10
#define CLK_GATE_AHB_HCLK_SPI_1_EN_RST        0x0
#define CLK_GATE_AHB_HCLK_SPI_1_EN_MSK        ( 0x1 << 10 )
#define CLK_GATE_AHB_HCLK_SPI_1_EN(x)          ( ((x) & 0x1) << 10 )
#define CLK_GATE_AHB_HCLK_EXT_EN_POS        11
#define CLK_GATE_AHB_HCLK_EXT_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_EXT_EN_MSK        ( 0x1 << 11 )
#define CLK_GATE_AHB_HCLK_EXT_EN(x)          ( ((x) & 0x1) << 11 )
#define CLK_GATE_AHB_HCLK_APB_EN_POS        12
#define CLK_GATE_AHB_HCLK_APB_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_APB_EN_MSK        ( 0x1 << 12 )
#define CLK_GATE_AHB_HCLK_APB_EN(x)          ( ((x) & 0x1) << 12 )
#define CLK_GATE_AHB_HCLK_GPIO_EN_POS        13
#define CLK_GATE_AHB_HCLK_GPIO_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_GPIO_EN_MSK        ( 0x1 << 13 )
#define CLK_GATE_AHB_HCLK_GPIO_EN(x)          ( ((x) & 0x1) << 13 )
#define CLK_GATE_AHB_HCLK_SYS_CTRL_EN_POS        14
#define CLK_GATE_AHB_HCLK_SYS_CTRL_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_SYS_CTRL_EN_MSK        ( 0x1 << 14 )
#define CLK_GATE_AHB_HCLK_SYS_CTRL_EN(x)          ( ((x) & 0x1) << 14 )
#define CLK_GATE_AHB_HCLK_ROM_TABLE_EN_POS        15
#define CLK_GATE_AHB_HCLK_ROM_TABLE_EN_RST        0x1
#define CLK_GATE_AHB_HCLK_ROM_TABLE_EN_MSK        ( 0x1 << 15 )
#define CLK_GATE_AHB_HCLK_ROM_TABLE_EN(x)          ( ((x) & 0x1) << 15 )
#define CLK_GATE_AHB_RVD_POS        16
#define CLK_GATE_AHB_RVD_RST        0xff00
#define CLK_GATE_AHB_RVD_MSK        ( 0xffff << 16 )
#define CLK_GATE_AHB_RVD(x)          ( ((x) & 0xffff) << 16 )

// 0x20, clk_gate_apb
#define CLK_GATE_APB_OFFSET        0x20
#define CLK_GATE_APB_PCLK_WDG_EN_POS        0
#define CLK_GATE_APB_PCLK_WDG_EN_RST        0x1
#define CLK_GATE_APB_PCLK_WDG_EN_MSK        ( 0x1 << 0 )
#define CLK_GATE_APB_PCLK_WDG_EN(x)          ( ((x) & 0x1) << 0 )
#define CLK_GATE_APB_PCLK_TIMER_0_EN_POS        1
#define CLK_GATE_APB_PCLK_TIMER_0_EN_RST        0x1
#define CLK_GATE_APB_PCLK_TIMER_0_EN_MSK        ( 0x1 << 1 )
#define CLK_GATE_APB_PCLK_TIMER_0_EN(x)          ( ((x) & 0x1) << 1 )
#define CLK_GATE_APB_PCLK_TIMER_1_EN_POS        2
#define CLK_GATE_APB_PCLK_TIMER_1_EN_RST        0x1
#define CLK_GATE_APB_PCLK_TIMER_1_EN_MSK        ( 0x1 << 2 )
#define CLK_GATE_APB_PCLK_TIMER_1_EN(x)          ( ((x) & 0x1) << 2 )
#define CLK_GATE_APB_PCLK_TIMER_2_EN_POS        3
#define CLK_GATE_APB_PCLK_TIMER_2_EN_RST        0x1
#define CLK_GATE_APB_PCLK_TIMER_2_EN_MSK        ( 0x1 << 3 )
#define CLK_GATE_APB_PCLK_TIMER_2_EN(x)          ( ((x) & 0x1) << 3 )
#define CLK_GATE_APB_PCLK_TIMER_3_EN_POS        4
#define CLK_GATE_APB_PCLK_TIMER_3_EN_RST        0x1
#define CLK_GATE_APB_PCLK_TIMER_3_EN_MSK        ( 0x1 << 4 )
#define CLK_GATE_APB_PCLK_TIMER_3_EN(x)          ( ((x) & 0x1) << 4 )
#define CLK_GATE_APB_PCLK_DUALTIMER_EN_POS        5
#define CLK_GATE_APB_PCLK_DUALTIMER_EN_RST        0x1
#define CLK_GATE_APB_PCLK_DUALTIMER_EN_MSK        ( 0x1 << 5 )
#define CLK_GATE_APB_PCLK_DUALTIMER_EN(x)          ( ((x) & 0x1) << 5 )
#define CLK_GATE_APB_PCLK_UART_0_EN_POS        6
#define CLK_GATE_APB_PCLK_UART_0_EN_RST        0x1
#define CLK_GATE_APB_PCLK_UART_0_EN_MSK        ( 0x1 << 6 )
#define CLK_GATE_APB_PCLK_UART_0_EN(x)          ( ((x) & 0x1) << 6 )
#define CLK_GATE_APB_PCLK_UART_1_EN_POS        7
#define CLK_GATE_APB_PCLK_UART_1_EN_RST        0x0
#define CLK_GATE_APB_PCLK_UART_1_EN_MSK        ( 0x1 << 7 )
#define CLK_GATE_APB_PCLK_UART_1_EN(x)          ( ((x) & 0x1) << 7 )
#define CLK_GATE_APB_PCLK_UART_2_EN_POS        8
#define CLK_GATE_APB_PCLK_UART_2_EN_RST        0x0
#define CLK_GATE_APB_PCLK_UART_2_EN_MSK        ( 0x1 << 8 )
#define CLK_GATE_APB_PCLK_UART_2_EN(x)          ( ((x) & 0x1) << 8 )
#define CLK_GATE_APB_PCLK_I2C_EN_POS        9
#define CLK_GATE_APB_PCLK_I2C_EN_RST        0x0
#define CLK_GATE_APB_PCLK_I2C_EN_MSK        ( 0x1 << 9 )
#define CLK_GATE_APB_PCLK_I2C_EN(x)          ( ((x) & 0x1) << 9 )
#define CLK_GATE_APB_PCLK_PWM_EN_POS        10
#define CLK_GATE_APB_PCLK_PWM_EN_RST        0x0
#define CLK_GATE_APB_PCLK_PWM_EN_MSK        ( 0x1 << 10 )
#define CLK_GATE_APB_PCLK_PWM_EN(x)          ( ((x) & 0x1) << 10 )
#define CLK_GATE_APB_RVD_POS        11
#define CLK_GATE_APB_RVD_RST        0x1ff000
#define CLK_GATE_APB_RVD_MSK        ( 0x1fffff << 11 )
#define CLK_GATE_APB_RVD(x)          ( ((x) & 0x1fffff) << 11 )

// 0x24, soft_reset_ahb
#define SOFT_RESET_AHB_OFFSET        0x24
#define SOFT_RESET_AHB_RSTN_SW_DMA_POS        0
#define SOFT_RESET_AHB_RSTN_SW_DMA_RST        0x0
#define SOFT_RESET_AHB_RSTN_SW_DMA_MSK        ( 0x1 << 0 )
#define SOFT_RESET_AHB_RSTN_SW_DMA(x)          ( ((x) & 0x1) << 0 )
#define SOFT_RESET_AHB_RSTN_SW_ROM_POS        1
#define SOFT_RESET_AHB_RSTN_SW_ROM_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_ROM_MSK        ( 0x1 << 1 )
#define SOFT_RESET_AHB_RSTN_SW_ROM(x)          ( ((x) & 0x1) << 1 )
#define SOFT_RESET_AHB_RSTN_SW_CACHE_POS        2
#define SOFT_RESET_AHB_RSTN_SW_CACHE_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_CACHE_MSK        ( 0x1 << 2 )
#define SOFT_RESET_AHB_RSTN_SW_CACHE(x)          ( ((x) & 0x1) << 2 )
#define SOFT_RESET_AHB_RSTN_SW_FLASH_POS        3
#define SOFT_RESET_AHB_RSTN_SW_FLASH_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_FLASH_MSK        ( 0x1 << 3 )
#define SOFT_RESET_AHB_RSTN_SW_FLASH(x)          ( ((x) & 0x1) << 3 )
#define SOFT_RESET_AHB_RSTN_SW_SRAM_0_POS        4
#define SOFT_RESET_AHB_RSTN_SW_SRAM_0_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_SRAM_0_MSK        ( 0x1 << 4 )
#define SOFT_RESET_AHB_RSTN_SW_SRAM_0(x)          ( ((x) & 0x1) << 4 )
#define SOFT_RESET_AHB_RSTN_SW_SRAM_1_POS        5
#define SOFT_RESET_AHB_RSTN_SW_SRAM_1_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_SRAM_1_MSK        ( 0x1 << 5 )
#define SOFT_RESET_AHB_RSTN_SW_SRAM_1(x)          ( ((x) & 0x1) << 5 )
#define SOFT_RESET_AHB_RSTN_SW_SRAM_2_POS        6
#define SOFT_RESET_AHB_RSTN_SW_SRAM_2_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_SRAM_2_MSK        ( 0x1 << 6 )
#define SOFT_RESET_AHB_RSTN_SW_SRAM_2(x)          ( ((x) & 0x1) << 6 )
#define SOFT_RESET_AHB_RSTN_SW_SRAM_3_POS        7
#define SOFT_RESET_AHB_RSTN_SW_SRAM_3_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_SRAM_3_MSK        ( 0x1 << 7 )
#define SOFT_RESET_AHB_RSTN_SW_SRAM_3(x)          ( ((x) & 0x1) << 7 )
#define SOFT_RESET_AHB_RSTN_SW_RADAR_POS        8
#define SOFT_RESET_AHB_RSTN_SW_RADAR_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_RADAR_MSK        ( 0x1 << 8 )
#define SOFT_RESET_AHB_RSTN_SW_RADAR(x)          ( ((x) & 0x1) << 8 )
#define SOFT_RESET_AHB_RSTN_SW_SPI_0_POS        9
#define SOFT_RESET_AHB_RSTN_SW_SPI_0_RST        0x0
#define SOFT_RESET_AHB_RSTN_SW_SPI_0_MSK        ( 0x1 << 9 )
#define SOFT_RESET_AHB_RSTN_SW_SPI_0(x)          ( ((x) & 0x1) << 9 )
#define SOFT_RESET_AHB_RSTN_SW_SPI_1_POS        10
#define SOFT_RESET_AHB_RSTN_SW_SPI_1_RST        0x0
#define SOFT_RESET_AHB_RSTN_SW_SPI_1_MSK        ( 0x1 << 10 )
#define SOFT_RESET_AHB_RSTN_SW_SPI_1(x)          ( ((x) & 0x1) << 10 )
#define SOFT_RESET_AHB_RSTN_SW_EXT_POS        11
#define SOFT_RESET_AHB_RSTN_SW_EXT_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_EXT_MSK        ( 0x1 << 11 )
#define SOFT_RESET_AHB_RSTN_SW_EXT(x)          ( ((x) & 0x1) << 11 )
#define SOFT_RESET_AHB_RSTN_SW_APB_POS        12
#define SOFT_RESET_AHB_RSTN_SW_APB_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_APB_MSK        ( 0x1 << 12 )
#define SOFT_RESET_AHB_RSTN_SW_APB(x)          ( ((x) & 0x1) << 12 )
#define SOFT_RESET_AHB_RSTN_SW_GPIO_POS        13
#define SOFT_RESET_AHB_RSTN_SW_GPIO_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_GPIO_MSK        ( 0x1 << 13 )
#define SOFT_RESET_AHB_RSTN_SW_GPIO(x)          ( ((x) & 0x1) << 13 )
#define SOFT_RESET_AHB_RSTN_SW_SYS_CTRL_POS        14
#define SOFT_RESET_AHB_RSTN_SW_SYS_CTRL_RST        0x1
#define SOFT_RESET_AHB_RSTN_SW_SYS_CTRL_MSK        ( 0x1 << 14 )
#define SOFT_RESET_AHB_RSTN_SW_SYS_CTRL(x)          ( ((x) & 0x1) << 14 )
#define SOFT_RESET_AHB_RVD_POS        15
#define SOFT_RESET_AHB_RVD_RST        0x1ff00
#define SOFT_RESET_AHB_RVD_MSK        ( 0x1ffff << 15 )
#define SOFT_RESET_AHB_RVD(x)          ( ((x) & 0x1ffff) << 15 )

// 0x28, soft_reset_apb
#define SOFT_RESET_APB_OFFSET        0x28
#define SOFT_RESET_APB_RSTN_SW_WDG_POS        0
#define SOFT_RESET_APB_RSTN_SW_WDG_RST        0x1
#define SOFT_RESET_APB_RSTN_SW_WDG_MSK        ( 0x1 << 0 )
#define SOFT_RESET_APB_RSTN_SW_WDG(x)          ( ((x) & 0x1) << 0 )
#define SOFT_RESET_APB_RSTN_SW_TIMER_0_POS        1
#define SOFT_RESET_APB_RSTN_SW_TIMER_0_RST        0x1
#define SOFT_RESET_APB_RSTN_SW_TIMER_0_MSK        ( 0x1 << 1 )
#define SOFT_RESET_APB_RSTN_SW_TIMER_0(x)          ( ((x) & 0x1) << 1 )
#define SOFT_RESET_APB_RSTN_SW_TIMER_1_POS        2
#define SOFT_RESET_APB_RSTN_SW_TIMER_1_RST        0x1
#define SOFT_RESET_APB_RSTN_SW_TIMER_1_MSK        ( 0x1 << 2 )
#define SOFT_RESET_APB_RSTN_SW_TIMER_1(x)          ( ((x) & 0x1) << 2 )
#define SOFT_RESET_APB_RSTN_SW_TIMER_2_POS        3
#define SOFT_RESET_APB_RSTN_SW_TIMER_2_RST        0x1
#define SOFT_RESET_APB_RSTN_SW_TIMER_2_MSK        ( 0x1 << 3 )
#define SOFT_RESET_APB_RSTN_SW_TIMER_2(x)          ( ((x) & 0x1) << 3 )
#define SOFT_RESET_APB_RSTN_SW_TIMER_3_POS        4
#define SOFT_RESET_APB_RSTN_SW_TIMER_3_RST        0x1
#define SOFT_RESET_APB_RSTN_SW_TIMER_3_MSK        ( 0x1 << 4 )
#define SOFT_RESET_APB_RSTN_SW_TIMER_3(x)          ( ((x) & 0x1) << 4 )
#define SOFT_RESET_APB_RSTN_SW_DUALTIMER_POS        5
#define SOFT_RESET_APB_RSTN_SW_DUALTIMER_RST        0x1
#define SOFT_RESET_APB_RSTN_SW_DUALTIMER_MSK        ( 0x1 << 5 )
#define SOFT_RESET_APB_RSTN_SW_DUALTIMER(x)          ( ((x) & 0x1) << 5 )
#define SOFT_RESET_APB_RSTN_SW_UART_0_POS        6
#define SOFT_RESET_APB_RSTN_SW_UART_0_RST        0x1
#define SOFT_RESET_APB_RSTN_SW_UART_0_MSK        ( 0x1 << 6 )
#define SOFT_RESET_APB_RSTN_SW_UART_0(x)          ( ((x) & 0x1) << 6 )
#define SOFT_RESET_APB_RSTN_SW_UART_1_POS        7
#define SOFT_RESET_APB_RSTN_SW_UART_1_RST        0x0
#define SOFT_RESET_APB_RSTN_SW_UART_1_MSK        ( 0x1 << 7 )
#define SOFT_RESET_APB_RSTN_SW_UART_1(x)          ( ((x) & 0x1) << 7 )
#define SOFT_RESET_APB_RSTN_SW_UART_2_POS        8
#define SOFT_RESET_APB_RSTN_SW_UART_2_RST        0x0
#define SOFT_RESET_APB_RSTN_SW_UART_2_MSK        ( 0x1 << 8 )
#define SOFT_RESET_APB_RSTN_SW_UART_2(x)          ( ((x) & 0x1) << 8 )
#define SOFT_RESET_APB_RSTN_SW_I2C_POS        9
#define SOFT_RESET_APB_RSTN_SW_I2C_RST        0x0
#define SOFT_RESET_APB_RSTN_SW_I2C_MSK        ( 0x1 << 9 )
#define SOFT_RESET_APB_RSTN_SW_I2C(x)          ( ((x) & 0x1) << 9 )
#define SOFT_RESET_APB_RSTN_SW_PWM_POS        10
#define SOFT_RESET_APB_RSTN_SW_PWM_RST        0x0
#define SOFT_RESET_APB_RSTN_SW_PWM_MSK        ( 0x1 << 10 )
#define SOFT_RESET_APB_RSTN_SW_PWM(x)          ( ((x) & 0x1) << 10 )
#define SOFT_RESET_APB_RVD_POS        11
#define SOFT_RESET_APB_RVD_RST        0x1ff000
#define SOFT_RESET_APB_RVD_MSK        ( 0x1fffff << 11 )
#define SOFT_RESET_APB_RVD(x)          ( ((x) & 0x1fffff) << 11 )

// 0x2c, sys_ctrl_status
#define SYS_CTRL_STATUS_OFFSET        0x2c
#define SYS_CTRL_STATUS_SPI_SLEEP_0_POS        0
#define SYS_CTRL_STATUS_SPI_SLEEP_0_RST        0x1
#define SYS_CTRL_STATUS_SPI_SLEEP_0_MSK        ( 0x1 << 0 )
#define SYS_CTRL_STATUS_SPI_SLEEP_0(x)          ( ((x) & 0x1) << 0 )
#define SYS_CTRL_STATUS_SPI_SLEEP_1_POS        1
#define SYS_CTRL_STATUS_SPI_SLEEP_1_RST        0x1
#define SYS_CTRL_STATUS_SPI_SLEEP_1_MSK        ( 0x1 << 1 )
#define SYS_CTRL_STATUS_SPI_SLEEP_1(x)          ( ((x) & 0x1) << 1 )

// 0x30, iomux_sel
#define IOMUX_SEL_OFFSET        0x30
#define IOMUX_SEL_SEL_MCU_0_POS        0
#define IOMUX_SEL_SEL_MCU_0_RST        0x0
#define IOMUX_SEL_SEL_MCU_0_MSK        ( 0x3 << 0 )
#define IOMUX_SEL_SEL_MCU_0(x)          ( ((x) & 0x3) << 0 )
#define IOMUX_SEL_SEL_MCU_1_POS        2
#define IOMUX_SEL_SEL_MCU_1_RST        0x0
#define IOMUX_SEL_SEL_MCU_1_MSK        ( 0x3 << 2 )
#define IOMUX_SEL_SEL_MCU_1(x)          ( ((x) & 0x3) << 2 )
#define IOMUX_SEL_SEL_MCU_2_POS        4
#define IOMUX_SEL_SEL_MCU_2_RST        0x0
#define IOMUX_SEL_SEL_MCU_2_MSK        ( 0x3 << 4 )
#define IOMUX_SEL_SEL_MCU_2(x)          ( ((x) & 0x3) << 4 )
#define IOMUX_SEL_SEL_MCU_3_POS        6
#define IOMUX_SEL_SEL_MCU_3_RST        0x0
#define IOMUX_SEL_SEL_MCU_3_MSK        ( 0x3 << 6 )
#define IOMUX_SEL_SEL_MCU_3(x)          ( ((x) & 0x3) << 6 )
#define IOMUX_SEL_SEL_MCU_4_POS        8
#define IOMUX_SEL_SEL_MCU_4_RST        0x0
#define IOMUX_SEL_SEL_MCU_4_MSK        ( 0x3 << 8 )
#define IOMUX_SEL_SEL_MCU_4(x)          ( ((x) & 0x3) << 8 )
#define IOMUX_SEL_SEL_MCU_5_POS        10
#define IOMUX_SEL_SEL_MCU_5_RST        0x0
#define IOMUX_SEL_SEL_MCU_5_MSK        ( 0x3 << 10 )
#define IOMUX_SEL_SEL_MCU_5(x)          ( ((x) & 0x3) << 10 )
#define IOMUX_SEL_SEL_MCU_6_POS        12
#define IOMUX_SEL_SEL_MCU_6_RST        0x0
#define IOMUX_SEL_SEL_MCU_6_MSK        ( 0x3 << 12 )
#define IOMUX_SEL_SEL_MCU_6(x)          ( ((x) & 0x3) << 12 )
#define IOMUX_SEL_SEL_MCU_7_POS        14
#define IOMUX_SEL_SEL_MCU_7_RST        0x0
#define IOMUX_SEL_SEL_MCU_7_MSK        ( 0x3 << 14 )
#define IOMUX_SEL_SEL_MCU_7(x)          ( ((x) & 0x3) << 14 )
#define IOMUX_SEL_SEL_MCU_8_POS        16
#define IOMUX_SEL_SEL_MCU_8_RST        0x0
#define IOMUX_SEL_SEL_MCU_8_MSK        ( 0x3 << 16 )
#define IOMUX_SEL_SEL_MCU_8(x)          ( ((x) & 0x3) << 16 )
#define IOMUX_SEL_SEL_MCU_9_POS        18
#define IOMUX_SEL_SEL_MCU_9_RST        0x0
#define IOMUX_SEL_SEL_MCU_9_MSK        ( 0x3 << 18 )
#define IOMUX_SEL_SEL_MCU_9(x)          ( ((x) & 0x3) << 18 )
#define IOMUX_SEL_SEL_AON_0_POS        20
#define IOMUX_SEL_SEL_AON_0_RST        0x0
#define IOMUX_SEL_SEL_AON_0_MSK        ( 0x3 << 20 )
#define IOMUX_SEL_SEL_AON_0(x)          ( ((x) & 0x3) << 20 )
#define IOMUX_SEL_SEL_AON_1_POS        22
#define IOMUX_SEL_SEL_AON_1_RST        0x0
#define IOMUX_SEL_SEL_AON_1_MSK        ( 0x3 << 22 )
#define IOMUX_SEL_SEL_AON_1(x)          ( ((x) & 0x3) << 22 )
#define IOMUX_SEL_SEL_AON_3_POS        24
#define IOMUX_SEL_SEL_AON_3_RST        0x0
#define IOMUX_SEL_SEL_AON_3_MSK        ( 0x3 << 24 )
#define IOMUX_SEL_SEL_AON_3(x)          ( ((x) & 0x3) << 24 )
#define IOMUX_SEL_SEL_AON_4_POS        26
#define IOMUX_SEL_SEL_AON_4_RST        0x0
#define IOMUX_SEL_SEL_AON_4_MSK        ( 0x3 << 26 )
#define IOMUX_SEL_SEL_AON_4(x)          ( ((x) & 0x3) << 26 )
#define IOMUX_SEL_SEL_AON_5_POS        28
#define IOMUX_SEL_SEL_AON_5_RST        0x0
#define IOMUX_SEL_SEL_AON_5_MSK        ( 0x3 << 28 )
#define IOMUX_SEL_SEL_AON_5(x)          ( ((x) & 0x3) << 28 )
#define IOMUX_SEL_SEL_AON_6_POS        30
#define IOMUX_SEL_SEL_AON_6_RST        0x0
#define IOMUX_SEL_SEL_AON_6_MSK        ( 0x3 << 30 )
#define IOMUX_SEL_SEL_AON_6(x)          ( ((x) & 0x3) << 30 )

// 0x34, gpio_mcu_sel
#define GPIO_MCU_SEL_OFFSET        0x34
#define GPIO_MCU_SEL_SELECT_POS        0
#define GPIO_MCU_SEL_SELECT_RST        0x0
#define GPIO_MCU_SEL_SELECT_MSK        ( 0xfffff << 0 )
#define GPIO_MCU_SEL_SELECT(x)          ( ((x) & 0xfffff) << 0 )
#define GPIO_MCU_SEL_GPIO_IN_SEL_POS        20
#define GPIO_MCU_SEL_GPIO_IN_SEL_RST        0x0
#define GPIO_MCU_SEL_GPIO_IN_SEL_MSK        ( 0x1 << 20 )
#define GPIO_MCU_SEL_GPIO_IN_SEL(x)          ( ((x) & 0x1) << 20 )
#define GPIO_MCU_SEL_RVD_POS        21
#define GPIO_MCU_SEL_RVD_RST        0x555
#define GPIO_MCU_SEL_RVD_MSK        ( 0x7ff << 21 )
#define GPIO_MCU_SEL_RVD(x)          ( ((x) & 0x7ff) << 21 )

// 0x38, debug_mcu
#define DEBUG_MCU_OFFSET        0x38
#define DEBUG_MCU_EN_POS        0
#define DEBUG_MCU_EN_RST        0x0
#define DEBUG_MCU_EN_MSK        ( 0x3ff << 0 )
#define DEBUG_MCU_EN(x)          ( ((x) & 0x3ff) << 0 )
#define DEBUG_MCU_SELECT_POS        10
#define DEBUG_MCU_SELECT_RST        0x0
#define DEBUG_MCU_SELECT_MSK        ( 0x7 << 10 )
#define DEBUG_MCU_SELECT(x)          ( ((x) & 0x7) << 10 )
#define DEBUG_MCU_RVD_POS        13
#define DEBUG_MCU_RVD_RST        0x7f000
#define DEBUG_MCU_RVD_MSK        ( 0x7ffff << 13 )
#define DEBUG_MCU_RVD(x)          ( ((x) & 0x7ffff) << 13 )

// 0x3c, gpio_mcu_0_3
#define GPIO_MCU_0_3_OFFSET        0x3c
#define GPIO_MCU_0_3_GPIO_MCU0_O_POS        0
#define GPIO_MCU_0_3_GPIO_MCU0_O_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU0_O_MSK        ( 0x1 << 0 )
#define GPIO_MCU_0_3_GPIO_MCU0_O(x)          ( ((x) & 0x1) << 0 )
#define GPIO_MCU_0_3_GPIO_MCU0_OE_N_POS        1
#define GPIO_MCU_0_3_GPIO_MCU0_OE_N_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU0_OE_N_MSK        ( 0x1 << 1 )
#define GPIO_MCU_0_3_GPIO_MCU0_OE_N(x)          ( ((x) & 0x1) << 1 )
#define GPIO_MCU_0_3_GPIO_MCU0_TIE_UP_POS        2
#define GPIO_MCU_0_3_GPIO_MCU0_TIE_UP_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU0_TIE_UP_MSK        ( 0x1 << 2 )
#define GPIO_MCU_0_3_GPIO_MCU0_TIE_UP(x)          ( ((x) & 0x1) << 2 )
#define GPIO_MCU_0_3_GPIO_MCU0_TIE_DN_POS        3
#define GPIO_MCU_0_3_GPIO_MCU0_TIE_DN_RST        0x1
#define GPIO_MCU_0_3_GPIO_MCU0_TIE_DN_MSK        ( 0x1 << 3 )
#define GPIO_MCU_0_3_GPIO_MCU0_TIE_DN(x)          ( ((x) & 0x1) << 3 )
#define GPIO_MCU_0_3_GPIO_MCU0_DRV_SEL_POS        4
#define GPIO_MCU_0_3_GPIO_MCU0_DRV_SEL_RST        0x3
#define GPIO_MCU_0_3_GPIO_MCU0_DRV_SEL_MSK        ( 0x3 << 4 )
#define GPIO_MCU_0_3_GPIO_MCU0_DRV_SEL(x)          ( ((x) & 0x3) << 4 )
#define GPIO_MCU_0_3_GPIO_MCU0_ANA_EN_POS        6
#define GPIO_MCU_0_3_GPIO_MCU0_ANA_EN_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU0_ANA_EN_MSK        ( 0x1 << 6 )
#define GPIO_MCU_0_3_GPIO_MCU0_ANA_EN(x)          ( ((x) & 0x1) << 6 )
#define GPIO_MCU_0_3_GPIO_MCU0_IE_POS        7
#define GPIO_MCU_0_3_GPIO_MCU0_IE_RST        0x1
#define GPIO_MCU_0_3_GPIO_MCU0_IE_MSK        ( 0x1 << 7 )
#define GPIO_MCU_0_3_GPIO_MCU0_IE(x)          ( ((x) & 0x1) << 7 )
#define GPIO_MCU_0_3_GPIO_MCU1_O_POS        8
#define GPIO_MCU_0_3_GPIO_MCU1_O_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU1_O_MSK        ( 0x1 << 8 )
#define GPIO_MCU_0_3_GPIO_MCU1_O(x)          ( ((x) & 0x1) << 8 )
#define GPIO_MCU_0_3_GPIO_MCU1_OE_N_POS        9
#define GPIO_MCU_0_3_GPIO_MCU1_OE_N_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU1_OE_N_MSK        ( 0x1 << 9 )
#define GPIO_MCU_0_3_GPIO_MCU1_OE_N(x)          ( ((x) & 0x1) << 9 )
#define GPIO_MCU_0_3_GPIO_MCU1_TIE_UP_POS        10
#define GPIO_MCU_0_3_GPIO_MCU1_TIE_UP_RST        0x1
#define GPIO_MCU_0_3_GPIO_MCU1_TIE_UP_MSK        ( 0x1 << 10 )
#define GPIO_MCU_0_3_GPIO_MCU1_TIE_UP(x)          ( ((x) & 0x1) << 10 )
#define GPIO_MCU_0_3_GPIO_MCU1_TIE_DN_POS        11
#define GPIO_MCU_0_3_GPIO_MCU1_TIE_DN_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU1_TIE_DN_MSK        ( 0x1 << 11 )
#define GPIO_MCU_0_3_GPIO_MCU1_TIE_DN(x)          ( ((x) & 0x1) << 11 )
#define GPIO_MCU_0_3_GPIO_MCU1_DRV_SEL_POS        12
#define GPIO_MCU_0_3_GPIO_MCU1_DRV_SEL_RST        0x3
#define GPIO_MCU_0_3_GPIO_MCU1_DRV_SEL_MSK        ( 0x3 << 12 )
#define GPIO_MCU_0_3_GPIO_MCU1_DRV_SEL(x)          ( ((x) & 0x3) << 12 )
#define GPIO_MCU_0_3_GPIO_MCU1_ANA_EN_POS        14
#define GPIO_MCU_0_3_GPIO_MCU1_ANA_EN_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU1_ANA_EN_MSK        ( 0x1 << 14 )
#define GPIO_MCU_0_3_GPIO_MCU1_ANA_EN(x)          ( ((x) & 0x1) << 14 )
#define GPIO_MCU_0_3_GPIO_MCU1_IE_POS        15
#define GPIO_MCU_0_3_GPIO_MCU1_IE_RST        0x1
#define GPIO_MCU_0_3_GPIO_MCU1_IE_MSK        ( 0x1 << 15 )
#define GPIO_MCU_0_3_GPIO_MCU1_IE(x)          ( ((x) & 0x1) << 15 )
#define GPIO_MCU_0_3_GPIO_MCU2_O_POS        16
#define GPIO_MCU_0_3_GPIO_MCU2_O_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU2_O_MSK        ( 0x1 << 16 )
#define GPIO_MCU_0_3_GPIO_MCU2_O(x)          ( ((x) & 0x1) << 16 )
#define GPIO_MCU_0_3_GPIO_MCU2_OE_N_POS        17
#define GPIO_MCU_0_3_GPIO_MCU2_OE_N_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU2_OE_N_MSK        ( 0x1 << 17 )
#define GPIO_MCU_0_3_GPIO_MCU2_OE_N(x)          ( ((x) & 0x1) << 17 )
#define GPIO_MCU_0_3_GPIO_MCU2_TIE_UP_POS        18
#define GPIO_MCU_0_3_GPIO_MCU2_TIE_UP_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU2_TIE_UP_MSK        ( 0x1 << 18 )
#define GPIO_MCU_0_3_GPIO_MCU2_TIE_UP(x)          ( ((x) & 0x1) << 18 )
#define GPIO_MCU_0_3_GPIO_MCU2_TIE_DN_POS        19
#define GPIO_MCU_0_3_GPIO_MCU2_TIE_DN_RST        0x1
#define GPIO_MCU_0_3_GPIO_MCU2_TIE_DN_MSK        ( 0x1 << 19 )
#define GPIO_MCU_0_3_GPIO_MCU2_TIE_DN(x)          ( ((x) & 0x1) << 19 )
#define GPIO_MCU_0_3_GPIO_MCU2_DRV_SEL_POS        20
#define GPIO_MCU_0_3_GPIO_MCU2_DRV_SEL_RST        0x3
#define GPIO_MCU_0_3_GPIO_MCU2_DRV_SEL_MSK        ( 0x3 << 20 )
#define GPIO_MCU_0_3_GPIO_MCU2_DRV_SEL(x)          ( ((x) & 0x3) << 20 )
#define GPIO_MCU_0_3_GPIO_MCU2_ANA_EN_POS        22
#define GPIO_MCU_0_3_GPIO_MCU2_ANA_EN_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU2_ANA_EN_MSK        ( 0x1 << 22 )
#define GPIO_MCU_0_3_GPIO_MCU2_ANA_EN(x)          ( ((x) & 0x1) << 22 )
#define GPIO_MCU_0_3_GPIO_MCU2_IE_POS        23
#define GPIO_MCU_0_3_GPIO_MCU2_IE_RST        0x1
#define GPIO_MCU_0_3_GPIO_MCU2_IE_MSK        ( 0x1 << 23 )
#define GPIO_MCU_0_3_GPIO_MCU2_IE(x)          ( ((x) & 0x1) << 23 )
#define GPIO_MCU_0_3_GPIO_MCU3_O_POS        24
#define GPIO_MCU_0_3_GPIO_MCU3_O_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU3_O_MSK        ( 0x1 << 24 )
#define GPIO_MCU_0_3_GPIO_MCU3_O(x)          ( ((x) & 0x1) << 24 )
#define GPIO_MCU_0_3_GPIO_MCU3_OE_N_POS        25
#define GPIO_MCU_0_3_GPIO_MCU3_OE_N_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU3_OE_N_MSK        ( 0x1 << 25 )
#define GPIO_MCU_0_3_GPIO_MCU3_OE_N(x)          ( ((x) & 0x1) << 25 )
#define GPIO_MCU_0_3_GPIO_MCU3_TIE_UP_POS        26
#define GPIO_MCU_0_3_GPIO_MCU3_TIE_UP_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU3_TIE_UP_MSK        ( 0x1 << 26 )
#define GPIO_MCU_0_3_GPIO_MCU3_TIE_UP(x)          ( ((x) & 0x1) << 26 )
#define GPIO_MCU_0_3_GPIO_MCU3_TIE_DN_POS        27
#define GPIO_MCU_0_3_GPIO_MCU3_TIE_DN_RST        0x1
#define GPIO_MCU_0_3_GPIO_MCU3_TIE_DN_MSK        ( 0x1 << 27 )
#define GPIO_MCU_0_3_GPIO_MCU3_TIE_DN(x)          ( ((x) & 0x1) << 27 )
#define GPIO_MCU_0_3_GPIO_MCU3_DRV_SEL_POS        28
#define GPIO_MCU_0_3_GPIO_MCU3_DRV_SEL_RST        0x3
#define GPIO_MCU_0_3_GPIO_MCU3_DRV_SEL_MSK        ( 0x3 << 28 )
#define GPIO_MCU_0_3_GPIO_MCU3_DRV_SEL(x)          ( ((x) & 0x3) << 28 )
#define GPIO_MCU_0_3_GPIO_MCU3_ANA_EN_POS        30
#define GPIO_MCU_0_3_GPIO_MCU3_ANA_EN_RST        0x0
#define GPIO_MCU_0_3_GPIO_MCU3_ANA_EN_MSK        ( 0x1 << 30 )
#define GPIO_MCU_0_3_GPIO_MCU3_ANA_EN(x)          ( ((x) & 0x1) << 30 )
#define GPIO_MCU_0_3_GPIO_MCU3_IE_POS        31
#define GPIO_MCU_0_3_GPIO_MCU3_IE_RST        0x1
#define GPIO_MCU_0_3_GPIO_MCU3_IE_MSK        ( 0x1 << 31 )
#define GPIO_MCU_0_3_GPIO_MCU3_IE(x)          ( ((x) & 0x1) << 31 )

// 0x40, gpio_mcu_4_7
#define GPIO_MCU_4_7_OFFSET        0x40
#define GPIO_MCU_4_7_GPIO_MCU4_O_POS        0
#define GPIO_MCU_4_7_GPIO_MCU4_O_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU4_O_MSK        ( 0x1 << 0 )
#define GPIO_MCU_4_7_GPIO_MCU4_O(x)          ( ((x) & 0x1) << 0 )
#define GPIO_MCU_4_7_GPIO_MCU4_OE_N_POS        1
#define GPIO_MCU_4_7_GPIO_MCU4_OE_N_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU4_OE_N_MSK        ( 0x1 << 1 )
#define GPIO_MCU_4_7_GPIO_MCU4_OE_N(x)          ( ((x) & 0x1) << 1 )
#define GPIO_MCU_4_7_GPIO_MCU4_TIE_UP_POS        2
#define GPIO_MCU_4_7_GPIO_MCU4_TIE_UP_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU4_TIE_UP_MSK        ( 0x1 << 2 )
#define GPIO_MCU_4_7_GPIO_MCU4_TIE_UP(x)          ( ((x) & 0x1) << 2 )
#define GPIO_MCU_4_7_GPIO_MCU4_TIE_DN_POS        3
#define GPIO_MCU_4_7_GPIO_MCU4_TIE_DN_RST        0x1
#define GPIO_MCU_4_7_GPIO_MCU4_TIE_DN_MSK        ( 0x1 << 3 )
#define GPIO_MCU_4_7_GPIO_MCU4_TIE_DN(x)          ( ((x) & 0x1) << 3 )
#define GPIO_MCU_4_7_GPIO_MCU4_DRV_SEL_POS        4
#define GPIO_MCU_4_7_GPIO_MCU4_DRV_SEL_RST        0x3
#define GPIO_MCU_4_7_GPIO_MCU4_DRV_SEL_MSK        ( 0x3 << 4 )
#define GPIO_MCU_4_7_GPIO_MCU4_DRV_SEL(x)          ( ((x) & 0x3) << 4 )
#define GPIO_MCU_4_7_GPIO_MCU4_ANA_EN_POS        6
#define GPIO_MCU_4_7_GPIO_MCU4_ANA_EN_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU4_ANA_EN_MSK        ( 0x1 << 6 )
#define GPIO_MCU_4_7_GPIO_MCU4_ANA_EN(x)          ( ((x) & 0x1) << 6 )
#define GPIO_MCU_4_7_GPIO_MCU4_IE_POS        7
#define GPIO_MCU_4_7_GPIO_MCU4_IE_RST        0x1
#define GPIO_MCU_4_7_GPIO_MCU4_IE_MSK        ( 0x1 << 7 )
#define GPIO_MCU_4_7_GPIO_MCU4_IE(x)          ( ((x) & 0x1) << 7 )
#define GPIO_MCU_4_7_GPIO_MCU5_O_POS        8
#define GPIO_MCU_4_7_GPIO_MCU5_O_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU5_O_MSK        ( 0x1 << 8 )
#define GPIO_MCU_4_7_GPIO_MCU5_O(x)          ( ((x) & 0x1) << 8 )
#define GPIO_MCU_4_7_GPIO_MCU5_OE_N_POS        9
#define GPIO_MCU_4_7_GPIO_MCU5_OE_N_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU5_OE_N_MSK        ( 0x1 << 9 )
#define GPIO_MCU_4_7_GPIO_MCU5_OE_N(x)          ( ((x) & 0x1) << 9 )
#define GPIO_MCU_4_7_GPIO_MCU5_TIE_UP_POS        10
#define GPIO_MCU_4_7_GPIO_MCU5_TIE_UP_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU5_TIE_UP_MSK        ( 0x1 << 10 )
#define GPIO_MCU_4_7_GPIO_MCU5_TIE_UP(x)          ( ((x) & 0x1) << 10 )
#define GPIO_MCU_4_7_GPIO_MCU5_TIE_DN_POS        11
#define GPIO_MCU_4_7_GPIO_MCU5_TIE_DN_RST        0x1
#define GPIO_MCU_4_7_GPIO_MCU5_TIE_DN_MSK        ( 0x1 << 11 )
#define GPIO_MCU_4_7_GPIO_MCU5_TIE_DN(x)          ( ((x) & 0x1) << 11 )
#define GPIO_MCU_4_7_GPIO_MCU5_DRV_SEL_POS        12
#define GPIO_MCU_4_7_GPIO_MCU5_DRV_SEL_RST        0x3
#define GPIO_MCU_4_7_GPIO_MCU5_DRV_SEL_MSK        ( 0x3 << 12 )
#define GPIO_MCU_4_7_GPIO_MCU5_DRV_SEL(x)          ( ((x) & 0x3) << 12 )
#define GPIO_MCU_4_7_GPIO_MCU5_ANA_EN_POS        14
#define GPIO_MCU_4_7_GPIO_MCU5_ANA_EN_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU5_ANA_EN_MSK        ( 0x1 << 14 )
#define GPIO_MCU_4_7_GPIO_MCU5_ANA_EN(x)          ( ((x) & 0x1) << 14 )
#define GPIO_MCU_4_7_GPIO_MCU5_IE_POS        15
#define GPIO_MCU_4_7_GPIO_MCU5_IE_RST        0x1
#define GPIO_MCU_4_7_GPIO_MCU5_IE_MSK        ( 0x1 << 15 )
#define GPIO_MCU_4_7_GPIO_MCU5_IE(x)          ( ((x) & 0x1) << 15 )
#define GPIO_MCU_4_7_GPIO_MCU6_O_POS        16
#define GPIO_MCU_4_7_GPIO_MCU6_O_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU6_O_MSK        ( 0x1 << 16 )
#define GPIO_MCU_4_7_GPIO_MCU6_O(x)          ( ((x) & 0x1) << 16 )
#define GPIO_MCU_4_7_GPIO_MCU6_OE_N_POS        17
#define GPIO_MCU_4_7_GPIO_MCU6_OE_N_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU6_OE_N_MSK        ( 0x1 << 17 )
#define GPIO_MCU_4_7_GPIO_MCU6_OE_N(x)          ( ((x) & 0x1) << 17 )
#define GPIO_MCU_4_7_GPIO_MCU6_TIE_UP_POS        18
#define GPIO_MCU_4_7_GPIO_MCU6_TIE_UP_RST        0x1
#define GPIO_MCU_4_7_GPIO_MCU6_TIE_UP_MSK        ( 0x1 << 18 )
#define GPIO_MCU_4_7_GPIO_MCU6_TIE_UP(x)          ( ((x) & 0x1) << 18 )
#define GPIO_MCU_4_7_GPIO_MCU6_TIE_DN_POS        19
#define GPIO_MCU_4_7_GPIO_MCU6_TIE_DN_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU6_TIE_DN_MSK        ( 0x1 << 19 )
#define GPIO_MCU_4_7_GPIO_MCU6_TIE_DN(x)          ( ((x) & 0x1) << 19 )
#define GPIO_MCU_4_7_GPIO_MCU6_DRV_SEL_POS        20
#define GPIO_MCU_4_7_GPIO_MCU6_DRV_SEL_RST        0x3
#define GPIO_MCU_4_7_GPIO_MCU6_DRV_SEL_MSK        ( 0x3 << 20 )
#define GPIO_MCU_4_7_GPIO_MCU6_DRV_SEL(x)          ( ((x) & 0x3) << 20 )
#define GPIO_MCU_4_7_GPIO_MCU6_ANA_EN_POS        22
#define GPIO_MCU_4_7_GPIO_MCU6_ANA_EN_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU6_ANA_EN_MSK        ( 0x1 << 22 )
#define GPIO_MCU_4_7_GPIO_MCU6_ANA_EN(x)          ( ((x) & 0x1) << 22 )
#define GPIO_MCU_4_7_GPIO_MCU6_IE_POS        23
#define GPIO_MCU_4_7_GPIO_MCU6_IE_RST        0x1
#define GPIO_MCU_4_7_GPIO_MCU6_IE_MSK        ( 0x1 << 23 )
#define GPIO_MCU_4_7_GPIO_MCU6_IE(x)          ( ((x) & 0x1) << 23 )
#define GPIO_MCU_4_7_GPIO_MCU7_O_POS        24
#define GPIO_MCU_4_7_GPIO_MCU7_O_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU7_O_MSK        ( 0x1 << 24 )
#define GPIO_MCU_4_7_GPIO_MCU7_O(x)          ( ((x) & 0x1) << 24 )
#define GPIO_MCU_4_7_GPIO_MCU7_OE_N_POS        25
#define GPIO_MCU_4_7_GPIO_MCU7_OE_N_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU7_OE_N_MSK        ( 0x1 << 25 )
#define GPIO_MCU_4_7_GPIO_MCU7_OE_N(x)          ( ((x) & 0x1) << 25 )
#define GPIO_MCU_4_7_GPIO_MCU7_TIE_UP_POS        26
#define GPIO_MCU_4_7_GPIO_MCU7_TIE_UP_RST        0x1
#define GPIO_MCU_4_7_GPIO_MCU7_TIE_UP_MSK        ( 0x1 << 26 )
#define GPIO_MCU_4_7_GPIO_MCU7_TIE_UP(x)          ( ((x) & 0x1) << 26 )
#define GPIO_MCU_4_7_GPIO_MCU7_TIE_DN_POS        27
#define GPIO_MCU_4_7_GPIO_MCU7_TIE_DN_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU7_TIE_DN_MSK        ( 0x1 << 27 )
#define GPIO_MCU_4_7_GPIO_MCU7_TIE_DN(x)          ( ((x) & 0x1) << 27 )
#define GPIO_MCU_4_7_GPIO_MCU7_DRV_SEL_POS        28
#define GPIO_MCU_4_7_GPIO_MCU7_DRV_SEL_RST        0x3
#define GPIO_MCU_4_7_GPIO_MCU7_DRV_SEL_MSK        ( 0x3 << 28 )
#define GPIO_MCU_4_7_GPIO_MCU7_DRV_SEL(x)          ( ((x) & 0x3) << 28 )
#define GPIO_MCU_4_7_GPIO_MCU7_ANA_EN_POS        30
#define GPIO_MCU_4_7_GPIO_MCU7_ANA_EN_RST        0x0
#define GPIO_MCU_4_7_GPIO_MCU7_ANA_EN_MSK        ( 0x1 << 30 )
#define GPIO_MCU_4_7_GPIO_MCU7_ANA_EN(x)          ( ((x) & 0x1) << 30 )
#define GPIO_MCU_4_7_GPIO_MCU7_IE_POS        31
#define GPIO_MCU_4_7_GPIO_MCU7_IE_RST        0x1
#define GPIO_MCU_4_7_GPIO_MCU7_IE_MSK        ( 0x1 << 31 )
#define GPIO_MCU_4_7_GPIO_MCU7_IE(x)          ( ((x) & 0x1) << 31 )

// 0x44, gpio_mcu_8_11
#define GPIO_MCU_8_11_OFFSET        0x44
#define GPIO_MCU_8_11_GPIO_MCU8_O_POS        0
#define GPIO_MCU_8_11_GPIO_MCU8_O_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU8_O_MSK        ( 0x1 << 0 )
#define GPIO_MCU_8_11_GPIO_MCU8_O(x)          ( ((x) & 0x1) << 0 )
#define GPIO_MCU_8_11_GPIO_MCU8_OE_N_POS        1
#define GPIO_MCU_8_11_GPIO_MCU8_OE_N_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU8_OE_N_MSK        ( 0x1 << 1 )
#define GPIO_MCU_8_11_GPIO_MCU8_OE_N(x)          ( ((x) & 0x1) << 1 )
#define GPIO_MCU_8_11_GPIO_MCU8_TIE_UP_POS        2
#define GPIO_MCU_8_11_GPIO_MCU8_TIE_UP_RST        0x1
#define GPIO_MCU_8_11_GPIO_MCU8_TIE_UP_MSK        ( 0x1 << 2 )
#define GPIO_MCU_8_11_GPIO_MCU8_TIE_UP(x)          ( ((x) & 0x1) << 2 )
#define GPIO_MCU_8_11_GPIO_MCU8_TIE_DN_POS        3
#define GPIO_MCU_8_11_GPIO_MCU8_TIE_DN_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU8_TIE_DN_MSK        ( 0x1 << 3 )
#define GPIO_MCU_8_11_GPIO_MCU8_TIE_DN(x)          ( ((x) & 0x1) << 3 )
#define GPIO_MCU_8_11_GPIO_MCU8_DRV_SEL_POS        4
#define GPIO_MCU_8_11_GPIO_MCU8_DRV_SEL_RST        0x3
#define GPIO_MCU_8_11_GPIO_MCU8_DRV_SEL_MSK        ( 0x3 << 4 )
#define GPIO_MCU_8_11_GPIO_MCU8_DRV_SEL(x)          ( ((x) & 0x3) << 4 )
#define GPIO_MCU_8_11_GPIO_MCU8_ANA_EN_POS        6
#define GPIO_MCU_8_11_GPIO_MCU8_ANA_EN_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU8_ANA_EN_MSK        ( 0x1 << 6 )
#define GPIO_MCU_8_11_GPIO_MCU8_ANA_EN(x)          ( ((x) & 0x1) << 6 )
#define GPIO_MCU_8_11_GPIO_MCU8_IE_POS        7
#define GPIO_MCU_8_11_GPIO_MCU8_IE_RST        0x1
#define GPIO_MCU_8_11_GPIO_MCU8_IE_MSK        ( 0x1 << 7 )
#define GPIO_MCU_8_11_GPIO_MCU8_IE(x)          ( ((x) & 0x1) << 7 )
#define GPIO_MCU_8_11_GPIO_MCU9_O_POS        8
#define GPIO_MCU_8_11_GPIO_MCU9_O_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU9_O_MSK        ( 0x1 << 8 )
#define GPIO_MCU_8_11_GPIO_MCU9_O(x)          ( ((x) & 0x1) << 8 )
#define GPIO_MCU_8_11_GPIO_MCU9_OE_N_POS        9
#define GPIO_MCU_8_11_GPIO_MCU9_OE_N_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU9_OE_N_MSK        ( 0x1 << 9 )
#define GPIO_MCU_8_11_GPIO_MCU9_OE_N(x)          ( ((x) & 0x1) << 9 )
#define GPIO_MCU_8_11_GPIO_MCU9_TIE_UP_POS        10
#define GPIO_MCU_8_11_GPIO_MCU9_TIE_UP_RST        0x1
#define GPIO_MCU_8_11_GPIO_MCU9_TIE_UP_MSK        ( 0x1 << 10 )
#define GPIO_MCU_8_11_GPIO_MCU9_TIE_UP(x)          ( ((x) & 0x1) << 10 )
#define GPIO_MCU_8_11_GPIO_MCU9_TIE_DN_POS        11
#define GPIO_MCU_8_11_GPIO_MCU9_TIE_DN_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU9_TIE_DN_MSK        ( 0x1 << 11 )
#define GPIO_MCU_8_11_GPIO_MCU9_TIE_DN(x)          ( ((x) & 0x1) << 11 )
#define GPIO_MCU_8_11_GPIO_MCU9_DRV_SEL_POS        12
#define GPIO_MCU_8_11_GPIO_MCU9_DRV_SEL_RST        0x3
#define GPIO_MCU_8_11_GPIO_MCU9_DRV_SEL_MSK        ( 0x3 << 12 )
#define GPIO_MCU_8_11_GPIO_MCU9_DRV_SEL(x)          ( ((x) & 0x3) << 12 )
#define GPIO_MCU_8_11_GPIO_MCU9_ANA_EN_POS        14
#define GPIO_MCU_8_11_GPIO_MCU9_ANA_EN_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU9_ANA_EN_MSK        ( 0x1 << 14 )
#define GPIO_MCU_8_11_GPIO_MCU9_ANA_EN(x)          ( ((x) & 0x1) << 14 )
#define GPIO_MCU_8_11_GPIO_MCU9_IE_POS        15
#define GPIO_MCU_8_11_GPIO_MCU9_IE_RST        0x1
#define GPIO_MCU_8_11_GPIO_MCU9_IE_MSK        ( 0x1 << 15 )
#define GPIO_MCU_8_11_GPIO_MCU9_IE(x)          ( ((x) & 0x1) << 15 )
#define GPIO_MCU_8_11_GPIO_MCU10_O_POS        16
#define GPIO_MCU_8_11_GPIO_MCU10_O_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU10_O_MSK        ( 0x1 << 16 )
#define GPIO_MCU_8_11_GPIO_MCU10_O(x)          ( ((x) & 0x1) << 16 )
#define GPIO_MCU_8_11_GPIO_MCU10_OE_N_POS        17
#define GPIO_MCU_8_11_GPIO_MCU10_OE_N_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU10_OE_N_MSK        ( 0x1 << 17 )
#define GPIO_MCU_8_11_GPIO_MCU10_OE_N(x)          ( ((x) & 0x1) << 17 )
#define GPIO_MCU_8_11_GPIO_MCU10_TIE_UP_POS        18
#define GPIO_MCU_8_11_GPIO_MCU10_TIE_UP_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU10_TIE_UP_MSK        ( 0x1 << 18 )
#define GPIO_MCU_8_11_GPIO_MCU10_TIE_UP(x)          ( ((x) & 0x1) << 18 )
#define GPIO_MCU_8_11_GPIO_MCU10_TIE_DN_POS        19
#define GPIO_MCU_8_11_GPIO_MCU10_TIE_DN_RST        0x1
#define GPIO_MCU_8_11_GPIO_MCU10_TIE_DN_MSK        ( 0x1 << 19 )
#define GPIO_MCU_8_11_GPIO_MCU10_TIE_DN(x)          ( ((x) & 0x1) << 19 )
#define GPIO_MCU_8_11_GPIO_MCU10_DRV_SEL_POS        20
#define GPIO_MCU_8_11_GPIO_MCU10_DRV_SEL_RST        0x3
#define GPIO_MCU_8_11_GPIO_MCU10_DRV_SEL_MSK        ( 0x3 << 20 )
#define GPIO_MCU_8_11_GPIO_MCU10_DRV_SEL(x)          ( ((x) & 0x3) << 20 )
#define GPIO_MCU_8_11_GPIO_MCU10_ANA_EN_POS        22
#define GPIO_MCU_8_11_GPIO_MCU10_ANA_EN_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU10_ANA_EN_MSK        ( 0x1 << 22 )
#define GPIO_MCU_8_11_GPIO_MCU10_ANA_EN(x)          ( ((x) & 0x1) << 22 )
#define GPIO_MCU_8_11_GPIO_MCU10_IE_POS        23
#define GPIO_MCU_8_11_GPIO_MCU10_IE_RST        0x1
#define GPIO_MCU_8_11_GPIO_MCU10_IE_MSK        ( 0x1 << 23 )
#define GPIO_MCU_8_11_GPIO_MCU10_IE(x)          ( ((x) & 0x1) << 23 )
#define GPIO_MCU_8_11_GPIO_MCU11_O_POS        24
#define GPIO_MCU_8_11_GPIO_MCU11_O_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU11_O_MSK        ( 0x1 << 24 )
#define GPIO_MCU_8_11_GPIO_MCU11_O(x)          ( ((x) & 0x1) << 24 )
#define GPIO_MCU_8_11_GPIO_MCU11_OE_N_POS        25
#define GPIO_MCU_8_11_GPIO_MCU11_OE_N_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU11_OE_N_MSK        ( 0x1 << 25 )
#define GPIO_MCU_8_11_GPIO_MCU11_OE_N(x)          ( ((x) & 0x1) << 25 )
#define GPIO_MCU_8_11_GPIO_MCU11_TIE_UP_POS        26
#define GPIO_MCU_8_11_GPIO_MCU11_TIE_UP_RST        0x1
#define GPIO_MCU_8_11_GPIO_MCU11_TIE_UP_MSK        ( 0x1 << 26 )
#define GPIO_MCU_8_11_GPIO_MCU11_TIE_UP(x)          ( ((x) & 0x1) << 26 )
#define GPIO_MCU_8_11_GPIO_MCU11_TIE_DN_POS        27
#define GPIO_MCU_8_11_GPIO_MCU11_TIE_DN_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU11_TIE_DN_MSK        ( 0x1 << 27 )
#define GPIO_MCU_8_11_GPIO_MCU11_TIE_DN(x)          ( ((x) & 0x1) << 27 )
#define GPIO_MCU_8_11_GPIO_MCU11_DRV_SEL_POS        28
#define GPIO_MCU_8_11_GPIO_MCU11_DRV_SEL_RST        0x3
#define GPIO_MCU_8_11_GPIO_MCU11_DRV_SEL_MSK        ( 0x3 << 28 )
#define GPIO_MCU_8_11_GPIO_MCU11_DRV_SEL(x)          ( ((x) & 0x3) << 28 )
#define GPIO_MCU_8_11_GPIO_MCU11_ANA_EN_POS        30
#define GPIO_MCU_8_11_GPIO_MCU11_ANA_EN_RST        0x0
#define GPIO_MCU_8_11_GPIO_MCU11_ANA_EN_MSK        ( 0x1 << 30 )
#define GPIO_MCU_8_11_GPIO_MCU11_ANA_EN(x)          ( ((x) & 0x1) << 30 )
#define GPIO_MCU_8_11_GPIO_MCU11_IE_POS        31
#define GPIO_MCU_8_11_GPIO_MCU11_IE_RST        0x1
#define GPIO_MCU_8_11_GPIO_MCU11_IE_MSK        ( 0x1 << 31 )
#define GPIO_MCU_8_11_GPIO_MCU11_IE(x)          ( ((x) & 0x1) << 31 )

// 0x48, gpio_mcu_12_15
#define GPIO_MCU_12_15_OFFSET        0x48
#define GPIO_MCU_12_15_GPIO_MCU12_O_POS        0
#define GPIO_MCU_12_15_GPIO_MCU12_O_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU12_O_MSK        ( 0x1 << 0 )
#define GPIO_MCU_12_15_GPIO_MCU12_O(x)          ( ((x) & 0x1) << 0 )
#define GPIO_MCU_12_15_GPIO_MCU12_OE_N_POS        1
#define GPIO_MCU_12_15_GPIO_MCU12_OE_N_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU12_OE_N_MSK        ( 0x1 << 1 )
#define GPIO_MCU_12_15_GPIO_MCU12_OE_N(x)          ( ((x) & 0x1) << 1 )
#define GPIO_MCU_12_15_GPIO_MCU12_TIE_UP_POS        2
#define GPIO_MCU_12_15_GPIO_MCU12_TIE_UP_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU12_TIE_UP_MSK        ( 0x1 << 2 )
#define GPIO_MCU_12_15_GPIO_MCU12_TIE_UP(x)          ( ((x) & 0x1) << 2 )
#define GPIO_MCU_12_15_GPIO_MCU12_TIE_DN_POS        3
#define GPIO_MCU_12_15_GPIO_MCU12_TIE_DN_RST        0x1
#define GPIO_MCU_12_15_GPIO_MCU12_TIE_DN_MSK        ( 0x1 << 3 )
#define GPIO_MCU_12_15_GPIO_MCU12_TIE_DN(x)          ( ((x) & 0x1) << 3 )
#define GPIO_MCU_12_15_GPIO_MCU12_DRV_SEL_POS        4
#define GPIO_MCU_12_15_GPIO_MCU12_DRV_SEL_RST        0x3
#define GPIO_MCU_12_15_GPIO_MCU12_DRV_SEL_MSK        ( 0x3 << 4 )
#define GPIO_MCU_12_15_GPIO_MCU12_DRV_SEL(x)          ( ((x) & 0x3) << 4 )
#define GPIO_MCU_12_15_GPIO_MCU12_ANA_EN_POS        6
#define GPIO_MCU_12_15_GPIO_MCU12_ANA_EN_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU12_ANA_EN_MSK        ( 0x1 << 6 )
#define GPIO_MCU_12_15_GPIO_MCU12_ANA_EN(x)          ( ((x) & 0x1) << 6 )
#define GPIO_MCU_12_15_GPIO_MCU12_IE_POS        7
#define GPIO_MCU_12_15_GPIO_MCU12_IE_RST        0x1
#define GPIO_MCU_12_15_GPIO_MCU12_IE_MSK        ( 0x1 << 7 )
#define GPIO_MCU_12_15_GPIO_MCU12_IE(x)          ( ((x) & 0x1) << 7 )
#define GPIO_MCU_12_15_GPIO_MCU13_O_POS        8
#define GPIO_MCU_12_15_GPIO_MCU13_O_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU13_O_MSK        ( 0x1 << 8 )
#define GPIO_MCU_12_15_GPIO_MCU13_O(x)          ( ((x) & 0x1) << 8 )
#define GPIO_MCU_12_15_GPIO_MCU13_OE_N_POS        9
#define GPIO_MCU_12_15_GPIO_MCU13_OE_N_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU13_OE_N_MSK        ( 0x1 << 9 )
#define GPIO_MCU_12_15_GPIO_MCU13_OE_N(x)          ( ((x) & 0x1) << 9 )
#define GPIO_MCU_12_15_GPIO_MCU13_TIE_UP_POS        10
#define GPIO_MCU_12_15_GPIO_MCU13_TIE_UP_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU13_TIE_UP_MSK        ( 0x1 << 10 )
#define GPIO_MCU_12_15_GPIO_MCU13_TIE_UP(x)          ( ((x) & 0x1) << 10 )
#define GPIO_MCU_12_15_GPIO_MCU13_TIE_DN_POS        11
#define GPIO_MCU_12_15_GPIO_MCU13_TIE_DN_RST        0x1
#define GPIO_MCU_12_15_GPIO_MCU13_TIE_DN_MSK        ( 0x1 << 11 )
#define GPIO_MCU_12_15_GPIO_MCU13_TIE_DN(x)          ( ((x) & 0x1) << 11 )
#define GPIO_MCU_12_15_GPIO_MCU13_DRV_SEL_POS        12
#define GPIO_MCU_12_15_GPIO_MCU13_DRV_SEL_RST        0x3
#define GPIO_MCU_12_15_GPIO_MCU13_DRV_SEL_MSK        ( 0x3 << 12 )
#define GPIO_MCU_12_15_GPIO_MCU13_DRV_SEL(x)          ( ((x) & 0x3) << 12 )
#define GPIO_MCU_12_15_GPIO_MCU13_ANA_EN_POS        14
#define GPIO_MCU_12_15_GPIO_MCU13_ANA_EN_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU13_ANA_EN_MSK        ( 0x1 << 14 )
#define GPIO_MCU_12_15_GPIO_MCU13_ANA_EN(x)          ( ((x) & 0x1) << 14 )
#define GPIO_MCU_12_15_GPIO_MCU13_IE_POS        15
#define GPIO_MCU_12_15_GPIO_MCU13_IE_RST        0x1
#define GPIO_MCU_12_15_GPIO_MCU13_IE_MSK        ( 0x1 << 15 )
#define GPIO_MCU_12_15_GPIO_MCU13_IE(x)          ( ((x) & 0x1) << 15 )
#define GPIO_MCU_12_15_GPIO_MCU14_O_POS        16
#define GPIO_MCU_12_15_GPIO_MCU14_O_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU14_O_MSK        ( 0x1 << 16 )
#define GPIO_MCU_12_15_GPIO_MCU14_O(x)          ( ((x) & 0x1) << 16 )
#define GPIO_MCU_12_15_GPIO_MCU14_OE_N_POS        17
#define GPIO_MCU_12_15_GPIO_MCU14_OE_N_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU14_OE_N_MSK        ( 0x1 << 17 )
#define GPIO_MCU_12_15_GPIO_MCU14_OE_N(x)          ( ((x) & 0x1) << 17 )
#define GPIO_MCU_12_15_GPIO_MCU14_TIE_UP_POS        18
#define GPIO_MCU_12_15_GPIO_MCU14_TIE_UP_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU14_TIE_UP_MSK        ( 0x1 << 18 )
#define GPIO_MCU_12_15_GPIO_MCU14_TIE_UP(x)          ( ((x) & 0x1) << 18 )
#define GPIO_MCU_12_15_GPIO_MCU14_TIE_DN_POS        19
#define GPIO_MCU_12_15_GPIO_MCU14_TIE_DN_RST        0x1
#define GPIO_MCU_12_15_GPIO_MCU14_TIE_DN_MSK        ( 0x1 << 19 )
#define GPIO_MCU_12_15_GPIO_MCU14_TIE_DN(x)          ( ((x) & 0x1) << 19 )
#define GPIO_MCU_12_15_GPIO_MCU14_DRV_SEL_POS        20
#define GPIO_MCU_12_15_GPIO_MCU14_DRV_SEL_RST        0x3
#define GPIO_MCU_12_15_GPIO_MCU14_DRV_SEL_MSK        ( 0x3 << 20 )
#define GPIO_MCU_12_15_GPIO_MCU14_DRV_SEL(x)          ( ((x) & 0x3) << 20 )
#define GPIO_MCU_12_15_GPIO_MCU14_ANA_EN_POS        22
#define GPIO_MCU_12_15_GPIO_MCU14_ANA_EN_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU14_ANA_EN_MSK        ( 0x1 << 22 )
#define GPIO_MCU_12_15_GPIO_MCU14_ANA_EN(x)          ( ((x) & 0x1) << 22 )
#define GPIO_MCU_12_15_GPIO_MCU14_IE_POS        23
#define GPIO_MCU_12_15_GPIO_MCU14_IE_RST        0x1
#define GPIO_MCU_12_15_GPIO_MCU14_IE_MSK        ( 0x1 << 23 )
#define GPIO_MCU_12_15_GPIO_MCU14_IE(x)          ( ((x) & 0x1) << 23 )
#define GPIO_MCU_12_15_GPIO_MCU15_O_POS        24
#define GPIO_MCU_12_15_GPIO_MCU15_O_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU15_O_MSK        ( 0x1 << 24 )
#define GPIO_MCU_12_15_GPIO_MCU15_O(x)          ( ((x) & 0x1) << 24 )
#define GPIO_MCU_12_15_GPIO_MCU15_OE_N_POS        25
#define GPIO_MCU_12_15_GPIO_MCU15_OE_N_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU15_OE_N_MSK        ( 0x1 << 25 )
#define GPIO_MCU_12_15_GPIO_MCU15_OE_N(x)          ( ((x) & 0x1) << 25 )
#define GPIO_MCU_12_15_GPIO_MCU15_TIE_UP_POS        26
#define GPIO_MCU_12_15_GPIO_MCU15_TIE_UP_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU15_TIE_UP_MSK        ( 0x1 << 26 )
#define GPIO_MCU_12_15_GPIO_MCU15_TIE_UP(x)          ( ((x) & 0x1) << 26 )
#define GPIO_MCU_12_15_GPIO_MCU15_TIE_DN_POS        27
#define GPIO_MCU_12_15_GPIO_MCU15_TIE_DN_RST        0x1
#define GPIO_MCU_12_15_GPIO_MCU15_TIE_DN_MSK        ( 0x1 << 27 )
#define GPIO_MCU_12_15_GPIO_MCU15_TIE_DN(x)          ( ((x) & 0x1) << 27 )
#define GPIO_MCU_12_15_GPIO_MCU15_DRV_SEL_POS        28
#define GPIO_MCU_12_15_GPIO_MCU15_DRV_SEL_RST        0x3
#define GPIO_MCU_12_15_GPIO_MCU15_DRV_SEL_MSK        ( 0x3 << 28 )
#define GPIO_MCU_12_15_GPIO_MCU15_DRV_SEL(x)          ( ((x) & 0x3) << 28 )
#define GPIO_MCU_12_15_GPIO_MCU15_ANA_EN_POS        30
#define GPIO_MCU_12_15_GPIO_MCU15_ANA_EN_RST        0x0
#define GPIO_MCU_12_15_GPIO_MCU15_ANA_EN_MSK        ( 0x1 << 30 )
#define GPIO_MCU_12_15_GPIO_MCU15_ANA_EN(x)          ( ((x) & 0x1) << 30 )
#define GPIO_MCU_12_15_GPIO_MCU15_IE_POS        31
#define GPIO_MCU_12_15_GPIO_MCU15_IE_RST        0x1
#define GPIO_MCU_12_15_GPIO_MCU15_IE_MSK        ( 0x1 << 31 )
#define GPIO_MCU_12_15_GPIO_MCU15_IE(x)          ( ((x) & 0x1) << 31 )

// 0x4c, gpio_mcu_16_19
#define GPIO_MCU_16_19_OFFSET        0x4c
#define GPIO_MCU_16_19_GPIO_MCU16_O_POS        0
#define GPIO_MCU_16_19_GPIO_MCU16_O_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU16_O_MSK        ( 0x1 << 0 )
#define GPIO_MCU_16_19_GPIO_MCU16_O(x)          ( ((x) & 0x1) << 0 )
#define GPIO_MCU_16_19_GPIO_MCU16_OE_N_POS        1
#define GPIO_MCU_16_19_GPIO_MCU16_OE_N_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU16_OE_N_MSK        ( 0x1 << 1 )
#define GPIO_MCU_16_19_GPIO_MCU16_OE_N(x)          ( ((x) & 0x1) << 1 )
#define GPIO_MCU_16_19_GPIO_MCU16_TIE_UP_POS        2
#define GPIO_MCU_16_19_GPIO_MCU16_TIE_UP_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU16_TIE_UP_MSK        ( 0x1 << 2 )
#define GPIO_MCU_16_19_GPIO_MCU16_TIE_UP(x)          ( ((x) & 0x1) << 2 )
#define GPIO_MCU_16_19_GPIO_MCU16_TIE_DN_POS        3
#define GPIO_MCU_16_19_GPIO_MCU16_TIE_DN_RST        0x1
#define GPIO_MCU_16_19_GPIO_MCU16_TIE_DN_MSK        ( 0x1 << 3 )
#define GPIO_MCU_16_19_GPIO_MCU16_TIE_DN(x)          ( ((x) & 0x1) << 3 )
#define GPIO_MCU_16_19_GPIO_MCU16_DRV_SEL_POS        4
#define GPIO_MCU_16_19_GPIO_MCU16_DRV_SEL_RST        0x3
#define GPIO_MCU_16_19_GPIO_MCU16_DRV_SEL_MSK        ( 0x3 << 4 )
#define GPIO_MCU_16_19_GPIO_MCU16_DRV_SEL(x)          ( ((x) & 0x3) << 4 )
#define GPIO_MCU_16_19_GPIO_MCU16_ANA_EN_POS        6
#define GPIO_MCU_16_19_GPIO_MCU16_ANA_EN_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU16_ANA_EN_MSK        ( 0x1 << 6 )
#define GPIO_MCU_16_19_GPIO_MCU16_ANA_EN(x)          ( ((x) & 0x1) << 6 )
#define GPIO_MCU_16_19_GPIO_MCU16_IE_POS        7
#define GPIO_MCU_16_19_GPIO_MCU16_IE_RST        0x1
#define GPIO_MCU_16_19_GPIO_MCU16_IE_MSK        ( 0x1 << 7 )
#define GPIO_MCU_16_19_GPIO_MCU16_IE(x)          ( ((x) & 0x1) << 7 )
#define GPIO_MCU_16_19_GPIO_MCU17_O_POS        8
#define GPIO_MCU_16_19_GPIO_MCU17_O_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU17_O_MSK        ( 0x1 << 8 )
#define GPIO_MCU_16_19_GPIO_MCU17_O(x)          ( ((x) & 0x1) << 8 )
#define GPIO_MCU_16_19_GPIO_MCU17_OE_N_POS        9
#define GPIO_MCU_16_19_GPIO_MCU17_OE_N_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU17_OE_N_MSK        ( 0x1 << 9 )
#define GPIO_MCU_16_19_GPIO_MCU17_OE_N(x)          ( ((x) & 0x1) << 9 )
#define GPIO_MCU_16_19_GPIO_MCU17_TIE_UP_POS        10
#define GPIO_MCU_16_19_GPIO_MCU17_TIE_UP_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU17_TIE_UP_MSK        ( 0x1 << 10 )
#define GPIO_MCU_16_19_GPIO_MCU17_TIE_UP(x)          ( ((x) & 0x1) << 10 )
#define GPIO_MCU_16_19_GPIO_MCU17_TIE_DN_POS        11
#define GPIO_MCU_16_19_GPIO_MCU17_TIE_DN_RST        0x1
#define GPIO_MCU_16_19_GPIO_MCU17_TIE_DN_MSK        ( 0x1 << 11 )
#define GPIO_MCU_16_19_GPIO_MCU17_TIE_DN(x)          ( ((x) & 0x1) << 11 )
#define GPIO_MCU_16_19_GPIO_MCU17_DRV_SEL_POS        12
#define GPIO_MCU_16_19_GPIO_MCU17_DRV_SEL_RST        0x3
#define GPIO_MCU_16_19_GPIO_MCU17_DRV_SEL_MSK        ( 0x3 << 12 )
#define GPIO_MCU_16_19_GPIO_MCU17_DRV_SEL(x)          ( ((x) & 0x3) << 12 )
#define GPIO_MCU_16_19_GPIO_MCU17_ANA_EN_POS        14
#define GPIO_MCU_16_19_GPIO_MCU17_ANA_EN_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU17_ANA_EN_MSK        ( 0x1 << 14 )
#define GPIO_MCU_16_19_GPIO_MCU17_ANA_EN(x)          ( ((x) & 0x1) << 14 )
#define GPIO_MCU_16_19_GPIO_MCU17_IE_POS        15
#define GPIO_MCU_16_19_GPIO_MCU17_IE_RST        0x1
#define GPIO_MCU_16_19_GPIO_MCU17_IE_MSK        ( 0x1 << 15 )
#define GPIO_MCU_16_19_GPIO_MCU17_IE(x)          ( ((x) & 0x1) << 15 )
#define GPIO_MCU_16_19_GPIO_MCU18_O_POS        16
#define GPIO_MCU_16_19_GPIO_MCU18_O_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU18_O_MSK        ( 0x1 << 16 )
#define GPIO_MCU_16_19_GPIO_MCU18_O(x)          ( ((x) & 0x1) << 16 )
#define GPIO_MCU_16_19_GPIO_MCU18_OE_N_POS        17
#define GPIO_MCU_16_19_GPIO_MCU18_OE_N_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU18_OE_N_MSK        ( 0x1 << 17 )
#define GPIO_MCU_16_19_GPIO_MCU18_OE_N(x)          ( ((x) & 0x1) << 17 )
#define GPIO_MCU_16_19_GPIO_MCU18_TIE_UP_POS        18
#define GPIO_MCU_16_19_GPIO_MCU18_TIE_UP_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU18_TIE_UP_MSK        ( 0x1 << 18 )
#define GPIO_MCU_16_19_GPIO_MCU18_TIE_UP(x)          ( ((x) & 0x1) << 18 )
#define GPIO_MCU_16_19_GPIO_MCU18_TIE_DN_POS        19
#define GPIO_MCU_16_19_GPIO_MCU18_TIE_DN_RST        0x1
#define GPIO_MCU_16_19_GPIO_MCU18_TIE_DN_MSK        ( 0x1 << 19 )
#define GPIO_MCU_16_19_GPIO_MCU18_TIE_DN(x)          ( ((x) & 0x1) << 19 )
#define GPIO_MCU_16_19_GPIO_MCU18_DRV_SEL_POS        20
#define GPIO_MCU_16_19_GPIO_MCU18_DRV_SEL_RST        0x3
#define GPIO_MCU_16_19_GPIO_MCU18_DRV_SEL_MSK        ( 0x3 << 20 )
#define GPIO_MCU_16_19_GPIO_MCU18_DRV_SEL(x)          ( ((x) & 0x3) << 20 )
#define GPIO_MCU_16_19_GPIO_MCU18_ANA_EN_POS        22
#define GPIO_MCU_16_19_GPIO_MCU18_ANA_EN_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU18_ANA_EN_MSK        ( 0x1 << 22 )
#define GPIO_MCU_16_19_GPIO_MCU18_ANA_EN(x)          ( ((x) & 0x1) << 22 )
#define GPIO_MCU_16_19_GPIO_MCU18_IE_POS        23
#define GPIO_MCU_16_19_GPIO_MCU18_IE_RST        0x1
#define GPIO_MCU_16_19_GPIO_MCU18_IE_MSK        ( 0x1 << 23 )
#define GPIO_MCU_16_19_GPIO_MCU18_IE(x)          ( ((x) & 0x1) << 23 )
#define GPIO_MCU_16_19_GPIO_MCU19_O_POS        24
#define GPIO_MCU_16_19_GPIO_MCU19_O_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU19_O_MSK        ( 0x1 << 24 )
#define GPIO_MCU_16_19_GPIO_MCU19_O(x)          ( ((x) & 0x1) << 24 )
#define GPIO_MCU_16_19_GPIO_MCU19_OE_N_POS        25
#define GPIO_MCU_16_19_GPIO_MCU19_OE_N_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU19_OE_N_MSK        ( 0x1 << 25 )
#define GPIO_MCU_16_19_GPIO_MCU19_OE_N(x)          ( ((x) & 0x1) << 25 )
#define GPIO_MCU_16_19_GPIO_MCU19_TIE_UP_POS        26
#define GPIO_MCU_16_19_GPIO_MCU19_TIE_UP_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU19_TIE_UP_MSK        ( 0x1 << 26 )
#define GPIO_MCU_16_19_GPIO_MCU19_TIE_UP(x)          ( ((x) & 0x1) << 26 )
#define GPIO_MCU_16_19_GPIO_MCU19_TIE_DN_POS        27
#define GPIO_MCU_16_19_GPIO_MCU19_TIE_DN_RST        0x1
#define GPIO_MCU_16_19_GPIO_MCU19_TIE_DN_MSK        ( 0x1 << 27 )
#define GPIO_MCU_16_19_GPIO_MCU19_TIE_DN(x)          ( ((x) & 0x1) << 27 )
#define GPIO_MCU_16_19_GPIO_MCU19_DRV_SEL_POS        28
#define GPIO_MCU_16_19_GPIO_MCU19_DRV_SEL_RST        0x3
#define GPIO_MCU_16_19_GPIO_MCU19_DRV_SEL_MSK        ( 0x3 << 28 )
#define GPIO_MCU_16_19_GPIO_MCU19_DRV_SEL(x)          ( ((x) & 0x3) << 28 )
#define GPIO_MCU_16_19_GPIO_MCU19_ANA_EN_POS        30
#define GPIO_MCU_16_19_GPIO_MCU19_ANA_EN_RST        0x0
#define GPIO_MCU_16_19_GPIO_MCU19_ANA_EN_MSK        ( 0x1 << 30 )
#define GPIO_MCU_16_19_GPIO_MCU19_ANA_EN(x)          ( ((x) & 0x1) << 30 )
#define GPIO_MCU_16_19_GPIO_MCU19_IE_POS        31
#define GPIO_MCU_16_19_GPIO_MCU19_IE_RST        0x1
#define GPIO_MCU_16_19_GPIO_MCU19_IE_MSK        ( 0x1 << 31 )
#define GPIO_MCU_16_19_GPIO_MCU19_IE(x)          ( ((x) & 0x1) << 31 )

// 0x50, gpio_status
#define GPIO_STATUS_OFFSET        0x50
#define GPIO_STATUS_GPIO_MCU_IN_POS        0
#define GPIO_STATUS_GPIO_MCU_IN_RST        0x0
#define GPIO_STATUS_GPIO_MCU_IN_MSK        ( 0xfffff << 0 )
#define GPIO_STATUS_GPIO_MCU_IN(x)          ( ((x) & 0xfffff) << 0 )
#define GPIO_STATUS_GPIO_AON_IN_POS        20
#define GPIO_STATUS_GPIO_AON_IN_RST        0x0
#define GPIO_STATUS_GPIO_AON_IN_MSK        ( 0xff << 20 )
#define GPIO_STATUS_GPIO_AON_IN(x)          ( ((x) & 0xff) << 20 )

// 0x54, bus_ctrl
#define BUS_CTRL_OFFSET        0x54
#define BUS_CTRL_FFT_RAM_RDY_SEL_POS        0
#define BUS_CTRL_FFT_RAM_RDY_SEL_RST        0x0
#define BUS_CTRL_FFT_RAM_RDY_SEL_MSK        ( 0xf << 0 )
#define BUS_CTRL_FFT_RAM_RDY_SEL(x)          ( ((x) & 0xf) << 0 )
#define BUS_CTRL_RVD_POS        4
#define BUS_CTRL_RVD_RST        0xffff000
#define BUS_CTRL_RVD_MSK        ( 0xfffffff << 4 )
#define BUS_CTRL_RVD(x)          ( ((x) & 0xfffffff) << 4 )

// 0x58, mem_ctrl_0
#define MEM_CTRL_0_OFFSET        0x58
#define MEM_CTRL_0_EMA_ROM_POS        0
#define MEM_CTRL_0_EMA_ROM_RST        0x2
#define MEM_CTRL_0_EMA_ROM_MSK        ( 0x7 << 0 )
#define MEM_CTRL_0_EMA_ROM(x)          ( ((x) & 0x7) << 0 )
#define MEM_CTRL_0_EMA_SRAM_0_POS        3
#define MEM_CTRL_0_EMA_SRAM_0_RST        0x2
#define MEM_CTRL_0_EMA_SRAM_0_MSK        ( 0x7 << 3 )
#define MEM_CTRL_0_EMA_SRAM_0(x)          ( ((x) & 0x7) << 3 )
#define MEM_CTRL_0_EMAW_SRAM_0_POS        6
#define MEM_CTRL_0_EMAW_SRAM_0_RST        0x0
#define MEM_CTRL_0_EMAW_SRAM_0_MSK        ( 0x3 << 6 )
#define MEM_CTRL_0_EMAW_SRAM_0(x)          ( ((x) & 0x3) << 6 )
#define MEM_CTRL_0_EMA_SRAM_1_POS        8
#define MEM_CTRL_0_EMA_SRAM_1_RST        0x2
#define MEM_CTRL_0_EMA_SRAM_1_MSK        ( 0x7 << 8 )
#define MEM_CTRL_0_EMA_SRAM_1(x)          ( ((x) & 0x7) << 8 )
#define MEM_CTRL_0_EMAW_SRAM_1_POS        11
#define MEM_CTRL_0_EMAW_SRAM_1_RST        0x0
#define MEM_CTRL_0_EMAW_SRAM_1_MSK        ( 0x3 << 11 )
#define MEM_CTRL_0_EMAW_SRAM_1(x)          ( ((x) & 0x3) << 11 )
#define MEM_CTRL_0_EMA_SRAM_2_0_POS        13
#define MEM_CTRL_0_EMA_SRAM_2_0_RST        0x2
#define MEM_CTRL_0_EMA_SRAM_2_0_MSK        ( 0x7 << 13 )
#define MEM_CTRL_0_EMA_SRAM_2_0(x)          ( ((x) & 0x7) << 13 )
#define MEM_CTRL_0_EMAW_SRAM_2_0_POS        16
#define MEM_CTRL_0_EMAW_SRAM_2_0_RST        0x0
#define MEM_CTRL_0_EMAW_SRAM_2_0_MSK        ( 0x3 << 16 )
#define MEM_CTRL_0_EMAW_SRAM_2_0(x)          ( ((x) & 0x3) << 16 )
#define MEM_CTRL_0_EMA_SRAM_2_1_POS        18
#define MEM_CTRL_0_EMA_SRAM_2_1_RST        0x2
#define MEM_CTRL_0_EMA_SRAM_2_1_MSK        ( 0x7 << 18 )
#define MEM_CTRL_0_EMA_SRAM_2_1(x)          ( ((x) & 0x7) << 18 )
#define MEM_CTRL_0_EMAW_SRAM_2_1_POS        21
#define MEM_CTRL_0_EMAW_SRAM_2_1_RST        0x0
#define MEM_CTRL_0_EMAW_SRAM_2_1_MSK        ( 0x3 << 21 )
#define MEM_CTRL_0_EMAW_SRAM_2_1(x)          ( ((x) & 0x3) << 21 )
#define MEM_CTRL_0_RVD_POS        23
#define MEM_CTRL_0_RVD_RST        0xaa
#define MEM_CTRL_0_RVD_MSK        ( 0x1ff << 23 )
#define MEM_CTRL_0_RVD(x)          ( ((x) & 0x1ff) << 23 )

// 0x5c, mem_ctrl_1
#define MEM_CTRL_1_OFFSET        0x5c
#define MEM_CTRL_1_EMA_SRAM_3_0_POS        0
#define MEM_CTRL_1_EMA_SRAM_3_0_RST        0x2
#define MEM_CTRL_1_EMA_SRAM_3_0_MSK        ( 0x7 << 0 )
#define MEM_CTRL_1_EMA_SRAM_3_0(x)          ( ((x) & 0x7) << 0 )
#define MEM_CTRL_1_EMAW_SRAM_3_0_POS        3
#define MEM_CTRL_1_EMAW_SRAM_3_0_RST        0x0
#define MEM_CTRL_1_EMAW_SRAM_3_0_MSK        ( 0x3 << 3 )
#define MEM_CTRL_1_EMAW_SRAM_3_0(x)          ( ((x) & 0x3) << 3 )
#define MEM_CTRL_1_EMA_SRAM_3_1_POS        5
#define MEM_CTRL_1_EMA_SRAM_3_1_RST        0x2
#define MEM_CTRL_1_EMA_SRAM_3_1_MSK        ( 0x7 << 5 )
#define MEM_CTRL_1_EMA_SRAM_3_1(x)          ( ((x) & 0x7) << 5 )
#define MEM_CTRL_1_EMAW_SRAM_3_1_POS        8
#define MEM_CTRL_1_EMAW_SRAM_3_1_RST        0x0
#define MEM_CTRL_1_EMAW_SRAM_3_1_MSK        ( 0x3 << 8 )
#define MEM_CTRL_1_EMAW_SRAM_3_1(x)          ( ((x) & 0x3) << 8 )
#define MEM_CTRL_1_EMA_CACHE_DATA_0_POS        10
#define MEM_CTRL_1_EMA_CACHE_DATA_0_RST        0x2
#define MEM_CTRL_1_EMA_CACHE_DATA_0_MSK        ( 0x7 << 10 )
#define MEM_CTRL_1_EMA_CACHE_DATA_0(x)          ( ((x) & 0x7) << 10 )
#define MEM_CTRL_1_EMAW_CACHE_DATA_0_POS        13
#define MEM_CTRL_1_EMAW_CACHE_DATA_0_RST        0x0
#define MEM_CTRL_1_EMAW_CACHE_DATA_0_MSK        ( 0x3 << 13 )
#define MEM_CTRL_1_EMAW_CACHE_DATA_0(x)          ( ((x) & 0x3) << 13 )
#define MEM_CTRL_1_EMA_CACHE_DATA_1_POS        15
#define MEM_CTRL_1_EMA_CACHE_DATA_1_RST        0x2
#define MEM_CTRL_1_EMA_CACHE_DATA_1_MSK        ( 0x7 << 15 )
#define MEM_CTRL_1_EMA_CACHE_DATA_1(x)          ( ((x) & 0x7) << 15 )
#define MEM_CTRL_1_EMAW_CACHE_DATA_1_POS        18
#define MEM_CTRL_1_EMAW_CACHE_DATA_1_RST        0x0
#define MEM_CTRL_1_EMAW_CACHE_DATA_1_MSK        ( 0x3 << 18 )
#define MEM_CTRL_1_EMAW_CACHE_DATA_1(x)          ( ((x) & 0x3) << 18 )
#define MEM_CTRL_1_EMAA_CACHE_TAG_POS        20
#define MEM_CTRL_1_EMAA_CACHE_TAG_RST        0x2
#define MEM_CTRL_1_EMAA_CACHE_TAG_MSK        ( 0x7 << 20 )
#define MEM_CTRL_1_EMAA_CACHE_TAG(x)          ( ((x) & 0x7) << 20 )
#define MEM_CTRL_1_EMAB_CACHE_TAG_POS        23
#define MEM_CTRL_1_EMAB_CACHE_TAG_RST        0x2
#define MEM_CTRL_1_EMAB_CACHE_TAG_MSK        ( 0x7 << 23 )
#define MEM_CTRL_1_EMAB_CACHE_TAG(x)          ( ((x) & 0x7) << 23 )
#define MEM_CTRL_1_RVD_POS        26
#define MEM_CTRL_1_RVD_RST        0x15
#define MEM_CTRL_1_RVD_MSK        ( 0x3f << 26 )
#define MEM_CTRL_1_RVD(x)          ( ((x) & 0x3f) << 26 )

#endif
