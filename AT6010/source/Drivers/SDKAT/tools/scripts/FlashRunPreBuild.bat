setlocal enabledelayedexpansion
set "originalDir=%cd%"
set "foundPath="

:loop
if exist "tools\scripts\BinFile2HeaderFile.bat" (
    for %%I in ("%cd%") do set "currentDir=%%~fI"
    set "foundPath=!currentDir!\tools\scripts\BinFile2HeaderFile.bat"
    goto found
)

for %%I in ("%cd%") do set "current=%%~fI"

cd ..

for %%I in ("%cd%") do set "new=%%~fI"

if "!current!"=="!new!" (
    echo error: BinFile2HeaderFile.bat not found
    cd /d "%originalDir%"
    endlocal
    exit /b 1
)

goto loop

:found
cd /d "%originalDir%"
call "!foundPath!" out_ramrun\ramrun.bin  ..\src\ramrun_image.c  ramrun_image

endlocal
exit /b 0