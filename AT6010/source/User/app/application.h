#ifndef APPLICATION_INCLUDE
#define APPLICATION_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "bsp.h"
#include "main.h"

/**
 * 函数名称: application_manager
 * 功能描述: 应用业务管理(具体业务接管大循环)
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 成功返回0，失败返回-1
 * 其他说明: 无
 */
int application_manager(void);

#if defined(__cplusplus)
}
#endif

#endif
