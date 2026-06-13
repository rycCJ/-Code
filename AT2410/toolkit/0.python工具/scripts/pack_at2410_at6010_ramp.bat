@echo off
chcp 65001 >nul
echo 正在打包广州丰海科技隔空科技AT2410_AT6010毫米波雷达波形配置工具 ......

pyinstaller -F -w --onefile --windowed --clean -noconsole --noconfirm ^
--name="广州丰海科技隔空科技AT2410_AT6010毫米波雷达波形配置工具" ^
--icon=infohand.ico ^
--add-data="at2410_at6010_ramp.py;." ^
--add-data="infohand.ico;." ^
--exclude-module=numpy ^
--exclude-module=scipy ^
--exclude-module=pandas ^
--exclude-module=matplotlib ^
--hidden-import=PIL ^
--hidden-import=tkinter ^
--hidden-import=tkinter.ttk ^
--collect-submodules=PIL ^
--collect-submodules=tkinter ^
at2410_at6010_ramp.py

if exist "dist\广州丰海科技隔空科技AT2410_AT6010毫米波雷达波形配置工具.exe" (
    echo 打包成功
    echo 可执行文件位于: dist\广州丰海科技隔空科技AT2410_AT6010毫米波雷达波形配置工具.exe
    timeout /t 3
) else (
    echo 打包失败
    pause
)
