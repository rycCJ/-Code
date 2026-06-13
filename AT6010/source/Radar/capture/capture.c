#include "bsp.h"

#define AT_MAX_SUBFRAME         (8)
#define AT_MAX_NUM_VTRX         (16)
#define INFOHAND_FRAME_HEAD     (0x55AA55BB)
#define INFOHAND_FRAME_TAIL     (0x55CC55DD)

/* 丰海传输帧头结构 */
typedef struct {
    uint32_t fhead;             /* 帧头(0x55AA55BB) */
    uint32_t findex;            /* 雷达推送帧索引 */
    uint16_t cpack;             /* 当前包序号 */
    uint16_t tpack;             /* 总数据包数 */
    uint8_t  dtype;             /* 数据帧类型(0:int16_t双极性ADC; 1:时域伪浮点; 2:1DFFT伪浮点; 3:2DFFT伪浮点; 4:CFAR; 5:点云) */
    uint8_t  santx;             /* 采样天线数 */
    uint16_t crc16;             /* 数据源CRC16 */
    uint16_t points;            /* 采样点数据 */
    uint16_t chrips;            /* 采样chirp数或保留的range-bin数 */
    uint32_t dbytes;            /* 采样数据源字节数 */
} if_frame_head_t;

/* 丰海科技真尾结构 */
typedef struct {
    uint32_t ftail;             /* 帧尾(0x55CC55DD) */
} if_frame_tail_t;

#pragma pack(1)
/* 隔空子帧帧信息 */
typedef struct {
    uint16_t numChirpPerSubFrame;
    uint16_t numSamplePerChirpForOneAnt;
    uint16_t recommend1DFFTSize;
    uint16_t recommend2DFFTSize;
    uint32_t samplingRate;
    uint16_t startFreqSmart;
    uint16_t sweepFreq100kHz;
    uint16_t timeUnit;
    uint16_t upTime;
    uint16_t dnTime;
    uint16_t idTime;
    uint16_t sfIntervalTime;
    uint16_t styleInfo;
} at_subfrm_info_t;

/* 隔空传输帧头结构 */
typedef struct {
    uint16_t         syncBound;
    uint8_t          version;
    uint8_t          flag;
    uint16_t         hwId;
    uint16_t         swId;
    uint32_t         rxSubFrameId;
    uint8_t          numTxAnt;
    uint8_t          numRxAnt;
    uint8_t          numVTRX;
    uint8_t          numSubFrame;
    uint8_t          recommend_ts_exclusiveThreshold;
    uint8_t          recommend_algo;
    uint8_t          frameInterval;
    uint8_t          errorCode;
    uint8_t          stepRxH[AT_MAX_NUM_VTRX];
    uint8_t          stepRxV[AT_MAX_NUM_VTRX];
    int8_t           fovHmin;
    int8_t           fovHmax;
    int8_t           fovVmin;
    int8_t           fovVmax;
    at_subfrm_info_t subfrm[AT_MAX_SUBFRAME];
} at_frame_head_t;
#pragma pack()

static uint16_t udsf_convert_freq_freqsmart(uint32_t freqInMHz) __attribute__((unused));
static void udsf_xfer_infohand_radar_frame(const void *frame, const radar_probe_info_t *info) __attribute__((unused));
static void udsf_xfer_airtouch_radar_frame(const void *frame, const radar_probe_info_t *info) __attribute__((unused));
static void udsf_xfer_capture_radar_frame(const uint8_t proto, const void *frame, const radar_probe_info_t *info) __attribute__((unused));

static uint16_t udsf_convert_freq_freqsmart(uint32_t freqInMHz)
{
    return (freqInMHz < 20000u) ? (freqInMHz) : ((freqInMHz - 20000u) / 2 + 20000u);
}

/**
 * 函数名称: udsf_xfer_infohand_radar_frame
 * 功能描述: 按丰海协议传输雷达数据帧
 * 输入参数: frame -- 数据帧缓存指针
 *           info  -- 数据帧信息
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
static void udsf_xfer_infohand_radar_frame(const void *frame, const radar_probe_info_t *info)
{
    if ((frame == NULL) || (info == NULL)) {
        return;
    }

    /* 1.填充协议数据帧头和帧尾 */
    if_frame_tail_t tailer;
    if_frame_head_t header;
    tailer.ftail = INFOHAND_FRAME_TAIL;
    header.fhead = INFOHAND_FRAME_HEAD;
    header.findex = bsp_ticks();
    header.cpack = 1;
    header.tpack = 1;
    if (info->ctype == DTYPE_RDATA) {
        header.dtype = 0;
    } else {
        header.dtype = info->ctype;
    }
    header.santx = info->rxants;
    header.crc16 = 0;
    header.points = info->points;
    header.chrips = info->chirps;
    header.dbytes = (info->ctype == DTYPE_RDATA) ? info->bytes_if : (info->ctype == DTYPE_1DFFT) ? info->bytes_1d : info->bytes_2d;

    /* 2.传输帧头 */
    if (bsp_comm_frame((const void *)&header, sizeof(header))) {
        /* 3.传输数据帧 */
        if (bsp_comm_frame((const void *)frame, header.dbytes)) {
            /* 4.传输帧尾 */
            bsp_comm_frame((const void *)&tailer, sizeof(tailer));
        }
    }
}

/**
 * 函数名称: udsf_xfer_airtouch_radar_frame
 * 功能描述: 按隔空协议传输雷达数据帧
 * 输入参数: frame -- 数据帧缓存指针
 *           info  -- 数据帧信息
 * 输出参数: 无
 * 返回说明: 无
 * 其他说明: 无
 */
static void udsf_xfer_airtouch_radar_frame(const void *frame, const radar_probe_info_t *info)
{
    if ((frame == NULL) || (info == NULL)) {
        return;
    }

    /* 1.填充协议数据帧头 */
    uint8_t prf_id = 0;
    at_frame_head_t header;
    static uint32_t subfrmId = 0;
    header.syncBound = 0x7FFF;
    header.version = 2;
    header.flag = info->ctype == DTYPE_RDATA ? (1<<5) : (1<<5) | (1<<1) | (1<<6);
    header.hwId = 60;
    header.swId = 2118;
    header.rxSubFrameId = subfrmId++;
    header.numTxAnt = 1;
    header.numRxAnt = info->rxants;
    header.numVTRX = info->rxants;
    header.numSubFrame = 1;
    header.recommend_ts_exclusiveThreshold = 255;
    header.recommend_algo = 0;
    header.frameInterval = 25;
    header.errorCode = 0;
    for (int32_t i = 0; i < (AT_MAX_NUM_VTRX * 2 / 4); i++) {
        header.stepRxH[i] = 0;
    }
    header.stepRxH[1] = 0;
    header.fovHmin = -60;
    header.fovHmax = 60;
    header.fovVmin = -60;
    header.fovVmax = 60;
    header.subfrm[prf_id].numChirpPerSubFrame = info->chirps;
    header.subfrm[prf_id].numSamplePerChirpForOneAnt = info->points;
    header.subfrm[prf_id].recommend1DFFTSize = 0;
    header.subfrm[prf_id].recommend2DFFTSize = 0;
    header.subfrm[prf_id].sweepFreq100kHz = 10000;
    header.subfrm[prf_id].samplingRate = 10000000;
    header.subfrm[prf_id].startFreqSmart = udsf_convert_freq_freqsmart(61000);
    header.subfrm[prf_id].timeUnit = 2;
    header.subfrm[prf_id].upTime = 3000;
    header.subfrm[prf_id].dnTime = 1000;
    header.subfrm[prf_id].idTime = 1000;
    header.subfrm[prf_id].sfIntervalTime = 100;
    header.subfrm[prf_id].styleInfo = 0;

    uint32_t dbytes = (info->ctype == DTYPE_RDATA) ? info->bytes_if : (info->ctype == DTYPE_1DFFT) ? info->bytes_1d : info->bytes_2d;

    /* 2.传输帧头 */
    if (bsp_comm_frame((const void *)&header, sizeof(header))) {
        /* 3.传输数据帧 */
        bsp_comm_frame((const void *)frame, dbytes);
    }
}

/* 采集传输雷达数据帧 */
static void udsf_xfer_capture_radar_frame(const uint8_t proto, const void *frame, const radar_probe_info_t *info)
{
    if (proto == CAPTURE_PROTO_IF) {
        udsf_xfer_infohand_radar_frame(frame, info);
    } else if (proto == CAPTURE_PROTO_AT) {
        udsf_xfer_airtouch_radar_frame(frame, info);
    }
}
