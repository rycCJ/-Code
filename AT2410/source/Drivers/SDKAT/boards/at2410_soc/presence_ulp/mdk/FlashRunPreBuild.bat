@echo off
IF "%1"=="" (
    ..\..\..\..\tools\scripts\BinFile2HeaderFile.exe  out_ramrun\ramrun.bin  ..\src\ramrun_image.c  ramrun_image
) ELSE (
	..\..\..\..\tools\scripts\BinFile2HeaderFile.exe  %1  ..\src\ramrun_image.c  ramrun_image
)
