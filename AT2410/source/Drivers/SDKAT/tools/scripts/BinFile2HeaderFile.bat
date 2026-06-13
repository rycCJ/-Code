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

echo ramrun_image_len = !FILE_SIZE!

set "COUNT=-1"
set "BUFFER="
set "TAIL_BUFFER="
set "FIELDS="
set /a intgral_line_num=FILE_SIZE/16
set /a tail_line_size=FILE_SIZE%%16
set "line_num=1"

@REM echo intgral_line_num = !intgral_line_num!
@REM echo tail_line_size = !tail_line_size!

certutil -dump -f "%INPUT_FILE%" | findstr /r "^[ ]*[0-9A-F]{2} [0-9A-F ]*" | findstr /v "CertUtil" > temp.txt
for /f "tokens=2-17" %%A in (temp.txt) do (
    set "FIELDS=%%A %%B %%C %%D %%E %%F %%G %%H %%I %%J %%K %%L %%M %%N %%O %%P"
    if !line_num! GTR !intgral_line_num! (
        set TAIL_BUFFER=!FIELDS!
        goto :tail_line
    )

    for %%B in (!FIELDS!) do (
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
                    set /a line_num+=1
                )
            )
        )
    )
)

:tail_line
if !tail_line_size! NEQ 0 (
    set /a COUNT=0
    for %%B in (!TAIL_BUFFER!) do (
        if not "%%B"=="" (
            set /a COUNT+=1
            set "BUFFER=!BUFFER!0x%%B, "
            if !COUNT! GEQ !tail_line_size! (
                echo    !BUFFER! >> "%OUTPUT_FILE%"
                goto :end
            )
        )
    )
)

:end
echo }; >> "%OUTPUT_FILE%"

echo Conversion complete! Output written to "%OUTPUT_FILE%"

del temp.txt
exit /b 0