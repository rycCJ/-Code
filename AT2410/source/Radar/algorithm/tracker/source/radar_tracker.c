#include "radar_tracker.h"

/**
 * 函数名称: radar_tracker
 * 功能描述: 对目标聚类进行跟踪处理
 * 输入参数: points      -- 输入聚类目标
 *           point_count -- 输入目标点数量
 * 输出参数: tracker_out -- 跟踪结果
 * 返回说明: 返回跟踪目标数量
 * 其他说明: 无
 */
int radar_tracker(const DBSCANResultType *points, const int point_count, TrackerResultType *tracker_out)
{
#if defined(CONFIG_TRACKER_ENABLE)
    if (!points || (point_count <= 0) || (tracker_out == NULL)) {
        return 0;
    }
#endif

    return 0;
}
