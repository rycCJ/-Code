#include "sys_data.h"
#include "spi_flash_drv.h"
#include "bootrom_func.h"
#include "chip_defs.h"
#include "stdio.h"
#include "crc.h"
#include "string.h"

#define ITEM_GET_FUNC       \
{                           \
	sys_data_version_item_get,   \
	sys_data_ant_phase_item_get, \
	sys_data_dcoc_item_get,      \
	sys_data_start_count_item_get, \
}

typedef void *(*item_get_func_t)(void);

static const u32 m_item_size[INDEX_INVALID] = {sizeof(u32), sizeof(ant_phase_item_t),
                                               sizeof(dcoc_item_t), sizeof(start_cnt_item_t)};

static const u32 m_item_offset[INDEX_INVALID] = {SYS_DATA_VER_OFFSET, SYS_DATA_ANT_PHASE_OFFSET,
                                                 SYS_DATA_DCOC_OFFSET, SYS_DATA_START_CNT};

static sys_data_t *m_sys_data_ptr;

static const sys_data_t sys_data_default = {
	.sys_data_version = 0U,
	.ant_phase.calib = 0x013a0000U,	//0x13aU,	//delta==0,k=314
	.ant_phase.check_code = 0x8c15ce0cU,
	.dcoc.dcoc_ch1_calib = 0x0000u,
	.dcoc.dcoc_ch2_calib = 0x0000u,
	.dcoc.check_code = 0x00000000u,
};
/**
 * compare two byte_size content
 * @param old_item, new_item
 * @param byte_size
 * @return 0 - the content on the two addresses is same, no flash write & no flash erase
 *         1 - the content on the two addresses is not same, flash write & flash erase
 *         2 - the content on the two addresses is not same, flash write & no flash erase
 */
static u8 byte_diff_check(void *old_item, void *new_item, u32 byte_size)
{
	u8 ret, byte_old, byte_new, tmp;
	u32 same_cnt;

	ret = 2u;
	same_cnt = 0u;

	for (u32 i = 0u; i < byte_size; i++) {
		byte_old = *(u8 *)(old_item + i);
		byte_new = *(u8 *)(new_item + i);
		tmp = byte_old ^ byte_new;
		if (tmp != 0u) {
			if ((tmp & byte_new) > 0u) {
				/* not same & need to erase */
				ret = 1u;
				break;
			} else {
				/* not same & no need to erase */
			}
		} else {
			/* same & no need to write */
			same_cnt++;
		}
	}

	if (same_cnt == byte_size) {
		ret = 0u;
	}

	return ret;
}

void sys_data_init(u32 version)
{
	m_sys_data_ptr = (sys_data_t *)(FLASH_SYS_DATA_ADDR);
	if (m_sys_data_ptr->sys_data_version != version) {
		//g_sys_data = (void *)&sys_data_default;
	}
}

void *sys_data_item_get(sys_data_index_t index)
{
	u32 cc1, cc2;
	void *ret = NULL;

	item_get_func_t item_get_func_map[] = ITEM_GET_FUNC;

	if (index >= INDEX_INVALID) {
		return ret;
	} else if (INDEX_SYS_DATA_VERSION == index) {
		ret = item_get_func_map[INDEX_SYS_DATA_VERSION]();
	} else {
		ret = item_get_func_map[index]();
		if (NULL == ret) {
			ret = (void *)((u32)&sys_data_default + m_item_offset[index]);
		}
	}

	return ret;
}

bool sys_data_item_set(sys_data_index_t index, void *new_item)
{
	u32 read_byte_cnt, write_byte_cnt, tmp_crc32;
	sys_data_t tmp;
	void *old_item;
	u8 erase_flag = 0U, tmp_ret;

	if ((index >= INDEX_INVALID) || (new_item == NULL)) {
		return FALSE;
	}

	spi_flash_ll_read(SYS_DATA_OFFSET, sizeof(sys_data_t), &read_byte_cnt, (u8 *)&tmp);

	old_item = (void *)((u32)&tmp + m_item_offset[index]);

	/* compare all bytes except crc32 */
	tmp_ret = byte_diff_check(old_item, new_item, m_item_size[index] - sizeof(u32));
	if (0u == tmp_ret) {
		return FALSE;
	} else if (1u == tmp_ret) {
		spi_flash_erase(SYS_DATA_OFFSET, (SYS_DATA_OFFSET + SYS_DATA_SIZE));
		erase_flag = 1u;
	}

	if (INDEX_SYS_DATA_VERSION == index) {
		memcpy(&tmp, new_item, m_item_size[index]);
	} else {
		/* calculate new_item's crc32 */
		tmp_crc32 = bootrom_crc32((u8 *)new_item, m_item_size[index] - sizeof(u32));
		memcpy((void *)((u32)&tmp + m_item_offset[index]), new_item, m_item_size[index]);
		memcpy((void *)((u32)&tmp + m_item_offset[index] + m_item_size[index] - sizeof(u32)),
		    &tmp_crc32, sizeof(u32));
	}

	if (erase_flag == 1U) {
		spi_flash_write(SYS_DATA_OFFSET, sizeof(sys_data_t), &write_byte_cnt, (u8 *)&tmp);
	} else {
		spi_flash_write(SYS_DATA_OFFSET + m_item_offset[index],
		    m_item_size[index], &write_byte_cnt, (u8 *)((u32)&tmp + m_item_offset[index]));
	}
	return TRUE;
}
