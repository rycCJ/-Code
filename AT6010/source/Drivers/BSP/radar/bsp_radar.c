/*****************************************************************************************
 *       原始ADC数据格式，int16，N+1个chirp，M+1采样点，2通道接收数据布局格式如下        *
 *                                                                                       *
 * chrip0_rx1_samp0, chirp0_rx2_samp0, ..., chirp0_rx1_sampM, chirp0_rx2_sampM           *
 * chrip1_rx1_samp0, chirp1_rx2_samp0, ..., chirp1_rx1_sampM, chirp1_rx2_sampM           *
 * chrip2_rx1_samp0, chirp2_rx2_samp0, ..., chirp2_rx1_sampM, chirp2_rx2_sampM           *
 *                                   , ...,                                              *
 * chripN_rx1_samp0, chirpN_rx2_samp0, ..., chirpN_rx1_sampM, chirpN_rx2_sampM           *
 *                                                                                       *
 *=======================================================================================*
 *                                                                                       *
 *                  range-fft数据格式，N+1个距离bin，M+1个chirp，布局如下                *
 *                                                                                       *
 * RX1:                                                                                  *
 * chirp0_rb0, chirp1_rb0, chirp2_rb0, ..., chripM_rb0                                   *
 * chirp0_rb1, chirp1_rb1, chirp2_rb1, ..., chripM_rb1                                   *
 *                                   , ...,                                              *
 * chirp0_rbN, chirp1_rbN, chirp2_rbN, ..., chripM_rbN                                   *
 *---------------------------------------------------------------------------------------*
 * RX2:                                                                                  *
 * chirp0_rb0, chirp1_rb0, chirp2_rb0, ..., chripM_rb0                                   *
 * chirp0_rb1, chirp1_rb1, chirp2_rb1, ..., chripM_rb1                                   *
 *                                   , ...,                                              *
 * chirp0_rbN, chirp1_rbN, chirp2_rbN, ..., chripM_rbN                                   *
 *---------------------------------------------------------------------------------------*
 * rbX数据格式: (int16实部，int16虚部)                                                   *
 *                                                                                       *
 *=======================================================================================*
 *                                                                                       *
 *                 doppler-fft数据，N+1个距离bin，M+1个chirp，布局格式如下               *
 *                                                                                       *
 * -------------------------------------------------                                     *
 * |       |  vb0  |  vb1  |  vb2  |  ...  |  vbM  |                                     *
 * ------------------------------------------------|                                     *
 * |  rb0  |  vb0  |  vb1  |  vb2  |  ...  |  vbM  |                                     *
 * |  rb1  |  vb0  |  vb1  |  vb2  |  ...  |  vbM  |                                     *
 * |  rb2  |  vb0  |  vb1  |  vb2  |  ...  |  vbM  |                                     *
 * |  ...  |  ...  |  ...  |  vb2  |  ...  |  vbM  |                                     *
 * |  rbN  |  vb0  |  vb1  |  vb2  |  ...  |  vbM  |                                     *
 * -------------------------------------------------                                     *
 * vbX数据格式: (int16实部，int16虚部)                                                   *
 *                                                                                       *
 *****************************************************************************************/
#include "radar.h"
#include "hal_fft.h"
#include "radar_adc.h"
#include "hal_radar.h"

#include "bsp_mem.h"
#include "bsp_fmc.h"
#include "bsp_cpu.h"
#include "bsp_usart.h"
#include "bsp_radar.h"
#include "chirp_ulp.h"

/* FFT前是否去直流(0:保留，1:去除) */
#define FFT_REMOVE_DC                           CONFIG_RAMP_REMOVE_DC

/* 采集数据类型(0:正常算法逻辑-DTYPE_ALGO；1:传输原始16位ADC-DTYPE_RDATA；2:传输1DFFT数据-DTYPE_1DFFT；3:传输2DFFT数据-DTYPE_2DFFT) */
#define CAPTURE_DATA_TYPE                       DTYPE_ALGO

/* FFT右移位数(1DFFT一般按照采样点是2的几次幂来取值，2DFFT一般按照chirp数是2的几次幂来取值。也可根据实测进行取值) */
#define FFT1D_SHIFT_BITS_DEF                    CONFIG_RAMP_FFT1D_SHIFT
#define FFT2D_SHIFT_BITS_DEF                    CONFIG_RAMP_FFT2D_SHIFT

/* 采集数据输出协议(CAPTURE_PROTO_IF、CAPTURE_PROTO_AT) */
#define CAPTURE_OUTPUT_PROTO                    CAPTURE_PROTO_IF

/* 功耗控制方式(LPW_CTRL_NORMAL、LPW_CTRL_FRAMEI、LPW_CTRL_CHIRPI) */
#define LPW_CTRL_METHOD                         CONFIG_RAMP_LPW_CTRL

/* 静态杂波滤除状态(0:关闭，1:开启) */
#define RADAR_MTI_STATE_SWITCH                  (1)

/* 雷达射频开关(0:关闭， 1:开启) */
#define RADAR_RADIO_FREQ_SWITCH                 (1)

/* 相干累积帧[0, 8] */
#define RADAR_COHERENT_ACCU_FRAME               (0)
#define RADAR_COHERENT_ACCU_MAXFRMS             (8)

/* 定频输出频点枚举(255:关闭) */
#define RADAR_FIXED_FREQ_POINT                  (255)

/* chirp间低功耗偏移参数 */
#define CHIRPI_LPW_CHIRP_STA                    CONFIG_RAMP_LPW_CHIRP_STA
#define CHIRPI_LPW_CHIRP_END                    CONFIG_RAMP_LPW_CHIRP_END
#define CHIRPI_LPW_FRAME_GAP                    CONFIG_RAMP_LPW_FRAME_GAP

#define IFADC_ITEM_COUNT                        (CONFIG_RAMP_CHIRPS * CONFIG_RAMP_POINTS * CONFIG_RAMP_RXNUM)
#define FFTXD_ITEM_COUNT                        (CONFIG_RAMP_RXNUM * CONFIG_RAMP_CHIRPS * CONFIG_RAMP_RNGBIN * 2)
#define IFADC_OUTPUT_BYTES                      (IFADC_ITEM_COUNT * sizeof(int16_t))
#define FFT1D_OUTPUT_BYTES                      (FFTXD_ITEM_COUNT * sizeof(int16_t))
#define FFT2D_OUTPUT_BYTES                      (FFTXD_ITEM_COUNT * sizeof(int16_t))

/* 缓存变量 */
static volatile uint8_t sRFOpen = 0;
static volatile uint8_t sValidFrmId = 0;
static volatile uint8_t sRadarInitOk = 0;

static radar_profile_t sRadarProfile;
static uint8_t sCapType = DTYPE_ALGO;
static uint8_t sDataType = DTYPE_2DFFT;
static radar_sysparam_t sRadarSysParam;
static adc_rdat_para_t sIfSampleConfig;
static radar_probe_info_t sRadarProbeInfo;
static radar_probe_param_t sRadarProbeParam;
static user_fft_para_t sFFT1DConfig, sFFT2DConfig;
static radar_frame_callback_t sRadarFrameCallback = NULL;

/* chrip功耗控制 */
static unsigned long sTcSta = 0;                /* 第二个chirp起始时刻相对于Frame Start的偏移位置 */
static unsigned long sTcEnd = 0;                /* 首个chirp结束时刻相对于Frame Start的偏移位置 */
static unsigned long sChirpTc = 0;              /* chirp重复周期时间(Tc,含间隔) */
static unsigned long sFrameGap = 0;             /* frame空闲间隔 */
static unsigned long sOutHi = 0, sOutLo = 0;

/* 局部方法 */
static void udsf_radar_ulp_init(void) __attribute__((unused));
static void udsf_radar_ulp_deinit(void) __attribute__((unused));
static void udsf_fft_win(radar_probe_param_t *param, const uint8_t dtype) __attribute__((unused));

static int8_t sRadarFrame[IFADC_OUTPUT_BYTES] RADAR_MEM_SECTION = {0};
static int8_t sRadarMemBlk1[IFADC_OUTPUT_BYTES] RADAR_MEM_SECTION = {0};
static int8_t sRadarMemBlk2[IFADC_OUTPUT_BYTES] RADAR_MEM_SECTION = {0};

/* 各阶段视图定义 */
#define sIfAdcOuBuf                             ((int16_t *)sRadarMemBlk1)
#define sFFT1DInBuf                             ((int16_t *)sRadarMemBlk2)
#define sFFT1DOuBuf                             ((int16_t *)sRadarMemBlk1)
#define sFFT2DInBuf                             ((int16_t *)sRadarMemBlk2)
#define sFFT2DOuBuf                             ((int16_t *)sRadarMemBlk1)

#define IFADC_O_IDX(chirp, point, ant)          ((chirp)*CONFIG_RAMP_POINTS*CONFIG_RAMP_RXNUM + (point)*CONFIG_RAMP_RXNUM + (ant))
#define FFT1D_I_IDX(ant, chirp, point)          ((ant)*CONFIG_RAMP_CHIRPS*CONFIG_RAMP_POINTS + (chirp)*CONFIG_RAMP_POINTS + (point))
#define FFT1D_O_IDX(ant, chirp, bin)            ((ant)*CONFIG_RAMP_CHIRPS*CONFIG_RAMP_RNGBIN*2 + (chirp)*CONFIG_RAMP_RNGBIN*2 + (bin)*2)
#define FFT2D_I_IDX(ant, bin, chirp)            ((ant)*CONFIG_RAMP_RNGBIN*CONFIG_RAMP_CHIRPS*2 + (bin)*CONFIG_RAMP_CHIRPS*2 + (chirp)*2)
#define FFT2D_O_IDX(ant, bin, chirp)            FFT2D_I_IDX(ant, bin, chirp)

/* 原始数据采集完成后的回调函数 */
static SRAM_SECTION void udsf_ifadc_complete_isr(void)
{
    sValidFrmId += 1;

    if (sValidFrmId < 2) {
        if (sRadarSysParam.lpw_ctrl == LPW_CTRL_FRAMEI) {
            /* 为降低功耗，采集完中频后可以暂时关闭RF RX相关电源 */
            radar_power_close();
        } else {
            /* 规避帧无限循环时第65536帧前间隔错误的硬件Bug */
            unsigned long ulCnt = *((volatile unsigned long *)0x40012068);
            /* 丢弃65535及65536两帧数据 */
            if (((ulCnt & 0xFFFF) == 0xFFFF) || ((ulCnt & 0xFFFF) == 0x0000)) {
                sValidFrmId = 0;
                return;
            }
        }

        /* 用户先处理一下原始数据 */
        if (sRadarFrameCallback && (sRadarSysParam.freq_point == 255)) {
            sRadarFrameCallback(sCapType, DTYPE_RDATA, (void *)sIfAdcOuBuf, IFADC_OUTPUT_BYTES);
        }
    }

    /* 如果只需要原始数据，则没有1DFFT和2DFFT过程 */
    if ((sDataType == DTYPE_1DFFT) || (sDataType == DTYPE_2DFFT)) {
        if (sRadarProbeParam.uctl == 0) {
            radar_frame_trigger(DTYPE_1DFFT);
        } else {
            #if defined(CONFIG_RAMP_SUBFRAME_COUNT) && (CONFIG_RAMP_SUBFRAME_COUNT > 1)
            if (sValidFrmId >= 2) {
                sValidFrmId = 0;
                radar_tx_gain_set(sRadarSysParam.tx_gain);
            } else {
                radar_tx_gain_set(TX_GAIN_MAX);
            }
            #else
            sValidFrmId = 0;
            radar_tx_gain_set(sRadarSysParam.tx_gain);
            #endif
        }
    } else {
        #if defined(CONFIG_RAMP_SUBFRAME_COUNT) && (CONFIG_RAMP_SUBFRAME_COUNT > 1)
        if (sValidFrmId >= 2) {
            sValidFrmId = 0;
            radar_tx_gain_set(sRadarSysParam.tx_gain);
        } else {
            radar_tx_gain_set(TX_GAIN_MAX);
        }
        #else
        sValidFrmId = 0;
        radar_tx_gain_set(sRadarSysParam.tx_gain);
        #endif
    }
}

/* 1DFFT全部运算完成后的回调函数 */
static SRAM_SECTION void udsf_fft1d_complete_isr(void)
{
    sValidFrmId += 1;

    if (sValidFrmId < 3) {
        /* 将FFT1D输出转换为FFT2D输入格式; 静态杂波滤除MTI */
        for (uint8_t ant = 0; ant < CONFIG_RAMP_RXNUM; ++ant) {
            for (uint16_t bin = 0; bin < CONFIG_RAMP_RNGBIN; ++bin) {
                int32_t sum_real = 0, sum_imag = 0;

                for (uint16_t chirp = 0; chirp < CONFIG_RAMP_CHIRPS; ++chirp) {
                    int16_t *iq_1d = &sFFT1DOuBuf[FFT1D_O_IDX(ant, chirp, bin)];
                    int16_t *iq_2d = &sFFT2DInBuf[FFT2D_I_IDX(ant, bin, chirp)];

                    /* 拷贝虚部、实部 */
                    iq_2d[0] = iq_1d[0];
                    iq_2d[1] = iq_1d[1];

                    if (sRadarSysParam.mti_state) {
                        sum_imag += iq_2d[0];
                        sum_real += iq_2d[1];
                    }
                }

                /* MTI静态杂波滤除 */
                if (sRadarSysParam.mti_state) {
                    const int16_t mean_real = (int16_t)(sum_real >> CONFIG_RAMP_CHIRPS_POW2);
                    const int16_t mean_imag = (int16_t)(sum_imag >> CONFIG_RAMP_CHIRPS_POW2);

                    for (uint16_t chirp = 0; chirp < CONFIG_RAMP_CHIRPS; ++chirp) {
                        int16_t *iq_2d = &sFFT2DInBuf[FFT2D_I_IDX(ant, bin, chirp)];
                        /* 减去均值(消除静态目标) */
                        iq_2d[0] -= mean_imag;
                        iq_2d[1] -= mean_real;
                    }
                }
            }
        }

        /* 用户先处理一下FFT1D数据(格式为[ant][bin][chirp][I/Q]) */
        if (sRadarFrameCallback && (sRadarSysParam.freq_point == 255)) {
            sRadarFrameCallback(sCapType, DTYPE_1DFFT, (void *)sFFT2DInBuf, FFT1D_OUTPUT_BYTES);
        }
    }

    /* 如果只需要1DFFT数据，则没有2DFFT过程 */
    if (sDataType == DTYPE_2DFFT) {
        if (sRadarProbeParam.uctl == 0) {
            radar_frame_trigger(DTYPE_2DFFT);
        } else {
            #if defined(CONFIG_RAMP_SUBFRAME_COUNT) && (CONFIG_RAMP_SUBFRAME_COUNT > 1)
            if (sValidFrmId >= (2 * CONFIG_RAMP_SUBFRAME_COUNT)) {
                sValidFrmId = 0;
                radar_tx_gain_set(sRadarSysParam.tx_gain);
            } else {
                radar_tx_gain_set(TX_GAIN_MAX);
            }
            #else
            sValidFrmId = 0;
            radar_tx_gain_set(sRadarSysParam.tx_gain);
            #endif
        }
    } else {
        #if defined(CONFIG_RAMP_SUBFRAME_COUNT) && (CONFIG_RAMP_SUBFRAME_COUNT > 1)
        if (sValidFrmId >= (2 * CONFIG_RAMP_SUBFRAME_COUNT)) {
            sValidFrmId = 0;
            radar_tx_gain_set(sRadarSysParam.tx_gain);
        } else {
            radar_tx_gain_set(TX_GAIN_MAX);
        }
        #else
        sValidFrmId = 0;
        radar_tx_gain_set(sRadarSysParam.tx_gain);
        #endif
    }
}

/* 2DFFT全部运算完成后的回调函数 */
static SRAM_SECTION void udsf_fft2d_complete_isr(void)
{
    sValidFrmId += 1;

    if (sValidFrmId < 4) {
        /* 执行fftshift确保多普勒零频位于中间 */
        const uint16_t half_chirps = CONFIG_RAMP_CHIRPS >> 1;
        for (uint8_t ant = 0; ant < CONFIG_RAMP_RXNUM; ++ant) {
            for (uint16_t bin = 0; bin < CONFIG_RAMP_RNGBIN; ++bin) {
                for (uint16_t i = 0; i < half_chirps; ++i) {
                    uint32_t j = i + half_chirps;

                    int16_t *pi = &sFFT2DOuBuf[FFT2D_O_IDX(ant, bin, i)];
                    int16_t *pj = &sFFT2DOuBuf[FFT2D_O_IDX(ant, bin, j)];
                    int16_t im = pi[0];
                    int16_t re = pi[1];

                    pi[0] = pj[0];
                    pi[1] = pj[1];
                    pj[0] = im;
                    pj[1] = re;
                }
            }
        }

        if (sRadarFrameCallback && (sRadarSysParam.freq_point == 255)) {
            sRadarFrameCallback(sCapType, DTYPE_2DFFT, (void *)sFFT2DOuBuf, FFT2D_OUTPUT_BYTES);
        }
    }

    #if defined(CONFIG_RAMP_SUBFRAME_COUNT) && (CONFIG_RAMP_SUBFRAME_COUNT > 1)
    if (sValidFrmId >= (3 * CONFIG_RAMP_SUBFRAME_COUNT)) {
        sValidFrmId = 0;
        radar_tx_gain_set(sRadarSysParam.tx_gain);
    } else {
        radar_tx_gain_set(TX_GAIN_MAX);
    }
    #else
    sValidFrmId = 0;
    radar_tx_gain_set(sRadarSysParam.tx_gain);
    #endif
}

/* 中频或FFT参数配置 */
static void udsf_param_config(void)
{
    const uint8_t num_adc_ch = CONFIG_RAMP_RXNUM == 1 ? FFT_MONO_ADC_CH : FFT_DUAL_ADC_CH;

    /* 中频模式配置 */
    sIfSampleConfig.enable        = 1;                                      /* 1:使能FFT引擎采集中频ADC；0:禁能FFT引擎采集中频ADC */
    sIfSampleConfig.num_adc_ch    = num_adc_ch;                             /* 接收通道数 */
    sIfSampleConfig.nframe        = CONFIG_RAMP_CHIRPS;                     /* 每个通道需要采集多少个chirp */
    sIfSampleConfig.frame_size    = CONFIG_RAMP_POINTS;                     /* 每个chirp对应的采样点数量 */
    sIfSampleConfig.out_buf       = (u32)sIfAdcOuBuf;                       /* 中频采集结果缓存首地址 */
    sIfSampleConfig.half_int_en   = 0;                                      /* 1:使能双帧缓存交替存放采集结果；0:禁能双帧缓存交替存放采集结果 */
    sIfSampleConfig.half_callback = NULL;                                   /* 中频采集结束回调函数，half_int_en = 1时，对应奇数数帧采集结束，half_int_en = 0时，此回调函数不会被调用 */
    sIfSampleConfig.end_callback  = udsf_ifadc_complete_isr;                /* 中频采集结束回调函数，half_int_en = 1时，对应偶数帧采集结束 */

    /* 1DFFT模式配置 */
    sFFT1DConfig.data_type        = REAL_DATA;                              /* FFT变换类型，REAL_DATA:FFT变换的输入数据为实数，COMPLEX_DATA:FFT变换的输入数据为复数 */
    sFFT1DConfig.is_power_out     = 0;                                      /* 0:输出复数，1:输出模平方 */
    sFFT1DConfig.shift_value      = sRadarSysParam.rshift_value;            /* FFT结果向右移位数 */
    sFFT1DConfig.fft_point        = CONFIG_RAMP_POINTS;                     /* FFT点数 */
    sFFT1DConfig.nframe           = CONFIG_RAMP_CHIRPS * CONFIG_RAMP_RXNUM; /* 需要做FFT运算的次数，1DFFT对应Frame内的总chirp数量 */
    sFFT1DConfig.in_frame_size    = CONFIG_RAMP_POINTS;                     /* 每次FFT运算的输入点数量，1DFFT对应chirp内采样点数量 */
    sFFT1DConfig.out_frame_size   = CONFIG_RAMP_RNGBIN;                     /* 每次FFT运算后的输出点数量，1DFFT对应输出Range Bin的数量 */
    sFFT1DConfig.in_buf           = (u32)sFFT1DInBuf;                       /* 1DFFT运算的输入数据首地址 */
    sFFT1DConfig.out_buf          = (u32)sFFT1DOuBuf;                       /* 1DFFT运算的输出数据首地址 */
    sFFT1DConfig.end_callback     = udsf_fft1d_complete_isr;                /* 1DFFT全部运算完成后的回调函数 */

    /* 2DFFT模式配置 */
    sFFT2DConfig.data_type        = COMPLEX_DATA;                           /* FFT变换类型，REAL_DATA:FFT变换的输入数据为实数，COMPLEX_DATA:FFT变换的输入数据为复数 */
    sFFT2DConfig.is_power_out     = 0;                                      /* 0:输出复数；1:输出模平方 */
    sFFT2DConfig.shift_value      = sRadarSysParam.vshift_value;            /* FFT结果向右移位数 */
    sFFT2DConfig.fft_point        = CONFIG_RAMP_CHIRPS;                     /* FFT点数 */
    sFFT2DConfig.nframe           = CONFIG_RAMP_RNGBIN * CONFIG_RAMP_RXNUM; /* 需要做FFT运算的次数，2DFFT对应一阶的总RangeBin数量 */
    sFFT2DConfig.in_frame_size    = CONFIG_RAMP_CHIRPS;                     /* 每次FFT运算的输入点数量，2DFFT对应一阶的帧内chirp数量 */
    sFFT2DConfig.out_frame_size   = CONFIG_RAMP_CHIRPS;                     /* 每次FFT运算后的输出点数量，2DFFT对应所需的VelocBin数量 */
    sFFT2DConfig.in_buf           = (u32)sFFT2DInBuf;                       /* 2DFFT运算的输入数据首地址 */
    sFFT2DConfig.out_buf          = (u32)sFFT2DOuBuf;                       /* 2DFFT运算的输出数据首地址 */
    sFFT2DConfig.end_callback     = udsf_fft2d_complete_isr;                /* 2DFFT全部运算完成后的回调函数 */
}

/* FFT窗配置 */
static void udsf_fft_win(radar_probe_param_t *param, const uint8_t dtype)
{
    if (dtype == DTYPE_1DFFT) {
        /* 如果需要使能FFT1D窗，则窗大小必须与采样点数相同 */
        if ((param->fft1d_win != NULL) && (param->fft1d_winsiz != 0) && (param->fft1d_winsiz == CONFIG_RAMP_POINTS)) {
            fft_win_para_t winCfg = {
                .enable   = 1,                              /* 1:使能硬件FFT自动加窗；0:禁能硬件FFT自动加窗 */
                .waddr    = (uint32_t)(param->fft1d_win),   /* 窗序列首地址 */
                .fft_mode = FFT_USER_FFT_MODE,              /* FFT引擎工作类型 */
            };

            /* 初始化FFT窗序列配置 */
            hal_fft_set_config(FFT_IDX_CONFIG_USER_WIN, (void *)&winCfg);
        }
    } else if (dtype == DTYPE_2DFFT) {
        /* 如果需要使能FFT2D窗，则窗大小必须与chirp数相同 */
        if ((param->fft2d_win != NULL) && (param->fft2d_winsiz != 0) && (param->fft2d_winsiz == CONFIG_RAMP_CHIRPS)) {
            fft_win_para_t winCfg = {
                .enable   = 1,                              /* 1:使能硬件FFT自动加窗；0:禁能硬件FFT自动加窗 */
                .waddr    = (uint32_t)(param->fft2d_win),   /* 窗序列首地址 */
                .fft_mode = FFT_USER_FFT_MODE,              /* FFT引擎工作类型 */
            };

            /* 初始化FFT窗序列配置 */
            hal_fft_set_config(FFT_IDX_CONFIG_USER_WIN, (void *)&winCfg);
        }
    }
}

/* 定频参数 */
static void udsf_fixed_freq_point(radar_profile_t *profile, const uint8_t freq_point)
{
    if (freq_point != 255) {
        profile->frame.subfrm_num = 1U;
        profile->frame.interval_us = 5000U;
        profile->chirp[0].rise_step_freq_khz = 0U;
        switch (freq_point) {
            case 0:  profile->chirp[0].start_freq_mhz = 59000U; break;
            case 1:  profile->chirp[0].start_freq_mhz = 59100U; break;
            case 2:  profile->chirp[0].start_freq_mhz = 59200U; break;
            case 3:  profile->chirp[0].start_freq_mhz = 59300U; break;
            case 4:  profile->chirp[0].start_freq_mhz = 59375U; break;
            case 5:  profile->chirp[0].start_freq_mhz = 59400U; break;
            case 6:  profile->chirp[0].start_freq_mhz = 59500U; break;
            case 7:  profile->chirp[0].start_freq_mhz = 59600U; break;
            case 8:  profile->chirp[0].start_freq_mhz = 59700U; break;
            case 9:  profile->chirp[0].start_freq_mhz = 59800U; break;
            case 10: profile->chirp[0].start_freq_mhz = 59900U; break;
            case 11: profile->chirp[0].start_freq_mhz = 60000U; break;
            case 12: profile->chirp[0].start_freq_mhz = 60010U; break;
            case 13: profile->chirp[0].start_freq_mhz = 60100U; break;
            case 14: profile->chirp[0].start_freq_mhz = 60200U; break;
            case 15: profile->chirp[0].start_freq_mhz = 60250U; break;
            case 16: profile->chirp[0].start_freq_mhz = 60300U; break;
            case 17: profile->chirp[0].start_freq_mhz = 60400U; break;
            case 18: profile->chirp[0].start_freq_mhz = 60500U; break;
            case 19: profile->chirp[0].start_freq_mhz = 60600U; break;
            case 20: profile->chirp[0].start_freq_mhz = 60700U; break;
            case 21: profile->chirp[0].start_freq_mhz = 60800U; break;
            case 22: profile->chirp[0].start_freq_mhz = 60900U; break;
            case 23: profile->chirp[0].start_freq_mhz = 61000U; break;
            case 24: profile->chirp[0].start_freq_mhz = 61100U; break;
            case 25: profile->chirp[0].start_freq_mhz = 61200U; break;
            case 26: profile->chirp[0].start_freq_mhz = 61300U; break;
            case 27: profile->chirp[0].start_freq_mhz = 61400U; break;
            case 28: profile->chirp[0].start_freq_mhz = 61500U; break;
            case 29: profile->chirp[0].start_freq_mhz = 61600U; break;
            case 30: profile->chirp[0].start_freq_mhz = 61700U; break;
            case 31: profile->chirp[0].start_freq_mhz = 61800U; break;
            case 32: profile->chirp[0].start_freq_mhz = 61900U; break;
            case 33: profile->chirp[0].start_freq_mhz = 62000U; break;
            case 34: profile->chirp[0].start_freq_mhz = 62100U; break;
            case 35: profile->chirp[0].start_freq_mhz = 62200U; break;
            case 36: profile->chirp[0].start_freq_mhz = 62300U; break;
            case 37: profile->chirp[0].start_freq_mhz = 62400U; break;
            case 38: profile->chirp[0].start_freq_mhz = 62500U; break;
            case 39: profile->chirp[0].start_freq_mhz = 62600U; break;
            case 40: profile->chirp[0].start_freq_mhz = 62700U; break;
            case 41: profile->chirp[0].start_freq_mhz = 62800U; break;
            case 42: profile->chirp[0].start_freq_mhz = 62900U; break;
            case 43: profile->chirp[0].start_freq_mhz = 63000U; break;
            case 44: profile->chirp[0].start_freq_mhz = 63100U; break;
            case 45: profile->chirp[0].start_freq_mhz = 63200U; break;
            case 46: profile->chirp[0].start_freq_mhz = 63300U; break;
            case 47: profile->chirp[0].start_freq_mhz = 63400U; break;
            case 48: profile->chirp[0].start_freq_mhz = 63500U; break;
            case 49: profile->chirp[0].start_freq_mhz = 63600U; break;
            case 50: profile->chirp[0].start_freq_mhz = 63700U; break;
            case 51: profile->chirp[0].start_freq_mhz = 63800U; break;
            case 52: profile->chirp[0].start_freq_mhz = 63900U; break;
            case 53: profile->chirp[0].start_freq_mhz = 64000U; break;
            default: profile->chirp[0].start_freq_mhz = 60000U; break;
        }
    }
}

/* 雷达系统参数初始化 */
static void udsf_radar_sysparam_init(void)
{
    radar_profile_t profile = {
            .rfe = {
                .tx_gain = RADAR_PRF_TX_GAIN,
                .rx_cfg = {
                    .rx_num = RADAR_PRF_RFE_RX_NUM,
                    .hpf1   = RADAR_PRF_RFE_HPF1,
                    .hpf2   = RADAR_PRF_RFE_HPF2,
                    .lpf    = RADAR_PRF_RFE_LPF
                }
            },
            .chirp = {
                RADAR_PRF_CHIRP_0,
                RADAR_PRF_CHIRP_1,
                RADAR_PRF_CHIRP_2,
                RADAR_PRF_CHIRP_3,
                RADAR_PRF_CHIRP_4,
                RADAR_PRF_CHIRP_5,
                RADAR_PRF_CHIRP_6,
                RADAR_PRF_CHIRP_7,
            },
            .subfrm = {
                RADAR_PRF_SUBFRM_0,
                RADAR_PRF_SUBFRM_1,
                RADAR_PRF_SUBFRM_2,
                RADAR_PRF_SUBFRM_3,
                RADAR_PRF_SUBFRM_4,
                RADAR_PRF_SUBFRM_5,
                RADAR_PRF_SUBFRM_6,
                RADAR_PRF_SUBFRM_7,
            },
            .frame = RADAR_PRF_FRAME,
            .filter = RADAR_PRF_FILTER
    };

    sRadarSysParam.tx_gain          = profile.rfe.tx_gain;
    sRadarSysParam.lpf_gain_cfreq   = (profile.rfe.rx_cfg.lpf.gain << 4) | (profile.rfe.rx_cfg.lpf.corner_freq);
    sRadarSysParam.hpf1_gain_cfreq  = (profile.rfe.rx_cfg.hpf1.gain << 4) | (profile.rfe.rx_cfg.hpf1.corner_freq);
    sRadarSysParam.hpf2_gain_cfreq  = (profile.rfe.rx_cfg.hpf2.gain << 4) | (profile.rfe.rx_cfg.hpf2.corner_freq);
    sRadarSysParam.rshift_value     = FFT1D_SHIFT_BITS_DEF;
    sRadarSysParam.vshift_value     = FFT2D_SHIFT_BITS_DEF;
    sRadarSysParam.fft_rmdc         = FFT_REMOVE_DC;
    sRadarSysParam.sample_delay     = profile.filter.sample_delay;
    sRadarSysParam.filter_delay     = profile.filter.filter_delay;
    sRadarSysParam.lpw_ctrl         = LPW_CTRL_METHOD;
    sRadarSysParam.next_chrip_sta   = CHIRPI_LPW_CHIRP_STA;
    sRadarSysParam.first_chrip_end  = CHIRPI_LPW_CHIRP_END;
    sRadarSysParam.frame_gap_offset = CHIRPI_LPW_FRAME_GAP;
    sRadarSysParam.cap_actype       = (CAPTURE_OUTPUT_PROTO << 4) | CAPTURE_DATA_TYPE;
    sRadarSysParam.radar_power_ctrl = RADAR_RADIO_FREQ_SWITCH;
    sRadarSysParam.mti_state        = RADAR_MTI_STATE_SWITCH;
    sRadarSysParam.coherent_frms    = RADAR_COHERENT_ACCU_FRAME;
    sRadarSysParam.freq_point       = RADAR_FIXED_FREQ_POINT;

    /* 读取校准参数 */
    bsp_calib_read((void *)&sRadarSysParam, RADAR_SYSPARAM_SIZE);
    if (sRadarSysParam.coherent_frms >= RADAR_COHERENT_ACCU_MAXFRMS) {
        sRadarSysParam.coherent_frms = RADAR_COHERENT_ACCU_MAXFRMS;
    }

    profile.rfe.tx_gain                 = sRadarSysParam.tx_gain;
    profile.rfe.rx_cfg.lpf.gain         = (sRadarSysParam.lpf_gain_cfreq >> 4) & 0xF;
    profile.rfe.rx_cfg.lpf.corner_freq  = sRadarSysParam.lpf_gain_cfreq & 0xF;
    profile.rfe.rx_cfg.hpf1.gain        = (sRadarSysParam.hpf1_gain_cfreq >> 4) & 0xF;
    profile.rfe.rx_cfg.hpf1.corner_freq = sRadarSysParam.hpf1_gain_cfreq & 0xF;
    profile.rfe.rx_cfg.hpf2.gain        = (sRadarSysParam.hpf2_gain_cfreq >> 4) & 0xF;
    profile.rfe.rx_cfg.hpf2.corner_freq = sRadarSysParam.hpf2_gain_cfreq & 0xF;
    profile.filter.sample_delay         = sRadarSysParam.sample_delay;
    profile.filter.filter_delay         = sRadarSysParam.filter_delay;

    /* 定频输出 */
    udsf_fixed_freq_point(&profile, sRadarSysParam.freq_point);

    /* 配置为单次触发帧模式 */
    if (sRadarSysParam.lpw_ctrl == LPW_CTRL_FRAMEI) {
        profile.frame.interval_us = 1U;
        profile.frame.repeat_times = 1U;
    }

    memcpy(&sRadarProfile, &profile, sizeof(profile));
}

/* 雷达扫频初始化 */
static int udsf_radar_fmcw_init(void)
{
    if (hal_radar_init((const radar_profile_t *)&sRadarProfile) != E_OK) {
        return -1;
    }

#if defined(CFG_RADAR_ULP_EN)
    hal_radar_ulp_init();
#else
    /* 禁止帧开始中断 */
    radar_irq_enable(false, RADAR_IRQ_FRAME_START);
#endif

#if defined(CFG_SYS_DMA_EN)
    radar_filter_dma_cfg_t filterDmaCfg;
    filterDmaCfg.dma_en   = 1U;
    filterDmaCfg.rx_num   = RADAR_RX_NUM_2;
    filterDmaCfg.data_sel = DMA_DATA_FILTER;
    radar_filter_dma_cfg(&filterDmaCfg);
#endif

#if defined(CFG_LOW_POWER)
    hal_radar_lp_start();
#endif

    return 0;
}

/**
 * 函数名称: radar_power_open
 * 功能描述: 开启雷达射频电源
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void radar_power_open(void)
{
    if (sRFOpen == 0) {
        sRFOpen = 1;
        hal_radar_start();
    }
}

/**
 * 函数名称: radar_power_close
 * 功能描述: 关闭雷达射频电源
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void radar_power_close(void)
{
    if (sRFOpen != 0) {
        sRFOpen = 0;
        // radar_rf_pwr_off();
        radar_tx_pa_off();
        radar_rf_pwr_off();
    }
}

/**
 * 函数名称: radar_frame_trigger
 * 功能描述: 雷达帧触发
 * 输入参数: next_dtype -- 下一步的动作(DTYPE_1DFFT/DTYPE_2DFFT)
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
void radar_frame_trigger(const uint8_t next_dtype)
{
    if (next_dtype == DTYPE_1DFFT) {
        /* 将ADC数据从[chirp][point][ant]重排为[ant][chirp][point] */
        for (uint8_t ant = 0; ant < CONFIG_RAMP_RXNUM; ++ant) {
            for (uint16_t chirp = 0; chirp < CONFIG_RAMP_CHIRPS; ++chirp) {
                for (uint16_t point = 0; point < CONFIG_RAMP_POINTS; ++point) {
                    uint32_t ifadc_idx = IFADC_O_IDX(chirp, point, ant);
                    uint32_t fft1d_idx = FFT1D_I_IDX(ant, chirp, point);
                    sFFT1DInBuf[fft1d_idx] = sIfAdcOuBuf[ifadc_idx];
                }
            }
        }

        /* 初始化FFT窗序列配置 */
        udsf_fft_win(&sRadarProbeParam, DTYPE_1DFFT);

        /* 按sFFT1DConfig配置初始化FFT引擎 */
        hal_fft_set_config(FFT_IDX_CONFIG_USER_FFT, (void *)&sFFT1DConfig);

        /* 触发硬件FFT引擎进行FFT运算 */
        fft_process_trigger(FFT_USER_FFT_MODE);
    } else if (next_dtype == DTYPE_2DFFT) {
        /* 初始化FFT窗序列配置 */
        udsf_fft_win(&sRadarProbeParam, DTYPE_2DFFT);

        /* 按sFFT2DConfig配置初始化FFT引擎 */
        hal_fft_set_config(FFT_IDX_CONFIG_USER_FFT, (void *)&sFFT2DConfig);

        /* 触发硬件FFT引擎进行FFT运算 */
        fft_process_trigger(FFT_USER_FFT_MODE);
    }
}

/**
 * 函数名称: radar_frame_probe
 * 功能描述: 雷达帧注册
 * 输入参数: param    -- 注册参数
 *           callback -- 帧回调方法
 * 输出参数: 无
 * 返回说明: 成功返回0，失败返回-1
 * 其他说明: 无
 */
int radar_frame_probe(const radar_probe_param_t *param, const radar_frame_callback_t callback)
{
    if ((param == NULL) || (callback == NULL) || (sRadarInitOk != 0)) {
        return -1;
    }

    /* 系统参数读取 */
    udsf_radar_sysparam_init();

    /* 获取采数类型 */
    uint8_t capType = sRadarSysParam.cap_actype & 0xF;
    if ((capType == DTYPE_RDATA) || (capType == DTYPE_1DFFT) || (capType == DTYPE_2DFFT)) {
        /* 开启了采集数据模式 */
        sCapType = capType;
        sDataType = capType;
    } else {
        sCapType = DTYPE_ALGO;
        sDataType = param->atype;
    }

    /* 数据类型 */
    if ((sDataType != DTYPE_RDATA) && (sDataType != DTYPE_1DFFT) && (sDataType != DTYPE_2DFFT)) {
        return -2;
    }

    uint8_t uctl = 0/*param->uctl*/;

    sRadarFrameCallback = callback;
    sRadarProbeParam.uctl = uctl;
    sRadarProbeParam.atype = param->atype;
    sRadarProbeParam.fft1d_win = param->fft1d_win;
    sRadarProbeParam.fft2d_win = param->fft2d_win;
    sRadarProbeParam.fft1d_winsiz = param->fft1d_winsiz;
    sRadarProbeParam.fft2d_winsiz = param->fft2d_winsiz;

    /* FFT加速引擎初始化 */
    hal_fft_init();

    /* 雷达扫频初始化 */
    if (udsf_radar_fmcw_init()) {
        return -3;
    }

    sValidFrmId = 0;
    memset(sRadarFrame, 0x00, sizeof(sRadarFrame));

    /* 中频或FFT参数配置 */
    udsf_param_config();

    /* 填充参数 */
    sRadarInitOk = 1;
    sRadarProbeInfo.ctype       = capType;
    sRadarProbeInfo.uctl        = uctl;
    sRadarProbeInfo.atype       = param->atype;
    sRadarProbeInfo.proto       = (sRadarSysParam.cap_actype >> 4) & 0xF;
    sRadarProbeInfo.rxants      = CONFIG_RAMP_RXNUM;
    sRadarProbeInfo.chirps      = CONFIG_RAMP_CHIRPS;
    sRadarProbeInfo.points      = sDataType == DTYPE_RDATA ? CONFIG_RAMP_POINTS : CONFIG_RAMP_RNGBIN;
    sRadarProbeInfo.bandwidth   = CONFIG_RAMP_BANDWIDTH;
    sRadarProbeInfo.bytes_if    = IFADC_OUTPUT_BYTES;
    sRadarProbeInfo.bytes_1d    = FFT1D_OUTPUT_BYTES;
    sRadarProbeInfo.bytes_2d    = FFT2D_OUTPUT_BYTES;
    sRadarProbeInfo.syspara     = &sRadarSysParam;
    sRadarProbeInfo.adc_obuff   = (void *)sIfAdcOuBuf;
    sRadarProbeInfo.fft1d_obuff = (void *)sFFT1DOuBuf;
    sRadarProbeInfo.fft2d_obuff = (void *)sFFT2DOuBuf;
    sRadarProbeInfo.radar_frame = (void *)sRadarFrame;

    /* 加速引擎配置 */
    hal_fft_set_config(FFT_IDX_CONFIG_ADC_RDAT, (void *)&sIfSampleConfig);

    /* RF扫频配置为内部触发 */
    radar_frame_trigger_mode_set(TRIGGER_MODE_INTERNAL);

    /* chirp间低功耗 */
    if (sRadarSysParam.lpw_ctrl == LPW_CTRL_CHIRPI) {
        udsf_radar_ulp_init();
    }

    if (sRadarSysParam.radar_power_ctrl != 0) {
        /* 启动射频 */
        radar_power_open();
    }

    return 0;
}

/**
 * 函数名称: radar_frame_probe_info
 * 功能描述: 获取雷达注册信息
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 成功返回指向雷达帧信息结构缓存，失败返回NULL
 * 其他说明: 无
 */
const radar_probe_info_t *radar_frame_probe_info(void)
{
    if (sRadarInitOk != 0) {
        return (const radar_probe_info_t *)&sRadarProbeInfo;
    }

    return NULL;
}

/**
 * 函数名称: radar_sysparam_parse
 * 功能描述: 雷达系统参数解析
 * 输入参数: frame -- 接收数据缓存指针
 *           bytes -- 接收数据字节数
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 成功解析到是雷达系统参数返回0，否则返回-1
 */
int radar_sysparam_parse(const uint8_t *frame, const uint32_t bytes)
{
    typedef struct {
        uint32_t header;
        uint8_t  comm_cmd;
        uint8_t  radar_type;
        uint8_t  radar_vendor;
        uint8_t  reserved;
        uint32_t domain_bytes;
    } __attribute__((aligned(4))) frame_head_t;
    int ret = -1;
    char at_buffer[32] = {0};
    const uint32_t head = 0x55AA55BB, tail = 0x55CC55DD;
    const uint16_t frame_minsize = sizeof(frame_head_t) + sizeof(uint32_t);

    if (frame == NULL) {
        return ret;
    }

    if (!strncmp((char *)frame, "AT+CONFIG\r\n", 11) || !strncmp((char *)frame, "AT+QUIT\r\n", 9)) {
        ret = 0;
        snprintf(at_buffer, sizeof(at_buffer) - 1, "AT+OK\r\n");
        bsp_comm_frame(at_buffer, sizeof(at_buffer));
    } else if (!strncmp((char *)frame, "AT+GET=RCTFP\r\n", 14)) {
        ret = 0;
        snprintf(at_buffer, sizeof(at_buffer) - 1, "AT+OK\r\nRCTFP=%d\r\n", sRadarSysParam.freq_point);
        bsp_comm_frame(at_buffer, sizeof(at_buffer));
    } else if (!strncmp((char *)frame, "AT+SET=RCTFP,", 13)) {
        ret = 0;
        int freq_point = -1;
        if (sscanf((char *)frame + 13, "%d", &freq_point) == 1) {
            if (freq_point >= 0) {
                uint8_t bak_freq_point = sRadarSysParam.freq_point;

                sRadarSysParam.freq_point = freq_point;
                if (bsp_calib_write((const void *)&sRadarSysParam, RADAR_SYSPARAM_SIZE) != 0) {
                    sRadarSysParam.freq_point = bak_freq_point;
                    snprintf(at_buffer, sizeof(at_buffer) - 1, "AT+FAIL\r\n");
                    bsp_comm_frame(at_buffer, sizeof(at_buffer));
                } else {
                    snprintf(at_buffer, sizeof(at_buffer) - 1, "AT+OK\r\n");
                    bsp_comm_frame(at_buffer, sizeof(at_buffer));
                    bsp_reboot(1000);
                }
            } else {
                snprintf(at_buffer, sizeof(at_buffer) - 1, "AT+FAIL\r\n");
                bsp_comm_frame(at_buffer, sizeof(at_buffer));
            }
        } else {
            snprintf(at_buffer, sizeof(at_buffer) - 1, "AT+FAIL\r\n");
            bsp_comm_frame(at_buffer, sizeof(at_buffer));
        }
    } else {
        /* 帧结构 */
        if (bytes >= frame_minsize) {
            uint8_t index = 0;
            uint8_t state = 0x01;

            if ((frame[0] == 0xBB) && (frame[1] == 0x55) && (frame[2] == 0xAA) && (frame[3] == 0x55)/* && (frame[5] == 0x00) && (frame[6] == 0x01)*/) {
                uint8_t comm_cmd = frame[4];
                uint32_t domain_bytes = (frame[11] << 24) | (frame[10] << 16) | (frame[9] << 8) | frame[8];

                if (bytes == frame_minsize) {
                    if ((frame[bytes-4] == 0xDD) && (frame[bytes-3] == 0x55) && (frame[bytes-2] == 0xCC) && (frame[bytes-1] == 0x55)) {
                        if (comm_cmd == 0x0E) {         /* 查询系统参数 */
                            uint8_t response[frame_minsize + RADAR_SYSPARAM_SIZE];
                            memset(response, 0x00, sizeof(response));
                            frame_head_t *pHead = (frame_head_t *)response;

                            pHead->header       = head;
                            pHead->comm_cmd     = comm_cmd;
                            pHead->radar_type   = 0x00;
                            pHead->radar_vendor = 0x01;
                            pHead->reserved     = 0x00;
                            pHead->domain_bytes = RADAR_SYSPARAM_SIZE;

                            index = sizeof(frame_head_t);
                            memcpy(&response[index], &sRadarSysParam, RADAR_SYSPARAM_SIZE);
                            index += RADAR_SYSPARAM_SIZE;

                            ret = 0;
                            memcpy(&response[index], &tail, sizeof(tail));
                            bsp_comm_frame(response, sizeof(response));
                        }
                    }
                } else if (bytes == 37) {                   /* 注意这个字节数 */
                    if ((frame[bytes-4] == 0xDD) && (frame[bytes-3] == 0x55) && (frame[bytes-2] == 0xCC) && (frame[bytes-1] == 0x55)) {
                        if (domain_bytes == (bytes - frame_minsize)) {
                            if (comm_cmd == 0x0F) {         /* 设置系统参数 */
                                radar_sysparam_t bak_param      = sRadarSysParam;
                                sRadarSysParam.tx_gain          = frame[12];
                                sRadarSysParam.lpf_gain_cfreq   = frame[13];
                                sRadarSysParam.hpf1_gain_cfreq  = frame[14];
                                sRadarSysParam.hpf2_gain_cfreq  = frame[15];
                                sRadarSysParam.rshift_value     = frame[16];
                                sRadarSysParam.vshift_value     = frame[17];
                                sRadarSysParam.fft_rmdc         = frame[18];
                                sRadarSysParam.cap_actype       = frame[19];
                                sRadarSysParam.sample_delay     = frame[20];
                                sRadarSysParam.filter_delay     = frame[21];
                                sRadarSysParam.next_chrip_sta   = (frame[23] << 8) | frame[22];
                                sRadarSysParam.first_chrip_end  = (frame[25] << 8) | frame[24];
                                sRadarSysParam.frame_gap_offset = (frame[27] << 8) | frame[26];
                                sRadarSysParam.lpw_ctrl         = frame[28];
                                sRadarSysParam.radar_power_ctrl = frame[29];
                                sRadarSysParam.mti_state        = frame[30];
                                sRadarSysParam.coherent_frms    = frame[31];
                                sRadarSysParam.freq_point       = frame[32];

                                if (bsp_calib_write((const void *)&sRadarSysParam, RADAR_SYSPARAM_SIZE) != 0) {
                                    sRadarSysParam = bak_param;
                                } else {
                                    state = 0x00;
                                    radar_tx_gain_set(sRadarSysParam.tx_gain);
                                    radar_param_lpf_gain_set((sRadarSysParam.lpf_gain_cfreq >> 4) & 0xF);
                                    radar_param_lpf_freq_set(sRadarSysParam.lpf_gain_cfreq & 0xF);
                                    radar_param_hpf1_gain_set((sRadarSysParam.hpf1_gain_cfreq >> 4) & 0xF);
                                    radar_param_hpf1_freq_set(sRadarSysParam.hpf1_gain_cfreq & 0xF);
                                    radar_param_hpf2_gain_set((sRadarSysParam.hpf2_gain_cfreq >> 4) & 0xF);
                                    radar_param_hpf2_freq_set(sRadarSysParam.hpf2_gain_cfreq & 0xF);
                                }

                                uint8_t response[frame_minsize + 1];
                                frame_head_t *pHead = (frame_head_t *)response;

                                pHead->header       = head;
                                pHead->comm_cmd     = comm_cmd;
                                pHead->radar_type   = 0x00;
                                pHead->radar_vendor = 0x01;
                                pHead->reserved     = 0x00;
                                pHead->domain_bytes = 1;
                                index               = sizeof(frame_head_t);
                                response[index++]   = state;
                                memcpy(&response[index], &tail, sizeof(tail));

                                ret = 0;
                                bsp_comm_frame(response, sizeof(response));
                                if (state == 0x00) {
                                    bsp_reboot(1000);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    return ret;
}

/* ulp功能初始化(用到了timer0、timer1和timer2)，用于在chirp间关闭Rxrf、Lo及PLL等 */
static void udsf_radar_ulp_init(void)
{
    unsigned long tmp = 0UL;
    const radar_frame_profile_t tFrame = sRadarProfile.frame;
    const radar_chirp_profile_t tChirp = sRadarProfile.chirp[0];

    tmp = tChirp.rise_step_time * tChirp.rise_step_num + tChirp.gap_time;
    tmp = tmp * 12.02f * clk_mcu_get() / 1000000000UL;                                                          /* 加载值 */
    sChirpTc = tmp;

    /* note: 下面三个值需要根据实际的扫频去微调。切换为采集rawdata，屏蔽掉所有逻辑处理，调整这三个参数，使rawdata正常后再恢复为原来的数据处理逻辑 */
    uint32_t v1 = sRadarSysParam.next_chrip_sta;
    uint32_t v2 = sRadarSysParam.first_chrip_end;
    uint32_t v3 = sRadarSysParam.frame_gap_offset;

    sTcSta = sChirpTc - v1 * (clk_mcu_get() / 1000000UL);                                                       /* 下一个chirp起始偏移位置 */
    sTcEnd = tChirp.rise_step_time * tChirp.rise_step_num * 12.02f * clk_mcu_get() / 1000000000UL - v2 * 40;    /* 首个chirp结束偏移位置 */
    sFrameGap = tFrame.interval_us * (clk_mcu_get() / 1000000UL) + v3 * (clk_mcu_get() / 1000000UL);

    /* 定时器时钟初始化 */
    sys_clk_enable_timer0();
    sys_clk_enable_timer1();
    sys_clk_enable_timer2();

    /* timer0初始化 */
    timer_stop(TIMER_ID_0);
    timer_init(TIMER_ID_0, TIMER_SOURCE_SYSTEM);
    timer_reload_set(TIMER_ID_0, sChirpTc);
    timer_irq_enable(TIMER_ID_0);

    /* timer1初始化 */
    timer_stop(TIMER_ID_1);
    timer_init(TIMER_ID_1, TIMER_SOURCE_SYSTEM);
    timer_reload_set(TIMER_ID_1, sChirpTc);
    timer_irq_enable(TIMER_ID_1);

    /* timer2初始化 */
    timer_stop(TIMER_ID_2);
    timer_init(TIMER_ID_2, TIMER_SOURCE_SYSTEM);
    timer_reload_set(TIMER_ID_2, sFrameGap);
    timer_irq_enable(TIMER_ID_2);

    /* 使能帧起止中断 */
    R32(RD_DSP_INTR_CLR_MSK) |= (INTR_FRAME_START | INTR_FRAME_END);
}

/* 暂停功耗控制(用到了Timer0、timer1和timer2) */
static void udsf_radar_ulp_deinit(void)
{
    critical_section_start();
    radar_rf_pwr_off();
    timer_stop(TIMER_ID_0);
    timer_stop(TIMER_ID_1);
    timer_stop(TIMER_ID_2);
    ((timer_regctl_t *)CMSDK_TIMER0_BASE)->intclear = CMSDK_TIMER_INTCLEAR_Msk; 
    ((timer_regctl_t *)CMSDK_TIMER1_BASE)->intclear = CMSDK_TIMER_INTCLEAR_Msk; 
    ((timer_regctl_t *)CMSDK_TIMER2_BASE)->intclear = CMSDK_TIMER_INTCLEAR_Msk;
    critical_section_end();
}

/* 定时器0中断服务函数 */
SRAM_SECTION void TIMER0_Handler(void)
{
    if (sRadarSysParam.lpw_ctrl == LPW_CTRL_CHIRPI) {
        radar_rf_pwr_on();
        ((timer_regctl_t *)CMSDK_TIMER0_BASE)->intclear = CMSDK_TIMER_INTCLEAR_Msk;

        // timer_isr(TIMER_ID_0);
    } else {
        timer_isr(TIMER_ID_0);
    }
}

/* 定时器1中断服务函数 */
SRAM_SECTION void TIMER1_Handler(void)
{
    if (sRadarSysParam.lpw_ctrl == LPW_CTRL_CHIRPI) {
        radar_rf_pwr_off();
        ((timer_regctl_t *)CMSDK_TIMER1_BASE)->intclear = CMSDK_TIMER_INTCLEAR_Msk;

        // timer_isr(TIMER_ID_1);
    } else {
        timer_isr(TIMER_ID_1);
    }
}

/* 定时器2中断服务函数 */
SRAM_SECTION void TIMER2_Handler(void)
{
    if (sRadarSysParam.lpw_ctrl == LPW_CTRL_CHIRPI) {
        /* 提前使能RF供电 */
        radar_rf_pwr_on();

        ulp_chirp_timer_off(FRAME_TIMS);
        ((timer_regctl_t *)CMSDK_TIMER2_BASE)->intclear = CMSDK_TIMER_INTCLEAR_Msk;

        // timer_isr(TIMER_ID_2);
    } else {
        timer_isr(TIMER_ID_2);
    }
}

/* 雷达中断服务函数 */
SRAM_SECTION void RADAR_Handler(void)
{
    if (sRadarSysParam.lpw_ctrl == LPW_CTRL_CHIRPI) {
        /* 读取中断标志 */
        unsigned long ulTmp = R32(RD_DSP_INTR_STATUS) & 0xFF;

        if (ulTmp & INTR_FRAME_START) {
            // radar_rf_pwr_on();
            ulp_chirp_timer_on(CHIRP_TIMS, sTcSta);
            ulp_chirp_timer_on(CHIRP_TIME, sTcEnd);
        }

        if (ulTmp & INTR_FRAME_END) {
            /* 为降低功耗，采集完中频后可以暂时关闭RF RX相关电源 */
            radar_rf_pwr_off();

            /* 使能下一次RF上电时间定时器 */
            ulp_chirp_timer_on(FRAME_TIMS, sFrameGap);

            // radar_rf_pwr_off();
            ulp_chirp_timer_off(CHIRP_TIMS);
            ulp_chirp_timer_off(CHIRP_TIME);

            ((timer_regctl_t *)CMSDK_TIMER0_BASE)->intclear = CMSDK_TIMER_INTCLEAR_Msk;
            ((timer_regctl_t *)CMSDK_TIMER1_BASE)->intclear = CMSDK_TIMER_INTCLEAR_Msk;
        }

        if (ulTmp & (INTR_RW_ADC | INTR_RFFT | INTR_VFFT | INTR_SFFT | INTR_BUF_ERR | INTR_CFAR)) {
            radar_isr();
        }

        /* 使能帧起止中断 */
        R32(RD_DSP_INTR_CLR_MSK) |= (INTR_FRAME_START | INTR_FRAME_END);
        /* 使能帧结束中断 */
        // R32(RD_DSP_INTR_CLR_MSK) |= (INTR_FRAME_END);

        /* 清除中断标志 */
        R32(RD_DSP_INTR_CLR_MSK) |= ulTmp << 8;
        /* 清除中断标志 */
        R32(RD_DSP_INTR_CLR_MSK) &= ~(ulTmp << 8);
    } else {
        radar_isr();
    }
}
