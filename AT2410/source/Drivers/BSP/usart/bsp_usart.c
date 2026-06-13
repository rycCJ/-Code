#include "gpio.h"
#include "clock.h"
#include "reg_uart.h"
#include "hal_uart.h"
#include "memory_map.h"
#include "hal_uart_dma.h"

#include "bsp_usart.h"

/* 调试串口发送是否使用DMA */
#define CONFIG_DBG_USING_DMA

/* 接收缓存大小 */
#ifndef CONFIG_USART_RECV_MAX
#define CONFIG_USART_RECV_MAX           (62)
#endif
#define RX_BUFF_BYTES                   CONFIG_USART_RECV_MAX

/* 实际使用UART0作为主通信串口(烧录及外部通信)，UART2作为调试串口 */
/******************************************************************************/
/* GPIO_MCU_6 -> UART0_TX; GPIO_MCU_7 -> UART0_RX */
#define COM_USART_ID                    UART_ID_0
#define COM_USART_HWD                   hwp_uart_0
#define COM_USART_TX_PIN                GPIO_MCU_6
#define COM_USART_RX_PIN                GPIO_MCU_7
#define COM_USART_TX_AF                 GPIO_MCU6_AF0_UART0_TXD
#define COM_USART_RX_AF                 GPIO_MCU7_AF0_UART0_RXD
#define COM_DMA_TX_CHAN                 LL_DMA_CHANNEL_0
#define COM_DMA_HANDSHAKE_TX            DMA_HANDSHAKE_IF_UART0_TX

/* GPIO_AON_5 -> UART2_TX; GPIO_AON_6 -> UART2_RX */
#define DBG_USART_ID                    UART_ID_2
#define DBG_USART_HWD                   hwp_uart_2
#define DBG_USART_TX_PIN                GPIO_AON_5
#define DBG_USART_RX_PIN                GPIO_AON_6
#define DBG_USART_TX_AF                 GPIO_AON5_AF2_UART2_TXD
#define DBG_USART_RX_AF                 GPIO_AON6_AF2_UART2_RXD
#define DBG_DMA_TX_CHAN                 LL_DMA_CHANNEL_2
#define DBG_DMA_HANDSHAKE_TX            DMA_HANDSHAKE_IF_UART2_TX
/******************************************************************************/

static dma_handle_t s_hdmax_ctx;
static dma_handle_t s_hdmax_dtx;
static uart_handle_t s_huartcom;
static uart_handle_t s_huartdbg;

static uint8_t ctx_as_txpin = 1;
static uint8_t dtx_as_txpin = 1;
static char dtx_buff[2048] = {0};
static uint32_t cprev_baudrate = 0;
static uint32_t dprev_baudrate = 0;
static uint8_t drx_buff[RX_BUFF_BYTES];
static uint8_t crx_buff[RX_BUFF_BYTES];
static uint8_t dusart_init_finished = 0;
static uint8_t cusart_init_finished = 0;
static volatile uint32_t crecv_bytes = 0;
static volatile uint32_t drecv_bytes = 0;
static log_level_t g_log_level = LOG_LEVEL_INFO;
static volatile uint32_t crecv_bytes_lask_tick = 0UL;
static usart_recv_callback_t crecv_frame_callback = NULL;
static usart_recv_callback_t drecv_frame_callback = NULL;
static const uint32_t s_baudrate_array[] = {
    1200   /*00*/, 1800   /*01*/, 2400   /*02*/, 4800   /*03*/, 9600   /*04*/, 14400  /*05*/,
    19200  /*06*/, 38400  /*07*/, 57600  /*08*/, 115200 /*09*/, 240400 /*0A*/, 460800 /*0B*/,
    500000 /*0C*/, 576000 /*0D*/, 921600 /*0E*/, 1000000/*0F*/, 1152000/*10*/, 1500000/*11*/,
    1625000/*12*/, 2000000/*13*/, 2500000/*14*/, 3000000/*15*/, 3250000/*16*/, 3500000/*17*/,
    4000000/*18*/, 6000000/*19*/, 6500000/*1A*/
};

/* DMA中断服务函数 */
void DMA_Handler(void)
{
    hal_dma_irq_handler(&s_hdmax_ctx);
    hal_dma_irq_handler(&s_hdmax_dtx);
}

/* 重定向C库printf到串口 */
#if defined(__GNUC__) && !defined(__clang__)
int __io_putchar(int ch)
#else
int fputc(int ch, FILE *f)
#endif
{
#if !defined(CONFIG_ONLY_ONE_USART)
    if ((dtx_as_txpin != 0) && (dusart_init_finished != 0)) {
        uart_send_byte(s_huartdbg.id, (u8)ch);
        while (uart_get_status(s_huartdbg.id, UART_TX_BUF_EMPTY) == 0U);
    }
#else
    if ((ctx_as_txpin != 0) && (cusart_init_finished != 0)) {
        uart_send_byte(s_huartcom.id, (u8)ch);
        while (uart_get_status(s_huartcom.id, UART_TX_BUF_EMPTY) == 0U);
    }
#endif

    return ch;
}

/* DMA时钟初始化 */
static void udsf_dma_clock_init(void)
{
    static uint8_t dma_clk_inited = 0;
    if (dma_clk_inited == 0) {
        dma_clk_inited = 1;
        sys_clk_disable_dma();
        sys_clk_enable_dma();
    }
}

#if !defined(CONFIG_ONLY_ONE_USART)
/* 调试串口接收中断回调 */
static SRAM_SECTION void udsf_dbg_rx_handle(void)
{
    uart_irq_disable(s_huartdbg.id, UART_RX_IDLE_INTR);

    HWP_UART_T *uart_base = DBG_USART_HWD;
    while (uart_base->uart_usr & UART_USR_RFNE_MSK) {
        drx_buff[drecv_bytes++] = uart_base->uart_rbr_dll_thr;
        if (drecv_bytes >= sizeof(drx_buff)) {
            break;
        }
    }

    if (drecv_frame_callback && (drecv_bytes > 1)) {
        drecv_frame_callback(drx_buff, drecv_bytes);
    }

    drecv_bytes = 0;
    uart_irq_enable(s_huartdbg.id, UART_RX_IDLE_INTR);
}
#endif

/* 通信串口接收中断回调 */
static SRAM_SECTION void udsf_com_rx_handle(void)
{
    uart_irq_disable(s_huartcom.id, UART_RX_IDLE_INTR);

    HWP_UART_T *uart_base = COM_USART_HWD;
    while (uart_base->uart_usr & UART_USR_RFNE_MSK) {
        crx_buff[crecv_bytes++] = uart_base->uart_rbr_dll_thr;
        if (crecv_bytes >= sizeof(crx_buff)) {
            break;
        }
    }

    if (crecv_frame_callback && (crecv_bytes > 1)) {
        crecv_frame_callback(crx_buff, crecv_bytes);
    }

    crecv_bytes = 0;
    uart_irq_enable(s_huartcom.id, UART_RX_IDLE_INTR);
}

/* 等待DMA发送完成 */
static void udsf_wait_outdma_done(uart_handle_t *huart)
{
    if (hal_dma_get_state(huart->hdmatx) == HAL_DMA_STATE_BUSY) {
        hal_dma_poll_transfer(huart->hdmatx, 100U);
    }

    while (hal_dma_get_state(huart->hdmatx) != HAL_DMA_STATE_READY) {}
}

/* 开始DMA传输 */
static void udsf_start_outdma(uart_handle_t *huart, uint32_t addr, uint32_t size)
{
    hal_uart_transmit_dma(huart, (const u8 *)addr, (u16)size);
}

/* 转换波特率 */
static uart_baud_rate_t udsf_baudrate(const uint32_t baudrate)
{
    uart_baud_rate_t baud = UART_BAUD_RATE_921600;
    switch (baudrate) {
        case 1200: baud = UART_BAUD_RATE_1200; break;
        case 1800: baud = UART_BAUD_RATE_1800; break;
        case 2400: baud = UART_BAUD_RATE_2400; break;
        case 4800: baud = UART_BAUD_RATE_4800; break;
        case 9600: baud = UART_BAUD_RATE_9600; break;
        case 14400: baud = UART_BAUD_RATE_14400; break;
        case 19200: baud = UART_BAUD_RATE_19200; break;
        case 38400: baud = UART_BAUD_RATE_38400; break;
        case 57600: baud = UART_BAUD_RATE_57600; break;
        case 115200: baud = UART_BAUD_RATE_115200; break;
        case 230400: baud = UART_BAUD_RATE_230400; break;
        case 460800: baud = UART_BAUD_RATE_460800; break;
        case 500000: baud = UART_BAUD_RATE_500000; break;
        case 576000: baud = UART_BAUD_RATE_576000; break;
        case 921600: baud = UART_BAUD_RATE_921600; break;
        case 1000000: baud = UART_BAUD_RATE_1000000; break;
        case 1152000: baud = UART_BAUD_RATE_1152000; break;
        case 1500000: baud = UART_BAUD_RATE_1500000; break;
        case 1625000: baud = UART_BAUD_RATE_1625000; break;
        case 2000000: baud = UART_BAUD_RATE_2000000; break;
        case 2500000: baud = UART_BAUD_RATE_2500000; break;
        case 3000000: baud = UART_BAUD_RATE_3000000; break;
        case 3250000: baud = UART_BAUD_RATE_3250000; break;
        case 3500000: baud = UART_BAUD_RATE_3500000; break;
        case 4000000: baud = UART_BAUD_RATE_4000000; break;
        case 6000000: baud = UART_BAUD_RATE_6000000; break;
        case 6500000: baud = UART_BAUD_RATE_6500000; break;
        default: break;
    }

    return baud;
}

/**
 * 方法名称: bsp_comm_init
 * 功能描述: 通信串口初始化
 * 输入参数: tx_as_tx -- 是否将串口发送引脚初始化为串口发送引脚(0:其他地方可以复用该引脚为其他用途，非0:复用为串口发送功能)
 *           baudrate -- 通讯波特率
 *           callback -- 通信串口接收完成回调(不要在回调中做耗时操作)
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_comm_init(const uint8_t tx_as_tx, const uint32_t baudrate, usart_recv_callback_t callback)
{
    if ((cprev_baudrate == baudrate) && (ctx_as_txpin == tx_as_tx)) {
        return;
    }

    crecv_bytes = 0;
    ctx_as_txpin = tx_as_tx;
    cprev_baudrate = baudrate;
    crecv_frame_callback = callback;
    memset(crx_buff, 0x00, sizeof(crx_buff));

    /* GPIO初始化 */
    gpio_cfg_t gpioCfg = {0U};
    gpioCfg.mode = GPIO_MODE_AF;
    gpioCfg.pull = GPIO_PULL_UP;
    if (ctx_as_txpin != 0) {
        gpioCfg.af = COM_USART_TX_AF;
        gpio_init(COM_USART_TX_PIN, &gpioCfg);
    }
    gpioCfg.af = COM_USART_RX_AF;
    gpio_init(COM_USART_RX_PIN, &gpioCfg);

    /* 串口初始化 */
    s_huartcom.id                         = COM_USART_ID;
    s_huartcom.cfg.baud_rate              = udsf_baudrate(baudrate);
    s_huartcom.cfg.data_width             = UART_DATA_WIDTH_8BIT;
    s_huartcom.cfg.stop_bits              = UART_STOP_BITS_1;
    s_huartcom.cfg.parity                 = UART_PARITY_DISABLE;
    s_huartcom.cfg.dma_mode               = 1;
    s_huartcom.cfg.irq_enable             = 1U;
    s_huartcom.cfg.fifo_cfg.fifo_en       = 1U;
    s_huartcom.cfg.fifo_cfg.rx_fifo_level = /*UART_RX_FIFO_QUARTER_FULL*//*UART_RX_FIFO_HALF_FULL*/UART_RX_FIFO_FULL_2;
    hal_uart_init(COM_USART_ID, &(s_huartcom.cfg));

    if (ctx_as_txpin != 0) {
        __HAL_LINKDMA(&s_huartcom, hdmatx, s_hdmax_ctx);

        /* 发送DMA初始化 */
        hal_dma_init_struct_init(&s_hdmax_ctx.init);
        s_hdmax_ctx.instance                            = DMA1;
        s_hdmax_ctx.init.channel                        = COM_DMA_TX_CHAN;
        s_hdmax_ctx.init.transfer_type                  = DMA_TRANSFER_TYPE_ROW1;
        s_hdmax_ctx.init.config.channel_priority        = DMA_CHAN_PRIORITY_0;
        s_hdmax_ctx.init.control.int_en                 = 0;
        s_hdmax_ctx.init.control.tt_fc                  = DMA_TT_M2P_FC_DMA;
        s_hdmax_ctx.init.control.src_tr_width           = DMA_TR_WIDTH_8_BITS;
        s_hdmax_ctx.init.control.dst_tr_width           = DMA_TR_WIDTH_8_BITS;
        s_hdmax_ctx.init.control.src_addr_inc           = DMA_ADDR_INCREMENT;
        s_hdmax_ctx.init.control.dst_addr_inc           = DMA_ADDR_NO_CHANGE;
        s_hdmax_ctx.init.control.src_burst_size         = DMA_BURST_SIZE_1_ITEMS;
        s_hdmax_ctx.init.control.dst_burst_size         = DMA_BURST_SIZE_1_ITEMS;
        s_hdmax_ctx.init.config.dst_handshake_type      = DMA_HANDSHAKE_TYPE_HARDWARE;
        s_hdmax_ctx.init.config.dst_handshake_interface = COM_DMA_HANDSHAKE_TX;

        udsf_dma_clock_init();
        hal_dma_init(&s_hdmax_ctx);
    }

    if (callback != NULL) {
        /* 设置空闲中断 */
        uart_set_hdl(COM_USART_ID, UART_RX_INTR, udsf_com_rx_handle);
        uart_set_hdl(COM_USART_ID, UART_RX_IDLE_INTR, udsf_com_rx_handle);
        uart_irq_enable(COM_USART_ID, UART_RX_IDLE_INTR);
    }

    cusart_init_finished = 1;
}

/**
 * 方法名称: bsp_debug_init
 * 功能描述: 调试串口初始化
 * 输入参数: tx_as_tx     -- 是否将串口发送引脚初始化为串口发送引脚(0:其他地方可以复用该引脚为其他用途，非0:复用为串口发送功能)
 *           baudrate     -- 通讯波特率
 *           callback     -- 调试串口接收完成回调(不要在回调中做耗时操作)
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_debug_init(const uint8_t tx_as_tx, const uint32_t baudrate, usart_recv_callback_t callback)
{
#if !defined(CONFIG_ONLY_ONE_USART)
    if ((dprev_baudrate == baudrate) && (dtx_as_txpin == tx_as_tx)) {
        return;
    }

    drecv_bytes = 0;
    dtx_as_txpin = tx_as_tx;
    dprev_baudrate = baudrate;
    drecv_frame_callback = callback;
    memset(drx_buff, 0x00, sizeof(drx_buff));

    /* GPIO初始化 */
    gpio_cfg_t gpioCfg = {0U};
    gpioCfg.mode = GPIO_MODE_AF;
    gpioCfg.pull = GPIO_PULL_UP;
    if (dtx_as_txpin != 0) {
        gpioCfg.af = DBG_USART_TX_AF;
        gpio_init(DBG_USART_TX_PIN, &gpioCfg);
    }
    gpioCfg.af = DBG_USART_RX_AF;
    gpio_init(DBG_USART_RX_PIN, &gpioCfg);

    /* 串口初始化 */
    s_huartdbg.id                         = DBG_USART_ID;
    s_huartdbg.cfg.baud_rate              = udsf_baudrate(baudrate);
    s_huartdbg.cfg.data_width             = UART_DATA_WIDTH_8BIT;
    s_huartdbg.cfg.stop_bits              = UART_STOP_BITS_1;
    s_huartdbg.cfg.parity                 = UART_PARITY_DISABLE;
    s_huartdbg.cfg.irq_enable             = 1U;
    s_huartdbg.cfg.fifo_cfg.fifo_en       = 1U;
    s_huartdbg.cfg.fifo_cfg.rx_fifo_level = /*UART_RX_FIFO_QUARTER_FULL*//*UART_RX_FIFO_HALF_FULL*/UART_RX_FIFO_FULL_2;

#if !defined(CONFIG_DBG_USING_DMA)
    hal_uart_init(DBG_USART_ID, &(s_huartdbg.cfg));
#else
    if (dtx_as_txpin != 0) {
        s_huartdbg.cfg.dma_mode           = 1;
    }
    hal_uart_init(DBG_USART_ID, &(s_huartdbg.cfg));

    if (dtx_as_txpin != 0) {
        __HAL_LINKDMA(&s_huartdbg, hdmatx, s_hdmax_dtx);

        /* 发送DMA初始化 */
        hal_dma_init_struct_init(&s_hdmax_dtx.init);
        s_hdmax_dtx.instance                            = DMA1;
        s_hdmax_dtx.init.channel                        = DBG_DMA_TX_CHAN;
        s_hdmax_dtx.init.transfer_type                  = DMA_TRANSFER_TYPE_ROW1;
        s_hdmax_dtx.init.config.channel_priority        = DMA_CHAN_PRIORITY_0;
        s_hdmax_dtx.init.control.int_en                 = 0;
        s_hdmax_dtx.init.control.tt_fc                  = DMA_TT_M2P_FC_DMA;
        s_hdmax_dtx.init.control.src_tr_width           = DMA_TR_WIDTH_8_BITS;
        s_hdmax_dtx.init.control.dst_tr_width           = DMA_TR_WIDTH_8_BITS;
        s_hdmax_dtx.init.control.src_addr_inc           = DMA_ADDR_INCREMENT;
        s_hdmax_dtx.init.control.dst_addr_inc           = DMA_ADDR_NO_CHANGE;
        s_hdmax_dtx.init.control.src_burst_size         = DMA_BURST_SIZE_1_ITEMS;
        s_hdmax_dtx.init.control.dst_burst_size         = DMA_BURST_SIZE_1_ITEMS;
        s_hdmax_dtx.init.config.dst_handshake_type      = DMA_HANDSHAKE_TYPE_HARDWARE;
        s_hdmax_dtx.init.config.dst_handshake_interface = DBG_DMA_HANDSHAKE_TX;

        udsf_dma_clock_init();
        hal_dma_init(&s_hdmax_dtx);
    }
#endif

    if (callback != NULL) {
        /* 设置空闲中断 */
        uart_set_hdl(DBG_USART_ID, UART_RX_INTR, udsf_dbg_rx_handle);
        uart_set_hdl(DBG_USART_ID, UART_RX_IDLE_INTR, udsf_dbg_rx_handle);
        uart_irq_enable(DBG_USART_ID, UART_RX_IDLE_INTR);
    }

    dusart_init_finished = 1;
#endif
}

/**
 * 函数名称: bsp_comm_frame
 * 功能描述: 通信USART模块发送数据帧
 * 输入参数: frame -- 数据帧缓冲区指针
 *           bytes -- 数据帧字节数
 * 输出参数: 无
 * 返回说明: 成功返回发送字节数，否则返回0
 * 其他说明: 无
 */
int bsp_comm_frame(const void *frame, const uint32_t bytes)
{
    if ((frame == NULL) || (bytes < 1) || (cusart_init_finished == 0) || (ctx_as_txpin == 0)) {
        return 0;
    }

    uint32_t send_bytes = bytes;
    uint32_t frame_addr = (uint32_t)frame;

    if (send_bytes > 4095) {
        uint32_t dmod = send_bytes % 2048;
        uint32_t j = 0, d2048 = send_bytes / 2048;

        while (d2048--) {
            udsf_wait_outdma_done(&s_huartcom);
            udsf_start_outdma(&s_huartcom, frame_addr + j, 2048);
            j += 2048;
        }

        if (dmod != 0) {
            udsf_wait_outdma_done(&s_huartcom);
            udsf_start_outdma(&s_huartcom, frame_addr + j, dmod);
        }
    } else {
        udsf_wait_outdma_done(&s_huartcom);
        udsf_start_outdma(&s_huartcom, frame_addr, send_bytes);
    }
    udsf_wait_outdma_done(&s_huartcom);

    return send_bytes;
}

/**
 * 函数名称: bsp_debug_frame
 * 功能描述: 调试USART模块发送数据帧
 * 输入参数: frame -- 数据帧缓冲区指针
 *           bytes -- 数据帧字节数
 * 输出参数: 无
 * 返回说明: 成功返回发送字节数，否则返回0
 * 其他说明: 无
 */
int bsp_debug_frame(const void *frame, const uint32_t bytes)
{
#if !defined(CONFIG_ONLY_ONE_USART)
    if ((frame == NULL) || (bytes < 1) || (dusart_init_finished == 0) || (dtx_as_txpin == 0)) {
        return 0;
    }

#if !defined(CONFIG_DBG_USING_DMA)
    uart_send_bs(s_huartdbg.id, frame, bytes);
    return bytes;
#else
    uint32_t send_bytes = bytes;
    uint32_t frame_addr = (uint32_t)frame;

    if (send_bytes > 4095) {
        uint32_t dmod = send_bytes % 2048;
        uint32_t j = 0, d2048 = send_bytes / 2048;

        while (d2048--) {
            udsf_wait_outdma_done(&s_huartdbg);
            udsf_start_outdma(&s_huartdbg, frame_addr + j, 2048);
            j += 2048;
        }

        if (dmod != 0) {
            udsf_wait_outdma_done(&s_huartdbg);
            udsf_start_outdma(&s_huartdbg, frame_addr + j, dmod);
        }
    } else {
        udsf_wait_outdma_done(&s_huartdbg);
        udsf_start_outdma(&s_huartdbg, frame_addr, send_bytes);
    }
    udsf_wait_outdma_done(&s_huartdbg);

    return send_bytes;
#endif
#else
    return bsp_comm_frame(frame, bytes);
#endif
}

/**
 * 方法名称: bsp_log_set_level
 * 功能描述: 设置日志级别
 * 输入参数: level -- 日志级别
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void bsp_log_set_level(log_level_t level)
{
    g_log_level = level;
}

/**
 * 方法名称: bsp_log_raw
 * 功能描述: 日志输出原始函数
 * 输入参数: level  -- 日志级别
 *           format -- 格式化字符串
 *           ...    -- 参数列表
 * 输出参数: 无
 * 返回说明: 成功返回发送字节数，失败返回0
 * 其他说明: 无
 */
int bsp_log_raw(log_level_t level, const char *format, ...)
{
#if !defined(CONFIG_ONLY_ONE_USART)
    if ((level > g_log_level) || (dusart_init_finished == 0) || (dtx_as_txpin == 0)) {
#else
    if ((level > g_log_level) || (cusart_init_finished == 0) || (ctx_as_txpin == 0)) {
#endif
        return 0;
    }

    memset(dtx_buff, 0x00, sizeof(dtx_buff));

    /* 添加日志内容 */
    va_list args;
    va_start(args, format);
    int offset = vsprintf(dtx_buff, format, args);
    va_end(args);

    return printf("%s", dtx_buff);
    // return bsp_debug_frame(dtx_buff, offset);
}

/**
 * 方法名称: log_outout
 * 功能描述: 日志输出核心函数
 * 输入参数: level  -- 日志级别
 *           file   -- 文件名
 *           line   -- 行号
 *           format -- 格式化字符串
 *           ...    -- 参数列表
 * 输出参数: 无
 * 返回说明: 成功返回发送字节数，失败返回0
 * 其他说明: 无
 */
int bsp_log_outout(log_level_t level, const char *file, const int line, const char *format, ...)
{
#if !defined(CONFIG_ONLY_ONE_USART)
    if ((level > g_log_level) || (dusart_init_finished == 0) || (dtx_as_txpin == 0)) {
#else
    if ((level > g_log_level) || (cusart_init_finished == 0) || (ctx_as_txpin == 0)) {
#endif
        return 0;
    }

    int offset = 0;
    char *level_str = "";
    memset(dtx_buff, 0x00, sizeof(dtx_buff));

    /* 根据日志等级设置前缀 */
    switch (level) {
        case LOG_LEVEL_ERROR:
            level_str = "[E]";
            break;
        case LOG_LEVEL_WARNING:
            level_str = "[W]";
            break;
        case LOG_LEVEL_INFO:
            level_str = "[I]";
            break;
        case LOG_LEVEL_DEBUG:
            level_str = "[D]";
            break;
        case LOG_LEVEL_VERBOSE:
            level_str = "[V]";
            break;
        default:
            break;
    }

    /* 添加日志等级、文件名和行号 */
    if ((file != NULL) && (line != 0)) {
        offset += sprintf(dtx_buff + offset, "%s[%s:%d] ", level_str, file, line);
    } else if ((file != NULL) && (line == 0)) {
        offset += sprintf(dtx_buff + offset, "%s[%s] ", level_str, file);
    } else if ((file == NULL) && (line != 0)) {
        offset += sprintf(dtx_buff + offset, "%s[%d] ", level_str, line);
    } else {
        if (strlen(level_str) > 0) {
            offset += sprintf(dtx_buff + offset, "%s ", level_str);
        }
    }

    /* 添加日志内容 */
    va_list args;
    va_start(args, format);
    offset += vsprintf(dtx_buff + offset, format, args);
    va_end(args);

    /* 添加换行符 */
    offset += sprintf(dtx_buff + offset, "\r\n");

    return printf("%s", dtx_buff);
    // return bsp_debug_frame(dtx_buff, offset);
}

/**
 * 函数名称: bsp_check_usart_baudrate
 * 功能描述: 检查波特率是否合法
 * 输入参数: num -- 波特率枚举号
 * 输出参数: 无
 * 返回说明: 成功返回true，否则返回false
 * 其他说明: 无
 */
bool bsp_check_usart_baudrate(const uint8_t num)
{
    if (num >= (sizeof(s_baudrate_array) / sizeof(s_baudrate_array[0]))) {
        return false;
    }

    return true;
}

/**
 * 函数名称: bsp_usart_baudrate
 * 功能描述: 根据枚举号获取通信波特率
 * 输入参数: num -- 波特率枚举号
 * 输出参数: 无
 * 返回说明: 获取枚举号对应的通信波特率
 * 其他说明: 无
 */
const uint32_t bsp_usart_baudrate(const uint8_t num)
{
    if (num >= (sizeof(s_baudrate_array) / sizeof(s_baudrate_array[0]))) {
        return 115200U;
    }

    return s_baudrate_array[num];
}

/**
 * 函数名称: bsp_usart_enum
 * 功能描述: 根据通信波特率获取枚举号
 * 输入参数: baudrate -- 通信波特率
 * 输出参数: 无
 * 返回说明: 根据通信波特率获取枚举号
 * 其他说明: 无
 */
const uint8_t bsp_usart_enum(const uint32_t baudrate)
{
    for (size_t i = 0; i < (sizeof(s_baudrate_array) / sizeof(s_baudrate_array[0])); i++) {
        if (baudrate == s_baudrate_array[i]) {
            return i;
        }
    }

    return 0x09/*115200U*/;
}
