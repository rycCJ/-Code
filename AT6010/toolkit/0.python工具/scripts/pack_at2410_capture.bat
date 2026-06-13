@echo off
chcp 65001 >nul
echo 正在打包广州丰海科技隔空24G毫米波雷达可视化工具 ......

pyinstaller -F -w --onefile --windowed --clean ^
--name="广州丰海科技隔空24G毫米波雷达可视化工具" ^
--icon=infohand.ico ^
--add-data="at2410_capture.py;." ^
--add-data="infohand.ico;." ^
--exclude-module=scipy ^
--exclude-module=pandas ^
--hidden-import=serial ^
--hidden-import=matplotlib ^
--hidden-import=matplotlib.pyplot ^
--hidden-import=matplotlib.backends.backend_tkagg ^
--hidden-import=serial.tools ^
--hidden-import=serial.tools.list_ports ^
--hidden-import=tkinter ^
--hidden-import=tkinter.ttk ^
--hidden-import=tkinter.messagebox ^
--hidden-import=tkinter.filedialog ^
--hidden-import=tkinter.scrolledtext ^
--hidden-import=importlib.metadata ^
--collect-submodules=serial ^
--collect-submodules=tkinter ^
--collect-submodules=matplotlib ^
at2410_capture.py

if exist "dist\广州丰海科技隔空24G毫米波雷达可视化工具.exe" (
    echo 打包成功
    echo 可执行文件位于: dist\广州丰海科技隔空24G毫米波雷达可视化工具.exe
    timeout /t 3
) else (
    echo 打包失败
    pause
)
