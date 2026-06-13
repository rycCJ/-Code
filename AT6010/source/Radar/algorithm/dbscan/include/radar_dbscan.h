#ifndef RADAR_DBSCAN_INCLUDE
#define RADAR_DBSCAN_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "radar_struct.h"

/**
 * 函数名称: radar_dbscan
 * 功能描述: 对目标点云进行聚类处理
 * 输入参数: points      -- 输入目标点云
 *           point_count -- 输入目标点数量
 * 输出参数: dbscan_out  -- 聚类结果
 * 返回说明: 返回聚类数量
 * 其他说明: 无
 */
int radar_dbscan(const ClusterResultType *points, const int point_count, DBSCANResultType *dbscan_out);

#if defined(__cplusplus)
}
#endif

#endif
