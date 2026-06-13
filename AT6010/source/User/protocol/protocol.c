#include "protocol.h"

#define WAVE_BAND_TYPE          RADAR_BAND_60GHz
#define CHIP_VENDOR_TYPE        CHIP_VENDOR_AIRTOUCH

static int udsf_normal_frame(const void *frame, const uint32_t bytes);
static int udsf_send_ifproto_bframe(const uint8_t cmd, const void *frame, const uint32_t bytes);
static int udsf_send_ifproto_sframe(const uint8_t cmd, const uint8_t *frame, const uint8_t bytes);

/* 默认操作结构体实例 */
static const struct husart_ops uart_proto_ops = {
    .send_frame    = udsf_normal_frame,
    .send_ifsframe = udsf_send_ifproto_sframe,
    .send_ifbframe = udsf_send_ifproto_bframe,
};

/**
 * 函数名称: husart
 * 功能描述: 获取串口协议句柄
 * 输入参数: 无
 * 输出参数: 无
 * 返回说明: 返回串口协议句柄
 * 其他说明: 无
 */
const struct husart_ops *husart(void)
{
    return (const struct husart_ops *)&uart_proto_ops;
}

/**
 * 函数名称: udsf_normal_frame
 * 功能描述: 发送参数小数据帧
 * 输入参数: frame -- 参数数据缓存
 *           bytes -- 参数数据字节数
 * 输出参数: 无
 * 返回说明: 成功返回发送的字节数，失败返回0
 */
static int udsf_normal_frame(const void *frame, const uint32_t bytes)
{
    return bsp_comm_frame(frame, bytes);
}

/**
 * 函数名称: udsf_send_ifproto_sframe
 * 功能描述: 发送参数小数据帧
 * 输入参数: cmd   -- 指令码
 *           frame -- 参数数据缓存
 *           bytes -- 参数数据字节数
 * 输出参数: 无
 * 返回说明: 成功返回发送的字节数，失败返回0
 */
static int udsf_send_ifproto_sframe(const uint8_t cmd, const uint8_t *frame, const uint8_t bytes)
{
    if ((frame == NULL) || (bytes <= 0)) {
        return 0;
    }

    uint8_t index = 0;
    uint8_t buffer[bytes+IFPROTO_PACKED_SIZE];

    memset(buffer, 0x00, sizeof(buffer));
    buffer[0x00] = IFPROTO_FRAME_HEAD & 0xFF;
    buffer[0x01] = (IFPROTO_FRAME_HEAD >> 8) & 0xFF;
    buffer[0x02] = (IFPROTO_FRAME_HEAD >> 16) & 0xFF;
    buffer[0x03] = (IFPROTO_FRAME_HEAD >> 24) & 0xFF;
    buffer[0x04] = cmd;
    buffer[0x05] = WAVE_BAND_TYPE;
    buffer[0x06] = CHIP_VENDOR_TYPE;
    buffer[0x07] = 0x00;
    buffer[0x08] = bytes;
    buffer[0x09] = 0x00;
    buffer[0x0A] = 0x00;
    buffer[0x0B] = 0x00;
    index += 12;

    for (uint8_t i = 0; i < bytes; i++) {
        buffer[index++] = frame[i];
    }

    buffer[index++] = IFPROTO_FRAME_TAIL & 0xFF;
    buffer[index++] = (IFPROTO_FRAME_TAIL >> 8) & 0xFF;
    buffer[index++] = (IFPROTO_FRAME_TAIL >> 16) & 0xFF;
    buffer[index++] = (IFPROTO_FRAME_TAIL >> 24) & 0xFF;

    return bsp_comm_frame(buffer, sizeof(buffer));
}

/**
 * 函数名称: udsf_send_ifproto_frame
 * 功能描述: 发送参数数据帧
 * 输入参数: cmd   -- 指令码
 *           frame -- 参数数据缓存
 *           bytes -- 参数数据字节数
 * 输出参数: 无
 * 返回说明: 成功返回发送的字节数，失败返回0
 */
static int udsf_send_ifproto_bframe(const uint8_t cmd, const void *frame, const uint32_t bytes)
{
    if ((frame == NULL) || (bytes <= 0)) {
        return 0;
    }

    int ret1 = 0, ret2 = 0, ret3 = 0;
    uint32_t tailer = IFPROTO_FRAME_TAIL;
    uint8_t header[IFPROTO_PACKED_SIZE-4];

    memset(header, 0x00, sizeof(header));
    header[0x00] = IFPROTO_FRAME_HEAD & 0xFF;
    header[0x01] = (IFPROTO_FRAME_HEAD >> 8) & 0xFF;
    header[0x02] = (IFPROTO_FRAME_HEAD >> 16) & 0xFF;
    header[0x03] = (IFPROTO_FRAME_HEAD >> 24) & 0xFF;
    header[0x04] = cmd;
    header[0x05] = WAVE_BAND_TYPE;
    header[0x06] = CHIP_VENDOR_TYPE;
    header[0x07] = 0x00;
    header[0x08] = bytes & 0xFF;
    header[0x09] = (bytes >> 8) & 0xFF;
    header[0x0A] = (bytes >> 16) & 0xFF;
    header[0x0B] = (bytes >> 24) & 0xFF;

    ret1 = bsp_comm_frame((const void *)&header, sizeof(header));
    if (ret1 != 0) {
        ret2 = bsp_comm_frame((const void *)frame, bytes);
        if (ret2 != 0) {
            ret3 = bsp_comm_frame((const void *)&tailer, sizeof(tailer));
        }
    }

    return (ret1 + ret2 + ret3);
}
