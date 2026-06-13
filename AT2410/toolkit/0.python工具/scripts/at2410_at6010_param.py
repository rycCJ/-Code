import os
import re
import time
import json
import struct
import shutil
import serial
import tkinter as tk
from tkinter import ttk
import serial.tools.list_ports


# 配置常量
class Config:
    """全局配置类"""
    # 版本信息
    VERSION = "v2.0.3"
    TITLE = f"广州市丰海科技股份有限公司 - 隔空AT2410/AT6010毫米波雷达调参工具({VERSION}) @ 卢家乐"

    # 颜色主题
    COLORS = {
        'bg': '#f0f8ff',
        'frame_bg': '#ffffff',
        'header_bg': '#e6f3ff',
        'accent': '#4a9eff',
        'accent_light': '#7bb3ff',
        'accent_dark': '#2b7fff',
        'success': '#4CAF50',
        'border': '#b8d9ff',
        'text': '#2c3e50',
        'text_light': '#5a6c7e',
        'warning': '#ff6b6b',
        'waveform': '#2b7fff',
        'waveform2': '#ff6b6b',
        'waveform_grid': '#d0d0d0',
    }

    # 窗口配置
    WINDOW_WIDTH = 680
    WINDOW_HEIGHT = 660

    # 串口配置
    BAUD_RATE_CODES = {
        1200: 0x00, 1800: 0x01, 2400: 0x02, 4800: 0x03,
        9600: 0x04, 14400: 0x05, 19200: 0x06, 38400: 0x07,
        57600: 0x08, 115200: 0x09, 240400: 0x0A, 460800: 0x0B,
        500000: 0x0C, 576000: 0x0D, 921600: 0x0E, 1000000: 0x0F,
        1152000: 0x10, 1500000: 0x11, 1625000: 0x12, 2000000: 0x13,
        2500000: 0x14, 3000000: 0x15, 3250000: 0x16, 3500000: 0x17,
        4000000: 0x18, 6000000: 0x19, 6500000: 0x1A,
    }

    BAUD_LIST = [
        "1200", "1800", "2400", "4800", "9600", "14400", "19200",
        "38400", "57600", "115200", "240400", "460800", "500000",
        "576000", "921600", "1000000", "1152000", "1500000",
        "1625000", "2000000", "2500000", "3000000", "3250000",
        "3500000", "4000000", "6000000", "6500000"
    ]

    # 协议常量
    FRAME_HEADER = 0x55AA55BB
    FRAME_TAILER = 0x55CC55DD
    CMD_QUERY = 0x0E
    CMD_SET = 0x0F

    # 雷达型号
    RADAR_MODELS = ["AT2410", "AT6010"]
    DEFAULT_RADAR_MODEL = "AT2410"

    # 默认参数配置
    DEFAULT_PARAMS = {
        'tx_gain': 0,                  # 最大
        'lpf_gain': 4,                 # 12dB
        'lpf_freq': 0,                 # 2000KHz
        'hpf1_gain': 4,                # 最大-3dB
        'hpf1_freq': 1,                # 87.5KHz
        'hpf2_gain': 6,                # 18dB
        'hpf2_freq': 1,                # 87.5KHz
        'fft_remove_dc': 0,            # 保留直流
        'fft1_shift': 7,               # 7
        'fft2_shift': 6,               # 6
        'data_ctype': 0,               # 正常算法逻辑
        'output_proto': 0,             # 丰海协议
        'sample_delay': 1,             # 1
        'filter_delay': 130,           # 130
        'rf_switch': 1,                # 射频开启
        'static_clutter_filter': 1,    # 使能
        'coherent_integration': 0,     # 0
        'fixed_freq_point': 255,       # 关闭定频输出
        'power_mode': 0,               # 正常模式
        'next_chirp_start': 68,        # 68
        'first_chirp_end': 0,          # 0
        'frame_idle_offset': 300,      # 300
        'serial_port': '',
        'serial_baud': '3250000',
        'radar_model': 'AT2410'        # 雷达型号
    }


# 辅助函数
def safe_int(value, default=0):
    """安全地将值转换为整数"""
    try:
        return int(value)
    except (ValueError, TypeError):
        return default


# 参数映射表
class ParameterMaps:
    """参数映射表类(基类)"""

    # AT2410 的映射
    class AT2410:
        TX_GAIN_MAP = {"最大": 0, "最大-3dB": 1, "最大-6dB": 2, "最大-9dB": 3}
        TX_GAIN_REVERSE = {v: k for k, v in TX_GAIN_MAP.items()}

        LPF_GAIN_MAP = {"0dB": 0, "3dB": 1, "6dB": 2, "9dB": 3, "12dB": 4, "15dB": 5, "18dB": 6, "21dB": 7}
        LPF_GAIN_REVERSE = {v: k for k, v in LPF_GAIN_MAP.items()}

        LPF_FREQ_MAP = {"1000KHz": 1, "2000KHz": 0}
        LPF_FREQ_REVERSE = {v: k for k, v in LPF_FREQ_MAP.items()}

        HPF1_GAIN_MAP = {"最大": 7, "最大-1dB": 6, "最大-2dB": 5, "最大-3dB": 4, "最大-4dB": 3, "最大-5dB": 2, "最大-6dB": 1, "最大-7dB": 0}
        HPF1_GAIN_REVERSE = {v: k for k, v in HPF1_GAIN_MAP.items()}

        HPF_FREQ_MAP = {"43.75KHz": 0, "87.5KHz": 1, "175KHz": 2, "350KHz": 3, "700KHz": 4, "20KHz": 5}
        HPF_FREQ_REVERSE = {v: k for k, v in HPF_FREQ_MAP.items()}

        HPF2_GAIN_MAP = {"0dB": 0, "3dB": 1, "6dB": 2, "9dB": 3, "12dB": 4, "15dB": 5, "18dB": 6, "21dB": 7}
        HPF2_GAIN_REVERSE = {v: k for k, v in HPF2_GAIN_MAP.items()}

        # AT2410 定频频点映射
        FREQ_POINT_MAP = {
            0: "23.000GHz", 1: "23.100GHz", 2: "23.200GHz", 3: "23.300GHz",
            4: "23.375GHz", 5: "23.400GHz", 6: "23.500GHz", 7: "23.600GHz",
            8: "23.700GHz", 9: "23.800GHz", 10: "23.900GHz", 11: "24.000GHz",
            12: "24.010GHz", 13: "24.100GHz", 14: "24.200GHz", 15: "24.250GHz",
            16: "24.300GHz", 17: "24.400GHz", 18: "24.500GHz", 19: "24.600GHz",
            20: "24.700GHz", 21: "24.800GHz", 22: "24.900GHz", 23: "25.000GHz",
            24: "25.100GHz", 25: "25.200GHz", 26: "25.300GHz", 27: "25.400GHz",
            28: "25.500GHz", 29: "25.600GHz", 30: "25.700GHz", 31: "25.800GHz",
            32: "25.900GHz", 33: "26.000GHz", 255: "关闭定频输出"
        }
        FREQ_POINT_REVERSE = {v: k for k, v in FREQ_POINT_MAP.items()}

    # AT6010 的映射
    class AT6010:
        TX_GAIN_MAP = {"最大": 0, "最大-1.5dB": 1, "最大-3dB": 2, "最大-6dB": 3}
        TX_GAIN_REVERSE = {v: k for k, v in TX_GAIN_MAP.items()}

        LPF_GAIN_MAP = {"0dB": 0, "3dB": 1, "6dB": 2, "9dB": 3, "12dB": 4}
        LPF_GAIN_REVERSE = {v: k for k, v in LPF_GAIN_MAP.items()}

        LPF_FREQ_MAP = {"1000KHz": 1, "2000KHz": 0}
        LPF_FREQ_REVERSE = {v: k for k, v in LPF_FREQ_MAP.items()}

        HPF1_GAIN_MAP = {"最大": 7, "最大-1dB": 6, "最大-2dB": 5, "最大-3dB": 4, "最大-4dB": 3, "最大-5dB": 2, "最大-6dB": 1, "最大-7dB": 0}
        HPF1_GAIN_REVERSE = {v: k for k, v in HPF1_GAIN_MAP.items()}

        HPF_FREQ_MAP = {"43.75KHz": 0, "87.5KHz": 1, "175KHz": 2, "350KHz": 3, "700KHz": 4}
        HPF_FREQ_REVERSE = {v: k for k, v in HPF_FREQ_MAP.items()}

        HPF2_GAIN_MAP = {"0dB": 0, "3dB": 1, "6dB": 2, "9dB": 3, "12dB": 4, "15dB": 5, "18dB": 6}
        HPF2_GAIN_REVERSE = {v: k for k, v in HPF2_GAIN_MAP.items()}

        # AT6010 定频频点映射
        FREQ_POINT_MAP = {
            0: "59.000GHz", 1: "59.100GHz", 2: "59.200GHz", 3: "59.300GHz",
            4: "59.375GHz", 5: "59.400GHz", 6: "59.500GHz", 7: "59.600GHz",
            8: "59.700GHz", 9: "59.800GHz", 10: "59.900GHz", 11: "60.000GHz",
            12: "60.010GHz", 13: "60.100GHz", 14: "60.200GHz", 15: "60.250GHz",
            16: "60.300GHz", 17: "60.400GHz", 18: "60.500GHz", 19: "60.600GHz",
            20: "60.700GHz", 21: "60.800GHz", 22: "60.900GHz", 23: "61.000GHz",
            24: "61.100GHz", 25: "61.200GHz", 26: "61.300GHz", 27: "61.400GHz",
            28: "61.500GHz", 29: "61.600GHz", 30: "61.700GHz", 31: "61.800GHz",
            32: "61.900GHz", 33: "62.000GHz", 34: "62.100GHz", 35: "62.200GHz",
            36: "62.300GHz", 37: "62.400GHz", 38: "62.500GHz", 39: "62.600GHz",
            40: "62.700GHz", 41: "62.800GHz", 42: "62.900GHz", 43: "63.000GHz",
            44: "63.100GHz", 45: "63.200GHz", 46: "63.300GHz", 47: "63.400GHz",
            48: "63.500GHz", 49: "63.600GHz", 50: "63.700GHz", 51: "63.800GHz",
            52: "63.900GHz", 53: "64.000GHz", 255: "关闭定频输出"
        }
        FREQ_POINT_REVERSE = {v: k for k, v in FREQ_POINT_MAP.items()}

    # 通用映射(两个型号相同)
    FFT_REMOVE_DC_MAP = {"去除直流": 1, "保留直流": 0}
    FFT_REMOVE_DC_REVERSE = {v: k for k, v in FFT_REMOVE_DC_MAP.items()}

    OUTPUT_PROTO_MAP = {"丰海协议": 0, "隔空协议": 1}
    OUTPUT_PROTO_REVERSE = {v: k for k, v in OUTPUT_PROTO_MAP.items()}

    RF_SWITCH_MAP = {"射频关闭": 0, "射频开启": 1}
    RF_SWITCH_REVERSE = {v: k for k, v in RF_SWITCH_MAP.items()}

    STATIC_FILTER_MAP = {"禁止": 0, "使能": 1}
    STATIC_FILTER_REVERSE = {v: k for k, v in STATIC_FILTER_MAP.items()}

    POWER_MODE_MAP = {"正常模式": 0, "帧间低功耗": 1, "chirp间低功耗": 2}
    POWER_MODE_REVERSE = {v: k for k, v in POWER_MODE_MAP.items()}

    DATA_CTYPE_LIST = ["关闭参数模式", "采集原始数据", "采集FFT1D数据", "采集FFT2D数据"]

    # 当前激活的映射(根据雷达型号动态设置)
    current_model = Config.DEFAULT_RADAR_MODEL

    @classmethod
    def set_model(cls, model):
        """设置当前雷达型号"""
        cls.current_model = model

    @classmethod
    def get_tx_gain_map(cls):
        """获取发射增益映射"""
        if cls.current_model == "AT2410":
            return cls.AT2410.TX_GAIN_MAP, cls.AT2410.TX_GAIN_REVERSE
        else:
            return cls.AT6010.TX_GAIN_MAP, cls.AT6010.TX_GAIN_REVERSE

    @classmethod
    def get_lpf_gain_map(cls):
        """获取LPF增益映射"""
        if cls.current_model == "AT2410":
            return cls.AT2410.LPF_GAIN_MAP, cls.AT2410.LPF_GAIN_REVERSE
        else:
            return cls.AT6010.LPF_GAIN_MAP, cls.AT6010.LPF_GAIN_REVERSE

    @classmethod
    def get_hpf_freq_map(cls):
        """获取HPF频率映射"""
        if cls.current_model == "AT2410":
            return cls.AT2410.HPF_FREQ_MAP, cls.AT2410.HPF_FREQ_REVERSE
        else:
            return cls.AT6010.HPF_FREQ_MAP, cls.AT6010.HPF_FREQ_REVERSE

    @classmethod
    def get_hpf2_gain_map(cls):
        """获取HPF2增益映射"""
        if cls.current_model == "AT2410":
            return cls.AT2410.HPF2_GAIN_MAP, cls.AT2410.HPF2_GAIN_REVERSE
        else:
            return cls.AT6010.HPF2_GAIN_MAP, cls.AT6010.HPF2_GAIN_REVERSE

    @classmethod
    def get_lpf_freq_map(cls):
        """获取LPF频率映射(两个型号相同)"""
        return cls.AT2410.LPF_FREQ_MAP, cls.AT2410.LPF_FREQ_REVERSE

    @classmethod
    def get_hpf1_gain_map(cls):
        """获取HPF1增益映射(两个型号相同)"""
        return cls.AT2410.HPF1_GAIN_MAP, cls.AT2410.HPF1_GAIN_REVERSE

    @classmethod
    def get_freq_point_map(cls):
        """获取定频频点映射"""
        if cls.current_model == "AT2410":
            return cls.AT2410.FREQ_POINT_MAP, cls.AT2410.FREQ_POINT_REVERSE
        else:
            return cls.AT6010.FREQ_POINT_MAP, cls.AT6010.FREQ_POINT_REVERSE


# 配置文件管理器
class ConfigManager:
    """配置文件管理器"""
    def __init__(self):
        """初始化配置文件管理器"""
        # 创建应用数据目录
        self.app_data_dir = os.path.join(
            os.environ.get('APPDATA', os.path.expanduser('~')), 
            'AT2410Radar'
        )
        if not os.path.exists(self.app_data_dir):
            os.makedirs(self.app_data_dir)

        self.config_file = os.path.join(self.app_data_dir, "at2410_param2.json")
        self._init_config_file()

    def _init_config_file(self):
        """初始化配置文件"""
        try:
            # 检查程序目录下的配置文件
            program_config = os.path.join(
                os.path.dirname(os.path.abspath(__file__)), 
                "at2410_param2.json"
            )

            # 如果程序目录有配置文件且应用目录没有，则复制过去
            if os.path.exists(program_config) and not os.path.exists(self.config_file):
                shutil.copy2(program_config, self.config_file)
                return

            # 如果配置文件不存在，创建并写入默认值
            if not os.path.exists(self.config_file):
                self.save_config(Config.DEFAULT_PARAMS)
        except Exception as e:
            pass

    def load_config(self):
        """加载配置文件"""
        try:
            if os.path.exists(self.config_file):
                with open(self.config_file, 'r', encoding='utf-8') as f:
                    config = json.load(f)
                    # 确保所有默认参数都存在
                    for key, value in Config.DEFAULT_PARAMS.items():
                        if key not in config:
                            config[key] = value
                    # 确保雷达型号字段存在
                    if 'radar_model' not in config:
                        config['radar_model'] = Config.DEFAULT_RADAR_MODEL
                    return config
            else:
                # 文件不存在，创建默认配置
                self.save_config(Config.DEFAULT_PARAMS)
                return Config.DEFAULT_PARAMS.copy()
        except Exception as e:
            return Config.DEFAULT_PARAMS.copy()

    def save_config(self, params):
        """保存配置文件"""
        try:
            with open(self.config_file, 'w', encoding='utf-8') as f:
                json.dump(params, f, ensure_ascii=False, indent=2)
            return True
        except Exception as e:
            return False

    def update_param(self, key, value):
        """更新单个参数"""
        try:
            config = self.load_config()
            config[key] = value
            return self.save_config(config)
        except Exception as e:
            return False

    def get_config_file_path(self):
        """获取配置文件路径"""
        return self.config_file


# 自定义消息弹窗
class CustomMessageBox:
    """自定义消息弹窗类"""

    @staticmethod
    def show(parent, title, message, dialog_type="info", icon_path=None):
        """显示消息弹窗"""
        dialog = tk.Toplevel(parent)
        dialog.title(title)
        dialog.geometry("480x260")
        dialog.resizable(False, False)
        dialog.configure(bg=Config.COLORS['bg'])

        # 设置图标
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

        # 居中显示
        dialog.transient(parent)
        dialog.grab_set()
        x = parent.winfo_x() + (parent.winfo_width() - 400) // 2
        y = parent.winfo_y() + (parent.winfo_height() - 220) // 2
        dialog.geometry(f"400x260+{x}+{y}")

        # 弹窗样式配置
        style_config = {
            "info": {"bg": Config.COLORS['accent'], "text": "i", "fg": "#FFFFFF", "border": "#2b7fff"},
            "warning": {"bg": "#F0F88F", "text": "!", "fg": "#000000", "border": "#F0A020"},
            "error": {"bg": "#FFCCCC", "text": "×", "fg": "#000000", "border": "#E04040"}
        }
        style = style_config.get(dialog_type, style_config["info"])

        # 主容器
        main_frame = tk.Frame(dialog, bg=Config.COLORS['bg'], padx=20, pady=20)
        main_frame.pack(fill=tk.BOTH, expand=True)

        # 图标
        icon_canvas = tk.Canvas(main_frame, width=60, height=60, bg=Config.COLORS['bg'], highlightthickness=0)
        icon_canvas.create_oval(3, 3, 57, 57, fill=style["border"], outline="")
        icon_canvas.create_oval(5, 5, 55, 55, fill=style["bg"], outline="")
        icon_canvas.create_text(30, 30, text=style["text"], font=("微软雅黑", 28, "bold"), fill=style["fg"])
        icon_canvas.pack(pady=(10, 15))

        # 消息文本
        msg_label = tk.Label(
            main_frame, text=message, font=("微软雅黑", 10),
            wraplength=350, justify=tk.CENTER, bg=Config.COLORS['bg']
        )
        msg_label.pack(pady=(0, 20))

        # 确认按钮
        ok_btn = tk.Button(
            main_frame, text="确 定", command=dialog.destroy,
            font=("微软雅黑", 10, "bold"), bg=Config.COLORS['accent'],
            fg="white", activebackground=Config.COLORS['accent_dark'],
            activeforeground="white", relief=tk.FLAT, padx=30, pady=5
        )
        ok_btn.pack(pady=(0, 10))

        parent.wait_window(dialog)

    @staticmethod
    def show_info(parent, title, message, icon_path=None):
        CustomMessageBox.show(parent, title, message, "info", icon_path)

    @staticmethod
    def show_warning(parent, title, message, icon_path=None):
        CustomMessageBox.show(parent, title, message, "warning", icon_path)

    @staticmethod
    def show_error(parent, title, message, icon_path=None):
        CustomMessageBox.show(parent, title, message, "error", icon_path)


# 串口通信协议
class RadarProtocol:
    """雷达通信协议类"""
    def __init__(self, serial_port=None):
        self.serial_port = serial_port

    def pack_frame(self, command, data_bytes=None):
        """打包指令帧"""
        frame = struct.pack('<I', Config.FRAME_HEADER)
        frame += struct.pack('BBBB', command, 0x00, 0x01, 0x00)

        if data_bytes is None:
            frame += struct.pack('<I', 0)
        else:
            frame += struct.pack('<I', len(data_bytes))
            frame += data_bytes

        frame += struct.pack('<I', Config.FRAME_TAILER)
        return frame

    def unpack_response(self, response):
        """解析响应帧"""
        if len(response) < 16:
            return None

        header = struct.unpack('<I', response[:4])[0]
        tailer = struct.unpack('<I', response[-4:])[0]
        if header != Config.FRAME_HEADER or tailer != Config.FRAME_TAILER:
            return None

        command = response[4]
        field_bytes = struct.unpack('<I', response[8:12])[0]
        field_data = response[12:12+field_bytes]
        return (command, field_data, field_bytes)

    def find_frame(self, buffer_data, target_cmd=None, timeout=3.0):
        """从缓冲区中查找完整帧"""
        if not self.serial_port:
            return None

        start_time = time.time()
        header_bytes = struct.pack('<I', Config.FRAME_HEADER)
        tailer_bytes = struct.pack('<I', Config.FRAME_TAILER)

        while time.time() - start_time < timeout:
            header_pos = buffer_data.find(header_bytes)
            if header_pos == -1:
                new_data = self.serial_port.read(1024)
                if new_data:
                    buffer_data += new_data
                else:
                    time.sleep(0.01)
                continue

            buffer_data = buffer_data[header_pos:]

            if len(buffer_data) < 16:
                new_data = self.serial_port.read(1024)
                buffer_data += new_data
                continue

            try:
                field_length = struct.unpack('<I', buffer_data[8:12])[0]
                total_length = 16 + field_length

                while len(buffer_data) < total_length:
                    new_data = self.serial_port.read(1024)
                    if not new_data:
                        time.sleep(0.01)
                        if time.time() - start_time > timeout:
                            return None
                    buffer_data += new_data

                if buffer_data[total_length-4:total_length] != tailer_bytes:
                    buffer_data = buffer_data[1:]
                    continue

                complete_frame = buffer_data[:total_length]

                if target_cmd is not None and buffer_data[4] != target_cmd:
                    buffer_data = buffer_data[total_length:]
                    continue

                return complete_frame
            except Exception:
                buffer_data = buffer_data[1:]
                continue

        return None


# 雷达参数解析器
class RadarParameterParser:
    """雷达参数解析器"""

    @staticmethod
    def parse_to_bytes(params):
        """将参数转换为字节数据"""
        # 打包各个字节
        lpf_byte = (params['lpf_gain'] << 4) | (params['lpf_freq'] & 0x0F)
        hpf1_byte = (params['hpf1_gain'] << 4) | (params['hpf1_freq'] & 0x0F)
        hpf2_byte = (params['hpf2_gain'] << 4) | (params['hpf2_freq'] & 0x0F)
        combined_byte = ((params['output_proto'] & 0x0F) << 4) | (params['data_ctype'] & 0x0F)

        data = bytes([
            params['tx_gain'], lpf_byte, hpf1_byte, hpf2_byte,
            params['fft1_shift'], params['fft2_shift'], params['fft_remove_dc'], combined_byte,
            params['sample_delay'], params['filter_delay']
        ])

        data += struct.pack('<H', params['next_chirp_start'])
        data += struct.pack('<H', params['first_chirp_end'])
        data += struct.pack('<H', params['frame_idle_offset'])
        data += bytes([params['power_mode']])
        data += bytes([params['rf_switch']])
        data += bytes([params['static_clutter_filter']])
        data += bytes([params['coherent_integration']])
        data += bytes([params['fixed_freq_point']])

        return data

    @staticmethod
    def parse_from_bytes(radar_data, expected_length):
        """从字节数据解析参数"""
        actual_length = len(radar_data)
        if actual_length != expected_length:
            return None

        params = {
            'tx_gain': radar_data[0] if actual_length >= 1 else 0,
            'lpf_gain': (radar_data[1] >> 4) & 0x0F if actual_length >= 2 else 0,
            'lpf_freq': radar_data[1] & 0x0F if actual_length >= 2 else 0,
            'hpf1_gain': (radar_data[2] >> 4) & 0x0F if actual_length >= 3 else 0,
            'hpf1_freq': radar_data[2] & 0x0F if actual_length >= 3 else 0,
            'hpf2_gain': (radar_data[3] >> 4) & 0x0F if actual_length >= 4 else 0,
            'hpf2_freq': radar_data[3] & 0x0F if actual_length >= 4 else 0,
            'fft1_shift': radar_data[4] if actual_length >= 5 else 7,
            'fft2_shift': radar_data[5] if actual_length >= 6 else 6,
            'fft_remove_dc': radar_data[6] if actual_length >= 7 else 1,
            'output_proto': (radar_data[7] >> 4) & 0x0F if actual_length >= 8 else 0,
            'data_ctype': radar_data[7] & 0x0F if actual_length >= 8 else 0,
            'sample_delay': radar_data[8] if actual_length >= 9 else 1,
            'filter_delay': radar_data[9] if actual_length >= 10 else 130,
            'next_chirp_start': struct.unpack('<H', radar_data[10:12])[0] if actual_length >= 12 else 68,
            'first_chirp_end': struct.unpack('<H', radar_data[12:14])[0] if actual_length >= 14 else 0,
            'frame_idle_offset': struct.unpack('<H', radar_data[14:16])[0] if actual_length >= 16 else 300,
            'power_mode': radar_data[16] if actual_length >= 17 else 0,
            'rf_switch': radar_data[17] if actual_length >= 18 else 1,
            'static_clutter_filter': radar_data[18] if actual_length >= 19 else 0,
            'coherent_integration': radar_data[19] if actual_length >= 20 else 0,
            'fixed_freq_point': radar_data[20] if actual_length >= 21 else 255,
        }
        return params


# UI组件工厂
class UIFactory:
    """UI组件工厂类"""
    def __init__(self, parent):
        self.parent = parent
        self.style = ttk.Style(parent)
        self._init_style()

    def _init_style(self):
        """初始化样式"""
        self.style.theme_use("clam")
        self.style.configure("Custom.TFrame", background=Config.COLORS['bg'])
        self.style.configure("Custom.TLabelframe",
                            font=("微软雅黑", 10, "bold"),
                            foreground=Config.COLORS['accent_dark'],
                            background=Config.COLORS['bg'])
        self.style.configure("Custom.TLabelframe.Label",
                            font=("微软雅黑", 10, "bold"),
                            foreground=Config.COLORS['accent_dark'],
                            background=Config.COLORS['bg'])
        self.style.configure("Custom.TButton",
                            font=("微软雅黑", 11, "bold"),
                            padding=(20, 10),
                            foreground="#FFFFFF",
                            background=Config.COLORS['accent'],
                            borderwidth=0,
                            relief="flat",
                            focuscolor="none")
        self.style.map("Custom.TButton",
                       background=[("active", Config.COLORS['accent_dark']),
                                   ("pressed", Config.COLORS['accent_dark']),
                                   ("disabled", "#B0C0C0")])
        self.style.configure("TLabel",
                            font=("微软雅黑", 9),
                            foreground=Config.COLORS['text'],
                            background=Config.COLORS['bg'])
        self.style.configure("TCombobox",
                             font=("微软雅黑", 9),
                             padding=5,
                             fieldbackground="#FFFFFF",
                             background=Config.COLORS['bg'],
                             foreground=Config.COLORS['text'])

    def create_labeled_combobox(self, parent, label_text, values, row, column, width=20, state="readonly"):
        """创建带标签的下拉框"""
        # 转换标签为中文显示
        label_display = self._get_chinese_label(label_text)
        label = ttk.Label(parent, text=label_display, width=14, anchor=tk.W)
        label.grid(row=row, column=column, padx=5, pady=5, sticky=tk.W)

        var = tk.StringVar()
        combobox = ttk.Combobox(parent, textvariable=var, width=width, state=state)
        combobox['values'] = values
        combobox.grid(row=row, column=column+1, padx=5, pady=5, sticky=tk.W+tk.E)

        # 绑定值变化事件
        combobox.bind('<<ComboboxSelected>>', lambda e, key=label_text: self._on_param_changed(key, var))
        # 也绑定手动输入的变化（对于可输入的combobox）
        var.trace_add('write', lambda *args, key=label_text, v=var: self._on_param_changed(key, v))

        return combobox, var

    def create_labeled_entry(self, parent, label_text, row, column, width=18, default_value="", validation_cmd=None):
        """创建带标签的输入框"""
        # 转换标签为中文显示
        label_display = self._get_chinese_label(label_text)
        label = ttk.Label(parent, text=label_display, width=17, anchor=tk.W)
        label.grid(row=row, column=column, padx=5, pady=5, sticky=tk.W)

        var = tk.StringVar(value=default_value)
        combobox = ttk.Combobox(parent, textvariable=var, width=width, state="normal")
        combobox['values'] = []  # 初始为空列表
        if validation_cmd:
            combobox.config(validate='key', validatecommand=validation_cmd)
        combobox.grid(row=row, column=column+1, padx=5, pady=5, sticky=tk.W+tk.E)

        # 绑定值变化事件
        var.trace_add('write', lambda *args, key=label_text, v=var: self._on_param_changed(key, v))
        combobox.bind('<FocusOut>', lambda e, key=label_text, v=var: self._on_param_changed(key, v))

        return combobox, var

    def _get_chinese_label(self, label_key):
        """获取中文标签文本"""
        labels = {
            'tx_gain': '天线发射增益',
            'lpf_gain': '低通滤波器增益',
            'lpf_freq': '低通滤波器频率',
            'hpf1_gain': '高通滤波器1增益',
            'hpf1_freq': '高通滤波器1频率',
            'hpf2_gain': '高通滤波器2增益',
            'hpf2_freq': '高通滤波器2频率',
            'fft_remove_dc': 'FFT前去直流',
            'fft1_shift': 'FFT1D右移位数',
            'fft2_shift': 'FFT2D右移位数',
            'data_ctype': '采集数据类型',
            'sample_delay': '数据采样延时(12.5ns)',
            'filter_delay': '数据过滤延时(12.5ns)',
            'rf_switch': '雷达射频状态',
            'static_clutter_filter': '静态杂波滤除',
            'coherent_integration': '相干累积帧数',
            'fixed_freq_point': '定频输出频点',
            'power_mode': '功耗控制方式',
            'next_chirp_start': '下个chirp起始偏移',
            'first_chirp_end': '首个chirp结束偏移',
            'frame_idle_offset': '帧空闲时间偏移',
            'output_proto': '输出协议帧格式',
        }
        return labels.get(label_key, label_key)

    def _on_param_changed(self, param_name, var):
        """参数变化时的回调(由主程序设置)"""
        # 这个回调会在外部设置
        if hasattr(self.parent, 'on_param_changed'):
            self.parent.on_param_changed(param_name, var.get())


# 雷达参数面板
class RadarParameterPanel:
    """雷达参数面板类"""
    def __init__(self, parent, on_param_changed_callback=None, on_radar_model_changed_callback=None):
        self.parent = parent
        self.ui_factory = UIFactory(parent)
        self.on_param_changed_callback = on_param_changed_callback
        self.on_radar_model_changed_callback = on_radar_model_changed_callback

        # 参数变量
        self.params_vars = {}
        self.params_comboboxes = []

        # 保存控件引用以便更新选项
        self.combobox_refs = {}

        self._build_ui()

        # 设置参数变化回调
        if on_param_changed_callback:
            parent.on_param_changed = on_param_changed_callback

    def _build_ui(self):
        """构建UI"""
        # 主框架
        self.main_frame = ttk.LabelFrame(self.parent, text="雷达参数", padding=10, style="Custom.TLabelframe")
        self.main_frame.pack(fill=tk.BOTH, expand=True, pady=(0, 8))

        # 左右两列 - 增加中间间距
        left_column = ttk.Frame(self.main_frame, style="Custom.TFrame")
        left_column.pack(side=tk.LEFT, fill=tk.BOTH, expand=True, padx=(0, 30))
        right_column = ttk.Frame(self.main_frame, style="Custom.TFrame")
        right_column.pack(side=tk.RIGHT, fill=tk.BOTH, expand=True, padx=(0, 0))

        # 构建左右列内容
        self._build_left_column(left_column)
        self._build_right_column(right_column)

    def _build_left_column(self, parent):
        """构建左列"""
        row = 0
        # 天线发射增益
        combo, var = self.ui_factory.create_labeled_combobox(
            parent, "tx_gain", [], row, 0
        )
        self.combobox_refs['tx_gain'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['tx_gain'] = var

        row += 1
        # 低通滤波器 - 增益
        gain_combo, gain_var = self.ui_factory.create_labeled_combobox(
            parent, "lpf_gain", [], row, 0, width=15
        )
        self.combobox_refs['lpf_gain'] = gain_combo
        self.params_comboboxes.append(gain_combo)
        self.params_vars['lpf_gain'] = gain_var

        row += 1
        # 低通滤波器 - 频率
        freq_combo, freq_var = self.ui_factory.create_labeled_combobox(
            parent, "lpf_freq", ["1000KHz", "2000KHz"], row, 0, width=15
        )
        self.combobox_refs['lpf_freq'] = freq_combo
        self.params_comboboxes.append(freq_combo)
        self.params_vars['lpf_freq'] = freq_var

        row += 1
        # 高通滤波器1 - 增益
        gain_combo, gain_var = self.ui_factory.create_labeled_combobox(
            parent, "hpf1_gain", ["最大", "最大-1dB", "最大-2dB", "最大-3dB", "最大-4dB", "最大-5dB", "最大-6dB", "最大-7dB"], row, 0, width=15
        )
        self.combobox_refs['hpf1_gain'] = gain_combo
        self.params_comboboxes.append(gain_combo)
        self.params_vars['hpf1_gain'] = gain_var

        row += 1
        # 高通滤波器1 - 频率
        freq_combo, freq_var = self.ui_factory.create_labeled_combobox(
            parent, "hpf1_freq", [], row, 0, width=15
        )
        self.combobox_refs['hpf1_freq'] = freq_combo
        self.params_comboboxes.append(freq_combo)
        self.params_vars['hpf1_freq'] = freq_var

        row += 1
        # 高通滤波器2 - 增益
        gain_combo, gain_var = self.ui_factory.create_labeled_combobox(
            parent, "hpf2_gain", [], row, 0, width=15
        )
        self.combobox_refs['hpf2_gain'] = gain_combo
        self.params_comboboxes.append(gain_combo)
        self.params_vars['hpf2_gain'] = gain_var

        row += 1
        # 高通滤波器2 - 频率
        freq_combo, freq_var = self.ui_factory.create_labeled_combobox(
            parent, "hpf2_freq", [], row, 0, width=15
        )
        self.combobox_refs['hpf2_freq'] = freq_combo
        self.params_comboboxes.append(freq_combo)
        self.params_vars['hpf2_freq'] = freq_var

        row += 1
        # FFT前去直流
        combo, var = self.ui_factory.create_labeled_combobox(
            parent, "fft_remove_dc", ["去除直流", "保留直流"], row, 0
        )
        self.combobox_refs['fft_remove_dc'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['fft_remove_dc'] = var

        row += 1
        # FFT1D右移位数
        combo, var = self.ui_factory.create_labeled_combobox(
            parent, "fft1_shift", [str(i) for i in range(129)], row, 0
        )
        self.combobox_refs['fft1_shift'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['fft1_shift'] = var

        row += 1
        # FFT2D右移位数
        combo, var = self.ui_factory.create_labeled_combobox(
            parent, "fft2_shift", [str(i) for i in range(129)], row, 0
        )
        self.combobox_refs['fft2_shift'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['fft2_shift'] = var

        row += 1
        # 采集数据类型
        combo, var = self.ui_factory.create_labeled_combobox(
            parent, "data_ctype", ParameterMaps.DATA_CTYPE_LIST, row, 0
        )
        self.combobox_refs['data_ctype'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['data_ctype'] = var

    def _build_right_column(self, parent):
        """构建右列"""
        row = 0
        # 采样延时
        combo, var = self.ui_factory.create_labeled_entry(
            parent, "sample_delay", row, 0, default_value="1"
        )
        combo['values'] = [str(i) for i in range(1, 256)]
        self.combobox_refs['sample_delay'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['sample_delay'] = var

        row += 1
        # 过滤延时
        combo, var = self.ui_factory.create_labeled_entry(
            parent, "filter_delay", row, 0, default_value="130"
        )
        combo['values'] = [str(i) for i in range(1, 256)]
        self.combobox_refs['filter_delay'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['filter_delay'] = var

        row += 1
        # 雷达射频开关
        combo, var = self.ui_factory.create_labeled_combobox(
            parent, "rf_switch", ["射频关闭", "射频开启"], row, 0
        )
        self.combobox_refs['rf_switch'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['rf_switch'] = var

        row += 1
        # 静态杂波滤除
        combo, var = self.ui_factory.create_labeled_combobox(
            parent, "static_clutter_filter", ["禁止", "使能"], row, 0
        )
        self.combobox_refs['static_clutter_filter'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['static_clutter_filter'] = var

        row += 1
        # 相干累积帧数
        combo, var = self.ui_factory.create_labeled_combobox(
            parent, "coherent_integration", [str(i) for i in range(9)], row, 0
        )
        self.combobox_refs['coherent_integration'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['coherent_integration'] = var

        row += 1
        # 定频输出频点 - 使用动态映射
        freq_point_map, _ = ParameterMaps.get_freq_point_map()
        combo, var = self.ui_factory.create_labeled_combobox(
            parent, "fixed_freq_point", list(freq_point_map.values()), row, 0
        )
        self.combobox_refs['fixed_freq_point'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['fixed_freq_point'] = var

        row += 1
        # 功耗控制方式
        combo, var = self.ui_factory.create_labeled_combobox(
            parent, "power_mode", ["正常模式", "帧间低功耗", "chirp间低功耗"], row, 0
        )
        self.combobox_refs['power_mode'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['power_mode'] = var

        row += 1
        # 下个chirp起始偏移
        combo, var = self.ui_factory.create_labeled_entry(
            parent, "next_chirp_start", row, 0, default_value="68"
        )
        combo['values'] = ["0", "100", "500", "1000", "5000", "10000", "32768", "65535"]
        self.combobox_refs['next_chirp_start'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['next_chirp_start'] = var

        row += 1
        # 首个chirp结束偏移
        combo, var = self.ui_factory.create_labeled_entry(
            parent, "first_chirp_end", row, 0, default_value="0"
        )
        combo['values'] = ["0", "100", "500", "1000", "5000", "10000", "32768", "65535"]
        self.combobox_refs['first_chirp_end'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['first_chirp_end'] = var

        row += 1
        # 帧空闲偏移
        combo, var = self.ui_factory.create_labeled_entry(
            parent, "frame_idle_offset", row, 0, default_value="300"
        )
        combo['values'] = ["0", "100", "500", "1000", "5000", "10000", "32768", "65535"]
        self.combobox_refs['frame_idle_offset'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['frame_idle_offset'] = var

        row += 1
        # 输出协议格式
        combo, var = self.ui_factory.create_labeled_combobox(
            parent, "output_proto", ["丰海协议", "隔空协议"], row, 0
        )
        self.combobox_refs['output_proto'] = combo
        self.params_comboboxes.append(combo)
        self.params_vars['output_proto'] = var

    def update_for_radar_model(self, model):
        """根据雷达型号更新下拉框选项"""
        # 更新发射增益选项
        tx_map, _ = ParameterMaps.get_tx_gain_map()
        self.combobox_refs['tx_gain']['values'] = list(tx_map.keys())

        # 更新LPF增益选项
        lpf_map, _ = ParameterMaps.get_lpf_gain_map()
        self.combobox_refs['lpf_gain']['values'] = list(lpf_map.keys())

        # 更新HPF1频率选项
        hpf_freq_map, _ = ParameterMaps.get_hpf_freq_map()
        self.combobox_refs['hpf1_freq']['values'] = list(hpf_freq_map.keys())

        # 更新HPF2增益选项
        hpf2_map, _ = ParameterMaps.get_hpf2_gain_map()
        self.combobox_refs['hpf2_gain']['values'] = list(hpf2_map.keys())

        # 更新HPF2频率选项
        self.combobox_refs['hpf2_freq']['values'] = list(hpf_freq_map.keys())

        # 更新定频频点选项
        freq_point_map, _ = ParameterMaps.get_freq_point_map()
        self.combobox_refs['fixed_freq_point']['values'] = list(freq_point_map.values())

        # 保存当前雷达型号
        ParameterMaps.set_model(model)

    def _safe_int_param(self, value, default=0):
        """安全地将参数转换为整数"""
        try:
            return int(value)
        except (ValueError, TypeError):
            return default

    def get_params(self):
        """获取当前UI上的所有参数(数字值)"""
        # 获取当前映射
        tx_map, _ = ParameterMaps.get_tx_gain_map()
        lpf_map, _ = ParameterMaps.get_lpf_gain_map()
        lpf_freq_map, _ = ParameterMaps.get_lpf_freq_map()
        hpf1_gain_map, _ = ParameterMaps.get_hpf1_gain_map()
        hpf_freq_map, _ = ParameterMaps.get_hpf_freq_map()
        hpf2_map, _ = ParameterMaps.get_hpf2_gain_map()
        freq_point_map, _ = ParameterMaps.get_freq_point_map()

        params = {
            'tx_gain': tx_map.get(self.params_vars['tx_gain'].get(), 0),
            'lpf_gain': lpf_map.get(self.params_vars['lpf_gain'].get(), 4),
            'lpf_freq': lpf_freq_map.get(self.params_vars['lpf_freq'].get(), 1),
            'hpf1_gain': hpf1_gain_map.get(self.params_vars['hpf1_gain'].get(), 4),
            'hpf1_freq': hpf_freq_map.get(self.params_vars['hpf1_freq'].get(), 2),
            'hpf2_gain': hpf2_map.get(self.params_vars['hpf2_gain'].get(), 6),
            'hpf2_freq': hpf_freq_map.get(self.params_vars['hpf2_freq'].get(), 2),
            'fft_remove_dc': ParameterMaps.FFT_REMOVE_DC_MAP.get(self.params_vars['fft_remove_dc'].get(), 1),
            'fft1_shift': min(128, max(0, self._safe_int_param(self.params_vars['fft1_shift'].get(), 7))),
            'fft2_shift': min(128, max(0, self._safe_int_param(self.params_vars['fft2_shift'].get(), 6))),
            'data_ctype': ParameterMaps.DATA_CTYPE_LIST.index(self.params_vars['data_ctype'].get()) if self.params_vars['data_ctype'].get() in ParameterMaps.DATA_CTYPE_LIST else 0,
            'output_proto': ParameterMaps.OUTPUT_PROTO_MAP.get(self.params_vars['output_proto'].get(), 0),
            'sample_delay': min(255, max(1, self._safe_int_param(self.params_vars['sample_delay'].get(), 1))),
            'filter_delay': min(255, max(1, self._safe_int_param(self.params_vars['filter_delay'].get(), 130))),
            'rf_switch': ParameterMaps.RF_SWITCH_MAP.get(self.params_vars['rf_switch'].get(), 1),
            'static_clutter_filter': ParameterMaps.STATIC_FILTER_MAP.get(self.params_vars['static_clutter_filter'].get(), 0),
            'coherent_integration': min(8, max(0, self._safe_int_param(self.params_vars['coherent_integration'].get(), 0))),
            'fixed_freq_point': next((k for k, v in freq_point_map.items() if v == self.params_vars['fixed_freq_point'].get()), 255),
            'power_mode': ParameterMaps.POWER_MODE_MAP.get(self.params_vars['power_mode'].get(), 0),
            'next_chirp_start': min(65535, max(0, self._safe_int_param(self.params_vars['next_chirp_start'].get(), 68))),
            'first_chirp_end': min(65535, max(0, self._safe_int_param(self.params_vars['first_chirp_end'].get(), 0))),
            'frame_idle_offset': min(65535, max(0, self._safe_int_param(self.params_vars['frame_idle_offset'].get(), 300))),
        }
        return params

    def set_params(self, params):
        """设置UI参数值"""
        # 获取当前映射的逆向映射
        tx_map, tx_reverse = ParameterMaps.get_tx_gain_map()
        lpf_map, lpf_reverse = ParameterMaps.get_lpf_gain_map()
        lpf_freq_map, lpf_freq_reverse = ParameterMaps.get_lpf_freq_map()
        hpf1_gain_map, hpf1_gain_reverse = ParameterMaps.get_hpf1_gain_map()
        hpf_freq_map, hpf_freq_reverse = ParameterMaps.get_hpf_freq_map()
        hpf2_gain_map, hpf2_gain_reverse = ParameterMaps.get_hpf2_gain_map()
        freq_point_map, freq_point_reverse = ParameterMaps.get_freq_point_map()

        # 天线发射增益
        tx_gain = params.get('tx_gain', 0)
        if tx_gain in tx_reverse:
            self.params_vars['tx_gain'].set(tx_reverse[tx_gain])

        # 低通滤波器
        lpf_gain = params.get('lpf_gain', 4)
        if lpf_gain in lpf_reverse:
            self.params_vars['lpf_gain'].set(lpf_reverse[lpf_gain])
        lpf_freq = params.get('lpf_freq', 1)
        if lpf_freq in lpf_freq_reverse:
            self.params_vars['lpf_freq'].set(lpf_freq_reverse[lpf_freq])

        # 高通滤波器1
        hpf1_gain = params.get('hpf1_gain', 4)
        if hpf1_gain in hpf1_gain_reverse:
            self.params_vars['hpf1_gain'].set(hpf1_gain_reverse[hpf1_gain])
        hpf1_freq = params.get('hpf1_freq', 2)
        if hpf1_freq in hpf_freq_reverse:
            self.params_vars['hpf1_freq'].set(hpf_freq_reverse[hpf1_freq])

        # 高通滤波器2
        hpf2_gain = params.get('hpf2_gain', 6)
        if hpf2_gain in hpf2_gain_reverse:
            self.params_vars['hpf2_gain'].set(hpf2_gain_reverse[hpf2_gain])
        hpf2_freq = params.get('hpf2_freq', 2)
        if hpf2_freq in hpf_freq_reverse:
            self.params_vars['hpf2_freq'].set(hpf_freq_reverse[hpf2_freq])

        # FFT去直流
        fft_remove_dc = params.get('fft_remove_dc', 1)
        if fft_remove_dc in ParameterMaps.FFT_REMOVE_DC_REVERSE:
            self.params_vars['fft_remove_dc'].set(ParameterMaps.FFT_REMOVE_DC_REVERSE[fft_remove_dc])

        # FFT1D右移位数
        fft1_shift = self._safe_int_param(params.get('fft1_shift', 7), 7)
        fft1_shift = min(128, max(0, fft1_shift))
        self.params_vars['fft1_shift'].set(str(fft1_shift))

        # FFT2D右移位数
        fft2_shift = self._safe_int_param(params.get('fft2_shift', 6), 6)
        fft2_shift = min(128, max(0, fft2_shift))
        self.params_vars['fft2_shift'].set(str(fft2_shift))

        # 采集数据类型
        data_ctype = self._safe_int_param(params.get('data_ctype', 0), 0)
        if 0 <= data_ctype < len(ParameterMaps.DATA_CTYPE_LIST):
            self.params_vars['data_ctype'].set(ParameterMaps.DATA_CTYPE_LIST[data_ctype])

        # 输出协议
        output_proto = params.get('output_proto', 0)
        if output_proto in ParameterMaps.OUTPUT_PROTO_REVERSE:
            self.params_vars['output_proto'].set(ParameterMaps.OUTPUT_PROTO_REVERSE[output_proto])

        # 采样延时
        sample_delay = self._safe_int_param(params.get('sample_delay', 1), 1)
        sample_delay = min(255, max(1, sample_delay))
        self.params_vars['sample_delay'].set(str(sample_delay))

        # 过滤延时
        filter_delay = self._safe_int_param(params.get('filter_delay', 130), 130)
        filter_delay = min(255, max(1, filter_delay))
        self.params_vars['filter_delay'].set(str(filter_delay))

        # 雷达射频状态
        rf_switch = params.get('rf_switch', 1)
        if rf_switch in ParameterMaps.RF_SWITCH_REVERSE:
            self.params_vars['rf_switch'].set(ParameterMaps.RF_SWITCH_REVERSE[rf_switch])

        # 静态杂波滤除
        static_filter = params.get('static_clutter_filter', 0)
        if static_filter in ParameterMaps.STATIC_FILTER_REVERSE:
            self.params_vars['static_clutter_filter'].set(ParameterMaps.STATIC_FILTER_REVERSE[static_filter])

        # 相干累积帧数
        ci = self._safe_int_param(params.get('coherent_integration', 0), 0)
        ci = min(8, max(0, ci))
        self.params_vars['coherent_integration'].set(str(ci))

        # 定频输出
        freq_point = self._safe_int_param(params.get('fixed_freq_point', 255), 255)
        if freq_point in freq_point_map:
            self.params_vars['fixed_freq_point'].set(freq_point_map[freq_point])

        # 功耗控制
        power_mode = params.get('power_mode', 0)
        if power_mode in ParameterMaps.POWER_MODE_REVERSE:
            self.params_vars['power_mode'].set(ParameterMaps.POWER_MODE_REVERSE[power_mode])

        # 下个chirp起始偏移
        next_start = self._safe_int_param(params.get('next_chirp_start', 68), 68)
        next_start = min(65535, max(0, next_start))
        self.params_vars['next_chirp_start'].set(str(next_start))

        # 首个chirp结束偏移
        first_end = self._safe_int_param(params.get('first_chirp_end', 0), 0)
        first_end = min(65535, max(0, first_end))
        self.params_vars['first_chirp_end'].set(str(first_end))

        # 帧空闲偏移
        frame_offset = self._safe_int_param(params.get('frame_idle_offset', 300), 300)
        frame_offset = min(65535, max(0, frame_offset))
        self.params_vars['frame_idle_offset'].set(str(frame_offset))

    def set_state(self, state):
        """设置所有参数控件的状态"""
        for combobox in self.params_comboboxes:
            if isinstance(combobox, ttk.Combobox):
                combobox.config(state=state)


# 串口配置面板
class SerialConfigPanel:
    """串口配置面板类"""
    def __init__(self, parent):
        self.parent = parent
        self.ui_factory = UIFactory(parent)

        self.is_open = False
        self.serial_port = None

        self.port_var = tk.StringVar()
        self.baud_var = tk.StringVar(value="3250000")

        self._build_ui()

    def _build_ui(self):
        """构建UI"""
        self.frame = ttk.LabelFrame(self.parent, text="串口参数", padding=5, style="Custom.TLabelframe")
        self.frame.pack(fill=tk.X, pady=(0, 8))

        # 串口号
        ttk.Label(self.frame, text="串口号:").grid(row=0, column=0, padx=(5, 3), pady=3, sticky=tk.W)
        self.port_combo = ttk.Combobox(self.frame, textvariable=self.port_var, width=15, state="readonly")
        self.port_combo.grid(row=0, column=1, padx=(0, 8), pady=3, sticky=tk.W+tk.E)

        # 刷新按钮
        self.refresh_btn = ttk.Button(self.frame, text="刷新串口", command=self.refresh_ports, width=8)
        self.refresh_btn.grid(row=0, column=2, padx=(0, 10), pady=3, sticky=tk.W)

        # 波特率
        ttk.Label(self.frame, text="波特率:").grid(row=0, column=3, padx=(0, 3), pady=3, sticky=tk.W)
        self.baud_combo = ttk.Combobox(self.frame, textvariable=self.baud_var, width=15, state="readonly")
        self.baud_combo['values'] = Config.BAUD_LIST
        self.baud_combo.grid(row=0, column=4, padx=(0, 10), pady=3, sticky=tk.W+tk.E)

        # 开关按钮
        self.toggle_btn = ttk.Button(self.frame, text="打开串口", command=self.toggle_serial, width=8)
        self.toggle_btn.grid(row=0, column=5, padx=(0, 5), pady=3, sticky=tk.E)

        # 配置列权重
        self.frame.columnconfigure(1, weight=1)
        self.frame.columnconfigure(4, weight=1)

        self.refresh_ports()

    def get_serial_ports(self):
        """获取可用串口列表"""
        ports = serial.tools.list_ports.comports()
        port_list = [port.device for port in ports]

        def extract_com_number(port):
            match = re.search(r'COM(\d+)', port, re.IGNORECASE)
            return int(match.group(1)) if match else 999

        port_list.sort(key=extract_com_number)
        return port_list

    def refresh_ports(self):
        """刷新串口列表"""
        ports = self.get_serial_ports()
        self.port_combo['values'] = ports
        if ports and self.port_var.get() not in ports:
            self.port_var.set(ports[0])
        elif not ports:
            self.port_var.set("")
        return ports

    def toggle_serial(self):
        """打开/关闭串口"""
        if not self.is_open:
            try:
                port = self.port_var.get()
                if not port:
                    return False
                baud = int(self.baud_var.get())
                self.serial_port = serial.Serial(
                    port=port, baudrate=baud, timeout=0.5,
                    bytesize=8, parity='N', stopbits=1
                )
                self.is_open = True
                self.toggle_btn.config(text="关闭串口")
                return True
            except Exception as e:
                CustomMessageBox.show_error(self.parent, "错误", f"打开串口失败: {str(e)}")
                return False
        else:
            if self.serial_port:
                self.serial_port.close()
                self.serial_port = None
            self.is_open = False
            self.toggle_btn.config(text="打开串口")
            return True

    def get_serial(self):
        """获取串口对象"""
        return self.serial_port if self.is_open else None

    def is_serial_open(self):
        """检查串口是否打开"""
        return self.is_open


# 按钮面板
class ButtonPanel:
    """按钮面板类"""
    def __init__(self, parent, on_query, on_set, on_radar_model_changed):
        self.parent = parent
        self.on_query = on_query
        self.on_set = on_set
        self.on_radar_model_changed = on_radar_model_changed

        self.radar_model_var = tk.StringVar(value=Config.DEFAULT_RADAR_MODEL)

        self._build_ui()

    def _build_ui(self):
        """构建UI"""
        self.frame = ttk.Frame(self.parent, style="Custom.TFrame")
        self.frame.pack(fill=tk.X, pady=(0, 5))

        # 三个控件平分宽度
        self.frame.columnconfigure(0, weight=1)
        self.frame.columnconfigure(1, weight=1)
        self.frame.columnconfigure(2, weight=1)

        # 雷达型号选择
        radar_frame = ttk.Frame(self.frame, style="Custom.TFrame")
        radar_frame.grid(row=0, column=0, pady=5, padx=5, sticky="ew")

        ttk.Label(radar_frame, text="雷达型号:").pack(side=tk.LEFT, padx=(0, 5))
        self.radar_combo = ttk.Combobox(
            radar_frame, textvariable=self.radar_model_var, 
            values=Config.RADAR_MODELS, state="readonly", width=12
        )
        self.radar_combo.pack(side=tk.LEFT)
        self.radar_combo.bind('<<ComboboxSelected>>', self._on_radar_model_changed)

        # 查询按钮
        self.query_btn = ttk.Button(
            self.frame, text="查询雷达参数", command=self.on_query,
            style="Custom.TButton", width=12
        )
        self.query_btn.grid(row=0, column=1, pady=5, padx=5)

        # 设置按钮
        self.set_btn = ttk.Button(
            self.frame, text="设置雷达参数", command=self.on_set,
            style="Custom.TButton", width=12
        )
        self.set_btn.grid(row=0, column=2, pady=5, padx=5)

    def _on_radar_model_changed(self, event=None):
        """雷达型号改变时的回调"""
        if self.on_radar_model_changed:
            self.on_radar_model_changed(self.radar_model_var.get())

    def get_radar_model(self):
        """获取当前选择的雷达型号"""
        return self.radar_model_var.get()

    def set_radar_model(self, model):
        """设置雷达型号"""
        if model in Config.RADAR_MODELS:
            self.radar_model_var.set(model)
            if self.on_radar_model_changed:
                self.on_radar_model_changed(model)

    def set_state(self, enabled):
        """设置按钮状态"""
        state = tk.NORMAL if enabled else tk.DISABLED
        self.query_btn.config(state=state)
        self.set_btn.config(state=state)
        self.radar_combo.config(state="readonly" if enabled else "disabled")


# 主应用程序
class RadarGainTool:
    """主应用程序类"""
    def __init__(self, root):
        self.root = root

        self._setup_window()

        # 初始化配置文件管理器
        self.config_manager = ConfigManager()

        self._init_components()

        # 从配置文件加载参数到界面
        self._load_params_from_config()

        # 初始化时禁用参数控件
        self._set_params_state(False)

    def _setup_window(self):
        """设置窗口"""
        self.root.title(Config.TITLE)
        self.root.geometry(f"{Config.WINDOW_WIDTH}x{Config.WINDOW_HEIGHT}")
        self.root.resizable(False, False)
        self.root.configure(bg=Config.COLORS['bg'])

        self.root.protocol("WM_DELETE_WINDOW", self._on_window_close)

        # 设置图标
        self.icon_path = self._get_icon_path()
        if self.icon_path:
            try:
                self.root.iconbitmap(self.icon_path)
            except:
                pass

    def _get_icon_path(self):
        """获取图标文件路径"""
        icon_name = "infohand.ico"
        if os.path.exists(icon_name):
            return os.path.abspath(icon_name)
        try:
            script_dir = os.path.dirname(os.path.abspath(__file__))
            icon_path = os.path.join(script_dir, icon_name)
            if os.path.exists(icon_path):
                return icon_path
        except:
            pass
        return None

    def _init_components(self):
        """初始化组件"""
        # 主框架
        main_frame = ttk.Frame(self.root, padding=10, style="Custom.TFrame")
        main_frame.pack(fill=tk.BOTH, expand=True)

        # 串口配置面板
        self.serial_panel = SerialConfigPanel(main_frame)

        # 雷达参数面板
        self.param_panel = RadarParameterPanel(main_frame, self._on_param_changed, self._on_radar_model_changed)

        # 按钮面板
        self.button_panel = ButtonPanel(main_frame, self._query_params, self._set_params, self._on_radar_model_changed)

    def _load_params_from_config(self):
        """从配置文件加载参数到界面"""
        try:
            config_params = self.config_manager.load_config()
            # 加载雷达参数
            radar_params = {k: v for k, v in config_params.items() 
                          if k not in ['serial_port', 'serial_baud', 'radar_model']}
            self.param_panel.set_params(radar_params)

            # 加载雷达型号
            radar_model = config_params.get('radar_model', Config.DEFAULT_RADAR_MODEL)
            self.button_panel.set_radar_model(radar_model)

            # 根据雷达型号更新UI选项
            self.param_panel.update_for_radar_model(radar_model)
        except Exception as e:
            # 使用默认参数
            self.param_panel.set_params(Config.DEFAULT_PARAMS)
            self.param_panel.update_for_radar_model(Config.DEFAULT_RADAR_MODEL)

    def _save_params_to_config(self, params, radar_model=None):
        """保存参数到配置文件"""
        try:
            # 加载现有配置
            current_config = self.config_manager.load_config()
            # 更新雷达参数
            for key, value in params.items():
                current_config[key] = value
            # 更新雷达型号
            if radar_model is not None:
                current_config['radar_model'] = radar_model
            # 保存
            self.config_manager.save_config(current_config)
            return True
        except Exception as e:
            return False

    def _on_param_changed(self, param_name, param_value):
        """参数变化时的回调函数"""
        # 获取当前所有参数
        current_params = self.param_panel.get_params()
        # 保存到配置文件
        self._save_params_to_config(current_params)

    def _on_radar_model_changed(self, radar_model):
        """雷达型号变化时的回调函数"""
        # 更新映射表
        ParameterMaps.set_model(radar_model)
        # 更新UI下拉框选项
        self.param_panel.update_for_radar_model(radar_model)
        # 获取当前参数并重新应用（确保显示正确的选项值）
        current_params = self.param_panel.get_params()
        # 重新设置参数以更新显示
        self.param_panel.set_params(current_params)
        # 保存雷达型号到配置文件
        self._save_params_to_config(current_params, radar_model)

    def _set_params_state(self, enabled):
        """设置参数控件状态"""
        state = tk.NORMAL if enabled else tk.DISABLED
        self.param_panel.set_state(state)
        self.button_panel.set_state(enabled)

    def _on_serial_toggle(self):
        """串口开关事件"""
        if self.serial_panel.toggle_serial():
            self._set_params_state(self.serial_panel.is_serial_open())
            if self.serial_panel.is_serial_open():
                CustomMessageBox.show_info(
                    self.root, "成功",
                    f"串口 {self.serial_panel.port_var.get()} 已打开",
                    self.icon_path
                )
            else:
                CustomMessageBox.show_info(self.root, "提示", "串口已关闭", self.icon_path)

    def _query_params(self):
        """查询雷达参数"""
        serial = self.serial_panel.get_serial()
        if not serial:
            CustomMessageBox.show_warning(self.root, "警告", "请先打开串口", self.icon_path)
            return

        try:
            serial.reset_input_buffer()
            protocol = RadarProtocol(serial)
            frame = protocol.pack_frame(Config.CMD_QUERY)
            serial.write(frame)

            response = protocol.find_frame(b'', target_cmd=Config.CMD_QUERY, timeout=3.0)
            if not response:
                CustomMessageBox.show_warning(self.root, "警告", "未收到响应", self.icon_path)
                return

            unpacked = protocol.unpack_response(response)
            if not unpacked:
                CustomMessageBox.show_error(self.root, "错误", "响应帧格式错误", self.icon_path)
                return

            comm_cmd, field_data, field_bytes = unpacked
            params = RadarParameterParser.parse_from_bytes(field_data, field_bytes)

            if not params:
                CustomMessageBox.show_error(self.root, "错误", "参数解析失败", self.icon_path)
                return

            # 更新界面参数为查询到的参数
            self.param_panel.set_params(params)

            # 保存查询到的参数到配置文件
            self._save_params_to_config(params, self.button_panel.get_radar_model())

            CustomMessageBox.show_info(
                self.root, "成功",
                f"参数查询成功\n数据长度: {field_bytes} 字节\n已保存到配置文件",
                self.icon_path
            )

            serial.reset_input_buffer()
        except Exception as e:
            CustomMessageBox.show_error(self.root, "错误", f"查询失败: {str(e)}", self.icon_path)

    def _set_params(self):
        """设置雷达参数"""
        serial = self.serial_panel.get_serial()
        if not serial:
            CustomMessageBox.show_warning(self.root, "警告", "请先打开串口", self.icon_path)
            return

        try:
            # 获取并验证参数
            params_dict = self.param_panel.get_params()
            param_bytes = RadarParameterParser.parse_to_bytes(params_dict)

            serial.reset_input_buffer()
            protocol = RadarProtocol(serial)
            frame = protocol.pack_frame(Config.CMD_SET, param_bytes)
            serial.write(frame)

            response = protocol.find_frame(b'', target_cmd=Config.CMD_SET, timeout=3.0)

            if not response:
                CustomMessageBox.show_warning(self.root, "警告", "未收到响应", self.icon_path)
                return

            unpacked = protocol.unpack_response(response)
            if not unpacked:
                CustomMessageBox.show_error(self.root, "错误", "响应帧格式错误", self.icon_path)
                return

            comm_cmd, field_data, field_bytes = unpacked

            if len(field_data) == 0:
                CustomMessageBox.show_warning(self.root, "警告", "响应数据为空", self.icon_path)
                return

            result_code = field_data[0]
            if result_code == 0x00:
                CustomMessageBox.show_info(
                    self.root, "成功",
                    f"参数设置成功\n发送数据长度: {len(param_bytes)} 字节",
                    self.icon_path
                )
            else:
                CustomMessageBox.show_error(
                    self.root, "错误",
                    f"参数设置失败，错误码: 0x{result_code:02X}",
                    self.icon_path
                )

            serial.reset_input_buffer()
        except Exception as e:
            CustomMessageBox.show_error(self.root, "错误", f"设置失败: {str(e)}", self.icon_path)

    def _on_window_close(self):
        """窗口关闭事件"""
        # 保存当前参数到配置文件
        current_params = self.param_panel.get_params()
        self._save_params_to_config(current_params, self.button_panel.get_radar_model())

        # 关闭串口
        if self.serial_panel.is_serial_open() and self.serial_panel.serial_port:
            try:
                self.serial_panel.serial_port.close()
            except:
                pass
        self.root.destroy()


# 主程序入口
if __name__ == "__main__":
    root = tk.Tk()
    app = RadarGainTool(root)

    # 设置串口开关事件(需要在创建面板后设置)
    app.serial_panel.toggle_btn.config(command=app._on_serial_toggle)
    root.mainloop()
