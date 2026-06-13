#ifndef __TARGET_CONFIG_H__
#define __TARGET_CONFIG_H__

#ifdef __cplusplus
extern "C" {
#endif

#define CHIP_AT2410_U02

#define CFG_LOG

#define CFG_CI

#define CFG_OTA

#ifdef CFG_CI
#define PARA_CI_PORT                    0 /**< 0 -- UART; 1 -- I2C                                */

#if (PARA_CI_PORT == 1)
#define OTA_HOST_I2C_DEBUG
#endif
#define CI_PORT_I2C_ID                  I2C_ID_0
#define CI_PORT_I2C_SCK                 100000u
#define PARA_CI_I2C_ADDR                0x39U        /**< I2C own address                         */
#define PARA_CI_I2C_SCL_PIN             GPIO_AON_3   /**< GPIO_MCU_6 / GPIO_MCU_8 / GPIO_AON_3    */
#define PARA_CI_I2C_SDA_PIN             GPIO_AON_4   /**< GPIO_MCU_7 / GPIO_MCU_9 / GPIO_AON_4    */
#endif
/**
 * @defgroup APP_BOARD_LOG_CFG Application Board Log Configuration
 * @{
 */
#define UART_LOG_PORT         UART_ID_0
#define UART_LOG_BAUDRATE     UART_BAUD_RATE_921600
#define UART0_PINMUX_SEL_X    UART0_PINMUX_SEL_0
/**
 * @}
 */

/**
 * @defgroup APP_BOARD_CI_CFG Application Board CI Configuration
 * @{
 */
#define UART_CI_PORT          UART_ID_1
#define UART_CI_BAUDRATE      UART_BAUD_RATE_921600
#define UART1_PINMUX_SEL_X    UART1_PINMUX_SEL_3
/**
 * @}
 */


#ifdef __cplusplus
}
#endif

#endif /* !__TARGET_CONFIG_H__ */
