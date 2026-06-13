/* 1DFFT窗大小需要与采样点数相同；2DFFT窗大小需要与chirp数相同 */
#include "fftwin_hanning.h"
#include "fftwin_hamming.h"
#include "fftwin_blackman.h"

/* 0:汉宁窗，1:汉明窗，2:布莱克曼窗 */
#define CONFIG_WIN_TYPE                        (1)

/* 使用辅助宏来去除括号 */
#define _FFT_STRIP_PARENS(x)                    FFT_STRIP_PARENS_IMPL x
#define FFT_STRIP_PARENS_IMPL(...)              __VA_ARGS__

/* 如果参数有括号，先去掉括号再连接 */
#define _FFT_CONCAT(a, b)                       a##b
#define FFT_CONCAT(a, b)                        _FFT_CONCAT(a, b)

/* 处理可能带括号的数字 */
#define _FFT_WIN_SELECT_HANNING(num)            FFT_CONCAT(fftwin_u16_hanning, _FFT_STRIP_PARENS(num))()
#define _FFT_WIN_SELECT_HAMMING(num)            FFT_CONCAT(fftwin_u16_hamming, _FFT_STRIP_PARENS(num))()
#define _FFT_WIN_SELECT_BLACKMAN(num)           FFT_CONCAT(fftwin_u16_blackman, _FFT_STRIP_PARENS(num))()

/* 窗选择器 */
#define FFT_WIN_SELECTOR(win_type, num)         ((win_type) == 0 ? _FFT_WIN_SELECT_HANNING(num) : \
                                                 (win_type) == 1 ? _FFT_WIN_SELECT_HAMMING(num) : \
                                                 _FFT_WIN_SELECT_BLACKMAN(num))

/* 距离维加窗 */
static uint16_t fft1d_win_array[] FFT_WIN_SECTION = {
    FFT_WIN_SELECTOR(CONFIG_WIN_TYPE, CONFIG_RAMP_POINTS)
};

/* 速度维加窗 */
static uint16_t fft2d_win_array[] FFT_WIN_SECTION = {
    FFT_WIN_SELECTOR(CONFIG_WIN_TYPE, CONFIG_RAMP_CHIRPS)
};

/* 窗数据个数 */
#define FFT1D_WIN_LENGTH                        (sizeof(fft1d_win_array) / sizeof(fft1d_win_array[0]))
#define FFT2D_WIN_LENGTH                        (sizeof(fft2d_win_array) / sizeof(fft2d_win_array[0]))
