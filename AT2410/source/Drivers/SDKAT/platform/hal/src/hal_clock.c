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

#include "at_types.h"
#include "clock.h"
#include "hal_clock.h"

//#define HAL_CLK_LOG_EN

#ifdef HAL_CLK_LOG_EN
#include "atlog.h"
#define HAL_CLK_LOG(...) loge(__VA_ARGS__)
#else
#define HAL_CLK_LOG(...)
#endif

typedef struct {
	clock_config cfg;
	u8 pll_clock_enable;
	u8 xtal_type;
	u8 padding[2];
} clk_inst_cfg_t;

static clk_inst_cfg_t m_clk_inst = {
    /* default clk setting */
    {
        .clk_system = SYS_CLK_52MHZ,
        .clk_spi_flash = SPI_FLASH_CLK_52MHZ,
    },
    .pll_clock_enable = 0,
    .xtal_type = 0,
};

void hal_clk_init(clk_setup_t clk_id)
{
	clock_init();
	m_clk_inst.pll_clock_enable = 1; /* default use pll */
	m_clk_inst.xtal_type = (clock_xtal_type_get() == 0) ? XTAL_TYPE_32MHZ : XTAL_TYPE_26MHZ;
	pll_ana_clk_config(m_clk_inst.xtal_type);
	(void)hal_setup_clk(clk_id);
	return;
}

//static void pll_clock_set(void)
//{

//}

static u8 is_pll_clk_enable(clock_config clk_cfg)
{
	return ((clk_cfg.clk_system > (u32)SYS_CLK_32MHZ) || (clk_cfg.clk_spi_flash > (u32)SPI_FLASH_CLK_32MHZ)) ? 1U
	                                                                                                         : 0U;
}

static s8 sys_clk_set(sys_clk_t freq)
{
	s8 ret = 0;
	clk_src_t src;
	switch (freq) {
	case SYS_CLK_104MHZ:
	case SYS_CLK_52MHZ:
		src = CLK_SRC_PLL;
		break;
	case SYS_CLK_32MHZ:
		src = CLK_SRC_XTAL;
		break;
	default:
		src = CLK_SRC_XTAL;
		ret = -1;
		break;
	}
	if (ret == 0) {
		clk_mcu_set(src, (u32)freq);
	}
	return ret;
}

static s8 spi_flash_clk_set(flash_clk_t freq)
{
	s8 ret = 0;
	clk_src_t src;

	switch (freq) {
	case SPI_FLASH_CLK_104MHZ:
	case SPI_FLASH_CLK_52MHZ:
		src = CLK_SRC_PLL;
		break;
	case SPI_FLASH_CLK_32MHZ:
	case SPI_FLASH_CLK_16MHZ:
		src = CLK_SRC_XTAL;
		break;
	default:
		HAL_CLK_LOG("unsupported flash clock\n\r");
		src = CLK_SRC_XTAL;
		ret = -1;
		break;
	}
	if (ret == 0) {
		clk_sclk_set(src, (u32)freq);
	}
	return ret;
}

u32 hal_get_spi_flash_clk(void)
{
	return m_clk_inst.cfg.clk_spi_flash;
}

u32 hal_get_system_clk(void)
{
	return m_clk_inst.cfg.clk_system;
}

u8 hal_get_xtal_type(void)
{
	return m_clk_inst.xtal_type;
}

void hal_setup_adc_clk(void)
{
	sys_clk_set_adc_clk(m_clk_inst.xtal_type);

	return;
}

/**
 *
 * @param clk_cfg System clock and flash clock
 * @return none
 *
 * @brief  Sets system clock and flash clock
 */

static void sys_flash_clk_config(clock_config clk_cfg)
{
	s8 ret;

	if (is_pll_clk_enable(clk_cfg)) {
		m_clk_inst.pll_clock_enable = 1;
	} else {
		m_clk_inst.pll_clock_enable = 0;
	}

	ret = sys_clk_set(clk_cfg.clk_system);
	if (ret) {
		HAL_CLK_LOG("invalid system clock\n\r ");
	} else {
		m_clk_inst.cfg.clk_system = clk_cfg.clk_system;
	}

	ret = spi_flash_clk_set(clk_cfg.clk_spi_flash);
	if (ret) {
		HAL_CLK_LOG("invalid flash clock\n\r ");
	} else {
		m_clk_inst.cfg.clk_spi_flash = clk_cfg.clk_spi_flash;
	}
}

s32 hal_setup_clk(clk_setup_t clk_id)
{
	s32 ret = 0;
	clock_config clk = {SYS_CLK_32MHZ, SPI_FLASH_CLK_16MHZ};

	switch (clk_id) {
	case CLK_SYS_104M_FLASH_104M_HZ: {
		clk.clk_system = SYS_CLK_104MHZ;
		clk.clk_spi_flash = SPI_FLASH_CLK_104MHZ;
		break;
	}
	case CLK_SYS_104M_FLASH_52M_HZ: {
		clk.clk_system = SYS_CLK_104MHZ;
		clk.clk_spi_flash = SPI_FLASH_CLK_52MHZ;
		break;
	}
	case CLK_SYS_52M_FLASH_52M_HZ: {
		clk.clk_system = SYS_CLK_52MHZ;
		clk.clk_spi_flash = SPI_FLASH_CLK_52MHZ;
		break;
	}
	case CLK_SYS_32M_FLASH_32M_HZ: {
		clk.clk_system = SYS_CLK_32MHZ;
		clk.clk_spi_flash = SPI_FLASH_CLK_32MHZ;
		break;
	}
	case CLK_SYS_32M_FLASH_16M_HZ: {
		clk.clk_system = SYS_CLK_32MHZ;
		clk.clk_spi_flash = SPI_FLASH_CLK_16MHZ;
		break;
	}
	default: {
		HAL_CLK_LOG("unsupported frequency\n\r");
		ret = -1;
		break;
	}
	}
	if (ret == 0)
		sys_flash_clk_config(clk);

	return ret;
}

u32 hal_ms_to_ticks(u32 ms)
{
	return ms * (m_clk_inst.cfg.clk_system / 1000U);
}
