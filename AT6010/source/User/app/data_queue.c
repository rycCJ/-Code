#include "data_queue.h"

/**
 * 函数名称: data_queue_init
 * 功能描述: 数据帧队列初始化
 * 输入参数: handle -- 队列句柄
 * 输出参数: handle -- 队列句柄
 * 返回说明: 成功返回0，失败返回-1
 * 其他说明: 无
 */
bool data_queue_init(DataFrameQueueType *handle)
{
    if (handle == NULL) {
        return false;
    }

    handle->rear = 0;
    handle->front = 0;
    handle->count = 0;
    memset(handle->sizes, 0x00, sizeof(handle->sizes));
    return true;
}

/**
 * 函数名称: data_queue_clear
 * 功能描述: 数据帧队列清理
 * 输入参数: handle -- 队列句柄
 * 输出参数: handle -- 队列句柄
 * 返回说明: 成功返回true，失败返回false
 * 其他说明: 无
 */
const bool data_queue_clear(DataFrameQueueType *handle)
{
    if (handle == NULL) {
        return false;
    }

    handle->rear = 0;
    handle->count = 0;
    handle->front = 0;
    memset(handle->sizes, 0x00, sizeof(handle->sizes));
    return true;
}

/**
 * 函数名称: data_queue_items
 * 功能描述: 返回当前数据帧队列中元素数量
 * 输入参数: handle -- 队列句柄
 * 输出参数: handle -- 队列句柄
 * 返回说明: 成功返回数据帧队列中元素数量
 * 其他说明: 无
 */
const uint16_t data_queue_items(DataFrameQueueType *handle)
{
    if (handle == NULL) {
        return 0;
    }

    uint16_t count = 0;
    count = handle->count;
    return count;
}

/**
 * 函数名称: data_queue_is_full
 * 功能描述: 检查队列是否为满
 * 输入参数: handle -- 队列句柄
 * 输出参数: handle -- 队列句柄
 * 返回说明: 队列为满则返回true，否则返回false
 * 其他说明: 无
 */
const bool data_queue_is_full(DataFrameQueueType *handle)
{
    if (handle == NULL) {
        return true;
    }

    return handle->count == CONFIG_DATA_QUEUE_SIZE;
}

/**
 * 函数名称: data_queue_is_empty
 * 功能描述: 检查队列是否为空
 * 输入参数: handle -- 队列句柄
 * 输出参数: handle -- 队列句柄
 * 返回说明: 队列为空则返回true，否则返回false
 * 其他说明: 无
 */
const bool data_queue_is_empty(DataFrameQueueType *handle)
{
    if (handle == NULL) {
        return true;
    }

    bool is_empty = false;
    is_empty = handle->count == 0;
    return is_empty;
}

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
const bool data_queue_dequeue(DataFrameQueueType *handle, uint8_t *frame, uint32_t *bytes)
{
    if ((frame == NULL) || (handle == NULL)) {
        return false;
    }

    if (handle->count == 0) {
        return false;
    }

    if ((handle->sizes[handle->front] == 0) || (handle->sizes[handle->front] > CONFIG_DATAQ_MAX_BYTES)) {
        handle->sizes[handle->front] = 0;
        handle->front = (handle->front + 1) % CONFIG_DATA_QUEUE_SIZE;
        if (handle->count > 0) {
            handle->count--;
        }

        return false;
    }

    memcpy(frame, handle->data[handle->front], handle->sizes[handle->front]);
    if (bytes) {
        *bytes = handle->sizes[handle->front];
    }

    handle->front = (handle->front + 1) % CONFIG_DATA_QUEUE_SIZE;
    handle->count--;
    return true;
}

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
const bool data_queue_enqueue(DataFrameQueueType *handle, const uint8_t *frame, uint32_t bytes)
{
    if ((bytes > CONFIG_DATAQ_MAX_BYTES) || (frame == NULL) || (bytes == 0) || (handle == NULL)) {
        return false;
    }

    if (handle->count >= CONFIG_DATA_QUEUE_SIZE) {
        return false;
    }

    memcpy(handle->data[handle->rear], frame, bytes);
    handle->sizes[handle->rear] = bytes;
    handle->rear = (handle->rear + 1) % CONFIG_DATA_QUEUE_SIZE;
    handle->count++;
    return true;
}
