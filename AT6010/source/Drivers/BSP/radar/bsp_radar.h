#ifndef BSP_RADAR_INCLUDE
#define BSP_RADAR_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "main.h"
#include "cfg_radar_profile.h"

/* 数据类型 */
#define DTYPE_ALGO              (0)         /* 算法逻辑 */
#define DTYPE_RDATA             (1)         /* RAW-ADC */
#define DTYPE_1DFFT             (2)         /* RANGE-FFT */
#define DTYPE_2DFFT             (3)         /* DOPPLER-FFT */

/* 采数输出协议 */
#define CAPTURE_PROTO_IF        (0)         /* 丰海协议 */
#define CAPTURE_PROTO_AT        (1)         /* 隔空协议 */

/* 功耗控制方式 */
#define LPW_CTRL_NORMAL         (0)         /* 不控制功耗 */
#define LPW_CTRL_FRAMEI         (1)         /* 帧间低功耗 */
#define LPW_CTRL_CHIRPI         (2)         /* chirp间低功耗 */

/* 雷达系统参数 */
typedef struct {
    uint8_t  tx_gain;                       /* 发射增益 */
    uint8_t  lpf_gain_cfreq;                /* 低通滤波器。[7:4]表示增益，[3:0]表示截止频率 */
    uint8_t  hpf1_gain_cfreq;               /* 高通滤波器1。[7:4]表示增益，[3:0]表示截止频率 */
    uint8_t  hpf2_gain_cfreq;               /* 高通滤波器2。[7:4]表示增益，[3:0]表示截止频率 */
    uint8_t  rshift_value;                  /* 1DFFT右移位数 */
    uint8_t  vshift_value;                  /* 2DFFT右移位数 */
    uint8_t  fft_rmdc;                      /* FFT前是否去直流 */
    uint8_t  cap_actype;                    /* 采集数据(高4位表示输出协议，低4位表述采集数据类型) */

    uint8_t  sample_delay;                  /* 采样延时 */
    uint8_t  filter_delay;                  /* 过滤延时 */
    uint16_t next_chrip_sta;                /* 下一个chirp起始偏移 */

    uint16_t first_chrip_end;               /* 首个chirp结束偏移 */
    uint16_t frame_gap_offset;              /* 帧空闲偏移 */

    uint8_t  lpw_ctrl;                      /* 低功耗控制方式(0:正常模式，1:间低功耗，2:chirp间低功耗) */
    uint8_t  radar_power_ctrl;              /* 雷达射频相关电源控制(0:关闭，1:开启) */
    uint8_t  mti_state;                     /* 静态杂波滤除(0:不滤除静态杂波，1:滤除静态杂波) */
    uint8_t  coherent_frms;                 /* 相干累积帧数[0, 4] */

    uint8_t  freq_point;                    /* 定频频点(255:关闭定频) */
    uint8_t  reserved[3];
} __attribute__((aligned(4))) radar_sysparam_t;
#define RADAR_SYSPARAM_SIZE                 sizeof(radar_sysparam_t)

/* 雷达注册参数 */
typedef struct {
    uint8_t  uctl;                          /* 是否由用户控制下一流程(ADC->FF1DF->FFT2D) */
    uint8_t  atype;                         /* 算法数据做起类型(DTYPE_RDATA、DTYPE_1DFFT、DTYPE_2DFFT) */
    uint16_t *fft1d_win;                    /* FFT1D窗数据地址(不使用则设置NULL) */
    uint16_t *fft2d_win;                    /* FFT2D窗数据地址(不使用则设置NULL) */
    uint16_t fft1d_winsiz;                  /* FFT1D窗数据个数(与采样点数相同) */
    uint16_t fft2d_winsiz;                  /* FFT2D窗数据个数(与chirp数相同) */
} radar_probe_param_t;

/* 雷达注册帧信息 */
typedef struct {
    uint8_t          uctl;                  /* 是否由用户控制下一流程(ADC->FF1DF->FFT2D) */
    uint8_t          atype;                 /* 算法数据做起类型(DTYPE_RDATA、DTYPE_1DFFT、DTYPE_2DFFT) */
    uint8_t          ctype;                 /* 采数类型 */
    uint8_t          proto;                 /* 传输协议 */
    uint8_t          rxants;                /* 接收天线数 */
    uint8_t          lpwctl;                /* 功耗控制方式 */
    uint16_t         chirps;                /* chirp数 */
    uint16_t         points;                /* 点数/range bin数 */
    uint32_t         bandwidth;             /* 带宽(MHz) */
    uint32_t         bytes_if;              /* 原始数据字节数 */
    uint32_t         bytes_1d;              /* FFT1D数据字节数 */
    uint32_t         bytes_2d;              /* FFT2D数据字节数 */
    void             *adc_obuff;            /* 原始数据输出缓存 */
    void             *fft1d_obuff;          /* FFT1D数据输出缓存 */
    void             *fft2d_obuff;          /* FFT2D数据输出缓存 */
    void             *radar_frame;          /* 雷达数据帧缓存 */
    radar_sysparam_t *syspara;              /* 雷达系统参数 */
} radar_probe_info_t;

/* ADC与FFT输出数据类型 */
typedef int16_t radar_ifadc_type_t[CONFIG_RAMP_CHIRPS][CONFIG_RAMP_POINTS][CONFIG_RAMP_RXNUM];
typedef int16_t radar_fftxd_type_t[CONFIG_RAMP_RXNUM][CONFIG_RAMP_RNGBIN][CONFIG_RAMP_CHIRPS][2];   /* [0]:虚部，[1]:实部 */

/**
 * 功能描述: 雷达各阶段数据帧回调方法
 * 输入参数: ctype -- 当前采集数据类型(DTYPE_ALGO、DTYPE_RDATA、DTYPE_1DFFT、DTYPE_2DFFT)
 *           dtype -- 当前数据帧类型(DTYPE_RDATA、DTYPE_1DFFT、DTYPE_2DFFT)
 *           buff  -- 当前数据帧数据缓存地址(radar_ifadc_type_t、radar_fft_type_t)
 *           bytes -- 当前数据帧字节数
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
typedef void (*radar_frame_callback_t)(const uint8_t ctype, const uint8_t dtype, void *buff, const uint32_t bytes);

/**
 * 函数名称: radar_power_open
 * 功能描述: 开启雷达射频电源
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void radar_power_open(void);

/**
 * 函数名称: radar_power_close
 * 功能描述: 关闭雷达射频电源
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void radar_power_close(void);

/**
 * 函数名称: radar_frame_trigger
 * 功能描述: 雷达帧触发
 * 输入参数: next_dtype -- 下一步的动作(DTYPE_1DFFT/DTYPE_2DFFT)
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void radar_frame_trigger(const uint8_t next_dtype);

/**
 * 函数名称: radar_frame_probe
 * 功能描述: 雷达帧注册
 * 输入参数: param    -- 注册参数
 *           callback -- 帧回调方法
 * 输出参数: 无
 * 返回说明: 成功返回0，失败返回-1
 * 其他说明: 无
 */
int radar_frame_probe(const radar_probe_param_t *param, const radar_frame_callback_t callback);

/**
 * 函数名称: radar_frame_probe_info
 * 功能描述: 获取雷达注册信息
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 成功返回指向雷达帧信息结构缓存，失败返回NULL
 * 其他说明: 无
 */
const radar_probe_info_t *radar_frame_probe_info(void);

/**
 * 函数名称: radar_sysparam_parse
 * 功能描述: 雷达系统参数解析
 * 输入参数: frame -- 接收数据缓存指针
 *           bytes -- 接收数据字节数
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 成功解析到是雷达系统参数返回0，否则返回-1
 */
int radar_sysparam_parse(const uint8_t *frame, const uint32_t bytes);

#if defined(__cplusplus)
}
#endif

#endif
