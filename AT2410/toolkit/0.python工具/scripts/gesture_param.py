import os
import re
import time
import math
import struct
import serial
import threading
import tkinter as tk
from tkinter import ttk
from datetime import datetime
import serial.tools.list_ports


# 隐藏芯片厂商
DEFAULT_SHOW_VENDOR = True

# 默认芯片厂商["斯凯瑞利", "隔空科技"]
DEFAULT_CHIRP_VENDOR = "隔空科技"

# 版本信息
APP_VERSION = "v1.0.4 - 2026-06-10 18:45:00"

# 标题信息
TITLE_INFO = "广州市丰海科技股份有限公司 - 24G毫米波雷达手势调试工具"

# 作者信息( @ 卢家乐)
AUTHOR_INFO = " @ 卢家乐"


# 自定义弹窗类
class CustomMessageBox:
    """自定义消息弹窗类，替代tkinter默认的messagebox"""

    @staticmethod
    def show_info(parent, title, message, icon_path=None):
        """显示信息弹窗"""
        CustomMessageBox._create_dialog(parent, title, message, "info", icon_path)

    @staticmethod
    def show_warning(parent, title, message, icon_path=None):
        """显示警告弹窗"""
        CustomMessageBox._create_dialog(parent, title, message, "warning", icon_path)

    @staticmethod
    def show_error(parent, title, message, icon_path=None):
        """显示错误弹窗"""
        CustomMessageBox._create_dialog(parent, title, message, "error", icon_path)

    @staticmethod
    def _create_dialog(parent, title, message, dialog_type, icon_path=None):
        """创建自定义弹窗"""
        # 创建弹窗窗口
        dialog = tk.Toplevel(parent)
        dialog.title(title)
        dialog.geometry("480x260")
        # 弹窗不允许最大化
        dialog.resizable(False, False)
        dialog.configure(bg="#F0F8FF")

        # 设置弹窗图标
        if icon_path and os.path.exists(icon_path):
            try:
                dialog.iconbitmap(icon_path)
            except:
                pass
        else:
            try:
                dialog.iconbitmap(parent.iconbitmap())
            except:
                pass

        # 正确计算居中位置
        dialog.transient(parent)
        dialog.grab_set()
        x = parent.winfo_x() + (parent.winfo_width() - 400) // 2
        y = parent.winfo_y() + (parent.winfo_height() - 220) // 2
        dialog.geometry(f"400x260+{x}+{y}")

        # 定义图标样式(完全自定义，无字体依赖)
        if dialog_type == "info":
            icon_bg = "#40A080"     # 蓝绿色
            icon_border = "#207060" # 深一点的边框色
            icon_text = "i"         # 纯文本符号
            icon_fg = "#FFFFFF"     # 白色文字
        elif dialog_type == "warning":
            icon_bg = "#F0F88F"     # 浅黄色(更接近原警告色)
            icon_border = "#F0A020" # 橙色边框
            icon_text = "!"         # 纯文本符号
            icon_fg = "#000000"     # 黑色文字
        else:  # error
            icon_bg = "#FFCCCC"     # 浅红色
            icon_border = "#E04040" # 红色边框
            icon_text = "×"         # 纯文本符号
            icon_fg = "#000000"     # 黑色文字

        # 主容器
        main_frame = tk.Frame(dialog, bg="#F0F8FF", padx=20, pady=20)
        main_frame.pack(fill=tk.BOTH, expand=True)

        # Canvas绘制带边框的圆形图标
        icon_canvas = tk.Canvas(main_frame, width=60, height=60, bg="#F0F8FF", highlightthickness=0)
        # 1. 绘制外边框(模拟原emoji的框)
        icon_canvas.create_oval(3, 3, 57, 57, fill=icon_border, outline="")
        # 2. 绘制内圆(背景色)
        icon_canvas.create_oval(5, 5, 55, 55, fill=icon_bg, outline="")
        # 3. 绘制文字(居中)
        icon_canvas.create_text(30, 30, text=icon_text, font=("微软雅黑", 28, "bold"), fill=icon_fg)
        icon_canvas.pack(pady=(10, 15))

        # 消息文本
        msg_label = tk.Label(
            main_frame, 
            text=message, 
            font=("微软雅黑", 10),
            wraplength=350,
            justify=tk.CENTER,
            bg="#F0F8FF"
        )
        msg_label.pack(pady=(0, 20))

        # 按钮样式(兼容打包环境)
        btn_style = ttk.Style(dialog)
        # 强制统一主题
        btn_style.theme_use("clam")
        btn_style.configure("Dialog.TButton",
                           font=("微软雅黑", 10, "bold"),
                           padding=(30, 8),
                           relief="flat")
        btn_style.map("Dialog.TButton",
                      foreground=[("!disabled", "#FFFFFF")],
                      background=[("!disabled", "#40A080"),
                                  ("active", "#207060"),
                                  ("pressed", "#105040")])

        # 确认按钮
        ok_btn = ttk.Button(
            main_frame, 
            text="确 定", 
            command=dialog.destroy,
            style="Dialog.TButton",
            width=10
        )
        ok_btn.pack(pady=(0, 10))

        # 等待弹窗关闭
        parent.wait_window(dialog)


# 雷达调试工具类
class RadarDebugTool:
    def __init__(self, root):
        self.root = root
        self.root.title(f"{TITLE_INFO}({APP_VERSION}){AUTHOR_INFO}")
        self.root.geometry("1050x730")
        # 不允许窗口最大化
        self.root.resizable(True, True)
        # 设置主窗口背景色
        self.bg_color = "#F0F8FF"
        self.root.configure(bg=self.bg_color)

        # 绑定窗口关闭事件
        self.root.protocol("WM_DELETE_WINDOW", self._on_window_close)

        # 绑定窗口大小变化事件
        self.root.bind("<Configure>", self._on_window_configure)

        # 获取并保存图标路径
        self.icon_path = self._get_icon_path()
        # 设置主窗口图标
        if self.icon_path:
            try:
                self.root.iconbitmap(self.icon_path)
            except:
                pass

        # 串口对象
        self.ser = None
        self.is_serial_open = False

        # 手势识别相关变量
        self.gesture_thread = None
        self.gesture_running = False

        # 手势计数变量(支持6种手势)
        self.left_count = 0
        self.right_count = 0
        self.up_count = 0
        self.down_count = 0
        self.forward_count = 0
        self.backward_count = 0
        self.total_count = 0

        # 亮/熄屏状态变量
        self.screen_status = 0      # 0:未知, 1:亮屏, 2:熄屏
        self.last_screen_time = 0   # 最后收到亮屏状态的时间

        # 亮屏/熄屏次数统计变量
        self.screen_on_count = 0    # 亮屏次数统计
        self.screen_off_count = 0   # 熄屏次数统计
        self.last_screen_status = 0 # 上次的屏幕状态，用于检测状态变化

        # 雷达数据变量(最近的目标数据)
        self.angle = 0              # 角度 (°)
        self.distance = 0           # 距离 (cm)
        self.speed = 0.0            # 速度 (m/s)
        self.snr = 0.0              # 信噪比 (dB)
        self.power = 0.0            # 功率 (dB)
        self.amplitude = 0.0        # 幅值

        # 镜像选项
        self.mirror_left_right = tk.BooleanVar(value=False)  # 左右镜像
        self.mirror_up_down = tk.BooleanVar(value=False)     # 上下镜像

        # 动画启用选项
        self.enable_animation = tk.BooleanVar(value=False)   # 启用动画(默认不勾选)

        # 隐藏左侧栏选项
        # self.hide_left_panel = tk.BooleanVar(value=True)
        self.hide_left_panel = tk.BooleanVar(value=False)    # 隐藏左侧栏(默认不勾选)

        # 保存左侧栏的原始宽度
        self.left_panel_width = 400
        # 标记是否正在切换中，防止递归调用
        self.is_toggling = False

        self.last_gesture_time = 0
        self.last_gesture_time_str = ""      # 最后手势时间字符串
        self.last_gesture_type_str = ""      # 最后手势类型
        self.current_gesture = 0             # 0:无, 1:左, 2:右, 3:上, 4:下, 5:前, 6:后

        # 动画相关变量
        self.gesture_animation_timer = None  # 手势动画定时器
        self.screen_animation_timer = None   # 亮/熄屏动画定时器
        self.current_animation_step = 0      # 当前动画步数 (0=完整,1=减1,2=减2,3=消失)

        # 非动画模式定时器
        self.gesture_clear_timer = None      # 手势清除定时器
        self.screen_clear_timer = None       # 亮/熄屏清除定时器

        # 存储完整的手势文本
        self.full_gesture_text_map = {
            1: "左👈👈👈",
            2: "右👉👉👉",
            3: "上👆👆👆",
            4: "下👇👇👇",
            5: "前👉👈",
            6: "后👈👉"
        }

        # 存储完整亮/熄屏文本
        self.full_screen_text_map = {
            1: "亮💡💡💡",
            2: "熄💡💡💡"
        }

        # 帧格式定义
        self.HEADER = 0x55AA55BB
        self.TAILER = 0x55CC55DD
        self.GESTURE_CMD = 0x07
        self.DATA_CMD = 0x12                 # 包含所有数据的指令码

        # 芯片厂商映射
        self.chip_vendor_map = {
            0: "斯凯瑞利",
            1: "隔空科技"
        }
        self.chip_vendor_reverse_map = {v: k for k, v in self.chip_vendor_map.items()}

        # 厂商对应的指令码和配置项
        self.vendor_config_map = {
            0: {  # 斯凯瑞利
                "cmd": 0x0D,
                "label": "采数类型:",
                "options": ["正常算法逻辑", "采集原始数据", "采集FFT1D数据"]
            },
            1: {  # 隔空科技
                "cmd": 0x10,
                "label": "UTX2复用:",
                "options": ["作为普通GPIO", "作为串口发送引脚"]
            }
        }

        # 全系列波特率选项
        self.baud_list_full = [
            "1200", "1800", "2400", "4800", "9600", "14400", "19200",
            "38400", "57600", "115200", "240400", "460800", "500000",
            "576000", "921600", "1000000", "1152000", "1500000",
            "1625000", "2000000", "2500000", "3000000", "3250000",
            "3500000", "4000000", "6000000", "6500000"
        ]

        # 斯凯瑞利支持的波特率列表(最大2500000)
        self.baud_list_skyrel = [
            "1200", "1800", "2400", "4800", "9600", "14400", "19200",
            "38400", "57600", "115200", "240400", "460800", "500000",
            "576000", "921600", "1000000", "1152000", "1500000",
            "1625000", "2000000", "2500000"
        ]

        # 隔空科技支持的波特率列表(最大3250000)
        self.baud_list_air = [
            "1200", "1800", "2400", "4800", "9600", "14400", "19200",
            "38400", "57600", "115200", "240400", "460800", "500000",
            "576000", "921600", "1000000", "1152000", "1500000",
            "1625000", "2000000", "2500000", "3000000", "3250000"
        ]

        # 采集数据类型映射(斯凯瑞利)
        self.data_ctype_map = {
            0: "正常算法逻辑",
            1: "采集原始数据",
            2: "采集FFT1D数据"
        }
        # 反向映射 - 文本: 编码
        self.data_ctype_reverse_map = {v: k for k, v in self.data_ctype_map.items()}

        # UTX2 GPIO功能映射(隔空科技)
        self.utx2_gpio_map = {
            0: "作为普通GPIO脚",
            1: "作为串口发送脚"
        }
        # 反向映射 - 文本: 编码
        self.utx2_gpio_reverse_map = {v: k for k, v in self.utx2_gpio_map.items()}

        # 波特率映射表 - 波特率值: 对应编码
        self.baudrate_code_map = {
            1200: 0x00,
            1800: 0x01,
            2400: 0x02,
            4800: 0x03,
            9600: 0x04,
            14400: 0x05,
            19200: 0x06,
            38400: 0x07,
            57600: 0x08,
            115200: 0x09,
            240400: 0x0A,
            460800: 0x0B,
            500000: 0x0C,
            576000: 0x0D,
            921600: 0x0E,
            1000000: 0x0F,
            1152000: 0x10,
            1500000: 0x11,
            1625000: 0x12,
            2000000: 0x13,
            2500000: 0x14,
            3000000: 0x15,
            3250000: 0x16,
            3500000: 0x17,
            4000000: 0x18,
            6000000: 0x19,
            6500000: 0x1A,
        }

        # 反向映射 - 编码: 波特率值
        self.code_baudrate_map = {v: k for k, v in self.baudrate_code_map.items()}

        # 日志级别映射(索引即对应的值)
        self.log_level_map = [
            "无日志输出",
            "仅输出错误日志",
            "输出警告和错误日志",
            "输出信息、警告和错误日志",
            "输出调试、信息、警告和错误日志",
            "输出所有日志"
        ]

        # 初始化样式
        self._init_style()
        # 初始化UI
        self._init_ui()
        # 设置默认参数
        self._set_default_params()

        # 初始化时禁用所有调试控件
        self._set_debug_controls_state(tk.DISABLED)
        
        # 字体调整定时器
        self.font_adjust_timer = None

    def _get_icon_path(self):
        """获取图标文件路径，增加容错性"""
        # 尝试当前目录
        icon_name = "infohand.ico"
        if os.path.exists(icon_name):
            return os.path.abspath(icon_name)

        # 尝试脚本所在目录
        try:
            script_dir = os.path.dirname(os.path.abspath(__file__))
            icon_path = os.path.join(script_dir, icon_name)
            if os.path.exists(icon_path):
                return icon_path
        except:
            pass

        # 找不到图标文件
        return None

    def _init_style(self):
        """初始化界面样式"""
        self.style = ttk.Style(self.root)
        self.style.theme_use("clam")

        # 配置ttk.Frame的背景色样式
        self.style.configure("Custom.TFrame", background=self.bg_color)

        # 配置LabelFrame样式
        self.style.configure("TLabelframe",
                            font=("微软雅黑", 9, "bold"),
                            foreground="#2060A0",
                            background=self.bg_color)
        self.style.configure("TLabelframe.Label",
                            font=("微软雅黑", 9, "bold"),
                            foreground="#2060A0",
                            background=self.bg_color)

        # 配置按钮样式
        self.style.configure("Custom.TButton",
                            font=("微软雅黑", 10, "bold"),
                            padding=(10, 4),
                            foreground="#FFFFFF",
                            background="#40A080",
                            borderwidth=0,
                            relief="flat",
                            focuscolor="none")

        self.style.map("Custom.TButton",
                       background=[("active", "#207060"),
                                   ("pressed", "#105040"),
                                   ("disabled", "#B0C0C0")],
                       foreground=[("disabled", "#F0F0F0")],
                       relief=[("pressed", "flat"),
                               ("!pressed", "flat")])

        # 配置普通按钮样式
        self.style.configure("TButton",
                            font=("微软雅黑", 8),
                            padding=2,
                            foreground="#204060",
                            background="#E8F4F8",
                            borderwidth=1)
        self.style.map("TButton",
                       background=[("active", "#D0E8F0"),
                                   ("disabled", self.bg_color)])

        # 配置Label样式
        self.style.configure("TLabel",
                            font=("微软雅黑", 9),
                            foreground="#204060",
                            background=self.bg_color)

        # 配置版本信息Label样式
        self.style.configure("Version.TLabel",
                            font=("微软雅黑", 11, "bold"),
                            foreground="#FF0000",
                            background=self.bg_color,
                            justify=tk.CENTER)

        # 配置雷达数据Label样式
        self.style.configure("Data.TLabel",
                            font=("微软雅黑", 9),
                            foreground="#2060A0",
                            background="#E8F4F8",
                            padding=2)

        self.style.configure("DataValue.TLabel",
                            font=("微软雅黑", 16, "bold"),
                            foreground="#40A080",
                            background="#E8F4F8",
                            padding=2)

        # 配置Combobox样式
        self.style.configure("TCombobox",
                             font=("微软雅黑", 9),
                             padding=1,
                             fieldbackground="#FFFFFF",
                             background=self.bg_color,
                             foreground="#204060",
                             bordercolor="#D0D0D0",
                             lightcolor="#D0D0D0",
                             darkcolor="#D0D0D0")
        self.style.configure("TCombobox.Listbox",
                             font=("微软雅黑", 9),
                             background="#FFFFFF",
                             foreground="#204060")

    def _init_ui(self):
        """初始化用户界面"""
        # ========== 主容器 - 左右分区 ==========
        self.main_paned = ttk.PanedWindow(self.root, orient=tk.HORIZONTAL)
        self.main_paned.pack(fill=tk.BOTH, expand=True, padx=2, pady=2)

        # ========== 左侧面板 (调试配置) ==========
        self.left_frame = ttk.Frame(self.main_paned, style="Custom.TFrame", width=self.left_panel_width)
        self.main_paned.add(self.left_frame, weight=1)

        # ========== 右侧面板 (手势识别 + 亮/熄屏 + 雷达数据) ==========
        self.right_frame = ttk.Frame(self.main_paned, style="Custom.TFrame")
        self.main_paned.add(self.right_frame, weight=2)

        # ========== 左侧面板内容 ==========
        self._init_left_panel(self.left_frame)

        # ========== 右侧面板内容 ==========
        self._init_right_panel(self.right_frame)

    def _init_left_panel(self, parent):
        """初始化左侧面板内容"""
        # 左侧主容器
        left_main = ttk.Frame(parent, padding=2, style="Custom.TFrame")
        left_main.pack(fill=tk.BOTH, expand=True)

        # 配置左侧主容器网格权重
        left_main.grid_rowconfigure(1, weight=1)
        left_main.grid_columnconfigure(0, weight=1)

        # 顶部区域(串口配置)
        serial_frame = ttk.LabelFrame(left_main, text="串口配置", padding=5)
        serial_frame.grid(row=0, column=0, sticky=(tk.W, tk.E), pady=(0, 5))

        # 使用更加紧凑的网格布局
        serial_frame.columnconfigure(0, weight=0)
        serial_frame.columnconfigure(1, weight=1)
        serial_frame.columnconfigure(2, weight=0)
        serial_frame.columnconfigure(3, weight=0)
        serial_frame.columnconfigure(4, weight=1)
        serial_frame.columnconfigure(5, weight=0)

        # 串口号选择
        ttk.Label(serial_frame, text="串口号:").grid(row=0, column=0, padx=(2, 2), pady=5, sticky=tk.W)
        self.port_var = tk.StringVar()
        self.port_combo = ttk.Combobox(serial_frame, textvariable=self.port_var, width=8, state="readonly")

        ports = self._get_serial_ports()
        self.port_combo['values'] = ports
        if ports:
            self.port_var.set(ports[0])
        else:
            self.port_var.set("")

        self.port_combo.grid(row=0, column=1, padx=(0, 2), pady=5, sticky=tk.W+tk.E)

        # 刷新串口按钮
        refresh_btn = ttk.Button(serial_frame, text="刷新", command=self._refresh_ports, width=4)
        refresh_btn.grid(row=0, column=2, padx=(0, 5), pady=5, sticky=tk.W)

        # 波特率选择
        ttk.Label(serial_frame, text="波特率:").grid(row=0, column=3, padx=(0, 2), pady=5, sticky=tk.W)
        self.baud_var = tk.StringVar(value="115200")
        self.baud_combo = ttk.Combobox(serial_frame, textvariable=self.baud_var, width=8, state="readonly")
        self.baud_combo['values'] = self.baud_list_full
        self.baud_combo.grid(row=0, column=4, padx=(0, 5), pady=5, sticky=tk.W+tk.E)

        # 打开/关闭串口按钮
        self.serial_btn = ttk.Button(serial_frame, text="打开", command=self._toggle_serial, width=4)
        self.serial_btn.grid(row=0, column=5, padx=(0, 2), pady=5, sticky=tk.E)

        # ========== 中间区域(调试配置) ==========
        middle_frame = ttk.Frame(left_main, style="Custom.TFrame")
        middle_frame.grid(row=1, column=0, sticky=(tk.W, tk.E, tk.N, tk.S), pady=(0, 5))

        middle_frame.grid_rowconfigure(0, weight=1)
        middle_frame.grid_columnconfigure(0, weight=1)

        # ========== 调试参数配置区域 ==========
        debug_frame = ttk.LabelFrame(middle_frame, text="调试配置", padding=5)
        debug_frame.grid(row=0, column=0, sticky=(tk.W, tk.E, tk.N, tk.S), padx=0, pady=0)

        for row in range(7):
            debug_frame.grid_rowconfigure(row, weight=1)
        debug_frame.grid_columnconfigure(0, weight=1)

        # 为每行创建内部容器框架
        debug_row_frames = []
        for row in range(7):
            row_frame = ttk.Frame(debug_frame, style="Custom.TFrame")
            row_frame.grid(row=row, column=0, sticky=(tk.W, tk.E, tk.N, tk.S), padx=2, pady=2)
            row_frame.grid_columnconfigure(0, weight=0)
            row_frame.grid_columnconfigure(1, weight=1)
            row_frame.grid_columnconfigure(2, weight=0)
            debug_row_frames.append(row_frame)

        # 0. 芯片厂商选择
        drow0 = debug_row_frames[0]
        if DEFAULT_SHOW_VENDOR:
            label0 = ttk.Label(drow0, text="芯片厂商:", width=9)
            label0.grid(row=0, column=0, padx=(0, 2), sticky=tk.W)
        self.chip_vendor_var = tk.StringVar()
        self.chip_vendor_combo = ttk.Combobox(drow0, textvariable=self.chip_vendor_var, width=10, state="readonly")
        if DEFAULT_SHOW_VENDOR:
            self.chip_vendor_combo['values'] = ["斯凯瑞利", "隔空科技"]
            self.chip_vendor_combo.grid(row=0, column=1, padx=(0, 2), sticky=tk.W+tk.E)
            self.chip_vendor_combo.bind('<<ComboboxSelected>>', self._on_chip_vendor_changed)
            ttk.Label(drow0, text="  ").grid(row=0, column=2)

        # 1. 通信波特率设置
        drow1 = debug_row_frames[1]
        label1 = ttk.Label(drow1, text="通信波特率:", width=9)
        label1.grid(row=0, column=0, padx=(0, 2), sticky=tk.W)
        self.comm_baud_var = tk.StringVar(value="115200")
        self.comm_baud_combo = ttk.Combobox(drow1, textvariable=self.comm_baud_var, width=10, state="readonly")
        self.comm_baud_combo['values'] = self.baud_list_full
        self.comm_baud_combo.grid(row=0, column=1, padx=(0, 2), sticky=tk.W+tk.E)
        self.set_baud_btn = ttk.Button(drow1, text="设置", command=self._set_baudrate, width=4)
        self.set_baud_btn.grid(row=0, column=2, sticky=tk.W)

        # 2. 调试波特率设置
        drow2 = debug_row_frames[2]
        label2 = ttk.Label(drow2, text="调试波特率:", width=9)
        label2.grid(row=0, column=0, padx=(0, 2), sticky=tk.W)
        self.debug_baud_var = tk.StringVar(value="2500000")
        self.debug_baud_combo = ttk.Combobox(drow2, textvariable=self.debug_baud_var, width=10, state="readonly")
        self.debug_baud_combo['values'] = self.baud_list_full
        self.debug_baud_combo.grid(row=0, column=1, padx=(0, 2), sticky=tk.W+tk.E) 
        self.set_proto_baud_btn = ttk.Button(drow2, text="设置", command=self._set_debug_baudrate, width=4)
        self.set_proto_baud_btn.grid(row=0, column=2, sticky=tk.W)

        # 3. 日志级别设置
        drow3 = debug_row_frames[3]
        label3 = ttk.Label(drow3, text="日志级别:", width=9)
        label3.grid(row=0, column=0, padx=(0, 2), sticky=tk.W)
        self.log_level_var = tk.StringVar()
        self.log_level_combo = ttk.Combobox(drow3, textvariable=self.log_level_var, width=10, state="readonly")
        self.log_level_combo['values'] = self.log_level_map
        self.log_level_combo.grid(row=0, column=1, padx=(0, 2), sticky=tk.W+tk.E)
        self.set_log_level_btn = ttk.Button(drow3, text="设置", command=self._set_log_level, width=4)
        self.set_log_level_btn.grid(row=0, column=2, sticky=tk.W)

        # 4. 厂商特定配置
        drow4 = debug_row_frames[4]
        self.vendor_config_label = ttk.Label(drow4, text="采数类型:", width=9)
        self.vendor_config_label.grid(row=0, column=0, padx=(0, 2), sticky=tk.W)
        self.vendor_config_var = tk.StringVar()
        self.vendor_config_combo = ttk.Combobox(drow4, textvariable=self.vendor_config_var, width=10, state="readonly")
        self.vendor_config_combo.grid(row=0, column=1, padx=(0, 2), sticky=tk.W+tk.E)
        self.set_vendor_config_btn = ttk.Button(drow4, text="设置", command=self._set_vendor_config, width=4)
        self.set_vendor_config_btn.grid(row=0, column=2, sticky=tk.W)

        # 5. 手势识别最大距离设置
        drow5 = debug_row_frames[5]
        label5 = ttk.Label(drow5, text="手势距离:", width=9)
        label5.grid(row=0, column=0, padx=(0, 2), sticky=tk.W)
        self.gesture_dist_var = tk.StringVar(value="15")
        self.gesture_dist_combo = ttk.Combobox(drow5, textvariable=self.gesture_dist_var, width=10, state="readonly")
        self.gesture_dist_combo['values'] = [str(i) for i in range(3, 101)]
        self.gesture_dist_combo.grid(row=0, column=1, padx=(0, 2), sticky=tk.W+tk.E)
        self.set_gesture_dist_btn = ttk.Button(drow5, text="设置", command=self._set_gesture_distance, width=4)
        self.set_gesture_dist_btn.grid(row=0, column=2, sticky=tk.W)

        # 6. 亮屏最大距离设置
        drow6 = debug_row_frames[6]
        label6 = ttk.Label(drow6, text="亮屏距离:", width=9)
        label6.grid(row=0, column=0, padx=(0, 2), sticky=tk.W)
        self.screen_dist_var = tk.StringVar(value="100")
        self.screen_dist_combo = ttk.Combobox(drow6, textvariable=self.screen_dist_var, width=10, state="readonly")
        self.screen_dist_combo['values'] = [str(i) for i in range(3, 501, 1)]
        self.screen_dist_combo.grid(row=0, column=1, padx=(0, 2), sticky=tk.W+tk.E)
        self.set_screen_dist_btn = ttk.Button(drow6, text="设置", command=self._set_screen_distance, width=4)
        self.set_screen_dist_btn.grid(row=0, column=2, sticky=tk.W)

        # 按钮区域
        button_frame = ttk.Frame(left_main, style="Custom.TFrame")
        button_frame.grid(row=2, column=0, sticky=(tk.W, tk.E), pady=(5, 5))

        button_frame.grid_columnconfigure(0, weight=1)
        button_frame.grid_columnconfigure(1, weight=0)
        button_frame.grid_columnconfigure(2, weight=0)
        button_frame.grid_columnconfigure(3, weight=1)

        # 查询调试配置按钮
        self.query_debug_btn = ttk.Button(
            button_frame, 
            text="查询配置",
            command=self._query_debug_params,
            style="Custom.TButton",
            width=8
        )
        self.query_debug_btn.grid(row=0, column=1, pady=5, padx=(0, 5))

        # 查询应用版本按钮
        self.version_btn = ttk.Button(
            button_frame, 
            text="查询版本",
            command=self._query_version, 
            style="Custom.TButton", 
            width=8
        )
        self.version_btn.grid(row=0, column=2, pady=5, padx=(5, 0))

        # 版本信息显示区域
        version_frame = ttk.Frame(left_main, style="Custom.TFrame", height=40)
        version_frame.grid(row=3, column=0, sticky=(tk.W, tk.E), pady=(5, 5))
        version_frame.pack_propagate(False)

        self.version_var = tk.StringVar(value="应用版本信息未查询")
        self.version_label = ttk.Label(
            version_frame, 
            textvariable=self.version_var, 
            style="Version.TLabel",
            wraplength=350,
            anchor=tk.CENTER
        )
        self.version_label.pack(expand=True, fill=tk.BOTH)

        # 禁用初始操作按钮
        self.version_btn.config(state=tk.DISABLED)
        self.set_log_level_btn.config(state=tk.DISABLED)
        self.set_baud_btn.config(state=tk.DISABLED)
        self.set_proto_baud_btn.config(state=tk.DISABLED)
        self.set_gesture_dist_btn.config(state=tk.DISABLED)
        self.set_screen_dist_btn.config(state=tk.DISABLED)
        self.set_vendor_config_btn.config(state=tk.DISABLED)
        self.query_debug_btn.config(state=tk.DISABLED)

    def _init_right_panel(self, parent):
        """初始化右侧面板内容"""
        # 右侧主容器
        right_main = ttk.Frame(parent, padding=3, style="Custom.TFrame")
        right_main.pack(fill=tk.BOTH, expand=True)

        # ========== 标题 ==========
        title_label = ttk.Label(
            right_main, 
            text="手势识别与雷达数据", 
            font=("微软雅黑", 13, "bold"),
            foreground="#2060A0",
            background=self.bg_color
        )
        title_label.pack(pady=(0, 2))

        # ========== 合并显示区域：手势类型和亮/熄屏状态 ==========
        merge_frame = ttk.LabelFrame(right_main, text="当前状态", padding=3)
        merge_frame.pack(fill=tk.X, pady=(0, 2))

        split_container = tk.Frame(merge_frame, bg="#F0F8FF")
        split_container.pack(fill=tk.X, pady=1)

        split_container.columnconfigure(0, weight=1)
        split_container.columnconfigure(1, weight=1)

        # 手势类型显示
        left_gesture_frame = tk.Frame(split_container, bg="#FFFFFF", relief="solid", borderwidth=1, height=65)
        left_gesture_frame.grid(row=0, column=0, padx=(0, 1), sticky="nsew")
        left_gesture_frame.pack_propagate(False)

        self.gesture_display_var = tk.StringVar(value="")
        self.gesture_label = tk.Label(
            left_gesture_frame,
            textvariable=self.gesture_display_var,
            font=("微软雅黑", 32, "bold"),
            fg="#40A080",
            bg="#FFFFFF",
            anchor=tk.CENTER
        )
        self.gesture_label.pack(expand=True, fill=tk.BOTH)

        # 亮/熄屏状态显示
        right_screen_frame = tk.Frame(split_container, bg="#FFFFFF", relief="solid", borderwidth=1, height=65)
        right_screen_frame.grid(row=0, column=1, padx=(1, 0), sticky="nsew")
        right_screen_frame.pack_propagate(False)

        self.screen_status_var = tk.StringVar(value="")
        self.screen_label = tk.Label(
            right_screen_frame,
            textvariable=self.screen_status_var,
            font=("微软雅黑", 32, "bold"),
            fg="#F39C12",
            bg="#FFFFFF",
            anchor=tk.CENTER
        )
        self.screen_label.pack(expand=True, fill=tk.BOTH)

        # ========== 亮屏/熄屏统计区域 ==========
        screen_stats_frame = ttk.LabelFrame(right_main, text="亮屏/熄屏统计", padding=5)
        screen_stats_frame.pack(fill=tk.X, pady=(0, 2))

        screen_stats_container = tk.Frame(screen_stats_frame, bg="#F0F8FF")
        screen_stats_container.pack(fill=tk.X, pady=5)

        screen_stats_container.columnconfigure(0, weight=1)
        screen_stats_container.columnconfigure(1, weight=1)

        # 亮屏统计卡片
        screen_on_card = tk.Frame(screen_stats_container, bg="#E8F4F8", relief="solid", borderwidth=1, height=80)
        screen_on_card.grid(row=0, column=0, padx=5, pady=2, sticky="nsew")
        screen_on_card.pack_propagate(False)

        ttk.Label(screen_on_card, text="亮屏次数", font=("微软雅黑", 11, "bold"),
                 foreground="#F39C12", background="#E8F4F8").pack(pady=(10, 5))
        self.screen_on_count_var = tk.StringVar(value="0")
        ttk.Label(screen_on_card, textvariable=self.screen_on_count_var, font=("微软雅黑", 13, "bold"),
                 foreground="#F39C12", background="#E8F4F8").pack(pady=(5, 10))

        # 熄屏统计卡片
        screen_off_card = tk.Frame(screen_stats_container, bg="#E8F4F8", relief="solid", borderwidth=1, height=80)
        screen_off_card.grid(row=0, column=1, padx=5, pady=2, sticky="nsew")
        screen_off_card.pack_propagate(False)

        ttk.Label(screen_off_card, text="熄屏次数", font=("微软雅黑", 11, "bold"),
                 foreground="#34495E", background="#E8F4F8").pack(pady=(10, 5))
        self.screen_off_count_var = tk.StringVar(value="0")
        ttk.Label(screen_off_card, textvariable=self.screen_off_count_var, font=("微软雅黑", 13, "bold"),
                 foreground="#34495E", background="#E8F4F8").pack(pady=(5, 10))

        # ========== 雷达数据区域 ==========
        radar_frame = ttk.LabelFrame(right_main, text="雷达数据(最近目标)", padding=3)
        radar_frame.pack(fill=tk.X, pady=(0, 2))

        radar_grid = tk.Frame(radar_frame, bg="#F0F8FF")
        radar_grid.pack(fill=tk.X, pady=2)

        for col in range(6):
            radar_grid.columnconfigure(col, weight=1)

        # 角度
        tk.Label(radar_grid, text="角   度:", font=("微软雅黑", 10, "bold"),
                fg="#2060A0", bg="#F0F8FF", anchor=tk.W).grid(row=0, column=0, padx=(3, 0), pady=1, sticky=tk.W)

        self.angle_label = tk.Label(
            radar_grid,
            font=("微软雅黑", 22, "bold"),
            fg="#40A080",
            bg="#F0F8FF",
            anchor=tk.W,
            width=8
        )
        self.angle_label.grid(row=0, column=1, padx=1, pady=1, sticky=tk.W)
        self.angle_var = tk.StringVar(value="0°")
        self.angle_label.config(textvariable=self.angle_var)

        # 距离
        tk.Label(radar_grid, text="距   离:", font=("微软雅黑", 10, "bold"),
                fg="#2060A0", bg="#F0F8FF", anchor=tk.W).grid(row=0, column=2, padx=(5, 0), pady=1, sticky=tk.W)

        self.distance_label = tk.Label(
            radar_grid,
            font=("微软雅黑", 22, "bold"),
            fg="#F39C12",
            bg="#F0F8FF",
            anchor=tk.W,
            width=5
        )
        self.distance_label.grid(row=0, column=3, padx=1, pady=1, sticky=tk.W)
        self.distance_var = tk.StringVar(value="0cm")
        self.distance_label.config(textvariable=self.distance_var)

        # 速度
        tk.Label(radar_grid, text="速   度:", font=("微软雅黑", 10, "bold"),
                fg="#2060A0", bg="#F0F8FF", anchor=tk.W).grid(row=0, column=4, padx=(5, 0), pady=1, sticky=tk.W)

        self.speed_label = tk.Label(
            radar_grid,
            font=("微软雅黑", 22, "bold"),
            fg="#4A90E2",
            bg="#F0F8FF",
            anchor=tk.W,
            width=9
        )
        self.speed_label.grid(row=0, column=5, padx=1, pady=1, sticky=tk.W)
        self.speed_var = tk.StringVar(value="0.00m/s")
        self.speed_label.config(textvariable=self.speed_var)

        # 信噪比
        tk.Label(radar_grid, text="信噪比:", font=("微软雅黑", 10, "bold"),
                fg="#2060A0", bg="#F0F8FF", anchor=tk.W).grid(row=1, column=0, padx=(3, 0), pady=1, sticky=tk.W)

        self.snr_label = tk.Label(
            radar_grid,
            font=("微软雅黑", 22, "bold"),
            fg="#FF6B6B",
            bg="#F0F8FF",
            anchor=tk.W,
            width=7
        )
        self.snr_label.grid(row=1, column=1, padx=1, pady=1, sticky=tk.W)
        self.snr_var = tk.StringVar(value="0.00")
        self.snr_label.config(textvariable=self.snr_var)

        # 功率
        tk.Label(radar_grid, text="功   率:", font=("微软雅黑", 10, "bold"),
                fg="#2060A0", bg="#F0F8FF", anchor=tk.W).grid(row=1, column=2, padx=(5, 0), pady=1, sticky=tk.W)

        self.power_label = tk.Label(
            radar_grid,
            font=("微软雅黑", 22, "bold"),
            fg="#E74C3C",
            bg="#F0F8FF",
            anchor=tk.W,
            width=7
        )
        self.power_label.grid(row=1, column=3, padx=1, pady=1, sticky=tk.W)
        self.power_var = tk.StringVar(value="0.00")
        self.power_label.config(textvariable=self.power_var)

        # 幅值
        tk.Label(radar_grid, text="幅   值:", font=("微软雅黑", 10, "bold"),
                fg="#2060A0", bg="#F0F8FF", anchor=tk.W).grid(row=1, column=4, padx=(5, 0), pady=1, sticky=tk.W)

        self.amplitude_label = tk.Label(
            radar_grid,
            font=("微软雅黑", 22, "bold"),
            fg="#9B59B6",
            bg="#F0F8FF",
            anchor=tk.W,
            width=9
        )
        self.amplitude_label.grid(row=1, column=5, padx=1, pady=1, sticky=tk.W)
        self.amplitude_var = tk.StringVar(value="0.00")
        self.amplitude_label.config(textvariable=self.amplitude_var)

        # ========== 手势统计区域 ==========
        stats_frame = ttk.LabelFrame(right_main, text="手势统计", padding=5)
        stats_frame.pack(fill=tk.X, pady=(0, 3))

        stats_grid = ttk.Frame(stats_frame, style="Custom.TFrame")
        stats_grid.pack(fill=tk.X, pady=2)

        for col in range(4):
            stats_grid.columnconfigure(col, weight=1)

        # 左挥手卡片
        left_card = tk.Frame(stats_grid, bg="#E8F4F8", relief="solid", borderwidth=1, height=70)
        left_card.grid(row=0, column=0, padx=2, pady=2, sticky="nsew")
        left_card.pack_propagate(False)

        self.left_count_label = ttk.Label(left_card, text="左挥手", font=("微软雅黑", 9, "bold"), background="#E8F4F8")
        self.left_count_label.pack(pady=(8,2))
        self.left_count_var = tk.StringVar(value="0")
        ttk.Label(left_card, textvariable=self.left_count_var, font=("微软雅黑", 14, "bold"), 
                 foreground="#40A080", background="#E8F4F8").pack(pady=(0,8))

        # 前挥手卡片
        forward_card = tk.Frame(stats_grid, bg="#E8F4F8", relief="solid", borderwidth=1, height=70)
        forward_card.grid(row=0, column=1, padx=2, pady=2, sticky="nsew")
        forward_card.pack_propagate(False)

        self.forward_count_label = ttk.Label(forward_card, text="前挥手", font=("微软雅黑", 9, "bold"), background="#E8F4F8")
        self.forward_count_label.pack(pady=(8,2))
        self.forward_count_var = tk.StringVar(value="0")
        ttk.Label(forward_card, textvariable=self.forward_count_var, font=("微软雅黑", 14, "bold"), 
                 foreground="#F39C12", background="#E8F4F8").pack(pady=(0,8))

        # 上挥手卡片
        up_card = tk.Frame(stats_grid, bg="#E8F4F8", relief="solid", borderwidth=1, height=70)
        up_card.grid(row=0, column=2, padx=2, pady=2, sticky="nsew")
        up_card.pack_propagate(False)

        self.up_count_label = ttk.Label(up_card, text="上挥手", font=("微软雅黑", 9, "bold"), background="#E8F4F8")
        self.up_count_label.pack(pady=(8,2))
        self.up_count_var = tk.StringVar(value="0")
        ttk.Label(up_card, textvariable=self.up_count_var, font=("微软雅黑", 14, "bold"), 
                 foreground="#4A90E2", background="#E8F4F8").pack(pady=(0,8))

        # 右挥手卡片
        right_card = tk.Frame(stats_grid, bg="#E8F4F8", relief="solid", borderwidth=1, height=70)
        right_card.grid(row=1, column=0, padx=2, pady=2, sticky="nsew")
        right_card.pack_propagate(False)

        self.right_count_label = ttk.Label(right_card, text="右挥手", font=("微软雅黑", 9, "bold"), background="#E8F4F8")
        self.right_count_label.pack(pady=(8,2))
        self.right_count_var = tk.StringVar(value="0")
        ttk.Label(right_card, textvariable=self.right_count_var, font=("微软雅黑", 14, "bold"), 
                 foreground="#FF6B6B", background="#E8F4F8").pack(pady=(0,8))

        # 后挥手卡片
        backward_card = tk.Frame(stats_grid, bg="#E8F4F8", relief="solid", borderwidth=1, height=70)
        backward_card.grid(row=1, column=1, padx=2, pady=2, sticky="nsew")
        backward_card.pack_propagate(False)

        self.backward_count_label = ttk.Label(backward_card, text="后挥手", font=("微软雅黑", 9, "bold"), background="#E8F4F8")
        self.backward_count_label.pack(pady=(8,2))
        self.backward_count_var = tk.StringVar(value="0")
        ttk.Label(backward_card, textvariable=self.backward_count_var, font=("微软雅黑", 14, "bold"), 
                 foreground="#E74C3C", background="#E8F4F8").pack(pady=(0,8))

        # 下挥手卡片
        down_card = tk.Frame(stats_grid, bg="#E8F4F8", relief="solid", borderwidth=1, height=70)
        down_card.grid(row=1, column=2, padx=2, pady=2, sticky="nsew")
        down_card.pack_propagate(False)

        self.down_count_label = ttk.Label(down_card, text="下挥手", font=("微软雅黑", 9, "bold"), background="#E8F4F8")
        self.down_count_label.pack(pady=(8,2))
        self.down_count_var = tk.StringVar(value="0")
        ttk.Label(down_card, textvariable=self.down_count_var, font=("微软雅黑", 14, "bold"), 
                 foreground="#9B59B6", background="#E8F4F8").pack(pady=(0,8))

        # 总挥手卡片
        total_card = tk.Frame(stats_grid, bg="#E8F4F8", relief="solid", borderwidth=1, height=140)
        total_card.grid(row=0, column=3, rowspan=2, padx=2, pady=2, sticky="nsew")
        total_card.pack_propagate(False)

        total_inner_frame = tk.Frame(total_card, bg="#E8F4F8")
        total_inner_frame.pack(expand=True, fill=tk.BOTH)

        ttk.Label(total_inner_frame, text="总挥手", font=("微软雅黑", 12, "bold"), 
                 background="#E8F4F8", foreground="#34495E").pack(expand=True, pady=(15,5))

        self.total_count_var = tk.StringVar(value="0")
        ttk.Label(total_inner_frame, textvariable=self.total_count_var, font=("微软雅黑", 20, "bold"), 
                 foreground="#34495E", background="#E8F4F8").pack(expand=True, pady=(5,15))

        # ========== 最后手势更新时间显示区域 ==========
        time_frame = ttk.LabelFrame(right_main, text="最后手势", padding=5)
        time_frame.pack(fill=tk.X, pady=(0, 3))

        time_info_frame = ttk.Frame(time_frame, style="Custom.TFrame")
        time_info_frame.pack(fill=tk.X, pady=5, padx=5)

        time_info_frame.grid_columnconfigure(0, weight=0)
        time_info_frame.grid_columnconfigure(1, weight=0)
        time_info_frame.grid_columnconfigure(2, weight=0)
        time_info_frame.grid_columnconfigure(3, weight=1)
        time_info_frame.grid_columnconfigure(4, weight=1)

        ttk.Label(time_info_frame, text="手势类型:", font=("微软雅黑", 10, "bold"),
                 foreground="#2060A0", background=self.bg_color).grid(row=0, column=0, padx=(5, 2), pady=5, sticky=tk.W)

        self.last_gesture_type_var = tk.StringVar(value="")
        ttk.Label(time_info_frame, textvariable=self.last_gesture_type_var, font=("微软雅黑", 11, "bold"),
                 foreground="#40A080", background=self.bg_color, width=8).grid(row=0, column=1, padx=2, pady=5, sticky=tk.W)

        ttk.Label(time_info_frame, text="更新时间:", font=("微软雅黑", 10, "bold"),
                 foreground="#2060A0", background=self.bg_color).grid(row=0, column=2, padx=(10, 2), pady=5, sticky=tk.W)

        self.last_gesture_time_var = tk.StringVar(value="")
        self.last_gesture_time_label = ttk.Label(
            time_info_frame, 
            textvariable=self.last_gesture_time_var, 
            font=("微软雅黑", 11, "bold"),
            foreground="#40A080", 
            background=self.bg_color,
            width=25
        )
        self.last_gesture_time_label.grid(row=0, column=3, padx=2, pady=5, sticky=tk.W)

        # ========== 控制区域 ==========
        control_frame = ttk.Frame(right_main, style="Custom.TFrame")
        control_frame.pack(fill=tk.X, pady=(5, 2))

        left_control = ttk.Frame(control_frame, style="Custom.TFrame")
        left_control.pack(side=tk.LEFT, fill=tk.X, expand=True)

        right_control = ttk.Frame(control_frame, style="Custom.TFrame")
        right_control.pack(side=tk.RIGHT)

        # 镜像复选框
        mirror_frame = tk.Frame(left_control, bg=self.bg_color)
        mirror_frame.pack(side=tk.LEFT, fill=tk.X, expand=True, pady=3)

        # 左右镜像复选框
        mirror_lr_frame = tk.Frame(mirror_frame, bg=self.bg_color)
        mirror_lr_frame.pack(side=tk.LEFT, padx=(0, 15))

        self.mirror_lr_canvas = tk.Canvas(mirror_lr_frame, width=18, height=18, bg=self.bg_color, highlightthickness=0)
        self.mirror_lr_canvas.pack(side=tk.LEFT, padx=(0, 3))
        self._draw_checkbox_lr(False)

        self.mirror_lr_label = tk.Label(mirror_lr_frame, text="左右镜像", font=("微软雅黑", 10, "bold"), bg=self.bg_color, fg="#2060A0", cursor="hand2")
        self.mirror_lr_label.pack(side=tk.LEFT)

        self.mirror_lr_canvas.bind("<Button-1>", self._toggle_mirror_lr)
        self.mirror_lr_label.bind("<Button-1>", self._toggle_mirror_lr)
        mirror_lr_frame.bind("<Button-1>", self._toggle_mirror_lr)

        # 上下镜像复选框
        mirror_ud_frame = tk.Frame(mirror_frame, bg=self.bg_color)
        mirror_ud_frame.pack(side=tk.LEFT)

        self.mirror_ud_canvas = tk.Canvas(mirror_ud_frame, width=18, height=18, bg=self.bg_color, highlightthickness=0)
        self.mirror_ud_canvas.pack(side=tk.LEFT, padx=(0, 3))
        self._draw_checkbox_ud(False)

        self.mirror_ud_label = tk.Label(mirror_ud_frame, text="上下镜像", font=("微软雅黑", 10, "bold"), bg=self.bg_color, fg="#2060A0", cursor="hand2")
        self.mirror_ud_label.pack(side=tk.LEFT)

        self.mirror_ud_canvas.bind("<Button-1>", self._toggle_mirror_ud)
        self.mirror_ud_label.bind("<Button-1>", self._toggle_mirror_ud)
        mirror_ud_frame.bind("<Button-1>", self._toggle_mirror_ud)

        # 启用动画复选框
        animation_frame = tk.Frame(mirror_frame, bg=self.bg_color)
        animation_frame.pack(side=tk.LEFT, padx=(20, 0))

        self.animation_canvas = tk.Canvas(animation_frame, width=18, height=18, bg=self.bg_color, highlightthickness=0)
        self.animation_canvas.pack(side=tk.LEFT, padx=(0, 3))
        self._draw_checkbox_animation(False)

        self.animation_label = tk.Label(animation_frame, text="启用动画", font=("微软雅黑", 10, "bold"), 
                                        bg=self.bg_color, fg="#2060A0", cursor="hand2")
        self.animation_label.pack(side=tk.LEFT)

        self.animation_canvas.bind("<Button-1>", self._toggle_animation)
        self.animation_label.bind("<Button-1>", self._toggle_animation)
        animation_frame.bind("<Button-1>", self._toggle_animation)

        # 隐藏左侧栏复选框
        hide_frame = tk.Frame(mirror_frame, bg=self.bg_color)
        hide_frame.pack(side=tk.LEFT, padx=(20, 0))

        self.hide_canvas = tk.Canvas(hide_frame, width=18, height=18, bg=self.bg_color, highlightthickness=0)
        self.hide_canvas.pack(side=tk.LEFT, padx=(0, 3))
        self._draw_checkbox_hide(False)

        self.hide_label = tk.Label(hide_frame, text="隐藏左侧栏", font=("微软雅黑", 10, "bold"), 
                                        bg=self.bg_color, fg="#2060A0", cursor="hand2")
        self.hide_label.pack(side=tk.LEFT)

        self.hide_canvas.bind("<Button-1>", self._toggle_hide_left)
        self.hide_label.bind("<Button-1>", self._toggle_hide_left)
        hide_frame.bind("<Button-1>", self._toggle_hide_left)

        # 重置显示按钮
        self.reset_btn = tk.Button(
            right_control,
            text="重置显示",
            command=self._reset_counts,
            font=("微软雅黑", 10, "bold"),
            bg="#FFA07A",
            fg="white",
            padx=15,
            pady=5,
            relief="flat",
            cursor="hand2",
            borderwidth=0
        )
        self.reset_btn.pack(side=tk.RIGHT, padx=5)

        self.reset_btn.bind("<Enter>", lambda e: self.reset_btn.config(bg="#FF8C5A"))
        self.reset_btn.bind("<Leave>", lambda e: self.reset_btn.config(bg="#FFA07A"))

    def _draw_checkbox_hide(self, selected):
        """绘制隐藏左侧栏复选框"""
        self.hide_canvas.delete("all")
        if selected:
            self.hide_canvas.create_rectangle(3, 3, 15, 15, fill="#40A080", outline="#40A080", width=1)
            self.hide_canvas.create_line(4, 7, 7, 11, 13, 5, fill="white", width=1)
        else:
            self.hide_canvas.create_rectangle(3, 3, 15, 15, fill="white", outline="#B0B0B0", width=1)

    def _toggle_hide_left(self, event=None):
        """切换隐藏左侧栏状态"""
        # 防止递归调用
        if self.is_toggling:
            return
        self.is_toggling = True

        try:
            current = self.hide_left_panel.get()
            self.hide_left_panel.set(not current)
            self._draw_checkbox_hide(not current)

            # 执行显示/隐藏左侧面板
            if self.hide_left_panel.get():
                # 隐藏左侧栏 - 保存当前左侧栏实际宽度
                try:
                    # 获取左侧栏当前实际宽度
                    current_width = self.left_frame.winfo_width()
                    if current_width > 50:  # 只保存有效的宽度
                        self.left_panel_width = current_width
                except:
                    pass
                # 隐藏左侧栏
                self.main_paned.forget(self.left_frame)
            else:
                # 显示左侧栏 - 恢复到隐藏前的宽度
                # 重新添加左侧栏到面板
                self.main_paned.insert(0, self.left_frame, weight=1)
                # 延迟设置分隔条位置，确保布局已完成
                self.root.after(10, lambda: self._restore_left_panel_width())
        finally:
            self.is_toggling = False

    def _restore_left_panel_width(self):
        """恢复左侧栏宽度"""
        try:
            if not self.hide_left_panel.get():
                self.main_paned.sashpos(0, self.left_panel_width)
        except:
            pass

    def _draw_checkbox_animation(self, selected):
        """绘制启用动画复选框"""
        self.animation_canvas.delete("all")
        if selected:
            self.animation_canvas.create_rectangle(3, 3, 15, 15, fill="#40A080", outline="#40A080", width=1)
            self.animation_canvas.create_line(4, 7, 7, 11, 13, 5, fill="white", width=1)
        else:
            self.animation_canvas.create_rectangle(3, 3, 15, 15, fill="white", outline="#B0B0B0", width=1)

    def _toggle_animation(self, event):
        """切换动画启用状态"""
        current = self.enable_animation.get()
        self.enable_animation.set(not current)
        self._draw_checkbox_animation(not current)

        if not self.enable_animation.get():
            self._stop_gesture_animation()
            self._stop_screen_animation()
            self.gesture_display_var.set("")
            self.screen_status_var.set("")
            self._cancel_gesture_clear_timer()
            self._cancel_screen_clear_timer()

    def _get_animated_text(self, full_text, step):
        """
        根据动画步数获取动画文本
        step: 0=完整, 1=减少1个图标, 2=减少2个图标, 3=消失
        """
        if not full_text:
            return ""

        if step == 0:
            return full_text

        text_part = ""
        icon_part = ""

        for i, ch in enumerate(full_text):
            if '\u4e00' <= ch <= '\u9fff':
                text_part += ch
            else:
                icon_part = full_text[i:]
                break

        if not icon_part:
            return full_text

        icon_len = len(icon_part)

        if step == 1:
            if icon_len >= 2:
                icon_part = icon_part[:-1]
            else:
                icon_part = ""
        elif step == 2:
            if icon_len >= 3:
                icon_part = icon_part[:-2]
            elif icon_len == 2:
                icon_part = ""
            else:
                icon_part = ""
        elif step == 3:
            icon_part = ""

        if not icon_part:
            return ""

        return text_part + icon_part

    def _start_gesture_animation(self, gesture_type):
        """启动手势动画定时器"""
        if self.gesture_animation_timer:
            self.root.after_cancel(self.gesture_animation_timer)
            self.gesture_animation_timer = None

        self._cancel_gesture_clear_timer()

        self.current_animation_step = 0

        mirror_lr = self.mirror_left_right.get()
        mirror_ud = self.mirror_up_down.get()

        mirrored_type = gesture_type
        if mirror_lr:
            if mirrored_type == 1:
                mirrored_type = 2
            elif mirrored_type == 2:
                mirrored_type = 1
        if mirror_ud:
            if mirrored_type == 3:
                mirrored_type = 4
            elif mirrored_type == 4:
                mirrored_type = 3

        full_text = self.full_gesture_text_map.get(mirrored_type, "")

        self.current_full_gesture_text = full_text
        self.current_gesture_type = gesture_type

        # 根据手势类型设置颜色
        self._set_gesture_color(gesture_type)

        if self.enable_animation.get():
            self.gesture_display_var.set(full_text)
            self._adjust_gesture_font()
            self._schedule_gesture_animation_step(1)
        else:
            self.gesture_display_var.set(full_text)
            self._adjust_gesture_font()
            self.gesture_clear_timer = self.root.after(3000, self._clear_gesture_display)

    def _set_gesture_color(self, gesture_type):
        """根据手势类型设置显示颜色"""
        # 颜色映射
        color_map = {
            1: "#40A080",  # 左挥手 - 绿色/蓝绿色
            2: "#E74C3C",  # 右挥手 - 红色
            3: "#4A90E2",  # 上挥手 - 蓝色
            4: "#9B59B6",  # 下挥手 - 紫色
            5: "#F39C12",  # 前挥手 - 橙色
            6: "#1ABC9C"   # 后挥手 - 青绿色
        }

        color = color_map.get(gesture_type, "#40A080")
        self.gesture_label.config(fg=color)

    def _clear_gesture_display(self):
        """清除手势显示(非动画模式)"""
        if not self.enable_animation.get():
            self.gesture_display_var.set("")
            self.current_gesture_type = 0
            self.current_full_gesture_text = ""
            # 重置颜色为默认
            self.gesture_label.config(fg="#40A080")
        self.gesture_clear_timer = None

    def _cancel_gesture_clear_timer(self):
        """取消手势清除定时器"""
        if self.gesture_clear_timer:
            self.root.after_cancel(self.gesture_clear_timer)
            self.gesture_clear_timer = None

    def _schedule_gesture_animation_step(self, step):
        """调度手势动画的下一步"""
        if step <= 3:
            self.gesture_animation_timer = self.root.after(1000, lambda: self._update_gesture_animation(step))

    def _update_gesture_animation(self, step):
        """更新手势动画"""
        if not hasattr(self, 'current_gesture_type') or self.current_gesture_type == 0:
            return

        self.current_animation_step = step

        animated_text = self._get_animated_text(self.current_full_gesture_text, step)

        if animated_text:
            self.gesture_display_var.set(animated_text)
            self._adjust_gesture_font()
            self._schedule_gesture_animation_step(step + 1)
        else:
            self.gesture_display_var.set("")
            self.current_gesture_type = 0
            self.current_full_gesture_text = ""
            # 重置颜色为默认
            self.gesture_label.config(fg="#40A080")
            if self.gesture_animation_timer:
                self.root.after_cancel(self.gesture_animation_timer)
                self.gesture_animation_timer = None

    def _stop_gesture_animation(self):
        """停止手势动画"""
        if self.gesture_animation_timer:
            self.root.after_cancel(self.gesture_animation_timer)
            self.gesture_animation_timer = None
        self._cancel_gesture_clear_timer()
        self.current_animation_step = 0
        self.current_gesture_type = 0
        self.current_full_gesture_text = ""
        # 重置颜色为默认
        self.gesture_label.config(fg="#40A080")

    def _start_screen_animation(self, status):
        """启动亮/熄屏动画定时器"""
        if self.screen_animation_timer:
            self.root.after_cancel(self.screen_animation_timer)
            self.screen_animation_timer = None

        self._cancel_screen_clear_timer()

        self.current_screen_animation_step = 0

        full_text = self.full_screen_text_map.get(status, "")

        self.current_full_screen_text = full_text
        self.current_screen_status = status

        if status == 1:
            self.screen_label.config(fg="#F39C12")
        elif status == 2:
            self.screen_label.config(fg="#2C3E50")

        if self.enable_animation.get():
            self.screen_status_var.set(full_text)
            self._schedule_screen_animation_step(1)
        else:
            self.screen_status_var.set(full_text)
            self.screen_clear_timer = self.root.after(3000, self._clear_screen_display)

    def _clear_screen_display(self):
        """清除亮/熄屏显示(非动画模式)"""
        if not self.enable_animation.get():
            self.screen_status_var.set("")
            # 重置屏幕状态为未知(0)，这样下次收到状态时会重新计数
            self.screen_status = 0
            self.current_screen_status = 0
            self.current_full_screen_text = ""
        self.screen_clear_timer = None

    def _cancel_screen_clear_timer(self):
        """取消亮/熄屏清除定时器"""
        if self.screen_clear_timer:
            self.root.after_cancel(self.screen_clear_timer)
            self.screen_clear_timer = None

    def _schedule_screen_animation_step(self, step):
        """调度亮/熄屏动画的下一步"""
        if step <= 3:
            self.screen_animation_timer = self.root.after(1000, lambda: self._update_screen_animation(step))

    def _update_screen_animation(self, step):
        """更新亮/熄屏动画"""
        if not hasattr(self, 'current_screen_status') or self.current_screen_status == 0:
            return

        self.current_screen_animation_step = step

        animated_text = self._get_animated_text(self.current_full_screen_text, step)
        if animated_text:
            self.screen_status_var.set(animated_text)
            self._schedule_screen_animation_step(step + 1)
        else:
            self.screen_status_var.set("")
            # 动画结束，重置屏幕状态为未知(0)
            self.screen_status = 0
            self.current_screen_status = 0
            self.current_full_screen_text = ""
            if self.screen_animation_timer:
                self.root.after_cancel(self.screen_animation_timer)
                self.screen_animation_timer = None

    def _stop_screen_animation(self):
        """停止亮/熄屏动画"""
        if self.screen_animation_timer:
            self.root.after_cancel(self.screen_animation_timer)
            self.screen_animation_timer = None
        self._cancel_screen_clear_timer()
        self.current_screen_animation_step = 0
        self.current_screen_status = 0
        self.current_full_screen_text = ""
        # 停止动画时也要重置状态为未知
        self.screen_status = 0

    def _update_screen_status(self, status):
        """更新亮/熄屏状态显示并统计次数"""
        old_status = self.screen_status
        self.screen_status = status
        self.last_screen_time = int(time.time() * 1000)
        self._start_screen_animation(status)

        if (old_status == 0) or (old_status == 2):
            if status == 1:
                self.screen_on_count += 1
                self.screen_on_count_var.set(str(self.screen_on_count))

        if (old_status == 0) or (old_status == 1):
            if status == 2:
                self.screen_off_count += 1
                self.screen_off_count_var.set(str(self.screen_off_count))

        self.last_screen_status = status

    def _update_radar_data(self, angle, distance, speed, snr, power, amplitude):
        """更新雷达数据显示"""
        try:
            self.angle = angle
            self.angle_var.set(f"{angle:3d}°")
            self.distance = distance
            self.distance_var.set(f"{self.distance:3d}cm")
            self.speed = speed / 100.0
            self.speed_var.set(f"{self.speed:6.2f}m/s")
            self.snr = snr / 100.0
            self.snr_var.set(f"{self.snr:6.2f}")
            self.power = power / 100.0
            self.power_var.set(f"{self.power:6.2f}")
            self.amplitude = amplitude / 100.0
            self.amplitude_var.set(f"{self.amplitude:6.2f}")
        except Exception:
            pass

    def _draw_checkbox_lr(self, selected):
        """绘制左右镜像复选框"""
        self.mirror_lr_canvas.delete("all")
        if selected:
            self.mirror_lr_canvas.create_rectangle(3, 3, 15, 15, fill="#40A080", outline="#40A080", width=1)
            self.mirror_lr_canvas.create_line(4, 7, 7, 11, 13, 5, fill="white", width=1)
        else:
            self.mirror_lr_canvas.create_rectangle(3, 3, 15, 15, fill="white", outline="#B0B0B0", width=1)

    def _draw_checkbox_ud(self, selected):
        """绘制上下镜像复选框"""
        self.mirror_ud_canvas.delete("all")
        if selected:
            self.mirror_ud_canvas.create_rectangle(3, 3, 15, 15, fill="#40A080", outline="#40A080", width=1)
            self.mirror_ud_canvas.create_line(4, 7, 7, 11, 13, 5, fill="white", width=1)
        else:
            self.mirror_ud_canvas.create_rectangle(3, 3, 15, 15, fill="white", outline="#B0B0B0", width=1)

    def _toggle_mirror_lr(self, event):
        """切换左右镜像状态"""
        current = self.mirror_left_right.get()
        self.mirror_left_right.set(not current)
        self._draw_checkbox_lr(not current)
        self._on_mirror_changed()

    def _toggle_mirror_ud(self, event):
        """切换上下镜像状态"""
        current = self.mirror_up_down.get()
        self.mirror_up_down.set(not current)
        self._draw_checkbox_ud(not current)
        self._on_mirror_changed()

    def _set_debug_controls_state(self, state):
        """设置所有调试控件的状态"""
        debug_comboboxes = [
            self.comm_baud_combo,
            self.debug_baud_combo,
            self.log_level_combo,
            self.vendor_config_combo,
            self.gesture_dist_combo,
            self.screen_dist_combo
        ]

        for combobox in debug_comboboxes:
            combobox.config(state=state)

        btn_state = tk.NORMAL if state == "readonly" else tk.DISABLED
        self.set_log_level_btn.config(state=btn_state)
        self.set_baud_btn.config(state=btn_state)
        self.set_proto_baud_btn.config(state=btn_state)
        self.set_gesture_dist_btn.config(state=btn_state)
        self.set_screen_dist_btn.config(state=btn_state)
        self.set_vendor_config_btn.config(state=btn_state)
        self.query_debug_btn.config(state=btn_state)
        self.version_btn.config(state=btn_state)

    def _set_default_params(self):
        """设置默认参数值"""
        self.chip_vendor_var.set(DEFAULT_CHIRP_VENDOR)
        self.log_level_combo.current(2)
        self.screen_dist_var.set("100")
        self._update_vendor_config_ui()

    def _update_vendor_config_ui(self):
        """根据选择的芯片厂商更新UI"""
        chip_vendor = self.chip_vendor_var.get()
        vendor_code = self.chip_vendor_reverse_map.get(chip_vendor, 0)

        config = self.vendor_config_map[vendor_code]
        self.vendor_config_label.config(text=config["label"])
        self.vendor_config_combo['values'] = config["options"]

        if vendor_code == 0:
            self.vendor_config_combo.current(0)
            self._update_baudrate_options(vendor_code)
            self.comm_baud_var.set("115200")
            self.debug_baud_var.set("2500000")
            self.baud_var.set("115200")
        else:
            self.vendor_config_combo.current(1)
            self._update_baudrate_options(vendor_code)
            self.comm_baud_var.set("115200")
            self.debug_baud_var.set("3250000")
            self.baud_var.set("115200")

    def _update_baudrate_options(self, vendor_code):
        """
        根据芯片厂商更新波特率下拉框选项
        :param vendor_code: 0=斯凯瑞利, 1=隔空科技
        """
        if vendor_code == 0:
            baud_options = self.baud_list_skyrel
        else:
            baud_options = self.baud_list_air

        current_comm_baud = self.comm_baud_var.get()
        self.comm_baud_combo['values'] = baud_options
        if current_comm_baud not in baud_options:
            self.comm_baud_var.set("115200")

        current_debug_baud = self.debug_baud_var.get()
        self.debug_baud_combo['values'] = baud_options
        if current_debug_baud not in baud_options:
            if vendor_code == 0:
                self.debug_baud_var.set("2500000")
            else:
                self.debug_baud_var.set("3250000")

        self.baud_combo['values'] = baud_options
        current_main_baud = self.baud_var.get()
        if current_main_baud not in baud_options:
            self.baud_var.set("115200")

    def _on_chip_vendor_changed(self, event=None):
        """芯片厂商改变时的处理"""
        self._update_vendor_config_ui()

    def _get_serial_ports(self):
        """获取可用串口列表并按COM口数字排序"""
        ports = serial.tools.list_ports.comports()
        port_list = [port.device for port in ports]

        def extract_com_number(port):
            match = re.search(r'COM(\d+)', port, re.IGNORECASE)
            if match:
                return int(match.group(1))
            return 999

        port_list.sort(key=extract_com_number)
        return port_list

    def _refresh_ports(self):
        """刷新串口列表并自动选中排序最前的串口(如果当前选择不存在)"""
        try:
            ports = self._get_serial_ports()
            self.port_combo['values'] = ports

            current_port = self.port_var.get()

            if ports:
                if current_port not in ports:
                    self.port_var.set(ports[0])
            else:
                self.port_var.set("")

            return ports
        except Exception as e:
            CustomMessageBox.show_error(
                self.root, 
                "错误", 
                f"刷新串口列表失败: {str(e)}", 
                self.icon_path
            )
            return []

    def _toggle_serial(self):
        """打开/关闭串口"""
        if not self.is_serial_open:
            try:
                port = self.port_var.get()
                if not port:
                    CustomMessageBox.show_warning(self.root, "警告", "请选择串口号", self.icon_path)
                    return
                baud = int(self.baud_var.get())
                self.ser = serial.Serial(
                    port=port,
                    baudrate=baud,
                    timeout=0.5,
                    bytesize=8,
                    parity='N',
                    stopbits=1
                )
                self.is_serial_open = True
                self.serial_btn.config(text="关闭")
                self.version_btn.config(state=tk.NORMAL)
                self._set_debug_controls_state("readonly")
                self.ser.reset_input_buffer()
                self._start_gesture_monitor()
                CustomMessageBox.show_info(self.root, "成功", f"串口 {port} 已打开", self.icon_path)
            except Exception as e:
                CustomMessageBox.show_error(self.root, "错误", f"打开串口失败: {str(e)}", self.icon_path)
        else:
            self._stop_gesture_monitor()
            self._stop_gesture_animation()
            self._stop_screen_animation()
            if self.ser:
                self.ser.close()
            self.is_serial_open = False
            self.serial_btn.config(text="打开")
            self.version_btn.config(state=tk.DISABLED)
            self._set_debug_controls_state(tk.DISABLED)
            self.version_var.set("应用版本未查询")
            self.current_gesture = 0
            self.gesture_display_var.set("")
            self.screen_status_var.set("")
            self.last_gesture_time_var.set("")
            self.last_gesture_type_var.set("")
            self._update_radar_data(0, 0, 0, 0, 0, 0)
            CustomMessageBox.show_info(self.root, "提示", "串口已关闭", self.icon_path)

    def _reopen_serial_with_new_baud(self, new_baud):
        """使用新波特率重新打开串口"""
        if not self.is_serial_open:
            return

        current_port = self.port_var.get()

        try:
            self._stop_gesture_monitor()
            self._stop_gesture_animation()
            self._stop_screen_animation()

            self.ser.close()

            self.baud_var.set(str(new_baud))
            self.comm_baud_var.set(str(new_baud))

            self.ser = serial.Serial(
                port=current_port,
                baudrate=new_baud,
                timeout=0.5,
                bytesize=8,
                parity='N',
                stopbits=1
            )

            self._start_gesture_monitor()

            CustomMessageBox.show_info(
                self.root, 
                "成功", 
                f"串口波特率已切换为 {new_baud}，并重新打开串口", 
                self.icon_path
            )
        except Exception as e:
            CustomMessageBox.show_error(
                self.root, 
                "错误", 
                f"切换波特率失败: {str(e)}\n请手动关闭并重新打开串口", 
                self.icon_path
            )
            self.is_serial_open = False
            self.serial_btn.config(text="打开")
            self.version_btn.config(state=tk.DISABLED)
            self._set_debug_controls_state(tk.DISABLED)
            self.version_var.set("应用版本信息未查询")

    def _pack_frame(self, comm_cmd, data_bytes=None):
        """打包指令帧"""
        header = 0x55AA55BB
        tailer = 0x55CC55DD
        radar_type = 0x00
        reserved = 0x00

        chip_vendor = self.chip_vendor_var.get()
        vendor_code = self.chip_vendor_reverse_map.get(chip_vendor, 0)
        radar_vendor = vendor_code

        if data_bytes is None:
            field_bytes = 0
            data_field = b''
        else:
            field_bytes = len(data_bytes)
            data_field = data_bytes

        frame = struct.pack('<I', header)
        frame += struct.pack('BBBB', comm_cmd, radar_type, radar_vendor, reserved)
        frame += struct.pack('<I', field_bytes)
        frame += data_field
        frame += struct.pack('<I', tailer)
        return frame

    def _find_frame_in_buffer(self, buffer_data, target_cmd=None, timeout=3.0):
        """从缓冲区数据中查找完整的帧"""
        start_time = time.time()
        header_bytes = struct.pack('<I', 0x55AA55BB)
        tailer_bytes = struct.pack('<I', 0x55CC55DD)

        while time.time() - start_time < timeout:
            header_pos = buffer_data.find(header_bytes)
            if header_pos == -1:
                new_data = self.ser.read(1024)
                if new_data:
                    buffer_data += new_data
                else:
                    time.sleep(0.01)
                continue

            buffer_data = buffer_data[header_pos:]

            if len(buffer_data) < 16:
                new_data = self.ser.read(1024)
                buffer_data += new_data
                continue

            try:
                field_length = struct.unpack('<I', buffer_data[8:12])[0]
                total_frame_length = 16 + field_length

                while len(buffer_data) < total_frame_length:
                    new_data = self.ser.read(1024)
                    if not new_data:
                        time.sleep(0.01)
                        if time.time() - start_time > timeout:
                            return None
                    buffer_data += new_data

                frame_tailer = buffer_data[total_frame_length-4:total_frame_length]
                if frame_tailer != tailer_bytes:
                    buffer_data = buffer_data[1:]
                    continue

                complete_frame = buffer_data[:total_frame_length]

                if target_cmd is not None:
                    frame_cmd = buffer_data[4]
                    if frame_cmd != target_cmd:
                        buffer_data = buffer_data[total_frame_length:]
                        continue

                return complete_frame
            except Exception:
                buffer_data = buffer_data[1:]
                continue

        return None

    def _unpack_response(self, response):
        """解析响应帧"""
        if len(response) < 16:
            return None

        header = struct.unpack('<I', response[:4])[0]
        tailer = struct.unpack('<I', response[-4:])[0]
        if header != 0x55AA55BB or tailer != 0x55CC55DD:
            return None

        comm_cmd = response[4]
        field_bytes = struct.unpack('<I', response[8:12])[0]
        field_data = response[12:12+field_bytes]
        return (comm_cmd, field_data, field_bytes)

    def _set_vendor_config(self):
        """设置厂商特定配置"""
        if not self.is_serial_open:
            CustomMessageBox.show_warning(self.root, "警告", "请先打开串口", self.icon_path)
            return

        try:
            chip_vendor = self.chip_vendor_var.get()
            vendor_code = self.chip_vendor_reverse_map.get(chip_vendor, 0)

            selected_option = self.vendor_config_var.get()

            if vendor_code == 0:
                if selected_option not in self.data_ctype_reverse_map:
                    CustomMessageBox.show_error(self.root, "错误", "无效的采集数据类型", self.icon_path)
                    return
                config_code = self.data_ctype_reverse_map[selected_option]
                cmd = 0x0D
                success_msg = f"采集数据类型设置成功: {selected_option}"
            else:
                if selected_option not in self.utx2_gpio_reverse_map:
                    CustomMessageBox.show_error(self.root, "错误", "无效的UTX2 GPIO配置", self.icon_path)
                    return
                config_code = self.utx2_gpio_reverse_map[selected_option]
                cmd = 0x10
                success_msg = f"UTX2 GPIO配置设置成功: {selected_option}"

            frame = self._pack_frame(cmd, bytes([config_code]))

            self.ser.reset_input_buffer()
            self.ser.write(frame)

            response = self._find_frame_in_buffer(b'', target_cmd=cmd, timeout=3.0)
            if not response:
                CustomMessageBox.show_warning(self.root, "警告", "未收到设置响应", self.icon_path)
                return

            unpacked = self._unpack_response(response)
            if not unpacked:
                CustomMessageBox.show_error(self.root, "错误", "响应帧格式错误", self.icon_path)
                return

            comm_cmd, field_data, field_bytes = unpacked

            if len(field_data) > 0:
                result_code = field_data[0]
                if result_code == 0x00:
                    CustomMessageBox.show_info(self.root, "成功", success_msg, self.icon_path)
                else:
                    CustomMessageBox.show_error(self.root, "错误", f"设置失败，错误码: 0x{result_code:02X}", self.icon_path)
            else:
                CustomMessageBox.show_error(self.root, "错误", "设置响应数据为空", self.icon_path)

            self.ser.reset_input_buffer()
        except Exception as e:
            CustomMessageBox.show_error(self.root, "错误", f"设置失败: {str(e)}", self.icon_path)

    def _set_baudrate(self):
        """设置雷达串口波特率(指令码0x09)"""
        if not self.is_serial_open:
            CustomMessageBox.show_warning(self.root, "警告", "请先打开串口", self.icon_path)
            return

        try:
            selected_baud = int(self.comm_baud_var.get())

            if selected_baud not in self.baudrate_code_map:
                CustomMessageBox.show_error(self.root, "错误", f"不支持的波特率值: {selected_baud}", self.icon_path)
                return

            baud_code = self.baudrate_code_map[selected_baud]

            frame = self._pack_frame(0x09, bytes([baud_code]))

            self.ser.reset_input_buffer()
            self.ser.write(frame)

            response = self._find_frame_in_buffer(b'', target_cmd=0x09, timeout=3.0)
            if not response:
                CustomMessageBox.show_warning(self.root, "警告", "未收到波特率设置响应", self.icon_path)
                return

            unpacked = self._unpack_response(response)
            if not unpacked:
                CustomMessageBox.show_error(self.root, "错误", "响应帧格式错误", self.icon_path)
                return

            comm_cmd, field_data, field_bytes = unpacked

            if len(field_data) > 0:
                result_code = field_data[0]
                if result_code == 0x00:
                    CustomMessageBox.show_info(self.root, "成功", f"波特率 {selected_baud} 设置成功，正在切换串口波特率...", self.icon_path)
                    self.root.after(100, lambda: self._reopen_serial_with_new_baud(selected_baud))
                    self.version_var.set("应用版本信息未查询")
                else:
                    CustomMessageBox.show_error(self.root, "错误", f"波特率设置失败，错误码: 0x{result_code:02X}", self.icon_path)
            else:
                CustomMessageBox.show_error(self.root, "错误", "波特率设置响应数据为空", self.icon_path)
        except Exception as e:
            CustomMessageBox.show_error(self.root, "错误", f"设置波特率失败: {str(e)}", self.icon_path)

    def _set_debug_baudrate(self):
        """设置调试波特率协议(指令码0x0A)"""
        if not self.is_serial_open:
            CustomMessageBox.show_warning(self.root, "警告", "请先打开串口", self.icon_path)
            return

        try:
            selected_baud = int(self.debug_baud_var.get())

            if selected_baud not in self.baudrate_code_map:
                CustomMessageBox.show_error(self.root, "错误", f"不支持的波特率值: {selected_baud}", self.icon_path)
                return

            baud_code = self.baudrate_code_map[selected_baud]

            frame = self._pack_frame(0x0A, bytes([baud_code]))

            self.ser.reset_input_buffer()
            self.ser.write(frame)

            response = self._find_frame_in_buffer(b'', target_cmd=0x0A, timeout=3.0)
            if not response:
                CustomMessageBox.show_warning(self.root, "警告", "未收到调试波特率协议设置响应", self.icon_path)
                return

            unpacked = self._unpack_response(response)
            if not unpacked:
                CustomMessageBox.show_error(self.root, "错误", "响应帧格式错误", self.icon_path)
                return

            comm_cmd, field_data, field_bytes = unpacked

            if len(field_data) > 0:
                result_code = field_data[0]
                if result_code == 0x00:
                    CustomMessageBox.show_info(self.root, "成功", f"调试波特率协议 {selected_baud} 设置成功", self.icon_path)
                else:
                    CustomMessageBox.show_error(self.root, "错误", f"调试波特率协议设置失败，错误码: 0x{result_code:02X}", self.icon_path)
            else:
                CustomMessageBox.show_error(self.root, "错误", "调试波特率协议设置响应数据为空", self.icon_path)

            self.ser.reset_input_buffer()
        except Exception as e:
            CustomMessageBox.show_error(self.root, "错误", f"设置调试波特率协议失败: {str(e)}", self.icon_path)

    def _set_log_level(self):
        """设置日志级别"""
        if not self.is_serial_open:
            CustomMessageBox.show_warning(self.root, "警告", "请先打开串口", self.icon_path)
            return

        try:
            selected_log_level = self.log_level_var.get()
            log_level_index = self.log_level_combo['values'].index(selected_log_level)
            log_level_code = log_level_index

            log_frame = self._pack_frame(0x0B, bytes([log_level_code]))

            self.ser.reset_input_buffer()
            self.ser.write(log_frame)

            response = self._find_frame_in_buffer(b'', target_cmd=0x0B, timeout=3.0)
            if not response:
                CustomMessageBox.show_warning(self.root, "警告", "未收到日志级别设置响应", self.icon_path)
                return

            unpacked = self._unpack_response(response)
            if not unpacked:
                CustomMessageBox.show_error(self.root, "错误", "响应帧格式错误", self.icon_path)
                return

            comm_cmd, field_data, field_bytes = unpacked

            if len(field_data) > 0:
                result_code = field_data[0]
                if result_code == 0x00:
                    CustomMessageBox.show_info(self.root, "成功", f"日志级别设置成功: {selected_log_level}", self.icon_path)
                else:
                    CustomMessageBox.show_error(self.root, "错误", f"日志级别设置失败，错误码: 0x{result_code:02X}", self.icon_path)
            else:
                CustomMessageBox.show_error(self.root, "错误", "日志级别设置响应数据为空", self.icon_path)

            self.ser.reset_input_buffer()
        except Exception as e:
            CustomMessageBox.show_error(self.root, "错误", f"设置日志级别失败: {str(e)}", self.icon_path)

    def _set_gesture_distance(self):
        """设置手势识别最大距离(指令码0x08)"""
        if not self.is_serial_open:
            CustomMessageBox.show_warning(self.root, "警告", "请先打开串口", self.icon_path)
            return

        try:
            selected_dist = int(self.gesture_dist_var.get())
            if selected_dist < 3 or selected_dist > 100:
                CustomMessageBox.show_error(self.root, "错误", f"手势识别距离值无效！请选择3-100cm之间的值", self.icon_path)
                return

            frame = self._pack_frame(0x08, bytes([selected_dist]))

            self.ser.reset_input_buffer()
            self.ser.write(frame)

            response = self._find_frame_in_buffer(b'', target_cmd=0x08, timeout=3.0)
            if not response:
                CustomMessageBox.show_warning(self.root, "警告", "未收到手势识别距离设置响应", self.icon_path)
                return

            unpacked = self._unpack_response(response)
            if not unpacked:
                CustomMessageBox.show_error(self.root, "错误", "响应帧格式错误", self.icon_path)
                return

            comm_cmd, field_data, field_bytes = unpacked

            if len(field_data) > 0:
                result_code = field_data[0]
                if result_code == 0x00:
                    CustomMessageBox.show_info(self.root, "成功", f"手势识别距离 {selected_dist}cm 设置成功", self.icon_path)
                else:
                    CustomMessageBox.show_error(self.root, "错误", f"手势识别距离设置失败，错误码: 0x{result_code:02X}", self.icon_path)
            else:
                CustomMessageBox.show_error(self.root, "错误", "手势识别距离设置响应数据为空", self.icon_path)

            self.ser.reset_input_buffer()
        except Exception as e:
            CustomMessageBox.show_error(self.root, "错误", f"设置手势识别距离失败: {str(e)}", self.icon_path)

    def _set_screen_distance(self):
        """设置亮屏最大距离(指令码0x13)"""
        if not self.is_serial_open:
            CustomMessageBox.show_warning(self.root, "警告", "请先打开串口", self.icon_path)
            return

        try:
            selected_dist = int(self.screen_dist_var.get())
            if selected_dist < 3 or selected_dist > 500:
                CustomMessageBox.show_error(self.root, "错误", f"亮屏最大距离值无效！请选择3-500cm之间的值", self.icon_path)
                return

            low_byte = selected_dist & 0xFF
            high_byte = (selected_dist >> 8) & 0xFF
            data_bytes = bytes([low_byte, high_byte])

            frame = self._pack_frame(0x13, data_bytes)

            self.ser.reset_input_buffer()
            self.ser.write(frame)

            response = self._find_frame_in_buffer(b'', target_cmd=0x13, timeout=3.0)
            if not response:
                CustomMessageBox.show_warning(self.root, "警告", "未收到亮屏最大距离设置响应", self.icon_path)
                return

            unpacked = self._unpack_response(response)
            if not unpacked:
                CustomMessageBox.show_error(self.root, "错误", "响应帧格式错误", self.icon_path)
                return

            comm_cmd, field_data, field_bytes = unpacked

            if len(field_data) > 0:
                result_code = field_data[0]
                if result_code == 0x00:
                    CustomMessageBox.show_info(self.root, "成功", f"亮屏最大距离 {selected_dist}cm 设置成功", self.icon_path)
                else:
                    CustomMessageBox.show_error(self.root, "错误", f"亮屏最大距离设置失败，错误码: 0x{result_code:02X}", self.icon_path)
            else:
                CustomMessageBox.show_error(self.root, "错误", "亮屏最大距离设置响应数据为空", self.icon_path)

            self.ser.reset_input_buffer()
        except Exception as e:
            CustomMessageBox.show_error(self.root, "错误", f"设置亮屏最大距离失败: {str(e)}", self.icon_path)

    def _query_debug_params(self):
        """查询调试配置参数(指令码0x0C)"""
        if not self.is_serial_open:
            CustomMessageBox.show_warning(self.root, "警告", "请先打开串口", self.icon_path)
            return

        try:
            self.ser.reset_input_buffer()

            query_frame = self._pack_frame(0x0C)
            self.ser.write(query_frame)

            response = self._find_frame_in_buffer(b'', target_cmd=0x0C, timeout=3.0)
            if not response:
                CustomMessageBox.show_warning(self.root, "警告", "未收到调试配置查询响应", self.icon_path)
                return

            unpacked = self._unpack_response(response)
            if not unpacked:
                CustomMessageBox.show_error(self.root, "错误", "响应帧格式错误", self.icon_path)
                return

            comm_cmd, field_data, field_bytes = unpacked

            if len(field_data) >= 7:
                debug_baud_code = field_data[0]
                log_level_code = field_data[1]
                comm_baud_code = field_data[2]
                data_ctype_code = field_data[3]
                gesture_dist = field_data[4]
                screen_dist_low = field_data[5]
                screen_dist_high = field_data[6]
                screen_dist = (screen_dist_high << 8) | screen_dist_low

                if debug_baud_code in self.code_baudrate_map:
                    debug_baud_value = str(self.code_baudrate_map[debug_baud_code])
                    if debug_baud_value in self.debug_baud_combo['values']:
                        self.debug_baud_var.set(debug_baud_value)

                if 0 <= log_level_code < len(self.log_level_map):
                    self.log_level_combo.current(log_level_code)

                if comm_baud_code in self.code_baudrate_map:
                    comm_baud_value = str(self.code_baudrate_map[comm_baud_code])
                    if comm_baud_value in self.comm_baud_combo['values']:
                        self.comm_baud_var.set(comm_baud_value)

                chip_vendor = self.chip_vendor_var.get()
                vendor_code = self.chip_vendor_reverse_map.get(chip_vendor, 0)

                if vendor_code == 0:
                    if data_ctype_code in self.data_ctype_map:
                        data_ctype_text = self.data_ctype_map[data_ctype_code]
                        if data_ctype_text in self.vendor_config_combo['values']:
                            self.vendor_config_var.set(data_ctype_text)
                else:
                    if data_ctype_code in self.utx2_gpio_map:
                        utx2_text = self.utx2_gpio_map[data_ctype_code]
                        if utx2_text in self.vendor_config_combo['values']:
                            self.vendor_config_var.set(utx2_text)

                if 3 <= gesture_dist <= 100:
                    gesture_dist_str = str(gesture_dist)
                    if gesture_dist_str in self.gesture_dist_combo['values']:
                        self.gesture_dist_var.set(gesture_dist_str)

                if 3 <= screen_dist <= 500:
                    screen_dist_str = str(screen_dist)
                    if screen_dist_str in self.screen_dist_combo['values']:
                        self.screen_dist_var.set(screen_dist_str)
                    else:
                        values = [int(v) for v in self.screen_dist_combo['values']]
                        closest = min(values, key=lambda x: abs(x - screen_dist))
                        self.screen_dist_var.set(str(closest))

                CustomMessageBox.show_info(self.root, "成功", f"调试配置查询成功，已更新界面\n数据长度: {field_bytes} 字节", self.icon_path)
            else:
                CustomMessageBox.show_warning(self.root, "警告", f"调试配置响应数据长度不足: {len(field_data)} 字节，预期至少7字节", self.icon_path)

            self.ser.reset_input_buffer()
        except Exception as e:
            CustomMessageBox.show_error(self.root, "错误", f"查询调试配置失败: {str(e)}", self.icon_path)

    def _query_version(self):
        """查询应用程序版本号"""
        if not self.is_serial_open:
            CustomMessageBox.show_warning(self.root, "警告", "请先打开串口", self.icon_path)
            return

        try:
            self.ser.reset_input_buffer()

            version_frame = self._pack_frame(0x11)
            self.ser.write(version_frame)

            response = self._find_frame_in_buffer(b'', target_cmd=0x11, timeout=3.0)
            if not response:
                CustomMessageBox.show_warning(self.root, "警告", "未收到版本查询响应", self.icon_path)
                return

            unpacked = self._unpack_response(response)
            if not unpacked:
                CustomMessageBox.show_error(self.root, "错误", "响应帧格式错误", self.icon_path)
                return

            comm_cmd, version_data, field_bytes = unpacked

            try:
                version_str = version_data.decode('ascii', errors='ignore')
                version_str = version_str.rstrip('\r\n\x00')

                if version_str.startswith('AT+VERSION='):
                    version_str = version_str[len('AT+VERSION='):]

                self.version_var.set(f"{version_str}")
                CustomMessageBox.show_info(self.root, "成功", f"版本查询成功: {version_str}", self.icon_path)
            except:
                self.version_var.set("版本信息解析失败")
                CustomMessageBox.show_error(self.root, "错误", "版本信息解析失败", self.icon_path)

            self.ser.reset_input_buffer()
        except Exception as e:
            CustomMessageBox.show_error(self.root, "错误", f"版本查询失败: {str(e)}", self.icon_path)

    def _on_mirror_changed(self):
        """镜像选项改变时的处理"""
        if self.mirror_left_right.get():
            self.left_count_label.config(text="右挥手(镜像)")
            self.right_count_label.config(text="左挥手(镜像)")
        else:
            self.left_count_label.config(text="左挥手")
            self.right_count_label.config(text="右挥手")

        if self.mirror_up_down.get():
            self.up_count_label.config(text="下挥手(镜像)")
            self.down_count_label.config(text="上挥手(镜像)")
        else:
            self.up_count_label.config(text="上挥手")
            self.down_count_label.config(text="下挥手")

        if self.current_gesture != 0:
            self._start_gesture_animation(self.current_gesture)

    def _reset_counts(self):
        """重置显示"""
        self.left_count = 0
        self.right_count = 0
        self.up_count = 0
        self.down_count = 0
        self.forward_count = 0
        self.backward_count = 0
        self.total_count = 0

        self.screen_on_count = 0
        self.screen_off_count = 0

        self.screen_status = 0
        self.last_screen_status = 0
        self.current_gesture = 0

        self._update_counts()
        self.screen_on_count_var.set(str(self.screen_on_count))
        self.screen_off_count_var.set(str(self.screen_off_count))

        self.last_gesture_time_var.set("")
        self.last_gesture_type_var.set("")
        self.gesture_display_var.set("")
        self.screen_status_var.set("")

        # 重置手势颜色为默认
        self.gesture_label.config(fg="#40A080")

        self._stop_gesture_animation()
        self._stop_screen_animation()

        self._update_radar_data(0, 0, 0, 0, 0, 0)

    def _update_counts(self):
        """更新计数显示"""
        self.left_count_var.set(str(self.left_count))
        self.right_count_var.set(str(self.right_count))
        self.up_count_var.set(str(self.up_count))
        self.down_count_var.set(str(self.down_count))
        self.forward_count_var.set(str(self.forward_count))
        self.backward_count_var.set(str(self.backward_count))
        self.total_count_var.set(str(self.total_count))

    def _adjust_gesture_font(self):
        """调整手势字体大小"""
        try:
            if self.font_adjust_timer:
                self.root.after_cancel(self.font_adjust_timer)
                self.font_adjust_timer = None
            self.font_adjust_timer = self.root.after(50, self._do_adjust_font)
        except Exception:
            pass

    def _do_adjust_font(self):
        """执行字体调整"""
        try:
            self.font_adjust_timer = None

            if not hasattr(self, 'gesture_label') or not self.gesture_label.winfo_exists():
                return

            self.gesture_label.update_idletasks()
            label_width = self.gesture_label.winfo_width()
            label_height = self.gesture_label.winfo_height()

            if label_width <= 10 or label_height <= 10:
                return

            current_text = self.gesture_display_var.get()
            if not current_text:
                return

            base_size = min(label_height * 0.6, label_width * 0.5)
            font_size = max(20, min(int(base_size), 50))

            self.gesture_label.config(font=("微软雅黑", font_size, "bold"))
        except Exception:
            pass

    def _on_window_configure(self, event):
        """窗口大小变化时调整手势字体"""
        if event.widget == self.root and hasattr(self, 'gesture_label'):
            self._adjust_gesture_font()

    def _update_last_gesture_time(self, gesture_type):
        """更新最后手势时间显示"""
        current_time = datetime.now()
        time_str = current_time.strftime("%Y-%m-%d %H:%M:%S") + f".{current_time.microsecond//1000:03d}"

        gesture_map = {
            1: "左挥手",
            2: "右挥手",
            3: "上挥手",
            4: "下挥手",
            5: "前挥手",
            6: "后挥手"
        }
        gesture_text = gesture_map.get(gesture_type, "")

        self.last_gesture_time_var.set(time_str)
        self.last_gesture_type_var.set(gesture_text)

    def _start_gesture_monitor(self):
        """启动手势监控线程"""
        if not self.gesture_running and self.ser:
            self.gesture_running = True
            self.gesture_thread = threading.Thread(target=self._monitor_gestures, daemon=True)
            self.gesture_thread.start()

    def _stop_gesture_monitor(self):
        """停止手势监控线程"""
        self.gesture_running = False
        if self.gesture_thread:
            self.gesture_thread = None

    def _monitor_gestures(self):
        """监控手势数据和亮/熄屏状态的线程函数"""
        buffer = bytearray()
        header_bytes = struct.pack('<I', self.HEADER)
        tailer_bytes = struct.pack('<I', self.TAILER)

        while self.gesture_running and self.is_serial_open:
            try:
                if self.ser and self.ser.in_waiting > 0:
                    data = self.ser.read(self.ser.in_waiting)
                    if data:
                        buffer.extend(data)

                        while len(buffer) >= 16:
                            header_pos = buffer.find(header_bytes)
                            if header_pos == -1:
                                if len(buffer) > 3:
                                    buffer = buffer[-3:]
                                break

                            if len(buffer) - header_pos < 16:
                                break

                            field_length = struct.unpack('<I', buffer[header_pos+8:header_pos+12])[0]
                            total_frame_length = 16 + field_length

                            if len(buffer) - header_pos < total_frame_length:
                                break

                            frame_tailer = buffer[header_pos+total_frame_length-4:header_pos+total_frame_length]
                            if frame_tailer == tailer_bytes:
                                cmd = buffer[header_pos + 4]

                                if cmd == 0x12:
                                    data_start = header_pos + 12
                                    target_size = 13

                                    if field_length >= 1:
                                        screen_status = buffer[data_start]

                                        if screen_status in [1, 2]:
                                            self.root.after(0, self._update_screen_status, screen_status)

                                        if field_length >= 14:
                                            target_count = (field_length - 1) // target_size

                                            if target_count > 0:
                                                target_start = data_start + 1

                                                try:
                                                    angle = struct.unpack('<b', buffer[target_start:target_start+1])[0]
                                                    distance = struct.unpack('<H', buffer[target_start+1:target_start+3])[0]
                                                    speed = struct.unpack('<h', buffer[target_start+3:target_start+5])[0]
                                                    snr = struct.unpack('<h', buffer[target_start+5:target_start+7])[0]
                                                    power = struct.unpack('<H', buffer[target_start+7:target_start+9])[0]
                                                    amplitude = struct.unpack('<I', buffer[target_start+9:target_start+13])[0]

                                                    self.root.after(0, self._update_radar_data, angle, distance, speed, snr, power, amplitude)
                                                except Exception:
                                                    pass

                                elif cmd == 0x07 and field_length >= 1:
                                    gesture_type = buffer[header_pos + 12]
                                    if 1 <= gesture_type <= 6:
                                        self.root.after(0, self._process_gesture, gesture_type)

                            buffer = buffer[header_pos + total_frame_length:]
            except Exception:
                time.sleep(0.1)

            time.sleep(0.01)

    def _process_gesture(self, gesture_type):
        """处理手势"""
        if not self.is_serial_open:
            return

        self._start_gesture_animation(gesture_type)
        self.current_gesture = gesture_type

        mirror_lr = self.mirror_left_right.get()
        mirror_ud = self.mirror_up_down.get()

        lr_mirror_map = {1: 2, 2: 1, 3: 3, 4: 4, 5: 5, 6: 6}
        ud_mirror_map = {1: 1, 2: 2, 3: 4, 4: 3, 5: 5, 6: 6}

        counted_gesture = gesture_type
        if mirror_lr:
            counted_gesture = lr_mirror_map.get(counted_gesture, counted_gesture)
        if mirror_ud:
            counted_gesture = ud_mirror_map.get(counted_gesture, counted_gesture)

        if counted_gesture == 1:
            self.left_count += 1
        elif counted_gesture == 2:
            self.right_count += 1
        elif counted_gesture == 3:
            self.up_count += 1
        elif counted_gesture == 4:
            self.down_count += 1
        elif counted_gesture == 5:
            self.forward_count += 1
        elif counted_gesture == 6:
            self.backward_count += 1

        self.total_count += 1
        self._update_counts()
        self._update_last_gesture_time(gesture_type)

    def _on_window_close(self):
        """窗口关闭事件处理"""
        self._stop_gesture_monitor()
        self._stop_gesture_animation()
        self._stop_screen_animation()
        if self.is_serial_open and self.ser:
            try:
                self.ser.close()
                self.is_serial_open = False
            except:
                pass
        self.root.destroy()


# 主函数
if __name__ == "__main__":
    root = tk.Tk()
    app = RadarDebugTool(root)
    root.mainloop()
