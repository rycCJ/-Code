#include "bsp_fmc.h"
#include "spi_flash_drv.h"

/* 参数对齐字节数 */
#define USER_PARAM_ALIGN            (4)
#define CALIB_PARAM_ALIGN           (4)

/* 用户参数分区大小及用户参数存储起始地址 */
#define USER_PARAM_SIZE             FLASH_SECTOR_SIZE
#define USER_PARAM_SADDR            (FLASH_MAX_SIZE - USER_PARAM_SIZE)

/* 校准参数分区大小及校准参数存储起始地址 */
#define CALIB_PARAM_SIZE            FLASH_SECTOR_SIZE
#define CALIB_PARAM_SADDR           (USER_PARAM_SADDR - CALIB_PARAM_SIZE)

/**
 * 函数名称: bsp_uparam_read
 * 功能描述: 读取用户保存参数
 * 输入参数: uparam -- 参数地址缓存
 *           ubytes -- 读读参数字节数(参数须4字节对齐)
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_uparam_read(void *uparam, const uint32_t ubytes)
{
    if ((uparam == NULL) || (ubytes == 0) || ((ubytes % USER_PARAM_ALIGN) != 0) || (ubytes > USER_PARAM_SIZE)) {
        return -1;
    }

    int ret = -1;
    u32 rd_bytes = 0;
    spifls_err_id_t errid;
    u8 temp[USER_PARAM_SIZE];

    memset(temp, 0x00, sizeof(temp));
    errid = spi_flash_ll_read((u32)USER_PARAM_SADDR, (u32)ubytes, (u32 *)&rd_bytes, (u8 *)temp);
    ret = ((errid != SPIFLS_ERR_NO) || (rd_bytes != ubytes)) ? -1 : 0;

    if (ret == 0) {
        uint32_t *ptrd = (uint32_t *)temp;
        uint32_t *pusr = (uint32_t *)uparam;

        /* 校验数据是否有写入过 */
        for (uint32_t idx = 0; idx < ubytes; idx += USER_PARAM_ALIGN) {
            if ((*ptrd) != 0xFFFFFFFF) {
                *pusr = *ptrd;
            }

            pusr++;
            ptrd++;
        }
    }

    return ret;
}

/**
 * 函数名称: bsp_uparam_write
 * 功能描述: 保存用户定义参数
 * 输入参数: uparam -- 参数地址缓存
 *           ubytes -- 参数字节数(参数须4字节对齐)
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_uparam_write(const void *uparam, const uint32_t ubytes)
{
    if ((uparam == NULL) || (ubytes == 0) || ((ubytes % USER_PARAM_ALIGN) != 0) || (ubytes > USER_PARAM_SIZE)) {
        return -1;
    }

    u32 wr_bytes = 0;
    spifls_err_id_t errid;

    errid = spi_flash_erase((u32)USER_PARAM_SADDR, (u32)(USER_PARAM_SADDR + USER_PARAM_SIZE));
    errid = spi_flash_write((u32)USER_PARAM_SADDR, (u32)ubytes, (u32 *)&wr_bytes, (const u8 *)uparam);
    return ((errid != SPIFLS_ERR_NO) || (ubytes != wr_bytes)) ? -1 : 0;
}

/**
 * 函数名称: bsp_calib_read
 * 功能描述: 读取系统校准参数
 * 输入参数: cparam -- 参数地址缓存
 *           cbytes -- 读读参数字节数(参数须4字节对齐)
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_calib_read(void *cparam, const uint32_t cbytes)
{
    if ((cparam == NULL) || (cbytes == 0) || ((cbytes % CALIB_PARAM_ALIGN) != 0) || (cbytes > CALIB_PARAM_SIZE)) {
        return -1;
    }

    int ret = -1;
    u32 rd_bytes = 0;
    spifls_err_id_t errid;
    u8 temp[CALIB_PARAM_SIZE];

    memset(temp, 0x00, sizeof(temp));
    errid = spi_flash_ll_read((u32)CALIB_PARAM_SADDR, (u32)cbytes, (u32 *)&rd_bytes, (u8 *)temp);
    ret = ((errid != SPIFLS_ERR_NO) || (rd_bytes != cbytes)) ? -1 : 0;

    if (ret == 0) {
        uint32_t *ptrd = (uint32_t *)temp;
        uint32_t *pusr = (uint32_t *)cparam;

        /* 校验数据是否有写入过 */
        for (uint32_t idx = 0; idx < cbytes; idx += CALIB_PARAM_ALIGN) {
            if ((*ptrd) != 0xFFFFFFFF) {
                *pusr = *ptrd;
            }

            pusr++;
            ptrd++;
        }
    }

    return ret;
}

/**
 * 函数名称: bsp_calib_write
 * 功能描述: 保存系统校准参数
 * 输入参数: cparam -- 参数地址缓存
 *           cbytes -- 参数字节数(参数须4字节对齐)
 * 输出参数: 无
 * 返回说明: 成功返回0，否则返回-1
 * 其他说明: 无
 */
int bsp_calib_write(const void *cparam, const uint32_t cbytes)
{
    if ((cparam == NULL) || (cbytes == 0) || ((cbytes % CALIB_PARAM_ALIGN) != 0) || (cbytes > CALIB_PARAM_SIZE)) {
        return -1;
    }

    u32 wr_bytes = 0;
    spifls_err_id_t errid;

    errid = spi_flash_erase((u32)CALIB_PARAM_SADDR, (u32)(CALIB_PARAM_SADDR + CALIB_PARAM_SIZE));
    errid = spi_flash_write((u32)CALIB_PARAM_SADDR, (u32)cbytes, (u32 *)&wr_bytes, (const u8 *)cparam);
    return ((errid != SPIFLS_ERR_NO) || (cbytes != wr_bytes)) ? -1 : 0;
}
