#ifndef __AT_MALLOC_DEFS_H__
#define __AT_MALLOC_DEFS_H__

#ifdef __cplusplus
extern "C" {
#endif

#define RET_RAM_TBL_BASE               (0x20004000)
#define RET_RAM_TBL_SIZE               128

#define AT_MEM_POOL_0_ID               0
#define AT_MEM_POOL_0_BASE             (RET_RAM_TBL_BASE + RET_RAM_TBL_SIZE)
#define AT_MEM_POOL_0_SIZE             (0x800 - RET_RAM_TBL_SIZE)

#define AT_MEM_POOL_1_ID               1
#define AT_MEM_POOL_1_BASE             (0x20004800)
#define AT_MEM_POOL_1_SIZE             (0x5800)

#define PARA_RAMRUN_BOOTMODE_ADDR      (AT_MEM_POOL_1_BASE + AT_MEM_POOL_1_SIZE)

#define RAMRUN_FLASH_BASE              (PARA_RAMRUN_BOOTMODE_ADDR)
#define RAMRUN_FLASH_SIZE              (0x00006000)

#define AT_MEM_POOL_CNT                2 /* min: 1, max: 4 */

#ifdef __cplusplus
}
#endif

#endif /* !__AT_MALLOC_DEFS_H__ */
