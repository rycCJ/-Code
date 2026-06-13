#ifndef _I2C_H_
#define _I2C_H_

#include "globals_macro.h"

#define REG_I2C_BASE            0x40009000

typedef struct
{
    REG32        ctrl_1;    // 0x0
    REG32        ctrl_2;    // 0x4
    REG32        cmd;    // 0x8
    REG32        status;    // 0xc
} HWP_I2C_T;

#define hwp_i2c        ((HWP_I2C_T*)REG_I2C_BASE)

// 0x0, ctrl_1
#define CTRL_1_OFFSET        0x0
#define CTRL_1_EN_POS        0
#define CTRL_1_EN_RST        0x0
#define CTRL_1_EN_MSK        ( 0x1 << 0 )
#define CTRL_1_EN(x)          ( ((x) & 0x1) << 0 )
#define CTRL_1_RST_POS        1
#define CTRL_1_RST_RST        0x0
#define CTRL_1_RST_MSK        ( 0x1 << 1 )
#define CTRL_1_RST(x)          ( ((x) & 0x1) << 1 )
#define CTRL_1_MASTER_POS        2
#define CTRL_1_MASTER_RST        0x0
#define CTRL_1_MASTER_MSK        ( 0x1 << 2 )
#define CTRL_1_MASTER(x)          ( ((x) & 0x1) << 2 )
#define CTRL_1_IRQ_EN_POS        5
#define CTRL_1_IRQ_EN_RST        0x0
#define CTRL_1_IRQ_EN_MSK        ( 0x1 << 5 )
#define CTRL_1_IRQ_EN(x)          ( ((x) & 0x1) << 5 )
#define CTRL_1_IRQ_CLR_POS        6
#define CTRL_1_IRQ_CLR_RST        0x0
#define CTRL_1_IRQ_CLR_MSK        ( 0x1 << 6 )
#define CTRL_1_IRQ_CLR(x)          ( ((x) & 0x1) << 6 )
#define CTRL_1_SCL_I_SEL_POS        9
#define CTRL_1_SCL_I_SEL_RST        0x0
#define CTRL_1_SCL_I_SEL_MSK        ( 0x7 << 9 )
#define CTRL_1_SCL_I_SEL(x)          ( ((x) & 0x7) << 9 )
#define CTRL_1_SDA_I_SEL_POS        12
#define CTRL_1_SDA_I_SEL_RST        0x0
#define CTRL_1_SDA_I_SEL_MSK        ( 0x7 << 12 )
#define CTRL_1_SDA_I_SEL(x)          ( ((x) & 0x7) << 12 )
#define CTRL_1_ADDR_POS        15
#define CTRL_1_ADDR_RST        0x0
#define CTRL_1_ADDR_MSK        ( 0x7f << 15 )
#define CTRL_1_ADDR(x)          ( ((x) & 0x7f) << 15 )
#define CTRL_1_DIV_POS        22
#define CTRL_1_DIV_RST        0x0
#define CTRL_1_DIV_MSK        ( 0x3ff << 22 )
#define CTRL_1_DIV(x)          ( ((x) & 0x3ff) << 22 )

// 0x4, ctrl_2
#define CTRL_2_OFFSET        0x4
#define CTRL_2_SDA_O_SEL_POS        0
#define CTRL_2_SDA_O_SEL_RST        0x7
#define CTRL_2_SDA_O_SEL_MSK        ( 0x7 << 0 )
#define CTRL_2_SDA_O_SEL(x)          ( ((x) & 0x7) << 0 )
#define CTRL_2_RVD_POS        3
#define CTRL_2_RVD_RST        0x1fff0000
#define CTRL_2_RVD_MSK        ( 0x1fffffff << 3 )
#define CTRL_2_RVD(x)          ( ((x) & 0x1fffffff) << 3 )

// 0x8, cmd
#define CMD_OFFSET        0x8
#define CMD_START_POS        0
#define CMD_START_RST        0x0
#define CMD_START_MSK        ( 0x1 << 0 )
#define CMD_START(x)          ( ((x) & 0x1) << 0 )
#define CMD_STOP_POS        1
#define CMD_STOP_RST        0x0
#define CMD_STOP_MSK        ( 0x1 << 1 )
#define CMD_STOP(x)          ( ((x) & 0x1) << 1 )
#define CMD_TRANS_POS        2
#define CMD_TRANS_RST        0x0
#define CMD_TRANS_MSK        ( 0x1 << 2 )
#define CMD_TRANS(x)          ( ((x) & 0x1) << 2 )
#define CMD_RECEIVE_POS        3
#define CMD_RECEIVE_RST        0x0
#define CMD_RECEIVE_MSK        ( 0x1 << 3 )
#define CMD_RECEIVE(x)          ( ((x) & 0x1) << 3 )
#define CMD_ACK_POS        4
#define CMD_ACK_RST        0x0
#define CMD_ACK_MSK        ( 0x1 << 4 )
#define CMD_ACK(x)          ( ((x) & 0x1) << 4 )
#define CMD_DATA_POS        24
#define CMD_DATA_RST        0x0
#define CMD_DATA_MSK        ( 0xff << 24 )
#define CMD_DATA(x)          ( ((x) & 0xff) << 24 )

// 0xc, status
#define STATUS_OFFSET        0xc
#define STATUS_ADDR_HIT_POS        0
#define STATUS_ADDR_HIT_RST        0x0
#define STATUS_ADDR_HIT_MSK        ( 0x1 << 0 )
#define STATUS_ADDR_HIT(x)          ( ((x) & 0x1) << 0 )
#define STATUS_EMPTY_POS        1
#define STATUS_EMPTY_RST        0x0
#define STATUS_EMPTY_MSK        ( 0x1 << 1 )
#define STATUS_EMPTY(x)          ( ((x) & 0x1) << 1 )
#define STATUS_FULL_POS        2
#define STATUS_FULL_RST        0x0
#define STATUS_FULL_MSK        ( 0x1 << 2 )
#define STATUS_FULL(x)          ( ((x) & 0x1) << 2 )
#define STATUS_ERR_POS        3
#define STATUS_ERR_RST        0x0
#define STATUS_ERR_MSK        ( 0x1 << 3 )
#define STATUS_ERR(x)          ( ((x) & 0x1) << 3 )
#define STATUS_BUSY_POS        4
#define STATUS_BUSY_RST        0x0
#define STATUS_BUSY_MSK        ( 0x1 << 4 )
#define STATUS_BUSY(x)          ( ((x) & 0x1) << 4 )
#define STATUS_ADDR_MATCH_POS        8
#define STATUS_ADDR_MATCH_RST        0x0
#define STATUS_ADDR_MATCH_MSK        ( 0x1 << 8 )
#define STATUS_ADDR_MATCH(x)          ( ((x) & 0x1) << 8 )
#define STATUS_ACK_POS        9
#define STATUS_ACK_RST        0x0
#define STATUS_ACK_MSK        ( 0x1 << 9 )
#define STATUS_ACK(x)          ( ((x) & 0x1) << 9 )
#define STATUS_STATE_POS        11
#define STATUS_STATE_RST        0x0
#define STATUS_STATE_MSK        ( 0x1f << 11 )
#define STATUS_STATE(x)          ( ((x) & 0x1f) << 11 )
#define STATUS_RW_POS        16
#define STATUS_RW_RST        0x0
#define STATUS_RW_MSK        ( 0x1 << 16 )
#define STATUS_RW(x)          ( ((x) & 0x1) << 16 )
#define STATUS_ADDR_POS        17
#define STATUS_ADDR_RST        0x0
#define STATUS_ADDR_MSK        ( 0x7f << 17 )
#define STATUS_ADDR(x)          ( ((x) & 0x7f) << 17 )
#define STATUS_DATA_POS        24
#define STATUS_DATA_RST        0x0
#define STATUS_DATA_MSK        ( 0xffU << 24 )
#define STATUS_DATA(x)          ( ((x) & 0xff) << 24 )

#endif
