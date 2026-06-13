#include "app_config.h"
#include "application.h"

#if defined(APP_CASE_GESTURE)
#include "app_gesture/app_gesture.h"
#endif

/**
 * 函数名称: application_manager
 * 功能描述: 应用业务管理(具体业务接管大循环)
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 成功返回0，失败返回-1
 * 其他说明: 无
 */
int application_manager(void)
{
#if defined(APP_CASE_GESTURE)
    return app_gesture_entry();
#endif

    return -1;
}
