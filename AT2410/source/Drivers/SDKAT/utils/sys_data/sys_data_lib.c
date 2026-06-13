#include "sys_data.h"
#include "bootrom_func.h"

void *sys_data_version_item_get(void)
{
	u32 *version = (u32 *)(FLASH_SYS_DATA_ADDR + SYS_DATA_VER_OFFSET);

	return version;
}

void *sys_data_ant_phase_item_get(void)
{
	u32 cc1 = 0u, cc2 = 0u;
	ant_phase_item_t *ant_phase =
	        (ant_phase_item_t *)(FLASH_SYS_DATA_ADDR + SYS_DATA_ANT_PHASE_OFFSET);

	cc1 = *(u32 *)((u32)ant_phase + sizeof(ant_phase_item_t) - sizeof(u32));
	cc2 = bootrom_crc32((u8 *)ant_phase, sizeof(ant_phase_item_t) - sizeof(u32));
	if (cc1 != cc2) {
		ant_phase = NULL;
	}
	return ant_phase;
}

void *sys_data_dcoc_item_get(void)
{
	u32 cc1 = 0u, cc2 = 0u;
	dcoc_item_t *dcoc = (dcoc_item_t *)(FLASH_SYS_DATA_ADDR + SYS_DATA_DCOC_OFFSET);

	cc1 = *(u32 *)((u32)dcoc + sizeof(dcoc_item_t) - sizeof(u32));
	cc2 = bootrom_crc32((u8 *)dcoc, sizeof(dcoc_item_t) - sizeof(u32));
	if (cc1 != cc2) {
		dcoc = NULL;
	}

	return dcoc;
}

void *sys_data_start_count_item_get(void)
{
	start_cnt_item_t *start_cnt = (start_cnt_item_t *)(FLASH_SYS_DATA_ADDR + SYS_DATA_START_CNT);

	return &(start_cnt->start_cnt);
}
