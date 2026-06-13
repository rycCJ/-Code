#ifndef __SYS_DATA_H__
#define __SYS_DATA_H__

#include "globals_macro.h"
#include "at_types.h"
#include "chip_defs.h"

#define SYS_DATA_OFFSET             (0x00ffffff & FLASH_SYS_DATA_ADDR)
#define SYS_DATA_SIZE               FLASH_SYS_DATA_SIZE

#define SYS_DATA_VER_OFFSET          0u
#define SYS_DATA_ANT_PHASE_OFFSET    (SYS_DATA_VER_OFFSET + sizeof(u32))
#define SYS_DATA_DCOC_OFFSET         (SYS_DATA_ANT_PHASE_OFFSET + sizeof(ant_phase_item_t))
#define SYS_DATA_START_CNT           (SYS_DATA_DCOC_OFFSET + sizeof(dcoc_item_t))

typedef enum {
	INDEX_SYS_DATA_VERSION = 0,
	INDEX_ANT_PHASE,
	INDEX_DCOC,
	INDEX_START_COUNT,
	INDEX_INVALID
} sys_data_index_t;

typedef struct {
	u32 calib;
	u32 check_code;
} ant_phase_item_t;

typedef struct {
	u16 dcoc_ch1_calib;
	u16 dcoc_ch2_calib;
	u32 check_code;
} dcoc_item_t;

typedef struct {
	u32 start_cnt;
	u32 check_code;
}start_cnt_item_t;

typedef struct _sys_data {
	u32 sys_data_version;
	ant_phase_item_t ant_phase;
	dcoc_item_t dcoc;
	start_cnt_item_t start_count;
} sys_data_t;

void sys_data_init(u32 version);

void *sys_data_version_item_get(void);
void *sys_data_ant_phase_item_get(void);
void *sys_data_dcoc_item_get(void);
void *sys_data_start_count_item_get(void);

void *sys_data_item_get(sys_data_index_t index);
bool sys_data_item_set(sys_data_index_t index, void *p);

#endif
