#ifndef DATA_QUEUE_INCLUDE
#define DATA_QUEUE_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

#include "main.h"

/* 雷达数据帧队列大小 */
#define CONFIG_DATA_QUEUE_SIZE      (5)

/* 最多数据字节数 */
#define CONFIG_DATAQ_MAX_BYTES      CONFIG_USART_RECV_MAX

/* 定义数据帧队列 */
typedef struct {
    uint8_t  data[CONFIG_DATA_QUEUE_SIZE][CONFIG_DATAQ_MAX_BYTES];  /* 数据帧 */
    uint32_t sizes[CONFIG_DATA_QUEUE_SIZE];                         /* 存储每个帧的实际大小 */
    uint16_t front;                                                 /* 队首指针 */
    uint16_t rear;                                                  /* 队尾指针 */
    uint16_t count;                                                 /* 当前队列中的元素数量 */
} DataFrameQueueType;

/**
 * 函数名称: data_queue_init
 * 功能描述: 数据帧队列初始化
 * 输入参数: handle -- 队列句柄
 * 输出参数: handle -- 队列句柄
 * 返回说明: 成功返回true，失败返回false
 * 其他说明: 无
 */
bool data_queue_init(DataFrameQueueType *handle);

/**
 * 函数名称: data_queue_clear
 * 功能描述: 数据帧队列清理
 * 输入参数: handle -- 队列句柄
 * 输出参数: handle -- 队列句柄
 * 返回说明: 成功返回true，失败返回false
 * 其他说明: 无
 */
const bool data_queue_clear(DataFrameQueueType *handle);

/**
 * 函数名称: data_queue_items
 * 功能描述: 返回当前数据帧队列中元素数量
 * 输入参数: handle -- 队列句柄
 * 输出参数: handle -- 队列句柄
 * 返回说明: 成功返回数据帧队列中元素数量
 * 其他说明: 无
 */
const uint16_t data_queue_items(DataFrameQueueType *handle);

/**
 * 函数名称: data_queue_is_full
 * 功能描述: 检查队列是否为满
 * 输入参数: handle -- 队列句柄
 * 输出参数: handle -- 队列句柄
 * 返回说明: 队列为满则返回true，否则返回false
 * 其他说明: 无
 */
const bool data_queue_is_full(DataFrameQueueType *handle);

/**
 * 函数名称: data_queue_is_empty
 * 功能描述: 检查队列是否为空
 * 输入参数: handle -- 队列句柄
 * 输出参数: handle -- 队列句柄
 * 返回说明: 队列为空则返回true，否则返回false
 * 其他说明: 无
 */
const bool data_queue_is_empty(DataFrameQueueType *handle);

/**
 * 函数名称: data_queue_dequeue
 * 功能描述: 数据帧出队
 * 输入参数: handle -- 队列句柄
 * 输出参数: handle -- 队列句柄
 *           frame  -- 出队数据存储缓存
 *           bytes  -- 出队数据字节数
 * 返回说明: 出队成功返回true，否则返回false
 * 其他说明: 无
 */
const bool data_queue_dequeue(DataFrameQueueType *handle, uint8_t *frame, uint32_t *bytes);

/**
 * 函数名称: data_queue_enqueue
 * 功能描述: 数据帧入队
 * 输入参数: handle -- 队列句柄
 *           frame  -- 雷达数据帧
 *           bytes  -- 数据帧字节数
 * 输出参数: handle -- 队列句柄
 * 返回说明: 入队成功返回true，否则返回false
 * 其他说明: 无
 */
const bool data_queue_enqueue(DataFrameQueueType *handle, const uint8_t *frame, uint32_t bytes);

#if defined(__cplusplus)
}
#endif

#endif
