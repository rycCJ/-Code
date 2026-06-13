#include "p25q21h.h"
#include "hal_spi_flash.h"

/* Private Variables -------------------------------------------------------*/
static u8 read_len;
static u8 get_id_cmd[4]   = {P25Q21H_READ_ID, 0xFF, 0xFF, 0xFF};
static u8 erase_4k[4]     = {P25Q21H_SECTOR_ERASE_4KB, 0x00, 0x00, 0x00};
static u8 write_enable[1] = {P25Q21H_WRITE_ENABLE};
static u8 stats_1[2]      = {P25Q21H_READ_STATUS_REG1, 0xFF};
static u8 stats_2[2]      = {P25Q21H_READ_STATUS_REG2, 0xFF};
static u8 state_reg[3]    = {P25Q21H_WRITE_STATUS_REG, 0x00, 0x00};

/* Function Definition ---------------------------------------------*/
/*
 * @brief  Check if the flash is free
 * @param  spix: SPI base address
 * @return 1 if free, 0 if busy
 */
u8 P25Q21H_is_free(spi_base_t spix)
{
	u8 ret    = 0;
	u8 buf[1] = {0};
	hal_spi_flash_write_cmd(spix, stats_1, 2, buf, &read_len);
	if ((buf[0] & 1u) != 1) {
		ret = 1;
	}
	return ret;
}

void P25Q21H_enable_quad_mode(spi_base_t spix, u8 en)
{
	u8 buf[2] = {0};
	hal_spi_flash_write_cmd(spix, stats_1, 2, &state_reg[1], &read_len);
	hal_spi_flash_write_cmd(spix, stats_2, 2, &state_reg[2], &read_len);
	if (en == 1u) {
		state_reg[2] |= (1 << 1);
	} else {
		state_reg[2] &= ~(1 << 1);
	}
	hal_spi_flash_write_cmd(spix, state_reg, 3, buf, &read_len);
}

void P25Q21H_read_id(spi_base_t spix, u8 *buf)
{
	hal_spi_flash_write_cmd(spix, get_id_cmd, 4, buf, &read_len);
}

void P25Q21H_write_enable(spi_base_t spix, u8 *buf)
{
	hal_spi_flash_write_cmd(spix, write_enable, 1, buf, &read_len);
}

void P25Q21H_erase_4k(spi_base_t spix, u32 addr, u8 *buf)
{
	for (u8 i = 1; i < 4; i++) {
		erase_4k[i] = (u8)((addr >> ((3 - i) * 8)) & 0xFF);
	}
	hal_spi_flash_write_cmd(SPI0, erase_4k, 4, buf, &read_len);
}

void P25Q21H_quad_write_data(spi_base_t spix, u32 addr, u8 *write_buf, u16 write_len)
{
	hal_spi_flash_write_quad(spix, addr, write_buf, write_len);
}

void P25Q21H_dual_write_data(spi_base_t spix, u32 addr, u8 *write_buf, u16 write_len)
{
	hal_spi_flash_write_dual(spix, addr, write_buf, write_len);
}

void P25Q21H_write_data(spi_base_t spix, u32 addr, u8 *write_buf, u16 write_len)
{
	hal_spi_flash_write_data(spix, addr, write_buf, write_len);
}

void P25Q21H_quad_read_data(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len)
{
	hal_spi_flash_read_data_quad(spix, addr, read_buf, read_len);
}

void P25Q21H_dual_read_data(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len)
{
	hal_spi_flash_read_data_dual(spix, addr, read_buf, read_len);
}

void P25Q21H_read_data(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len)
{
	hal_spi_flash_read_data(spix, addr, read_buf, read_len);
}