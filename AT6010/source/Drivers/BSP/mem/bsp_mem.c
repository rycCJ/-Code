#include <stdio.h>
#include <string.h>
#include <limits.h>

#include "main.h"
#include "bsp_mem.h"

/* 最小分配单元(必须是8字节对齐，适配32/64位系统) */
#define CONFIG_ALIGN_BYTES                      (4)

/* 静态内存池大小(根据实际需求调整，单位: 字节) */
#ifndef CONFIG_HEAP_SIZE
#define CONFIG_HEAP_SIZE                        (32U)
#endif

/* 检测系统位宽 - 针对MCU优化 */
#if defined(__SIZEOF_POINTER__)
    #if __SIZEOF_POINTER__ == 4
        #define IS_32BIT_SYSTEM                 1
    #elif __SIZEOF_POINTER__ == 8
        #define IS_32BIT_SYSTEM                 0
    #else
        /* MCU默认32位 */
        #define IS_32BIT_SYSTEM                 1
    #endif
#elif UINTPTR_MAX == 0xFFFFFFFF
    #define IS_32BIT_SYSTEM                     1
#elif UINTPTR_MAX == 0xFFFFFFFFFFFFFFFF
    #define IS_32BIT_SYSTEM                     0
#else
    /* 默认MCU为32位系统 */
    #define IS_32BIT_SYSTEM                     1
#endif

/* 内存块控制头(双向链表节点) - 确保控制头大小是8字节对齐 */
typedef struct BlockControl {
    struct BlockControl *pxNextFreeBlock;       /* 下一个空闲块(仅空闲块有效) */
    struct BlockControl *pxPreviousFreeBlock;   /* 上一个空闲块(仅空闲块有效) */
    heap_size_t         xUserDataSize;          /* 用户可用数据大小(不含控制头) */
    uint8_t             ucAllocated;            /* 分配标记：0=空闲，1=已分配 */
#if defined(__32BIT__) || defined(__arm__) || defined(__thumb__)
    uint8_t             ucReserved[3];          /* 32位系统: 控制头大小16字节(8*2) */
#else
    uint8_t             ucReserved[7];          /* 64位系统: 控制头大小24字节(8*3) */
#endif
} BlockControl_t;

/* 块总大小 = 控制头大小 + 用户数据大小 */
#define BLOCK_TOTAL_SIZE(pxBlock)               (sizeof(BlockControl_t) + (pxBlock)->xUserDataSize)

/* 兼容C89/C99的编译时断言（替换static_assert） */
#define COMPILE_TIME_ASSERT(condition, msg)     typedef char compile_time_assert_##msg[(condition) ? 1 : -1]

/* 断言控制头大小是8字节对齐(编译时检查，不支持则报错) */
COMPILE_TIME_ASSERT((sizeof(BlockControl_t) % CONFIG_ALIGN_BYTES) == 0, BlockControl_t_size_not_aligned);

/* 静态内存池(全局唯一，编译时分配) - 扩大预留空间，确保对齐 */
// static uint8_t ucHeap[CONFIG_HEAP_SIZE + 2 * CONFIG_ALIGN_BYTES]
static uint8_t ucHeap[CONFIG_HEAP_SIZE]
#if defined(__GNUC__) || defined(__clang__)
    __attribute__((section(".static_mem"), __aligned__(CONFIG_ALIGN_BYTES)));
#elif defined(__ICCARM__)
    __attribute__((section(".static_mem"), aligned(CONFIG_ALIGN_BYTES)));
#endif

static uint8_t bHeapInitialized = 0;            /* 初始化标志 */
static heap_size_t xHeapTotalSize = 0;          /* 实际可用堆大小 */
static heap_size_t xFreeMemorySize = 0;         /* 空闲内存统计(用户可用部分) */

static uint8_t *pucHeapSta = NULL;              /* 实际堆起始地址（强制8字节对齐） */
static uint8_t *pucHeapEnd = NULL;              /* 实际堆结束地址 */
static BlockControl_t *pxFreeList = NULL;       /* 空闲块链表头(始终指向最小地址的空闲块，链表按地址递增排序) */

/* 安全检查地址是否在堆范围内 */
static uint8_t bIsAddressInHeap(void *pv)
{
    if ((pucHeapSta == NULL) || (pucHeapEnd == NULL)) {
        return 0;
    }

    return (pv >= (void *)pucHeapSta) && (pv < (void *)pucHeapEnd);
}

/* 标记块为已分配 */
static void vMarkBlockAllocated(BlockControl_t *pxBlock)
{
    if (bIsAddressInHeap(pxBlock)) {
        pxBlock->ucAllocated = 1;
        pxBlock->pxNextFreeBlock = NULL;
        pxBlock->pxPreviousFreeBlock = NULL;
    }
}

/* 标记块为空闲 */
static void vMarkBlockFree(BlockControl_t *pxBlock)
{
    if (bIsAddressInHeap(pxBlock)) {
        pxBlock->ucAllocated = 0;
    }
}

/* 检查块是否为已分配状态 */
static uint8_t bIsBlockAllocated(BlockControl_t *pxBlock)
{
    return (bIsAddressInHeap(pxBlock)) && (pxBlock->ucAllocated == 1);
}

/* 计算内存地址对齐后的值(向上对齐到CONFIG_ALIGN_BYTES字节) */
static heap_size_t xAlignSize(heap_size_t xSize)
{
    if (xSize == 0) {
        return CONFIG_ALIGN_BYTES;
    }

    return (xSize + CONFIG_ALIGN_BYTES - 1) & ~(CONFIG_ALIGN_BYTES - 1);
}

/* 更新空闲内存统计 */
static void vUpdateFreeMemorySize(void)
{
    heap_size_t xFreeSize = 0;
    heap_size_t xMaxIterations = 0;
    BlockControl_t *pxCurrentBlock = pxFreeList;

    /* 遍历空闲链表，累加每个空闲块的「用户数据大小」 */
    while ((pxCurrentBlock != NULL) && bIsAddressInHeap(pxCurrentBlock)
        && (xMaxIterations < (xHeapTotalSize / CONFIG_ALIGN_BYTES)))
    {
        if (!bIsBlockAllocated(pxCurrentBlock)) {
            xFreeSize += pxCurrentBlock->xUserDataSize;
        }

        /* 下一个块非法，终止遍历 */
        BlockControl_t *pxNext = pxCurrentBlock->pxNextFreeBlock;
        if ((pxNext != NULL) && (!bIsAddressInHeap(pxNext) || (pxNext <= pxCurrentBlock))) {
            break;
        }

        pxCurrentBlock = pxNext;
        xMaxIterations++;
    }

    xFreeMemorySize = xFreeSize;
}

/* 初始化内存池(首次调用malloc时自动初始化) */
static void vHeapInit(void)
{
    /* 强制堆起始地址为8字节对齐（彻底解决编译器对齐问题） */
    pucHeapSta = (uint8_t *)(((heap_size_t)ucHeap + CONFIG_ALIGN_BYTES - 1) & ~(CONFIG_ALIGN_BYTES - 1));
    /* 堆结束地址 = 起始地址 + 配置大小（确保不超出数组范围） */
    pucHeapEnd = pucHeapSta + CONFIG_HEAP_SIZE;
    /* 实际可用堆大小 = 结束地址 - 起始地址 */
    xHeapTotalSize = (heap_size_t)(pucHeapEnd - pucHeapSta);

    /* 检查堆空间是否足够容纳至少一个控制头 + 最小用户数据 */
    if (xHeapTotalSize < (sizeof(BlockControl_t) + CONFIG_ALIGN_BYTES)) {
        return;
    }

    BlockControl_t *pxInitialBlock = (BlockControl_t *)pucHeapSta;
    /* 计算初始空闲块的用户数据大小：实际可用空间 - 控制头大小(对齐) */
    heap_size_t xInitialUserDataSize = xHeapTotalSize - sizeof(BlockControl_t);
    xInitialUserDataSize = xAlignSize(xInitialUserDataSize);

    /* 初始化初始空闲块 */
    memset(pxInitialBlock, 0, sizeof(BlockControl_t));
    vMarkBlockFree(pxInitialBlock);
    pxInitialBlock->xUserDataSize = xInitialUserDataSize;
    pxInitialBlock->pxNextFreeBlock = NULL;
    pxInitialBlock->pxPreviousFreeBlock = NULL;

    /* 空闲链表头指向初始块 */
    pxFreeList = pxInitialBlock;

    /* 更新空闲内存统计 */
    xFreeMemorySize = xInitialUserDataSize;
    bHeapInitialized = 1;
}

/* 查找最佳适配的空闲块(遍历链表找最小能容纳的块) */
static BlockControl_t *pxFindBestFitBlock(heap_size_t xRequiredUserDataSize)
{
    heap_size_t xMaxIterations = 0;
    BlockControl_t *pxBestFitBlock = NULL;
    BlockControl_t *pxCurrentBlock = pxFreeList;

    /* 遍历空闲链表(最多遍历堆中可能的块数，防止死循环) */
    while ((pxCurrentBlock != NULL) && (xMaxIterations < (xHeapTotalSize / CONFIG_ALIGN_BYTES))) {
        /* 仅空闲块、地址合法、大小满足需求才参与分配 */
        if (!bIsBlockAllocated(pxCurrentBlock)
            && bIsAddressInHeap(pxCurrentBlock)
            && (pxCurrentBlock->xUserDataSize >= xRequiredUserDataSize))
        {
            /* 最佳适配: 优先选择最小的可用块 */
            if ((pxBestFitBlock == NULL) || (pxCurrentBlock->xUserDataSize < pxBestFitBlock->xUserDataSize)) {
                pxBestFitBlock = pxCurrentBlock;
                /* 找到完全匹配的块，直接返回(无需继续查找) */
                if (pxBestFitBlock->xUserDataSize == xRequiredUserDataSize) {
                    break;
                }
            }
        }

        /* 防止链表成环: 下一个块地址必须大于当前块，且在堆范围内 */
        BlockControl_t *pxNext = pxCurrentBlock->pxNextFreeBlock;
        if (pxNext == NULL) {
            break;
        }

        if ((pxNext <= pxCurrentBlock) || !bIsAddressInHeap(pxNext)) {
            break;
        }

        pxCurrentBlock = pxNext;
        xMaxIterations++;
    }

    return pxBestFitBlock;
}

/* 从空闲块中分割出所需内存，剩余部分仍为空闲块 */
static void *pvSplitBlock(BlockControl_t *pxBlock, heap_size_t xRequiredUserDataSize)
{
    /* 校验块合法性 */
    if (bIsBlockAllocated(pxBlock) || !bIsAddressInHeap(pxBlock)
        || (pxBlock->xUserDataSize < xRequiredUserDataSize))
    {
        return NULL;
    }

    /* 分配块总大小 = 控制头大小 + 所需用户数据大小 */
    heap_size_t xAllocatedTotalSize = sizeof(BlockControl_t) + xRequiredUserDataSize;
    /* 剩余总空间 = 原块总大小 - 分配块总大小 */
    heap_size_t xRemainingTotalSize = BLOCK_TOTAL_SIZE(pxBlock) - xAllocatedTotalSize;

    /* 剩余空间需满足: 能容纳「控制头 + 最小对齐用户数据」，且不越界 */
    if (xRemainingTotalSize >= (sizeof(BlockControl_t) + CONFIG_ALIGN_BYTES)) {
        /* 新空闲块地址 = 分配块结束地址(确保连续且在堆内) */
        BlockControl_t *pxNewFreeBlock = (BlockControl_t *)((uint8_t *)pxBlock + xAllocatedTotalSize);
        if (!bIsAddressInHeap(pxNewFreeBlock) || ((uint8_t *)pxNewFreeBlock + sizeof(BlockControl_t) > pucHeapEnd)) {
            /* 新块越界，不分割，直接使用原块 */
            xRemainingTotalSize = 0;
        } else {
            /* 初始化新空闲块 */
            memset(pxNewFreeBlock, 0, sizeof(BlockControl_t));
            vMarkBlockFree(pxNewFreeBlock);
            /* 新块用户数据大小 = 剩余总空间 - 控制头大小 */
            pxNewFreeBlock->xUserDataSize = xRemainingTotalSize - sizeof(BlockControl_t);

            /* 更新链表: 将新块插入原块位置 */
            pxNewFreeBlock->pxNextFreeBlock = pxBlock->pxNextFreeBlock;
            pxNewFreeBlock->pxPreviousFreeBlock = pxBlock->pxPreviousFreeBlock;

            if (pxNewFreeBlock->pxPreviousFreeBlock != NULL) {
                pxNewFreeBlock->pxPreviousFreeBlock->pxNextFreeBlock = pxNewFreeBlock;
            } else {
                /* 更新链表头 */
                pxFreeList = pxNewFreeBlock;
            }

            if (pxNewFreeBlock->pxNextFreeBlock != NULL) {
                pxNewFreeBlock->pxNextFreeBlock->pxPreviousFreeBlock = pxNewFreeBlock;
            }
        }
    }

    /* 剩余空间不足，从空闲链表中移除原块 */
    if (xRemainingTotalSize < (sizeof(BlockControl_t) + CONFIG_ALIGN_BYTES)) {
        /* 已经在分割时更新了链表，这里不需要额外操作 */
    }

    /* 标记原块为已分配，返回用户地址 */
    vMarkBlockAllocated(pxBlock);

    /* 更新空闲内存统计: 原块被分配，新块被创建(如果有) */
    heap_size_t xOldFreeSize = pxBlock->xUserDataSize;
    pxBlock->xUserDataSize = xRequiredUserDataSize;

    /* 重新计算空闲内存 */
    vUpdateFreeMemorySize();

    void *pvUserAddr = (void *)((uint8_t *)pxBlock + sizeof(BlockControl_t));
    if (!bIsAddressInHeap(pvUserAddr)) {
        /* 用户地址越界，分配失败 */
        return NULL;
    }

    return pvUserAddr;
}

/* 将释放的块按地址有序插入空闲链表 */
static void vInsertBlockIntoFreeList(BlockControl_t *pxBlockToFree)
{
    if ((pxBlockToFree == NULL) || !bIsAddressInHeap(pxBlockToFree)) {
        return;
    }

    /* 标记块为空闲 */
    vMarkBlockFree(pxBlockToFree);

    /* 链表为空，直接作为头节点 */
    if (pxFreeList == NULL) {
        pxBlockToFree->pxPreviousFreeBlock = NULL;
        pxBlockToFree->pxNextFreeBlock = NULL;
        pxFreeList = pxBlockToFree;
        return;
    }

    /* 按地址递增排序插入 */
    if (pxBlockToFree < pxFreeList) {
        /* 插入到链表头部 */
        pxBlockToFree->pxPreviousFreeBlock = NULL;
        pxBlockToFree->pxNextFreeBlock = pxFreeList;
        pxFreeList->pxPreviousFreeBlock = pxBlockToFree;
        pxFreeList = pxBlockToFree;
    } else {
        heap_size_t xMaxIterations = 0;
        BlockControl_t *pxCurrentBlock = pxFreeList;

        /* 找到插入位置：当前块 < 待插入块 < 下一个块，且不越界 */
        while (xMaxIterations < (xHeapTotalSize / CONFIG_ALIGN_BYTES)) {
            BlockControl_t *pxNext = pxCurrentBlock->pxNextFreeBlock;
            /* 插入条件: 下一个块为空，或待插入块在当前块和下一个块之间 */
            if ((pxNext == NULL) || ((pxBlockToFree > pxCurrentBlock) && (pxBlockToFree < pxNext))) {
                break;
            }

            /* 下一个块非法，终止遍历 */
            if ((pxNext != NULL) && (!bIsAddressInHeap(pxNext) || (pxNext <= pxCurrentBlock))) {
                break;
            }

            pxCurrentBlock = pxNext;
            xMaxIterations++;
        }

        /* 插入到当前块之后 */
        pxBlockToFree->pxPreviousFreeBlock = pxCurrentBlock;
        pxBlockToFree->pxNextFreeBlock = pxCurrentBlock->pxNextFreeBlock;
        if (pxCurrentBlock->pxNextFreeBlock != NULL) {
            pxCurrentBlock->pxNextFreeBlock->pxPreviousFreeBlock = pxBlockToFree;
        }

        pxCurrentBlock->pxNextFreeBlock = pxBlockToFree;
    }
}

/* 释放块时合并相邻空闲块(上邻+下邻) */
static void vMergeAdjacentBlocks(BlockControl_t *pxBlockToFree)
{
    if ((pxBlockToFree == NULL) || !bIsAddressInHeap(pxBlockToFree)) {
        return;
    }

    BlockControl_t *pxNextBlock = pxBlockToFree->pxNextFreeBlock;
    BlockControl_t *pxPreviousBlock = pxBlockToFree->pxPreviousFreeBlock;
    uint8_t *pucCurrentBlockEnd = (uint8_t *)pxBlockToFree + BLOCK_TOTAL_SIZE(pxBlockToFree);

    /* 1.合并下邻块(下一个块地址 == 当前块结束地址，且为空闲块、地址合法) */
    if ((pxNextBlock != NULL) && !bIsBlockAllocated(pxNextBlock) && bIsAddressInHeap(pxNextBlock)) {
        if ((uint8_t *)pxNextBlock == pucCurrentBlockEnd) {
            /* 合并下邻块: 当前块用户数据大小 += 下邻块总大小 */
            pxBlockToFree->xUserDataSize += BLOCK_TOTAL_SIZE(pxNextBlock);

            /* 从链表中移除下邻块 */
            pxBlockToFree->pxNextFreeBlock = pxNextBlock->pxNextFreeBlock;
            if (pxNextBlock->pxNextFreeBlock != NULL) {
                pxNextBlock->pxNextFreeBlock->pxPreviousFreeBlock = pxBlockToFree;
            }

            /* 清零下邻块，避免野指针 */
            memset(pxNextBlock, 0, sizeof(BlockControl_t));
        }
    }

    /* 2.合并上邻块(上一个块结束地址 == 当前块地址，且为空闲块、地址合法) */
    if ((pxPreviousBlock != NULL) && !bIsBlockAllocated(pxPreviousBlock) && bIsAddressInHeap(pxPreviousBlock)) {
        uint8_t *pucPreviousBlockEnd = (uint8_t *)pxPreviousBlock + BLOCK_TOTAL_SIZE(pxPreviousBlock);
        if (pucPreviousBlockEnd == (uint8_t *)pxBlockToFree) {
            /* 合并上邻块: 上邻块用户数据大小 += 当前块总大小 */
            pxPreviousBlock->xUserDataSize += BLOCK_TOTAL_SIZE(pxBlockToFree);

            /* 从链表中移除当前块 */
            pxPreviousBlock->pxNextFreeBlock = pxBlockToFree->pxNextFreeBlock;
            if (pxBlockToFree->pxNextFreeBlock != NULL) {
                pxBlockToFree->pxNextFreeBlock->pxPreviousFreeBlock = pxPreviousBlock;
            }

            /* 清零当前块，避免野指针 */
            memset(pxBlockToFree, 0, sizeof(BlockControl_t));
        }
    }
}

/**
 * 函数名称: bsp_mem_heap_size
 * 功能描述: 获取堆大小(单位: 字节)
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 返回堆大小(单位: 字节)
 */
heap_size_t bsp_mem_size(void)
{
    return CONFIG_HEAP_SIZE;
}

/**
 * 函数名称: bsp_mem_remain
 * 功能描述: 获取堆剩余可用字节数(用户可分配的总大小)
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 返回堆剩余可用字节数
 */
heap_size_t bsp_mem_remain(void)
{
    if (!bHeapInitialized) {
        return CONFIG_HEAP_SIZE;
    }

    return xFreeMemorySize;
}

/**
 * 函数名称: bsp_mem_free
 * 功能描述: 内存释放
 * 输入参数: pv -- 指向需要释放的内存的指针
 * 输出参数: 无
 * 返回说明: 无
 */
void bsp_mem_free(void *pv)
{
    /* 1.空指针直接返回 */
    if (pv == NULL) {
        return;
    }

    /* 如果堆未初始化，说明没有分配过内存，直接返回 */
    if (!bHeapInitialized) {
        return;
    }

    if (!bIsAddressInHeap(pv)) {
        return;
    }

    /* 2.计算控制头地址(用户地址 - 控制头大小) */
    BlockControl_t *pxBlockToFree = (BlockControl_t *)((uint8_t *)pv - sizeof(BlockControl_t));

    /* 3.边界检查(防止非法地址释放) */
    if (!bIsAddressInHeap(pxBlockToFree)
        || ((uint8_t *)pxBlockToFree + BLOCK_TOTAL_SIZE(pxBlockToFree) > pucHeapEnd)
        || !bIsBlockAllocated(pxBlockToFree))
    {
        return;
    }

    /* 4.按地址有序插入空闲链表 */
    vInsertBlockIntoFreeList(pxBlockToFree);

    /* 5.合并相邻空闲块(减少内存碎片) */
    vMergeAdjacentBlocks(pxBlockToFree);

    /* 6.更新空闲内存统计 */
    vUpdateFreeMemorySize();
}

/**
 * 函数名称: bsp_mem_malloc
 * 功能描述: 内存分配
 * 输入参数: xSize -- 需要分配的字节数（用户期望的可用大小）
 * 输出参数: 无
 * 返回说明: 成功返回分配内存的地址指针，否则返回NULL
 */
void *bsp_mem_malloc(heap_size_t xSize)
{
    /* 1.首次调用时初始化内存池 */
    if (!bHeapInitialized) {
        vHeapInit();

        /* 初始化后再次检查，确保初始化成功 */
        if (!bHeapInitialized) {
            return NULL;
        }
    }

    /* 2.无效大小直接返回NULL */
    if (xSize == 0) {
        return NULL;
    }

    /* 3.对齐用户需求大小(最小为CONFIG_ALIGN_BYTES) */
    heap_size_t xRequiredUserDataSize = xAlignSize(xSize);

    /* 4.检查是否有足够空间 */
    if (xRequiredUserDataSize > xFreeMemorySize) {
        return NULL;
    }

    /* 5.查找最佳适配的空闲块 */
    BlockControl_t *pxBestFitBlock = pxFindBestFitBlock(xRequiredUserDataSize);
    if (pxBestFitBlock == NULL) {
        return NULL;
    }

    /* 6.分割块并返回用户可用地址 */
    void *pvReturn = pvSplitBlock(pxBestFitBlock, xRequiredUserDataSize);
    if (pvReturn == NULL) {}

    return pvReturn;
}

/**
 * 函数名称: bsp_mem_calloc
 * 功能描述: 内存分配并清零
 * 输入参数: xNum  -- 需分配的元素个数
 *           xSize -- 每个元素的字节数
 * 输出参数: 无
 * 返回说明: 成功返回分配内存的地址指针，否则返回NULL
 */
void *bsp_mem_calloc(heap_size_t xNum, heap_size_t xSize)
{
    heap_size_t xTotalSize = xNum * xSize;
    void *pv = bsp_mem_malloc(xTotalSize);
    if (pv != NULL) {
        memset(pv, 0, xTotalSize);
    }

    return pv;
}

/**
 * 函数名称: bsp_mem_realloc
 * 功能描述: 重新分配内存块
 * 输入参数: pv       -- 指向之前分配的内存块的指针
 *           xNewSize -- 新的内存块大小（用户期望的可用大小）
 * 输出参数: 无
 * 返回说明: 成功返回重新分配的内存地址指针，失败返回NULL（原始内存保持不变）
 */
void *bsp_mem_realloc(void *pv, heap_size_t xNewSize)
{
    /* 1.新大小为0等同于free(pv) */
    if (xNewSize == 0) {
        bsp_mem_free(pv);
        return NULL;
    }

    /* 2.原指针为NULL等同于malloc(xNewSize) */
    if (pv == NULL) {
        return bsp_mem_malloc(xNewSize);
    }

    /* 3.校验原指针合法性 */
    if (!bHeapInitialized) {
        /* 堆未初始化，说明这个指针不可能是有效的 */
        return NULL;
    }

    if (!bIsAddressInHeap(pv)) {
        return NULL;
    }

    /* 4.计算原块控制头和大小 */
    BlockControl_t *pxOldBlock = (BlockControl_t *)((uint8_t *)pv - sizeof(BlockControl_t));
    if (!bIsAddressInHeap(pxOldBlock)
        || ((uint8_t *)pxOldBlock + BLOCK_TOTAL_SIZE(pxOldBlock) > pucHeapEnd)
        || !bIsBlockAllocated(pxOldBlock))
    {
        return NULL;
    }
    heap_size_t xOldUserDataSize = pxOldBlock->xUserDataSize;

    /* 5.对齐新大小 */
    heap_size_t xNewUserDataSize = xAlignSize(xNewSize);

    /* 6.新大小 <= 原大小：无需重新分配，直接返回原指针 */
    if (xNewUserDataSize <= xOldUserDataSize) {
        return pv;
    }

    /* 7.无法扩展原块: 分配新块并拷贝数据 */
    void *pvNewBlock = bsp_mem_malloc(xNewSize);
    if (pvNewBlock != NULL) {
        /* 拷贝原数据（仅拷贝原用户数据大小） */
        memmove(pvNewBlock, pv, xOldUserDataSize);
        /* 释放原块 */
        bsp_mem_free(pv);
    }

    return pvNewBlock;
}
