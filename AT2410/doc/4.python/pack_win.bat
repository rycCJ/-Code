@echo off
chcp 65001 >nul
echo 正在打包窗数据生成工具 ......

pyinstaller --onefile --windowed --clean --noconfirm ^
--name="窗数据生成工具" ^
--icon=infohand.ico ^
--add-data="win_tools.py;." ^
--add-data="infohand.ico;." ^
--exclude-module=matplotlib ^
--exclude-module=pandas ^
--exclude-module=scipy ^
--hidden-import=numpy ^
--hidden-import=tkinter ^
--hidden-import=tkinter.ttk ^
--collect-all=tkinter ^
win_tools.py

if exist "dist\窗数据生成工具.exe" (
    echo 打包成功！
    echo 可执行文件位于: dist\窗数据生成工具.exe
    timeout /t 3
) else (
    echo 打包失败！
    pause
)
