# INTRODUCTION
This example illustrates how to dump range fft results from radar dsp . The results values are structured as frames which are same as the configured fmcw signal generator.  A value 0xFF 7F 02 62 3C 00 46 08 is inserted to each frame as a frame header so as to separate frames.

# FEATURE
- Select output port from uart0/uart1
- ADC sample rate 10.4MHz
- Range fft 256
- sweep bandwith 250MHz

# CONFIGURE
To change the detailed radar parameters, source files rawdata_base_main.c shall be modified. This is only for radar developers who are familiar with how fmcw works.

1. cfg_radar_hwa.h hardware accelerator-related configurations are provided.
   - FFT_SIZE: fft point, equal to adc chirp size in the  most case
   - FFT_OUT_VALID_RB: valid number of FFT output points
   - FFT_NUM_ADC_CH: the number of adc channels, equal to rx num in the  most case
   - FFT_INPUT_SIZE: fft input data point, equal to chirp size in the  most case
   - FFT_NFRAME: The number of chirp to be processed in each radar frame, equal to frame chirp num in  the most case
   - FFT_DC_CUT_ENABLE: remove dc
   - WIN_ENABLE: fft win enable or disable
2. target_config.h provides a macro to easily change the baudrate.
- UART_DUMP_BAUDRATE: uart Serial port data output baud rate
- UART_DUMP_PORT (output_config.c): select output port
  - 0: uart0
  - 1: uart1
3. cfg_radar_profile.h radar profile configure, pls ref radar configure doc.

# DATAFORMAT
  - eg: fft size: 256, output rb: 60, chirp num: 5
   
|        | chirp1 | chirp2 |chirp3 | chirp4 | chirp5|
|------  | ------ | -------|-----  | -------|---- |
|**rb_0**| c1_rb0 | c2_rb0 |c3_rb0 |c4_rb0  |c5_rb0|
|**rb_1**| c1_rb1 | c2_rb1 |c3_rb1 |c4_rb1  |c5_rb1|
|**rb_2**| c1_rb2 | c2_rb2 |c3_rb2 |c4_rb2  |c5_rb2|
|**rb_3**| c1_rb3 | c2_rb3 |c3_rb3 |c4_rb3  |c5_rb3|
|**...**| ...     | ...    |...    |...     |.....|
|**rb_60**| c1_rb60 | c2_rb60 |c3_rb60 |c4_rb60 |cn_rb60|

**note**: rb:32bit IQ DATA, I:S16,Q:S16

# HOW TO USE
1. Check configure items as above
2. Build the target
3. Connect the select port to USB tools (eg. FTDI)
4. Download and reset the AT2410 board
5. Use PC tools  to capture data

