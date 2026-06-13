#ifndef _CHIRP_H_
#define _CHIRP_H_

#include "globals_macro.h"

#define REG_CHIRP_BASE            0x40012800

typedef struct
{
    REG32        c0;    // 0x0
    REG32        c1;    // 0x4
    REG32        c2;    // 0x8
    REG32        c3;    // 0xc
    REG32        c4;    // 0x10
    REG32        c5;    // 0x14
    REG32        c6;    // 0x18
    REG32        c7;    // 0x1c
    REG32        p2_c0;    // 0x20
    REG32        p2_c1;    // 0x24
    REG32        p2_c2;    // 0x28
    REG32        p2_c3;    // 0x2c
    REG32        p2_c4;    // 0x30
    REG32        p2_c5;    // 0x34
    REG32        p2_c6;    // 0x38
    REG32        p2_c7;    // 0x3c
    REG32        p3_c0;    // 0x40
    REG32        p3_c1;    // 0x44
    REG32        p3_c2;    // 0x48
    REG32        p3_c3;    // 0x4c
    REG32        p3_c4;    // 0x50
    REG32        p3_c5;    // 0x54
    REG32        p3_c6;    // 0x58
    REG32        p3_c7;    // 0x5c
    REG32        p4_c0;    // 0x60
    REG32        p4_c1;    // 0x64
    REG32        p4_c2;    // 0x68
    REG32        p4_c3;    // 0x6c
    REG32        p4_c4;    // 0x70
    REG32        p4_c5;    // 0x74
    REG32        p4_c6;    // 0x78
    REG32        p4_c7;    // 0x7c
    REG32        p5_c0;    // 0x80
    REG32        p5_c1;    // 0x84
    REG32        p5_c2;    // 0x88
    REG32        p5_c3;    // 0x8c
    REG32        p5_c4;    // 0x90
    REG32        p5_c5;    // 0x94
    REG32        p5_c6;    // 0x98
    REG32        p5_c7;    // 0x9c
    REG32        p6_c0;    // 0xa0
    REG32        p6_c1;    // 0xa4
    REG32        p6_c2;    // 0xa8
    REG32        p6_c3;    // 0xac
    REG32        p6_c4;    // 0xb0
    REG32        p6_c5;    // 0xb4
    REG32        p6_c6;    // 0xb8
    REG32        p6_c7;    // 0xbc
    REG32        p7_c0;    // 0xc0
    REG32        p7_c1;    // 0xc4
    REG32        p7_c2;    // 0xc8
    REG32        p7_c3;    // 0xcc
    REG32        p7_c4;    // 0xd0
    REG32        p7_c5;    // 0xd4
    REG32        p7_c6;    // 0xd8
    REG32        p7_c7;    // 0xdc
    REG32        p8_c0;    // 0xe0
    REG32        p8_c1;    // 0xe4
    REG32        p8_c2;    // 0xe8
    REG32        p8_c3;    // 0xec
    REG32        p8_c4;    // 0xf0
    REG32        p8_c5;    // 0xf4
    REG32        p8_c6;    // 0xf8
    REG32        p8_c7;    // 0xfc
} HWP_CHIRP_T;

#define hwp_chirp        ((HWP_CHIRP_T*)REG_CHIRP_BASE)

// 0x0, c0
#define C0_START_FREQ_POS        0
#define C0_START_FREQ_RST        0x0
#define C0_START_FREQ_MSK        ( 0xffffffff << 0 )
#define C0_START_FREQ(x)          ( (x & 0xffffffff) << 0 )

// 0x4, c1
#define C1_RISE_STEP_TIME_POS        16
#define C1_RISE_STEP_TIME_RST        0x0
#define C1_RISE_STEP_TIME_MSK        ( 0xffff << 16 )
#define C1_RISE_STEP_TIME(x)          ( (x & 0xffff) << 16 )
#define C1_NUM_CHIRP_POS        0
#define C1_NUM_CHIRP_RST        0x0
#define C1_NUM_CHIRP_MSK        ( 0xffff << 0 )
#define C1_NUM_CHIRP(x)          ( (x & 0xffff) << 0 )

// 0x8, c2
#define C2_RISE_NUM_STEP_POS        16
#define C2_RISE_NUM_STEP_RST        0x0
#define C2_RISE_NUM_STEP_MSK        ( 0xffff << 16 )
#define C2_RISE_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define C2_RISE_STEP_FREQ_POS        0
#define C2_RISE_STEP_FREQ_RST        0x0
#define C2_RISE_STEP_FREQ_MSK        ( 0xffff << 0 )
#define C2_RISE_STEP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0xc, c3
#define C3_FALL_STEP_FREQ_POS        16
#define C3_FALL_STEP_FREQ_RST        0x0
#define C3_FALL_STEP_FREQ_MSK        ( 0xffff << 16 )
#define C3_FALL_STEP_FREQ(x)          ( (x & 0xffff) << 16 )
#define C3_FALL_STEP_TIME_POS        0
#define C3_FALL_STEP_TIME_RST        0x0
#define C3_FALL_STEP_TIME_MSK        ( 0xffff << 0 )
#define C3_FALL_STEP_TIME(x)          ( (x & 0xffff) << 0 )

// 0x10, c4
#define C4_HPF_CONFIG_POS        16
#define C4_HPF_CONFIG_RST        0x0
#define C4_HPF_CONFIG_MSK        ( 0xffff << 16 )
#define C4_HPF_CONFIG(x)          ( (x & 0xffff) << 16 )
#define C4_FALL_NUM_STEP_POS        0
#define C4_FALL_NUM_STEP_RST        0x0
#define C4_FALL_NUM_STEP_MSK        ( 0xffff << 0 )
#define C4_FALL_NUM_STEP(x)          ( (x & 0xffff) << 0 )

// 0x14, c5
#define C5_FALL_PLL_BW_POS        28
#define C5_FALL_PLL_BW_RST        0x0
#define C5_FALL_PLL_BW_MSK        ( 0x7 << 28 )
#define C5_FALL_PLL_BW(x)          ( (x & 0x7) << 28 )
#define C5_RISE_PLL_BW_POS        24
#define C5_RISE_PLL_BW_RST        0x0
#define C5_RISE_PLL_BW_MSK        ( 0x7 << 24 )
#define C5_RISE_PLL_BW(x)          ( (x & 0x7) << 24 )
#define C5_IDLE_TIME_POS        0
#define C5_IDLE_TIME_RST        0x0
#define C5_IDLE_TIME_MSK        ( 0xffffff << 0 )
#define C5_IDLE_TIME(x)          ( (x & 0xffffff) << 0 )

// 0x18, c6
#define C6_RX_GAIN_POS        0
#define C6_RX_GAIN_RST        0x0
#define C6_RX_GAIN_MSK        ( 0xffffffff << 0 )
#define C6_RX_GAIN(x)          ( (x & 0xffffffff) << 0 )

// 0x1c, c7
#define C7_JUMP_NUM_STEP_POS        16
#define C7_JUMP_NUM_STEP_RST        0x0
#define C7_JUMP_NUM_STEP_MSK        ( 0xffff << 16 )
#define C7_JUMP_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define C7_JUMP_FREQ_POS        0
#define C7_JUMP_FREQ_RST        0x0
#define C7_JUMP_FREQ_MSK        ( 0xffff << 0 )
#define C7_JUMP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0x20, p2_c0
#define P2_C0_START_FREQ_POS        0
#define P2_C0_START_FREQ_RST        0x0
#define P2_C0_START_FREQ_MSK        ( 0xffffffff << 0 )
#define P2_C0_START_FREQ(x)          ( (x & 0xffffffff) << 0 )

// 0x24, p2_c1
#define P2_C1_RISE_STEP_TIME_POS        16
#define P2_C1_RISE_STEP_TIME_RST        0x0
#define P2_C1_RISE_STEP_TIME_MSK        ( 0xffff << 16 )
#define P2_C1_RISE_STEP_TIME(x)          ( (x & 0xffff) << 16 )
#define P2_C1_NUM_CHIRP_POS        0
#define P2_C1_NUM_CHIRP_RST        0x0
#define P2_C1_NUM_CHIRP_MSK        ( 0xffff << 0 )
#define P2_C1_NUM_CHIRP(x)          ( (x & 0xffff) << 0 )

// 0x28, p2_c2
#define P2_C2_RISE_NUM_STEP_POS        16
#define P2_C2_RISE_NUM_STEP_RST        0x0
#define P2_C2_RISE_NUM_STEP_MSK        ( 0xffff << 16 )
#define P2_C2_RISE_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P2_C2_RISE_STEP_FREQ_POS        0
#define P2_C2_RISE_STEP_FREQ_RST        0x0
#define P2_C2_RISE_STEP_FREQ_MSK        ( 0xffff << 0 )
#define P2_C2_RISE_STEP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0x2c, p2_c3
#define P2_C3_FALL_STEP_FREQ_POS        16
#define P2_C3_FALL_STEP_FREQ_RST        0x0
#define P2_C3_FALL_STEP_FREQ_MSK        ( 0xffff << 16 )
#define P2_C3_FALL_STEP_FREQ(x)          ( (x & 0xffff) << 16 )
#define P2_C3_FALL_STEP_TIME_POS        0
#define P2_C3_FALL_STEP_TIME_RST        0x0
#define P2_C3_FALL_STEP_TIME_MSK        ( 0xffff << 0 )
#define P2_C3_FALL_STEP_TIME(x)          ( (x & 0xffff) << 0 )

// 0x30, p2_c4
#define P2_C4_HPF_CONFIG_POS        16
#define P2_C4_HPF_CONFIG_RST        0x0
#define P2_C4_HPF_CONFIG_MSK        ( 0xffff << 16 )
#define P2_C4_HPF_CONFIG(x)          ( (x & 0xffff) << 16 )
#define P2_C4_FALL_NUM_STEP_POS        0
#define P2_C4_FALL_NUM_STEP_RST        0x0
#define P2_C4_FALL_NUM_STEP_MSK        ( 0xffff << 0 )
#define P2_C4_FALL_NUM_STEP(x)          ( (x & 0xffff) << 0 )

// 0x34, p2_c5
#define P2_C5_FALL_PLL_BW_POS        28
#define P2_C5_FALL_PLL_BW_RST        0x0
#define P2_C5_FALL_PLL_BW_MSK        ( 0x7 << 28 )
#define P2_C5_FALL_PLL_BW(x)          ( (x & 0x7) << 28 )
#define P2_C5_RISE_PLL_BW_POS        24
#define P2_C5_RISE_PLL_BW_RST        0x0
#define P2_C5_RISE_PLL_BW_MSK        ( 0x7 << 24 )
#define P2_C5_RISE_PLL_BW(x)          ( (x & 0x7) << 24 )
#define P2_C5_IDLE_TIME_POS        0
#define P2_C5_IDLE_TIME_RST        0x0
#define P2_C5_IDLE_TIME_MSK        ( 0xffffff << 0 )
#define P2_C5_IDLE_TIME(x)          ( (x & 0xffffff) << 0 )

// 0x38, p2_c6
#define P2_C6_RX_GAIN_POS        0
#define P2_C6_RX_GAIN_RST        0x0
#define P2_C6_RX_GAIN_MSK        ( 0xffffffff << 0 )
#define P2_C6_RX_GAIN(x)          ( (x & 0xffffffff) << 0 )

// 0x3c, p2_c7
#define P2_C7_JUMP_NUM_STEP_POS        16
#define P2_C7_JUMP_NUM_STEP_RST        0x0
#define P2_C7_JUMP_NUM_STEP_MSK        ( 0xffff << 16 )
#define P2_C7_JUMP_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P2_C7_JUMP_FREQ_POS        0
#define P2_C7_JUMP_FREQ_RST        0x0
#define P2_C7_JUMP_FREQ_MSK        ( 0xffff << 0 )
#define P2_C7_JUMP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0x40, p3_c0
#define P3_C0_START_FREQ_POS        0
#define P3_C0_START_FREQ_RST        0x0
#define P3_C0_START_FREQ_MSK        ( 0xffffffff << 0 )
#define P3_C0_START_FREQ(x)          ( (x & 0xffffffff) << 0 )

// 0x44, p3_c1
#define P3_C1_RISE_STEP_TIME_POS        16
#define P3_C1_RISE_STEP_TIME_RST        0x0
#define P3_C1_RISE_STEP_TIME_MSK        ( 0xffff << 16 )
#define P3_C1_RISE_STEP_TIME(x)          ( (x & 0xffff) << 16 )
#define P3_C1_NUM_CHIRP_POS        0
#define P3_C1_NUM_CHIRP_RST        0x0
#define P3_C1_NUM_CHIRP_MSK        ( 0xffff << 0 )
#define P3_C1_NUM_CHIRP(x)          ( (x & 0xffff) << 0 )

// 0x48, p3_c2
#define P3_C2_RISE_NUM_STEP_POS        16
#define P3_C2_RISE_NUM_STEP_RST        0x0
#define P3_C2_RISE_NUM_STEP_MSK        ( 0xffff << 16 )
#define P3_C2_RISE_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P3_C2_RISE_STEP_FREQ_POS        0
#define P3_C2_RISE_STEP_FREQ_RST        0x0
#define P3_C2_RISE_STEP_FREQ_MSK        ( 0xffff << 0 )
#define P3_C2_RISE_STEP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0x4c, p3_c3
#define P3_C3_FALL_STEP_FREQ_POS        16
#define P3_C3_FALL_STEP_FREQ_RST        0x0
#define P3_C3_FALL_STEP_FREQ_MSK        ( 0xffff << 16 )
#define P3_C3_FALL_STEP_FREQ(x)          ( (x & 0xffff) << 16 )
#define P3_C3_FALL_STEP_TIME_POS        0
#define P3_C3_FALL_STEP_TIME_RST        0x0
#define P3_C3_FALL_STEP_TIME_MSK        ( 0xffff << 0 )
#define P3_C3_FALL_STEP_TIME(x)          ( (x & 0xffff) << 0 )

// 0x50, p3_c4
#define P3_C4_HPF_CONFIG_POS        16
#define P3_C4_HPF_CONFIG_RST        0x0
#define P3_C4_HPF_CONFIG_MSK        ( 0xffff << 16 )
#define P3_C4_HPF_CONFIG(x)          ( (x & 0xffff) << 16 )
#define P3_C4_FALL_NUM_STEP_POS        0
#define P3_C4_FALL_NUM_STEP_RST        0x0
#define P3_C4_FALL_NUM_STEP_MSK        ( 0xffff << 0 )
#define P3_C4_FALL_NUM_STEP(x)          ( (x & 0xffff) << 0 )

// 0x54, p3_c5
#define P3_C5_FALL_PLL_BW_POS        28
#define P3_C5_FALL_PLL_BW_RST        0x0
#define P3_C5_FALL_PLL_BW_MSK        ( 0x7 << 28 )
#define P3_C5_FALL_PLL_BW(x)          ( (x & 0x7) << 28 )
#define P3_C5_RISE_PLL_BW_POS        24
#define P3_C5_RISE_PLL_BW_RST        0x0
#define P3_C5_RISE_PLL_BW_MSK        ( 0x7 << 24 )
#define P3_C5_RISE_PLL_BW(x)          ( (x & 0x7) << 24 )
#define P3_C5_IDLE_TIME_POS        0
#define P3_C5_IDLE_TIME_RST        0x0
#define P3_C5_IDLE_TIME_MSK        ( 0xffffff << 0 )
#define P3_C5_IDLE_TIME(x)          ( (x & 0xffffff) << 0 )

// 0x58, p3_c6
#define P3_C6_RX_GAIN_POS        0
#define P3_C6_RX_GAIN_RST        0x0
#define P3_C6_RX_GAIN_MSK        ( 0xffffffff << 0 )
#define P3_C6_RX_GAIN(x)          ( (x & 0xffffffff) << 0 )

// 0x5c, p3_c7
#define P3_C7_JUMP_NUM_STEP_POS        16
#define P3_C7_JUMP_NUM_STEP_RST        0x0
#define P3_C7_JUMP_NUM_STEP_MSK        ( 0xffff << 16 )
#define P3_C7_JUMP_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P3_C7_JUMP_FREQ_POS        0
#define P3_C7_JUMP_FREQ_RST        0x0
#define P3_C7_JUMP_FREQ_MSK        ( 0xffff << 0 )
#define P3_C7_JUMP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0x60, p4_c0
#define P4_C0_START_FREQ_POS        0
#define P4_C0_START_FREQ_RST        0x0
#define P4_C0_START_FREQ_MSK        ( 0xffffffff << 0 )
#define P4_C0_START_FREQ(x)          ( (x & 0xffffffff) << 0 )

// 0x64, p4_c1
#define P4_C1_RISE_STEP_TIME_POS        16
#define P4_C1_RISE_STEP_TIME_RST        0x0
#define P4_C1_RISE_STEP_TIME_MSK        ( 0xffff << 16 )
#define P4_C1_RISE_STEP_TIME(x)          ( (x & 0xffff) << 16 )
#define P4_C1_NUM_CHIRP_POS        0
#define P4_C1_NUM_CHIRP_RST        0x0
#define P4_C1_NUM_CHIRP_MSK        ( 0xffff << 0 )
#define P4_C1_NUM_CHIRP(x)          ( (x & 0xffff) << 0 )

// 0x68, p4_c2
#define P4_C2_RISE_NUM_STEP_POS        16
#define P4_C2_RISE_NUM_STEP_RST        0x0
#define P4_C2_RISE_NUM_STEP_MSK        ( 0xffff << 16 )
#define P4_C2_RISE_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P4_C2_RISE_STEP_FREQ_POS        0
#define P4_C2_RISE_STEP_FREQ_RST        0x0
#define P4_C2_RISE_STEP_FREQ_MSK        ( 0xffff << 0 )
#define P4_C2_RISE_STEP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0x6c, p4_c3
#define P4_C3_FALL_STEP_FREQ_POS        16
#define P4_C3_FALL_STEP_FREQ_RST        0x0
#define P4_C3_FALL_STEP_FREQ_MSK        ( 0xffff << 16 )
#define P4_C3_FALL_STEP_FREQ(x)          ( (x & 0xffff) << 16 )
#define P4_C3_FALL_STEP_TIME_POS        0
#define P4_C3_FALL_STEP_TIME_RST        0x0
#define P4_C3_FALL_STEP_TIME_MSK        ( 0xffff << 0 )
#define P4_C3_FALL_STEP_TIME(x)          ( (x & 0xffff) << 0 )

// 0x70, p4_c4
#define P4_C4_HPF_CONFIG_POS        16
#define P4_C4_HPF_CONFIG_RST        0x0
#define P4_C4_HPF_CONFIG_MSK        ( 0xffff << 16 )
#define P4_C4_HPF_CONFIG(x)          ( (x & 0xffff) << 16 )
#define P4_C4_FALL_NUM_STEP_POS        0
#define P4_C4_FALL_NUM_STEP_RST        0x0
#define P4_C4_FALL_NUM_STEP_MSK        ( 0xffff << 0 )
#define P4_C4_FALL_NUM_STEP(x)          ( (x & 0xffff) << 0 )

// 0x74, p4_c5
#define P4_C5_FALL_PLL_BW_POS        28
#define P4_C5_FALL_PLL_BW_RST        0x0
#define P4_C5_FALL_PLL_BW_MSK        ( 0x7 << 28 )
#define P4_C5_FALL_PLL_BW(x)          ( (x & 0x7) << 28 )
#define P4_C5_RISE_PLL_BW_POS        24
#define P4_C5_RISE_PLL_BW_RST        0x0
#define P4_C5_RISE_PLL_BW_MSK        ( 0x7 << 24 )
#define P4_C5_RISE_PLL_BW(x)          ( (x & 0x7) << 24 )
#define P4_C5_IDLE_TIME_POS        0
#define P4_C5_IDLE_TIME_RST        0x0
#define P4_C5_IDLE_TIME_MSK        ( 0xffffff << 0 )
#define P4_C5_IDLE_TIME(x)          ( (x & 0xffffff) << 0 )

// 0x78, p4_c6
#define P4_C6_RX_GAIN_POS        0
#define P4_C6_RX_GAIN_RST        0x0
#define P4_C6_RX_GAIN_MSK        ( 0xffffffff << 0 )
#define P4_C6_RX_GAIN(x)          ( (x & 0xffffffff) << 0 )

// 0x7c, p4_c7
#define P4_C7_JUMP_NUM_STEP_POS        16
#define P4_C7_JUMP_NUM_STEP_RST        0x0
#define P4_C7_JUMP_NUM_STEP_MSK        ( 0xffff << 16 )
#define P4_C7_JUMP_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P4_C7_JUMP_FREQ_POS        0
#define P4_C7_JUMP_FREQ_RST        0x0
#define P4_C7_JUMP_FREQ_MSK        ( 0xffff << 0 )
#define P4_C7_JUMP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0x80, p5_c0
#define P5_C0_START_FREQ_POS        0
#define P5_C0_START_FREQ_RST        0x0
#define P5_C0_START_FREQ_MSK        ( 0xffffffff << 0 )
#define P5_C0_START_FREQ(x)          ( (x & 0xffffffff) << 0 )

// 0x84, p5_c1
#define P5_C1_RISE_STEP_TIME_POS        16
#define P5_C1_RISE_STEP_TIME_RST        0x0
#define P5_C1_RISE_STEP_TIME_MSK        ( 0xffff << 16 )
#define P5_C1_RISE_STEP_TIME(x)          ( (x & 0xffff) << 16 )
#define P5_C1_NUM_CHIRP_POS        0
#define P5_C1_NUM_CHIRP_RST        0x0
#define P5_C1_NUM_CHIRP_MSK        ( 0xffff << 0 )
#define P5_C1_NUM_CHIRP(x)          ( (x & 0xffff) << 0 )

// 0x88, p5_c2
#define P5_C2_RISE_NUM_STEP_POS        16
#define P5_C2_RISE_NUM_STEP_RST        0x0
#define P5_C2_RISE_NUM_STEP_MSK        ( 0xffff << 16 )
#define P5_C2_RISE_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P5_C2_RISE_STEP_FREQ_POS        0
#define P5_C2_RISE_STEP_FREQ_RST        0x0
#define P5_C2_RISE_STEP_FREQ_MSK        ( 0xffff << 0 )
#define P5_C2_RISE_STEP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0x8c, p5_c3
#define P5_C3_FALL_STEP_FREQ_POS        16
#define P5_C3_FALL_STEP_FREQ_RST        0x0
#define P5_C3_FALL_STEP_FREQ_MSK        ( 0xffff << 16 )
#define P5_C3_FALL_STEP_FREQ(x)          ( (x & 0xffff) << 16 )
#define P5_C3_FALL_STEP_TIME_POS        0
#define P5_C3_FALL_STEP_TIME_RST        0x0
#define P5_C3_FALL_STEP_TIME_MSK        ( 0xffff << 0 )
#define P5_C3_FALL_STEP_TIME(x)          ( (x & 0xffff) << 0 )

// 0x90, p5_c4
#define P5_C4_HPF_CONFIG_POS        16
#define P5_C4_HPF_CONFIG_RST        0x0
#define P5_C4_HPF_CONFIG_MSK        ( 0xffff << 16 )
#define P5_C4_HPF_CONFIG(x)          ( (x & 0xffff) << 16 )
#define P5_C4_FALL_NUM_STEP_POS        0
#define P5_C4_FALL_NUM_STEP_RST        0x0
#define P5_C4_FALL_NUM_STEP_MSK        ( 0xffff << 0 )
#define P5_C4_FALL_NUM_STEP(x)          ( (x & 0xffff) << 0 )

// 0x94, p5_c5
#define P5_C5_FALL_PLL_BW_POS        28
#define P5_C5_FALL_PLL_BW_RST        0x0
#define P5_C5_FALL_PLL_BW_MSK        ( 0x7 << 28 )
#define P5_C5_FALL_PLL_BW(x)          ( (x & 0x7) << 28 )
#define P5_C5_RISE_PLL_BW_POS        24
#define P5_C5_RISE_PLL_BW_RST        0x0
#define P5_C5_RISE_PLL_BW_MSK        ( 0x7 << 24 )
#define P5_C5_RISE_PLL_BW(x)          ( (x & 0x7) << 24 )
#define P5_C5_IDLE_TIME_POS        0
#define P5_C5_IDLE_TIME_RST        0x0
#define P5_C5_IDLE_TIME_MSK        ( 0xffffff << 0 )
#define P5_C5_IDLE_TIME(x)          ( (x & 0xffffff) << 0 )

// 0x98, p5_c6
#define P5_C6_RX_GAIN_POS        0
#define P5_C6_RX_GAIN_RST        0x0
#define P5_C6_RX_GAIN_MSK        ( 0xffffffff << 0 )
#define P5_C6_RX_GAIN(x)          ( (x & 0xffffffff) << 0 )

// 0x9c, p5_c7
#define P5_C7_JUMP_NUM_STEP_POS        16
#define P5_C7_JUMP_NUM_STEP_RST        0x0
#define P5_C7_JUMP_NUM_STEP_MSK        ( 0xffff << 16 )
#define P5_C7_JUMP_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P5_C7_JUMP_FREQ_POS        0
#define P5_C7_JUMP_FREQ_RST        0x0
#define P5_C7_JUMP_FREQ_MSK        ( 0xffff << 0 )
#define P5_C7_JUMP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0xa0, p6_c0
#define P6_C0_START_FREQ_POS        0
#define P6_C0_START_FREQ_RST        0x0
#define P6_C0_START_FREQ_MSK        ( 0xffffffff << 0 )
#define P6_C0_START_FREQ(x)          ( (x & 0xffffffff) << 0 )

// 0xa4, p6_c1
#define P6_C1_RISE_STEP_TIME_POS        16
#define P6_C1_RISE_STEP_TIME_RST        0x0
#define P6_C1_RISE_STEP_TIME_MSK        ( 0xffff << 16 )
#define P6_C1_RISE_STEP_TIME(x)          ( (x & 0xffff) << 16 )
#define P6_C1_NUM_CHIRP_POS        0
#define P6_C1_NUM_CHIRP_RST        0x0
#define P6_C1_NUM_CHIRP_MSK        ( 0xffff << 0 )
#define P6_C1_NUM_CHIRP(x)          ( (x & 0xffff) << 0 )

// 0xa8, p6_c2
#define P6_C2_RISE_NUM_STEP_POS        16
#define P6_C2_RISE_NUM_STEP_RST        0x0
#define P6_C2_RISE_NUM_STEP_MSK        ( 0xffff << 16 )
#define P6_C2_RISE_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P6_C2_RISE_STEP_FREQ_POS        0
#define P6_C2_RISE_STEP_FREQ_RST        0x0
#define P6_C2_RISE_STEP_FREQ_MSK        ( 0xffff << 0 )
#define P6_C2_RISE_STEP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0xac, p6_c3
#define P6_C3_FALL_STEP_FREQ_POS        16
#define P6_C3_FALL_STEP_FREQ_RST        0x0
#define P6_C3_FALL_STEP_FREQ_MSK        ( 0xffff << 16 )
#define P6_C3_FALL_STEP_FREQ(x)          ( (x & 0xffff) << 16 )
#define P6_C3_FALL_STEP_TIME_POS        0
#define P6_C3_FALL_STEP_TIME_RST        0x0
#define P6_C3_FALL_STEP_TIME_MSK        ( 0xffff << 0 )
#define P6_C3_FALL_STEP_TIME(x)          ( (x & 0xffff) << 0 )

// 0xb0, p6_c4
#define P6_C4_HPF_CONFIG_POS        16
#define P6_C4_HPF_CONFIG_RST        0x0
#define P6_C4_HPF_CONFIG_MSK        ( 0xffff << 16 )
#define P6_C4_HPF_CONFIG(x)          ( (x & 0xffff) << 16 )
#define P6_C4_FALL_NUM_STEP_POS        0
#define P6_C4_FALL_NUM_STEP_RST        0x0
#define P6_C4_FALL_NUM_STEP_MSK        ( 0xffff << 0 )
#define P6_C4_FALL_NUM_STEP(x)          ( (x & 0xffff) << 0 )

// 0xb4, p6_c5
#define P6_C5_FALL_PLL_BW_POS        28
#define P6_C5_FALL_PLL_BW_RST        0x0
#define P6_C5_FALL_PLL_BW_MSK        ( 0x7 << 28 )
#define P6_C5_FALL_PLL_BW(x)          ( (x & 0x7) << 28 )
#define P6_C5_RISE_PLL_BW_POS        24
#define P6_C5_RISE_PLL_BW_RST        0x0
#define P6_C5_RISE_PLL_BW_MSK        ( 0x7 << 24 )
#define P6_C5_RISE_PLL_BW(x)          ( (x & 0x7) << 24 )
#define P6_C5_IDLE_TIME_POS        0
#define P6_C5_IDLE_TIME_RST        0x0
#define P6_C5_IDLE_TIME_MSK        ( 0xffffff << 0 )
#define P6_C5_IDLE_TIME(x)          ( (x & 0xffffff) << 0 )

// 0xb8, p6_c6
#define P6_C6_RX_GAIN_POS        0
#define P6_C6_RX_GAIN_RST        0x0
#define P6_C6_RX_GAIN_MSK        ( 0xffffffff << 0 )
#define P6_C6_RX_GAIN(x)          ( (x & 0xffffffff) << 0 )

// 0xbc, p6_c7
#define P6_C7_JUMP_NUM_STEP_POS        16
#define P6_C7_JUMP_NUM_STEP_RST        0x0
#define P6_C7_JUMP_NUM_STEP_MSK        ( 0xffff << 16 )
#define P6_C7_JUMP_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P6_C7_JUMP_FREQ_POS        0
#define P6_C7_JUMP_FREQ_RST        0x0
#define P6_C7_JUMP_FREQ_MSK        ( 0xffff << 0 )
#define P6_C7_JUMP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0xc0, p7_c0
#define P7_C0_START_FREQ_POS        0
#define P7_C0_START_FREQ_RST        0x0
#define P7_C0_START_FREQ_MSK        ( 0xffffffff << 0 )
#define P7_C0_START_FREQ(x)          ( (x & 0xffffffff) << 0 )

// 0xc4, p7_c1
#define P7_C1_RISE_STEP_TIME_POS        16
#define P7_C1_RISE_STEP_TIME_RST        0x0
#define P7_C1_RISE_STEP_TIME_MSK        ( 0xffff << 16 )
#define P7_C1_RISE_STEP_TIME(x)          ( (x & 0xffff) << 16 )
#define P7_C1_NUM_CHIRP_POS        0
#define P7_C1_NUM_CHIRP_RST        0x0
#define P7_C1_NUM_CHIRP_MSK        ( 0xffff << 0 )
#define P7_C1_NUM_CHIRP(x)          ( (x & 0xffff) << 0 )

// 0xc8, p7_c2
#define P7_C2_RISE_NUM_STEP_POS        16
#define P7_C2_RISE_NUM_STEP_RST        0x0
#define P7_C2_RISE_NUM_STEP_MSK        ( 0xffff << 16 )
#define P7_C2_RISE_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P7_C2_RISE_STEP_FREQ_POS        0
#define P7_C2_RISE_STEP_FREQ_RST        0x0
#define P7_C2_RISE_STEP_FREQ_MSK        ( 0xffff << 0 )
#define P7_C2_RISE_STEP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0xcc, p7_c3
#define P7_C3_FALL_STEP_FREQ_POS        16
#define P7_C3_FALL_STEP_FREQ_RST        0x0
#define P7_C3_FALL_STEP_FREQ_MSK        ( 0xffff << 16 )
#define P7_C3_FALL_STEP_FREQ(x)          ( (x & 0xffff) << 16 )
#define P7_C3_FALL_STEP_TIME_POS        0
#define P7_C3_FALL_STEP_TIME_RST        0x0
#define P7_C3_FALL_STEP_TIME_MSK        ( 0xffff << 0 )
#define P7_C3_FALL_STEP_TIME(x)          ( (x & 0xffff) << 0 )

// 0xd0, p7_c4
#define P7_C4_HPF_CONFIG_POS        16
#define P7_C4_HPF_CONFIG_RST        0x0
#define P7_C4_HPF_CONFIG_MSK        ( 0xffff << 16 )
#define P7_C4_HPF_CONFIG(x)          ( (x & 0xffff) << 16 )
#define P7_C4_FALL_NUM_STEP_POS        0
#define P7_C4_FALL_NUM_STEP_RST        0x0
#define P7_C4_FALL_NUM_STEP_MSK        ( 0xffff << 0 )
#define P7_C4_FALL_NUM_STEP(x)          ( (x & 0xffff) << 0 )

// 0xd4, p7_c5
#define P7_C5_FALL_PLL_BW_POS        28
#define P7_C5_FALL_PLL_BW_RST        0x0
#define P7_C5_FALL_PLL_BW_MSK        ( 0x7 << 28 )
#define P7_C5_FALL_PLL_BW(x)          ( (x & 0x7) << 28 )
#define P7_C5_RISE_PLL_BW_POS        24
#define P7_C5_RISE_PLL_BW_RST        0x0
#define P7_C5_RISE_PLL_BW_MSK        ( 0x7 << 24 )
#define P7_C5_RISE_PLL_BW(x)          ( (x & 0x7) << 24 )
#define P7_C5_IDLE_TIME_POS        0
#define P7_C5_IDLE_TIME_RST        0x0
#define P7_C5_IDLE_TIME_MSK        ( 0xffffff << 0 )
#define P7_C5_IDLE_TIME(x)          ( (x & 0xffffff) << 0 )

// 0xd8, p7_c6
#define P7_C6_RX_GAIN_POS        0
#define P7_C6_RX_GAIN_RST        0x0
#define P7_C6_RX_GAIN_MSK        ( 0xffffffff << 0 )
#define P7_C6_RX_GAIN(x)          ( (x & 0xffffffff) << 0 )

// 0xdc, p7_c7
#define P7_C7_JUMP_NUM_STEP_POS        16
#define P7_C7_JUMP_NUM_STEP_RST        0x0
#define P7_C7_JUMP_NUM_STEP_MSK        ( 0xffff << 16 )
#define P7_C7_JUMP_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P7_C7_JUMP_FREQ_POS        0
#define P7_C7_JUMP_FREQ_RST        0x0
#define P7_C7_JUMP_FREQ_MSK        ( 0xffff << 0 )
#define P7_C7_JUMP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0xe0, p8_c0
#define P8_C0_START_FREQ_POS        0
#define P8_C0_START_FREQ_RST        0x0
#define P8_C0_START_FREQ_MSK        ( 0xffffffff << 0 )
#define P8_C0_START_FREQ(x)          ( (x & 0xffffffff) << 0 )

// 0xe4, p8_c1
#define P8_C1_RISE_STEP_TIME_POS        16
#define P8_C1_RISE_STEP_TIME_RST        0x0
#define P8_C1_RISE_STEP_TIME_MSK        ( 0xffff << 16 )
#define P8_C1_RISE_STEP_TIME(x)          ( (x & 0xffff) << 16 )
#define P8_C1_NUM_CHIRP_POS        0
#define P8_C1_NUM_CHIRP_RST        0x0
#define P8_C1_NUM_CHIRP_MSK        ( 0xffff << 0 )
#define P8_C1_NUM_CHIRP(x)          ( (x & 0xffff) << 0 )

// 0xe8, p8_c2
#define P8_C2_RISE_NUM_STEP_POS        16
#define P8_C2_RISE_NUM_STEP_RST        0x0
#define P8_C2_RISE_NUM_STEP_MSK        ( 0xffff << 16 )
#define P8_C2_RISE_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P8_C2_RISE_STEP_FREQ_POS        0
#define P8_C2_RISE_STEP_FREQ_RST        0x0
#define P8_C2_RISE_STEP_FREQ_MSK        ( 0xffff << 0 )
#define P8_C2_RISE_STEP_FREQ(x)          ( (x & 0xffff) << 0 )

// 0xec, p8_c3
#define P8_C3_FALL_STEP_FREQ_POS        16
#define P8_C3_FALL_STEP_FREQ_RST        0x0
#define P8_C3_FALL_STEP_FREQ_MSK        ( 0xffff << 16 )
#define P8_C3_FALL_STEP_FREQ(x)          ( (x & 0xffff) << 16 )
#define P8_C3_FALL_STEP_TIME_POS        0
#define P8_C3_FALL_STEP_TIME_RST        0x0
#define P8_C3_FALL_STEP_TIME_MSK        ( 0xffff << 0 )
#define P8_C3_FALL_STEP_TIME(x)          ( (x & 0xffff) << 0 )

// 0xf0, p8_c4
#define P8_C4_HPF_CONFIG_POS        16
#define P8_C4_HPF_CONFIG_RST        0x0
#define P8_C4_HPF_CONFIG_MSK        ( 0xffff << 16 )
#define P8_C4_HPF_CONFIG(x)          ( (x & 0xffff) << 16 )
#define P8_C4_FALL_NUM_STEP_POS        0
#define P8_C4_FALL_NUM_STEP_RST        0x0
#define P8_C4_FALL_NUM_STEP_MSK        ( 0xffff << 0 )
#define P8_C4_FALL_NUM_STEP(x)          ( (x & 0xffff) << 0 )

// 0xf4, p8_c5
#define P8_C5_FALL_PLL_BW_POS        28
#define P8_C5_FALL_PLL_BW_RST        0x0
#define P8_C5_FALL_PLL_BW_MSK        ( 0x7 << 28 )
#define P8_C5_FALL_PLL_BW(x)          ( (x & 0x7) << 28 )
#define P8_C5_RISE_PLL_BW_POS        24
#define P8_C5_RISE_PLL_BW_RST        0x0
#define P8_C5_RISE_PLL_BW_MSK        ( 0x7 << 24 )
#define P8_C5_RISE_PLL_BW(x)          ( (x & 0x7) << 24 )
#define P8_C5_IDLE_TIME_POS        0
#define P8_C5_IDLE_TIME_RST        0x0
#define P8_C5_IDLE_TIME_MSK        ( 0xffffff << 0 )
#define P8_C5_IDLE_TIME(x)          ( (x & 0xffffff) << 0 )

// 0xf8, p8_c6
#define P8_C6_RX_GAIN_POS        0
#define P8_C6_RX_GAIN_RST        0x0
#define P8_C6_RX_GAIN_MSK        ( 0xffffffff << 0 )
#define P8_C6_RX_GAIN(x)          ( (x & 0xffffffff) << 0 )

// 0xfc, p8_c7
#define P8_C7_JUMP_NUM_STEP_POS        16
#define P8_C7_JUMP_NUM_STEP_RST        0x0
#define P8_C7_JUMP_NUM_STEP_MSK        ( 0xffff << 16 )
#define P8_C7_JUMP_NUM_STEP(x)          ( (x & 0xffff) << 16 )
#define P8_C7_JUMP_FREQ_POS        0
#define P8_C7_JUMP_FREQ_RST        0x0
#define P8_C7_JUMP_FREQ_MSK        ( 0xffff << 0 )
#define P8_C7_JUMP_FREQ(x)          ( (x & 0xffff) << 0 )

#endif
