#include "application.h"

int main(void)
{
    /* 板级支持包初始化 */
    bsp_init();

    /* 应用业务管理 */
    return application_manager();
}

/************************************************************************************************
 * 直接将新SDK解压出来的所有文件以及文件夹替换: AT2410\source\Drivers\SDKAT\所有                *
 * 然后需要做以下改动:                                                                          *
 *==============================================================================================*
 * 1. AT2410\source\Drivers\SDKAT\platform\drivers\include\timer.h                              *
 *    将原来                                                                                    *
 *            typedef void (*timer_cb_t)(void *arg);                                            *
 *    替换为                                                                                    *
 *            typedef void (*timer_cb_t)(timer_id_t id);                                        *
 *==============================================================================================*
 * 2. AT2410\source\Drivers\SDKAT\platform\drivers\time\at2410_timer.c                          *
 *    将原来                                                                                    *
 *            void timer_isr(timer_id_t id)                                                     *
 *            {                                                                                 *
 *                if (m_timer_dev[id].cb != NULL) {                                             *
 *                    m_timer_dev[id].cb(NULL);                                                 *
 *                }                                                                             *
 *                timer_irq_clear(id);                                                          *
 *            }                                                                                 *
 *    替换为                                                                                    *
 *            void timer_isr(timer_id_t id)                                                     *
 *            {                                                                                 *
 *                if (m_timer_dev[id].cb != NULL) {                                             *
 *                    m_timer_dev[id].cb(id);                                                   *
 *                }                                                                             *
 *                timer_irq_clear(id);                                                          *
 *            }                                                                                 *
 *==============================================================================================*
 * 3. AT2410\source\Drivers\SDKAT\platform\drivers\include\uart.h                               *
 *    将原来                                                                                    *
 *            typedef enum {                                                                    *
 *                UART_BAUD_RATE_2400    = 0x00000960,                                          *
 *                UART_BAUD_RATE_4800    = 0x000012C0,                                          *
 *                UART_BAUD_RATE_9600    = 0x00002580,                                          *
 *                UART_BAUD_RATE_19200   = 0x00004B00,                                          *
 *                UART_BAUD_RATE_115200  = 0x0001C200,                                          *
 *                UART_BAUD_RATE_921600  = 0x000E1000,                                          *
 *                UART_BAUD_RATE_1625000 = 0x0018CBA8,                                          *
 *                UART_BAUD_RATE_3250000 = 0x00319750,                                          *
 *                UART_BAUD_RATE_6000000 = 0x005B8D80,                                          *
 *            } uart_baud_rate_t;                                                               *
 *    替换为                                                                                    *
 *            typedef enum {                                                                    *
 *                UART_BAUD_RATE_1200    = 0x000004B0,                                          *
 *                UART_BAUD_RATE_1800    = 0x00000708,                                          *
 *                UART_BAUD_RATE_2400    = 0x00000960,                                          *
 *                UART_BAUD_RATE_4800    = 0x000012C0,                                          *
 *                UART_BAUD_RATE_9600    = 0x00002580,                                          *
 *                UART_BAUD_RATE_14400   = 0x00003840,                                          *
 *                UART_BAUD_RATE_19200   = 0x00004B00,                                          *
 *                UART_BAUD_RATE_38400   = 0x00009600,                                          *
 *                UART_BAUD_RATE_57600   = 0x0000E100,                                          *
 *                UART_BAUD_RATE_115200  = 0x0001C200,                                          *
 *                UART_BAUD_RATE_230400  = 0x00038400,                                          *
 *                UART_BAUD_RATE_460800  = 0x00070800,                                          *
 *                UART_BAUD_RATE_500000  = 0x0007A120,                                          *
 *                UART_BAUD_RATE_576000  = 0x0008CA00,                                          *
 *                UART_BAUD_RATE_921600  = 0x000E1000,                                          *
 *                UART_BAUD_RATE_1000000 = 0x000F4240,                                          *
 *                UART_BAUD_RATE_1152000 = 0x00119400,                                          *
 *                UART_BAUD_RATE_1500000 = 0x0016E360,                                          *
 *                UART_BAUD_RATE_1625000 = 0x0018CBA8,                                          *
 *                UART_BAUD_RATE_2000000 = 0x001E8480,                                          *
 *                UART_BAUD_RATE_2500000 = 0x002625A0,                                          *
 *                UART_BAUD_RATE_3000000 = 0x002DC6C0,                                          *
 *                UART_BAUD_RATE_3250000 = 0x00319750,                                          *
 *                UART_BAUD_RATE_3500000 = 0x003567E0,                                          *
 *                UART_BAUD_RATE_4000000 = 0x003D0900,                                          *
 *                UART_BAUD_RATE_6000000 = 0x005B8D80,                                          *
 *                UART_BAUD_RATE_6500000 = 0x00632EA0,                                          *
 *            } uart_baud_rate_t;                                                               *
 *==============================================================================================*
 * 4. AT2410\source\Drivers\SDKAT\platform\hal\src\hal_uart.c                                   *
 *    将原来                                                                                    *
 *            u8 hal_uart_init(uart_id_t idn, const uart_cfg_t *cfg)                            *
 *            {                                                                                 *
 *                ...                                                                           *
 *                uart_pinmux_init(idn);                                                        *
 *                ...                                                                           *
 *            }                                                                                 *
 *    修改为                                                                                    *
 *            u8 hal_uart_init(uart_id_t idn, const uart_cfg_t *cfg)                            *
 *            {                                                                                 *
 *                ...                                                                           *
 *                // uart_pinmux_init(idn);                                                     *
 *                ...                                                                           *
 *            }                                                                                 *
 *==============================================================================================*
 * 5. AT2410\source\Drivers\SDKAT\platform\system\armclang\retarget.c                           *
 *    将原来                                                                                    *
 *            #ifndef UART_LOG_PORT                                                             *
 *            #define DEFAULT_UART_CH                 UART_ID_0                                 *
 *            #else                                                                             *
 *            #define DEFAULT_UART_CH                 UART_LOG_PORT                             *
 *            #endif                                                                            *
 *                                                                                              *
 *            ....                                                                              *
 *                                                                                              *
 *            int fputc(int ch, FILE *f)                                                        *
 *            {                                                                                 *
 *                (void)f;                                                                      *
 *                return (int)(uart_send_byte(DEFAULT_UART_CH, (u8)ch));                        *
 *            }                                                                                 *
 *                                                                                              *
 *            int fgetc(FILE *f)                                                                *
 *            {                                                                                 *
 *                (void)f;                                                                      *
 *                return (uart_send_byte(DEFAULT_UART_CH, uart_recv_byte(DEFAULT_UART_CH)));    *
 *            }                                                                                 *
 *                                                                                              *
 *            ...                                                                               *
 *                                                                                              *
 *            void _ttywrch(int ch)                                                             *
 *            {                                                                                 *
 *                 uart_send_byte(DEFAULT_UART_CH, (u8)ch);                                     *
 *            }                                                                                 *
 *    修改为                                                                                    *
 *            // #ifndef UART_LOG_PORT                                                          *
 *            // #define DEFAULT_UART_CH                 UART_ID_0                              *
 *            // #else                                                                          *
 *            // #define DEFAULT_UART_CH                 UART_LOG_PORT                          *
 *            // #endif                                                                         *
 *                                                                                              *
 *            ....                                                                              *
 *                                                                                              *
 *            // int fputc(int ch, FILE *f)                                                     *
 *            // {                                                                              *
 *            //     (void)f;                                                                   *
 *            //     return (int)(uart_send_byte(DEFAULT_UART_CH, (u8)ch));                     *
 *            // }                                                                              *
 *                                                                                              *
 *            // int fgetc(FILE *f)                                                             *
 *            // {                                                                              *
 *            //     (void)f;                                                                   *
 *            //     return (uart_send_byte(DEFAULT_UART_CH, uart_recv_byte(DEFAULT_UART_CH))); *
 *            // }                                                                              *
 *                                                                                              *
 *            ...                                                                               *
 *                                                                                              *
 *            void _ttywrch(int ch)                                                             *
 *            {                                                                                 *
 *                 // uart_send_byte(DEFAULT_UART_CH, (u8)ch);                                  *
 *            }                                                                                 *
 *==============================================================================================*
 * 6. AT2410\source\Drivers\SDKAT\platform\drivers\irq\at2410_irq.c                             *
 *    将原来                                                                                    *
 *            #ifdef CFG_CM_BACKTRACE                                                           *
 *            void HardFault_Handler(void)                                                      *
 *            {                                                                                 *
 *                extern void HardFault_Handler_CMB(void);                                      *
 *                HardFault_Handler_CMB();                                                      *
 *            }                                                                                 *
 *                                                                                              *
 *            void vApplicationStackOverflowHook(TaskHandle_t xTask, char *pcTaskName)          *
 *            ......                                                                            *
 *            void I2C_Handler(void)                                                            *
 *            {                                                                                 *
 *                i2c_isr();                                                                    *
 *            }                                                                                 *
 *            ......                                                                            *
 *            void DMA_Handler(void)                                                            *
 *            {                                                                                 *
 *                #ifdef CFG_CI                                                                 *
 *                hal_dma_irq_handler(&ci_hdma_tx);                                             *
 *                #endif                                                                        *
 *            }                                                                                 *
 *            ......                                                                            *
 *            void SysTick_Handler(void)                                                        *
 *            {                                                                                 *
 *                                                                                              *
 *            }                                                                                 *
 *            ......                                                                            *
 *            void TIMER0_Handler(void)                                                         *
 *            {                                                                                 *
 *                timer_isr(TIMER_ID_0);                                                        *
 *            }                                                                                 *
 *            ......                                                                            *
 *            void TIMER1_Handler(void)                                                         *
 *            {                                                                                 *
 *                timer_isr(TIMER_ID_1);                                                        *
 *            }                                                                                 *
 *            ......                                                                            *
 *            void TIMER2_Handler(void)                                                         *
 *            {                                                                                 *
 *                timer_isr(TIMER_ID_2);                                                        *
 *            }                                                                                 *
 *            ......                                                                            *
 *            void TIMER3_Handler(void)                                                         *
 *            {                                                                                 *
 *                timer_isr(TIMER_ID_3);                                                        *
 *            }                                                                                 *
 *            ......                                                                            *
 *            void RADAR_Handler(void)                                                          *
 *            {                                                                                 *
 *                radar_isr();                                                                  *
 *            }                                                                                 *
 *            ......                                                                            *
 *            void NMI_Handler(void)                                                            *
 *            {                                                                                 *
 *            #ifdef CFG_WDT_SUPPORT                                                            *
 *                wtd_isr();                                                                    *
 *            #endif                                                                            *
 *            }                                                                                 *
 *            ......                                                                            *
 *    修改为                                                                                    *
 *            void HardFault_Handler(void)                                                      *
 *            {                                                                                 *
 *                while (1) {}                                                                  *
 *            }                                                                                 *
 *                                                                                              *
 *            #ifdef CFG_CM_BACKTRACE                                                           *
 *            void vApplicationStackOverflowHook(TaskHandle_t xTask, char *pcTaskName)          *
 *            ......                                                                            *
 *            void I2C_Handler(void)                                                            *
 *            {                                                                                 *
 *                // i2c_isr();                                                                 *
 *            }                                                                                 *
 *            ......                                                                            *
 *            // void DMA_Handler(void)                                                         *
 *            // {                                                                              *
 *            //     #ifdef CFG_CI                                                              *
 *            //     hal_dma_irq_handler(&ci_hdma_tx);                                          *
 *            //     #endif                                                                     *
 *            // }                                                                              *
 *            ......                                                                            *
 *            // void SysTick_Handler(void)                                                     *
 *            // {                                                                              *
 *            //                                                                                *
 *            // }                                                                              *
 *            ......                                                                            *
 *            // void TIMER0_Handler(void)                                                      *
 *            // {                                                                              *
 *            //     timer_isr(TIMER_ID_0);                                                     *
 *            // }                                                                              *
 *            ......                                                                            *
 *            // void TIMER1_Handler(void)                                                      *
 *            // {                                                                              *
 *            //     timer_isr(TIMER_ID_1);                                                     *
 *            // }                                                                              *
 *            ......                                                                            *
 *            // void TIMER2_Handler(void)                                                      *
 *            // {                                                                              *
 *            //     timer_isr(TIMER_ID_2);                                                     *
 *            // }                                                                              *
 *            ......                                                                            *
 *            // void TIMER3_Handler(void)                                                      *
 *            // {                                                                              *
 *            //     timer_isr(TIMER_ID_3);                                                     *
 *            // }                                                                              *
 *            ......                                                                            *
 *            // void RADAR_Handler(void)                                                       *
 *            // {                                                                              *
 *            //     radar_isr();                                                               *
 *            // }                                                                              *
 *            ......                                                                            *
 *            void NMI_Handler(void)                                                            *
 *            {                                                                                 *
 *                while (1) {}                                                                  *
 *            #ifdef CFG_WDT_SUPPORT                                                            *
 *                wtd_isr();                                                                    *
 *            #endif                                                                            *
 *            }                                                                                 *
 *            ......                                                                            *
 *==============================================================================================*
 ***********************************************************************************************/
