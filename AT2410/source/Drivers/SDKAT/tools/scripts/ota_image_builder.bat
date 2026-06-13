@echo off
cls

set "OUT_OTA_BIN=out_ota_bin"
set "VERSION=v0.6.1"
set "CUST_VER=v0.1"

set "INPUT_BIN_NAME=%1"
set "INPUT_BIN_FILE=out\%INPUT_BIN_NAME%.bin"

SET "MKIMAGE_PATH=..\..\..\..\tools\win_tools\mkimage.exe"
SET "SBL_PATH=..\..\..\..\tools\bins\SBL.bin"

if not exist "%OUT_OTA_BIN%" (
    mkdir "%OUT_OTA_BIN%"
)

if "%INPUT_BIN_NAME%" == "" (
	echo Please enter firmware name!
	exit /b 1
)

if not exist "%INPUT_BIN_FILE%" (
	echo No "%INPUT_BIN_FILE%" file found!
	echo Please compile the project first!
	exit /b 2
)

START "" /WAIT "%MKIMAGE_PATH%" --type=normal --no_header --sbl="%SBL_PATH%"  --version=0.1  --firmware="%INPUT_BIN_FILE%" --output="%OUT_OTA_BIN%\%INPUT_BIN_NAME%_flash_%VERSION%.bin"
START "" /WAIT "%MKIMAGE_PATH%" --type=ota --ota_ver=0.1 --force_ug=1 --ota="%INPUT_BIN_FILE%"  --output="%OUT_OTA_BIN%\%INPUT_BIN_NAME%_ota_%VERSION%.bin"
echo  build %INPUT_BIN_NAME% image completed

del .\out\*.bin /Q

exit /b 0
