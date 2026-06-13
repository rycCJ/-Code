#include "app_config.h"
#include "data_queue.h"
#include "app_gesture.h"

#if defined(APP_CASE_GESTURE)
#include "gesture_hook.c"

#define APP_VERSION_MAJOR       1                               /* 主版本号 */
#define APP_VERSION_MINOR       0                               /* 次版本号 */
#define APP_VERSION_PATCH       1                               /* 补丁版本 */
#define APP_VERSION_RELEASE     "-dev"                          /* 如果是生产版本，则为空串 ""；开发版本则为 "-dev" */

/* 用户参数 */
typedef struct {
    uint8_t dbg_baud;                                           /* 调试日志波特率枚举编号 */
    uint8_t log_level;                                          /* 日志级别 */
    uint8_t comm_baud;                                          /* 通信串口波特率枚举编号 */
    uint8_t dutx_astxpin;                                       /* 调试串口发送引脚是否继续作为调试串口发送(0: 复用为普通GPIO，此时不能初始化为调试串口发送) */

    uint8_t gesture_range;                                      /* 手势识别距离(cm) */
    uint8_t briscr_rnglo;                                       /* 亮屏最大距离低字节 */
    uint8_t briscr_rnghi;                                       /* 亮屏最大距离高字节 */
    uint8_t reserved;
} __attribute__((aligned(4))) user_param_t;
#define UPARAM_STRUCT_SIZE      sizeof(user_param_t)

static user_param_t sUserParam;
static DataFrameQueueType sDatQueueHnd;                         /* 数据队列句柄 */
static volatile uint16_t sTimCount = 0;                         /* 定时计数器 */

/**
 * 函数名称: udsf_app_version
 * 功能描述: 获取APP版本信息
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: APP版本信息
 * 其他说明: 无
 */
static const char *udsf_app_version(void)
{
    return "gesture(fix) v" 
        STRINGIFY_EXPAND(APP_VERSION_MAJOR) "."
        STRINGIFY_EXPAND(APP_VERSION_MINOR) "."
        STRINGIFY_EXPAND(APP_VERSION_PATCH)
        APP_VERSION_RELEASE ", "
        __DATE__ " " __TIME__ "\r\n";
}

/**
 * 函数名称: udsf_uparam_init
 * 功能描述: 用户参数初始化
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
static void udsf_uparam_init(void)
{
    uint16_t bright_screen_range = 100;
    sUserParam.dbg_baud      = bsp_usart_enum(CONFIG_DBG_BAUDRATE);   /* 调试日志波特率枚举编号 */
    sUserParam.comm_baud     = bsp_usart_enum(CONFIG_COM_BAUDRATE);   /* 通讯串口波特率枚举编号 */
    sUserParam.log_level     = LOG_LEVEL_INFO/*LOG_LEVEL_WARNING*/;   /* 调试日志级别 */
    sUserParam.dutx_astxpin  = 1;                                     /* 调试串口发送引脚复用状态 */
    sUserParam.gesture_range = 15;                                    /* 手势识别最大识别距离(cm) */
    sUserParam.briscr_rnglo  = bright_screen_range & 0xFF;            /* 亮屏最大距离低字节 */
    sUserParam.briscr_rnghi  = (bright_screen_range >> 8) & 0xFF;     /* 亮屏最大距离高字节 */

    /* 读取用户参数 */
    bsp_uparam_read((void *)&sUserParam, UPARAM_STRUCT_SIZE);
}

/**
 * 函数名称: udsf_comm_frame_hook
 * 功能描述: 串口接收回调(不要做耗时操作)
 * 输入参数: frame -- 接收数据缓存指针
 *           bytes -- 接收数据字节数
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
static void udsf_comm_frame_hook(const uint8_t *frame, const uint32_t bytes)
{
    if ((frame != NULL) && (bytes > 0) && (bytes <= CONFIG_USART_RECV_MAX)) {
        data_queue_enqueue(&sDatQueueHnd, frame, bytes);
    }
}

/**
 * 函数名称: udsf_comm_frame_parse
 * 功能描述: 通讯串口接收回调处理
 * 输入参数: frame -- 接收数据缓存指针
 *           bytes -- 接收数据字节数
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
static void udsf_comm_frame_parse(const uint8_t *frame, const uint32_t bytes)
{
    /* 合理行判断 */
    if ((frame == NULL) || (bytes < 1)) {
        return;
    }

    /* 先调用这个，看是否是雷达系统参数。如果不是，再接下来处理 */
    if (radar_sysparam_parse(frame, bytes) != 0) {
        /* 其他协议处理 */
        if (bytes >= IFPROTO_PACKED_SIZE) {
            int ret = -1;
            uint8_t state = 0x01;

            if ((frame[0] == 0xBB) && (frame[1] == 0x55) && (frame[2] == 0xAA) && (frame[3] == 0x55)/* && (frame[5] == 0x00) && (frame[6] == 0x01)*/) {
                uint8_t comm_cmd = frame[4];
                uint32_t domain_bytes = (frame[11] << 24) | (frame[10] << 16) | (frame[9] << 8) | frame[8];

                if (bytes == IFPROTO_PACKED_SIZE) {
                    if ((frame[bytes - 4] == 0xDD) && (frame[bytes - 3] == 0x55) && (frame[bytes - 2] == 0xCC) && (frame[bytes - 1] == 0x55)) {
                        if (comm_cmd == CMD_VERSION_RS) {                       /* 应用程序版本号 */
                            const char *appv = udsf_app_version();
                            husart()->send_ifsframe(CMD_VERSION_RS, (const uint8_t *)appv, strlen(appv));
                        } else if (comm_cmd == CMD_PARAM_RS) {                  /* 查询用户参数 */
                            husart()->send_ifsframe(CMD_PARAM_RS, (const uint8_t *)&sUserParam, UPARAM_STRUCT_SIZE);
                        }
                    }
                } else if (bytes == (IFPROTO_PACKED_SIZE + 1)) {
                    if ((frame[bytes - 4] == 0xDD) && (frame[bytes - 3] == 0x55) && (frame[bytes - 2] == 0xCC) && (frame[bytes - 1] == 0x55)) {
                        uint8_t value = frame[12];

                        if (comm_cmd == CMD_UTX_AS_TXPIN) {                     /* 设置调试串口发送引脚为调试串口发送引脚或复用为普通GPIO */
                            uint8_t bak_state = sUserParam.dutx_astxpin;

                            sUserParam.dutx_astxpin = value != 0 ? 1 : 0;
                            ret = bsp_uparam_write((const void *)&sUserParam, UPARAM_STRUCT_SIZE);
                            if (ret == 0) {
                                state = 0x00;
                            } else {
                                sUserParam.dutx_astxpin = bak_state;
                            }

                            husart()->send_ifsframe(CMD_UTX_AS_TXPIN, &state, 1);
                            if (state == 0x00) {
                                bsp_reboot(1000);
                            }
                        } else if (comm_cmd == CMD_DBG_LEVEL_RS) {              /* 设置调试串口日志级别 */
                            uint8_t bak_level = sUserParam.log_level;

                            sUserParam.log_level = value;
                            ret = bsp_uparam_write((const void *)&sUserParam, UPARAM_STRUCT_SIZE);
                            if (ret == 0) {
                                state = 0x00;
                                bsp_log_set_level(value);
                            } else {
                                sUserParam.log_level = bak_level;
                            }

                            husart()->send_ifsframe(CMD_DBG_LEVEL_RS, &state, 1);
                        } else if (comm_cmd == CMD_COMM_BAUD_RS) {              /* 设置通信串口波特率 */
                            uint8_t bak_baud = sUserParam.comm_baud;

                            if (bsp_check_usart_baudrate(value)) {
                                sUserParam.comm_baud = value;
                                ret = bsp_uparam_write((const void *)&sUserParam, UPARAM_STRUCT_SIZE);
                                if (ret == 0) {
                                    state = 0x00;
                                } else {
                                    sUserParam.comm_baud = bak_baud;
                                }
                            }

                            husart()->send_ifsframe(CMD_COMM_BAUD_RS, &state, 1);
                            if (state == 0x00) {
                                bsp_reboot(1000);
                            }
                        } else if (comm_cmd == CMD_DBG_BAUD_RS) {              /* 设置调试串口波特率 */
                            uint8_t bak_baud = sUserParam.dbg_baud;

                            if (bsp_check_usart_baudrate(value)) {
                                sUserParam.dbg_baud = value;
                                ret = bsp_uparam_write((const void *)&sUserParam, UPARAM_STRUCT_SIZE);
                                if (ret == 0) {
                                    state = 0x00;
                                } else {
                                    sUserParam.dbg_baud = bak_baud;
                                }
                            }

                            husart()->send_ifsframe(CMD_DBG_BAUD_RS, &state, 1);
                            if (state == 0x00) {
                                bsp_reboot(1000);
                            }
                        } else if (comm_cmd == CMD_GESTURE_RANGE_RS) {          /* 手势识别距离 */
                            uint8_t bak_range = sUserParam.gesture_range;

                            sUserParam.gesture_range = value;
                            ret = bsp_uparam_write((const void *)&sUserParam, UPARAM_STRUCT_SIZE);
                            if (ret == 0) {
                                state = 0x00;
                                radar_setup_thres()->gesture_range_cm = value;
                            } else {
                                sUserParam.gesture_range = bak_range;
                            }

                            husart()->send_ifsframe(CMD_GESTURE_RANGE_RS, &state, 1);
                        }
                    }
                } else if (bytes == (IFPROTO_PACKED_SIZE + 2)) {
                    if ((frame[bytes - 4] == 0xDD) && (frame[bytes - 3] == 0x55) && (frame[bytes - 2] == 0xCC) && (frame[bytes - 1] == 0x55)) {
                        uint8_t value1 = frame[12], value2 = frame[13];

                        if (comm_cmd == CMD_BRI_SCR_RS) {                       /* 亮屏最远距离 */
                            uint8_t bak_rangelo = sUserParam.briscr_rnglo;
                            uint8_t bak_rangehi = sUserParam.briscr_rnghi;

                            sUserParam.briscr_rnglo = value1;
                            sUserParam.briscr_rnghi = value2;
                            ret = bsp_uparam_write((const void *)&sUserParam, UPARAM_STRUCT_SIZE);
                            if (ret == 0) {
                                state = 0x00;
                                radar_setup_thres()->bright_screen_range_cm = (value2 << 8) | value1;
                            } else {
                                sUserParam.briscr_rnglo = bak_rangelo;
                                sUserParam.briscr_rnghi = bak_rangehi;
                            }

                            husart()->send_ifsframe(CMD_BRI_SCR_RS, &state, 1);
                        }
                    }
                }
            } else {
                /* 1.不合理，则收啥回啥 */
                husart()->send_frame(frame, bytes);
            }
        } else {
            /* 2.不合理，则收啥回啥 */
            husart()->send_frame(frame, bytes);
        }
    }
}

/**
 * 函数名称: udsf_timer_period_callback
 * 功能描述: 定时器周期回调
 * 输入参数: tid -- 定时器编号
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
static SRAM_SECTION void udsf_timer_period_callback(timer_id_t tid)
{
    if (tid == BSP_TIM3) {
        if (++sTimCount >= 1) {
            sTimCount = 0;
            if (sUserParam.dutx_astxpin == 0) {
                bsp_gpio_toggle(BSP_UTX2);
            }
        }
    }
}

/**
 * 函数名称: udsf_app_algo_probe
 * 功能描述: 应用算法注册
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
static void udsf_app_algo_probe(void)
{
    /* 数据队列初始化 */
    data_queue_init(&sDatQueueHnd);

    radar_setup_thres()->gesture_range_cm = sUserParam.gesture_range;
    radar_setup_thres()->bright_screen_range_cm = (sUserParam.briscr_rnghi << 8) | sUserParam.briscr_rnglo;

    /* 雷达算法注册 */
    radar_algorithm_probe();
}

/**
 * 函数名称: udsf_app_algo_manager
 * 功能描述: 应用算法管理
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
static void udsf_app_algo_manager(void)
{
    /* 雷达算法管理 */
    radar_algorithm_manager();
}

/**
 * 函数名称: app_gesture_entry
 * 功能描述: 应用业务管理(接管大循环)
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 成功返回0，失败返回-1
 * 其他说明: 无
 */
int app_gesture_entry(void)
{
    /* 用户参数初始化 */
    udsf_uparam_init();

    /* 调试串口初始化 */
    bsp_debug_init(sUserParam.dutx_astxpin, bsp_usart_baudrate(sUserParam.dbg_baud), NULL);
    if (sUserParam.dutx_astxpin == 0) {
        sTimCount = 0;
        bsp_gpio_init(BSP_UTX2);
    }

    /* 设置日志级别 */
    bsp_printf("%s @ %s", bsp_cpu_serial(), udsf_app_version());
    bsp_log_set_level(sUserParam.log_level);

    /* 通信串口初始化 */
    bsp_comm_init(1, bsp_usart_baudrate(sUserParam.comm_baud), udsf_comm_frame_hook);

    /* 应用算法注册 */
    udsf_app_algo_probe();

    /* 定时器初始化 */
    bsp_timer_init(BSP_TIM3, 1000, udsf_timer_period_callback);
    bsp_timer_start(BSP_TIM3);

    #if defined(CONFIG_WATCHDOG_TIMEOUT) && (CONFIG_WATCHDOG_TIMEOUT != 0)
    /* 看门狗初始化 */
    bsp_watchdog_init(CONFIG_WATCHDOG_TIMEOUT);
    #endif

    for (;;) {
        /* 看门狗喂狗 */
        bsp_watchdog_feed();

        /* 应用算法管理 */
        udsf_app_algo_manager();

        /* 检查串口接收信息 */
        uint32_t com_rbytes = 0;
        uint8_t com_rbuff[CONFIG_USART_RECV_MAX];
        if (data_queue_dequeue(&sDatQueueHnd, com_rbuff, &com_rbytes)) {
            /* 交给具体应用业务进行处理 */
            udsf_comm_frame_parse(com_rbuff, com_rbytes);
        }
    }

    return 0;
}
#endif
