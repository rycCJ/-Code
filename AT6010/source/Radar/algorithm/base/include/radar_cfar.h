#ifndef RADAR_CFAR_INCLUDE
#define RADAR_CFAR_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "radar_struct.h"

/**
 * 函数名称: radar_execute_cfar
 * 功能描述: 对2DFFT结果进行CFAR目标检测和插值
 * 输入参数: recalc_amp  -- 重新计算幅值(0:不重新计算，沿用上一次计算结果，1:重新计算。这个主要是多次调用CFAR才这样，节省时间)
 *           cfar_type   -- CFAR类型
 *           fft2d_input -- 2DFFT数据
 * 输出参数: result      -- 用于返回详细检测列表(可选)
 * 返回说明: 成功返回检测目标数，失败返回0
 * 其他说明: 无
 */
int radar_execute_cfar(const uint8_t recalc_amp, const uint8_t cfar_type, const void *fft2d_input, CFARResultType *result);

#if defined(__cplusplus)
}
#endif

#endif
