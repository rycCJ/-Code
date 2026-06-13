#ifndef BSP_MEM_INCLUDE
#define BSP_MEM_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include <stdint.h>
#include <stddef.h>

typedef size_t heap_size_t;

/**
 * 函数名称: bsp_mem_free
 * 功能描述: 内存释放
 * 输入参数: pv -- 指向需要释放的内存的指针
 * 输出参数: 无
 * 返回说明: 无
 */
void bsp_mem_free(void *pv);

/**
 * 函数名称: bsp_mem_malloc
 * 功能描述: 内存分配
 * 输入参数: xSize -- 需要分配的字节数（用户期望的可用大小）
 * 输出参数: 无
 * 返回说明: 成功返回分配内存的地址指针，否则返回NULL
 */
void *bsp_mem_malloc(heap_size_t xSize);

/**
 * 函数名称: bsp_mem_calloc
 * 功能描述: 内存分配并清零
 * 输入参数: xNum  -- 需分配的元素个数
 *           xSize -- 每个元素的字节数
 * 输出参数: 无
 * 返回说明: 成功返回分配内存的地址指针，否则返回NULL
 */
void *bsp_mem_calloc(heap_size_t xNum, heap_size_t xSize);

/**
 * 函数名称: bsp_mem_realloc
 * 功能描述: 重新分配内存块
 * 输入参数: pv       -- 指向之前分配的内存块的指针
 *           xNewSize -- 新的内存块大小（用户期望的可用大小）
 * 输出参数: 无
 * 返回说明: 成功返回重新分配的内存地址指针，失败返回NULL（原始内存保持不变）
 */
void *bsp_mem_realloc(void *pv, heap_size_t xNewSize);

/**
 * 函数名称: bsp_mem_size
 * 功能描述: 获取堆大小
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 返回堆大小
 */
heap_size_t bsp_mem_size(void);

/**
 * 函数名称: bsp_mem_remain
 * 功能描述: 获取剩余空闲堆大小
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 返回剩余空闲堆大小
 */
heap_size_t bsp_mem_remain(void);

#if defined(__cplusplus)
}
#endif

#endif
