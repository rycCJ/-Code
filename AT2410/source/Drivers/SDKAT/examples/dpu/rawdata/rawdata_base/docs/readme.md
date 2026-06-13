# INTRODUCTION
This example illustrates how to sample raw if adc values using fft built-in dma. The raw adc values are structured as frames which are same as the configured fmcw signal generator. A value 0xFF 7F 02 20 3C 00 46 08 is inserted to each frame as a frame header so as to separate frames.

# FEATURE
- Select output port from uart0/uart1
- System clock frequency 52MHz
- ADC sample rate 10MHz
- sweep bandwith 250MHz

# CONFIGURE
To change the detailed radar parameters, source files rawdata_base_main.c shall be modified. This is only for radar developers who are familiar with how fmcw works.
- NUM_ANT: number of antennas
- NUM_CHIRP: chirps in a sub-frame
- HEADER_DAT_SIZE: frame header data length
- NUM_FRAME: frames quantity, set to 65536 means forever
- NUM_SAMPLE_PER_CHIRP: sample points quantity in a chirp
- ADC_DAT_SIZE: the length of data received by the receiving antenna in one frame
  
1. output_config.h provides a macro to easily change the baudrate.
- UART_BAUDRATE_SET: uart Serial port data output baud rate
- ADC_OUTPUT_PORT_SEL (output_config.c): select output port
  - 0: uart0, TX pin: M6, RX pin: M7
  - 1: uart1, TX pin: M8, RX pin: M9
  
2. clk_cfg.h provides a macro to easily change the baudrate.
- UART_BAUDRATE_SET: uart Serial port data output baud rate
  
3. cfg_radar_profile.h radar profile configure, pls ref radar configure doc.

# DATAFORMAT
  - eg: rx num: 2, output rb: 256, chirp num: 5
   
|        | chirp1 | chirp2 |chirp3 | chirp4 | chirp5|
|------  | ------ | -------|-----  | -------|----   |
|**rb_0**| c1_R1_rb0 | c2_R1_rb0 |c3_R1_rb0 |c4_R1_rb0  |c5_R1_rb0|
|**rb_1**| c1_R2_rb0 | c2_R2_rb0 |c3_R2_rb0 |c4_R2_rb0  |c5_R2_rb0|
|**rb_2**| c1_R1_rb1 | c2_R1_rb1 |c3_R1_rb1 |c4_R1_rb1  |c5_R1_rb1|
|**rb_3**| c1_R2_rb1 | c2_R2_rb1 |c3_R2_rb1 |c4_R2_rb1  |c5_R2_rb1|
|**...** | ...       | ...       |...       |...        |.....    |
|**rb_511**| c1_R2_rb255 | c2_R2_rb255 |c3_R2_rb255 |c4_R2_rb255 |cn_R2_rb255|

# HOW TO USE
1. Check configure items as above
2. Build the target
3. Connect the select port to USB tools (eg. FTDI)
4. Download and reset the AT2410 board
5. Use PC tools to save rawdata
6. Use PC tools to show the wave drawn from raw adc value
