/**
 * Copyright (c) 2023, Airtouching Intelligence Technology.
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

#include "dualtimer.h"
#include "gpio.h"
#include "i2c_host.h"
#include "irq.h"
#include "radar.h"
#include "timer.h"
#include "uart.h"
#include "wtd.h"
#include "key.h"
#include "pmu.h"
#include "aux_adc.h"
#include "atlog.h"
#include "common.h"
#include "hal_dma.h"

#ifdef CFG_CM_BACKTRACE
#include "cm_backtrace.h"
#include "task.h"
#endif

extern volatile unsigned long uwTick;//计时变量
#ifdef CFG_CI
extern dma_handle_t ci_hdma_tx;
#endif

/******************************************************************************/
/*            Cortex-M0 Processor Exceptions Handlers                         */
/******************************************************************************/

#ifdef CFG_CM_BACKTRACE
/**
 * @brief  This function handles Hard Fault exception.
 * @param  None
 * @retval None
 */
void HardFault_Handler(void)
{
	extern void HardFault_Handler_CMB(void);
	HardFault_Handler_CMB();
}

void vApplicationStackOverflowHook(TaskHandle_t xTask, char *pcTaskName)
{
	logi("OverflowHook in %s \r\n", pcTaskName);
	cm_backtrace_assert(cmb_get_sp());
	while (1);
}

void vApplicationMallocFailedHook(void)
{
	logi("Malloc failed!!!\r\n");
	cm_backtrace_assert(cmb_get_sp());
	while (1);
}
#endif

/**
 * @brief  This function handles NMI exception.
 * @param  None
 * @retval None
 */
void NMI_Handler(void)
{
#ifdef CFG_WDT_SUPPORT
	wtd_isr();
#endif
}

#ifndef CFG_OS
/**
 * @brief  This function handles SVCall exception.
 * @param  None
 * @retval None
 */
void SVC_Handler(void)
{
}

/**
 * @brief  This function handles PendSVC exception.
 * @param  None
 * @retval None
 */
void PendSV_Handler(void)
{
}

/*********************************************************************************************************
* 函数名：SysTick_Handler
* 功能：  系统定时器中断事务处理函数
* 输入：  无
* 输出：  更新系统节拍计数器uwTick,及发送其他依赖时基的消息
* 返回：  无
*********************************************************************************************************/
ATTR_RAM_SECTION void SysTick_Handler(void)
{
    uwTick++;
}
#endif

void TIMER0_Handler(void)
{
	timer_isr(TIMER_ID_0);
}

/**
 * @brief  This function handles Timer1 Handler.
 * @param  None
 * @retval None
 */
void TIMER1_Handler(void)
{
	timer_isr(TIMER_ID_1);
}

/**
 * @brief  This function handles Timer2 Handler.
 * @param  None
 * @retval None
 */
void TIMER2_Handler(void)
{
	timer_isr(TIMER_ID_2);
}

/**
 * @brief  This function handles Timer3 Handler.
 * @param  None
 * @retval None
 */
void TIMER3_Handler(void)
{
	timer_isr(TIMER_ID_3);
}

void DUALTIMER_Handler(void)
{
	dualtimer_hdl_proc();
}

void UART0_Handler(void)
{
	uart_isr(UART_ID_0);
}

void UART1_Handler(void)
{
	uart_isr(UART_ID_1);
}

void UART2_Handler(void)
{
	uart_isr(UART_ID_2);
}

void SPI0_Handler(void)
{
}

void SPI1_Handler(void)
{
}

void I2C_Handler(void)
{

}

void GPIO_Handler(void)
{
	gpio_isr();
}

void DMA_Handler(void)
{
#ifdef CFG_CI
	hal_dma_irq_handler(&ci_hdma_tx);
#endif
}

void RADAR_Handler(void)
{
	radar_isr();
}

void KEY_Handler(void)
{
	key_isr();
}

void AUX_ADC_Handler(void)
{
	adc_aux_isr();
}

void GPIO0_Handler(void)
{
	gpio_irq_hdl(0U);
}

void GPIO1_Handler(void)
{
	gpio_irq_hdl(1U);
}

void GPIO2_Handler(void)
{
	gpio_irq_hdl(2U);
}

void GPIO3_Handler(void)
{
	gpio_irq_hdl(3U);
}

void GPIO4_Handler(void)
{
	gpio_irq_hdl(4U);
}

void GPIO5_Handler(void)
{
	gpio_irq_hdl(5U);
}

void GPIO6_Handler(void)
{
	gpio_irq_hdl(6U);
}

void AON_WDT_Handler(void)
{
}

void LOW_BAT_Handler(void)
{
	lbd_isr();
}

