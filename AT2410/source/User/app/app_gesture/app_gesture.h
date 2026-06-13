#ifndef APP_GESTURE_INCLUDE
#define APP_GESTURE_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "radar_algo.h"

/**
 * 函数名称: app_gesture_entry
 * 功能描述: 应用业务管理(接管大循环)
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 成功返回0，失败返回-1
 * 其他说明: 无
 */
int app_gesture_entry(void);

#if defined(__cplusplus)
}
#endif

#endif
