#ifndef BSP_FMC_INCLUDE
#define BSP_FMC_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "main.h"

/**
 * 函数名称: bsp_uparam_read
 * 功能描述: 读取用户保存参数
 * 输入参数: uparam -- 参数地址缓存
 *           ubytes -- 读读参数字节数(参数须4字节对齐)
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_uparam_read(void *uparam, const uint32_t ubytes);

/**
 * 函数名称: bsp_uparam_write
 * 功能描述: 保存用户定义参数
 * 输入参数: uparam -- 参数地址缓存
 *           ubytes -- 参数字节数(参数须4字节对齐)
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_uparam_write(const void *uparam, const uint32_t ubytes);

/**
 * 函数名称: bsp_calib_read
 * 功能描述: 读取系统校准参数
 * 输入参数: cparam -- 参数地址缓存
 *           cbytes -- 读读参数字节数(参数须4字节对齐)
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_calib_read(void *cparam, const uint32_t cbytes);

/**
 * 函数名称: bsp_calib_write
 * 功能描述: 保存系统校准参数
 * 输入参数: cparam -- 参数地址缓存
 *           cbytes -- 参数字节数(参数须4字节对齐)
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_calib_write(const void *cparam, const uint32_t cbytes);

#if defined(__cplusplus)
}
#endif

#endif
