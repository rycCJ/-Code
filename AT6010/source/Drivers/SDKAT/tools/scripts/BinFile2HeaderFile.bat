@echo off
setlocal enabledelayedexpansion

set "INPUT_FILE=%~1"
set "OUTPUT_FILE=%~2"
set "ARRAY_NAME=%~3"

if not exist "%INPUT_FILE%" (
    echo Input file "%INPUT_FILE%" not found!
    exit /b 1
)

for %%I in (%INPUT_FILE%) do set "FILE_SIZE=%%~zI"

(
    echo const int %ARRAY_NAME%_len = %FILE_SIZE%;
    echo const unsigned char %ARRAY_NAME%[%FILE_SIZE%] = {
) > "%OUTPUT_FILE%"

set "COUNT=-1"
set "BUFFER="

for /f "tokens=2-17" %%A in ('certutil -dump -f "%INPUT_FILE%" ^| findstr /r "^[ ]*[0-9A-F]{2} [0-9A-F ]*" ^| findstr /v "CertUtil"') do (
    for %%B in (%%A %%B %%C %%D %%E %%F %%G %%H %%I %%J %%K %%L %%M %%N %%O %%P) do (
        if not "%%B"=="" (
            if "!COUNT!"=="-1" (
                set /a COUNT=0
            ) else (
                set /a COUNT+=1
                set "BUFFER=!BUFFER!0x%%B, "
                if !COUNT! GEQ 16 (
                    echo    !BUFFER! >> "%OUTPUT_FILE%"
                    set "BUFFER="
                    set "COUNT=0"
                )
            )
        )
    )
)

@REM echo    !BUFFER!
@REM echo    COUNT= !COUNT!

set /a "LENGTH= (!COUNT! + 2)"
if defined BUFFER if "!BUFFER!" NEQ "" (
    set "BUFFER=!BUFFER:~0,-%LENGTH%!"
    echo    !BUFFER! >> "%OUTPUT_FILE%"
)

echo }; >> "%OUTPUT_FILE%"

echo Conversion complete! Output written to "%OUTPUT_FILE%"
exit /b 0
