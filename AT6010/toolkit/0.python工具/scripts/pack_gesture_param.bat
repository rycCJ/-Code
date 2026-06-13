@echo off
chcp 65001 >nul
echo 正在打包广州丰海科技24G毫米波雷达手势调试工具 ......

pyinstaller -F -w --onefile --windowed --clean -noconsole --noconfirm ^
--name="广州丰海科技24G毫米波雷达手势调试工具" ^
--icon=infohand.ico ^
--add-data="gesture_param.py;." ^
--add-data="infohand.ico;." ^
--exclude-module=numpy ^
--exclude-module=scipy ^
--exclude-module=pandas ^
--exclude-module=matplotlib ^
--hidden-import=serial ^
--hidden-import=serial.tools ^
--hidden-import=serial.tools.list_ports ^
--hidden-import=tkinter ^
--hidden-import=tkinter.ttk ^
--collect-submodules=serial ^
--collect-submodules=tkinter ^
gesture_param.py

if exist "dist\广州丰海科技24G毫米波雷达手势调试工具.exe" (
    echo 打包成功
    echo 可执行文件位于: dist\广州丰海科技24G毫米波雷达手势调试工具.exe
    timeout /t 3
) else (
    echo 打包失败
    pause
)
