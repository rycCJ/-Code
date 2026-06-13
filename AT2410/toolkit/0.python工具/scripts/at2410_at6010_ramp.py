import os
import sys
import math
import json
import shutil
import traceback
import tkinter as tk
from enum import Enum
import datetime as dt
from datetime import datetime
from dataclasses import dataclass, field
from tkinter import ttk, filedialog, messagebox
from PIL import Image, ImageDraw, ImageFont, ImageTk
from typing import Dict, List, Any, Optional, Tuple, Callable


# 窗口大小
GUI_WIDTH=1100
GUI_HEIGHT=750

# 版本信息
AUTHOR = "卢家乐"
VERSION = "v1.1.4"
VERSION_TIMESTAMP = "2026-06-11 18:00:00"


# 雷达模型常量
class RadarModel(Enum):
    AT2410 = "AT2410"
    AT6010 = "AT6010"


# 常量定义
class ConfigConstants:
    """配置常量类"""

    # 雷达模型选项
    RADAR_MODEL_DISPLAY = ["AT2410", "AT6010"]

    # 雷达模型对应的配置
    RADAR_MODEL_CONFIG = {
        "AT2410": {
            "start_freq_min": 23000,
            "start_freq_max": 27000,
            "sys_clk_mhz": 104,
            "light_speed": 299792458,
            "center_freq_ghz": 24,
            "adc_rate_map": {
                "5.2MHz": 5200000,
                "10.4MHz": 10400000
            },
            "adc_rate_macro_map": {
                "5.2MHz": "RADAR_ADC_RATE_5P2M",
                "10.4MHz": "RADAR_ADC_RATE_10P4M"
            },
            "adc_rate_display": ["5.2MHz", "10.4MHz"],
            "sys_clk_display": ["52", "104"],
            "sys_clk_values": {"52": 52, "104": 104},
            # AT2410 TX增益映射
            "tx_gain_display": ["max", "max-3dB", "max-6dB", "max-9dB"],
            "tx_gain_map": {
                "max": "TX_GAIN_MAX",
                "max-3dB": "TX_GAIN_MAX_MINUS_3dB",
                "max-6dB": "TX_GAIN_MAX_MINUS_6dB",
                "max-9dB": "TX_GAIN_MAX_MINUS_9dB"
            },
            # AT2410 截止频率选项(包含20KHz)
            "corner_freq_display": ["43.75KHz", "87.5KHz", "175KHz", "350KHz", "700KHz", "20KHz"],
            # AT2410 LPF增益选项(0-21dB，步长3dB)
            "lpf_gain_display": [f"{i}dB" for i in range(0, 24, 3)]
        },
        "AT6010": {
            "start_freq_min": 59000,
            "start_freq_max": 64000,
            "sys_clk_mhz": 80,
            "light_speed": 299792458,
            "center_freq_ghz": 60,
            "adc_rate_map": {
                "5MHz": 5000000,
                "10MHz": 10000000
            },
            "adc_rate_macro_map": {
                "5MHz": "RADAR_ADC_RATE_5M",
                "10MHz": "RADAR_ADC_RATE_10M"
            },
            "adc_rate_display": ["5MHz", "10MHz"],
            "sys_clk_display": ["80", "160"],
            "sys_clk_values": {"80": 80, "160": 160},
            # AT6010 TX增益映射(max-1.5dB)
            "tx_gain_display": ["max", "max-1.5dB", "max-3dB", "max-6dB"],
            "tx_gain_map": {
                "max": "TX_GAIN_MAX",
                "max-1.5dB": "TX_GAIN_MAX_MINUS_1P5dB",
                "max-3dB": "TX_GAIN_MAX_MINUS_3dB",
                "max-6dB": "TX_GAIN_MAX_MINUS_6dB"
            },
            # AT6010 截止频率选项(不含20KHz)
            "corner_freq_display": ["43.75KHz", "87.5KHz", "175KHz", "350KHz", "700KHz"],
            # AT6010 LPF增益选项(0-12dB，步长3dB)
            "lpf_gain_display": [f"{i}dB" for i in range(0, 15, 3)]
        }
    }

    # 全局TX增益映射
    TX_GAIN_DISPLAY = ["max", "max-3dB", "max-6dB", "max-9dB"]
    TX_GAIN_MAP = {
        "max": "TX_GAIN_MAX",
        "max-3dB": "TX_GAIN_MAX_MINUS_3dB",
        "max-6dB": "TX_GAIN_MAX_MINUS_6dB",
        "max-9dB": "TX_GAIN_MAX_MINUS_9dB"
    }

    # RX天线数量映射
    RX_NUM_DISPLAY = ["1", "2"]
    RX_NUM_MAP = {"1": "RADAR_RX_NUM_1", "2": "RADAR_RX_NUM_2"}

    # ADC采样率映射(根据雷达模型动态调整，在运行时更新)
    ADC_RATE_DISPLAY = ["5.2MHz", "10.4MHz"]
    ADC_RATE_MAP = {
        "5.2MHz": "RADAR_ADC_RATE_5P2M",
        "10.4MHz": "RADAR_ADC_RATE_10P4M"
    }

    # HPF1增益映射
    HPF1_GAIN_DISPLAY = ["max"] + [f"max-{i}dB" for i in range(1, 8)]
    HPF1_GAIN_MAP = {
        "max": "HPF1_GAIN_MAX",
        **{f"max-{i}dB": f"HPF1_GAIN_MAX_MINUS_{i}dB" for i in range(1, 8)}
    }

    # HPF2增益映射
    HPF2_GAIN_DISPLAY = [f"{i}dB" for i in range(0, 24, 3)]
    HPF2_GAIN_MAP = {f"{i}dB": f"HPF2_GAIN_{i}dB" for i in range(0, 24, 3)}

    # 截止频率映射(HPF1和HPF2共用)
    CORNER_FREQ_MAP = {
        "43.75KHz": "HPF_CORNER_FREQ_43_75kHz",
        "87.5KHz": "HPF_CORNER_FREQ_87_5kHz",
        "175KHz": "HPF_CORNER_FREQ_175kHz",
        "350KHz": "HPF_CORNER_FREQ_350kHz",
        "700KHz": "HPF_CORNER_FREQ_700kHz",
        "20KHz": "HPF_CORNER_FREQ_20kHz"
    }

    # LPF增益映射
    LPF_GAIN_MAP = {f"{i}dB": f"LPF_GAIN_{i}dB" for i in range(0, 24, 3)}

    # LPF截止频率映射
    LPF_CORNER_FREQ_DISPLAY = ["1MHz", "2MHz"]
    LPF_CORNER_FREQ_MAP = {
        "1MHz": "LPF_CORNER_FREQ_1MHz",
        "2MHz": "LPF_CORNER_FREQ_2MHz"
    }

    # 光速选项
    LIGHT_SPEED_DISPLAY = ["299792458", "300000000"]
    LIGHT_SPEED_VALUES = {k: int(k) for k in LIGHT_SPEED_DISPLAY}

    # 系统主频选项(根据雷达模型动态调整，在运行时更新)
    SYS_CLK_DISPLAY = ["52", "104"]
    SYS_CLK_VALUES = {"52": 52, "104": 104}

    # 功耗控制方式
    POWER_MODE_DISPLAY = ["正常模式", "帧间低功耗", "chirp间低功耗"]
    POWER_MODE_MAP = {"正常模式": 0, "帧间低功耗": 1, "chirp间低功耗": 2}

    # FFT去直流选项
    REMOVE_DC_DISPLAY = ["保留直流", "去除直流"]
    REMOVE_DC_MAP = {"保留直流": 0, "去除直流": 1}

    # 扫频带宽选择选项
    BANDWIDTH_SELECT_DISPLAY = ["计算带宽", "有效带宽"]
    BANDWIDTH_SELECT_MAP = {"计算带宽": "CALC", "有效带宽": "REAL"}

    # 数值范围
    DELAY_OPTIONS = list(range(1, 256))
    FFT_SHIFT_OPTIONS = list(range(0, 11))
    CHIRP_NUM_OPTIONS = [4, 8, 16, 32, 64, 128, 256, 512, 1024]
    CHIRP_SIZE_OPTIONS = [4, 8, 16, 32, 64, 128, 256, 512, 1024]
    SUBFRAME_REPEAT_OPTIONS = list(range(1, 1025))
    SUBFRAME_NUM_OPTIONS = list(range(1, 9))   # 子帧数量范围1-8
    SUBFRAME_ID_OPTIONS = list(range(0, 8))    # 子帧号范围0-7
    TX_CONFIG_NUM_OPTIONS = list(range(1, 9))  # 发射配置数量范围1-8
    CHANNEL_ID_OPTIONS = list(range(1, 1025))  # 信道编号范围1-1024

    # 起始频率范围(根据雷达模型动态调整)
    START_FREQ_MIN = 23000
    START_FREQ_MAX = 27000

    # 每个chirp的默认配置
    DEFAULT_CHIRP_CONFIG = {
        "start_freq": 24000,
        "chirp_num": 64,
        "rise_step_time": 1,
        "rise_step_freq": 238,
        "rise_step_num": 1050,
        "gap_time": 36060
    }

    # 发射配置默认值
    DEFAULT_TX_CONFIG = {
        "tx_config_num": 1,
        "current_tx_id": 0,
        "channel_id": 1,
        "phase_modulation": 2,   # TX_BPM_PHASE_0_DEGREE
        "phase_calibration": 0   # TX_PHASE_START_0_DEGREE
    }

    # 相位调制选项
    PHASE_MODULATION_DISPLAY = ["随机模式", "非随机模式", "0度模式", "停止模式"]
    PHASE_MODULATION_MAP = {
        "随机模式": "TX_BPM_PHASE_SHIFTER_RANDOM",
        "非随机模式": "TX_BPM_PHASE_SHIFTER_NOT_RANDOM",
        "0度模式": "TX_BPM_PHASE_0_DEGREE",
        "停止模式": "TX_BPM_STOP"
    }

    # 相位校准选项
    PHASE_CALIBRATION_DISPLAY = ["0度开始", "180度开始"]
    PHASE_CALIBRATION_MAP = {
        "0度开始": "TX_PHASE_START_0_DEGREE",
        "180度开始": "TX_PHASE_START_180_DEGREE"
    }

    # 默认值
    DEFAULTS = {
        "radar_model": "AT2410",
        "tx_gain": "max-3dB",
        "rx_num": "2",
        "adc_rate": "10.4MHz",
        "hpf1_gain": "max-3dB",
        "hpf1_corner": "87.5KHz",
        "hpf2_gain": "12dB",
        "hpf2_corner": "87.5KHz",
        "lpf_gain": "12dB",
        "lpf_corner": "2MHz",
        "power_mode": "正常模式",
        "chirp_start_offset": 68,
        "chirp_end_offset": 0,
        "frame_gap_offset": 300,
        "chirp_size": 128,
        "sample_delay": 3,
        "filter_delay": 35,
        "frame_interval": 21500,
        "repeat_times": 65536,
        "range_bins": 20,
        "subframe_repeat_times": 1,
        "subframe_delay_us": 100,
        "subframe_num": 1,
        "current_subframe_id": 0,
        "fft1d_shift_bits": 7,
        "fft2d_shift_bits": 6,
        "remove_dc": "保留直流",
        "light_speed": "299792458",
        "sys_clk": "104",
        "auto_update_gap_time": True,
        "bandwidth_select": "有效带宽"
    }


# 单个Chirp配置数据模型
@dataclass
class ChirpConfig:
    """单个Chirp配置数据模型"""
    start_freq: int = ConfigConstants.DEFAULT_CHIRP_CONFIG["start_freq"]
    chirp_num: int = ConfigConstants.DEFAULT_CHIRP_CONFIG["chirp_num"]
    rise_step_time: int = ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_time"]
    rise_step_freq: int = ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_freq"]
    rise_step_num: int = ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_num"]
    gap_time: int = ConfigConstants.DEFAULT_CHIRP_CONFIG["gap_time"]


# 单个发射配置数据模型
@dataclass
class TxConfig:
    """单个发射配置数据模型"""
    channel_id: int = ConfigConstants.DEFAULT_TX_CONFIG["channel_id"]
    phase_modulation: str = ConfigConstants.PHASE_MODULATION_DISPLAY[2]    # 0度模式
    phase_calibration: str = ConfigConstants.PHASE_CALIBRATION_DISPLAY[0]  # 0度开始


# 雷达参数数据模型
@dataclass
class RadarParameters:
    """雷达参数数据模型"""
    # 基本配置
    radar_model: str = ConfigConstants.DEFAULTS["radar_model"]
    tx_gain: str = ConfigConstants.DEFAULTS["tx_gain"]
    rx_num: str = ConfigConstants.DEFAULTS["rx_num"]
    adc_rate: str = ConfigConstants.DEFAULTS["adc_rate"]

    # 滤波配置
    hpf1_gain: str = ConfigConstants.DEFAULTS["hpf1_gain"]
    hpf1_corner: str = ConfigConstants.DEFAULTS["hpf1_corner"]
    hpf2_gain: str = ConfigConstants.DEFAULTS["hpf2_gain"]
    hpf2_corner: str = ConfigConstants.DEFAULTS["hpf2_corner"]
    lpf_gain: str = ConfigConstants.DEFAULTS["lpf_gain"]
    lpf_corner: str = ConfigConstants.DEFAULTS["lpf_corner"]

    # 功耗控制
    power_mode: str = ConfigConstants.DEFAULTS["power_mode"]
    chirp_start_offset: int = ConfigConstants.DEFAULTS["chirp_start_offset"]
    chirp_end_offset: int = ConfigConstants.DEFAULTS["chirp_end_offset"]
    frame_gap_offset: int = ConfigConstants.DEFAULTS["frame_gap_offset"]

    # 采样配置
    chirp_size: int = ConfigConstants.DEFAULTS["chirp_size"]
    sample_delay: int = ConfigConstants.DEFAULTS["sample_delay"]
    filter_delay: int = ConfigConstants.DEFAULTS["filter_delay"]
    frame_interval: int = ConfigConstants.DEFAULTS["frame_interval"]
    repeat_times: int = ConfigConstants.DEFAULTS["repeat_times"]
    range_bins: int = ConfigConstants.DEFAULTS["range_bins"]
    subframe_num: int = ConfigConstants.DEFAULTS["subframe_num"]
    current_subframe_id: int = ConfigConstants.DEFAULTS["current_subframe_id"]

    # 子帧重复配置
    subframe_repeat_times: int = ConfigConstants.DEFAULTS["subframe_repeat_times"]
    subframe_delay_us: int = ConfigConstants.DEFAULTS["subframe_delay_us"]

    # 8个Chirp配置数组
    chirp_configs: List[ChirpConfig] = field(default_factory=lambda: [ChirpConfig() for _ in range(8)])

    # 发射配置
    tx_config_num: int = ConfigConstants.DEFAULT_TX_CONFIG["tx_config_num"]
    current_tx_id: int = ConfigConstants.DEFAULT_TX_CONFIG["current_tx_id"]
    tx_configs: List[TxConfig] = field(default_factory=lambda: [TxConfig() for _ in range(8)])

    # FFT配置
    fft1d_shift_bits: int = ConfigConstants.DEFAULTS["fft1d_shift_bits"]
    fft2d_shift_bits: int = ConfigConstants.DEFAULTS["fft2d_shift_bits"]
    remove_dc: str = ConfigConstants.DEFAULTS["remove_dc"]

    # 其他
    light_speed: str = ConfigConstants.DEFAULTS["light_speed"]
    sys_clk: str = ConfigConstants.DEFAULTS["sys_clk"]
    auto_update_gap_time: bool = ConfigConstants.DEFAULTS["auto_update_gap_time"]
    bandwidth_select: str = ConfigConstants.DEFAULTS["bandwidth_select"]

    def get_current_chirp_config(self) -> ChirpConfig:
        """获取当前子帧对应的Chirp配置"""
        return self.chirp_configs[self.current_subframe_id]

    def set_current_chirp_config(self, config: ChirpConfig):
        """设置当前子帧对应的Chirp配置"""
        self.chirp_configs[self.current_subframe_id] = config

    def get_current_tx_config(self) -> TxConfig:
        """获取当前选中的发射配置"""
        return self.tx_configs[self.current_tx_id]


# 计算值
@dataclass
class CalculatedValues:
    """计算值数据模型"""
    light_speed: str = "299792458"
    sweep_bandwidth: str = "0"
    stop_frequency: str = "24250"
    effective_stop_frequency: str = "24250"
    effective_bandwidth: str = "0"
    distance_resolution: str = "0.000"
    effective_distance_resolution: str = "0.000"
    sample_time: str = "0.000"
    rise_time: str = "0.000"
    chirp_period: str = "0.000"
    frame_period: str = "0.000"
    min_velocity: str = "0.000"
    max_velocity: str = "0.000"
    max_range: str = "0.000"
    fft_distance_resolution: str = "0.000"
    fft_effective_distance_resolution: str = "0.000"
    fft_operations: str = "0"
    fft_time: str = "0.000"
    fft1d_time: str = "0.000"
    sys_clk: str = "104"
    chirp_gap_time: str = "0.000"
    max_detection_range: str = "0.000"
    effective_max_detection_range: str = "0.000"
    fft_freq_resolution: str = "0"
    adc_bytes: str = "0"
    fft_bytes: str = "0"


# 计算引擎
class CalculationEngine:
    """计算引擎类"""
    def __init__(self):
        self.light_speed = ConfigConstants.LIGHT_SPEED_VALUES["299792458"]
        self.center_freq_ghz = 24  # 默认24GHz

    def update_radar_model(self, radar_model: str):
        """根据雷达模型更新相关参数"""
        model_config = ConfigConstants.RADAR_MODEL_CONFIG.get(radar_model, ConfigConstants.RADAR_MODEL_CONFIG["AT2410"])
        self.light_speed = model_config["light_speed"]
        self.center_freq_ghz = model_config["center_freq_ghz"]

    def update_light_speed(self, display_value: str):
        """更新光速值"""
        self.light_speed = ConfigConstants.LIGHT_SPEED_VALUES[display_value]

    def get_sys_clk_mhz(self, display_value: str, radar_model: str = "AT2410") -> int:
        """获取系统主频(MHz)"""
        model_config = ConfigConstants.RADAR_MODEL_CONFIG.get(radar_model, ConfigConstants.RADAR_MODEL_CONFIG["AT2410"])
        if display_value in model_config["sys_clk_values"]:
            return model_config["sys_clk_values"][display_value]
        # 默认返回第一个有效值
        first_key = list(model_config["sys_clk_values"].keys())[0]
        return model_config["sys_clk_values"][first_key]

    def get_adc_rate_hz(self, display_value: str, radar_model: str = "AT2410") -> int:
        """获取ADC采样率(Hz)"""
        model_config = ConfigConstants.RADAR_MODEL_CONFIG.get(radar_model, ConfigConstants.RADAR_MODEL_CONFIG["AT2410"])
        if display_value in model_config["adc_rate_map"]:
            return model_config["adc_rate_map"][display_value]
        # 默认返回第一个有效值
        first_key = list(model_config["adc_rate_map"].keys())[0]
        return model_config["adc_rate_map"][first_key]

    def get_rx_antenna_num(self, display_value: str) -> int:
        """获取接收天线数"""
        return 2 if display_value == "2" else 1

    def get_tx_gain_macro(self, display_value: str, radar_model: str = "AT2410") -> str:
        """获取TX增益宏定义"""
        model_config = ConfigConstants.RADAR_MODEL_CONFIG.get(radar_model, ConfigConstants.RADAR_MODEL_CONFIG["AT2410"])
        if display_value in model_config["tx_gain_map"]:
            return model_config["tx_gain_map"][display_value]
        # 默认返回第一个
        first_key = model_config["tx_gain_display"][0]
        return model_config["tx_gain_map"][first_key]

    def calculate_sweep_bandwidth_mhz(self, step_freq: int, step_num: int) -> int:
        """计算扫频带宽(MHz)"""
        return (step_freq * step_num) // 1000 if step_freq > 0 and step_num > 0 else 0

    def calculate_sample_time_us(self, chirp_size: int, adc_rate: str, radar_model: str = "AT2410") -> float:
        """计算采样时间(us)"""
        if chirp_size <= 0:
            return 0.0
        adc_rate_hz = self.get_adc_rate_hz(adc_rate, radar_model)
        return (1 / adc_rate_hz) * chirp_size * 1_000_000

    def calculate_rise_time_us(self, rise_step_time: int, step_num: int) -> float:
        """计算上升扫频时间(us)"""
        if rise_step_time <= 0 or step_num <= 0:
            return 0.0
        return (12.02 * rise_step_time * step_num) / 1_000_000_000 * 1_000_000

    def calculate_gap_time_us(self, gap_time_ns: int) -> float:
        """计算空闲时间(us)"""
        return (gap_time_ns * 12.02) / 1_000_000_000 * 1_000_000 if gap_time_ns > 0 else 0.0

    def calculate_chirp_period_us(self, rise_time_us: float, gap_time_us: float) -> float:
        """计算chirp周期(us)"""
        return rise_time_us + gap_time_us

    def calculate_frame_period_us(self, chirp_period_us: float, chirp_num: int) -> float:
        """计算帧周期(us)"""
        return chirp_num * chirp_period_us if chirp_num > 0 else 0.0

    def calculate_distance_resolution(self, sweep_bandwidth_mhz: int) -> float:
        """计算距离分辨率(m)"""
        if sweep_bandwidth_mhz <= 0:
            return 0.0
        bandwidth_hz = sweep_bandwidth_mhz * 1_000_000
        return self.light_speed / (2 * bandwidth_hz)

    def calculate_effective_bandwidth(self, sweep_bandwidth_mhz: int, sample_time_us: float, rise_time_us: float) -> int:
        """计算有效带宽(MHz)"""
        if rise_time_us <= 0:
            return 0
        time_ratio = sample_time_us / rise_time_us
        return int(sweep_bandwidth_mhz * time_ratio)

    def calculate_min_velocity(self, start_freq_mhz: int, frame_period_us: float) -> float:
        """计算最小测速(m/s) - 使用中心频率计算"""
        if self.center_freq_ghz <= 0 or frame_period_us <= 0:
            return 0.0
        center_freq_hz = self.center_freq_ghz * 1_000_000_000
        frame_period_s = frame_period_us / 1_000_000
        return self.light_speed / center_freq_hz / (2 * frame_period_s)

    def calculate_max_velocity(self, start_freq_mhz: int, chirp_period_us: float) -> float:
        """计算最大测速(m/s) - 使用中心频率计算"""
        if self.center_freq_ghz <= 0 or chirp_period_us <= 0:
            return 0.0
        center_freq_hz = self.center_freq_ghz * 1_000_000_000
        chirp_period_s = chirp_period_us / 1_000_000
        return self.light_speed / center_freq_hz / (4 * chirp_period_s)

    def calculate_max_range(self, rise_time_us: float, adc_rate: str, sweep_bandwidth_mhz: int, radar_model: str = "AT2410") -> float:
        """计算最大测距(m)"""
        if rise_time_us <= 0 or sweep_bandwidth_mhz <= 0:
            return 0.0
        rise_time_s = rise_time_us / 1_000_000
        adc_rate_hz = self.get_adc_rate_hz(adc_rate, radar_model)
        sweep_bandwidth_hz = sweep_bandwidth_mhz * 1_000_000
        return self.light_speed * rise_time_s * adc_rate_hz / (4 * sweep_bandwidth_hz)

    def calculate_fft_operations(self, chirp_size: int) -> float:
        """计算FFT运算次数"""
        if chirp_size <= 0:
            return 0.0
        log4_value = math.log(chirp_size, 4)
        floor_log4 = math.floor(log4_value)
        mod_log4 = log4_value - floor_log4
        return (chirp_size / 4) * floor_log4 * 2 + chirp_size * 2 + chirp_size * mod_log4 * 2

    def calculate_fft_time_us(self, fft_operations: float, sys_clk_mhz: int) -> float:
        """计算FFT运算时间(us)"""
        return fft_operations / sys_clk_mhz if sys_clk_mhz > 0 else 0.0

    def calculate_fft1d_time_us(self, fft_time_us: float, rx_antenna_num: int) -> float:
        """计算FFT1D运算时间(us)"""
        return fft_time_us * rx_antenna_num

    def calculate_fft_freq_resolution(self, adc_rate: str, chirp_size: int, radar_model: str = "AT2410") -> int:
        """计算FFT频率分辨率(Hz)"""
        if chirp_size <= 0:
            return 0
        adc_rate_hz = self.get_adc_rate_hz(adc_rate, radar_model)
        return int(adc_rate_hz / chirp_size)

    def calculate_adc_bytes(self, rx_antenna_num: int, chirp_num: int, chirp_size: int) -> int:
        """计算ADC占用字节数"""
        return rx_antenna_num * 2 * chirp_num * chirp_size

    def calculate_fft_bytes(self, rx_antenna_num: int, chirp_num: int, range_bins: int) -> int:
        """计算FFT占用字节数"""
        return rx_antenna_num * 2 * 2 * chirp_num * range_bins

    def calculate_recommended_gap_time(self, rise_step_time: int, rise_step_num: int, current_gap_time: int, step_freq: int) -> int:
        """计算推荐的无效总时间"""
        sweep_bandwidth_mhz = self.calculate_sweep_bandwidth_mhz(step_freq, rise_step_num)
        M = 1120 if sweep_bandwidth_mhz >= 2000 else 960

        c7_c9 = rise_step_time * rise_step_num
        max_value = max(current_gap_time, M)
        A = c7_c9 + max_value

        return ((A + 4) // 13) * 13 + 8 - c7_c9

    def calculate_all(self, params: RadarParameters) -> CalculatedValues:
        """计算所有值 - 基于当前选中的子帧对应的Chirp配置"""
        results = CalculatedValues()

        # 更新雷达模型参数
        self.update_radar_model(params.radar_model)
        results.light_speed = str(self.light_speed)

        # 获取当前Chirp配置
        current_chirp = params.get_current_chirp_config()

        # 基础计算
        sweep_bandwidth_mhz = self.calculate_sweep_bandwidth_mhz(current_chirp.rise_step_freq, current_chirp.rise_step_num)
        results.sweep_bandwidth = str(sweep_bandwidth_mhz)

        stop_freq_mhz = current_chirp.start_freq + sweep_bandwidth_mhz
        results.stop_frequency = str(stop_freq_mhz)

        sample_time_us = self.calculate_sample_time_us(params.chirp_size, params.adc_rate, params.radar_model)
        results.sample_time = f"{sample_time_us:.3f}"

        rise_time_us = self.calculate_rise_time_us(current_chirp.rise_step_time, current_chirp.rise_step_num)
        results.rise_time = f"{rise_time_us:.3f}"

        gap_time_us = self.calculate_gap_time_us(current_chirp.gap_time)
        results.chirp_gap_time = f"{gap_time_us:.3f}"

        chirp_period_us = self.calculate_chirp_period_us(rise_time_us, gap_time_us)
        results.chirp_period = f"{chirp_period_us:.3f}"

        frame_period_us = self.calculate_frame_period_us(chirp_period_us, current_chirp.chirp_num)
        results.frame_period = f"{frame_period_us:.3f}"

        # 距离分辨率
        distance_res = self.calculate_distance_resolution(sweep_bandwidth_mhz)
        results.distance_resolution = f"{distance_res:.3f}"

        # 有效带宽相关
        effective_bandwidth = self.calculate_effective_bandwidth(sweep_bandwidth_mhz, sample_time_us, rise_time_us)
        results.effective_bandwidth = str(effective_bandwidth)
        results.effective_stop_frequency = str(current_chirp.start_freq + effective_bandwidth)

        effective_res = self.calculate_distance_resolution(effective_bandwidth)
        results.effective_distance_resolution = f"{effective_res:.3f}"

        # 速度相关
        min_vel = self.calculate_min_velocity(current_chirp.start_freq, frame_period_us)
        results.min_velocity = f"{min_vel:.3f}"

        max_vel = self.calculate_max_velocity(current_chirp.start_freq, chirp_period_us)
        results.max_velocity = f"{max_vel:.3f}"

        max_rng = self.calculate_max_range(rise_time_us, params.adc_rate, sweep_bandwidth_mhz, params.radar_model)
        results.max_range = f"{max_rng:.3f}"

        # FFT相关
        adc_rate_hz = self.get_adc_rate_hz(params.adc_rate, params.radar_model)
        adc_rate_per_point = adc_rate_hz / params.chirp_size if params.chirp_size > 0 else 0

        if rise_time_us > 0 and sweep_bandwidth_mhz > 0:
            sweep_bandwidth_hz = sweep_bandwidth_mhz * 1_000_000
            rise_time_s = rise_time_us / 1_000_000
            fft_dist_res = self.light_speed * rise_time_s * adc_rate_per_point / (2 * sweep_bandwidth_hz)
            results.fft_distance_resolution = f"{fft_dist_res:.3f}"

        if rise_time_us > 0 and effective_bandwidth > 0:
            effective_bandwidth_hz = effective_bandwidth * 1_000_000
            rise_time_s = rise_time_us / 1_000_000
            fft_eff_res = self.light_speed * rise_time_s * adc_rate_per_point / (2 * effective_bandwidth_hz)
            results.fft_effective_distance_resolution = f"{fft_eff_res:.3f}"

        # FFT运算时间和次数
        sys_clk_mhz = self.get_sys_clk_mhz(params.sys_clk, params.radar_model)
        results.sys_clk = str(sys_clk_mhz)

        fft_ops = self.calculate_fft_operations(params.chirp_size)
        results.fft_operations = str(int(fft_ops))

        fft_time_us = self.calculate_fft_time_us(fft_ops, sys_clk_mhz)
        results.fft_time = f"{fft_time_us:.3f}"

        rx_antenna_num = self.get_rx_antenna_num(params.rx_num)
        fft1d_time_us = self.calculate_fft1d_time_us(fft_time_us, rx_antenna_num)
        results.fft1d_time = f"{fft1d_time_us:.3f}"

        # 频率分辨率
        fft_freq_res = self.calculate_fft_freq_resolution(params.adc_rate, params.chirp_size, params.radar_model)
        results.fft_freq_resolution = str(fft_freq_res)

        # 字节数
        adc_bytes = self.calculate_adc_bytes(rx_antenna_num, current_chirp.chirp_num, params.chirp_size)
        results.adc_bytes = str(adc_bytes)

        fft_bytes = self.calculate_fft_bytes(rx_antenna_num, current_chirp.chirp_num, params.range_bins)
        results.fft_bytes = str(fft_bytes)

        # 最远测距
        max_detection = distance_res * params.range_bins
        results.max_detection_range = f"{max_detection:.3f}"

        effective_max_detection = effective_res * params.range_bins
        results.effective_max_detection_range = f"{effective_max_detection:.3f}"

        return results

    def is_sample_time_exceeds_rise_time(self, params: RadarParameters) -> Tuple[bool, float, float]:
        """检查采样时间是否大于上升扫频时间"""
        sample_time_us = self.calculate_sample_time_us(params.chirp_size, params.adc_rate, params.radar_model)
        current_chirp = params.get_current_chirp_config()
        rise_time_us = self.calculate_rise_time_us(current_chirp.rise_step_time, current_chirp.rise_step_num)
        return sample_time_us > rise_time_us and rise_time_us > 0, sample_time_us, rise_time_us

    def is_start_freq_valid(self, start_freq: int, radar_model: str = "AT2410") -> Tuple[bool, str]:
        """检查起始频率是否有效"""
        model_config = ConfigConstants.RADAR_MODEL_CONFIG.get(radar_model, ConfigConstants.RADAR_MODEL_CONFIG["AT2410"])
        min_freq = model_config["start_freq_min"]
        max_freq = model_config["start_freq_max"]
        
        if start_freq < min_freq:
            return False, f"起始频率 ({start_freq} MHz) 小于 {min_freq} MHz，超出雷达工作范围！建议设置为 {min_freq}-{max_freq} MHz"
        elif start_freq > max_freq:
            return False, f"起始频率 ({start_freq} MHz) 大于 {max_freq} MHz，超出雷达工作范围！建议设置为 {min_freq}-{max_freq} MHz"
        return True, ""


# UI组件工厂
class UIFactory:
    """UI组件工厂类"""
    def __init__(self, colors: Dict[str, str]):
        self.colors = colors
        self._validations = {}

    def register_validation(self, name: str, func: Callable) -> str:
        """注册验证函数"""
        self._validations[name] = func
        return name

    def create_labeled_combobox(self, parent, label_text: str, variable, values: List, 
                                 width: int = 12, label_width: int = None, bold: bool = False) -> ttk.Frame:
        """创建带标签的下拉框"""
        frame = ttk.Frame(parent)
        label_font = ('微软雅黑', 9, 'bold') if bold else ('微软雅黑', 9)
        label = ttk.Label(frame, text=label_text, font=label_font, width=label_width, anchor='w')
        label.pack(side='left')
        combo = ttk.Combobox(frame, textvariable=variable, values=values, state="readonly", width=width)
        combo.pack(side='left', padx=5, expand=True, fill='x')
        return frame

    def create_labeled_entry(self, parent, label_text: str, variable, width: int = 12,
                              label_width: int = None, bold: bool = False, validation: str = None,
                              validation_command: str = None) -> ttk.Frame:
        """创建带标签的输入框"""
        frame = ttk.Frame(parent)
        label_font = ('微软雅黑', 9, 'bold') if bold else ('微软雅黑', 9)
        label = ttk.Label(frame, text=label_text, font=label_font, width=label_width, anchor='w')
        label.pack(side='left')

        if validation_command:
            entry = ttk.Entry(frame, textvariable=variable, width=width, 
                            validate='key', validatecommand=validation_command)
        else:
            entry = ttk.Entry(frame, textvariable=variable, width=width)
        entry.pack(side='left', padx=5, expand=True, fill='x')
        return frame

    def create_labeled_display(self, parent, label_text: str, variable, width: int = 15,
                                label_width: int = None, bold: bool = False, 
                                bg: str = '#f5f5f5', fg: str = None) -> ttk.Frame:
        """创建带标签的显示框"""
        frame = ttk.Frame(parent)
        label_font = ('微软雅黑', 9, 'bold') if bold else ('微软雅黑', 9)
        label = ttk.Label(frame, text=label_text, font=label_font, width=label_width, anchor='w')
        label.pack(side='left')

        display_fg = fg or self.colors['text']
        display = tk.Label(frame, textvariable=variable, bg=bg, fg=display_fg,
                          font=('微软雅黑', 9), relief='sunken', bd=1, width=width, anchor='w')
        display.pack(side='left', padx=5, expand=True, fill='x')
        return frame

    def create_dual_display(self, parent, label_text: str, left_var, right_var,
                            label_width: int = None, left_width: int = 12, right_width: int = 12,
                            left_bg: str = '#f5f5f5', right_bg: str = '#e8f5e9',
                            right_fg: str = '#2e7d32') -> ttk.Frame:
        """创建双显示框组件"""
        frame = ttk.Frame(parent)
        label = ttk.Label(frame, text=label_text, font=('微软雅黑', 9, 'bold'), width=label_width, anchor='w')
        label.pack(side='left')

        container = ttk.Frame(frame)
        container.pack(side='left', padx=5, fill='x', expand=True)
        container.columnconfigure(0, weight=1)
        container.columnconfigure(1, weight=1)

        left_label = tk.Label(container, textvariable=left_var, bg=left_bg, fg=self.colors['text'],
                             font=('微软雅黑', 9), relief='sunken', bd=1, width=left_width, anchor='center')
        left_label.grid(row=0, column=0, sticky='ew', padx=(0, 2))

        right_label = tk.Label(container, textvariable=right_var, bg=right_bg, fg=right_fg,
                              font=('微软雅黑', 9, 'bold'), relief='sunken', bd=1, width=right_width, anchor='center')
        right_label.grid(row=0, column=1, sticky='ew', padx=(2, 0))

        return frame

    def create_custom_checkbox(self, parent, variable: tk.BooleanVar, text: str, command: Callable = None) -> tk.Frame:
        """创建自定义复选框"""
        frame = tk.Frame(parent, bg=self.colors['frame_bg'], relief='flat')

        canvas = tk.Canvas(frame, width=20, height=20, bg=self.colors['frame_bg'], highlightthickness=0)
        canvas.pack(side='left')
        canvas.create_rectangle(2, 2, 18, 18, outline=self.colors['accent'], width=2, fill='white')

        if variable.get():
            canvas.create_line(4, 10, 9, 15, 16, 5, fill=self.colors['accent'], width=2, smooth=True)

        def toggle(event=None):
            current = variable.get()
            variable.set(not current)
            canvas.delete("all")
            canvas.create_rectangle(2, 2, 18, 18, outline=self.colors['accent'], width=2, fill='white')
            if variable.get():
                canvas.create_line(4, 10, 9, 15, 16, 5, fill=self.colors['accent'], width=2, smooth=True)
            if command:
                command()

        canvas.bind("<Button-1>", toggle)

        label = tk.Label(frame, text=text, bg=self.colors['frame_bg'], fg=self.colors['text'],
                        font=('微软雅黑', 9), cursor='hand2')
        label.pack(side='left', padx=(5, 0))
        label.bind("<Button-1>", toggle)

        return frame

    def create_button(self, parent, text: str, command: Callable, 
                      bg: str = None, hover_bg: str = None,
                      fg: str = 'white', font_size: int = 9, bold: bool = False,
                      padx: int = 12, pady: int = 3) -> tk.Button:
        """创建带悬停效果的按钮"""
        bg = bg or self.colors['accent']
        hover_bg = hover_bg or self.colors['accent_dark']
        font = ('微软雅黑', font_size, 'bold') if bold else ('微软雅黑', font_size)

        btn = tk.Button(parent, text=text, command=command, bg=bg, fg=fg,
                       font=font, padx=padx, pady=pady, relief='flat',
                       cursor='hand2', bd=0, highlightthickness=0,
                       activebackground=hover_bg, activeforeground=fg)

        def on_enter(e):
            btn.config(bg=hover_bg)

        def on_leave(e):
            btn.config(bg=bg)

        btn.bind("<Enter>", on_enter)
        btn.bind("<Leave>", on_leave)

        return btn


# 主题管理
class ThemeManager:
    """主题管理类"""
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

    @classmethod
    def apply_theme(cls, root):
        """应用主题"""
        root.configure(bg=cls.COLORS['bg'])

        style = ttk.Style()
        style.theme_use('clam')

        style.configure('TLabelframe', background=cls.COLORS['frame_bg'], 
                       relief='solid', borderwidth=1, bordercolor=cls.COLORS['border'], padding=6)
        style.configure('TLabelframe.Label', background=cls.COLORS['header_bg'], 
                       foreground=cls.COLORS['text'], font=('微软雅黑', 9, 'bold'))
        style.configure('TLabel', background=cls.COLORS['frame_bg'],
                       foreground=cls.COLORS['text'], font=('微软雅黑', 9))
        style.configure('TFrame', background=cls.COLORS['frame_bg'])
        style.configure('TCombobox', fieldbackground='white', background='white',
                       foreground=cls.COLORS['text'], selectbackground=cls.COLORS['accent_light'],
                       selectforeground='white', font=('微软雅黑', 9))
        style.configure('TEntry', fieldbackground='white', foreground=cls.COLORS['text'],
                       insertcolor=cls.COLORS['accent'], font=('微软雅黑', 9))

        return cls.COLORS


# 波形绘制器
class WaveformDrawer:
    """波形绘制器"""
    def __init__(self, colors: Dict[str, str]):
        self.colors = colors
        self.photo = None

    def draw(self, canvas: tk.Canvas, params: RadarParameters) -> None:
        """绘制波形图"""
        if canvas is None:
            return

        canvas_width = canvas.winfo_width()
        canvas_height = canvas.winfo_height()

        if canvas_width <= 1:
            canvas_width = 400
        if canvas_height <= 1:
            canvas_height = 520

        # 创建高分辨率图像
        scale = 4
        img_width = canvas_width * scale
        img_height = canvas_height * scale

        img = Image.new('RGB', (img_width, img_height), 'white')
        draw = ImageDraw.Draw(img)

        # 计算边距
        margin_left = int(img_width * 0.15)
        margin_right = int(img_width * 0.08)
        margin_top = int(img_height * 0.08)
        margin_bottom = int(img_height * 0.15)

        plot_width = img_width - margin_left - margin_right
        plot_height = img_height - margin_top - margin_bottom

        # 创建字体
        try:
            font_small = ImageFont.truetype("msyh.ttc", 12 * scale)
            font_normal = ImageFont.truetype("msyh.ttc", 14 * scale)
            font_large = ImageFont.truetype("msyh.ttc", 16 * scale)
        except:
            font_small = font_normal = font_large = ImageFont.load_default()

        try:
            # 获取当前Chirp配置
            current_chirp = params.get_current_chirp_config()

            # 获取参数
            start_freq = current_chirp.start_freq
            step_freq = current_chirp.rise_step_freq
            step_num = current_chirp.rise_step_num
            step_time = current_chirp.rise_step_time
            gap_time = current_chirp.gap_time
            chirp_num = current_chirp.chirp_num

            # 计算频率参数
            sweep_bandwidth_mhz = (step_freq * step_num) // 1000
            stop_freq = start_freq + sweep_bandwidth_mhz

            # 计算时间参数
            rise_time_us = (12.02 * step_time * step_num) / 1_000_000_000 * 1_000_000
            gap_time_us = gap_time * 12.02 / 1_000_000_000 * 1_000_000
            fall_time_us = gap_time_us * 0.3
            hold_time_us = gap_time_us * 0.7
            chirp_period_us = rise_time_us + gap_time_us

            num_chirps_to_show = min(2, chirp_num)

            # 频率范围
            freq_min = start_freq - (stop_freq - start_freq) * 0.05
            freq_max = stop_freq + (stop_freq - start_freq) * 0.05
            freq_range = freq_max - freq_min

            # 时间范围
            time_range = chirp_period_us * 2

            # 转换函数
            def x_to_pixel(time_us):
                return margin_left + (time_us / time_range) * plot_width

            def y_to_pixel(f_mhz):
                normalized = (f_mhz - freq_min) / freq_range
                return margin_top + (1 - normalized) * plot_height

            # 绘制网格线
            self._draw_grid(draw, margin_left, margin_right, margin_top, margin_bottom,
                           plot_width, plot_height, scale, x_to_pixel, y_to_pixel,
                           freq_min, freq_max, time_range)

            # 绘制坐标轴
            self._draw_axes(draw, margin_left, margin_right, margin_top, margin_bottom,
                           plot_width, plot_height, scale, img_width, img_height)

            # 绘制波形
            self._draw_waveforms(draw, margin_left, plot_width, num_chirps_to_show,
                                start_freq, stop_freq, rise_time_us, fall_time_us,
                                hold_time_us, chirp_period_us, time_range,
                                x_to_pixel, y_to_pixel, scale, img_width, img_height)

            # 添加标签 - 传递img参数
            self._draw_labels(draw, img, margin_left, margin_top, plot_width, plot_height,
                             img_width, img_height, scale, start_freq, stop_freq,
                             rise_time_us, chirp_period_us, x_to_pixel, y_to_pixel,
                             font_normal, font_large)

            # 缩放到画布大小
            img = img.resize((canvas_width, canvas_height), Image.Resampling.LANCZOS)
            self.photo = ImageTk.PhotoImage(img)

            canvas.delete("all")
            canvas.create_image(0, 0, image=self.photo, anchor='nw')
        except Exception as e:
            canvas.delete("all")
            canvas.create_text(canvas_width // 2, canvas_height // 2,
                              text=f"绘制错误: {str(e)}\n请输入有效参数",
                              font=('微软雅黑', 12), fill='red', justify='center')

    def _draw_grid(self, draw, margin_left, margin_right, margin_top, margin_bottom,
                   plot_width, plot_height, scale, x_to_pixel, y_to_pixel,
                   freq_min, freq_max, time_range):
        """绘制网格线"""
        # 水平网格线
        for i in range(1, 5):
            f = freq_min + i * (freq_max - freq_min) / 4
            y = y_to_pixel(f)
            dash_length = 10 * scale
            for x in range(margin_left, margin_left + plot_width, dash_length * 2):
                draw.line([(x, y), (min(x + dash_length, margin_left + plot_width), y)],
                         fill='#e0e0e0', width=scale)

        # 垂直网格线
        for i in range(1, 9):
            t = i * time_range / 8
            x = x_to_pixel(t)
            dash_length = 10 * scale
            for y in range(margin_top, margin_top + plot_height, dash_length * 2):
                draw.line([(x, y), (x, min(y + dash_length, margin_top + plot_height))],
                         fill='#e0e0e0', width=scale)

    def _draw_axes(self, draw, margin_left, margin_right, margin_top, margin_bottom,
                   plot_width, plot_height, scale, img_width, img_height):
        """绘制坐标轴"""
        arrow_size = 15 * scale

        # 横轴
        x_axis_start = (margin_left, img_height - margin_bottom)
        x_axis_end = (img_width - margin_right + 30 * scale, img_height - margin_bottom)
        draw.line([x_axis_start, x_axis_end], fill='black', width=3 * scale)
        draw.polygon([
            (x_axis_end[0] - arrow_size, x_axis_end[1] - arrow_size//2),
            (x_axis_end[0], x_axis_end[1]),
            (x_axis_end[0] - arrow_size, x_axis_end[1] + arrow_size//2)
        ], fill='black')

        # 纵轴
        y_axis_start = (margin_left, img_height - margin_bottom)
        y_axis_end = (margin_left, margin_top - 30 * scale)
        draw.line([y_axis_start, y_axis_end], fill='black', width=3 * scale)
        draw.polygon([
            (y_axis_end[0] - arrow_size//2, y_axis_end[1] + arrow_size),
            (y_axis_end[0], y_axis_end[1]),
            (y_axis_end[0] + arrow_size//2, y_axis_end[1] + arrow_size)
        ], fill='black')

    def _draw_waveforms(self, draw, margin_left, plot_width, num_chirps_to_show,
                        start_freq, stop_freq, rise_time_us, fall_time_us,
                        hold_time_us, chirp_period_us, time_range,
                        x_to_pixel, y_to_pixel, scale, img_width, img_height):
        """绘制波形"""
        y_low = y_to_pixel(start_freq)
        y_high = y_to_pixel(stop_freq)

        transform_power = 0.7
        rise_end_ratio = rise_time_us / chirp_period_us
        rise_end_trans = rise_end_ratio ** transform_power
        fall_end_ratio = (rise_time_us + fall_time_us) / chirp_period_us
        fall_end_trans = fall_end_ratio ** transform_power

        chirp_width = plot_width / num_chirps_to_show

        for chirp_idx in range(num_chirps_to_show):
            x_base = margin_left + chirp_idx * chirp_width
            color = self.colors['waveform'] if chirp_idx == 0 else self.colors['waveform2']

            x_rise_start = x_base
            x_rise_end = x_base + rise_end_trans * chirp_width
            x_fall_end = x_base + fall_end_trans * chirp_width
            x_hold_end = x_base + chirp_width

            # 上升段
            draw.line([(x_rise_start, y_low), (x_rise_end, y_high)], fill=color, width=4 * scale)
            # 下降段
            draw.line([(x_rise_end, y_high), (x_fall_end, y_low)], fill=color, width=4 * scale)
            # 水平段
            if x_hold_end > x_fall_end:
                draw.line([(x_fall_end, y_low), (x_hold_end, y_low)], fill=color, width=4 * scale)

            # 为第一个chirp添加十字虚线
            if chirp_idx == 0:
                dash_length = 15 * scale
                for y in range(int(y_high), int(img_height - margin_left), dash_length * 2):
                    y_end = min(y + dash_length, img_height - margin_left)
                    draw.line([(x_rise_end, y), (x_rise_end, y_end)], fill='red', width=3 * scale)
                for x in range(int(x_base), int(x_rise_end), dash_length * 2):
                    x_end = min(x + dash_length, x_rise_end)
                    draw.line([(x, y_high), (x_end, y_high)], fill='green', width=3 * scale)

    def _draw_labels(self, draw, img, margin_left, margin_top, plot_width, plot_height,
                     img_width, img_height, scale, start_freq, stop_freq,
                     rise_time_us, chirp_period_us, x_to_pixel, y_to_pixel,
                     font_normal, font_large):
        """绘制标签"""
        # 横轴标签
        x_axis_mid = margin_left + plot_width // 2
        draw.text((x_axis_mid - 40 * scale, img_height - margin_top + 30 * scale), "时间 T(μs)", fill='black', font=font_large)

        # 纵轴标签
        label_text = "频率 F(MHz)"
        bbox = draw.textbbox((0, 0), label_text, font=font_large)
        text_width = bbox[2] - bbox[0]
        text_height = bbox[3] - bbox[1]

        text_img = Image.new('RGBA', (text_width, text_height), (255, 255, 255, 0))
        text_draw = ImageDraw.Draw(text_img)
        text_draw.text((0, 0), label_text, fill='black', font=font_large)
        rotated_text = text_img.rotate(90, expand=True)

        y_axis_mid = margin_top + plot_height // 2
        label_x = margin_left - rotated_text.width - 15 * scale
        label_y = y_axis_mid - rotated_text.height // 2
        img.paste(rotated_text, (int(label_x), int(label_y)), rotated_text)

        # 频率刻度
        y_start_pixel = y_to_pixel(start_freq)
        y_stop_pixel = y_to_pixel(stop_freq)
        draw.text((margin_left - 60 * scale, y_start_pixel - 8 * scale), f"{start_freq}", fill='black', font=font_normal)
        draw.text((margin_left - 60 * scale, y_stop_pixel - 8 * scale), f"{stop_freq}", fill='black', font=font_normal)

        # 时间刻度
        x_zero = margin_left
        draw.text((x_zero - 15 * scale, img_height - margin_top + 8 * scale), "0", fill='black', font=font_normal)

        transform_power = 0.7
        rise_end_ratio = rise_time_us / chirp_period_us
        rise_end_trans = rise_end_ratio ** transform_power
        chirp_width = plot_width / 2

        x_rise = margin_left + rise_end_trans * chirp_width
        draw.text((x_rise - 25 * scale, img_height - margin_top + 8 * scale), f"{int(rise_time_us)}", fill='black', font=font_normal)

        x_period1 = margin_left + chirp_width
        draw.text((x_period1 - 30 * scale, img_height - margin_top + 8 * scale), f"{int(chirp_period_us)}", fill='black', font=font_normal)

        x_period2 = margin_left + 2 * chirp_width
        draw.text((x_period2 - 30 * scale, img_height - margin_top + 8 * scale), f"{int(chirp_period_us * 2)}", fill='black', font=font_normal)


# 配置文件生成器
class ConfigFileGenerator:
    """配置文件生成器"""

    @staticmethod
    def generate(params: RadarParameters, calc_engine: CalculationEngine) -> str:
        """生成配置文件内容"""
        timestamp = datetime.now().strftime("%Y-%m-%d")
        genfile_timestamp = dt.datetime.now().strftime("%Y-%m-%d %H:%M:%S.%f")[:-3]

        # 获取雷达模型配置
        model_config = ConfigConstants.RADAR_MODEL_CONFIG.get(params.radar_model, ConfigConstants.RADAR_MODEL_CONFIG["AT2410"])

        # 获取枚举值 - 使用动态TX增益映射
        tx_gain = calc_engine.get_tx_gain_macro(params.tx_gain, params.radar_model)
        rx_num = ConfigConstants.RX_NUM_MAP[params.rx_num]
        
        # 根据雷达模型获取ADC采样率宏定义
        adc_rate_macro = model_config["adc_rate_macro_map"].get(params.adc_rate, "RADAR_ADC_RATE_10P4M")
        
        hpf1_gain = ConfigConstants.HPF1_GAIN_MAP[params.hpf1_gain]
        hpf1_corner = ConfigConstants.CORNER_FREQ_MAP[params.hpf1_corner]
        hpf2_gain = ConfigConstants.HPF2_GAIN_MAP[params.hpf2_gain]
        hpf2_corner = ConfigConstants.CORNER_FREQ_MAP[params.hpf2_corner]
        lpf_gain = ConfigConstants.LPF_GAIN_MAP[params.lpf_gain]
        lpf_corner = ConfigConstants.LPF_CORNER_FREQ_MAP[params.lpf_corner]
        remove_dc = ConfigConstants.REMOVE_DC_MAP[params.remove_dc]
        power_mode = ConfigConstants.POWER_MODE_MAP[params.power_mode]

        # 使用第一个chirp配置来计算这些值
        first_chirp = params.chirp_configs[0]
        sweep_bandwidth_mhz = calc_engine.calculate_sweep_bandwidth_mhz(first_chirp.rise_step_freq, first_chirp.rise_step_num)
        sample_time_us = calc_engine.calculate_sample_time_us(params.chirp_size, params.adc_rate, params.radar_model)
        rise_time_us = calc_engine.calculate_rise_time_us(first_chirp.rise_step_time, first_chirp.rise_step_num)
        effective_bandwidth = calc_engine.calculate_effective_bandwidth(sweep_bandwidth_mhz, sample_time_us, rise_time_us)

        # 根据用户选择决定使用哪个带宽
        if params.bandwidth_select == "计算带宽":
            selected_bandwidth_macro = "CONFIG_CALC_BANDWIDTH"
        else:  # "有效带宽"
            selected_bandwidth_macro = "CONFIG_REAL_BANDWIDTH"

        rx_antenna_num = calc_engine.get_rx_antenna_num(params.rx_num)
        range_bins = min(params.range_bins, params.chirp_size)

        # 计算2的幂次
        chirp_num_pow2 = first_chirp.chirp_num.bit_length() - 1
        points_pow2 = params.chirp_size.bit_length() - 1

        # 生成所有chirp配置的宏定义
        chirp_macros = []
        for i in range(8):
            chirp = params.chirp_configs[i]
            if i < params.subframe_num:
                # 这个子帧需要配置 - 使用实际的chirp配置
                chirp_macros.append(f'''
/**
 * @brief chirp {i} profile, see @ref radar_chirp_profile_t
 */
#define RADAR_PRF_CHIRP_{i}         \\
{{                                 \\
    .start_freq_mhz     = {chirp.start_freq}U, \\
    .chirp_num          = {chirp.chirp_num}U,    \\
    .rise_step_time     = {chirp.rise_step_time}U,     \\
    .rise_step_freq_khz = {chirp.rise_step_freq}U,  \\
    .rise_step_num      = {chirp.rise_step_num}U,  \\
    .gap_time           = {chirp.gap_time}U  \\
}}''')
            else:
                # 未使用的子帧设置为0
                chirp_macros.append(f'''
/**
 * @brief chirp {i} profile, see @ref radar_chirp_profile_t
 */
#define RADAR_PRF_CHIRP_{i}       {{ 0U }}''')
        
        chirp_macros_str = "\n".join(chirp_macros)

        # 生成所有发射配置的宏定义
        tx_macros = []
        for i in range(8):
            if i < params.tx_config_num:
                # 这个发射配置需要配置
                tx_config = params.tx_configs[i]
                channel_id = tx_config.channel_id
                phase_modulation = ConfigConstants.PHASE_MODULATION_MAP[tx_config.phase_modulation]
                phase_calibration = ConfigConstants.PHASE_CALIBRATION_MAP[tx_config.phase_calibration]
                tx_macros.append(f'''
/**
 * @brief tx {i} profile, see @ref radar_tx_profile_t
 */
#define RADAR_PRF_TX_{i}                                       \\
{{                                                            \\
    .chirp_num                = {channel_id}U,                          \\
    .tx_bpm                   = {phase_modulation},       \\
    .tx_phase_shift_start     = {phase_calibration},     \\
}}''')
            else:
                # 未使用的发射配置设置为0
                tx_macros.append(f'''
/**
 * @brief tx {i} profile, see @ref radar_tx_profile_t
 */
#define RADAR_PRF_TX_{i}       {{ 0U }}''')

        tx_macros_str = "\n".join(tx_macros)

        # 生成所有子帧配置的宏定义
        subframe_macros = []
        for i in range(8):
            if i < params.subframe_num:
                # 子帧i使用chirp i的配置
                subframe_macros.append(f'''
/**
 * @brief sub frame {i} profile, see @ref radar_subframe_profile_t
 */
#define RADAR_PRF_SUBFRM_{i}        \\
{{                                 \\
    .chirp_start_id = {i}U,         \\
    .chirp_end_id   = {i}U,         \\
    .tx_start_id    = 2U,           \\
    .tx_end_id      = 2U,           \\
    .repeat_times   = {params.subframe_repeat_times}U,         \\
    .subfrm_delay_us= {params.subframe_delay_us}U        \\
}}''')
            else:
                subframe_macros.append(f'''
/**
 * @brief sub frame {i} profile, see @ref radar_subframe_profile_t
 */
#define RADAR_PRF_SUBFRM_{i}      {{ 0U }}''')

        subframe_macros_str = "\n".join(subframe_macros)

        # 生成subfrm_id数组
        subfrm_id_list = []
        for i in range(8):
            if i < params.subframe_num:
                subfrm_id_list.append(f"{i}U")
            else:
                subfrm_id_list.append("0U")
        subfrm_id_str = ", ".join(subfrm_id_list)

        # 生成配置内容
        config = f'''/**
 *******************************************************************************
 * @file    cfg_radar_profile.h
 * @author  Airtouch Software Team
 * @brief   Radar Profile Configurations for the current project
 *******************************************************************************
 * @copyright Copyright (c) {timestamp.split('-')[0]}, Airtouching Intelligence Technology.
 *
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms, with or without modification,
 * are permitted provided that the following conditions are met:
 *
 * 1. Redistributions of source code must retain the above copyright notice, this
 *    list of conditions and the following disclaimer.
 *
 * 2. Redistributions in binary form, except as embedded into a Airtouching
 *    Intelligence Technology integrated circuit in a product or a software update for
 *    such product, must retain the above copyright notice, this list of
 *    conditions and the following disclaimer in the documentation and/or other
 *    materials provided with the distribution.
 *
 * 3. Any software provided in binary form under this license must not be reverse
 *    engineered, decompiled, modified and/or disassembled.
 *
 * THIS SOFTWARE IS PROVIDED BY AIRTOUCHING TECHNOLOGY "AS IS" AND ANY EXPRESS
 * OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
 * OF MERCHANTABILITY, NONINFRINGEMENT, AND FITNESS FOR A PARTICULAR PURPOSE ARE
 * DISCLAIMED. IN NO EVENT SHALL AIRTOUCHING TECHNOLOGY OR CONTRIBUTORS BE
 * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
 * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE
 * GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
 * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
 * LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT
 * OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 *
 ******************************************************************************/

/* {genfile_timestamp} @ {AUTHOR} @ {params.radar_model} */

#ifndef __CFG_RADAR_PROFILE_H__
#define __CFG_RADAR_PROFILE_H__

#ifdef __cplusplus
extern "C" {{
#endif

/**
 * @addtogroup AT2410_APP_LAMPS_OS
 * @{{
 */

/**
 * @defgroup TGT_CFG_RADAR_PROFILE Radar Profile
 * @details Radar profile configuration
 * @{{
 */

/**
 * @brief RFE tx gain level definition (@ref tx_gain_t)
 */
#define RADAR_PRF_TX_GAIN       {tx_gain}

/**
 * @brief RFE rx antenna number definition (@ref radar_rx_num_t)
 */
#define RADAR_PRF_RFE_RX_NUM    {rx_num}

/**
 * @brief RFE High-pass filter 1 configurations (@ref rx_cfg_t.hpf1)
 */
#define RADAR_PRF_RFE_HPF1                   \\
{{                                            \\
    .gain  = {hpf1_gain},        \\
    .corner_freq = {hpf1_corner}    \\
}}

/**
 * @brief RFE High-pass filter 2 configurations (@ref rx_cfg_t.hpf2)
 */
#define RADAR_PRF_RFE_HPF2                   \\
{{                                            \\
    .gain =  {hpf2_gain},                 \\
    .corner_freq =  {hpf2_corner}   \\
}}

/**
 * @brief RFE Low-pass filter configurations (@ref rx_cfg_t.lpf)
 */
#define RADAR_PRF_RFE_LPF                    \\
{{                                            \\
    .gain =  {lpf_gain},                  \\
    .corner_freq =  {lpf_corner}     \\
}}

/**
 * @defgroup TGT_CFG_RADAR_PROFILE_TX Tx Profile
 * @brief 8 tx profile configuration
 * @{{
 */
{tx_macros_str}
/**
 * @}} TGT_CFG_RADAR_PROFILE_TX Tx Profile
 */

/**
 * @defgroup TGT_CFG_RADAR_PROFILE_CHIRP Chirp Profile
 * @brief 8 chirps profile configuration
 * @{{
 */
{chirp_macros_str}

// TGT_CFG_RADAR_PROFILE_CHIRP
/**
 * @}}
 */


/**
 * @defgroup SUBFRAME_PROFILES Sub-Frame Profile
 * @details 8 sub-frame profile configurations, each one is @ref radar_subframe_profile_t
 * @{{
 */
{subframe_macros_str}

/**
 * @}}
 */

/**
 * @brief Frame profile definition (see @ref radar_frame_profile_t)
 */
#define RADAR_PRF_FRAME                               \\
{{                                                     \\
    .repeat_times = {params.repeat_times}U,                           \\
    .interval_us  = {params.frame_interval}U,                           \\
    .subfrm_id    = {{{subfrm_id_str}}}, \\
    .subfrm_num   = {params.subframe_num}U                                \\
}}

/**
 * @brief DSP filter profile definition (@ref radar_filter_profile_t)
 */
#define RADAR_PRF_FILTER                   \\
{{                                          \\
    .rate         = {adc_rate_macro},  \\
    .chirp_size   = {params.chirp_size},                   \\
    .sample_delay = {params.sample_delay},                     \\
    .filter_delay = {params.filter_delay}                    \\
}}

// TGT_CFG_RADAR_PROFILE
/**
 * @}}
 */

// AT2410_APP_LAMPS_OS
/**
 * @}}
 */

/************************************************************/
/* 接收天线数 */
#define CONFIG_RAMP_RXNUM           ({rx_antenna_num})

/* 采样点总数 */
#define CONFIG_RAMP_POINTS          ({params.chirp_size})

/* chirp总数量 */
#define CONFIG_RAMP_CHIRPS          ({first_chirp.chirp_num})

/* 保留距离bin数 */
#define CONFIG_RAMP_RNGBIN          ({range_bins})

/* chirp数是2的几次幂 */
#define CONFIG_RAMP_CHIRPS_POW2     ({chirp_num_pow2})

/* 采样点数是2的几次幂 */
#define CONFIG_RAMP_POINTS_POW2     ({points_pow2})

/* 计算扫频带宽(MHz) */
#define CONFIG_CALC_BANDWIDTH       ({sweep_bandwidth_mhz})

/* 有效扫频带宽(MHz) */
#define CONFIG_REAL_BANDWIDTH       ({effective_bandwidth})

/* 波形扫频带宽(MHz) - 根据用户选择使用计算带宽或有效带宽 */
#define CONFIG_RAMP_BANDWIDTH       {selected_bandwidth_macro}

/* FFT1D右移位数[0, 10] */
#define CONFIG_RAMP_FFT1D_SHIFT     ({params.fft1d_shift_bits})

/* FFT2D右移位数[0, 10] */
#define CONFIG_RAMP_FFT2D_SHIFT     ({params.fft2d_shift_bits})

/* 是否硬件去除直流(0:保留，1:去除) */
#define CONFIG_RAMP_REMOVE_DC       ({remove_dc})

/* 功耗控制方式(0:正常模式，1:帧间低功耗，2:chirp间低功耗) */
#define CONFIG_RAMP_LPW_CTRL        ({power_mode})

/* 第二chirp起始偏移 */
#define CONFIG_RAMP_LPW_CHIRP_STA   ({params.chirp_start_offset})

/* 首个chirp结束偏移 */
#define CONFIG_RAMP_LPW_CHIRP_END   ({params.chirp_end_offset})

/* 帧空闲偏移 */
#define CONFIG_RAMP_LPW_FRAME_GAP   ({params.frame_gap_offset})

/* 启用子帧数量 */
#define CONFIG_RAMP_SUBFRAME_COUNT  ({params.subframe_num})

/* 发射配置数量 */
#define CONFIG_RAMP_TX_COUNT        ({params.tx_config_num})
/************************************************************/

#ifdef __cplusplus
}}
#endif

#endif /* !__CFG_RADAR_PROFILE_H__ */
'''
        return config


# 可滚动框架类
class ScrollableFrame:
    """无滚动条的可滚动框架类，支持鼠标滚轮滚动"""
    def __init__(self, parent, colors: Dict[str, str]):
        self.parent = parent
        self.colors = colors

        # 创建主框架
        self.main_frame = ttk.Frame(parent)
        self.main_frame.pack(fill='both', expand=True)

        # 创建Canvas
        self.canvas = tk.Canvas(self.main_frame, highlightthickness=0, bg=colors['bg'])
        self.canvas.pack(side='left', fill='both', expand=True)

        # 创建内部框架
        self.inner_frame = ttk.Frame(self.canvas)

        # 配置Canvas
        self.canvas_window = self.canvas.create_window((0, 0), window=self.inner_frame, anchor="nw", tags="inner_frame")

        # 绑定内部框架大小变化时更新滚动区域
        self.inner_frame.bind("<Configure>", self._on_frame_configure)

        # 绑定Canvas大小变化时调整内部框架宽度
        self.canvas.bind("<Configure>", self._on_canvas_configure)

        # 绑定鼠标滚轮事件
        self._bind_mousewheel()

        # 存储鼠标位置
        self.mouse_in_canvas = False

    def _on_canvas_configure(self, event):
        """Canvas大小变化时，调整内部框架的宽度以填满Canvas"""
        # 设置内部框架的宽度为Canvas的宽度
        self.canvas.itemconfig(self.canvas_window, width=event.width)

    def _bind_mousewheel(self):
        """绑定鼠标滚轮事件"""
        # 绑定到Canvas
        self.canvas.bind("<Enter>", self._on_mouse_enter)
        self.canvas.bind("<Leave>", self._on_mouse_leave)
        # 绑定全局滚轮事件
        self.canvas.bind_all("<MouseWheel>", self._on_mousewheel, add=True)

    def _on_mouse_enter(self, event):
        """鼠标进入Canvas区域"""
        self.mouse_in_canvas = True

    def _on_mouse_leave(self, event):
        """鼠标离开Canvas区域"""
        self.mouse_in_canvas = False

    def _on_mousewheel(self, event):
        """鼠标滚轮事件处理"""
        # 检查鼠标是否在Canvas区域内
        widget = event.widget
        while widget:
            if widget == self.canvas:
                # 滚动Canvas
                self.canvas.yview_scroll(int(-1 * (event.delta / 120)), "units")
                break
            widget = widget.master

    def _on_frame_configure(self, event=None):
        """内部框架大小变化时更新Canvas滚动区域"""
        self.canvas.configure(scrollregion=self.canvas.bbox("all"))

    def get_inner_frame(self) -> ttk.Frame:
        """获取内部框架"""
        return self.inner_frame

    def update_scroll_region(self):
        """更新滚动区域"""
        self.canvas.configure(scrollregion=self.canvas.bbox("all"))

    def bind_configure(self, callback):
        """绑定内部框架配置变化事件"""
        self.inner_frame.bind("<Configure>", lambda e: callback())


# 主应用程序
class RadarConfigGenerator:
    """主应用程序类"""
    def __init__(self, root):
        self.root = root
        self.title = f"广州市丰海科技股份有限公司 - 隔空科技毫米波雷达(AT2410/AT6010)波形配置工具({VERSION} - {VERSION_TIMESTAMP}) @ {AUTHOR}"
        self.root.title(self.title)
        self.root.geometry(f"{GUI_WIDTH}x{GUI_HEIGHT}")
        self.root.resizable(True, True)

        # 初始化组件
        self.colors = ThemeManager.apply_theme(self.root)
        self.ui_factory = UIFactory(self.colors)
        self.calc_engine = CalculationEngine()
        self.waveform_drawer = WaveformDrawer(self.colors)

        # 参数模型
        self.params = RadarParameters()
        self.calc_values = CalculatedValues()

        # UI变量
        self._init_ui_variables()

        # 窗口引用
        self.waveform_window = None
        self.waveform_canvas = None

        # 配置文件路径
        self._setup_config_file()

        # 注册验证命令
        self._register_validation_commands()

        # 创建主容器(在创建UI之前)
        self.main_container = ttk.Frame(self.root)
        self.main_container.pack(fill='both', expand=True, padx=10, pady=5)

        # 创建UI
        self._create_main_layout()

        # 创建状态栏
        self._create_status_bar()

        # 绑定事件
        self._bind_events()

        # 加载保存的参数
        self._load_parameters()

        # 初始计算
        self._update_calculated_values()

        # 初始更新状态栏
        self._update_status_warnings()

        # 窗口关闭处理
        self.root.protocol("WM_DELETE_WINDOW", self._on_main_window_close)

    def _init_ui_variables(self):
        """初始化UI变量"""
        # 基本配置
        self.radar_model_var = tk.StringVar(value=self.params.radar_model)
        self.tx_gain_var = tk.StringVar(value=self.params.tx_gain)
        self.rx_num_var = tk.StringVar(value=self.params.rx_num)
        self.adc_rate_var = tk.StringVar(value=self.params.adc_rate)

        # 发射配置
        self.tx_config_num_var = tk.IntVar(value=self.params.tx_config_num)
        self.current_tx_id_var = tk.IntVar(value=self.params.current_tx_id)
        # 8个发射配置的变量
        self.tx_channel_id_vars = [tk.IntVar(value=cfg.channel_id) for cfg in self.params.tx_configs]
        self.tx_phase_modulation_vars = [tk.StringVar(value=cfg.phase_modulation) for cfg in self.params.tx_configs]
        self.tx_phase_calibration_vars = [tk.StringVar(value=cfg.phase_calibration) for cfg in self.params.tx_configs]

        # 滤波配置
        self.hpf1_gain_var = tk.StringVar(value=self.params.hpf1_gain)
        self.hpf1_corner_var = tk.StringVar(value=self.params.hpf1_corner)
        self.hpf2_gain_var = tk.StringVar(value=self.params.hpf2_gain)
        self.hpf2_corner_var = tk.StringVar(value=self.params.hpf2_corner)
        self.lpf_gain_var = tk.StringVar(value=self.params.lpf_gain)
        self.lpf_corner_var = tk.StringVar(value=self.params.lpf_corner)

        # 功耗控制
        self.power_mode_var = tk.StringVar(value=self.params.power_mode)
        self.chirp_start_offset = tk.IntVar(value=self.params.chirp_start_offset)
        self.chirp_end_offset = tk.IntVar(value=self.params.chirp_end_offset)
        self.frame_gap_offset = tk.IntVar(value=self.params.frame_gap_offset)

        # 采样配置
        self.chirp_size_var = tk.IntVar(value=self.params.chirp_size)
        self.sample_delay_var = tk.IntVar(value=self.params.sample_delay)
        self.filter_delay_var = tk.IntVar(value=self.params.filter_delay)
        self.frame_interval = tk.IntVar(value=self.params.frame_interval)
        self.repeat_times_var = tk.IntVar(value=self.params.repeat_times)
        self.range_bins_var = tk.IntVar(value=self.params.range_bins)
        self.subframe_num_var = tk.IntVar(value=self.params.subframe_num)
        self.current_subframe_id_var = tk.IntVar(value=self.params.current_subframe_id)

        # 8个Chirp的扫频配置变量
        self.chirp_start_freq_vars = [tk.IntVar(value=cfg.start_freq) for cfg in self.params.chirp_configs]
        self.chirp_chirp_num_vars = [tk.IntVar(value=cfg.chirp_num) for cfg in self.params.chirp_configs]
        self.chirp_rise_step_time_vars = [tk.IntVar(value=cfg.rise_step_time) for cfg in self.params.chirp_configs]
        self.chirp_rise_step_freq_vars = [tk.IntVar(value=cfg.rise_step_freq) for cfg in self.params.chirp_configs]
        self.chirp_rise_step_num_vars = [tk.IntVar(value=cfg.rise_step_num) for cfg in self.params.chirp_configs]
        self.chirp_gap_time_vars = [tk.IntVar(value=cfg.gap_time) for cfg in self.params.chirp_configs]

        # 子帧重复配置
        self.subframe_repeat_times_var = tk.IntVar(value=self.params.subframe_repeat_times)
        self.subframe_delay_us_var = tk.IntVar(value=self.params.subframe_delay_us)

        # FFT配置
        self.fft1d_shift_bits_var = tk.IntVar(value=self.params.fft1d_shift_bits)
        self.fft2d_shift_bits_var = tk.IntVar(value=self.params.fft2d_shift_bits)
        self.remove_dc_var = tk.StringVar(value=self.params.remove_dc)

        # 其他
        self.light_speed_var = tk.StringVar(value=self.params.light_speed)
        self.sys_clk_var = tk.StringVar(value=self.params.sys_clk)
        self.auto_update_gap_time = tk.BooleanVar(value=self.params.auto_update_gap_time)
        self.bandwidth_select_var = tk.StringVar(value=self.params.bandwidth_select)

        # 显示变量
        self.repeat_times_display_var = tk.StringVar()
        self.recommended_gap_time_var = tk.StringVar(value="推荐值: -")

        # 计算值变量
        self._init_calc_variables()

        # 为所有chirp配置变量添加trace，使用after延迟绑定避免初始化时触发
        self.root.after(100, self._bind_chirp_config_traces)
        # 绑定发射配置变量
        self._bind_tx_config_traces()

    def _bind_chirp_config_traces(self):
        """绑定chirp配置变量的trace(延迟执行)"""
        for i in range(8):
            self.chirp_start_freq_vars[i].trace_add('write', lambda *args, idx=i: self._update_chirp_config_from_var(idx))
            self.chirp_chirp_num_vars[i].trace_add('write', lambda *args, idx=i: self._update_chirp_config_from_var(idx))
            self.chirp_rise_step_time_vars[i].trace_add('write', lambda *args, idx=i: self._update_chirp_config_from_var(idx))
            self.chirp_rise_step_freq_vars[i].trace_add('write', lambda *args, idx=i: self._update_chirp_config_from_var(idx))
            self.chirp_rise_step_num_vars[i].trace_add('write', lambda *args, idx=i: self._update_chirp_config_from_var(idx))
            self.chirp_gap_time_vars[i].trace_add('write', lambda *args, idx=i: self._update_chirp_config_from_var(idx))

    def _bind_tx_config_traces(self):
        """绑定发射配置变量的trace"""
        for i in range(8):
            self.tx_channel_id_vars[i].trace_add('write', lambda *args, idx=i: self._update_tx_config_from_var(idx))
            self.tx_phase_modulation_vars[i].trace_add('write', lambda *args, idx=i: self._update_tx_config_from_var(idx))
            self.tx_phase_calibration_vars[i].trace_add('write', lambda *args, idx=i: self._update_tx_config_from_var(idx))

    def _update_tx_config_from_var(self, idx: int):
        """从变量更新发射配置到模型"""
        try:
            self.params.tx_configs[idx] = TxConfig(
                channel_id=self.tx_channel_id_vars[idx].get(),
                phase_modulation=self.tx_phase_modulation_vars[idx].get(),
                phase_calibration=self.tx_phase_calibration_vars[idx].get()
            )
        except Exception:
            pass

    def _init_calc_variables(self):
        """初始化计算值变量"""
        self.calc_light_speed = tk.StringVar(value=self.calc_values.light_speed)
        self.calc_sweep_bandwidth = tk.StringVar(value=self.calc_values.sweep_bandwidth)
        self.calc_stop_frequency = tk.StringVar(value=self.calc_values.stop_frequency)
        self.calc_effective_stop_frequency = tk.StringVar(value=self.calc_values.effective_stop_frequency)
        self.effective_bandwidth_var = tk.StringVar(value=self.calc_values.effective_bandwidth)
        self.calc_distance_resolution = tk.StringVar(value=self.calc_values.distance_resolution)
        self.calc_effective_distance_resolution = tk.StringVar(value=self.calc_values.effective_distance_resolution)
        self.calc_sample_time = tk.StringVar(value=self.calc_values.sample_time)
        self.calc_rise_time = tk.StringVar(value=self.calc_values.rise_time)
        self.calc_chirp_period = tk.StringVar(value=self.calc_values.chirp_period)
        self.calc_frame_period = tk.StringVar(value=self.calc_values.frame_period)
        self.calc_min_velocity = tk.StringVar(value=self.calc_values.min_velocity)
        self.calc_max_velocity = tk.StringVar(value=self.calc_values.max_velocity)
        self.calc_max_range = tk.StringVar(value=self.calc_values.max_range)
        self.calc_fft_distance_resolution = tk.StringVar(value=self.calc_values.fft_distance_resolution)
        self.calc_fft_effective_distance_resolution = tk.StringVar(value=self.calc_values.fft_effective_distance_resolution)
        self.calc_fft_operations = tk.StringVar(value=self.calc_values.fft_operations)
        self.calc_fft_time = tk.StringVar(value=self.calc_values.fft_time)
        self.calc_fft1d_time = tk.StringVar(value=self.calc_values.fft1d_time)
        self.calc_sys_clk = tk.StringVar(value=self.calc_values.sys_clk)
        self.calc_chirp_gap_time = tk.StringVar(value=self.calc_values.chirp_gap_time)
        self.calc_max_detection_range = tk.StringVar(value=self.calc_values.max_detection_range)
        self.calc_effective_max_detection_range = tk.StringVar(value=self.calc_values.effective_max_detection_range)
        self.calc_fft_freq_resolution = tk.StringVar(value=self.calc_values.fft_freq_resolution)
        self.calc_adc_bytes = tk.StringVar(value=self.calc_values.adc_bytes)
        self.calc_fft_bytes = tk.StringVar(value=self.calc_values.fft_bytes)

    def _update_chirp_config_from_var(self, idx: int):
        """从变量更新chirp配置到模型"""
        try:
            # 获取值，如果为空或无效则使用默认值
            start_freq = self._safe_get_int(self.chirp_start_freq_vars[idx], ConfigConstants.DEFAULT_CHIRP_CONFIG["start_freq"])
            chirp_num = self._safe_get_int(self.chirp_chirp_num_vars[idx], ConfigConstants.DEFAULT_CHIRP_CONFIG["chirp_num"])
            rise_step_time = self._safe_get_int(self.chirp_rise_step_time_vars[idx], ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_time"])
            rise_step_freq = self._safe_get_int(self.chirp_rise_step_freq_vars[idx], ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_freq"])
            rise_step_num = self._safe_get_int(self.chirp_rise_step_num_vars[idx], ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_num"])
            gap_time = self._safe_get_int(self.chirp_gap_time_vars[idx], ConfigConstants.DEFAULT_CHIRP_CONFIG["gap_time"])

            self.params.chirp_configs[idx] = ChirpConfig(
                start_freq=start_freq,
                chirp_num=chirp_num,
                rise_step_time=rise_step_time,
                rise_step_freq=rise_step_freq,
                rise_step_num=rise_step_num,
                gap_time=gap_time
            )
            # 如果更新的是当前子帧，则重新计算联动数据
            if idx == self.current_subframe_id_var.get():
                self._update_calculated_values()
        except Exception:
            pass

    def _safe_get_int(self, var, default_value: int) -> int:
        """安全获取整数值"""
        try:
            value = var.get()
            if value is None or value == "":
                return default_value
            return int(value)
        except (tk.TclError, ValueError, TypeError):
            return default_value

    def _setup_config_file(self):
        """设置配置文件路径"""
        app_data_dir = os.path.join(os.environ.get('APPDATA', os.path.expanduser('~')), 'AT2410Radar')
        if not os.path.exists(app_data_dir):
            os.makedirs(app_data_dir)
        self.config_file = os.path.join(app_data_dir, "at2410_ramp2.json")

        try:
            program_config = os.path.join(os.path.dirname(os.path.abspath(__file__)), "at2410_ramp2.json")
            if os.path.exists(program_config) and not os.path.exists(self.config_file):
                shutil.copy2(program_config, self.config_file)
        except:
            pass

        # 设置图标
        self._set_icon()

    def _set_icon(self):
        """设置窗口图标"""
        icon_path = self._get_icon_path()
        if icon_path:
            try:
                self.root.iconbitmap(icon_path)
            except:
                pass

    def _get_icon_path(self) -> Optional[str]:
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

    def _register_validation_commands(self):
        """注册验证命令"""
        # 正整数验证
        self.vcmd_positive_int = (self.root.register(self._validate_positive_int), '%P')
        # 帧重复次数验证
        self.vcmd_repeat_times = (self.root.register(self._validate_repeat_times_input), '%P')
        # 距离bin数验证
        self.vcmd_range_bins = (self.root.register(self._validate_range_bins_input), '%P')
        # 子帧延迟验证
        self.vcmd_subframe_delay = (self.root.register(self._validate_subframe_delay_input), '%P')
        # 起始频率验证
        self.vcmd_start_freq = (self.root.register(self._validate_start_freq_input), '%P')

    def _validate_positive_int(self, value: str) -> bool:
        """验证正整数"""
        if value == "" or value == "-":
            return True
        try:
            return int(value) > 0
        except ValueError:
            return False

    def _validate_repeat_times_input(self, value: str) -> bool:
        """验证帧重复次数输入"""
        if value == "":
            return True
        try:
            if value == "永不停止":
                return True
            num = int(value)
            return 1 <= num <= 65536
        except ValueError:
            return False

    def _validate_range_bins_input(self, value: str) -> bool:
        """验证保留距离bin数输入"""
        if value == "":
            return True
        try:
            num = int(value)
            return num >= 1
        except ValueError:
            return False

    def _validate_subframe_delay_input(self, value: str) -> bool:
        """验证子帧间切换时间输入"""
        if value == "":
            return True
        try:
            num = int(value)
            return 0 <= num <= 0xFFFFFFFF
        except ValueError:
            return False

    def _validate_start_freq_input(self, value: str) -> bool:
        """验证起始频率输入"""
        if value == "" or value == "-":
            return True
        try:
            int(value)
            return True
        except ValueError:
            return False

    def _create_status_bar(self):
        """创建状态栏"""
        self.status_frame = tk.Frame(self.root, bg=self.colors['bg'], height=28)
        self.status_frame.pack(side='bottom', fill='x')

        self.status_label = tk.Label(
            self.status_frame, text="就绪", 
            bg=self.colors['bg'], fg=self.colors['text_light'],
            font=('微软雅黑', 9), anchor='w'
        )
        self.status_label.pack(side='left', padx=10, pady=2)

        self.warning_label = tk.Label(
            self.status_frame, text="", 
            bg=self.colors['bg'], fg=self.colors['warning'],
            font=('微软雅黑', 9), anchor='e'
        )
        self.warning_label.pack(side='right', padx=10, pady=2)

    def _update_status_warnings(self, *args):
        """更新状态栏警告"""
        warnings = []

        # 检查起始频率
        try:
            current_chirp = self.params.get_current_chirp_config()
            start_freq = current_chirp.start_freq
            valid, msg = self.calc_engine.is_start_freq_valid(start_freq, self.params.radar_model)
            if not valid:
                warnings.append(msg)
        except (tk.TclError, ValueError):
            pass

        # 检查采样时间是否大于上升扫频时间
        try:
            self._update_params_from_ui()
            exceeds, sample_time, rise_time = self.calc_engine.is_sample_time_exceeds_rise_time(self.params)
            if exceeds:
                warnings.append(f"⚠️ 采样时间 ({sample_time:.3f} μs) > 上升扫频时间 ({rise_time:.3f} μs)")
        except:
            pass

        if warnings:
            self.warning_label.config(text=" | ".join(warnings))
            self.status_label.config(text="⚠️ 存在警告")
        else:
            self.warning_label.config(text="")
            self.status_label.config(text="就绪")

    def _create_main_layout(self):
        """创建主布局 - 使用可滚动框架"""
        # 创建可滚动框架
        self.scroll_frame = ScrollableFrame(self.main_container, self.colors)
        inner_frame = self.scroll_frame.get_inner_frame()

        # 创建底部按钮区域
        self.bottom_container = ttk.Frame(self.main_container)
        self.bottom_container.pack(fill='x', pady=8)

        # 创建各个配置面板
        self._create_basic_config_panel(inner_frame)
        self._create_tx_config_panel(inner_frame)
        self._create_filter_config_panel(inner_frame)
        self._create_power_control_panel(inner_frame)
        self._create_sample_config_panel(inner_frame)
        self._create_chirp_config_panel(inner_frame)
        self._create_display_panel(inner_frame)

        # 创建底部按钮
        self._create_bottom_buttons()

    def _update_filter_options(self):
        """根据雷达模型更新滤波器选项"""
        radar_model = self.radar_model_var.get()
        model_config = ConfigConstants.RADAR_MODEL_CONFIG.get(radar_model)

        if model_config:
            # 更新HPF截止频率选项
            corner_options = model_config["corner_freq_display"]
            if hasattr(self, 'hpf1_corner_combo'):
                self.hpf1_corner_combo['values'] = corner_options
            if hasattr(self, 'hpf2_corner_combo'):
                self.hpf2_corner_combo['values'] = corner_options

            # 如果当前值不在选项中，重置为第一个
            if self.hpf1_corner_var.get() not in corner_options:
                self.hpf1_corner_var.set(corner_options[0])
            if self.hpf2_corner_var.get() not in corner_options:
                self.hpf2_corner_var.set(corner_options[0])

            # 更新LPF增益选项
            lpf_options = model_config["lpf_gain_display"]
            if hasattr(self, 'lpf_gain_combo'):
                self.lpf_gain_combo['values'] = lpf_options
            
            if self.lpf_gain_var.get() not in lpf_options:
                self.lpf_gain_var.set(lpf_options[0])

    def _on_radar_model_changed(self, *args):
        """雷达模型变化时的回调"""
        radar_model = self.radar_model_var.get()
        model_config = ConfigConstants.RADAR_MODEL_CONFIG.get(radar_model, ConfigConstants.RADAR_MODEL_CONFIG["AT2410"])

        # 更新起始频率范围显示(在状态栏中会体现)
        self._update_status_warnings()

        # 更新ADC采样率选项
        adc_options = model_config["adc_rate_display"]
        if hasattr(self, 'adc_rate_combo'):
            self.adc_rate_combo['values'] = adc_options

        # 如果当前ADC采样率不在新选项中，设置为第一个选项
        current_adc = self.adc_rate_var.get()
        if current_adc not in adc_options:
            self.adc_rate_var.set(adc_options[0])

        # 更新系统主频选项
        sys_clk_options = model_config["sys_clk_display"]
        if hasattr(self, 'sys_clk_combo'):
            self.sys_clk_combo['values'] = sys_clk_options

        # 如果当前系统主频不在新选项中，设置为第一个选项
        current_sys_clk = self.sys_clk_var.get()
        if current_sys_clk not in sys_clk_options:
            self.sys_clk_var.set(sys_clk_options[0])

        # 更新TX增益选项
        tx_options = model_config["tx_gain_display"]
        if hasattr(self, 'tx_gain_combo'):
            self.tx_gain_combo['values'] = tx_options
        if self.tx_gain_var.get() not in tx_options:
            self.tx_gain_var.set(tx_options[0])

        # 更新滤波器选项
        self._update_filter_options()

        # 更新参数模型中的雷达模型
        self.params.radar_model = radar_model

        # 重新计算所有值
        self._update_calculated_values()

    def _create_basic_config_panel(self, parent):
        """创建基本配置面板"""
        frame = ttk.LabelFrame(parent, text="📡 基本配置", padding=8)
        frame.pack(fill='x', pady=(0, 5))

        content = ttk.Frame(frame)
        content.pack(fill='x', expand=True)
        for i in range(4):
            content.columnconfigure(i, weight=1, uniform='basic')

        # TX增益 - 保存combobox引用
        tx_gain_frame = self.ui_factory.create_labeled_combobox(
            content, "发射增益:", self.tx_gain_var, 
            ConfigConstants.RADAR_MODEL_CONFIG["AT2410"]["tx_gain_display"], width=12, label_width=10, bold=True
        )
        tx_gain_frame.grid(row=0, column=0, sticky='ew', padx=(0, 10))
        # 获取Combobox引用
        for child in tx_gain_frame.winfo_children():
            if isinstance(child, ttk.Combobox):
                self.tx_gain_combo = child
                break

        # RX数量
        self.ui_factory.create_labeled_combobox(
            content, "接收天线数:", self.rx_num_var,
            ConfigConstants.RX_NUM_DISPLAY, width=12, label_width=10, bold=True
        ).grid(row=0, column=1, sticky='ew', padx=(0, 10))

        # ADC采样率 - 保存引用以便动态更新选项
        adc_frame = self.ui_factory.create_labeled_combobox(
            content, "ADC采样率:", self.adc_rate_var,
            ConfigConstants.RADAR_MODEL_CONFIG["AT2410"]["adc_rate_display"], width=12, label_width=10, bold=True
        )
        adc_frame.grid(row=0, column=2, sticky='ew', padx=(0, 10))
        # 获取Combobox引用
        for child in adc_frame.winfo_children():
            if isinstance(child, ttk.Combobox):
                self.adc_rate_combo = child
                break

        # 扫频带宽选择
        self.ui_factory.create_labeled_combobox(
            content, "配置带宽选择:", self.bandwidth_select_var,
            ConfigConstants.BANDWIDTH_SELECT_DISPLAY, width=10, label_width=12, bold=True
        ).grid(row=0, column=3, sticky='ew')

        # FFT1D右移位数
        self.ui_factory.create_labeled_combobox(
            content, "1阶右移位数:", self.fft1d_shift_bits_var,
            ConfigConstants.FFT_SHIFT_OPTIONS, width=12, label_width=10, bold=True
        ).grid(row=1, column=0, sticky='ew', padx=(0, 10), pady=5)

        # FFT2D右移位数
        self.ui_factory.create_labeled_combobox(
            content, "2阶右移位数:", self.fft2d_shift_bits_var,
            ConfigConstants.FFT_SHIFT_OPTIONS, width=12, label_width=10, bold=True
        ).grid(row=1, column=1, sticky='ew', padx=(0, 10), pady=5)

        # FFT去直流
        self.ui_factory.create_labeled_combobox(
            content, "硬件去直流:", self.remove_dc_var,
            ConfigConstants.REMOVE_DC_DISPLAY, width=12, label_width=10, bold=True
        ).grid(row=1, column=2, sticky='ew', padx=(0, 10), pady=2)

        # 选择雷达模型
        radar_model_frame = self.ui_factory.create_labeled_combobox(
            content, "选择雷达模型:", self.radar_model_var,
            ConfigConstants.RADAR_MODEL_DISPLAY, width=10, label_width=12, bold=True
        )
        radar_model_frame.grid(row=1, column=3, sticky='ew', pady=2)

        # 绑定雷达模型变化事件
        self.radar_model_var.trace_add('write', self._on_radar_model_changed)

    def _create_tx_config_panel(self, parent):
        """创建发射配置面板"""
        frame = ttk.LabelFrame(parent, text="📡 发射配置", padding=8)
        self.tx_config_frame = frame
        frame.pack(fill='x', pady=(0, 5))

        # 创建一个容器框架来放置动态内容
        self.tx_config_content = ttk.Frame(frame)
        self.tx_config_content.pack(fill='x', expand=True)

        # 初始化发射配置UI
        self._create_tx_config_widgets()

        # 绑定发射配置数量变化事件
        self.tx_config_num_var.trace_add('write', self._on_tx_config_num_changed)
        # 绑定当前发射配置变化事件
        self.current_tx_id_var.trace_add('write', self._on_current_tx_id_changed)

    def _create_tx_config_widgets(self):
        """创建发射配置输入框"""
        # 清空原有内容
        for widget in self.tx_config_content.winfo_children():
            widget.destroy()

        content = self.tx_config_content
        for i in range(5):
            content.columnconfigure(i, weight=1, uniform='tx')

        label_width = 12

        # 第一行：发射配置数、当前发射配置、信道编号、相位调制、相位校准
        # 第一列：发射配置数
        tx_config_num_frame = ttk.Frame(content)
        tx_config_num_frame.grid(row=0, column=0, sticky='ew', padx=(0, 10), pady=2)
        ttk.Label(tx_config_num_frame, text="发射配置总数:", font=('微软雅黑', 9, 'bold'), 
                 width=label_width, anchor='w').pack(side='left')
        self.tx_config_num_combo = ttk.Combobox(
            tx_config_num_frame, textvariable=self.tx_config_num_var,
            values=ConfigConstants.TX_CONFIG_NUM_OPTIONS, state="readonly", width=10
        )
        self.tx_config_num_combo.pack(side='left', padx=5, expand=True, fill='x')

        # 第二列：当前发射配置
        current_tx_frame = ttk.Frame(content)
        current_tx_frame.grid(row=0, column=1, sticky='ew', padx=(0, 10), pady=2)
        ttk.Label(current_tx_frame, text="当前发射配置:", font=('微软雅黑', 9, 'bold'),
                 width=label_width, anchor='w').pack(side='left')
        self.current_tx_id_combo = ttk.Combobox(
            current_tx_frame, textvariable=self.current_tx_id_var,
            state="readonly", width=10
        )
        self.current_tx_id_combo.pack(side='left', padx=5, expand=True, fill='x')

        # 第三列：信道编号
        channel_id_frame = ttk.Frame(content)
        channel_id_frame.grid(row=0, column=2, sticky='ew', padx=(0, 10), pady=2)
        ttk.Label(channel_id_frame, text="信道通道编号:", font=('微软雅黑', 9, 'bold'),
                 width=label_width, anchor='w').pack(side='left')
        self.channel_id_combo = ttk.Combobox(
            channel_id_frame, values=ConfigConstants.CHANNEL_ID_OPTIONS, state="readonly", width=10
        )
        self.channel_id_combo.pack(side='left', padx=5, expand=True, fill='x')

        # 第四列：相位调制
        phase_mod_frame = ttk.Frame(content)
        phase_mod_frame.grid(row=0, column=3, sticky='ew', padx=(0, 10), pady=2)
        ttk.Label(phase_mod_frame, text="相位调制模式:", font=('微软雅黑', 9, 'bold'),
                 width=label_width, anchor='w').pack(side='left')
        self.phase_mod_combo = ttk.Combobox(
            phase_mod_frame, textvariable=tk.StringVar(),
            values=ConfigConstants.PHASE_MODULATION_DISPLAY, state="readonly", width=12
        )
        self.phase_mod_combo.pack(side='left', padx=5, expand=True, fill='x')

        # 第五列：相位校准
        phase_cal_frame = ttk.Frame(content)
        phase_cal_frame.grid(row=0, column=4, sticky='ew', pady=2)
        ttk.Label(phase_cal_frame, text="相位校准开始:", font=('微软雅黑', 9, 'bold'),
                 width=label_width, anchor='w').pack(side='left')
        self.phase_cal_combo = ttk.Combobox(
            phase_cal_frame, textvariable=tk.StringVar(),
            values=ConfigConstants.PHASE_CALIBRATION_DISPLAY, state="readonly", width=12
        )
        self.phase_cal_combo.pack(side='left', padx=5, expand=True, fill='x')

        # 初始化选项并绑定
        self._update_tx_id_options()
        self._rebind_tx_config_widgets()

    def _update_tx_id_options(self):
        """根据发射配置数量更新当前发射配置的选项"""
        tx_config_num = self.tx_config_num_var.get()
        options = list(range(tx_config_num))
        self.current_tx_id_combo['values'] = options

        # 如果当前配置ID超出范围，自动调整
        current_id = self.current_tx_id_var.get()
        if current_id >= tx_config_num:
            self.current_tx_id_var.set(0)

    def _on_tx_config_num_changed(self, *args):
        """发射配置数量变化时的回调"""
        self._update_tx_id_options()
        self._rebind_tx_config_widgets()
        self._save_parameters()

    def _on_current_tx_id_changed(self, *args):
        """当前发射配置变化时的回调"""
        self._rebind_tx_config_widgets()

    def _rebind_tx_config_widgets(self, *args):
        """重新绑定发射配置输入框的变量到当前选中的发射配置"""
        current_id = self.current_tx_id_var.get()

        # 重新绑定变量
        self.channel_id_combo.config(textvariable=self.tx_channel_id_vars[current_id])
        self.phase_mod_combo.config(textvariable=self.tx_phase_modulation_vars[current_id])
        self.phase_cal_combo.config(textvariable=self.tx_phase_calibration_vars[current_id])

        # 更新面板标题
        self.tx_config_frame.config(text=f"📡 发射配置 @ 配置🔴[{current_id}]🔴")

    def _create_filter_config_panel(self, parent):
        """创建滤波配置面板"""
        frame = ttk.LabelFrame(parent, text="🔮 滤波配置", padding=8)
        frame.pack(fill='x', pady=5)

        content = ttk.Frame(frame)
        content.pack(fill='x', expand=True)
        for i in range(3):
            content.columnconfigure(i, weight=1, uniform='filter')

        # HPF1
        hpf1_frame = ttk.Frame(content)
        hpf1_frame.grid(row=0, column=0, sticky='ew', padx=(0, 10))
        tk.Label(hpf1_frame, text="高通滤波器1", bg=self.colors['frame_bg'], 
                fg=self.colors['accent_dark'], font=('微软雅黑', 9, 'bold')).pack(anchor='w', pady=(0, 2))

        hpf1_row = ttk.Frame(hpf1_frame)
        hpf1_row.pack(fill='x')
        ttk.Label(hpf1_row, text="增益:", font=('微软雅黑', 8), width=4, anchor='w').pack(side='left')
        ttk.Combobox(hpf1_row, textvariable=self.hpf1_gain_var, 
                    values=ConfigConstants.HPF1_GAIN_DISPLAY, state="readonly", width=12).pack(side='left', padx=(0, 5))
        ttk.Label(hpf1_row, text="截止:", font=('微软雅黑', 8), width=4, anchor='w').pack(side='left')
        # 保存combobox引用
        self.hpf1_corner_combo = ttk.Combobox(hpf1_row, textvariable=self.hpf1_corner_var,
                    values=ConfigConstants.RADAR_MODEL_CONFIG["AT2410"]["corner_freq_display"], 
                    state="readonly", width=12)
        self.hpf1_corner_combo.pack(side='left')

        # HPF2
        hpf2_frame = ttk.Frame(content)
        hpf2_frame.grid(row=0, column=1, sticky='ew', padx=(0, 10))
        tk.Label(hpf2_frame, text="高通滤波器2", bg=self.colors['frame_bg'],
                fg=self.colors['accent_dark'], font=('微软雅黑', 9, 'bold')).pack(anchor='w', pady=(0, 2))

        hpf2_row = ttk.Frame(hpf2_frame)
        hpf2_row.pack(fill='x')
        ttk.Label(hpf2_row, text="增益:", font=('微软雅黑', 8), width=4, anchor='w').pack(side='left')
        ttk.Combobox(hpf2_row, textvariable=self.hpf2_gain_var,
                    values=ConfigConstants.HPF2_GAIN_DISPLAY, state="readonly", width=12).pack(side='left', padx=(0, 5))
        ttk.Label(hpf2_row, text="截止:", font=('微软雅黑', 8), width=4, anchor='w').pack(side='left')
        # 保存combobox引用
        self.hpf2_corner_combo = ttk.Combobox(hpf2_row, textvariable=self.hpf2_corner_var,
                    values=ConfigConstants.RADAR_MODEL_CONFIG["AT2410"]["corner_freq_display"], 
                    state="readonly", width=12)
        self.hpf2_corner_combo.pack(side='left')

        # LPF
        lpf_frame = ttk.Frame(content)
        lpf_frame.grid(row=0, column=2, sticky='ew')
        tk.Label(lpf_frame, text="低通滤波器", bg=self.colors['frame_bg'],
                fg=self.colors['accent_dark'], font=('微软雅黑', 9, 'bold')).pack(anchor='w', pady=(0, 2))

        lpf_row = ttk.Frame(lpf_frame)
        lpf_row.pack(fill='x')
        ttk.Label(lpf_row, text="增益:", font=('微软雅黑', 8), width=4, anchor='w').pack(side='left')
        # 保存combobox引用
        self.lpf_gain_combo = ttk.Combobox(lpf_row, textvariable=self.lpf_gain_var,
                    values=ConfigConstants.RADAR_MODEL_CONFIG["AT2410"]["lpf_gain_display"], 
                    state="readonly", width=12)
        self.lpf_gain_combo.pack(side='left', padx=(0, 5))
        ttk.Label(lpf_row, text="截止:", font=('微软雅黑', 8), width=4, anchor='w').pack(side='left')
        ttk.Combobox(lpf_row, textvariable=self.lpf_corner_var,
                    values=ConfigConstants.LPF_CORNER_FREQ_DISPLAY, state="readonly", width=12).pack(side='left')

    def _create_power_control_panel(self, parent):
        """创建功耗控制面板"""
        frame = ttk.LabelFrame(parent, text="⚡ 功耗控制", padding=8)
        frame.pack(fill='x', pady=5)

        content = ttk.Frame(frame)
        content.pack(fill='x', expand=True)
        for i in range(4):
            content.columnconfigure(i, weight=1, uniform='power')

        label_width = 16

        # 功耗控制方式
        self.ui_factory.create_labeled_combobox(
            content, "功耗控制方式:", self.power_mode_var,
            ConfigConstants.POWER_MODE_DISPLAY, width=14, label_width=label_width, bold=True
        ).grid(row=0, column=0, sticky='ew', padx=(0, 10), pady=2)

        # 第二chirp起始偏移
        self.ui_factory.create_labeled_entry(
            content, "第二chirp起始偏移:", self.chirp_start_offset,
            width=14, label_width=label_width, bold=True, validation_command=self.vcmd_positive_int
        ).grid(row=0, column=1, sticky='ew', padx=(0, 10), pady=2)

        # 首个chirp结束偏移
        self.ui_factory.create_labeled_entry(
            content, "首个chirp结束偏移:", self.chirp_end_offset,
            width=14, label_width=label_width, bold=True, validation_command=self.vcmd_positive_int
        ).grid(row=0, column=2, sticky='ew', padx=(0, 10), pady=2)

        # 帧空闲偏移
        self.ui_factory.create_labeled_entry(
            content, "帧空闲偏移:", self.frame_gap_offset,
            width=14, label_width=label_width, bold=True, validation_command=self.vcmd_positive_int
        ).grid(row=0, column=3, sticky='ew', pady=2)

    def _create_sample_config_panel(self, parent):
        """创建采样配置面板"""
        frame = ttk.LabelFrame(parent, text="💾 采样配置", padding=8)
        frame.pack(fill='x', pady=5)

        content = ttk.Frame(frame)
        content.pack(fill='x', expand=True)
        for i in range(4):
            content.columnconfigure(i, weight=1, uniform='sample')

        label_width = 14

        # 采样点数
        self.ui_factory.create_labeled_combobox(
            content, "采样点数:", self.chirp_size_var,
            ConfigConstants.CHIRP_SIZE_OPTIONS, width=12, label_width=label_width, bold=True
        ).grid(row=0, column=0, sticky='ew', padx=(0, 10), pady=2)

        # 保留距离bin数
        self.ui_factory.create_labeled_entry(
            content, "保留距离bin数:", self.range_bins_var,
            width=12, label_width=label_width, bold=True, validation_command=self.vcmd_range_bins
        ).grid(row=0, column=1, sticky='ew', padx=(0, 10), pady=2)

        # 采样延迟
        self.ui_factory.create_labeled_combobox(
            content, "采样延迟:", self.sample_delay_var,
            ConfigConstants.DELAY_OPTIONS, width=12, label_width=label_width, bold=True
        ).grid(row=0, column=2, sticky='ew', padx=(0, 10), pady=2)

        # 过滤延迟
        self.ui_factory.create_labeled_combobox(
            content, "过滤延迟:", self.filter_delay_var,
            ConfigConstants.DELAY_OPTIONS, width=12, label_width=label_width, bold=True
        ).grid(row=0, column=3, sticky='ew', pady=2)

        # 发波帧间隔时间
        self.ui_factory.create_labeled_entry(
            content, "发波帧间隔时间(us):", self.frame_interval,
            width=12, label_width=label_width, bold=True, validation_command=self.vcmd_positive_int
        ).grid(row=1, column=0, sticky='ew', padx=(0, 10), pady=2)

        # 帧发射次数
        frame2_1 = ttk.Frame(content)
        frame2_1.grid(row=1, column=1, sticky='ew', padx=(0, 10), pady=2)
        ttk.Label(frame2_1, text="帧发射次数:", font=('微软雅黑', 9, 'bold'), 
                 width=label_width, anchor='w').pack(side='left')

        repeat_times_entry = ttk.Entry(frame2_1, textvariable=self.repeat_times_display_var, width=12)
        repeat_times_entry.pack(side='left', padx=5, expand=True, fill='x')

        self._bind_repeat_times_events(repeat_times_entry)
        self._update_repeat_times_display()
        self.repeat_times_var.trace_add('write', lambda *args: self._update_repeat_times_display())

        # 子帧数量
        subframe_num_combo_frame = self.ui_factory.create_labeled_combobox(
            content, "子帧数量:", self.subframe_num_var,
            ConfigConstants.SUBFRAME_NUM_OPTIONS, width=12, label_width=label_width, bold=True
        )
        subframe_num_combo_frame.grid(row=1, column=2, sticky='ew', padx=(0, 10), pady=2)

        # 配置子帧号
        self._create_current_subframe_id_control(content, label_width)

        # 子帧重复次数
        self.ui_factory.create_labeled_combobox(
            content, "子帧重复次数:", self.subframe_repeat_times_var,
            ConfigConstants.SUBFRAME_REPEAT_OPTIONS, width=12, label_width=label_width, bold=True
        ).grid(row=2, column=0, sticky='ew', padx=(0, 10), pady=2)

        # 子帧间切换时间
        self.ui_factory.create_labeled_entry(
            content, "子帧间切换时间(us):", self.subframe_delay_us_var,
            width=12, label_width=label_width, bold=True, validation_command=self.vcmd_subframe_delay
        ).grid(row=2, column=1, sticky='ew', padx=(0, 10), pady=2)

        # 绑定子帧数量变化事件
        self.subframe_num_var.trace_add('write', self._on_subframe_num_changed)

    def _create_current_subframe_id_control(self, parent, label_width: int):
        """创建配置子帧号控件"""
        frame = ttk.Frame(parent)
        frame.grid(row=1, column=3, sticky='ew', pady=2)

        label = ttk.Label(frame, text="扫频配置子帧:", font=('微软雅黑', 9, 'bold'), width=label_width, anchor='w')
        label.pack(side='left')

        # 创建下拉框，初始值根据子帧数量动态生成
        self.current_subframe_id_combo = ttk.Combobox(
            frame, textvariable=self.current_subframe_id_var, 
            state="readonly", width=12
        )
        self.current_subframe_id_combo.pack(side='left', padx=5, expand=True, fill='x')

        # 绑定子帧号变化事件
        self.current_subframe_id_var.trace_add('write', self._on_current_subframe_id_changed)

        # 初始化子帧号选项
        self._update_subframe_id_options()

    def _update_subframe_id_options(self):
        """根据子帧数量更新配置子帧号的选项"""
        subframe_num = self.subframe_num_var.get()
        # 生成可选的子帧号列表 [0, 1, ..., subframe_num-1]
        options = list(range(subframe_num))
        self.current_subframe_id_combo['values'] = options

        # 如果配置子帧号超出范围，自动调整
        current_id = self.current_subframe_id_var.get()
        if current_id >= subframe_num:
            self.current_subframe_id_var.set(0)

    def _on_subframe_num_changed(self, *args):
        """子帧数量变化时的回调"""
        self._update_subframe_id_options()
        self._update_calculated_values()

    def _on_current_subframe_id_changed(self, *args):
        """当前配置子帧号变化时的回调"""
        # 重新绑定输入框变量
        self._rebind_chirp_config_widgets()
        # 重绘波形
        self._draw_waveform()
        # 更新计算值
        self._update_calculated_values()

    def _bind_repeat_times_events(self, entry):
        """绑定帧重复次数输入框事件"""
        def on_focus_out(event):
            display_text = self.repeat_times_display_var.get().strip()
            if display_text == "永不停止":
                self.repeat_times_var.set(65536)
            else:
                try:
                    value = int(display_text)
                    if 1 <= value <= 65536:
                        self.repeat_times_var.set(value)
                    else:
                        self._update_repeat_times_display()
                except ValueError:
                    self._update_repeat_times_display()

        def on_focus_in(event):
            current_value = self.repeat_times_var.get()
            self.repeat_times_display_var.set("65536" if current_value == 65536 else str(current_value))

        def on_key_release(event):
            current_text = self.repeat_times_display_var.get()
            if current_text and not current_text.isdigit():
                self._update_repeat_times_display()

        entry.bind("<FocusOut>", on_focus_out)
        entry.bind("<FocusIn>", on_focus_in)
        entry.bind("<KeyRelease>", on_key_release)
        entry.bind("<Return>", on_focus_out)

    def _update_repeat_times_display(self):
        """更新帧重复次数显示"""
        current_value = self.repeat_times_var.get()
        self.repeat_times_display_var.set("永不停止" if current_value == 65536 else str(current_value))

    def _create_chirp_config_panel(self, parent):
        """创建扫频配置面板"""
        frame = ttk.LabelFrame(parent, text=f"💹 扫频配置 - 子帧{self.current_subframe_id_var.get()}配置", padding=8)
        self.chirp_config_frame = frame
        frame.pack(fill='x', pady=5)

        # 创建一个容器框架来放置动态内容
        self.chirp_config_content = ttk.Frame(frame)
        self.chirp_config_content.pack(fill='x', expand=True)

        # 初始化时创建一次输入框，后续通过更新变量引用来切换
        self._create_chirp_config_widgets()

        # 绑定子帧号变化事件，动态更新输入框的变量引用
        self.current_subframe_id_var.trace_add('write', self._rebind_chirp_config_widgets)

    def _create_chirp_config_widgets(self):
        """创建扫频配置输入框(只创建一次，后续通过重新绑定变量来切换)"""
        # 清空原有内容
        for widget in self.chirp_config_content.winfo_children():
            widget.destroy()

        content = self.chirp_config_content
        for i in range(4):
            content.columnconfigure(i, weight=1, uniform='chirp')

        label_width = 15

        # 创建输入框，但先绑定到临时的变量，后续会重新绑定
        current_id = self.current_subframe_id_var.get()

        # ========== 第一行 ==========
        # 第一列：上升单步持续节拍
        rise_step_time_frame = ttk.Frame(content)
        rise_step_time_frame.grid(row=0, column=0, sticky='ew', padx=(0, 10), pady=2)
        ttk.Label(rise_step_time_frame, text="上升单步持续节拍:", font=('微软雅黑', 9, 'bold'), width=label_width, anchor='w').pack(side='left')
        self.rise_step_time_entry = ttk.Entry(rise_step_time_frame, width=12, validate='key', validatecommand=self.vcmd_positive_int)
        self.rise_step_time_entry.pack(side='left', padx=5, expand=True, fill='x')

        # 第二列：上升扫频步长
        rise_step_freq_frame = ttk.Frame(content)
        rise_step_freq_frame.grid(row=0, column=1, sticky='ew', padx=(0, 10), pady=2)
        ttk.Label(rise_step_freq_frame, text="上升扫频步长(kHz):", font=('微软雅黑', 9, 'bold'), width=label_width, anchor='w').pack(side='left')
        self.rise_step_freq_entry = ttk.Entry(rise_step_freq_frame, width=12, validate='key', validatecommand=self.vcmd_positive_int)
        self.rise_step_freq_entry.pack(side='left', padx=5, expand=True, fill='x')

        # 第三列：上升扫频步数
        rise_step_num_frame = ttk.Frame(content)
        rise_step_num_frame.grid(row=0, column=2, sticky='ew', padx=(0, 10), pady=2)
        ttk.Label(rise_step_num_frame, text="上升扫频步数:", font=('微软雅黑', 9, 'bold'), width=label_width, anchor='w').pack(side='left')
        self.rise_step_num_entry = ttk.Entry(rise_step_num_frame, width=12, validate='key', validatecommand=self.vcmd_positive_int)
        self.rise_step_num_entry.pack(side='left', padx=5, expand=True, fill='x')

        # 第四列：chirp空闲节拍数
        gap_time_frame = ttk.Frame(content)
        gap_time_frame.grid(row=0, column=3, sticky='ew', pady=2)
        ttk.Label(gap_time_frame, text="chirp空闲节拍数:", font=('微软雅黑', 9, 'bold'), width=label_width, anchor='w').pack(side='left')
        self.gap_time_entry = ttk.Entry(gap_time_frame, width=12, validate='key', validatecommand=self.vcmd_positive_int)
        self.gap_time_entry.pack(side='left', padx=5, expand=True, fill='x')

        # ========== 第二行 ==========
        # 第一列：起始频率
        frame_start_freq = ttk.Frame(content)
        frame_start_freq.grid(row=1, column=0, sticky='ew', padx=(0, 10), pady=2)
        ttk.Label(frame_start_freq, text="起始频率(MHz):", font=('微软雅黑', 9, 'bold'), width=label_width, anchor='w').pack(side='left')
        self.start_freq_entry = ttk.Entry(frame_start_freq, width=12, validate='key', validatecommand=self.vcmd_start_freq)
        self.start_freq_entry.pack(side='left', padx=5, expand=True, fill='x')
        self.start_freq_entry.bind('<FocusOut>', self._on_start_freq_focus_out)

        # 第二列：chirp数量
        chirp_num_frame = ttk.Frame(content)
        chirp_num_frame.grid(row=1, column=1, sticky='ew', padx=(0, 10), pady=2)
        ttk.Label(chirp_num_frame, text="chirp数量:", font=('微软雅黑', 9, 'bold'), width=label_width, anchor='w').pack(side='left')
        self.chirp_num_combo = ttk.Combobox(chirp_num_frame, values=[str(v) for v in ConfigConstants.CHIRP_NUM_OPTIONS], state="readonly", width=12)
        self.chirp_num_combo.pack(side='left', padx=5, expand=True, fill='x')

        # 初始绑定变量
        self._rebind_chirp_config_widgets()

        # 绑定事件
        self.chirp_size_var.trace_add('write', self._on_chirp_size_changed)

    def _rebind_chirp_config_widgets(self, *args):
        """重新绑定扫频配置输入框的变量到当前选中的子帧"""
        current_id = self.current_subframe_id_var.get()

        # 重新绑定变量
        # 起始频率
        self.start_freq_entry.config(textvariable=self.chirp_start_freq_vars[current_id])

        # chirp数量
        self.chirp_num_combo.config(textvariable=self.chirp_chirp_num_vars[current_id])

        # 上升单步持续节拍
        self.rise_step_time_entry.config(textvariable=self.chirp_rise_step_time_vars[current_id])

        # 上升扫频步长
        self.rise_step_freq_entry.config(textvariable=self.chirp_rise_step_freq_vars[current_id])

        # 上升扫频步数
        self.rise_step_num_entry.config(textvariable=self.chirp_rise_step_num_vars[current_id])

        # chirp空闲节拍数
        self.gap_time_entry.config(textvariable=self.chirp_gap_time_vars[current_id])

        # 更新面板标题
        self.chirp_config_frame.config(text=f"💹 扫频配置 @ 子帧🔴[{current_id}]🔴配置")

    def _on_start_freq_focus_out(self, event):
        """起始频率失去焦点时验证并警告"""
        current_id = self.current_subframe_id_var.get()
        try:
            value = self.chirp_start_freq_vars[current_id].get()
            valid, msg = self.calc_engine.is_start_freq_valid(value, self.params.radar_model)
            if not valid:
                messagebox.showwarning("⚠️ 参数警告", msg)
                # 自动修正到边界值
                model_config = ConfigConstants.RADAR_MODEL_CONFIG.get(self.params.radar_model, ConfigConstants.RADAR_MODEL_CONFIG["AT2410"])
                if value < model_config["start_freq_min"]:
                    self.chirp_start_freq_vars[current_id].set(model_config["start_freq_min"])
                elif value > model_config["start_freq_max"]:
                    self.chirp_start_freq_vars[current_id].set(model_config["start_freq_max"])
        except (tk.TclError, ValueError):
            pass

    def _on_chirp_size_changed(self, *args):
        """采样点数变化时调整保留距离bin数"""
        chirp_size = self.chirp_size_var.get()
        if self.range_bins_var.get() > chirp_size:
            self.range_bins_var.set(chirp_size)

    def _create_display_panel(self, parent):
        """创建联动数据面板"""
        frame = ttk.LabelFrame(parent, text="📊 联动数据", padding=8)
        frame.pack(fill='x', pady=(5, 0))

        content = ttk.Frame(frame)
        content.pack(fill='x', expand=True, padx=5, pady=2)
        for i in range(4):
            content.columnconfigure(i, weight=1, uniform='visual')

        label_width = 15

        # 第一行：光速、扫频带宽、停止频率、距离分辨率
        self.ui_factory.create_labeled_combobox(
            content, "光速(m/s):", self.light_speed_var,
            ConfigConstants.LIGHT_SPEED_DISPLAY, width=18, label_width=label_width, bold=True
        ).grid(row=0, column=0, sticky='ew', pady=2)

        self.ui_factory.create_dual_display(
            content, "扫频带宽(MHz):", self.calc_sweep_bandwidth, self.effective_bandwidth_var,
            label_width=label_width
        ).grid(row=0, column=1, sticky='ew', pady=2)

        self.ui_factory.create_dual_display(
            content, "停止频率(MHz):", self.calc_stop_frequency, self.calc_effective_stop_frequency,
            label_width=label_width
        ).grid(row=0, column=2, sticky='ew', pady=2)

        self.ui_factory.create_dual_display(
            content, "距离分辨率(m):", self.calc_distance_resolution, self.calc_effective_distance_resolution,
            label_width=label_width
        ).grid(row=0, column=3, sticky='ew', pady=2)

        # 第二行：采样时间、上升扫频时间、chirp周期、帧周期
        self.ui_factory.create_labeled_display(
            content, "采样时间(us):", self.calc_sample_time,
            width=15, label_width=label_width, bold=True
        ).grid(row=1, column=0, sticky='ew', pady=2)

        self.ui_factory.create_labeled_display(
            content, "上升扫频时间(us):", self.calc_rise_time,
            width=15, label_width=label_width, bold=True
        ).grid(row=1, column=1, sticky='ew', pady=2)

        self.ui_factory.create_labeled_display(
            content, "chirp周期Tc(us):", self.calc_chirp_period,
            width=15, label_width=label_width, bold=True
        ).grid(row=1, column=2, sticky='ew', pady=2)

        self.ui_factory.create_labeled_display(
            content, "帧周期Tf(us):", self.calc_frame_period,
            width=15, label_width=label_width, bold=True
        ).grid(row=1, column=3, sticky='ew', pady=2)

        # 第三行：最小测速、最大测速、最大测距、FFT距离分辨率
        self.ui_factory.create_labeled_display(
            content, "最小测速(m/s):", self.calc_min_velocity,
            width=15, label_width=label_width, bold=True
        ).grid(row=2, column=0, sticky='ew', pady=2)

        self.ui_factory.create_labeled_display(
            content, "最大测速(m/s):", self.calc_max_velocity,
            width=15, label_width=label_width, bold=True
        ).grid(row=2, column=1, sticky='ew', pady=2)

        self.ui_factory.create_labeled_display(
            content, "FFT1D极限距离(m):", self.calc_max_range,
            width=15, label_width=label_width, bold=True
        ).grid(row=2, column=2, sticky='ew', pady=2)

        self.ui_factory.create_dual_display(
            content, "FFT距离分辨率(m):", self.calc_fft_distance_resolution, 
            self.calc_fft_effective_distance_resolution,
            label_width=label_width
        ).grid(row=2, column=3, sticky='ew', pady=2)

        # 第四行：FFT运算次数、FFT运算时间、FFT1D总时间、系统主频
        self.ui_factory.create_labeled_display(
            content, "FFT1D运算次数:", self.calc_fft_operations,
            width=15, label_width=label_width, bold=True
        ).grid(row=3, column=0, sticky='ew', pady=2)

        self.ui_factory.create_labeled_display(
            content, "FFT1D时间(us):", self.calc_fft_time,
            width=15, label_width=label_width, bold=True
        ).grid(row=3, column=1, sticky='ew', pady=2)

        self.ui_factory.create_labeled_display(
            content, "FFT1D总时间(us):", self.calc_fft1d_time,
            width=15, label_width=label_width, bold=True
        ).grid(row=3, column=2, sticky='ew', pady=2)

        # 系统主频 - 保存引用以便动态更新选项
        sys_clk_frame = self.ui_factory.create_labeled_combobox(
            content, "系统主频(MHz):", self.sys_clk_var,
            ConfigConstants.RADAR_MODEL_CONFIG["AT2410"]["sys_clk_display"], width=15, label_width=label_width, bold=True
        )
        sys_clk_frame.grid(row=3, column=3, sticky='ew', pady=2)
        # 获取Combobox引用
        for child in sys_clk_frame.winfo_children():
            if isinstance(child, ttk.Combobox):
                self.sys_clk_combo = child
                break

        # 第五行：chirp空闲时间、理论最远测距、FFT频率分辨率、ADC|FFT占用字节
        self.ui_factory.create_labeled_display(
            content, "chirp空闲时间(us):", self.calc_chirp_gap_time,
            width=15, label_width=label_width, bold=True
        ).grid(row=4, column=0, sticky='ew', pady=2)

        self.ui_factory.create_dual_display(
            content, "理论最远测距(m):", self.calc_max_detection_range, 
            self.calc_effective_max_detection_range,
            label_width=label_width
        ).grid(row=4, column=1, sticky='ew', pady=2)

        self.ui_factory.create_labeled_display(
            content, "FFT频率分辨率(Hz):", self.calc_fft_freq_resolution,
            width=15, label_width=label_width, bold=True
        ).grid(row=4, column=2, sticky='ew', pady=2)

        self.ui_factory.create_dual_display(
            content, "ADC|FFT占用字节:", self.calc_adc_bytes, self.calc_fft_bytes,
            label_width=label_width, left_width=12, right_width=12,
            right_bg='#e8f5e9', right_fg='#2e7d32'
        ).grid(row=4, column=3, sticky='ew', pady=2)

    def _create_bottom_buttons(self):
        """创建底部按钮区域"""
        control_frame = ttk.Frame(self.bottom_container)
        control_frame.pack(fill='x', pady=5)

        # 自动优化复选框
        check_frame = self.ui_factory.create_custom_checkbox(
            control_frame, self.auto_update_gap_time, "自动优化chirp空闲节拍数",
            command=self._on_auto_update_toggle
        )
        check_frame.pack(side='left', padx=5)

        # 手动优化按钮
        optimize_btn = self.ui_factory.create_button(
            control_frame, "⚡ 计算推荐chirp空闲节拍数", self._apply_recommended_gap_time,
            bg=self.colors['accent_light'], hover_bg=self.colors['accent_dark'],
            padx=12, pady=3
        )
        optimize_btn.pack(side='left', padx=10)

        # 推荐值显示
        rec_frame = tk.Frame(control_frame, bg=self.colors['accent_light'], bd=0)
        rec_frame.pack(side='left', padx=10)

        rec_inner = tk.Frame(rec_frame, bg='white', bd=0, padx=8, pady=3)
        rec_inner.pack(padx=1, pady=1)

        tk.Label(rec_inner, text="⭐", bg='white', fg=self.colors['accent_dark'], font=('微软雅黑', 10)).pack(side='left', padx=(0, 5))
        tk.Label(rec_inner, textvariable=self.recommended_gap_time_var, bg='white', fg=self.colors['text'], font=('微软雅黑', 9, 'bold')).pack(side='left')

        # 波形窗口按钮
        waveform_btn = self.ui_factory.create_button(
            control_frame, "📊 打开波形窗口", self._toggle_waveform_window,
            bg=self.colors['accent'], hover_bg=self.colors['accent_dark'],
            padx=12, pady=3, bold=True
        )
        waveform_btn.pack(side='left', padx=10)
        self.waveform_btn = waveform_btn

        # 生成配置文件按钮
        generate_btn = self.ui_factory.create_button(
            control_frame, "📄 生成配置文件", self._generate_config,
            bg=self.colors['accent'], hover_bg=self.colors['accent_dark'],
            padx=12, pady=3, bold=True
        )
        generate_btn.pack(side='left', padx=10)

    def _bind_events(self):
        """绑定事件"""
        # 参数变化时更新计算值
        self._bind_param_events()

        # 参数变化时自动保存
        self._bind_auto_save()

        # 波形更新事件
        self._bind_waveform_updates()

        # 空闲时间自动更新
        self._bind_gap_time_auto_update()

        # 状态栏更新
        # 为每个子帧的起始频率绑定
        for var in self.chirp_start_freq_vars:
            var.trace_add('write', self._update_status_warnings)
        self.chirp_size_var.trace_add('write', self._update_status_warnings)
        self.adc_rate_var.trace_add('write', self._update_status_warnings)
        for var in self.chirp_rise_step_time_vars:
            var.trace_add('write', self._update_status_warnings)
        for var in self.chirp_rise_step_num_vars:
            var.trace_add('write', self._update_status_warnings)

    def _bind_param_events(self):
        """绑定参数变化事件"""
        # 基础参数
        params = [
            self.chirp_size_var, self.adc_rate_var,
            self.rx_num_var, self.light_speed_var, self.sys_clk_var,
            self.range_bins_var, self.bandwidth_select_var, self.radar_model_var
        ]
        for param in params:
            param.trace_add('write', self._update_calculated_values)

    def _bind_auto_save(self):
        """绑定自动保存事件"""
        params_to_bind = [
            self.radar_model_var, self.tx_gain_var, self.rx_num_var, self.adc_rate_var,
            self.hpf1_gain_var, self.hpf1_corner_var, self.hpf2_gain_var,
            self.hpf2_corner_var, self.lpf_gain_var, self.lpf_corner_var,
            self.power_mode_var, self.chirp_start_offset, self.chirp_end_offset,
            self.frame_gap_offset, self.chirp_size_var, self.sample_delay_var,
            self.filter_delay_var, self.frame_interval, self.repeat_times_var,
            self.range_bins_var, self.subframe_repeat_times_var, 
            self.subframe_delay_us_var, self.subframe_num_var, 
            self.current_subframe_id_var,
            self.fft1d_shift_bits_var, self.fft2d_shift_bits_var, self.remove_dc_var,
            self.light_speed_var, self.sys_clk_var, self.bandwidth_select_var,
            self.tx_config_num_var, self.current_tx_id_var
        ]
        for var in params_to_bind:
            var.trace_add('write', self._save_parameters)

        # 绑定所有Chirp配置变量
        for var_list in [self.chirp_start_freq_vars, self.chirp_chirp_num_vars,
                         self.chirp_rise_step_time_vars, self.chirp_rise_step_freq_vars,
                         self.chirp_rise_step_num_vars, self.chirp_gap_time_vars]:
            for var in var_list:
                var.trace_add('write', self._save_parameters)

        # 绑定所有发射配置变量
        for var_list in [self.tx_channel_id_vars, self.tx_phase_modulation_vars, self.tx_phase_calibration_vars]:
            for var in var_list:
                var.trace_add('write', self._save_parameters)

        self.auto_update_gap_time.trace_add('write', self._save_parameters)

    def _bind_waveform_updates(self):
        """绑定波形更新事件"""
        # 为所有Chirp配置绑定波形更新
        for var_list in [self.chirp_start_freq_vars, self.chirp_rise_step_freq_vars,
                         self.chirp_rise_step_num_vars, self.chirp_rise_step_time_vars, 
                         self.chirp_gap_time_vars]:
            for var in var_list:
                var.trace_add('write', lambda *args: self._draw_waveform())

    def _bind_gap_time_auto_update(self):
        """绑定空闲时间自动更新事件"""
        # 为所有Chirp配置绑定自动更新
        for var_list in [self.chirp_rise_step_time_vars, self.chirp_rise_step_num_vars,
                         self.chirp_rise_step_freq_vars, self.chirp_gap_time_vars]:
            for var in var_list:
                var.trace_add('write', self._on_gap_time_params_changed)

    def _update_calculated_values(self, *args, suppress_warning: bool = False):
        """更新计算值"""
        try:
            # 更新参数模型
            self._update_params_from_ui()

            # 执行计算
            self.calc_values = self.calc_engine.calculate_all(self.params)

            # 更新UI显示
            self._update_calc_ui_display()

            # 更新推荐值显示
            self._update_recommended_gap_time_display()

            # 更新状态栏
            self._update_status_warnings()
        except (tk.TclError, ValueError, TypeError, ZeroDivisionError):
            pass

    def _update_params_from_ui(self):
        """从UI更新参数模型"""
        self.params.radar_model = self.radar_model_var.get()
        self.params.tx_gain = self.tx_gain_var.get()
        self.params.rx_num = self.rx_num_var.get()
        self.params.adc_rate = self.adc_rate_var.get()

        # 发射配置
        self.params.tx_config_num = self.tx_config_num_var.get()
        self.params.current_tx_id = self.current_tx_id_var.get()

        self.params.hpf1_gain = self.hpf1_gain_var.get()
        self.params.hpf1_corner = self.hpf1_corner_var.get()
        self.params.hpf2_gain = self.hpf2_gain_var.get()
        self.params.hpf2_corner = self.hpf2_corner_var.get()
        self.params.lpf_gain = self.lpf_gain_var.get()
        self.params.lpf_corner = self.lpf_corner_var.get()
        self.params.power_mode = self.power_mode_var.get()
        self.params.chirp_start_offset = self.chirp_start_offset.get()
        self.params.chirp_end_offset = self.chirp_end_offset.get()
        self.params.frame_gap_offset = self.frame_gap_offset.get()
        self.params.chirp_size = self.chirp_size_var.get()
        self.params.sample_delay = self.sample_delay_var.get()
        self.params.filter_delay = self.filter_delay_var.get()
        self.params.frame_interval = self.frame_interval.get()
        self.params.repeat_times = self.repeat_times_var.get()
        self.params.range_bins = self.range_bins_var.get()
        self.params.subframe_repeat_times = self.subframe_repeat_times_var.get()
        self.params.subframe_delay_us = self.subframe_delay_us_var.get()
        self.params.subframe_num = self.subframe_num_var.get()
        self.params.current_subframe_id = self.current_subframe_id_var.get()
        self.params.fft1d_shift_bits = self.fft1d_shift_bits_var.get()
        self.params.fft2d_shift_bits = self.fft2d_shift_bits_var.get()
        self.params.remove_dc = self.remove_dc_var.get()
        self.params.light_speed = self.light_speed_var.get()
        self.params.sys_clk = self.sys_clk_var.get()
        self.params.auto_update_gap_time = self.auto_update_gap_time.get()
        self.params.bandwidth_select = self.bandwidth_select_var.get()

    def _update_calc_ui_display(self):
        """更新计算值UI显示"""
        self.calc_light_speed.set(self.calc_values.light_speed)
        self.calc_sweep_bandwidth.set(self.calc_values.sweep_bandwidth)
        self.calc_stop_frequency.set(self.calc_values.stop_frequency)
        self.calc_effective_stop_frequency.set(self.calc_values.effective_stop_frequency)
        self.effective_bandwidth_var.set(self.calc_values.effective_bandwidth)
        self.calc_distance_resolution.set(self.calc_values.distance_resolution)
        self.calc_effective_distance_resolution.set(self.calc_values.effective_distance_resolution)
        self.calc_sample_time.set(self.calc_values.sample_time)
        self.calc_rise_time.set(self.calc_values.rise_time)
        self.calc_chirp_period.set(self.calc_values.chirp_period)
        self.calc_frame_period.set(self.calc_values.frame_period)
        self.calc_min_velocity.set(self.calc_values.min_velocity)
        self.calc_max_velocity.set(self.calc_values.max_velocity)
        self.calc_max_range.set(self.calc_values.max_range)
        self.calc_fft_distance_resolution.set(self.calc_values.fft_distance_resolution)
        self.calc_fft_effective_distance_resolution.set(self.calc_values.fft_effective_distance_resolution)
        self.calc_fft_operations.set(self.calc_values.fft_operations)
        self.calc_fft_time.set(self.calc_values.fft_time)
        self.calc_fft1d_time.set(self.calc_values.fft1d_time)
        self.calc_sys_clk.set(self.calc_values.sys_clk)
        self.calc_chirp_gap_time.set(self.calc_values.chirp_gap_time)
        self.calc_max_detection_range.set(self.calc_values.max_detection_range)
        self.calc_effective_max_detection_range.set(self.calc_values.effective_max_detection_range)
        self.calc_fft_freq_resolution.set(self.calc_values.fft_freq_resolution)
        self.calc_adc_bytes.set(self.calc_values.adc_bytes)
        self.calc_fft_bytes.set(self.calc_values.fft_bytes)

    def _calculate_recommended_gap_time(self) -> int:
        """计算推荐的无效总时间 - 基于当前子帧配置"""
        current_chirp = self.params.get_current_chirp_config()
        return self.calc_engine.calculate_recommended_gap_time(
            current_chirp.rise_step_time,
            current_chirp.rise_step_num,
            current_chirp.gap_time,
            current_chirp.rise_step_freq
        )

    def _update_recommended_gap_time_display(self):
        """更新推荐值显示"""
        recommended = self._calculate_recommended_gap_time()
        self.recommended_gap_time_var.set(f"推荐值: {recommended}")

    def _on_gap_time_params_changed(self, *args):
        """空闲时间参数变化时的处理"""
        try:
            self._update_params_from_ui()

            if self.auto_update_gap_time.get():
                self._apply_recommended_gap_time(show_message=False)
            else:
                self._update_recommended_gap_time_display()
        except (tk.TclError, ValueError):
            pass

    def _apply_recommended_gap_time(self, show_message: bool = True):
        """应用推荐的无效总时间"""
        recommended = self._calculate_recommended_gap_time()
        current_chirp = self.params.get_current_chirp_config()
        current = current_chirp.gap_time
        current_id = self.current_subframe_id_var.get()

        if recommended != current:
            # 直接设置变量，会自动更新模型
            self.chirp_gap_time_vars[current_id].set(recommended)
            if show_message:
                messagebox.showinfo("优化完成", f"子帧{current_id}的无效总时间已从 {current} ns 优化为 {recommended} ns")
            self._update_calculated_values()
        elif show_message:
            messagebox.showinfo("无需优化", "当前无效总时间已经是最优值")

    def _on_auto_update_toggle(self):
        """自动更新开关切换时的处理"""
        if self.auto_update_gap_time.get():
            self._apply_recommended_gap_time(show_message=False)

    def _draw_waveform(self):
        """绘制波形图"""
        if self.waveform_canvas is not None:
            self._update_params_from_ui()
            self.waveform_drawer.draw(self.waveform_canvas, self.params)

    def _toggle_waveform_window(self):
        """切换独立波形窗口"""
        if self.waveform_window is None or not self.waveform_window.winfo_exists():
            self._create_waveform_window()
            self.waveform_btn.config(text="📊 关闭波形窗口")
        else:
            self.waveform_window.destroy()
            self.waveform_window = None
            self.waveform_canvas = None
            self.waveform_btn.config(text="📊 打开波形窗口")

    def _create_waveform_window(self):
        """创建独立波形窗口"""
        self.waveform_window = tk.Toplevel(self.root)
        self.waveform_window.title(self.title)
        self.waveform_window.geometry("1200x600")
        self.waveform_window.minsize(600, 400)

        icon_path = self._get_icon_path()
        if icon_path:
            try:
                self.waveform_window.iconbitmap(icon_path)
            except:
                pass

        waveform_frame = ttk.LabelFrame(self.waveform_window, text="📈 波形图示", padding=8)
        waveform_frame.pack(fill='both', expand=True, padx=10, pady=10)

        self.waveform_canvas = tk.Canvas(
            waveform_frame, bg='white', highlightthickness=1,
            highlightbackground=self.colors['border']
        )
        self.waveform_canvas.pack(fill='both', expand=True, pady=5)

        self.waveform_canvas.bind('<Configure>', lambda e: self._draw_waveform())
        self.waveform_window.protocol("WM_DELETE_WINDOW", self._on_waveform_window_close)

        self.root.after(100, self._draw_waveform)

    def _on_waveform_window_close(self):
        """波形窗口关闭时的处理"""
        self.waveform_window.destroy()
        self.waveform_window = None
        self.waveform_canvas = None
        self.waveform_btn.config(text="📊 打开波形窗口")

    def _on_main_window_close(self):
        """主窗口关闭时的处理"""
        if self.waveform_window is not None:
            self.waveform_window.destroy()
        self.root.destroy()

    def _save_parameters(self, *args):
        """保存参数到JSON文件"""
        if getattr(self, '_loading_parameters', False):
            return

        try:
            self._update_params_from_ui()

            # 保存所有Chirp配置
            chirp_configs_list = []
            for cfg in self.params.chirp_configs:
                chirp_configs_list.append({
                    "start_freq": cfg.start_freq,
                    "chirp_num": cfg.chirp_num,
                    "rise_step_time": cfg.rise_step_time,
                    "rise_step_freq": cfg.rise_step_freq,
                    "rise_step_num": cfg.rise_step_num,
                    "gap_time": cfg.gap_time
                })

            # 保存所有发射配置
            tx_configs_list = []
            for cfg in self.params.tx_configs:
                tx_configs_list.append({
                    "channel_id": cfg.channel_id,
                    "phase_modulation": cfg.phase_modulation,
                    "phase_calibration": cfg.phase_calibration
                })

            params_dict = {
                "radar_model": self.params.radar_model,
                "tx_gain": self.params.tx_gain,
                "rx_num": self.params.rx_num,
                "adc_rate": self.params.adc_rate,
                "tx_config_num": self.params.tx_config_num,
                "current_tx_id": self.params.current_tx_id,
                "tx_configs": tx_configs_list,
                "hpf1_gain": self.params.hpf1_gain,
                "hpf1_corner": self.params.hpf1_corner,
                "hpf2_gain": self.params.hpf2_gain,
                "hpf2_corner": self.params.hpf2_corner,
                "lpf_gain": self.params.lpf_gain,
                "lpf_corner": self.params.lpf_corner,
                "power_mode": self.params.power_mode,
                "chirp_start_offset": self.params.chirp_start_offset,
                "chirp_end_offset": self.params.chirp_end_offset,
                "frame_gap_offset": self.params.frame_gap_offset,
                "chirp_size": self.params.chirp_size,
                "sample_delay": self.params.sample_delay,
                "filter_delay": self.params.filter_delay,
                "frame_interval": self.params.frame_interval,
                "repeat_times": self.params.repeat_times,
                "range_bins": self.params.range_bins,
                "subframe_repeat_times": self.params.subframe_repeat_times,
                "subframe_delay_us": self.params.subframe_delay_us,
                "subframe_num": self.params.subframe_num,
                "current_subframe_id": self.params.current_subframe_id,
                "chirp_configs": chirp_configs_list,
                "fft1d_shift_bits": self.params.fft1d_shift_bits,
                "fft2d_shift_bits": self.params.fft2d_shift_bits,
                "remove_dc": self.params.remove_dc,
                "light_speed": self.params.light_speed,
                "sys_clk": self.params.sys_clk,
                "auto_update_gap_time": self.params.auto_update_gap_time,
                "bandwidth_select": self.params.bandwidth_select
            }
            with open(self.config_file, 'w', encoding='utf-8') as f:
                json.dump(params_dict, f, indent=2, ensure_ascii=False)
        except Exception:
            pass

    def _load_parameters(self):
        """从JSON文件加载参数"""
        if not os.path.exists(self.config_file):
            return

        try:
            self._loading_parameters = True

            with open(self.config_file, 'r', encoding='utf-8') as f:
                params_dict = json.load(f)

            # 恢复参数
            self._apply_loaded_params(params_dict)

            self._loading_parameters = False
            self._update_calculated_values()
        except Exception:
            self._loading_parameters = False

    def _apply_loaded_params(self, params_dict: dict):
        """应用加载的参数"""
        # 基本参数
        param_mappings = {
            "radar_model": self.radar_model_var,
            "tx_gain": self.tx_gain_var, "rx_num": self.rx_num_var,
            "adc_rate": self.adc_rate_var, "hpf1_gain": self.hpf1_gain_var,
            "hpf1_corner": self.hpf1_corner_var, "hpf2_gain": self.hpf2_gain_var,
            "hpf2_corner": self.hpf2_corner_var, "lpf_gain": self.lpf_gain_var,
            "lpf_corner": self.lpf_corner_var, "power_mode": self.power_mode_var,
            "chirp_start_offset": self.chirp_start_offset, "chirp_end_offset": self.chirp_end_offset,
            "frame_gap_offset": self.frame_gap_offset, "chirp_size": self.chirp_size_var,
            "sample_delay": self.sample_delay_var, "filter_delay": self.filter_delay_var,
            "frame_interval": self.frame_interval, "repeat_times": self.repeat_times_var,
            "range_bins": self.range_bins_var, "subframe_repeat_times": self.subframe_repeat_times_var,
            "subframe_delay_us": self.subframe_delay_us_var, "subframe_num": self.subframe_num_var,
            "current_subframe_id": self.current_subframe_id_var,
            "fft1d_shift_bits": self.fft1d_shift_bits_var, "fft2d_shift_bits": self.fft2d_shift_bits_var,
            "remove_dc": self.remove_dc_var, "light_speed": self.light_speed_var,
            "sys_clk": self.sys_clk_var, "auto_update_gap_time": self.auto_update_gap_time,
            "bandwidth_select": self.bandwidth_select_var,
            "tx_config_num": self.tx_config_num_var, "current_tx_id": self.current_tx_id_var
        }

        for key, var in param_mappings.items():
            if key in params_dict:
                try:
                    var.set(params_dict[key])
                except Exception:
                    pass

        # 加载Chirp配置
        if "chirp_configs" in params_dict:
            chirp_configs_list = params_dict["chirp_configs"]
            for i, cfg_dict in enumerate(chirp_configs_list):
                if i < 8:
                    self.chirp_start_freq_vars[i].set(str(cfg_dict.get("start_freq", ConfigConstants.DEFAULT_CHIRP_CONFIG["start_freq"])))
                    self.chirp_chirp_num_vars[i].set(str(cfg_dict.get("chirp_num", ConfigConstants.DEFAULT_CHIRP_CONFIG["chirp_num"])))
                    self.chirp_rise_step_time_vars[i].set(str(cfg_dict.get("rise_step_time", ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_time"])))
                    self.chirp_rise_step_freq_vars[i].set(str(cfg_dict.get("rise_step_freq", ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_freq"])))
                    self.chirp_rise_step_num_vars[i].set(str(cfg_dict.get("rise_step_num", ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_num"])))
                    self.chirp_gap_time_vars[i].set(str(cfg_dict.get("gap_time", ConfigConstants.DEFAULT_CHIRP_CONFIG["gap_time"])))

                    # 同时更新模型中的配置
                    self.params.chirp_configs[i] = ChirpConfig(
                        start_freq=self._safe_get_int(self.chirp_start_freq_vars[i], ConfigConstants.DEFAULT_CHIRP_CONFIG["start_freq"]),
                        chirp_num=self._safe_get_int(self.chirp_chirp_num_vars[i], ConfigConstants.DEFAULT_CHIRP_CONFIG["chirp_num"]),
                        rise_step_time=self._safe_get_int(self.chirp_rise_step_time_vars[i], ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_time"]),
                        rise_step_freq=self._safe_get_int(self.chirp_rise_step_freq_vars[i], ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_freq"]),
                        rise_step_num=self._safe_get_int(self.chirp_rise_step_num_vars[i], ConfigConstants.DEFAULT_CHIRP_CONFIG["rise_step_num"]),
                        gap_time=self._safe_get_int(self.chirp_gap_time_vars[i], ConfigConstants.DEFAULT_CHIRP_CONFIG["gap_time"])
                    )

        # 加载发射配置
        if "tx_configs" in params_dict:
            tx_configs_list = params_dict["tx_configs"]
            for i, cfg_dict in enumerate(tx_configs_list):
                if i < 8:
                    self.tx_channel_id_vars[i].set(cfg_dict.get("channel_id", ConfigConstants.DEFAULT_TX_CONFIG["channel_id"]))
                    self.tx_phase_modulation_vars[i].set(cfg_dict.get("phase_modulation", ConfigConstants.PHASE_MODULATION_DISPLAY[2]))
                    self.tx_phase_calibration_vars[i].set(cfg_dict.get("phase_calibration", ConfigConstants.PHASE_CALIBRATION_DISPLAY[0]))

                    # 同时更新模型中的配置
                    self.params.tx_configs[i] = TxConfig(
                        channel_id=self.tx_channel_id_vars[i].get(),
                        phase_modulation=self.tx_phase_modulation_vars[i].get(),
                        phase_calibration=self.tx_phase_calibration_vars[i].get()
                    )
        
        # 触发雷达模型变化以更新相关UI选项
        self._on_radar_model_changed()

    def _validate_inputs(self):
        """验证用户输入"""
        errors = []

        # 验证所有子帧的配置
        for i in range(self.subframe_num_var.get()):
            config = self.params.chirp_configs[i]

            # 起始频率验证
            start_freq = config.start_freq
            model_config = ConfigConstants.RADAR_MODEL_CONFIG.get(self.params.radar_model, ConfigConstants.RADAR_MODEL_CONFIG["AT2410"])
            if start_freq < model_config["start_freq_min"]:
                errors.append(f"子帧{i}起始频率 ({start_freq} MHz) 必须大于等于 {model_config['start_freq_min']} MHz")
            if start_freq > model_config["start_freq_max"]:
                errors.append(f"子帧{i}起始频率 ({start_freq} MHz) 必须小于等于 {model_config['start_freq_max']} MHz")

            if config.rise_step_time <= 0:
                errors.append(f"子帧{i}上升单步持续节拍必须大于0")
            if config.rise_step_freq <= 0:
                errors.append(f"子帧{i}上升扫频步长必须大于0")
            if config.rise_step_num <= 0:
                errors.append(f"子帧{i}上升扫频步数必须大于0")
            if config.gap_time <= 0:
                errors.append(f"子帧{i}下降及间隔总时间必须大于0")

            # 检查推荐值(只提示当前子帧)
            if i == self.current_subframe_id_var.get():
                recommended = self._calculate_recommended_gap_time()
                current = config.gap_time
                if current != recommended:
                    result = messagebox.askyesno(
                        "⚠️ 配置建议",
                        f"子帧{i}当前chirp空闲节拍数 ({current}) 不是推荐值 ({recommended})。\n是否自动调整为推荐值？"
                    )
                    if result:
                        self.chirp_gap_time_vars[i].set(recommended)

        if not (1 <= self.sample_delay_var.get() <= 255):
            errors.append("采样延迟必须在1-255范围内")

        if not (1 <= self.filter_delay_var.get() <= 255):
            errors.append("过滤延迟必须在1-255范围内")

        if self.frame_interval.get() <= 0:
            errors.append("帧间隔时间必须大于0")

        repeat_times = self.repeat_times_var.get()
        if not (1 <= repeat_times <= 65536):
            errors.append("帧重复次数必须在1-65536范围内")

        if not (0 <= self.fft1d_shift_bits_var.get() <= 10):
            errors.append("FFT1D右移位数必须在0-10范围内")
        if not (0 <= self.fft2d_shift_bits_var.get() <= 10):
            errors.append("FFT2D右移位数必须在0-10范围内")

        range_bins = self.range_bins_var.get()
        chirp_size = self.chirp_size_var.get()
        if range_bins < 1:
            errors.append("保留距离bin数必须大于等于1")
        elif range_bins > chirp_size:
            self.range_bins_var.set(chirp_size)

        # 子帧数量验证
        subframe_num = self.subframe_num_var.get()
        if not (1 <= subframe_num <= 8):
            errors.append("子帧数量必须在1-8范围内")

        # 配置子帧号验证
        current_id = self.current_subframe_id_var.get()
        if not (0 <= current_id < subframe_num):
            errors.append(f"配置子帧必须在0-{subframe_num-1}范围内")

        # 发射配置数量验证
        tx_config_num = self.tx_config_num_var.get()
        if not (1 <= tx_config_num <= 8):
            errors.append("发射配置数量必须在1-8范围内")

        # 当前发射配置验证
        current_tx_id = self.current_tx_id_var.get()
        if not (0 <= current_tx_id < tx_config_num):
            errors.append(f"当前发射配置必须在0-{tx_config_num-1}范围内")

        if errors:
            raise ValueError("\n".join(errors))

    def _generate_config(self):
        """生成配置文件"""
        try:
            self._update_params_from_ui()
            self._validate_inputs()

            # 检查采样时间警告
            exceeds, sample_time, rise_time = self.calc_engine.is_sample_time_exceeds_rise_time(self.params)
            if exceeds:
                result = messagebox.askyesno(
                    "⚠️ 配置警告",
                    f"采样时间 ({sample_time:.3f} μs) 大于上升扫频时间 ({rise_time:.3f} μs)，可能导致数据异常\n\n是否继续生成配置文件？"
                )
                if not result:
                    return

            save_path = filedialog.asksaveasfilename(
                defaultextension=".h",
                filetypes=[("Header files", "*.h"), ("All files", "*.*")],
                initialfile="cfg_radar_profile.h",
                title="保存配置文件"
            )

            if not save_path:
                return

            config_content = ConfigFileGenerator.generate(self.params, self.calc_engine)
            with open(save_path, 'w', encoding='utf-8') as f:
                f.write(config_content)

            messagebox.showinfo("✅ 成功", f"配置文件已成功生成到:\n{save_path}")
        except ValueError as e:
            messagebox.showerror("❌ 输入错误", str(e))
        except Exception as e:
            messagebox.showerror("❌ 错误", f"生成配置文件时出错:\n{str(e)}")


# 程序入口
if __name__ == "__main__":
    root = tk.Tk()
    app = RadarConfigGenerator(root)
    root.mainloop()
