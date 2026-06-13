# INTRODUCTION
This example illustrates how to dump doppler fft and cfar results from radar dsp. The results values are structured as frames which are same as the configured fmcw signal generator. A value 0xFF 7F 02 62 3C 00 46 08 is inserted to each frame as a frame header so as to separate frames.

# FEATURE
- Select output port from uart0/uart1
- System clock frequency 52MHz
- ADC sample rate 10.4MHz
- Range fft 256
- Doppler fft 128
- Cfar ca-cfar
- Sweep bandwith 250MHz

# CONFIGURE
   
1. cfg_radar_hwa.h hardware accelerator-related configurations are provided.
   - FFT_RSIZE: range fft point,equal to adc chirp size in the  most case
   - FFT_VSIZE: doppler fft point,equal to frame chirp num in the  most case
   - FFT_OUT_VALID_RB: valid number of FFT output points
   - FFT_OUT_VALID_VB: always equal to FFT_VSIZE
   - FFT_DC_CUT_ENABLE: remove dc offset
   - FFT_OUT_IS_POWER: Power Spectrum |X(k)|^2 or complex data |X(k)| 
   - FFT_NUM_ADC_CH: the number of adc channels, equal to rx num in the  most case
   - FFT_INPUT_SIZE: fft input data point,equal to chirp size in the  most case
   - WIN_ENABLE: fft win enable or disable
   - CA_CFAR_ENABLE：cfar enable
   - CFAR_THR_ABS: cfar absolute threshold, cfar process only if data > CFAR_THR_ABS
   - CFAR_VEL_BOUNDARY_PADDING: velocity cfar padding mode, mirror or cyclic
   - CFAR_VEL_GUARD_CELL: velocity cfar guard cell
   - CFAR_VEL_REF_CELL: velocity cfar ref cell,inclue guard cell, total ref cell = left cell (ref cell - guard cell) + right cell (ref cell - guard cell)
   - CFAR_VEL_THR_FACTOR: velocity cfar threshold factor, cell value > (sum(total_ref_cell_value)/total_ref_cell * CFAR_VEL_THR_FACTOR/2) 
   - CFAR_RGE_BOUNDARY_PADDING: range cfar padding mode, mirror or cyclic 
   - CFAR_RGE_GUARD_CELL: range cfar ref cell,inclue guard cell, total ref cell = left cell (ref cell - guard cell) + right cell (ref cell - guard cell)
   - CFAR_RGE_THR_FACTOR: range cfar threshold factor, cfar alarm if cell value > (sum(total_ref_cell_value)/total_ref_cell * CFAR_VEL_THR_FACTOR/2)
   - CFAR_RGE_THR_VB0: doppler fft idx0 threshold factor, if cell idx = idx0, set CFAR_RGE_THR_VB0 to ranget cfar threshold factor

2. cfg_radar_profile.h radar profile configure, pls ref radar configure doc
3. target_config.h provides a macro to easily change the baudrate.
    - UART_DUMP_BAUDRATE: uart Serial port data output baud rate
    - UART_DUMP_PORT: select output port
# DATAFORMAT
  - eg: rangefft: 256, dopplerfft: 128, valid rb: 20, chirp num: 128, cfar: ca_cfar
   
|        | v0   | v1   |v2   | v3  | ...| v127|
|------  | -----| -----|-----| --- |----|----|
|**r0**  | v0_r0  | v1_r0  |v2_r0  |v3_r0  | ...|v127_r0|
|**r1**  | v0_r1  | v1_r1  |v2_r1  |v3_r1  | ...|v127_r1|
|**r2**  | v0_r2  | v1_r2  |v2_r2  |v3_r2  | ...|v127_r2|
|**r3**  | v0_r3  | v1_r3  |v2_r3  |v3_r3  | ...|v127_r3|
|**...** | ...    | ...    |...    |...    | ...| ...  |
|**r19** | v0_r19 | v1_r19 |v2_r19 |v3_r19 | ...|v127_r19|

dopper fft map to cfar bitmap 

|        | bitmap0                | bitmap1               |
|------  | -----                  |   ----                |
|**r0**  | bit0_v0_r0 ...bit31_v31_r0 | bit0_v32_r0...bit31_v127_r0|
|**r1**  | bit0_v0_r1 ...bit31_v31_r1 | bit0_v32_r1...bit31_v127_r1|
|**r2**  | bit0_v0_r2 ...bit31_v31_r2 | bit0_v32_r2...bit31_v127_r2|
|**r3**  | bit0_v0_r3 ...bit31_v31_r3 | bit0_v32_r3...bit31_v127_r3|
|**...** |      ... | ...|
|**r19** | bit0_v0_r19 ...bit31_v31_r19 | bit0_v32_r19...bit31_v127_r19|

**note**: bitmap: 32bit

# HOW TO USE
1. Check configure items as above
2. Build the target
3. Connect the select port to USB tools (eg. FTDI)
4. Download and reset the AT2410 board
5. Use PC tools to capture data

