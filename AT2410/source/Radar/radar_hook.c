#include "radar_algo.h"

/**
 * 函数名称: radar_algo_gesture_hook
 * 功能描述: 手势分类数据回调
 * 输入参数: classify -- -1: 右挥手手势(从左往右)；0: 无效手势；1: 左挥手手势(从右往左)
 * 输出参数: 无
 * 返回说明: 无
 */
__WEAK void radar_algo_gesture_hook(const int classify)
{

}

/**
 * 函数名称: radar_algo_bright_screen_hook
 * 功能描述: 亮屏/熄屏数据回调
 * 输入参数: count   -- 聚类后目标数
 *           points  -- 聚类目标点信息
 *           scr_rth -- 亮屏距离阈值(cm)
 * 输出参数: 无
 * 返回说明: 无
 */
__WEAK void radar_algo_bright_screen_hook(const int count, const DBSCANResultType *points, const uint16_t scr_rth)
{

}

/**
 * 函数名称: radar_algo_dbscan_hook
 * 功能描述: 雷达算法输出聚类目标信息回调
 * 输入参数: count  -- 目标数
 *           points -- 目标信息结果
 * 输出参数: 无
 * 返回说明: 无
 */
__WEAK void radar_algo_dbscan_hook(const int count, const DBSCANResultType *points)
{

}

/**
 * 函数名称: radar_algo_cluster_hook
 * 功能描述: 雷达算法输出点云目标信息回调
 * 输入参数: count   -- 目标数
 *           points  -- 目标信息结果
 * 输出参数: 无
 * 返回说明: 无
 */
__WEAK void radar_algo_cluster_hook(const int count, const ClusterResultType *points)
{

}

/**
 * 函数名称: radar_algo_tracker_hook
 * 功能描述: 雷达算法输出跟踪目标信息回调
 * 输入参数: count   -- 目标数
 *           points  -- 目标信息结果
 * 输出参数: 无
 * 返回说明: 无
 */
__WEAK void radar_algo_tracker_hook(const int count, const TrackerResultType *points)
{

}
