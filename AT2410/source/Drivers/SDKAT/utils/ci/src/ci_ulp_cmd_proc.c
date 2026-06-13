#include "at_chips.h"
#include "ci_ulp_cmd_proc.h"
#include "ci_ulp_adapter.h"
#include "clock.h"
#include "gpio.h"
#include "hal_uart.h"
#include "pmu.h"
#include "target_config.h"

#if (PARA_CI_PORT == CI_PORT_I2C)
#include "i2c_host.h"
#endif

//#define DBG_CMD_ECHO_EN

#ifdef DBG_CMD_ECHO_EN
#define UART_ECHO(data)                                                           \
	do {                                                                      \
		uart_send_byte(UART_CI_PORT, data);                               \
		while (uart_get_status(UART_CI_PORT, UART_TX_BUF_EMPTY) == 0U) {} \
	} while (0)
#else
#define UART_ECHO(x)
#endif

typedef enum {
	CMD_IDLE,
	CMD_INIT,
	CMD_RX,
	CMD_RESPONSE
} cmd_state_t;

static volatile cmd_state_t m_state;
static u8 m_rx_buf[256];
static u8 m_rx_cnt;

static void pop_uart_buf(void)
{
	while (0U == uart_get_status(UART_CI_PORT, UART_RX_BUF_EMPTY)) {
		m_rx_buf[m_rx_cnt] = uart_recv_byte(UART_CI_PORT);
		m_rx_cnt++;
	}
}

static void uart_rx_save(void)
{
	pop_uart_buf();
#if (PARA_CI_PORT == CI_PORT_I2C)
	m_state = CMD_RESPONSE;
#endif
}

static void uart2_pinmux_init(u8 rx_en, u8 tx_en)
{
	gpio_cfg_t gpio_cfg = {0U};
	gpio_cfg.mode = GPIO_MODE_AF;
	gpio_cfg.pull = GPIO_PULL_UP;

	gpio_cfg_t gpio_unused_cfg = {0U};
	gpio_unused_cfg.mode = GPIO_MODE_INPUT;
	gpio_unused_cfg.pull = GPIO_PULL_NONE;
#if UART2_PINMUX_SEL_X == UART2_PINMUX_SEL_1
	if (1U == tx_en) {
		gpio_cfg.af = GPIO_MCU0_AF1_UART2_TXD;
		gpio_init(GPIO_MCU_0, &gpio_cfg);
	} else {
		gpio_init(GPIO_MCU_0, &gpio_unused_cfg);
	}
	if (1U == rx_en) {
		gpio_cfg.af = GPIO_MCU1_AF1_UART2_RXD;
		gpio_init(GPIO_MCU_1, &gpio_cfg);
	} else {
		gpio_init(GPIO_MCU_1, &gpio_unused_cfg);
	}
#elif UART2_PINMUX_SEL_X == UART2_PINMUX_SEL_2
	if (1U == tx_en) {
		gpio_cfg.af = GPIO_AON5_AF2_UART2_TXD;
		gpio_init(GPIO_AON_5, &gpio_cfg);
	} else {
		gpio_init(GPIO_AON_5, &gpio_unused_cfg);
	}
	if (1U == rx_en) {
		gpio_cfg.af = GPIO_AON6_AF2_UART2_RXD;
		gpio_init(GPIO_AON_6, &gpio_cfg);
	} else {
		gpio_init(GPIO_AON_6, &gpio_unused_cfg);
	}
#elif UART2_PINMUX_SEL_X == UART2_PINMUX_SEL_3
	if (1U == tx_en) {
		gpio_cfg.af = GPIO_AON0_AF3_UART2_TXD;
		gpio_init(GPIO_AON_0, &gpio_cfg);
	} else {
		gpio_init(GPIO_AON_0, &gpio_unused_cfg);
	}
	if (1U == rx_en) {
		gpio_cfg.af = GPIO_AON1_AF3_UART2_RXD;
		gpio_init(GPIO_AON_1, &gpio_cfg);
	} else {
		gpio_init(GPIO_AON_1, &gpio_unused_cfg);
	}
#else
#error UART2_PINMUX_SEL_X Must be one of UART2_PINMUX_SEL_1/UART2_PINMUX_SEL_2/UART2_PINMUX_SEL_3 !!!
#endif
}

void ci_ulp_cmd_port_init(u8 rx_en, u8 tx_en)
{
#if (PARA_CI_PORT == CI_PORT_I2C)
	(void)rx_en;
	(void)tx_en;
	if ((CMD_IDLE == m_state) || (CMD_INIT == m_state)) {

		sys_clk_enable_i2c();

		i2c_cfg_t i2c_cfg = {
			.mode = I2C_MODE_SLAVE,
			.addr = PARA_CI_I2C_ADDR
		};
		i2c_init(I2C_ID_0, &i2c_cfg);

		gpio_cfg_t gpio_cfg = {
			.mode = GPIO_MODE_AF,
			.pull = GPIO_PULL_UP
		};

		u8 af_val;
		switch (PARA_CI_I2C_SCL_PIN) {
		case GPIO_MCU_6:af_val = GPIO_MCU6_AF3_I2C_SCL; break;
		case GPIO_MCU_8:af_val = GPIO_MCU8_AF2_I2C_SCL; break;
		case GPIO_AON_3:af_val = GPIO_AON3_AF1_I2C_SCL; break;
		default: af_val = GPIO_AON3_AF1_I2C_SCL; break;
		}
		gpio_cfg.af = af_val;
		(void)gpio_init(PARA_CI_I2C_SCL_PIN, &gpio_cfg); /* SCL */
		gpio_cfg.af = af_val;
		(void)gpio_init(PARA_CI_I2C_SDA_PIN, &gpio_cfg); /* SDA */
	}
#else
	if ((CMD_IDLE == m_state) || (CMD_INIT == m_state)) {
		uart_fifo_cfg_t fifo_cfg = {
			.fifo_en = 1U,
			.rx_fifo_level = UART_RX_FIFO_CHAR_1,  //TODO use more fifo
			.tx_fifo_level = UART_TX_FIFO_EMPTY
		};
		uart2_pinmux_init(rx_en, tx_en);
		sys_clk_enable_uart2();   // TODO use function for adaptive

		uart_baudrate_set(UART_CI_PORT, (u32)UART_CI_BAUDRATE);
		uart_data_width_set(UART_CI_PORT, UART_DATA_WIDTH_8BIT);
		uart_parity_set(UART_CI_PORT, UART_PARITY_DISABLE);
		uart_stop_bits_set(UART_CI_PORT, UART_STOP_BITS_1);

		uart_fifo_init(UART_CI_PORT, &fifo_cfg);

		if (rx_en == 1U) {
			NVIC_EnableIRQ(UART2_IRQn);   // TODO use function for adaptive
		}
		m_state = CMD_INIT;
	}
#endif
}

static void cmd_proc_init(void)
{
	ci_ulp_cmd_port_init(1U, 1U);

#if (PARA_CI_PORT == CI_PORT_UART)
	uart_set_hdl(UART_CI_PORT, UART_RX_INTR, uart_rx_save);
	uart_irq_enable(UART_CI_PORT, UART_RX_INTR);
#endif

	UART_ECHO(0xBCU);

	m_rx_cnt = 0U;
	m_state = CMD_RX;
}

static void radar_int_isr(void)
{
	NVIC_DisableIRQ(GPIO_IRQn);
	if (1U == gpio_irq_rise_get_status(RADAR_INT_PIN)) {
		cmd_proc_init();
	} else {
		m_state = CMD_RESPONSE;
#if (PARA_CI_PORT == CI_PORT_I2C)
		pmu_enter_sleep();
		for (;;) {}
#endif
	}
	gpio_irq_clr_flag(RADAR_INT_PIN);
	NVIC_EnableIRQ(GPIO_IRQn);
}

void ci_radar_int_init(void)
{
	gpio_set_pinmux(RADAR_INT_PIN, 1U);
	gpio_set_pull_up(RADAR_INT_PIN, 0U);
	gpio_set_pull_down(RADAR_INT_PIN, 1U);
	gpio_set_direction(RADAR_INT_PIN, 0U);

	/* NOTE: enable gpio after pin cfg to release residual charge */
	sys_clk_enable_gpio();
	gpio_set_irq_type(RADAR_INT_PIN, IRQ_TYPE_EDGE_BOTH);
	gpio_irq_set_hdl(RADAR_INT_PIN, radar_int_isr);
	gpio_irq_enable(RADAR_INT_PIN);
	NVIC_EnableIRQ(GPIO_IRQn);
}

void ci_ulp_cmd_main(void)
{
	cmd_proc_init();

#if (PARA_CI_PORT == CI_PORT_I2C)
	u8 dir;
	for (;;) {
		dir = i2c_check_status_hit_rw(I2C_ID_0);
		if (0 == dir) {
			if (I2C_ERR_NONE == i2c_slave_ci_rx_wait(I2C_ID_0, m_rx_buf, &m_rx_cnt)) {
			}
		} else {
			ci_send_bytes(ci_resp_buf_get(), ci_resp_buf_cnt());
		}

		if (m_rx_cnt > 0) {
			ci_ulp_cmd_proc(m_rx_buf, m_rx_cnt);
			m_state = CMD_RX;
			m_rx_cnt = 0;
		}
	}
#else
	while (CMD_RX == m_state) {
		if (0U == gpio_get_value(RADAR_INT_PIN)) {
			break;
		}
	}

	if (0U < m_rx_cnt) {
#ifdef DBG_CMD_ECHO_EN
		uart_send_bs(UART_CI_PORT, m_rx_buf, m_rx_cnt);
		while (uart_get_status(UART_CI_PORT, UART_TX_BUF_EMPTY) == 0U) {}
#else
		ci_ulp_cmd_proc(m_rx_buf, m_rx_cnt);
#endif /* DBG_CMD_ECHO_EN */
	}

	UART_ECHO(0xEEU);
	pmu_enter_sleep();
#endif /* PARA_CI_PORT */
}
