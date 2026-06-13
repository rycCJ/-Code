# INTRODUCTION
This example demonstrates how to transplant OTA functionality in the DPU routine. The radar module reserves communication capabilities for the first 5 seconds after power-on, during which OTA commands must be sent to initiate the OTA upgrade.

# FEATURE
- The serial port for outputting logs is UART1, with a baud rate of 921600
- The serial port for CI communication is UART0, with a baud rate of 921600
- The serial port for dumping data is UART0, with a baud rate of 3250000
- ADC sample rate 10MHz
- sweep bandwith 250MHz

# HOW TO USE
1. Compile the project and download the generated rawdata_ota_test_flashimage.bin file to the AT2410 development board.
2. Modify the output log information, recompile, and obtain the rawdata_ota_test_ota.bin file with different log information from step 1.
3. Use the Airtouch_OTA_Tool tool to transmit the rawdata_ota_test_ota.bin from step 2 to the AT2410 development board via OTA.
4. Reset the AT2410 development board and verify if the log information is correct.