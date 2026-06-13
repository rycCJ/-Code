#ifndef __P25Q21H_H__
#define __P25Q21H_H__

#include "at_types.h"
#include "spi.h"

#define P25Q21H_WRITE_ENABLE      0x06
#define P25Q21H_WRITE_DISABLE     0x04
#define P25Q21H_READ_STATUS_REG1  0x05
#define P25Q21H_READ_STATUS_REG2  0x35
#define P25Q21H_WRITE_STATUS_REG  0x01
#define P25Q21H_PAGE_PROGRAM      0x02
#define P25Q21H_QUAD_PAGE_PROGRAM 0x32
#define P25Q21H_BLOCK_ERASE_64KB  0xD8
#define P25Q21H_BLOCK_ERASE_32KB  0x52
#define P25Q21H_SECTOR_ERASE_4KB  0x20
#define P25Q21H_CHIP_ERASE        0xC7
#define P25Q21H_READ_DATA         0x03
#define P25Q21H_FAST_READ         0x0B
#define P25Q21H_READ_ID           0x9F

u8   P25Q21H_is_free(spi_base_t spix);
void P25Q21H_read_id(spi_base_t spix, u8 *buf);
void P25Q21H_erase_4k(spi_base_t spix, u32 addr, u8 *buf);
void P25Q21H_enable_quad_mode(spi_base_t spix, u8 en);
void P25Q21H_write_enable(spi_base_t spix, u8 *buf);
void P25Q21H_write_data(spi_base_t spix, u32 addr, u8 *write_buf, u16 write_len);
void P25Q21H_dual_write_data(spi_base_t spix, u32 addr, u8 *write_buf, u16 write_len);
void P25Q21H_quad_write_data(spi_base_t spix, u32 addr, u8 *write_buf, u16 write_len);
void P25Q21H_read_data(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len);
void P25Q21H_dual_read_data(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len);
void P25Q21H_quad_read_data(spi_base_t spix, u32 addr, u8 *read_buf, u16 read_len);

#endif /* __P25Q21H_H */
