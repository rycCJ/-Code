import os
import time
import queue
import struct
import serial
import platform
import threading
import traceback
import numpy as np
import tkinter as tk
import serial.tools.list_ports
import matplotlib.pyplot as plt
from matplotlib import rcParams
import matplotlib.ticker as ticker
import matplotlib.font_manager as fm
from mpl_toolkits.mplot3d import Axes3D
from tkinter import ttk, scrolledtext, messagebox, filedialog
from matplotlib.backends.backend_tkagg import FigureCanvasTkAgg


# ====================== 全局性能优化配置 ======================
# 禁用Matplotlib交互式模式，减少资源占用
plt.ioff()
# 设置Matplotlib渲染后端为Agg
rcParams['backend'] = 'Agg'
# 禁用字体缓存重建
rcParams['font.family'] = ['sans-serif']
# 优化Matplotlib性能
rcParams['path.simplify'] = True
rcParams['path.simplify_threshold'] = 1.0
rcParams['agg.path.chunksize'] = 10000
rcParams['savefig.dpi'] = 100
rcParams['figure.dpi'] = 80  # 降低DPI提高性能


# ====================== 字体管理模块 ======================
def setup_matplotlib_font():
    """配置Matplotlib中文字体，避免乱码"""
    try:
        system = platform.system()
        font_names = []

        # 不同系统的字体配置
        if system == 'Windows':
            font_paths = [
                'C:/Windows/Fonts/msyh.ttc',   # 微软雅黑
                'C:/Windows/Fonts/simhei.ttf'  # 黑体
            ]
            for font_path in font_paths:
                if os.path.exists(font_path):
                    try:
                        font_prop = fm.FontProperties(fname=font_path)
                        font_names.append(font_prop.get_name())
                    except:
                        pass
            font_names.extend(['Microsoft YaHei', 'SimHei'])
        elif system == 'Darwin':
            font_names = ['PingFang SC', 'Heiti SC']
        else:
            font_names = ['WenQuanYi Micro Hei', 'Noto Sans CJK SC']

        # 兜底字体
        font_names.append('DejaVu Sans')

        # 应用字体设置
        plt.rcParams['font.sans-serif'] = font_names
        plt.rcParams['axes.unicode_minus'] = False
        return font_names[0]
    except Exception as e:
        plt.rcParams['font.sans-serif'] = ['DejaVu Sans']
        plt.rcParams['axes.unicode_minus'] = False
        return "DejaVu Sans"


# 在程序开始处调用字体设置
chinese_font_name = setup_matplotlib_font()


# ====================== 全局配置与变量 ======================
# 帧格式定义
INFOHAND_FRAME_HEAD = 0x55AA55BB
INFOHAND_FRAME_TAIL = 0x55CC55DD

FRAME_HEADER_FORMAT = '<I I H H B B H H H I'
FRAME_HEADER_SIZE = struct.calcsize(FRAME_HEADER_FORMAT)
FRAME_TAIL_FORMAT = '<I'
FRAME_TAIL_SIZE = struct.calcsize(FRAME_TAIL_FORMAT)

# 默认雷达参数
DEFAULT_PARAMS = {
    'start_freq_mhz': 23200,
    'chirp_num': 64,
    'rise_step_time': 1,
    'rise_step_freq_khz': 1500,
    'rise_step_num': 1100,
    'gap_time': 32513,
    'samples': 128,
    'chirpRbCn': 20,
    'n_RX': 2
}

# ====================== 波特率配置 ======================
BAUD_RATES = [
    1200, 1800, 2400, 4800, 9600, 14400, 19200, 38400, 57600, 115200,
    240400, 460800, 500000, 576000, 921600, 1000000, 1152000, 1500000,
    1625000, 2000000, 2500000, 3000000, 3250000, 3500000, 4000000, 6000000,
    6500000
]
DEFAULT_BAUD_RATE = 3250000


# ====================== 全局状态变量 ======================
class GlobalState:
    def __init__(self):
        self.running = False
        self.serial = None
        self.serial_thread = None
        self.calc_thread = None
        self.received_frames = 0
        self.last_dtype = -1  # 记录最后一次接收的数据类型

        # 优化队列 - 使用双缓冲队列减少锁竞争
        self.data_queue = queue.Queue(maxsize=5)   # 中等大小队列
        self.log_queue = queue.Queue(maxsize=50)   # 日志队列

        # 性能统计
        self.last_plot_time = 0
        self.frame_timestamps = []
        self.processing_time = 0
        self.queue_wait_time = 0
        self.frame_skip_count = 0

        # 雷达参数(使用默认值初始化)
        self.start_freq_mhz = DEFAULT_PARAMS['start_freq_mhz']
        self.chirp_num = DEFAULT_PARAMS['chirp_num']
        self.rise_step_time = DEFAULT_PARAMS['rise_step_time']
        self.rise_step_freq_khz = DEFAULT_PARAMS['rise_step_freq_khz']
        self.rise_step_num = DEFAULT_PARAMS['rise_step_num']
        self.gap_time = DEFAULT_PARAMS['gap_time']
        self.samples = DEFAULT_PARAMS['samples']
        self.chirpRbCn = DEFAULT_PARAMS['chirpRbCn']
        self.n_RX = DEFAULT_PARAMS['n_RX']

        # 保存默认值用于重置
        self.default_params = DEFAULT_PARAMS.copy()

        # 串口设置
        self.serial_port = ""
        self.serial_baudrate = DEFAULT_BAUD_RATE

        # 雷达物理参数
        self.c = 3e8    # 光速，m/s
        self.fc = 24e9  # 载波频率，Hz (24GHz)
        self.chirp_duration_us = 0
        self.pulse_repetition_interval_us = 0
        self.pulse_repetition_frequency_hz = 0
        self.bandwidth_hz = 0
        self.range_resolution_m = 0
        self.max_range_m = 0
        self.velocity_resolution_mps = 0
        self.max_velocity_mps = 0

        # 缓存计算的速度轴和距离轴
        self._velocity_axis_cache = None
        self._range_axis_cache = None
        self._last_params_hash = None

        # 初始化时立即计算雷达参数
        self.calculate_radar_parameters()

    def reset_parameters(self):
        """重置参数到默认值(保持串口和波特率不变)"""
        self.start_freq_mhz = self.default_params['start_freq_mhz']
        self.chirp_num = self.default_params['chirp_num']
        self.rise_step_time = self.default_params['rise_step_time']
        self.rise_step_freq_khz = self.default_params['rise_step_freq_khz']
        self.rise_step_num = self.default_params['rise_step_num']
        self.gap_time = self.default_params['gap_time']
        self.samples = self.default_params['samples']
        self.chirpRbCn = self.default_params['chirpRbCn']
        self.n_RX = self.default_params['n_RX']
        self.calculate_radar_parameters()

    def save_serial_settings(self, port, baudrate):
        """保存串口设置"""
        self.serial_port = port
        self.serial_baudrate = baudrate

    def update_parameters(self, params_dict):
        """更新雷达参数"""
        for key, value in params_dict.items():
            if hasattr(self, key):
                setattr(self, key, value)

        # 重新计算雷达参数
        self.calculate_radar_parameters()

    def calculate_radar_parameters(self):
        """计算雷达参数"""
        try:
            # chirp持续时间 (us)
            self.chirp_duration_us = self.rise_step_time * self.rise_step_num

            # 脉冲重复间隔 (PRI) (us)
            self.pulse_repetition_interval_us = self.chirp_duration_us + self.gap_time

            # 脉冲重复频率 (PRF) (Hz)
            if self.pulse_repetition_interval_us > 0:
                self.pulse_repetition_frequency_hz = 1e6 / self.pulse_repetition_interval_us
            else:
                self.pulse_repetition_frequency_hz = 0

            # 带宽 (Hz)
            self.bandwidth_hz = self.rise_step_freq_khz * self.rise_step_num * 1e3

            # 距离分辨率 (m)
            if self.bandwidth_hz > 0:
                self.range_resolution_m = self.c / (2 * self.bandwidth_hz)
            else:
                self.range_resolution_m = 0

            # 最大不模糊距离 (m)
            if self.pulse_repetition_frequency_hz > 0:
                self.max_range_m = self.c / (2 * self.pulse_repetition_frequency_hz)
            else:
                self.max_range_m = 0

            # 计算多普勒(速度)参数
            self.calculate_doppler_parameters()

            # 清除缓存
            self._velocity_axis_cache = None
            self._range_axis_cache = None
        except Exception as e:
            # print(f"计算雷达参数失败: {e}")
            pass

    def calculate_doppler_parameters(self):
        """计算多普勒(速度)相关参数"""
        try:
            # PRI转换为秒
            pri_sec = self.pulse_repetition_interval_us * 1e-6

            if pri_sec <= 0 or self.chirp_num <= 0:
                self.velocity_resolution_mps = 0
                self.max_velocity_mps = 0
                return

            # 波长 (m)
            wavelength = self.c / self.fc

            # 最大不模糊速度 (m/s)
            # v_max = λ / (4 * PRI)
            self.max_velocity_mps = wavelength / (4 * pri_sec)

            # 速度分辨率 (m/s)
            # v_res = λ / (2 * T_cpi) = λ / (2 * N * PRI)
            t_cpi = self.chirp_num * pri_sec  # 相干处理间隔
            if t_cpi > 0:
                self.velocity_resolution_mps = wavelength / (2 * t_cpi)
            else:
                self.velocity_resolution_mps = 0
        except Exception as e:
            # print(f"计算多普勒参数失败: {e}")
            self.velocity_resolution_mps = 0
            self.max_velocity_mps = 0

    def get_velocity_axis(self):
        """获取速度轴数组 (m/s)"""
        if self._velocity_axis_cache is not None:
            return self._velocity_axis_cache

        if self.chirp_num <= 0 or self.max_velocity_mps <= 0:
            self._velocity_axis_cache = np.arange(self.chirp_num)
            return self._velocity_axis_cache

        try:
            # 从 -v_max 到 +v_max，共 chirp_num 个点
            # 注意：由于FFT的性质，需要fftshift来正确排列速度
            velocity_unshifted = np.linspace(0, 2*self.max_velocity_mps, self.chirp_num, endpoint=False)
            velocity_unshifted = np.where(velocity_unshifted > self.max_velocity_mps, 
                                        velocity_unshifted - 2*self.max_velocity_mps, 
                                        velocity_unshifted)

            # 应用fftshift以正确显示速度（负速度在左，正速度在右）
            self._velocity_axis_cache = np.fft.fftshift(velocity_unshifted)
        except Exception as e:
            # print(f"计算速度轴失败: {e}")
            self._velocity_axis_cache = np.linspace(-self.max_velocity_mps, self.max_velocity_mps, self.chirp_num)

        return self._velocity_axis_cache

    def get_range_axis(self):
        """获取距离轴数组 (m)"""
        if self._range_axis_cache is not None:
            return self._range_axis_cache

        if self.chirpRbCn <= 0 or self.range_resolution_m <= 0:
            self._range_axis_cache = np.arange(self.chirpRbCn)
            return self._range_axis_cache

        # 从 0 到 max_range，共 chirpRbCn 个点
        max_range_display = self.range_resolution_m * self.chirpRbCn
        self._range_axis_cache = np.linspace(0, max_range_display, self.chirpRbCn)
        return self._range_axis_cache

    def get_radar_params_hash(self):
        """获取雷达参数哈希，用于检测参数变化"""
        params_tuple = (
            self.chirp_num,
            self.chirpRbCn,
            self.rise_step_time,
            self.rise_step_num,
            self.gap_time,
            self.max_velocity_mps,
            self.range_resolution_m
        )
        return hash(params_tuple)

# 创建全局状态实例
g_state = GlobalState()


# ====================== 线程管理 ======================
def safe_thread_stop(thread):
    """安全停止线程"""
    if thread is None or not thread.is_alive():
        return

    g_state.running = False

    # 缩短等待时间，提升响应速度
    for _ in range(3):
        if not thread.is_alive():
            break
        time.sleep(0.005)


# ====================== 日志系统 ======================
def log_debug(msg, level="INFO"):
    """优化的日志记录"""
    try:
        if g_state.log_queue.qsize() < 40:
            timestamp = time.strftime('%H:%M:%S')
            g_state.log_queue.put(f"[{timestamp}] {level}: {msg}")
    except:
        pass


# ====================== 串口数据解析线程 ======================
def parse_adc_data(data_bytes, santx, points, chrips):
    """解析ADC数据(dtype=0)"""
    # 数据格式：每个样本是int16
    data_array = np.frombuffer(data_bytes, dtype=np.int16)

    # 验证数据大小
    expected_size = chrips * santx * points
    if len(data_array) < expected_size:
        # 数据不足，补零
        data_array = np.pad(data_array, (0, expected_size - len(data_array)), 'constant')
    elif len(data_array) > expected_size:
        # 数据过多，截取
        data_array = data_array[:expected_size]

    # 重新塑形为 (chrips, santx, points)
    try:
        adc_data = data_array.reshape((chrips, points, santx))
        # 转换为 (santx, chrips, points)
        adc_data = np.transpose(adc_data, (2, 0, 1))
    except ValueError:
        # 如果reshape失败，返回零数组
        adc_data = np.zeros((santx, chrips, points), dtype=np.int16)

    return adc_data


def parse_1dfft_data(data_bytes, santx, points, chrips):
    """解析1DFFT数据(dtype=2)"""
    data_array = np.frombuffer(data_bytes, dtype=np.int16)

    # 验证数据大小
    expected_size = santx * points * chrips * 2  # *2因为每个复数是2个int16
    if len(data_array) < expected_size:
        data_array = np.pad(data_array, (0, expected_size - len(data_array)), 'constant')
    elif len(data_array) > expected_size:
        data_array = data_array[:expected_size]

    # 转换为复数
    complex_data = data_array[0::2] + 1j * data_array[1::2]

    # 重新塑形为 (santx, points, chrips)
    try:
        fft1d_data = complex_data.reshape((santx, points, chrips)).astype(np.complex64)
    except ValueError:
        fft1d_data = np.zeros((santx, points, chrips), dtype=np.complex64)

    return fft1d_data


def parse_2dfft_data(data_bytes, santx, points, chrips):
    """解析2DFFT数据(dtype=3)"""
    data_array = np.frombuffer(data_bytes, dtype=np.int16)

    # 验证数据大小
    expected_size = santx * points * chrips * 2
    if len(data_array) < expected_size:
        data_array = np.pad(data_array, (0, expected_size - len(data_array)), 'constant')
    elif len(data_array) > expected_size:
        data_array = data_array[:expected_size]

    # 转换为复数
    complex_data = data_array[0::2] + 1j * data_array[1::2]

    # 重新塑形为 (santx, points, chrips)
    try:
        fft2d_data = complex_data.reshape((santx, points, chrips)).astype(np.complex64)
    except ValueError:
        fft2d_data = np.zeros((santx, points, chrips), dtype=np.complex64)

    # 对距离维和速度维做fftshift(最后两个维度)
    # fft2d_data = np.fft.fftshift(fft2d_data, axes=(1, 2))

    return fft2d_data


def serial_worker():
    """优化的串口数据解析线程"""
    buffer = b''
    frame_count = 0
    last_log_time = time.time()

    log_debug("串口线程启动", "DEBUG")

    while g_state.running:
        try:
            if not g_state.serial or not g_state.serial.is_open:
                time.sleep(0.05)
                continue

            # 批量读取数据
            if g_state.serial.in_waiting > 0:
                # 优化读取大小
                read_size = min(g_state.serial.in_waiting, 4096)
                new_data = g_state.serial.read(read_size)
                buffer += new_data

                # 限制缓冲区大小
                if len(buffer) > 512 * 1024:
                    buffer = buffer[-256*1024:]

            # 帧解析
            frames_parsed = 0
            while len(buffer) >= FRAME_HEADER_SIZE and g_state.running and frames_parsed < 10:  # 限制每轮解析帧数
                head_bytes = struct.pack('<I', INFOHAND_FRAME_HEAD)
                head_pos = buffer.find(head_bytes)

                if head_pos == -1:
                    buffer = b''
                    break

                if head_pos > 0:
                    buffer = buffer[head_pos:]

                if len(buffer) < FRAME_HEADER_SIZE:
                    break

                try:
                    header = struct.unpack(FRAME_HEADER_FORMAT, buffer[:FRAME_HEADER_SIZE])
                    fhead, findex, cpack, tpack, dtype, santx, crc16, points, chrips, dbytes = header

                    total_len = FRAME_HEADER_SIZE + dbytes + FRAME_TAIL_SIZE
                    if len(buffer) < total_len:
                        break

                    # 验证帧尾
                    tail_val = struct.unpack('<I', buffer[FRAME_HEADER_SIZE + dbytes:total_len])[0]
                    if tail_val != INFOHAND_FRAME_TAIL:
                        buffer = buffer[1:]
                        continue

                    # 提取数据部分
                    data_section = buffer[FRAME_HEADER_SIZE:FRAME_HEADER_SIZE + dbytes]

                    # 根据数据类型解析数据
                    data_packet = None

                    if dtype == 0:    # ADC数据
                        adc_data = parse_adc_data(data_section, santx, points, chrips)
                        data_packet = {
                            "type": "ADC",
                            "data": adc_data,
                            "frame_idx": findex,
                            "santx": santx,
                            "points": points,
                            "chrips": chrips,
                            "dtype": dtype
                        }
                    elif dtype == 2:  # 1DFFT数据
                        fft1d_data = parse_1dfft_data(data_section, santx, points, chrips)
                        data_packet = {
                            "type": "1DFFT",
                            "data": fft1d_data,
                            "frame_idx": findex,
                            "santx": santx,
                            "points": points,
                            "chrips": chrips,
                            "dtype": dtype
                        }
                    elif dtype == 3:  # 2DFFT数据
                        fft2d_data = parse_2dfft_data(data_section, santx, points, chrips)
                        data_packet = {
                            "type": "2DFFT",
                            "data": fft2d_data,
                            "frame_idx": findex,
                            "santx": santx,
                            "points": points,
                            "chrips": chrips,
                            "dtype": dtype
                        }

                    if data_packet:
                        # 记录当前数据类型
                        g_state.last_dtype = dtype

                        # 非阻塞放入队列
                        try:
                            g_state.data_queue.put_nowait(data_packet)
                            frame_count += 1
                            g_state.received_frames += 1
                            frames_parsed += 1

                            # 减少日志输出频率
                            current_time = time.time()
                            if current_time - last_log_time > 3.0 and frame_count % 50 == 0:
                                log_debug(f"已接收 {frame_count} 帧 (类型: {dtype})", "INFO")
                                last_log_time = current_time
                        except queue.Full:
                            # 队列满时跳过一些帧
                            g_state.frame_skip_count += 1
                            # 每跳过100帧记录一次
                            if g_state.frame_skip_count % 100 == 0:
                                log_debug(f"队列已满，已跳过 {g_state.frame_skip_count} 帧", "WARNING")
                except Exception:
                    buffer = buffer[1:]
                    continue

                buffer = buffer[total_len:]
        except serial.SerialException:
            time.sleep(0.1)
        except Exception:
            time.sleep(0.1)

    log_debug(f"串口线程退出，接收 {frame_count} 帧", "INFO")


# ====================== 数据处理线程 ======================
def data_processor(app):
    """数据处理线程 - 优化版本，包含1DFFT处理，标记两个峰值"""
    log_debug("数据处理线程启动", "DEBUG")

    last_log_time = time.time()
    processed_count = 0
    skip_next = False  # 跳帧标志

    # 用于静态杂波滤除的参考帧
    static_clutter_ref = None
    static_clutter_initialized = False
    static_clutter_frame_count = 0

    # 汉宁窗预计算
    hanning_window = None

    # 距离门数量（保留70个距离bin）
    RANGE_BINS = 70

    while g_state.running:
        try:
            start_time = time.time()

            try:
                # 动态调整超时时间
                timeout = 0.3 if processed_count > 0 else 0.5
                data_packet = g_state.data_queue.get(timeout=timeout)
                g_state.queue_wait_time = time.time() - start_time
            except queue.Empty:
                time.sleep(0.02)
                continue

            # 智能跳帧机制：如果处理不过来，跳过一些帧
            if skip_next and processed_count > 10:
                # 检查队列中是否还有数据
                if g_state.data_queue.qsize() > 2:
                    skip_next = False  # 处理这一帧，但设置下一帧跳过
                    continue
                skip_next = False

            # 根据数据类型处理数据
            data_type = data_packet.get("type", "UNKNOWN")

            if data_type == "ADC":
                # ADC数据处理 - 1DFFT计算
                adc_data = data_packet["data"]
                frame_idx = data_packet["frame_idx"]
                santx = data_packet["santx"]
                points = data_packet["points"]
                chrips = data_packet["chrips"]

                # 初始化或更新汉宁窗
                if hanning_window is None or len(hanning_window) != points:
                    hanning_window = np.hanning(points).reshape(1, -1)

                # 处理每个RX通道
                processed_data = []
                max_rx = min(santx, g_state.n_RX)

                # 用于1DFFT的数据容器
                fft1d_results = []  # 存储每个RX通道的1DFFT结果

                for rx_idx in range(max_rx):
                    # 获取该通道的所有chirp的时域数据
                    time_domain = adc_data[rx_idx]      # shape: (chrips, points)

                    # 对每个chirp应用汉宁窗
                    # hanning_window shape: (1, points) 广播到 (chrips, points)
                    windowed_data = time_domain * hanning_window

                    # 执行1DFFT（距离维FFT）
                    # 对每个chirp做FFT，保留前RANGE_BINS个点
                    fft1d = np.fft.fft(windowed_data, axis=1)[:, :RANGE_BINS]

                    # 如果还没有初始化静态杂波参考帧
                    if not static_clutter_initialized:
                        # 收集前10帧用于建立静态杂波模型
                        if static_clutter_frame_count < 10:
                            if static_clutter_ref is None:
                                static_clutter_ref = []

                            # 存储当前帧的FFT数据
                            while len(static_clutter_ref) <= rx_idx:
                                static_clutter_ref.append([])

                            if len(static_clutter_ref[rx_idx]) < 10:
                                static_clutter_ref[rx_idx].append(fft1d.copy())
                                static_clutter_frame_count += 1

                            # 如果所有RX通道都收集了10帧，计算平均静态杂波
                            all_collected = True
                            for rx in range(max_rx):
                                if len(static_clutter_ref[rx]) < 10:
                                    all_collected = False
                                    break

                            if all_collected:
                                static_clutter_ref_avg = []
                                for rx in range(max_rx):
                                    # 计算10帧的平均值作为静态杂波参考
                                    clutter_avg = np.mean(static_clutter_ref[rx], axis=0)
                                    static_clutter_ref_avg.append(clutter_avg)

                                static_clutter_ref = static_clutter_ref_avg
                                static_clutter_initialized = True
                                log_debug(f"静态杂波参考帧建立完成", "INFO")
                    else:
                        # 静态杂波滤除：减去参考帧
                        fft1d = fft1d - static_clutter_ref[rx_idx]

                    # 存储1DFFT结果（复数形式）
                    fft1d_results.append(fft1d)

                    # 计算幅度用于显示
                    mag = np.abs(fft1d)

                    # 限制计算量：如果chirp太多，只取一部分用于显示
                    max_chirps = min(chrips, 32)  # 最多显示32个chirp
                    if chrips > max_chirps:
                        step = chrips // max_chirps
                        time_domain_sampled = time_domain[::step][:max_chirps]
                        fft1d_sampled = fft1d[::step][:max_chirps]
                        mag_sampled = mag[::step][:max_chirps]
                    else:
                        time_domain_sampled = time_domain
                        fft1d_sampled = fft1d
                        mag_sampled = mag

                    # 计算平均频谱（所有chirp的平均）
                    avg_mag = np.mean(mag, axis=0)

                    # 找到幅值最高的两个点
                    # 使用临时数组查找两个峰值，避免靠得太近
                    peak_indices = []
                    peak_values = []

                    # 复制数组用于查找
                    temp_mag = avg_mag.copy()

                    for _ in range(2):  # 找两个峰值
                        if len(temp_mag) == 0:
                            break

                        # 找到当前最大值
                        current_peak_idx = np.argmax(temp_mag)
                        current_peak_val = temp_mag[current_peak_idx]

                        if current_peak_val <= 0:
                            break

                        peak_indices.append(current_peak_idx)
                        peak_values.append(current_peak_val)

                        # 将当前峰值附近5个点置零，避免找到相邻点
                        start_idx = max(0, current_peak_idx - 3)
                        end_idx = min(len(temp_mag), current_peak_idx + 4)
                        temp_mag[start_idx:end_idx] = 0

                    # 计算峰值对应的距离
                    peak_distances = []
                    for idx in peak_indices:
                        if g_state.range_resolution_m > 0:
                            peak_distances.append(idx * g_state.range_resolution_m)
                        else:
                            peak_distances.append(idx)

                    # 计算频域数据（用于ADC视图显示）
                    freq_domain = np.fft.rfft(time_domain_sampled, axis=1)
                    freq_mag = np.abs(freq_domain)

                    processed_data.append({
                        "time_domain": time_domain_sampled,
                        "freq_domain": freq_domain,
                        "freq_mag": freq_mag,
                        "avg_freq": np.mean(freq_mag, axis=0),
                        "chirps_shown": min(chrips, max_chirps),
                        "fft1d": fft1d_sampled,           # 1DFFT结果
                        "mag": mag_sampled,               # 幅度
                        "avg_mag": avg_mag,               # 平均幅度（RANGE_BINS个点）
                        "peak_indices": peak_indices,     # 峰值索引列表
                        "peak_values": peak_values,       # 峰值幅度列表
                        "peak_distances": peak_distances  # 峰值距离列表
                    })

                plot_data = {
                    "type": "ADC_PROCESSED",              # 处理后的ADC数据
                    "data": processed_data,
                    "frame_idx": frame_idx,
                    "timestamp": time.time(),
                    "santx": max_rx,
                    "points": points,
                    "chrips": chrips,
                    "range_bins": RANGE_BINS,             # 距离门数
                    "fft1d_results": fft1d_results,       # 完整的1DFFT结果
                    "static_clutter_ready": static_clutter_initialized  # 静态杂波滤除状态
                }

                # 更新绘图数据
                with app.plot_lock:
                    app.plot_data = plot_data
                    app.data_ready = True
                    app.static_clutter_ready = static_clutter_initialized

            elif data_type == "1DFFT":
                # 原有的1DFFT数据处理代码
                fft1d_data = data_packet["data"]
                frame_idx = data_packet["frame_idx"]
                santx = data_packet["santx"]
                points = data_packet["points"]
                chrips = data_packet["chrips"]

                processed_data = []
                max_rx = min(santx, g_state.n_RX)

                for rx_idx in range(max_rx):
                    fft1d = fft1d_data[rx_idx]
                    mag = np.abs(fft1d)
                    avg_mag = np.mean(mag, axis=1)

                    # 找到幅值最高的两个点
                    temp_mag = avg_mag.copy()
                    peak_indices = []
                    peak_values = []

                    for _ in range(2):
                        if len(temp_mag) == 0:
                            break
                        current_peak_idx = np.argmax(temp_mag)
                        current_peak_val = temp_mag[current_peak_idx]

                        if current_peak_val <= 0:
                            break

                        peak_indices.append(current_peak_idx)
                        peak_values.append(current_peak_val)

                        # 将当前峰值附近5个点置零
                        start_idx = max(0, current_peak_idx - 3)
                        end_idx = min(len(temp_mag), current_peak_idx + 4)
                        temp_mag[start_idx:end_idx] = 0

                    # 计算峰值对应的距离
                    peak_distances = []
                    for idx in peak_indices:
                        if g_state.range_resolution_m > 0:
                            peak_distances.append(idx * g_state.range_resolution_m)
                        else:
                            peak_distances.append(idx)

                    processed_data.append({
                        "fft1d": fft1d,
                        "mag": mag,
                        "avg_mag": avg_mag,
                        "peak_indices": peak_indices,
                        "peak_values": peak_values,
                        "peak_distances": peak_distances
                    })

                plot_data = {
                    "type": "1DFFT",
                    "data": processed_data,
                    "frame_idx": frame_idx,
                    "timestamp": time.time(),
                    "santx": max_rx,
                    "points": points,
                    "chrips": chrips
                }

                # 更新绘图数据
                with app.plot_lock:
                    app.plot_data = plot_data
                    app.data_ready = True

            elif data_type == "2DFFT":
                # 原有的2DFFT数据处理代码
                fft2d_data = data_packet["data"]
                frame_idx = data_packet["frame_idx"]
                santx = data_packet["santx"]
                points = data_packet["points"]
                chrips = data_packet["chrips"]

                processed_data = []
                max_rx = min(santx, g_state.n_RX)

                for rx_idx in range(max_rx):
                    fft2d_slice = fft2d_data[rx_idx]
                    cVb_shifted = np.fft.fftshift(fft2d_slice, axes=0)
                    mag = np.abs(cVb_shifted)

                    mag_max = np.max(mag)
                    if mag_max > 0:
                        mag_db = 20 * np.log10(np.clip(mag / mag_max, 1e-8, 1.0))
                        mag_db = np.clip(mag_db, -80, 0)
                    else:
                        mag_db = np.zeros_like(mag) - 80

                    processed_data.append({
                        "mag_db": mag_db,
                        "mag": mag,
                        "fft2d_data": cVb_shifted
                    })

                plot_data = {
                    "type": "2DFFT",
                    "data": processed_data,
                    "frame_idx": frame_idx,
                    "timestamp": time.time(),
                    "santx": max_rx,
                    "points": points,
                    "chrips": chrips
                }

                # 更新绘图数据
                with app.plot_lock:
                    app.plot_data = plot_data
                    app.data_ready = True
            else:
                # 未知数据类型，跳过
                continue

            # 性能统计
            current_time = time.time()
            g_state.frame_timestamps.append(current_time)

            # 限制时间戳列表大小
            if len(g_state.frame_timestamps) > 100:
                g_state.frame_timestamps = g_state.frame_timestamps[-100:]

            g_state.processing_time = time.time() - start_time
            processed_count += 1

            # 动态跳帧：如果处理时间过长，设置下一帧跳过
            if g_state.processing_time > 0.1:  # 如果处理超过100ms
                skip_next = True

            # 减少日志输出
            if current_time - last_log_time > 5.0:
                fps = len([t for t in g_state.frame_timestamps if current_time - t < 1.0])
                queue_size = g_state.data_queue.qsize()
                log_debug(f"处理帧 {processed_count} | FPS: {fps:.1f} | 队列: {queue_size} | 处理时间: {g_state.processing_time*1000:.1f}ms", "INFO")
                last_log_time = current_time
                processed_count = 0
        except Exception as e:
            # 简化错误处理
            pass

    log_debug("数据处理线程退出", "INFO")


# ====================== GUI主类 ======================
class RadarVisualizerGUI:
    def __init__(self, root):
        version_timestamp = "2026-03-18 08:32:30"
        self.root = root
        self.root.title(f"广州市丰海科技股份有限公司 - 隔空科技24G毫米波雷达可视化工具(v1.0.0 - {version_timestamp}) @ 卢家乐")
        self.root.geometry("1400x900")
        self.root.minsize(1000, 600)

        # 设置全局样式
        self.setup_style()

        self.chinese_font_name = chinese_font_name

        # 核心变量
        self.plot_lock = threading.Lock()
        self.plot_data = None
        self.data_ready = False
        self.static_clutter_ready = False
        self.last_update_time = 0
        self.im_objs = []
        self.cbars = []
        self.axes = None

        # 3D绘图相关变量
        self.use_3d_mode = False
        self.axes_3d = None
        self.plot_3d_objects = []
        self.current_view_angle = {'elev': 30, 'azim': 45}

        # 统计变量
        self.frame_count = 0
        self.fps = 0
        self.last_fps_calc_time = time.time()

        # 绘图优化
        self.plot_cache = {}            # 绘图缓存
        self.last_plot_type = None
        self.skip_plot_counter = 0      # 跳帧计数器

        # 性能配置
        self.target_fps = 6             # 适中的FPS
        self.min_update_interval = 1.0 / self.target_fps
        self.last_plot_draw_time = 0
        self.plot_draw_interval = 0.12  # 绘图间隔

        # 当前显示的数据类型
        self.current_display_type = -1

        # 创建UI
        self.create_widgets()

        # 延迟初始化绘图区域
        self.root.after(300, self.init_plot_area)

        # 绑定事件
        self.root.protocol("WM_DELETE_WINDOW", self.on_closing)

        # 启动任务
        self.schedule_tasks()

        # 初始日志
        self.log("程序启动完成", "success")

    def setup_style(self):
        """设置Tkinter样式"""
        style = ttk.Style(self.root)

        # 设置主题
        if platform.system() == "Windows":
            style.theme_use('clam')
        else:
            style.theme_use('alt')

        # 配置颜色方案
        bg_color = '#f0f2f5'
        frame_bg = '#ffffff'
        accent_color = '#165DFF'
        text_color = '#333333'
        light_color = '#e8eaed'

        # 配置样式
        style.configure('.', 
                       background=bg_color,
                       foreground=text_color,
                       font=('Microsoft YaHei', 9))

        # 按钮样式
        style.configure('TButton',
                       padding=5,
                       relief='flat',
                       background=accent_color,
                       foreground='white',
                       font=('Microsoft YaHei', 9))

        style.map('TButton',
                 background=[('active', '#0E42D2'), ('disabled', light_color)],
                 foreground=[('disabled', '#999999')])

        # 标签样式
        style.configure('TLabel',
                       background=bg_color,
                       foreground=text_color,
                       font=('Microsoft YaHei', 9))

        # 输入框样式
        style.configure('TEntry',
                       padding=3,
                       relief='flat',
                       fieldbackground='white',
                       borderwidth=1)

        # 组合框样式
        style.configure('TCombobox',
                       padding=3,
                       relief='flat',
                       fieldbackground='white')

        # 框架样式
        style.configure('TLabelframe',
                       background=bg_color,
                       foreground=text_color,
                       borderwidth=1)

        style.configure('TLabelframe.Label',
                       background=bg_color,
                       foreground=accent_color,
                       font=('Microsoft YaHei', 10, 'bold'))

        # 配置主窗口背景
        self.root.configure(bg=bg_color)

    def create_widgets(self):
        """创建完整的UI组件"""
        # 主框架
        main_frame = ttk.Frame(self.root, padding="8")
        main_frame.pack(fill=tk.BOTH, expand=True)

        # ==================== 顶部控制栏 ====================
        control_frame = ttk.LabelFrame(main_frame, text="控制中心", padding="8")
        control_frame.pack(fill=tk.X, pady=(0, 8))

        # 第一行：串口控制
        row1 = ttk.Frame(control_frame)
        row1.pack(fill=tk.X, pady=(0, 6))

        ttk.Label(row1, text="串口:").grid(row=0, column=0, padx=(0, 5), pady=2, sticky='w')
        self.port_var = tk.StringVar()
        self.port_combo = ttk.Combobox(row1, textvariable=self.port_var, state="readonly", width=14)
        self.port_combo.grid(row=0, column=1, padx=(0, 15), pady=2)

        ttk.Label(row1, text="波特率:").grid(row=0, column=2, padx=(0, 5), pady=2, sticky='w')
        self.baud_var = tk.StringVar(value=str(DEFAULT_BAUD_RATE))
        self.baud_combo = ttk.Combobox(row1, textvariable=self.baud_var, state="readonly", width=12)
        self.baud_combo['values'] = [str(rate) for rate in BAUD_RATES]
        self.baud_combo.current(BAUD_RATES.index(DEFAULT_BAUD_RATE))
        self.baud_combo.grid(row=0, column=3, padx=(0, 15), pady=2)

        self.start_btn = ttk.Button(row1, text="开始接收", command=self.start_receive, width=10)
        self.start_btn.grid(row=0, column=4, padx=(0, 8), pady=2)

        self.stop_btn = ttk.Button(row1, text="停止接收", command=self.stop_receive, state=tk.DISABLED, width=10)
        self.stop_btn.grid(row=0, column=5, padx=(0, 8), pady=2)

        ttk.Button(row1, text="刷新串口", command=self.refresh_ports, width=10).grid(row=0, column=6, pady=2)

        # 第二行：参数配置
        row2 = ttk.Frame(control_frame)
        row2.pack(fill=tk.X, pady=2)

        # 所有参数放在同一行，使用更紧凑的布局
        params = [
            ("起始频率(MHz):", "start_freq_var", g_state.start_freq_mhz, 6),
            ("chirp数      :", "chirp_num_var", g_state.chirp_num, 5),
            ("距离门数     :", "chirpRbCn_var", g_state.chirpRbCn, 5),
            ("RX通道数     :", "n_RX_var", g_state.n_RX, 4),
            ("上升步长时间 :", "rise_step_time_var", g_state.rise_step_time, 5),
            ("上升步频(kHz):", "rise_step_freq_khz_var", g_state.rise_step_freq_khz, 6),
            ("上升步数     :", "rise_step_num_var", g_state.rise_step_num, 5),
            ("间隙时间     :", "gap_time_var", g_state.gap_time, 6),
            ("采样点数     :", "samples_var", g_state.samples, 5)
        ]

        # 动态创建参数输入框 - 所有参数放在同一行
        col = 0
        for label_text, var_name, default_value, width in params:
            ttk.Label(row2, text=label_text).grid(row=0, column=col, padx=(0, 2), pady=2, sticky='w')
            col += 1

            var = tk.StringVar(value=str(default_value))
            setattr(self, var_name, var)
            ttk.Entry(row2, textvariable=var, width=width).grid(row=0, column=col, padx=(0, 10), pady=2)
            col += 1

        # 在参数行后面添加操作按钮
        ttk.Button(row2, text="更新参数", command=self.update_all_params, width=12).grid(row=0, column=col, padx=(10, 5), pady=2)
        col += 1

        ttk.Button(row2, text="重置参数", command=self.reset_parameters, width=12).grid(row=0, column=col, padx=(0, 10), pady=2)
        col += 1

        # 第三行：3D控制和操作按钮
        row3 = ttk.Frame(control_frame)
        row3.pack(fill=tk.X, pady=(6, 0))

        # 3D控制
        ttk.Button(row3, text="切换3D/2D模式", command=self.toggle_3d_mode, width=14).pack(side=tk.LEFT, padx=2)
        ttk.Button(row3, text="重置视角", command=self.reset_3d_view, width=10).pack(side=tk.LEFT, padx=2)

        ttk.Label(row3, text="仰角:").pack(side=tk.LEFT, padx=(10, 2))
        self.elev_var = tk.IntVar(value=30)
        elev_slider = ttk.Scale(row3, from_=0, to=90, variable=self.elev_var, 
                               orient=tk.HORIZONTAL, length=80,
                               command=self.update_3d_view)
        elev_slider.pack(side=tk.LEFT, padx=2)

        ttk.Label(row3, text="方位角:").pack(side=tk.LEFT, padx=(10, 2))
        self.azim_var = tk.IntVar(value=45)
        azim_slider = ttk.Scale(row3, from_=0, to=360, variable=self.azim_var,
                               orient=tk.HORIZONTAL, length=80,
                               command=self.update_3d_view)
        azim_slider.pack(side=tk.LEFT, padx=2)

        # 旋转动画控制
        self.rotate_var = tk.BooleanVar(value=False)
        ttk.Checkbutton(row3, text="自动旋转", variable=self.rotate_var, 
                       command=self.toggle_rotation).pack(side=tk.LEFT, padx=10)

        # ==================== 主内容区域 ====================
        content_frame = ttk.Frame(main_frame)
        content_frame.pack(fill=tk.BOTH, expand=True)

        # 左侧面板
        left_panel = ttk.Frame(content_frame, width=300)
        left_panel.pack(side=tk.LEFT, fill=tk.BOTH, padx=(0, 8))
        left_panel.pack_propagate(False)

        # 雷达参数显示
        param_frame = ttk.LabelFrame(left_panel, text="📊 雷达参数", padding="6")
        param_frame.pack(fill=tk.X, pady=(0, 6))

        self.param_text = tk.Text(param_frame, height=10, font=("Consolas", 9), bg='#f8f9fa', relief='flat', bd=1)
        self.param_text.pack(fill=tk.X)
        self.param_text.config(state='disabled')

        # 数据类型信息
        data_type_frame = ttk.LabelFrame(left_panel, text="📋 数据类型", padding="6")
        data_type_frame.pack(fill=tk.X, pady=(0, 6))

        self.data_type_text = tk.Text(data_type_frame, height=5, font=("Consolas", 9), bg='#f8f9fa', relief='flat', bd=1)
        self.data_type_text.pack(fill=tk.X)
        self.data_type_text.config(state='disabled')

        # 统计信息 - 增加高度确保显示完整
        stats_frame = ttk.LabelFrame(left_panel, text="📈 运行统计", padding="6")
        stats_frame.pack(fill=tk.X, pady=(0, 6))

        self.stats_text = tk.Text(stats_frame, height=8, font=("Consolas", 9), bg='#f8f9fa', relief='flat', bd=1)
        self.stats_text.pack(fill=tk.X)
        self.stats_text.config(state='disabled')

        # 性能控制
        control_frame2 = ttk.LabelFrame(left_panel, text="⚙️ 性能设置", padding="6")
        control_frame2.pack(fill=tk.X, pady=(0, 0))

        perf_frame = ttk.Frame(control_frame2)
        perf_frame.pack(fill=tk.X, pady=2)

        ttk.Label(perf_frame, text="绘图质量:").pack(side=tk.LEFT, padx=(0, 5))
        self.quality_var = tk.StringVar(value="中等")
        quality_combo = ttk.Combobox(perf_frame, textvariable=self.quality_var, 
                                    values=["最低", "较低", "中等", "较高", "最高"],
                                    state="readonly", width=8)
        quality_combo.pack(side=tk.LEFT)
        quality_combo.bind("<<ComboboxSelected>>", self.change_quality)

        # 右侧绘图区域
        plot_frame = ttk.LabelFrame(content_frame, text="📺 雷达数据可视化", padding="6")
        plot_frame.pack(side=tk.RIGHT, fill=tk.BOTH, expand=True)

        self.plot_container = ttk.Frame(plot_frame)
        self.plot_container.pack(fill=tk.BOTH, expand=True)

        # 日志面板
        log_frame = ttk.LabelFrame(main_frame, text="📜 系统日志", padding="6")
        log_frame.pack(fill=tk.X, pady=(8, 0))

        self.log_text = scrolledtext.ScrolledText(log_frame, height=4, 
                                                 font=("Consolas", 9),
                                                 bg='#f8f9fa',
                                                 relief='flat',
                                                 bd=1)
        self.log_text.pack(fill=tk.BOTH, expand=True)

        # 配置日志颜色
        self.log_text.tag_config('success', foreground='#008000', font=("Consolas", 9))
        self.log_text.tag_config('error', foreground='#ff4444', font=("Consolas", 9))
        self.log_text.tag_config('warning', foreground='#ff8800', font=("Consolas", 9))
        self.log_text.tag_config('info', foreground='#165DFF', font=("Consolas", 9))

        # 初始刷新
        self.refresh_ports()
        self.update_params_display()
        self.update_data_type_display()

    def toggle_3d_mode(self):
        """切换3D/2D模式"""
        self.use_3d_mode = not self.use_3d_mode
        mode_text = "3D" if self.use_3d_mode else "2D"
        self.log(f"切换到{mode_text}模式", "info")

        # 重新设置绘图布局
        if g_state.last_dtype != -1:
            self.setup_plot_layout_for_type(g_state.last_dtype)
        else:
            if self.use_3d_mode:
                self.setup_default_3d_plot_layout()
            else:
                self.setup_default_plot_layout(70)

    def reset_3d_view(self):
        """重置3D视角"""
        self.current_view_angle = {'elev': 30, 'azim': 45}
        self.elev_var.set(30)
        self.azim_var.set(45)
        self.update_3d_display()

    def update_3d_view(self, event=None):
        """更新3D视角"""
        self.current_view_angle = {
            'elev': self.elev_var.get(),
            'azim': self.azim_var.get()
        }
        self.update_3d_display()

    def update_3d_display(self):
        """更新3D显示"""
        if not self.use_3d_mode or not hasattr(self, 'axes_3d'):
            return

        # 更新所有3D子图的角度
        if isinstance(self.axes_3d, np.ndarray):
            for ax in self.axes_3d.flat:
                if hasattr(ax, 'view_init'):
                    ax.view_init(elev=self.current_view_angle['elev'],
                               azim=self.current_view_angle['azim'])
        elif hasattr(self.axes_3d, 'view_init'):
            self.axes_3d.view_init(elev=self.current_view_angle['elev'],
                                  azim=self.current_view_angle['azim'])

        if hasattr(self, 'canvas'):
            self.canvas.draw_idle()

    def toggle_rotation(self):
        """切换自动旋转"""
        if self.rotate_var.get():
            self.log("启用自动旋转", "info")
        else:
            self.log("禁用自动旋转", "info")

    def init_plot_area(self):
        """初始化绘图区域"""
        try:
            # 优化Matplotlib配置
            plt.style.use('fast')

            # 根据数据类型创建不同的图布局
            self.setup_plot_layout_for_type(0)  # 初始设置为ADC类型

            self.log("绘图区域初始化完成", "success")
        except Exception as e:
            self.log(f"初始化绘图失败: {str(e)}", "error")

    def setup_plot_layout_for_type(self, data_type):
        """根据数据类型设置绘图布局"""
        try:
            # 清理旧的绘图对象
            if hasattr(self, 'fig'):
                plt.close(self.fig)
            self.im_objs.clear()
            self.cbars.clear()
            self.axes = None
            self.axes_3d = None
            self.plot_3d_objects = []

            # 清空plot_container中的内容
            for widget in self.plot_container.winfo_children():
                widget.destroy()

            # 根据质量设置参数
            quality = self.quality_var.get()
            dpi_values = {"最低": 50, "较低": 60, "中等": 70, "较高": 80, "最高": 90}
            dpi = dpi_values.get(quality, 90)

            # 创建新的图
            if self.use_3d_mode:
                # 3D模式
                if data_type == 0 or data_type == 2:  # ADC或1DFFT数据
                    self.setup_adc_3d_plot_layout(dpi)
                elif data_type == 3:  # 2DFFT数据
                    self.setup_2dfft_3d_plot_layout(dpi)
                else:
                    self.setup_default_3d_plot_layout(dpi)
            else:
                # 2D模式 - 主要显示时域和1DFFT
                if data_type == 0 or data_type == 2:  # ADC或1DFFT数据
                    self.setup_2d_adc_fft_plot_layout(dpi)
                elif data_type == 3:  # 2DFFT数据
                    self.setup_2dfft_plot_layout(dpi)
                else:
                    self.setup_default_plot_layout(dpi)

            # 设置背景色
            self.fig.patch.set_facecolor('#ffffff')

            # 创建画布
            self.canvas = FigureCanvasTkAgg(self.fig, master=self.plot_container)
            canvas_widget = self.canvas.get_tk_widget()
            canvas_widget.configure(bg='#ffffff', bd=0, highlightthickness=0)
            canvas_widget.pack(fill=tk.BOTH, expand=True)

            # 初始绘制
            self.canvas.draw()

            # 更新当前显示的数据类型
            self.current_display_type = data_type
        except Exception as e:
            self.log(f"设置绘图布局失败: {str(e)}", "error")

    def setup_2d_adc_fft_plot_layout(self, dpi=70):
        """设置2D模式下的时域和1DFFT绘图布局 - 两路天线显示"""
        # 显示两路天线(RX1和RX2)
        display_rx = min(2, g_state.n_RX)  # 最多显示2路
        
        # 创建2行2列的布局：每行对应一个RX通道，每列对应时域和1DFFT
        self.fig, axes = plt.subplots(display_rx, 2, 
                                      figsize=(10, 4 * display_rx),
                                      dpi=dpi,
                                      constrained_layout=True)
        
        # 确保axes是2维数组
        if display_rx == 1:
            axes = axes.reshape(1, 2)
        self.axes = axes

        font_props = {'family': self.chinese_font_name, 'size': 10} if self.chinese_font_name != "DejaVu Sans" else {'size': 10}

        for rx_idx in range(display_rx):
            ax_time = self.axes[rx_idx, 0]  # 时域图
            ax_fft = self.axes[rx_idx, 1]   # 1DFFT图

            # 设置时域图
            ax_time.set_xlabel("采样点", **font_props)
            ax_time.set_ylabel("幅度", **font_props)
            ax_time.set_title(f"RX{rx_idx+1} - 时域信号", **font_props)
            ax_time.grid(True, alpha=0.2, linestyle='-', linewidth=0.3)

            # 设置1DFFT图
            ax_fft.set_xlabel("距离门", **font_props)
            ax_fft.set_ylabel("幅度", **font_props)
            ax_fft.set_title(f"RX{rx_idx+1} - 1DFFT距离谱", **font_props)
            ax_fft.grid(True, alpha=0.2, linestyle='-', linewidth=0.3)

    def setup_adc_3d_plot_layout(self, dpi=70):
        """设置ADC数据的3D绘图布局"""
        # 确保至少显示一个RX通道
        display_rx = max(1, g_state.n_RX)

        if display_rx > 1:
            self.fig, axes = plt.subplots(display_rx, 2, 
                                          figsize=(10, 3.5 * display_rx),
                                          dpi=dpi,
                                          subplot_kw={'projection': '3d'},
                                          constrained_layout=True)
            self.axes_3d = np.array(axes)
        else:
            self.fig, axes = plt.subplots(1, 2, 
                                          figsize=(12, 5),
                                          dpi=dpi,
                                          subplot_kw={'projection': '3d'},
                                          constrained_layout=True)
            self.axes_3d = np.array([axes])

        font_props = {'family': self.chinese_font_name, 'size': 9} if self.chinese_font_name != "DejaVu Sans" else {'size': 9}

        for rx_idx in range(display_rx):
            if display_rx > 1:
                ax_time = self.axes_3d[rx_idx, 0]
                ax_freq = self.axes_3d[rx_idx, 1]
            else:
                ax_time = self.axes_3d[0, 0]
                ax_freq = self.axes_3d[0, 1]

            # 设置3D时域图
            ax_time.set_xlabel("采样点", **font_props)
            ax_time.set_ylabel("Chirp", **font_props)
            ax_time.set_zlabel("幅度", **font_props)
            ax_time.set_title(f"RX{rx_idx+1} - 时域信号(3D)", **font_props)
            ax_time.grid(True, alpha=0.3)

            # 设置3D频域图
            ax_freq.set_xlabel("频率", **font_props)
            ax_freq.set_ylabel("Chirp", **font_props)
            ax_freq.set_zlabel("幅度", **font_props)
            ax_freq.set_title(f"RX{rx_idx+1} - 频域信号(3D)", **font_props)
            ax_freq.grid(True, alpha=0.3)

            # 设置初始视角
            ax_time.view_init(elev=self.current_view_angle['elev'],
                            azim=self.current_view_angle['azim'])
            ax_freq.view_init(elev=self.current_view_angle['elev'],
                            azim=self.current_view_angle['azim'])

    def setup_2dfft_3d_plot_layout(self, dpi=70):
        """设置2DFFT数据的3D绘图布局"""
        # 确保至少显示一个RX通道
        display_rx = max(1, g_state.n_RX)

        if display_rx > 1:
            self.fig, axes = plt.subplots(1, display_rx, 
                                          figsize=(5 * display_rx, 4),
                                          dpi=dpi,
                                          subplot_kw={'projection': '3d'},
                                          constrained_layout=True)
            self.axes_3d = np.array(axes)
        else:
            self.fig, ax = plt.subplots(1, 1, 
                                        figsize=(8, 5),
                                        dpi=dpi,
                                        subplot_kw={'projection': '3d'},
                                        constrained_layout=True)
            self.axes_3d = np.array([ax])

        font_props = {'family': self.chinese_font_name, 'size': 9} if self.chinese_font_name != "DejaVu Sans" else {'size': 9}

        # 计算速度轴
        velocity_axis = g_state.get_velocity_axis()
        v_max = g_state.max_velocity_mps
        v_res = g_state.velocity_resolution_mps
        range_axis = g_state.get_range_axis()
        range_res = g_state.range_resolution_m
        max_range = g_state.max_range_m

        for idx in range(display_rx):
            if display_rx > 1:
                ax = self.axes_3d[idx]
            else:
                ax = self.axes_3d[0]

            if v_max > 0 and len(velocity_axis) > 1:
                # 显示实际的速度值
                ax.set_xlabel(f"速度 (m/s) [±{v_max:.1f}]", **font_props)
            else:
                ax.set_xlabel("速度单元", **font_props)

            if range_res > 0 and len(range_axis) > 1:
                ax.set_ylabel(f"距离 (m) [0~{max_range:.1f}]", **font_props)
            else:
                ax.set_ylabel("距离门", **font_props)

            ax.set_zlabel("幅度(dB)", **font_props)

            # 设置标题包含物理参数信息
            if v_max > 0 and range_res > 0:
                ax.set_title(f"RX{idx+1} - 距离-速度谱(3D)\n"
                           f"速度范围: ±{v_max:.2f} m/s, 分辨率: {v_res:.3f} m/s\n"
                           f"距离范围: 0~{max_range:.2f} m, 分辨率: {range_res:.3f} m", 
                           **font_props)
            else:
                ax.set_title(f"RX{idx+1} - 距离-速度谱(3D)", **font_props)

            ax.grid(True, alpha=0.3)

            # 设置初始视角
            ax.view_init(elev=self.current_view_angle['elev'],
                        azim=self.current_view_angle['azim'])

    def setup_default_3d_plot_layout(self, dpi=70):
        """设置默认3D绘图布局"""
        self.fig = plt.figure(figsize=(8, 6), dpi=dpi)
        self.axes_3d = self.fig.add_subplot(111, projection='3d')

        font_props = {'family': self.chinese_font_name, 'size': 9} if self.chinese_font_name != "DejaVu Sans" else {'size': 9}

        self.axes_3d.set_title("雷达3D数据可视化", **font_props)
        self.axes_3d.set_xlabel("X轴", **font_props)
        self.axes_3d.set_ylabel("Y轴", **font_props)
        self.axes_3d.set_zlabel("Z轴", **font_props)
        self.axes_3d.grid(True, alpha=0.3)

        # 设置初始视角
        self.axes_3d.view_init(elev=self.current_view_angle['elev'],
                              azim=self.current_view_angle['azim'])

        # 显示示例3D图
        self.create_demo_3d_plot()

    def create_demo_3d_plot(self):
        """创建示例3D图(无数据时显示)"""
        # 创建一个简单的3D表面作为示例
        x = np.linspace(-5, 5, 30)
        y = np.linspace(-5, 5, 30)
        X, Y = np.meshgrid(x, y)
        Z = np.sin(np.sqrt(X**2 + Y**2))

        # 绘制3D表面
        surf = self.axes_3d.plot_surface(X, Y, Z, 
                                         cmap='viridis',
                                         alpha=0.8,
                                         linewidth=0,
                                         antialiased=True)

        # 添加颜色条
        self.fig.colorbar(surf, ax=self.axes_3d, shrink=0.5, aspect=5)

    def setup_2dfft_plot_layout(self, dpi=70):
        """设置2DFFT数据的绘图布局 - 修正为距离-速度图，显示实际物理坐标"""
        # 确保至少显示一个RX通道
        display_rx = max(1, g_state.n_RX)

        if display_rx > 1:
            self.fig, axes = plt.subplots(1, display_rx, 
                                          figsize=(5 * display_rx, 3.5),
                                          dpi=dpi,
                                          constrained_layout=True)
            self.axes = axes
        else:
            self.fig, ax = plt.subplots(1, 1, 
                                        figsize=(7, 3.5),
                                        dpi=dpi,
                                        constrained_layout=True)
            self.axes = np.array([ax])

        font_props = {'family': self.chinese_font_name, 'size': 9} if self.chinese_font_name != "DejaVu Sans" else {'size': 9}

        self.im_objs = []

        # 获取速度轴和距离轴
        velocity_axis = g_state.get_velocity_axis()
        range_axis = g_state.get_range_axis()
        v_max = g_state.max_velocity_mps
        v_res = g_state.velocity_resolution_mps
        range_res = g_state.range_resolution_m
        max_range = g_state.max_range_m

        # 计算显示范围
        if v_max > 0 and len(velocity_axis) > 1:
            # 使用实际的速度范围（例如-7m/s到+7m/s）
            velocity_min = velocity_axis[0]
            velocity_max = velocity_axis[-1]
            velocity_extent = [velocity_min, velocity_max]
            xlabel_text = f"速度 (m/s) [±{v_max:.1f}]"
        else:
            velocity_extent = [0, g_state.chirp_num]
            xlabel_text = "速度单元"

        if range_res > 0 and len(range_axis) > 1:
            range_min = range_axis[0]
            range_max = range_axis[-1]
            range_extent = [range_min, range_max]
            ylabel_text = f"距离 (m) [0~{max_range:.1f}]"
        else:
            range_extent = [0, g_state.chirpRbCn]
            ylabel_text = "距离门"

        for idx in range(display_rx):
            if display_rx > 1:
                ax = self.axes[idx]
            else:
                ax = self.axes[0]

            # 设置正确的轴标签
            ax.set_xlabel(xlabel_text, **font_props)
            ax.set_ylabel(ylabel_text, **font_props)

            # 设置标题包含物理参数信息
            if v_max > 0 and range_res > 0:
                ax.set_title(f"RX{idx+1} - 距离-速度谱\n"
                           f"速度范围: ±{v_max:.2f} m/s, 速度分辨率: {v_res:.3f} m/s\n"
                           f"距离范围: 0~{max_range:.2f} m, 距离分辨率: {range_res:.3f} m", 
                           **font_props)
            else:
                ax.set_title(f"RX{idx+1} - 距离-速度谱", **font_props)

            # 创建初始图像 - 使用extent设置实际坐标
            init_data = np.zeros((g_state.chirpRbCn, g_state.chirp_num))

            im = ax.imshow(init_data,
                          aspect='auto',
                          cmap='jet',
                          vmin=-80,
                          vmax=0,
                          origin='lower',
                          interpolation='none',
                          extent=[velocity_extent[0], velocity_extent[1], 
                                  range_extent[0], range_extent[1]])

            self.im_objs.append(im)

            # 设置坐标轴刻度
            ax.set_xlim(velocity_extent[0], velocity_extent[1])
            ax.set_ylim(range_extent[0], range_extent[1])

            # 颜色条
            cbar = self.fig.colorbar(im, ax=ax, fraction=0.04, pad=0.02)
            cbar.set_label("幅值 (dB)", **font_props)
            self.cbars.append(cbar)

    def setup_default_plot_layout(self, dpi=70):
        """设置默认绘图布局"""
        self.fig, ax = plt.subplots(1, 1, 
                                    figsize=(8, 5),
                                    dpi=dpi,
                                    constrained_layout=True)
        self.axes = np.array([ax])

        font_props = {'family': self.chinese_font_name, 'size': 9} if self.chinese_font_name != "DejaVu Sans" else {'size': 9}

        ax.set_title("等待雷达数据", **font_props)
        ax.grid(True, alpha=0.2, linestyle='-', linewidth=0.3)

        # 显示提示文本
        ax.text(0.5, 0.5, "请连接雷达并开始接收数据",
                horizontalalignment='center',
                verticalalignment='center',
                transform=ax.transAxes,
                fontsize=12,
                color='gray')
        ax.set_axis_off()

    def schedule_tasks(self):
        """调度定时任务"""
        self.root.after(500, self.update_log_task)
        self.root.after(100, self.update_plot_task)
        self.root.after(2000, self.update_info_task)

        # 添加3D旋转检查
        self.root.after(1000, self.check_3d_rotation)

    def check_3d_rotation(self):
        """检查并启动3D旋转"""
        if self.rotate_var.get() and self.use_3d_mode and g_state.running:
            self.rotate_3d_view()
        self.root.after(1000, self.check_3d_rotation)

    def rotate_3d_view(self):
        """自动旋转3D视图"""
        if not self.rotate_var.get() or not self.use_3d_mode:
            return

        try:
            # 更新方位角
            self.current_view_angle['azim'] = (self.current_view_angle['azim'] + 1) % 360
            self.azim_var.set(self.current_view_angle['azim'])

            # 更新所有3D子图的角度
            if hasattr(self, 'axes_3d'):
                if isinstance(self.axes_3d, np.ndarray):
                    for ax in self.axes_3d.flat:
                        if hasattr(ax, 'view_init'):
                            ax.view_init(elev=self.current_view_angle['elev'],
                                       azim=self.current_view_angle['azim'])
                elif hasattr(self.axes_3d, 'view_init'):
                    self.axes_3d.view_init(elev=self.current_view_angle['elev'],
                                          azim=self.current_view_angle['azim'])

            if hasattr(self, 'canvas'):
                self.canvas.draw_idle()

            # 安排下一次旋转
            self.root.after(50, self.rotate_3d_view)
        except:
            pass

    def refresh_ports(self):
        """刷新串口列表"""
        try:
            def async_refresh():
                try:
                    ports = []
                    for port in serial.tools.list_ports.comports():
                        ports.append(port.device)

                    # 按COM号排序
                    def port_key(port_name):
                        try:
                            if port_name.upper().startswith('COM'):
                                return int(port_name[3:])
                            return 9999
                        except:
                            return 9999

                    ports.sort(key=port_key)
                    self.root.after(0, lambda: self.port_combo.configure(values=ports))
                    if ports:
                        self.root.after(0, lambda: self.port_combo.current(0))

                    self.root.after(0, lambda: self.log(f"发现 {len(ports)} 个串口", "info"))
                except Exception as e:
                    self.root.after(0, lambda: self.log(f"刷新串口失败: {e}", "warning"))

            threading.Thread(target=async_refresh, daemon=True).start()
        except Exception as e:
            self.log(f"刷新串口线程启动失败: {e}", "error")

    def update_all_params(self):
        """更新所有参数"""
        try:
            params_to_update = {}

            # 收集参数
            param_vars = [
                ('start_freq_mhz', self.start_freq_var),
                ('chirp_num', self.chirp_num_var),
                ('chirpRbCn', self.chirpRbCn_var),
                ('n_RX', self.n_RX_var),
                ('rise_step_time', self.rise_step_time_var),
                ('rise_step_freq_khz', self.rise_step_freq_khz_var),
                ('rise_step_num', self.rise_step_num_var),
                ('gap_time', self.gap_time_var),
                ('samples', self.samples_var)
            ]

            for param_name, var in param_vars:
                try:
                    if param_name.endswith('_mhz') or param_name.endswith('_khz'):
                        params_to_update[param_name] = float(var.get())
                    else:
                        params_to_update[param_name] = int(var.get())
                except ValueError:
                    self.log(f"❌ 参数 {param_name} 格式错误", "error")
                    return False

            # 参数验证
            if not (23000 <= params_to_update['start_freq_mhz'] <= 27000):
                self.log("起始频率应在23000-27000MHz之间", "error")
                return False

            if not (2 <= params_to_update['chirp_num'] <= 1024):
                self.log("chirp数必须在2-1024之间", "error")
                return False

            if not (1 <= params_to_update['n_RX'] <= 4):
                self.log("RX通道数必须在1-4之间", "error")
                return False

            # 更新参数
            g_state.update_parameters(params_to_update)

            # 更新显示
            self.update_params_display()

            # 如果数据类型已确定，重新设置绘图布局
            if g_state.last_dtype != -1:
                self.setup_plot_layout_for_type(g_state.last_dtype)
            else:
                # 即使没有数据类型，也根据当前模式设置默认布局
                if self.use_3d_mode:
                    self.setup_default_3d_plot_layout()
                else:
                    self.setup_default_plot_layout(70)

            self.log("✅ 所有参数更新成功", "success")
            return True
        except Exception as e:
            self.log(f"❌ 参数更新失败: {e}", "error")
            return False

    def reset_parameters(self):
        """重置参数到默认值"""
        g_state.reset_parameters()

        # 更新UI输入框
        self.start_freq_var.set(str(g_state.start_freq_mhz))
        self.chirp_num_var.set(str(g_state.chirp_num))
        self.chirpRbCn_var.set(str(g_state.chirpRbCn))
        self.n_RX_var.set(str(g_state.n_RX))
        self.rise_step_time_var.set(str(g_state.rise_step_time))
        self.rise_step_freq_khz_var.set(str(g_state.rise_step_freq_khz))
        self.rise_step_num_var.set(str(g_state.rise_step_num))
        self.gap_time_var.set(str(g_state.gap_time))
        self.samples_var.set(str(g_state.samples))

        self.update_params_display()
        self.log("参数已重置为默认值", "success")

    def update_params_display(self):
        """更新参数显示"""
        try:
            self.param_text.config(state='normal')
            self.param_text.delete(1.0, tk.END)

            params = [
                ("起始频率(MHz)  ", f"{g_state.start_freq_mhz:.0f}"),
                ("chirp数       "  , f"{g_state.chirp_num}"),
                ("上升步长(us)   ", f"{g_state.rise_step_time}"),
                ("上升步频(kHz)  ", f"{g_state.rise_step_freq_khz}"),
                ("上升步数       ", f"{g_state.rise_step_num}"),
                ("间隙时间       ", f"{g_state.gap_time}"),
                ("采样点数       ", f"{g_state.samples}"),
                ("距离门数       ", f"{g_state.chirpRbCn}"),
                ("RX通道数       ", f"{g_state.n_RX}"),
                ("带宽(MHz)      ", f"{g_state.rise_step_freq_khz * g_state.rise_step_num / 1000:.1f}"),
                ("PRF(Hz)        ", f"{g_state.pulse_repetition_frequency_hz:.0f}" if g_state.pulse_repetition_frequency_hz > 0 else "N/A"),
                ("距离分辨率(m)  ", f"{g_state.range_resolution_m:.3f}" if g_state.range_resolution_m > 0 else "N/A"),
                ("最大距离(m)    ", f"{g_state.max_range_m:.2f}" if g_state.max_range_m > 0 else "N/A"),
                ("速度分辨率(m/s)", f"{g_state.velocity_resolution_mps:.3f}" if g_state.velocity_resolution_mps > 0 else "N/A"),
                ("最大速度(m/s)  ", f"{g_state.max_velocity_mps:.2f}" if g_state.max_velocity_mps > 0 else "N/A"),
            ]

            for name, value in params:
                self.param_text.insert(tk.END, f"{name}: {value}\n")

            self.param_text.config(state='disabled')
        except:
            pass

    def update_data_type_display(self):
        """更新数据类型显示"""
        try:
            self.data_type_text.config(state='normal')
            self.data_type_text.delete(1.0, tk.END)

            type_info = [
                ("数据类型 0", "原始数据 (时域+频域)"),
                ("数据类型 2", "1DFFT数据(距离维FFT)"),
                ("数据类型 3", "2DFFT数据(距离-速度图)"),
            ]

            for dtype, desc in type_info:
                self.data_type_text.insert(tk.END, f"{dtype}: {desc}\n")

            if g_state.last_dtype != -1:
                dtype_names = {
                    0: "原始数据",
                    2: "1DFFT数据",
                    3: "2DFFT数据"
                }
                dtype_name = dtype_names.get(g_state.last_dtype, f"类型{g_state.last_dtype}")
                self.data_type_text.insert(tk.END, f"\n当前接收类型: {dtype_name}\n")
                
                # 显示静态杂波滤除状态
                if self.static_clutter_ready:
                    self.data_type_text.insert(tk.END, "静态杂波滤除: 已启用\n")

            self.data_type_text.config(state='disabled')
        except:
            pass

    def update_stats_display(self):
        """更新统计信息显示"""
        try:
            self.stats_text.config(state='normal')
            self.stats_text.delete(1.0, tk.END)

            current_time = time.time()
            recent_frames = [t for t in g_state.frame_timestamps if current_time - t < 1.0]
            fps = len(recent_frames)

            status = "🔴 已停止" if not g_state.running else "🟢 运行中"
            data_status = "🟢 有数据" if self.data_ready else "🔴 无数据"

            self.stats_text.insert(tk.END, f"运行状态: {status}\n")
            self.stats_text.insert(tk.END, f"数据状态: {data_status}\n\n")

            self.stats_text.insert(tk.END, "性能统计:\n")
            self.stats_text.insert(tk.END, f"  帧    率: {int(fps)} FPS\n")
            self.stats_text.insert(tk.END, f"  总 帧 数: {g_state.received_frames}\n")
            self.stats_text.insert(tk.END, f"  队    列: {g_state.data_queue.qsize()}\n")
            self.stats_text.insert(tk.END, f"  跳    帧: {g_state.frame_skip_count}\n")
            self.stats_text.insert(tk.END, f"  处理时间: {g_state.processing_time*1000:.1f}ms\n")
            self.stats_text.insert(tk.END, f"  队列等待: {g_state.queue_wait_time*1000:.1f}ms\n")

            if g_state.last_dtype != -1:
                dtype_names = {
                    0: "原始数据",
                    2: "1DFFT数据",
                    3: "2DFFT数据"
                }
                dtype_name = dtype_names.get(g_state.last_dtype, f"类型{g_state.last_dtype}")
                self.stats_text.insert(tk.END, f"  数据类型: {dtype_name}\n")
                
                if self.static_clutter_ready:
                    self.stats_text.insert(tk.END, "  杂波滤除: 启用\n")

            self.stats_text.config(state='disabled')
        except:
            pass

    def change_quality(self, event=None):
        """更改绘图质量"""
        quality = self.quality_var.get()
        if g_state.last_dtype != -1:
            self.setup_plot_layout_for_type(g_state.last_dtype)
            self.log(f"绘图质量已更改为: {quality}", "info")

    def start_receive(self):
        """开始接收数据"""
        try:
            port = self.port_var.get()
            if not port:
                self.log("请选择串口", "warning")
                return

            try:
                baudrate = int(self.baud_var.get())
            except ValueError:
                self.log("波特率格式错误", "error")
                return

            # 先停止之前的接收
            self.stop_receive()

            # 重置状态
            g_state.running = True
            g_state.received_frames = 0
            g_state.frame_timestamps.clear()
            g_state.last_dtype = -1
            g_state.frame_skip_count = 0
            self.static_clutter_ready = False

            # 保存串口设置
            g_state.save_serial_settings(port, baudrate)

            try:
                # 配置串口
                g_state.serial = serial.Serial(
                    port=port,
                    baudrate=baudrate,
                    timeout=0.1,
                    write_timeout=0.2,
                    bytesize=8,
                    parity='N',
                    stopbits=1,
                    xonxoff=False,
                    rtscts=False,
                    dsrdtr=False
                )

                g_state.serial.reset_input_buffer()

                # 启动线程
                g_state.serial_thread = threading.Thread(target=serial_worker, daemon=True)
                g_state.serial_thread.start()

                g_state.calc_thread = threading.Thread(target=data_processor, args=(self,), daemon=True)
                g_state.calc_thread.start()

                # 更新UI状态
                self.start_btn.config(state=tk.DISABLED)
                self.stop_btn.config(state=tk.NORMAL)

                self.log(f"✅ 串口 {port} 打开成功，波特率 {baudrate}，开始接收数据", "success")
            except Exception as e:
                self.log(f"❌ 串口打开失败: {e}", "error")
                g_state.running = False
        except Exception as e:
            self.log(f"❌ 启动接收失败: {e}", "error")
            g_state.running = False

    def stop_receive(self):
        """停止接收数据"""
        g_state.running = False

        # 关闭串口
        if g_state.serial and g_state.serial.is_open:
            try:
                g_state.serial.close()
            except:
                pass

        # 停止线程
        safe_thread_stop(g_state.serial_thread)
        safe_thread_stop(g_state.calc_thread)

        # 重置线程引用
        g_state.serial_thread = None
        g_state.calc_thread = None

        # 更新UI
        self.start_btn.config(state=tk.NORMAL)
        self.stop_btn.config(state=tk.DISABLED)

        self.log("🛑 接收已停止", "info")

    def log(self, msg, level="info"):
        """添加日志到UI"""
        try:
            self.log_text.config(state=tk.NORMAL)

            timestamp = time.strftime('%H:%M:%S')
            log_msg = f"[{timestamp}] {msg}"

            if level == "success":
                self.log_text.insert(tk.END, log_msg + '\n', 'success')
            elif level == "error":
                self.log_text.insert(tk.END, log_msg + '\n', 'error')
            elif level == "warning":
                self.log_text.insert(tk.END, log_msg + '\n', 'warning')
            else:
                self.log_text.insert(tk.END, log_msg + '\n', 'info')

            # 自动滚动到底部
            self.log_text.see(tk.END)

            # 限制日志行数
            lines = self.log_text.get('1.0', tk.END).split('\n')
            if len(lines) > 80:
                self.log_text.delete('1.0', f'{len(lines)-80}.0')

            self.log_text.config(state=tk.DISABLED)
        except:
            pass

    def update_log_task(self):
        """更新日志显示"""
        try:
            processed = 0
            while not g_state.log_queue.empty() and processed < 3:
                try:
                    log_msg = g_state.log_queue.get_nowait()
                    self.log_text.config(state=tk.NORMAL)
                    self.log_text.insert(tk.END, log_msg + '\n')
                    self.log_text.see(tk.END)

                    lines = self.log_text.get('1.0', tk.END).split('\n')
                    if len(lines) > 80:
                        self.log_text.delete('1.0', f'{len(lines)-80}.0')

                    self.log_text.config(state=tk.DISABLED)
                    processed += 1
                except:
                    break
        except:
            pass

        self.root.after(500, self.update_log_task)

    def update_info_task(self):
        """定期更新信息显示"""
        self.update_stats_display()
        self.update_data_type_display()
        self.root.after(2000, self.update_info_task)

    def update_plot_task(self):
        """更新绘图"""
        try:
            current_time = time.time()

            # 频率控制
            if current_time - self.last_update_time < self.min_update_interval:
                self.root.after(10, self.update_plot_task)
                return

            with self.plot_lock:
                if self.plot_data is not None and self.data_ready:
                    data_type = self.plot_data["type"]

                    # 智能跳帧：如果处理不过来，跳过一些绘图
                    self.skip_plot_counter += 1
                    if self.skip_plot_counter % 2 == 0:  # 每2帧绘制一次
                        # 检查数据类型变化
                        plot_data_type = self.plot_data.get("type", "UNKNOWN")
                        if plot_data_type == "ADC_PROCESSED":
                            display_type = 0
                        elif plot_data_type == "1DFFT":
                            display_type = 2
                        elif plot_data_type == "2DFFT":
                            display_type = 3
                        else:
                            display_type = -1

                        if display_type != self.current_display_type and display_type != -1:
                            self.setup_plot_layout_for_type(display_type)

                        # 控制绘图频率
                        if current_time - self.last_plot_draw_time >= self.plot_draw_interval:
                            if plot_data_type == "ADC_PROCESSED":
                                if self.use_3d_mode:
                                    self.update_adc_3d_plot_optimized()
                                else:
                                    self.update_adc_processed_plot()  # 使用新的绘图函数
                            elif plot_data_type == "1DFFT":
                                if self.use_3d_mode:
                                    self.update_1dfft_3d_plot_optimized()
                                else:
                                    self.update_1dfft_plot_optimized()
                            elif plot_data_type == "2DFFT":
                                if self.use_3d_mode:
                                    self.update_2dfft_3d_plot_optimized()
                                else:
                                    self.update_2dfft_plot_optimized()

                            self.last_plot_draw_time = current_time

                    # 重置状态
                    self.plot_data = None
                    self.data_ready = False
                    self.last_update_time = current_time
                    self.frame_count += 1
                elif current_time - self.last_update_time > 3.0:
                    # 长时间无数据时显示等待
                    if hasattr(self, 'axes') and self.axes is not None:
                        try:
                            if isinstance(self.axes, np.ndarray):
                                for ax in self.axes.flat:
                                    ax.clear()
                                    ax.text(0.5, 0.5, "等待数据...",
                                           horizontalalignment='center',
                                           verticalalignment='center',
                                           transform=ax.transAxes,
                                           fontsize=12,
                                           color='gray')
                                    ax.set_axis_off()
                            else:
                                self.axes.clear()
                                self.axes.text(0.5, 0.5, "等待数据...",
                                              horizontalalignment='center',
                                              verticalalignment='center',
                                              transform=self.axes.transAxes,
                                              fontsize=12,
                                              color='gray')
                                self.axes.set_axis_off()
                            
                            self.canvas.draw_idle()
                        except:
                            pass
        except Exception as e:
            # 静默处理错误
            pass

        self.root.after(10, self.update_plot_task)

    def update_adc_processed_plot(self):
        """更新处理后的ADC数据绘图 - 显示两路天线的时域和1DFFT，标记两个峰值"""
        try:
            processed_data = self.plot_data["data"]
            frame_idx = self.plot_data["frame_idx"]
            santx = self.plot_data["santx"]
            points = self.plot_data.get("points", g_state.samples)
            range_bins = self.plot_data.get("range_bins", 70)
            static_clutter_ready = self.plot_data.get("static_clutter_ready", False)

            font_props = {'family': self.chinese_font_name, 'size': 10} if self.chinese_font_name != "DejaVu Sans" else {'size': 10}

            # 最多显示2路天线
            display_rx = min(santx, 2)

            for rx_idx in range(display_rx):
                if rx_idx >= len(processed_data):
                    continue

                rx_data = processed_data[rx_idx]

                time_domain = rx_data["time_domain"]
                avg_mag = rx_data["avg_mag"]
                peak_indices = rx_data["peak_indices"]
                peak_values = rx_data["peak_values"]
                peak_distances = rx_data["peak_distances"]

                # 获取坐标轴
                if self.axes.ndim == 2 and self.axes.shape[0] > rx_idx:
                    ax_time = self.axes[rx_idx, 0]
                    ax_fft = self.axes[rx_idx, 1]
                else:
                    continue

                # 清空轴
                ax_time.clear()
                ax_fft.clear()

                # ========== 时域图 ==========
                if time_domain.shape[0] > 0 and time_domain.shape[1] > 0:
                    # 只显示第一个chirp的时域信号
                    time_signal = time_domain[0, :]
                    time_points = np.arange(len(time_signal))

                    ax_time.plot(time_points, time_signal,
                                color='blue', 
                                linewidth=1.0,
                                alpha=0.8,
                                label=f'Chirp 1')

                    ax_time.set_xlabel("采样点", **font_props)
                    ax_time.set_ylabel("幅度", **font_props)

                    # 显示处理状态
                    status_text = "时域信号"
                    if static_clutter_ready:
                        status_text += " (汉宁窗)"

                    ax_time.set_title(f"RX{rx_idx+1} - {status_text} 帧#{frame_idx}", **font_props)
                    ax_time.grid(True, alpha=0.2, linewidth=0.3)
                    ax_time.set_xlim(0, points-1)
                    ax_time.legend(loc='upper right', fontsize=8)

                # ========== 1DFFT图 ==========
                if avg_mag is not None and len(avg_mag) > 0:
                    range_axis = np.arange(len(avg_mag))

                    # 绘制1DFFT曲线
                    ax_fft.plot(range_axis, avg_mag, 'r-', linewidth=1.5, label='1DFFT')
                    ax_fft.fill_between(range_axis, 0, avg_mag, alpha=0.3, color='red')

                    # 标记两个峰值点，使用不同颜色
                    colors = ['red', 'orange']  # 主峰红色，次峰橙色
                    for i, (peak_idx, peak_val, peak_dist) in enumerate(zip(peak_indices, peak_values, peak_distances)):
                        if i >= 2:  # 最多显示两个峰值
                            break

                        if peak_idx < len(avg_mag):
                            # 绘制峰值点标记
                            ax_fft.plot(peak_idx, peak_val, 'o', 
                                       color=colors[i], 
                                       markersize=8, 
                                       markeredgecolor='white', 
                                       markeredgewidth=1.5,
                                       label=f'峰值{i+1}')

                            # 添加峰值标注框
                            if g_state.range_resolution_m > 0:
                                annot_text = f'P{i+1}: {peak_val:.1f}\n{peak_dist:.2f}m'
                            else:
                                annot_text = f'P{i+1}: {peak_val:.1f}'

                            # 交替放置标注位置避免重叠
                            if i == 0:
                                xytext_offset = (10, 10)
                                bbox_color = 'yellow'
                            else:
                                xytext_offset = (10, -20)
                                bbox_color = 'orange'

                            ax_fft.annotate(annot_text, 
                                          xy=(peak_idx, peak_val),
                                          xytext=xytext_offset, 
                                          textcoords='offset points',
                                          bbox=dict(boxstyle='round,pad=0.5', 
                                                   facecolor=bbox_color, 
                                                   alpha=0.8),
                                          fontsize=8,
                                          weight='bold')

                    # 计算并显示距离轴（如果可用）
                    range_res = g_state.range_resolution_m
                    if range_res > 0:
                        # 创建双x轴显示实际距离
                        secax = ax_fft.secondary_xaxis('top', functions=(
                            lambda x: x * range_res,
                            lambda x: x / range_res
                        ))
                        secax.set_xlabel("距离 (m)", **font_props)
                        secax.tick_params(labelsize=8)

                        # 设置主x轴标签
                        ax_fft.set_xlabel("距离门", **font_props)

                        # 添加距离信息到标题
                        max_range_display = range_res * len(avg_mag)
                        range_title = f" 0~{max_range_display:.1f}m"
                    else:
                        ax_fft.set_xlabel("距离门", **font_props)
                        range_title = ""

                    ax_fft.set_ylabel("幅度", **font_props)

                    # 标题显示处理状态和峰值信息
                    fft_title = f"RX{rx_idx+1} - 1DFFT距离谱{range_title}"
                    if static_clutter_ready:
                        fft_title += " (汉宁窗+杂波滤除)"
                    else:
                        fft_title += " (汉宁窗)"

                    # 添加峰值信息到标题
                    if len(peak_distances) >= 2 and g_state.range_resolution_m > 0:
                        fft_title += f"\nP1:{peak_distances[0]:.2f}m P2:{peak_distances[1]:.2f}m"
                    elif len(peak_distances) >= 1 and g_state.range_resolution_m > 0:
                        fft_title += f"\nP1:{peak_distances[0]:.2f}m"

                    ax_fft.set_title(fft_title + f" 帧#{frame_idx}", **font_props)

                    ax_fft.grid(True, alpha=0.2, linewidth=0.3)
                    ax_fft.set_xlim(0, len(avg_mag)-1)
                    ax_fft.legend(loc='upper right', fontsize=8)

            # 优化绘制
            self.canvas.draw_idle()
        except Exception as e:
            pass

    def update_adc_3d_plot_optimized(self):
        """优化ADC的3D绘图更新"""
        if not hasattr(self, 'axes_3d') or not self.use_3d_mode:
            return

        try:
            processed_data = self.plot_data["data"]
            frame_idx = self.plot_data["frame_idx"]
            santx = self.plot_data["santx"]
            points = self.plot_data.get("points", g_state.samples)
            chrips = self.plot_data.get("chrips", g_state.chirp_num)

            font_props = {'family': self.chinese_font_name, 'size': 8} if self.chinese_font_name != "DejaVu Sans" else {'size': 8}

            for rx_idx, rx_data in enumerate(processed_data):
                if rx_idx >= santx:
                    continue

                time_domain = rx_data["time_domain"]
                freq_mag = rx_data["freq_mag"]
                chirps_shown = rx_data.get("chirps_shown", min(chrips, 32))

                # 获取3D坐标轴
                if self.axes_3d.ndim == 2 and self.axes_3d.shape[0] > 1:
                    # 多行布局
                    if rx_idx < self.axes_3d.shape[0]:
                        ax_time = self.axes_3d[rx_idx, 0]
                        ax_freq = self.axes_3d[rx_idx, 1]
                    else:
                        continue
                else:
                    # 单行布局
                    if rx_idx == 0:
                        ax_time = self.axes_3d[0, 0]
                        ax_freq = self.axes_3d[0, 1]
                    else:
                        continue

                # 清空轴
                ax_time.clear()
                ax_freq.clear()

                # ========== 3D时域图 ==========
                if time_domain.shape[0] > 0 and time_domain.shape[1] > 0:
                    # 限制显示的数据量以提高性能
                    max_chirps = min(time_domain.shape[0], chirps_shown)
                    max_points = min(time_domain.shape[1], points)

                    # 创建网格
                    chirp_indices = np.arange(0, max_chirps)
                    point_indices = np.arange(0, max_points)

                    X, Y = np.meshgrid(point_indices, chirp_indices)
                    Z = time_domain[:max_chirps, :max_points]

                    # 绘制3D表面
                    surf_time = ax_time.plot_surface(X, Y, Z, 
                                                    cmap='viridis',
                                                    alpha=0.8,
                                                    linewidth=0.1,
                                                    antialiased=True,
                                                    rstride=1,
                                                    cstride=1)

                    ax_time.set_xlabel("采样点", **font_props)
                    ax_time.set_ylabel("Chirp索引", **font_props)
                    ax_time.set_zlabel("幅度", **font_props)
                    ax_time.set_title(f"RX{rx_idx+1} - 时域(3D) 帧#{frame_idx}", **font_props)
                    ax_time.grid(True, alpha=0.3)

                    # 存储绘图对象以便后续更新
                    if len(self.plot_3d_objects) <= rx_idx * 2:
                        self.plot_3d_objects.append(surf_time)
                    else:
                        self.plot_3d_objects[rx_idx * 2] = surf_time

                # ========== 3D频域图 ==========
                if freq_mag.shape[0] > 0 and freq_mag.shape[1] > 0:
                    # 限制显示的数据量
                    max_chirps = min(freq_mag.shape[0], chirps_shown)
                    max_freq_points = min(freq_mag.shape[1] // 2 + 1, points // 2 + 1)

                    # 创建频率轴
                    chirp_time_us = g_state.rise_step_time * g_state.rise_step_num
                    dt_us = chirp_time_us / g_state.samples
                    dt_sec = dt_us * 1e-6
                    Fs = 1.0 / dt_sec

                    # 只显示正频率
                    freq_axis_hz = np.linspace(0, Fs/2, max_freq_points)

                    # 选择显示单位
                    if Fs > 1e6:
                        freq_axis = freq_axis_hz / 1e6
                        freq_label = "频率 (MHz)"
                    elif Fs > 1e3:
                        freq_axis = freq_axis_hz / 1e3
                        freq_label = "频率 (kHz)"
                    else:
                        freq_axis = freq_axis_hz
                        freq_label = "频率 (Hz)"

                    # 创建网格
                    chirp_indices = np.arange(0, max_chirps)
                    X_freq, Y_freq = np.meshgrid(freq_axis, chirp_indices)
                    Z_freq = freq_mag[:max_chirps, :max_freq_points]

                    # 绘制3D表面
                    surf_freq = ax_freq.plot_surface(X_freq, Y_freq, Z_freq,
                                                    cmap='plasma',
                                                    alpha=0.8,
                                                    linewidth=0.1,
                                                    antialiased=True,
                                                    rstride=1,
                                                    cstride=1)

                    ax_freq.set_xlabel(freq_label, **font_props)
                    ax_freq.set_ylabel("Chirp索引", **font_props)
                    ax_freq.set_zlabel("幅度", **font_props)
                    ax_freq.set_title(f"RX{rx_idx+1} - 频域(3D)", **font_props)
                    ax_freq.grid(True, alpha=0.3)

                    # 存储绘图对象
                    if len(self.plot_3d_objects) <= rx_idx * 2 + 1:
                        self.plot_3d_objects.append(surf_freq)
                    else:
                        self.plot_3d_objects[rx_idx * 2 + 1] = surf_freq

                # 更新视角
                ax_time.view_init(elev=self.current_view_angle['elev'],
                                azim=self.current_view_angle['azim'])
                ax_freq.view_init(elev=self.current_view_angle['elev'],
                                azim=self.current_view_angle['azim'])

            # 优化绘制
            self.canvas.draw_idle()
        except Exception as e:
            pass

    def update_1dfft_3d_plot_optimized(self):
        """优化1DFFT的3D绘图更新"""
        if not hasattr(self, 'axes_3d') or not self.use_3d_mode:
            return

        try:
            processed_data = self.plot_data["data"]
            frame_idx = self.plot_data["frame_idx"]
            santx = self.plot_data["santx"]

            font_props = {'family': self.chinese_font_name, 'size': 8} if self.chinese_font_name != "DejaVu Sans" else {'size': 8}

            for rx_idx, rx_data in enumerate(processed_data):
                if rx_idx >= santx:
                    continue

                mag = rx_data["mag"]

                # 获取3D坐标轴
                if isinstance(self.axes_3d, np.ndarray) and len(self.axes_3d) > 1:
                    if rx_idx < len(self.axes_3d):
                        ax = self.axes_3d[rx_idx]
                    else:
                        continue
                else:
                    if rx_idx == 0:
                        ax = self.axes_3d[0]
                    else:
                        continue

                # 清空轴
                ax.clear()

                if mag.shape[0] > 0 and mag.shape[1] > 0:
                    # 限制数据量以提高性能
                    max_frames = min(mag.shape[1], 32)
                    max_range_bins = min(mag.shape[0], 70)

                    # 创建网格
                    frame_indices = np.arange(0, max_frames)
                    range_bin_indices = np.arange(0, max_range_bins)

                    X, Y = np.meshgrid(range_bin_indices, frame_indices)
                    Z = mag[:max_range_bins, :max_frames].T

                    # 绘制3D表面
                    surf = ax.plot_surface(X, Y, Z,
                                          cmap='summer',
                                          alpha=0.8,
                                          linewidth=0.1,
                                          antialiased=True,
                                          rstride=1,
                                          cstride=1)

                    ax.set_xlabel("距离门", **font_props)
                    ax.set_ylabel("时间/帧", **font_props)
                    ax.set_zlabel("幅度", **font_props)
                    ax.set_title(f"RX{rx_idx+1} - 1DFFT频谱(3D) 帧#{frame_idx}", **font_props)
                    ax.grid(True, alpha=0.3)

                    # 更新视角
                    ax.view_init(elev=self.current_view_angle['elev'],
                               azim=self.current_view_angle['azim'])

                    # 存储绘图对象
                    if len(self.plot_3d_objects) <= rx_idx:
                        self.plot_3d_objects.append(surf)
                    else:
                        self.plot_3d_objects[rx_idx] = surf

            self.canvas.draw_idle()
        except Exception as e:
            pass

    def update_1dfft_plot_optimized(self):
        """优化1DFFT绘图更新 - 标记两个峰值"""
        try:
            processed_data = self.plot_data["data"]
            frame_idx = self.plot_data["frame_idx"]
            santx = self.plot_data["santx"]

            font_props = {'family': self.chinese_font_name, 'size': 8} if self.chinese_font_name != "DejaVu Sans" else {'size': 8}

            for rx_idx, rx_data in enumerate(processed_data):
                if rx_idx >= santx:
                    continue

                avg_mag = rx_data["avg_mag"]
                peak_indices = rx_data["peak_indices"]
                peak_values = rx_data["peak_values"]
                peak_distances = rx_data["peak_distances"]

                # 获取坐标轴
                if isinstance(self.axes, np.ndarray) and len(self.axes) > 1:
                    if rx_idx < len(self.axes):
                        ax = self.axes[rx_idx]
                    else:
                        continue
                else:
                    if rx_idx == 0:
                        ax = self.axes[0]
                    else:
                        continue

                # 清空轴
                ax.clear()

                if avg_mag is not None and len(avg_mag) > 0:
                    points = np.arange(len(avg_mag))

                    # 简化绘图
                    ax.plot(points, avg_mag, 'g-', linewidth=1.0)
                    ax.fill_between(points, 0, avg_mag, alpha=0.3, color='green')

                    # 标记两个峰值点，使用不同颜色
                    colors = ['red', 'orange']
                    for i, (peak_idx, peak_val, peak_dist) in enumerate(zip(peak_indices, peak_values, peak_distances)):
                        if i >= 2:
                            break

                        if peak_idx < len(avg_mag):
                            ax.plot(peak_idx, peak_val, 'o', 
                                   color=colors[i], 
                                   markersize=6, 
                                   markeredgecolor='white', 
                                   markeredgewidth=1)

                            # 添加峰值标注
                            if g_state.range_resolution_m > 0:
                                if i == 0:
                                    ax.annotate(f'P1:{peak_dist:.2f}m', 
                                              xy=(peak_idx, peak_val),
                                              xytext=(5, 5), 
                                              textcoords='offset points',
                                              fontsize=7,
                                              bbox=dict(boxstyle='round,pad=0.3', 
                                                       facecolor='yellow', 
                                                       alpha=0.7))
                                else:
                                    ax.annotate(f'P2:{peak_dist:.2f}m', 
                                              xy=(peak_idx, peak_val),
                                              xytext=(5, -15), 
                                              textcoords='offset points',
                                              fontsize=7,
                                              bbox=dict(boxstyle='round,pad=0.3', 
                                                       facecolor='orange', 
                                                       alpha=0.7))

                    ax.set_xlabel("距离门", **font_props)
                    ax.set_ylabel("幅度", **font_props)

                    # 添加距离信息到标题
                    if g_state.range_resolution_m > 0:
                        max_range_display = g_state.range_resolution_m * len(avg_mag)
                        title = f"RX{rx_idx+1} - 1DFFT 帧#{frame_idx} (0~{max_range_display:.1f}m)"

                        # 添加峰值信息到标题
                        if len(peak_distances) >= 2:
                            title += f"\nP1:{peak_distances[0]:.2f}m P2:{peak_distances[1]:.2f}m"
                        elif len(peak_distances) >= 1:
                            title += f"\nP1:{peak_distances[0]:.2f}m"
                    else:
                        title = f"RX{rx_idx+1} - 1DFFT 帧#{frame_idx}"

                    ax.set_title(title, **font_props)

                    ax.grid(True, alpha=0.2, linewidth=0.3)
                    ax.set_xlim(0, len(avg_mag)-1)

            self.canvas.draw_idle()
        except Exception as e:
            pass

    def update_2dfft_3d_plot_optimized(self):
        """优化2DFFT的3D绘图更新(支持fftshift后数据)"""
        if not hasattr(self, 'axes_3d') or not self.use_3d_mode:
            return

        try:
            processed_data = self.plot_data["data"]
            frame_idx = self.plot_data["frame_idx"]
            santx = self.plot_data["santx"]
            points = self.plot_data.get("points", g_state.chirpRbCn)
            chrips = self.plot_data.get("chrips", g_state.chirp_num)

            # 获取速度轴和距离轴(fftshift后的)
            velocity_axis = g_state.get_velocity_axis()
            range_axis = g_state.get_range_axis()
            v_max = g_state.max_velocity_mps
            v_res = g_state.velocity_resolution_mps
            range_res = g_state.range_resolution_m
            max_range = g_state.max_range_m

            # 假设数据已经做了fftshift，需要对轴也做fftshift
            velocity_axis_shifted = np.fft.fftshift(velocity_axis)
            range_axis_shifted = np.fft.fftshift(range_axis)

            font_props = {'family': self.chinese_font_name, 'size': 8} if self.chinese_font_name != "DejaVu Sans" else {'size': 8}

            for rx_idx, rx_data in enumerate(processed_data):
                if rx_idx >= santx:
                    continue

                mag_db = rx_data["mag_db"]

                # 获取3D坐标轴
                if isinstance(self.axes_3d, np.ndarray) and len(self.axes_3d) > 1:
                    if rx_idx < len(self.axes_3d):
                        ax = self.axes_3d[rx_idx]
                    else:
                        continue
                else:
                    if rx_idx == 0:
                        ax = self.axes_3d[0]
                    else:
                        continue

                # 清空轴
                ax.clear()

                if mag_db.shape[0] > 0 and mag_db.shape[1] > 0:
                    # 获取数据维度
                    n_range_bins = mag_db.shape[0]    # 距离维
                    n_doppler_bins = mag_db.shape[1]  # 速度维

                    # 创建正确的网格(基于fftshift后的轴)
                    if v_max > 0 and len(velocity_axis_shifted) >= n_doppler_bins:
                        # 确保轴长度与数据匹配
                        if len(velocity_axis_shifted) > n_doppler_bins:
                            velocity_axis_display = velocity_axis_shifted[:n_doppler_bins]
                        else:
                            velocity_axis_display = velocity_axis_shifted
                    else:
                        # 创建默认轴：零速在中间
                        velocity_axis_display = np.linspace(-n_doppler_bins//2, n_doppler_bins//2-1, n_doppler_bins)

                    if range_res > 0 and len(range_axis_shifted) >= n_range_bins:
                        if len(range_axis_shifted) > n_range_bins:
                            range_axis_display = range_axis_shifted[:n_range_bins]
                        else:
                            range_axis_display = range_axis_shifted

                        # 检查距离轴是否只有一个点或者所有点相同
                        if len(range_axis_display) > 1:
                            # 检查是否所有值都相同
                            if np.allclose(range_axis_display, range_axis_display[0]):
                                # 如果所有值相同，创建一个小范围
                                range_axis_display = np.linspace(0, 10, n_range_bins)
                    else:
                        # 创建默认轴
                        if n_range_bins > 1:
                            # 如果只有一个距离门，创建一个小范围避免警告
                            if n_range_bins == 1:
                                range_axis_display = np.array([0, 1])
                            else:
                                range_axis_display = np.arange(0, n_range_bins) * (range_res if range_res > 0 else 1)

                    # 确保距离轴有足够的点并且不重复
                    if len(range_axis_display) > 1:
                        # 检查最小值和最大值是否相同
                        if abs(range_axis_display[-1] - range_axis_display[0]) < 1e-10:
                            # 添加一个小增量避免相同值
                            range_axis_display = np.linspace(0, max(1.0, range_res * n_range_bins), n_range_bins)

                    # 创建网格
                    if len(velocity_axis_display) > 0 and len(range_axis_display) > 0:
                        # 确保网格维度匹配数据维度
                        if len(velocity_axis_display) == n_doppler_bins and len(range_axis_display) == n_range_bins:
                            X, Y = np.meshgrid(velocity_axis_display, range_axis_display)
                            Z = mag_db  # 使用原始数据（假设已经做了fftshift）

                            # 过滤极低值，使图形更清晰
                            Z_filtered = np.where(Z > -60, Z, -80)

                            # 绘制3D表面
                            if len(Z_filtered) > 0 and Z_filtered.shape[0] > 1 and Z_filtered.shape[1] > 1:
                                try:
                                    # 检查网格是否有效
                                    if not np.all(np.isfinite(X)) or not np.all(np.isfinite(Y)):
                                        raise ValueError("网格包含无效值")

                                    surf = ax.plot_surface(X, Y, Z_filtered,
                                                          cmap='jet',
                                                          alpha=0.9,
                                                          linewidth=0.1,
                                                          antialiased=False,
                                                          rstride=1,
                                                          cstride=1,
                                                          vmin=-60, vmax=0)
                                except Exception as mesh_error:
                                    # 降采样以提高性能
                                    stride = max(1, min(n_range_bins//100, n_doppler_bins//100))
                                    if stride < n_range_bins and stride < n_doppler_bins:
                                        X_small = X[::stride, ::stride]
                                        Y_small = Y[::stride, ::stride]
                                        Z_small = Z_filtered[::stride, ::stride]
                                        surf = ax.plot_surface(X_small, Y_small, Z_small,
                                                              cmap='jet',
                                                              alpha=0.8,
                                                              linewidth=0.1,
                                                              antialiased=False)
                                    else:
                                        # 如果无法降采样，使用简单的散点图
                                        X_flat = X.flatten()
                                        Y_flat = Y.flatten()
                                        Z_flat = Z_filtered.flatten()
                                        surf = ax.scatter3D(X_flat, Y_flat, Z_flat, c=Z_flat, cmap='jet', alpha=0.6)

                                # 设置坐标轴标签
                                if v_max > 0:
                                    ax.set_xlabel(f"速度 (m/s) [±{v_max:.1f}]", **font_props)
                                else:
                                    ax.set_xlabel("速度单元", **font_props)

                                if range_res > 0:
                                    ax.set_ylabel(f"距离 (m)", **font_props)
                                else:
                                    ax.set_ylabel("距离门", **font_props)

                                ax.set_zlabel("幅度(dB)", **font_props)

                                # 设置标题
                                if v_max > 0 and range_res > 0:
                                    title_text = f"RX{rx_idx+1} - 距离-速度谱(3D) 帧#{frame_idx}"
                                    ax.set_title(title_text, **font_props)
                                else:
                                    ax.set_title(f"RX{rx_idx+1} - 距离-速度谱(3D) 帧#{frame_idx}", **font_props)

                                ax.grid(True, alpha=0.3)

                                # 设置坐标轴范围
                                if v_max > 0:
                                    x_min = -v_max
                                    x_max = v_max
                                    if abs(x_max - x_min) < 1e-10:
                                        x_max = x_min + 1.0
                                    ax.set_xlim(x_min, x_max)
                                else:
                                    x_min = velocity_axis_display[0]
                                    x_max = velocity_axis_display[-1]
                                    if abs(x_max - x_min) < 1e-10:
                                        x_max = x_min + 1.0
                                    ax.set_xlim(x_min, x_max)

                                # 设置Y轴范围
                                y_min = range_axis_display[0]
                                y_max = range_axis_display[-1]
                                if abs(y_max - y_min) < 1e-10:
                                    y_max = y_min + max(0.1, abs(y_min) * 0.1 if abs(y_min) > 0 else 1.0)

                                try:
                                    ax.set_ylim(y_min, y_max)
                                except ValueError:
                                    ax.set_ylim(y_min, y_min + 1.0)

                                ax.set_zlim(-80, 0)

                                # 更新视角
                                ax.view_init(elev=self.current_view_angle['elev'],
                                           azim=self.current_view_angle['azim'])

                                # 存储绘图对象
                                if surf is not None:
                                    if len(self.plot_3d_objects) <= rx_idx:
                                        self.plot_3d_objects.append(surf)
                                    else:
                                        self.plot_3d_objects[rx_idx] = surf
                        else:
                            # 维度不匹配，显示错误信息
                            ax.set_title(f"RX{rx_idx+1} - 数据维度不匹配", **font_props)
                            ax.text(0.5, 0.5, 0.5, f"维度错误: v={len(velocity_axis_display)}, r={len(range_axis_display)}",
                                   horizontalalignment='center',
                                   verticalalignment='center',
                                   fontsize=8,
                                   color='red')
                    else:
                        # 数据不足时显示空图
                        ax.set_title(f"RX{rx_idx+1} - 轴数据不足", **font_props)
                        ax.text(0.5, 0.5, 0.5, "等待数据...",
                               horizontalalignment='center',
                               verticalalignment='center',
                               fontsize=10,
                               color='gray')

            self.canvas.draw_idle()
        except Exception as e:
            traceback.print_exc()

    def update_2dfft_plot_optimized(self):
        """优化2DFFT绘图更新 - 距离-速度图，使用实际物理坐标"""
        try:
            processed_data = self.plot_data["data"]
            frame_idx = self.plot_data["frame_idx"]
            santx = self.plot_data["santx"]
            points = self.plot_data.get("points", g_state.chirpRbCn)
            chrips = self.plot_data.get("chrips", g_state.chirp_num)

            # 获取速度轴和距离轴
            velocity_axis = g_state.get_velocity_axis()
            range_axis = g_state.get_range_axis()
            v_max = g_state.max_velocity_mps
            v_res = g_state.velocity_resolution_mps
            range_res = g_state.range_resolution_m
            max_range = g_state.max_range_m

            # 计算显示范围
            if v_max > 0 and len(velocity_axis) > 1:
                velocity_min = velocity_axis[0]
                velocity_max = velocity_axis[-1]
            else:
                velocity_min = 0
                velocity_max = g_state.chirp_num

            if range_res > 0 and len(range_axis) > 1:
                range_min = range_axis[0]
                range_max = range_axis[-1]
            else:
                range_min = 0
                range_max = g_state.chirpRbCn

            for rx_idx, rx_data in enumerate(processed_data):
                if rx_idx >= santx:
                    continue

                # 获取2DFFT数据(距离-速度谱)
                mag_db = rx_data["mag_db"]  # shape: (距离门, chirp数)

                # 获取图像对象
                if rx_idx < len(self.im_objs) and self.im_objs[rx_idx] is not None:
                    # 更新图像数据
                    self.im_objs[rx_idx].set_data(mag_db)

                    # 更新图像范围（extent）
                    if hasattr(self.im_objs[rx_idx], 'set_extent'):
                        self.im_objs[rx_idx].set_extent([
                            velocity_min, 
                            velocity_max, 
                            range_min, 
                            range_max
                        ])

                    # 动态调整颜色范围
                    if np.any(mag_db != -80):  # 如果不是全零数据
                        # 排除-80的无效值
                        valid_data = mag_db[mag_db > -79.9]
                        if len(valid_data) > 0:
                            data_min = np.min(valid_data)
                            data_max = np.max(valid_data)
                            # 确保合理的颜色范围
                            color_min = max(data_min - 10, -80)
                            color_max = min(data_max + 5, 0)
                            self.im_objs[rx_idx].set_clim(vmin=color_min, vmax=color_max)

                    # 更新标题
                    if hasattr(self, 'axes') and self.axes is not None:
                        if isinstance(self.axes, np.ndarray) and len(self.axes) > rx_idx:
                            ax = self.axes[rx_idx] if len(self.axes) > 1 else self.axes[0]
                            if v_max > 0 and range_res > 0:
                                ax.set_title(f"RX{rx_idx+1} - 距离-速度谱 帧#{frame_idx}\n"
                                           f"速度范围: ±{v_max:.2f} m/s, 分辨率: {v_res:.3f} m/s\n"
                                           f"距离范围: 0~{max_range:.2f} m, 分辨率: {range_res:.3f} m")
                            else:
                                ax.set_title(f"RX{rx_idx+1} - 距离-速度谱 帧#{frame_idx}")

                            # 设置坐标轴范围
                            ax.set_xlim(velocity_min, velocity_max)
                            ax.set_ylim(range_min, range_max)
                else:
                    # 如果图像对象不存在，创建新的
                    if rx_idx < len(self.axes):
                        ax = self.axes[rx_idx] if isinstance(self.axes, np.ndarray) and len(self.axes) > 1 else self.axes[0]

                        # 移除旧的图像
                        for collection in ax.collections:
                            collection.remove()

                        # 创建新的图像，使用实际物理坐标
                        im = ax.imshow(mag_db,
                                     aspect='auto',
                                     cmap='jet',
                                     vmin=-80,
                                     vmax=0,
                                     origin='lower',
                                     interpolation='none',
                                     extent=[velocity_min, velocity_max, 
                                             range_min, range_max])

                        # 存储图像对象
                        if rx_idx < len(self.im_objs):
                            self.im_objs[rx_idx] = im
                        else:
                            self.im_objs.append(im)

            self.canvas.draw_idle()
        except Exception as e:
            pass

    def on_closing(self):
        """关闭窗口时的清理"""
        try:
            self.stop_receive()
            # 清理Matplotlib资源
            if hasattr(self, 'fig'):
                plt.close(self.fig)
            self.root.quit()
            self.root.destroy()
        except Exception as e:
            pass


# ====================== 程序入口 ======================
if __name__ == "__main__":
    try:
        # 创建主窗口
        root = tk.Tk()

        # 添加图标设置
        try:
            root.iconbitmap("infohand.ico")
        except:
            try:
                import os
                script_dir = os.path.dirname(os.path.abspath(__file__))
                icon_path = os.path.join(script_dir, "infohand.ico")
                root.iconbitmap(icon_path)
            except Exception as e:
                pass

        # 配置高DPI
        try:
            if platform.system() == "Windows":
                from ctypes import windll
                windll.shcore.SetProcessDpiAwareness(1)
                root.tk.call('tk', 'scaling', 1.0)
        except:
            pass

        # 创建应用实例
        app = RadarVisualizerGUI(root)

        # 启动主循环
        root.mainloop()
    except Exception as e:
        traceback.print_exc()
