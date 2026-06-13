/************************************************************************************************
 * 采样点数     : N      =                                                                      *
 * 光    速     : C      = 3.0e8                                                                *
 * 采 样 率     : FS     = 10.4e6                                                               *
 * 带    宽     : B      = rise_step_freq_khz * rise_step_num                                   *
 * 采样时间     : T      = (rise_step_time * rise_step_num) * 12.5ns                            *
 * chirp时间    : Tc     = (rise_step_time * rise_step_num + gap_time) * 12.5ns                 *
 * 调频斜率     : K      = B / T                                                                *
 * 初始频率     : F0     = start_freq_mhz                                                       *
 * 信号波长     : Lambda = C / F0                                                               *
 * FFT频率分辨率: FR     = FS / N                                                               *
 * 距离分辨率   : DR     = C / (2 * B)                                                          *
 ***********************************************************************************************/
#ifndef CFG_RADAR_PROFILE_INCLUDE
#define CFG_RADAR_PROFILE_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

/**
 * 0  --  250M带宽， 64chirp，128采样点，2接收天线
 * 1  --  1250M带宽，64chirp，128采样点，2接收天线
 * 2  --  1600M带宽，64chirp，128采样点，2接收天线
 * 3  --  1250M+230M带宽，64chirp，128采样点，2接收天线
 */
#define RAMP_CASE_SELECT                    (1)

/* 使用atrpe.exe波形配置工具生成的头文件可直接替换 */
#if defined(RAMP_CASE_SELECT) && (RAMP_CASE_SELECT == 0)
#include "gesture_250M_64C_128P_2RX/cfg_radar_profile.h"
#elif defined(RAMP_CASE_SELECT) && (RAMP_CASE_SELECT == 1)
#include "gesture_1250M_64C_128P_2RX/cfg_radar_profile.h"
#elif defined(RAMP_CASE_SELECT) && (RAMP_CASE_SELECT == 2)
#include "gesture_1600M_64C_128P_2RX/cfg_radar_profile.h"
#elif defined(RAMP_CASE_SELECT) && (RAMP_CASE_SELECT == 3)
#include "gesture_1250M_230M_64C_128P_2RX/cfg_radar_profile.h"
#else
#error "Waveform configuration file not selected"
#endif

/* 限定接收天线数 */
#if defined(CONFIG_RAMP_RXNUM)
#if (CONFIG_RAMP_RXNUM < 1)
#undef CONFIG_RAMP_RXNUM
#define CONFIG_RAMP_RXNUM                   (1)
#elif (CONFIG_RAMP_RXNUM > 2)
#undef CONFIG_RAMP_RXNUM
#define CONFIG_RAMP_RXNUM                   (2)
#endif
#endif

/* 限定保留range-bin数 */
#if defined(CONFIG_RAMP_RNGBIN) && defined(CONFIG_RAMP_POINTS)
#if (CONFIG_RAMP_RNGBIN <= 0)
#undef CONFIG_RAMP_RNGBIN
#define CONFIG_RAMP_RNGBIN                  CONFIG_RAMP_POINTS
#elif (CONFIG_RAMP_RNGBIN > CONFIG_RAMP_POINTS)
#undef CONFIG_RAMP_RNGBIN
#define CONFIG_RAMP_RNGBIN                  CONFIG_RAMP_POINTS
#endif
#endif

/* 判断是否定义需要的宏参数 */
#if !defined(CONFIG_RAMP_RXNUM) || !defined(CONFIG_RAMP_POINTS) || !defined(CONFIG_RAMP_CHIRPS)
    || !defined(CONFIG_RAMP_RNGBIN) || !defined(CONFIG_RAMP_CHIRPS_POW2) || !defined(CONFIG_RAMP_POINTS_POW2)
    || !defined(CONFIG_RAMP_BANDWIDTH)
    || !defined(CONFIG_RAMP_FFT1D_SHIFT) || !defined(CONFIG_RAMP_FFT2D_SHIFT) || !defined(CONFIG_RAMP_REMOVE_DC)
    || !defined(CONFIG_RAMP_LPW_CTRL) || !defined(CONFIG_RAMP_LPW_CHIRP_STA) || !defined(CONFIG_RAMP_LPW_CHIRP_END) || !defined(CONFIG_RAMP_LPW_FRAME_GAP)
    || !defined(CONFIG_RAMP_SUBFRAME_COUNT)
#error "missing required CONFIG_RAMP_* macro definitions!"
#endif

/* 定义合法取值的校验宏 */
#define IS_RAMP_VALID(val)                  ((val) == 4 || (val) == 8 || (val) == 16 || (val) == 32 || (val) == 64 || (val) == 128 || (val) == 256 || (val) == 512 || (val) == 1024)

/* 采样点数限定值 */
#if !IS_RAMP_VALID(CONFIG_RAMP_POINTS)
#error "CONFIG_RAMP_POINTS must be 4,8,16,32,64,128,256,512 or 1024"
#endif

/* chirp数限定值 */
#if !IS_RAMP_VALID(CONFIG_RAMP_CHIRPS)
#error "CONFIG_RAMP_CHIRPS must be 4,8,16,32,64,128,256,512 or 1024"
#endif

#if defined(__cplusplus)
}
#endif

#endif
