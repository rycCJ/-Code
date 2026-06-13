#include "bsp.h"

static void preproc_rdata_frame(void *dframe) __attribute__((unused));
static void preproc_1dfft_frame(void *dframe) __attribute__((unused));
static void preproc_2dfft_frame(void *dframe) __attribute__((unused));

/* 预处理原始数据 */
static void preproc_rdata_frame(void *dframe)
{
    // int16_t (*frame)[CONFIG_RAMP_CHIRPS][CONFIG_RAMP_POINTS][CONFIG_RAMP_RXNUM] = (int16_t (*)[CONFIG_RAMP_CHIRPS][CONFIG_RAMP_POINTS][CONFIG_RAMP_RXNUM])dframe;
}

/* 预处理1DFFT数据 */
static void preproc_1dfft_frame(void *dframe)
{
    // int16_t (*frame)[CONFIG_RAMP_RXNUM][CONFIG_RAMP_RNGBIN][CONFIG_RAMP_CHIRPS][2] = (int16_t (*)[CONFIG_RAMP_RXNUM][CONFIG_RAMP_RNGBIN][CONFIG_RAMP_CHIRPS][2])dframe;
}

/* 预处理2DFFT数据 */
static void preproc_2dfft_frame(void *dframe)
{
    // int16_t (*frame)[CONFIG_RAMP_RXNUM][CONFIG_RAMP_RNGBIN][CONFIG_RAMP_CHIRPS][2] = (int16_t (*)[CONFIG_RAMP_RXNUM][CONFIG_RAMP_RNGBIN][CONFIG_RAMP_CHIRPS][2])dframe;
}
