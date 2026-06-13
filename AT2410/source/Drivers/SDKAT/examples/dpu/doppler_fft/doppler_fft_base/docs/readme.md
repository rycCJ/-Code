# INTRODUCTION
This example illustrates how to dump doppler fft and cfar results from radar dsp. The results values are structured as frames which are same as the configured fmcw signal generator. A value 0xFF 7F 02 62 3C 00 46 08 is inserted to each frame as a frame header so as to separate frames.

# FEATURE
- Select output port from uart0/uart1
- System clock frequency 52MHz
- ADC sample rate 10.4MHz
- Range fft 256
- Doppler fft 128
- sweep bandwith 250MHz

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

2. cfg_radar_profile.h radar profile configure, pls ref radar configure doc
3. target_config.h provides a macro to easily change the baudrate.
    - UART_DUMP_BAUDRATE: uart Serial port data output baud rate
    - UART_DUMP_PORT: select output port
# DATAFORMAT
  - eg: rangefft: 256, dopplerfft: 128, valid rb: 20, chirp num: 128 
   
|        | v0   | v1   |v2   | v3  | ...| v127|
|------  | -----| -----|-----| --- |----|----|
|**r0**  | v0_r0  | v1_r0  |v2_r0  |v3_r0  | ...|v127_r0|
|**r1**  | v0_r1  | v1_r1  |v2_r1  |v3_r1  | ...|v127_r1|
|**r2**  | v0_r2  | v1_r2  |v2_r2  |v3_r2  | ...|v127_r2|
|**r3**  | v0_r3  | v1_r3  |v2_r3  |v3_r3  | ...|v127_r3|
|**...** | ...    | ...    |...    |...    | ...| ...  |
|**r19** | v0_r19 | v1_r19 |v2_r19 |v3_r19 | ...|v127_r19|

**note**: vb: 32bit IQ DATA, I: S16, Q: S16

# HOW TO USE
1. Check configure items as above
2. Build the target
3. Connect the select port to USB tools (eg. FTDI)
4. Download and reset the AT2410 board
5. Use PC tools to capture data

