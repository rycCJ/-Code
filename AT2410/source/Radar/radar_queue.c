#include "radar_queue.h"

/**
 * 函数名称: data_queue_init
 * 功能描述: 数据帧队列初始化
 * 输入参数: handle -- 队列句柄
 *           dbytes -- 帧数据大小
 * 输出参数: handle -- 队列句柄
 * 返回说明: 成功返回true，失败返回false
 * 其他说明: 无
 */
bool data_queue_init(DataFrameQueueType *handle, const uint32_t dbytes)
{
    if ((handle == NULL) || (dbytes == 0)) {
        return false;
    }

    /* 初始化结构体 */
    memset(handle, 0x00, sizeof(DataFrameQueueType));

    /* 为每个数据帧分配内存 */
    for (uint8_t i = 0; i < CONFIG_DQUEUE_SIZE; ++i) {
        handle->data[i] = bsp_mem_malloc(dbytes);
        if (handle->data[i] == NULL) {
            /* 分配失败，释放之前分配的内存 */
            data_queue_clear(handle);
            return false;
        }

        /* 初始大小为0 */
        handle->sizes[i] = 0;
    }

    handle->rear = 0;
    handle->front = 0;
    handle->count = 0;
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

    /* 释放所有已分配的内存 */
    for (uint8_t i = 0; i < CONFIG_DQUEUE_SIZE; ++i) {
        if (handle->data[i] != NULL) {
            bsp_mem_free(handle->data[i]);
            handle->data[i] = NULL;
            handle->sizes[i] = 0;
        }
    }

    handle->rear = 0;
    handle->front = 0;
    handle->count = 0;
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
    return handle != NULL ? handle->count : 0;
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
        /* 认为NULL句柄是满的，避免误操作 */
        return true;
    }

    return (handle->count >= CONFIG_DQUEUE_SIZE);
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
        /* 认为NULL句柄是空的，避免误操作 */
        return true;
    }

    return (handle->count == 0);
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
const bool data_queue_dequeue(DataFrameQueueType *handle, void *frame, uint32_t *bytes)
{
    if ((handle == NULL) || (frame == NULL) || (bytes == NULL)) {
        return false;
    }

    if (data_queue_is_empty(handle)) {
        *bytes = 0;
        return false;
    }

    /* 获取队首数据 */
    void *src_frame = handle->data[handle->front];
    uint32_t frame_size = handle->sizes[handle->front];

    /* 复制数据到输出缓冲区 */
    if ((src_frame != NULL) && (frame_size > 0)) {
        memcpy(frame, src_frame, frame_size);
        *bytes = frame_size;

        /* 清空队列中的该数据帧 */
        // memset(src_frame, 0x00, frame_size);
        handle->sizes[handle->front] = 0;
    } else {
        *bytes = 0;
        return false;
    }

    /* 更新队首指针和计数 */
    handle->front = (handle->front + 1) % CONFIG_DQUEUE_SIZE;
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
const bool data_queue_enqueue(DataFrameQueueType *handle, const void *frame, const uint32_t bytes)
{
    if ((handle == NULL) || (frame == NULL) || (bytes == 0)) {
        return false;
    }

    if (data_queue_is_full(handle)) {
        return false;
    }

    /* 检查队列中的数据缓冲区是否有效 */
    if (handle->data[handle->rear] == NULL) {
        return false;
    }

    /* 复制数据到队尾 */
    memcpy(handle->data[handle->rear], frame, bytes);
    handle->sizes[handle->rear] = bytes;

    /* 更新队尾指针和计数 */
    handle->rear = (handle->rear + 1) % CONFIG_DQUEUE_SIZE;
    handle->count++;

    return true;
}
