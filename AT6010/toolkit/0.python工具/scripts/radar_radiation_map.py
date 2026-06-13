import os
import re
import time
import queue
import serial
import colorsys
import threading
import numpy as np
import tkinter as tk
from enum import Enum
from PIL import Image
from io import BytesIO
from datetime import datetime
import serial.tools.list_ports
import matplotlib.pyplot as plt
from dataclasses import dataclass, field
from tkinter import ttk, messagebox, filedialog
from typing import List, Dict, Any, Optional, Tuple
from matplotlib.backends.backend_tkagg import FigureCanvasTkAgg


# 常量
class Config:
    """全局配置"""
    GUI_WIDTH = 1280
    GUI_HEIGHT = 960
    GUI_MIN_WIDTH = 1024
    GUI_MIN_HEIGHT = 768
    VERSION = "v1.0.2"
    AUTHOR = "卢家乐"
    VERSION_TIMESTAMP = "2026-06-04 15:12:00"

    # 左侧栏固定宽度
    LEFT_PANEL_WIDTH = 380

    # 串口默认配置
    DEFAULT_BAUDRATE = 3250000
    BAUD_RATES = ["1200", "1800", "2400", "4800", "9600", "14400",
                  "19200", "28800", "33600", "38400", "56000", "57600",
                  "76800", "115200", "128000", "153600", "230400", "256000",
                  "307200", "460800",
                  "500000", "576000", "921600", "1000000", "1152000", "1500000",
                  "1625000", "2000000", "2500000", "3000000", "3250000", "3500000",
                  "4000000", "6000000", "6500000"]

    # 显示默认配置
    DEFAULT_MAX_DISTANCE = 3.0
    DEFAULT_ANGLE_MIN = -90  # 左侧为负角度
    DEFAULT_ANGLE_MAX = 90   # 右侧为正角度
    DEFAULT_MIN_SPEED = 0.0  # 默认最小速度(m/s)

    # 目标超时时间(秒) - 可配置
    TARGET_TIMEOUT_SECONDS = 2.0
    MIN_TARGET_TIMEOUT = 0.5
    MAX_TARGET_TIMEOUT = 10.0

    # 平滑滤波参数
    SMOOTHING_ALPHA = 0.3     # 一阶低通滤波系数 (0-1之间，越小越平滑)
    MAX_SMOOTHING_JUMP = 2.0  # 最大允许跳跃距离(米)，超过此值不进行平滑

    # 环默认配置
    DEFAULT_RINGS = [
        {"distance": 0.5, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 1.0, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 1.5, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 2.0, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 2.5, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 3.0, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 3.5, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 4.0, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 4.5, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 5.0, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 5.5, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 6.0, "enabled": True, "color": "gray", "linewidth": 1},
        {"distance": 6.5, "enabled": True, "color": "gray", "linewidth": 1},
    ]

    # GIF录制配置
    DEFAULT_GIF_FRAMES = 100
    DEFAULT_GIF_FPS = 30
    MIN_GIF_FPS = 10
    MAX_GIF_FPS = 60
    GIF_FPS_OPTIONS = [str(i) for i in range(10, 61, 5)]

    # 更新间隔(ms)
    UPDATE_INTERVAL = 50
    DATA_PROCESS_INTERVAL = 30

    # 数据缓冲大小
    MAX_QUEUE_SIZE = 1000
    BATCH_PROCESS_SIZE = 50


# 主题
class Theme:
    """浅天蓝色主题"""
    BG = '#f0f8ff'
    FRAME_BG = '#ffffff'
    HEADER_BG = '#e6f3ff'
    CARD_BG = '#f8fbff'

    ACCENT = '#4a9eff'
    ACCENT_LIGHT = '#7bb3ff'
    ACCENT_DARK = '#2b7fff'
    ACCENT_HOVER = '#3d8be5'

    SUCCESS = '#4CAF50'
    WARNING = '#ff6b6b'
    INFO = '#4a9eff'

    TEXT = '#2c3e50'
    TEXT_LIGHT = '#5a6c7e'
    TEXT_DISABLED = '#a0b4c8'

    BORDER = '#b8d9ff'
    BORDER_LIGHT = '#d4e8ff'

    ANGLE_LINE = '#FFD700'
    SECTOR_BOUNDARY = '#4a9eff'
    CENTER_LINE = '#ff6b6b'
    TARGET_OTHER = '#4a9eff'
    TARGET_MAX = '#ff4444'
    ORIGIN = '#ff4444'

    # 标注颜色
    DISTANCE_LABEL_COLOR = '#9b59b6'  # 紫色
    ANGLE_LABEL_COLOR = '#00ced1'     # 青色

    FONT_FAMILY = ('Microsoft YaHei', 'SimHei', 'Arial')
    FONT_SIZE_NORMAL = 9
    FONT_SIZE_SMALL = 8
    FONT_SIZE_LARGE = 11

    @classmethod
    def get_font(cls, size: int = None) -> tuple:
        size = size or cls.FONT_SIZE_NORMAL
        return (cls.FONT_FAMILY[0], size)

    @classmethod
    def apply_style(cls):
        style = ttk.Style()
        style.theme_use('clam')

        style.configure('TFrame', background=cls.BG)
        style.configure('TLabel', background=cls.BG, foreground=cls.TEXT, font=cls.get_font())
        style.configure('TLabelframe', background=cls.BG, foreground=cls.TEXT, font=cls.get_font())
        style.configure('TLabelframe.Label', background=cls.BG, foreground=cls.TEXT, font=cls.get_font())
        style.configure('TButton', background=cls.ACCENT, foreground='white', font=cls.get_font(), borderwidth=0, focuscolor='none')
        style.map('TButton', background=[('active', cls.ACCENT_HOVER), ('pressed', cls.ACCENT_DARK)], foreground=[('active', 'white')])
        style.configure('TEntry', fieldbackground='white', foreground=cls.TEXT, font=cls.get_font(), borderwidth=1, relief='solid')
        style.configure('TCombobox', fieldbackground='white', foreground=cls.TEXT, font=cls.get_font(), arrowsize=15)
        style.configure('TCheckbutton', background=cls.BG, foreground=cls.TEXT)
        style.configure('TScrollbar', background=cls.BORDER_LIGHT, troughcolor=cls.BG)

        style.configure('Card.TFrame', background=cls.CARD_BG, relief='raised', borderwidth=1)
        style.configure('Header.TLabel', background=cls.HEADER_BG, foreground=cls.TEXT, font=cls.get_font(10), anchor='center')


# 数据模型
class TargetType(Enum):
    DBSCAN = "dbscan"
    TRACKER = "tracker"
    CLUSTER = "cluster"


# 平滑滤波器
class SmoothingFilter:
    """目标点平滑滤波器"""
    def __init__(self, alpha: float = Config.SMOOTHING_ALPHA, max_jump: float = Config.MAX_SMOOTHING_JUMP):
        self.alpha = alpha
        self.max_jump = max_jump
        self.smooth_cache = {}  # 存储每个目标的历史平滑值

    def smooth_target(self, target: Target, enabled: bool = True) -> Target:
        """对目标点进行平滑处理"""
        if not enabled:
            return target

        key = f"{target.index}_{target.uid}_{target.cluster_id}"

        if key in self.smooth_cache:
            prev_smooth = self.smooth_cache[key]

            # 计算跳跃距离
            jump_distance = abs(target.distance - prev_smooth.distance)

            # 如果跳跃过大，不使用平滑，直接使用新值
            if jump_distance > self.max_jump:
                smooth_target = target
            else:
                # 一阶低通滤波
                smooth_distance = self.alpha * target.distance + (1 - self.alpha) * prev_smooth.distance
                smooth_angle = self.alpha * target.angle + (1 - self.alpha) * prev_smooth.angle
                smooth_velocity = self.alpha * target.velocity + (1 - self.alpha) * prev_smooth.velocity

                # 创建平滑后的目标副本
                smooth_target = Target(
                    index=target.index,
                    distance=smooth_distance,
                    angle=smooth_angle,
                    velocity=smooth_velocity,
                    snr=target.snr,
                    pwr=target.pwr,
                    amp=target.amp,
                    timestamp=target.timestamp,
                    cluster_id=target.cluster_id,
                    uid=target.uid
                )
        else:
            smooth_target = target

        # 更新缓存
        self.smooth_cache[key] = smooth_target

        # 清理过期缓存(超过3秒未更新的目标)
        current_time = datetime.now()
        expired_keys = [k for k, t in self.smooth_cache.items() 
                       if (current_time - t.timestamp).total_seconds() > 3.0]
        for key in expired_keys:
            del self.smooth_cache[key]

        return smooth_target

    def clear(self):
        """清空平滑缓存"""
        self.smooth_cache.clear()


# 目标信息
@dataclass
class Target:
    index: int
    distance: float
    angle: float
    velocity: float
    snr: float
    pwr: float
    amp: float
    timestamp: datetime = field(default_factory=datetime.now)

    cluster_id: Optional[int] = None
    uid: Optional[int] = None

    @property
    def target_type(self) -> TargetType:
        if self.cluster_id is not None:
            return TargetType.DBSCAN
        elif self.uid is not None:
            return TargetType.TRACKER
        return TargetType.CLUSTER

    def is_timeout(self, timeout_seconds: float = None) -> bool:
        """检查目标是否超时"""
        if timeout_seconds is None:
            timeout_seconds = Config.TARGET_TIMEOUT_SECONDS
        elapsed = (datetime.now() - self.timestamp).total_seconds()
        return elapsed > timeout_seconds

    def is_valid_speed(self, min_speed: float = None) -> bool:
        """检查速度是否满足最小速度要求"""
        if min_speed is None:
            min_speed = Config.DEFAULT_MIN_SPEED
        return abs(self.velocity) >= min_speed

    @classmethod
    def parse(cls, data_str: str) -> Optional['Target']:
        pattern1 = r'\[(\d+)\]\s+R:\s*([\d.-]+)m,\s+A:\s*([\d.-]+)°,\s+V:\s*([\d.-]+)m/s,\s+SNR:\s*([\d.-]+)dB,\s+PWR:\s*([\d.-]+)dB,\s+AMP:\s*([\d.-]+),\s+C:\s*(\d+)'
        match = re.search(pattern1, data_str)
        if match:
            return cls(
                index=int(match.group(1)),
                distance=float(match.group(2)),
                angle=float(match.group(3)),
                velocity=float(match.group(4)),
                snr=float(match.group(5)),
                pwr=float(match.group(6)),
                amp=float(match.group(7)),
                cluster_id=int(match.group(8)),
                timestamp=datetime.now()
            )

        pattern2 = r'\[(\d+)\]\s+R:\s*([\d.-]+)m,\s+A:\s*([\d.-]+)°,\s+V:\s*([\d.-]+)m/s,\s+SNR:\s*([\d.-]+)dB,\s+PWR:\s*([\d.-]+)dB,\s+AMP:\s*([\d.-]+),\s+UID:\s*(\d+)'
        match = re.search(pattern2, data_str)
        if match:
            return cls(
                index=int(match.group(1)),
                distance=float(match.group(2)),
                angle=float(match.group(3)),
                velocity=float(match.group(4)),
                snr=float(match.group(5)),
                pwr=float(match.group(6)),
                amp=float(match.group(7)),
                uid=int(match.group(8)),
                timestamp=datetime.now()
            )

        pattern3 = r'\[(\d+)\]\s+R:\s*([\d.-]+)m,\s+A:\s*([\d.-]+)°,\s+V:\s*([\d.-]+)m/s,\s+SNR:\s*([\d.-]+)dB,\s+PWR:\s*([\d.-]+)dB,\s+AMP:\s*([\d.-]+)'
        match = re.search(pattern3, data_str)
        if match:
            return cls(
                index=int(match.group(1)),
                distance=float(match.group(2)),
                angle=float(match.group(3)),
                velocity=float(match.group(4)),
                snr=float(match.group(5)),
                pwr=float(match.group(6)),
                amp=float(match.group(7)),
                timestamp=datetime.now()
            )

        return None


# 距离环
@dataclass
class Ring:
    distance: float
    enabled: bool = True
    color: str = "gray"
    linewidth: int = 1

    def to_dict(self) -> dict:
        return {"distance": self.distance, "enabled": self.enabled, 
                "color": self.color, "linewidth": self.linewidth}

    @classmethod
    def from_dict(cls, data: dict) -> 'Ring':
        return cls(
            distance=data["distance"],
            enabled=data.get("enabled", True),
            color=data.get("color", "gray"),
            linewidth=data.get("linewidth", 1)
        )


# 雷达绘图器
class RadarPlotter:
    def __init__(self, parent_frame: ttk.Frame):
        self.parent = parent_frame
        self.fig = None
        self.ax = None
        self.canvas = None
        self.mirror_mode = True  # 默认镜像模式：左侧为正角度，右侧为负角度
        self.max_distance = Config.DEFAULT_MAX_DISTANCE
        self.min_speed = Config.DEFAULT_MIN_SPEED

        # 角度范围：默认左侧为负角度，右侧为正角度
        self.start_angle = Config.DEFAULT_ANGLE_MIN  # -90度(左侧负角度)
        self.end_angle = Config.DEFAULT_ANGLE_MAX    # +90度(右侧正角度)

        self.uid_color_map = {}
        self.next_color_index = 0
        self.current_rings = []
        self.current_targets_cache = []
        self.last_update_time = None

        self._setup_plot()
        self._bind_resize()

        default_rings = [Ring.from_dict(r) for r in Config.DEFAULT_RINGS]
        self.draw_rings(default_rings)

    def _setup_plot(self):
        self.fig = plt.figure(figsize=(8, 6), dpi=100, facecolor=Theme.FRAME_BG)
        self.ax = self.fig.add_axes([0, 0, 1, 1])
        self.ax.set_aspect('equal')
        self.ax.set_axis_off()
        self.ax.set_facecolor(Theme.CARD_BG)
        self.ax.invert_yaxis()

        self.canvas = FigureCanvasTkAgg(self.fig, master=self.parent)
        self.canvas.get_tk_widget().pack(fill=tk.BOTH, expand=True)

        self._update_plot_range()
        self._draw_all()

    def _bind_resize(self):
        def on_resize(event):
            if self.canvas and self.canvas.get_tk_widget().winfo_exists():
                self._adjust_to_window()
        self.parent.bind('<Configure>', on_resize)

    def _adjust_to_window(self):
        if self.canvas and self.canvas.get_tk_widget().winfo_exists():
            widget = self.canvas.get_tk_widget()
            width = widget.winfo_width()
            height = widget.winfo_height()

            if width > 10 and height > 10:
                fig_width = width / self.fig.dpi
                fig_height = height / self.fig.dpi
                self.fig.set_size_inches(fig_width, fig_height)
                self._update_plot_range()
                self._draw_all()
                self.canvas.draw_idle()

    def _update_plot_range(self):
        if self.canvas and self.canvas.get_tk_widget().winfo_exists():
            widget = self.canvas.get_tk_widget()
            width = widget.winfo_width()
            height = widget.winfo_height()

            if width > 0 and height > 0:
                aspect_ratio = width / height
                x_range = self.max_distance * aspect_ratio
                self.ax.set_xlim(-x_range, x_range)
                self.ax.set_ylim(0, self.max_distance)
            else:
                self.ax.set_xlim(-self.max_distance, self.max_distance)
                self.ax.set_ylim(0, self.max_distance)
        else:
            self.ax.set_xlim(-self.max_distance, self.max_distance)
            self.ax.set_ylim(0, self.max_distance)

    def _draw_all(self):
        self.ax.clear()
        self.ax.set_axis_off()
        self.ax.set_facecolor(Theme.CARD_BG)
        self.ax.invert_yaxis()

        self._draw_sector_boundary()
        self._draw_origin()
        self._draw_angle_lines()
        self._draw_rings(self.current_rings)

        if hasattr(self, 'current_targets_cache'):
            self._draw_targets(self.current_targets_cache)

    def _draw_sector_boundary(self):
        """绘制扇形边界"""
        # 扇形边界线始终从 -90° 到 +90°
        theta = np.linspace(np.radians(self.start_angle), np.radians(self.end_angle), 100)

        # 绘制弧形边界
        x_arc = self.max_distance * np.sin(theta)
        y_arc = self.max_distance * np.cos(theta)

        # 绘制左边界线(-90°方向)和右边界线(+90°方向)
        rad_left = np.radians(self.start_angle)   # -90°
        rad_right = np.radians(self.end_angle)    # +90°

        x_left = [0, self.max_distance * np.sin(rad_left)]
        y_left = [0, self.max_distance * np.cos(rad_left)]

        x_right = [0, self.max_distance * np.sin(rad_right)]
        y_right = [0, self.max_distance * np.cos(rad_right)]

        self.ax.plot(x_arc, y_arc, color=Theme.SECTOR_BOUNDARY, linewidth=2, alpha=0.6, zorder=1)
        self.ax.plot(x_left, y_left, color=Theme.SECTOR_BOUNDARY, linewidth=1.5, alpha=0.6, zorder=1)
        self.ax.plot(x_right, y_right, color=Theme.SECTOR_BOUNDARY, linewidth=1.5, alpha=0.6, zorder=1)

        # 绘制中心线(0度)
        x_center = [0, 0]
        y_center = [0, self.max_distance]
        self.ax.plot(x_center, y_center, color=Theme.CENTER_LINE, linestyle='--', linewidth=1.5, alpha=0.6, zorder=1)

    def _draw_angle_lines(self):
        """绘制角度线(带角度标注) - 默认左侧为正角度，右侧为负角度"""
        # 定义要显示的角度值(10°到80°)
        angle_values = [10, 20, 30, 40, 50, 60, 70, 80]

        for angle_deg in angle_values:
            # 计算角度线终点坐标(使用绝对值)
            rad = np.radians(angle_deg)
            x_abs = self.max_distance * np.sin(rad)
            y_abs = self.max_distance * np.cos(rad)

            if not self.mirror_mode:
                # 普通模式：左侧(负x)显示负角度，右侧(正x)显示正角度
                # 左侧角度线(x为负)
                self.ax.plot([0, -x_abs], [0, y_abs], color=Theme.ANGLE_LINE, 
                            linestyle='--', linewidth=1.2, alpha=0.6, zorder=1)
                # 左侧标签(显示负角度)
                label_dist = self.max_distance * 0.85
                self.ax.text(-label_dist * np.sin(rad), label_dist * np.cos(rad), 
                            f'-{angle_deg}°', fontsize=8, 
                            color=Theme.ANGLE_LABEL_COLOR, ha='right', va='center',
                            alpha=0.9, zorder=2, fontweight='bold')

                # 右侧角度线(x为正)
                self.ax.plot([0, x_abs], [0, y_abs], color=Theme.ANGLE_LINE, 
                            linestyle='--', linewidth=1.2, alpha=0.6, zorder=1)
                # 右侧标签(显示正角度)
                self.ax.text(label_dist * np.sin(rad), label_dist * np.cos(rad), 
                            f'+{angle_deg}°', fontsize=8, 
                            color=Theme.ANGLE_LABEL_COLOR, ha='left', va='center',
                            alpha=0.9, zorder=2, fontweight='bold')

                # 方向指示文字
                self.ax.text(-self.max_distance * 0.7, -self.max_distance * 0.05, '左侧负角度', 
                            fontsize=8, color=Theme.ANGLE_LABEL_COLOR, ha='center', va='center',
                            alpha=0.7, fontweight='bold')
                self.ax.text(self.max_distance * 0.7, -self.max_distance * 0.05, '右侧正角度', 
                            fontsize=8, color=Theme.ANGLE_LABEL_COLOR, ha='center', va='center',
                            alpha=0.7, fontweight='bold')
            else:
                # 镜像模式(默认)：左侧(负x)显示正角度，右侧(正x)显示负角度
                # 左侧角度线(x为负)
                self.ax.plot([0, -x_abs], [0, y_abs], color=Theme.ANGLE_LINE, 
                            linestyle='--', linewidth=1.2, alpha=0.6, zorder=1)
                # 左侧标签(显示正角度)
                label_dist = self.max_distance * 0.85
                self.ax.text(-label_dist * np.sin(rad), label_dist * np.cos(rad), 
                            f'+{angle_deg}°', fontsize=8, 
                            color=Theme.ANGLE_LABEL_COLOR, ha='right', va='center',
                            alpha=0.9, zorder=2, fontweight='bold')

                # 右侧角度线(x为正)
                self.ax.plot([0, x_abs], [0, y_abs], color=Theme.ANGLE_LINE, 
                            linestyle='--', linewidth=1.2, alpha=0.6, zorder=1)
                # 右侧标签(显示负角度)
                self.ax.text(label_dist * np.sin(rad), label_dist * np.cos(rad), 
                            f'-{angle_deg}°', fontsize=8, 
                            color=Theme.ANGLE_LABEL_COLOR, ha='left', va='center',
                            alpha=0.9, zorder=2, fontweight='bold')
                
                # 方向指示文字
                self.ax.text(-self.max_distance * 0.7, -self.max_distance * 0.05, '左侧正角度', 
                            fontsize=8, color=Theme.ANGLE_LABEL_COLOR, ha='center', va='center',
                            alpha=0.7, fontweight='bold')
                self.ax.text(self.max_distance * 0.7, -self.max_distance * 0.05, '右侧负角度', 
                            fontsize=8, color=Theme.ANGLE_LABEL_COLOR, ha='center', va='center',
                            alpha=0.7, fontweight='bold')

    def _draw_origin(self):
        self.ax.plot(0, 0, 'o', color=Theme.ORIGIN, markersize=15, zorder=10)

    def _get_color_for_uid(self, uid):
        if uid not in self.uid_color_map:
            # 使用黄金比例(0.618)让色相分布更均匀
            golden_ratio = 0.618033988749895
            hue = (uid * golden_ratio) % 1.0

            saturation = 0.7
            lightness = 0.6

            r, g, b = colorsys.hls_to_rgb(hue, lightness, saturation)
            color = '#{:02x}{:02x}{:02x}'.format(int(r*255), int(g*255), int(b*255))
            self.uid_color_map[uid] = color

        return self.uid_color_map[uid]

    def set_mirror_mode(self, enabled: bool):
        self.mirror_mode = enabled
        self._draw_all()
        self.refresh()

    def set_min_speed(self, min_speed: float):
        """设置最小速度阈值"""
        self.min_speed = min_speed
        # 重新过滤并绘制目标
        if hasattr(self, 'current_targets_cache'):
            filtered_targets = [t for t in self.current_targets_cache if abs(t.velocity) >= self.min_speed]
            self.current_targets_cache = filtered_targets
            self._draw_all()
            self.refresh()

    def set_max_distance(self, distance: float):
        self.max_distance = distance
        self._update_plot_range()
        self._draw_all()
        self.refresh()

    def draw_rings(self, rings: List[Ring]):
        self.current_rings = rings.copy()
        self._draw_all()
        self.refresh()

    def _draw_rings(self, rings: List[Ring]):
        if not rings:
            return

        # 距离环始终绘制完整的扇形(从 -90° 到 +90°)
        theta = np.linspace(np.radians(self.start_angle), np.radians(self.end_angle), 100)

        for ring in rings:
            if ring.enabled and ring.distance <= self.max_distance and ring.distance > 0:
                x = ring.distance * np.sin(theta)
                y = ring.distance * np.cos(theta)

                self.ax.plot(x, y, color=ring.color, linestyle='--', linewidth=ring.linewidth, alpha=0.5, zorder=2)

                # 在15度角位置标注距离(紫色)
                label_angle_rad = np.radians(15)
                x_label = ring.distance * np.sin(label_angle_rad)
                y_label = ring.distance * np.cos(label_angle_rad)

                # 稍微偏移避免与环线重叠
                offset = 0.05
                x_label_offset = x_label + offset
                y_label_offset = y_label - offset

                self.ax.text(x_label_offset, y_label_offset, f'{ring.distance:.1f}m',
                            fontsize=7, ha='left', va='top', alpha=0.9,
                            color=Theme.DISTANCE_LABEL_COLOR, zorder=3, fontweight='bold')

    def update_targets(self, targets: List[Target]):
        """更新目标点，自动过滤超时和速度不符合要求的数据"""
        current_time = datetime.now()

        # 使用当前的超时时间配置和最小速度配置
        current_timeout = Config.TARGET_TIMEOUT_SECONDS
        current_min_speed = self.min_speed if hasattr(self, 'min_speed') else Config.DEFAULT_MIN_SPEED

        # 过滤掉超过超时时间和速度小于最小速度的目标
        filtered_targets = [
            t for t in targets 
            if not t.is_timeout(current_timeout) and t.is_valid_speed(current_min_speed)
        ]

        # 如果没有有效目标，清除显示
        if not filtered_targets:
            # 之前有数据，现在清空
            if self.current_targets_cache:
                self.current_targets_cache = []
                self._draw_all()
                self.refresh()
            return

        # 更新最后更新时间
        self.last_update_time = current_time

        # 更新缓存并重绘
        if self.current_targets_cache != filtered_targets:
            self.current_targets_cache = filtered_targets
            self._draw_all()
            self.refresh()

    def _draw_targets(self, targets: List[Target]):
        """绘制目标点，最大SNR目标同时显示距离、角度和速度"""
        if not targets:
            return

        max_snr_target = max(targets, key=lambda t: t.snr) if targets else None

        def polar_to_cartesian(distance, angle_deg):
            # 根据镜像模式决定是否交换左右
            if self.mirror_mode:
                # 镜像模式：交换左右方向(角度取反)
                angle_deg = -angle_deg
            rad = np.radians(angle_deg)
            x = distance * np.sin(rad)
            y = distance * np.cos(rad)
            return x, y

        for target in targets:
            if 0 < target.distance <= self.max_distance:
                x, y = polar_to_cartesian(target.distance, target.angle)

                if target == max_snr_target:
                    color = Theme.TARGET_MAX
                    size = 200
                    edgecolor = 'darkred'
                    linewidth = 2
                else:
                    if target.uid is not None:
                        color = self._get_color_for_uid(target.uid)
                    else:
                        color = Theme.TARGET_OTHER
                    size = 80
                    edgecolor = 'white'
                    linewidth = 1.5

                self.ax.scatter(x, y, c=color, s=size,
                               alpha=0.9, edgecolors=edgecolor,
                               linewidth=linewidth, zorder=5)

                if target.uid is not None:
                    self.ax.text(x, y - 0.12, f'{target.uid}', 
                                fontsize=7, ha='center', va='top',
                                color=color, fontweight='bold',
                                bbox=dict(boxstyle='round,pad=0.2', 
                                         facecolor='white', alpha=0.8),
                                zorder=6)

                if target == max_snr_target:
                    # 最大SNR点：显示距离、角度和速度（角度保留整数）
                    angle_display = target.angle
                    # 根据镜像模式调整角度显示符号
                    if self.mirror_mode:
                        # 镜像模式下，显示的角度与实际物理角度相反
                        display_angle = -angle_display
                    else:
                        display_angle = angle_display
                    
                    # 格式化显示：距离(m) 角度(°) 速度(m/s)
                    label_text = f'{target.distance:.2f}m {display_angle:+.0f}° {target.velocity:.1f}m/s'
                    self.ax.text(x, y + 0.18, label_text,
                                fontsize=7, ha='center', va='bottom',
                                color='white', fontweight='bold',
                                bbox=dict(boxstyle='round,pad=0.2', 
                                         facecolor=color, alpha=0.8),
                                zorder=6)
                elif target.uid is None:
                    # 普通目标显示速度
                    self.ax.text(x, y + 0.12, f'{target.velocity:.1f}m/s',
                                fontsize=6, ha='center', va='bottom',
                                color='gray', fontweight='normal',
                                bbox=dict(boxstyle='round,pad=0.1', 
                                         facecolor='white', alpha=0.7),
                                zorder=6)

    def refresh(self):
        if self.canvas:
            self.canvas.draw_idle()

    def get_current_image(self):
        try:
            buf = BytesIO()
            self.fig.savefig(buf, format='png', dpi=80, bbox_inches='tight', pad_inches=0, facecolor=self.fig.get_facecolor())
            buf.seek(0)
            return Image.open(buf)
        except:
            return None

    def on_closing(self):
        plt.close('all')


# 雷达辐射图
class DetachedRadarWindow:
    def __init__(self, parent_app, on_close_callback=None):
        self.parent_app = parent_app
        self.on_close_callback = on_close_callback
        self.window = None
        self.plotter = None
        self.plot_frame = None
        self._sync_active = True
        self.sync_after_id = None
        self._last_targets_hash = None

    def show(self):
        if self.window is not None and self.window.winfo_exists():
            self.window.lift()
            self.window.focus_force()
            return

        self.window = tk.Toplevel(self.parent_app.root)
        self.window.title("雷达辐射图")
        self.window.configure(bg=Theme.BG)
        self.window.state('zoomed')

        # 设置图标
        self._set_icon()

        self.window.protocol("WM_DELETE_WINDOW", self.close)
        self.window.bind('<Escape>', lambda e: self.close())

        self.plot_frame = ttk.Frame(self.window)
        self.plot_frame.pack(fill=tk.BOTH, expand=True)

        self.plotter = RadarPlotter(self.plot_frame)
        self._sync_state()
        self._start_sync()

    def _set_icon(self):
        """设置窗口图标"""
        icon_path = self._get_icon_path()
        if icon_path:
            try:
                self.window.iconbitmap(icon_path)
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

    def _sync_state(self):
        """同步状态"""
        if self.plotter:
            # 同步所有设置
            self.plotter.mirror_mode = self.parent_app.plotter.mirror_mode
            self.plotter.max_distance = self.parent_app.plotter.max_distance
            self.plotter.min_speed = self.parent_app.plotter.min_speed
            self.plotter.set_mirror_mode(self.parent_app.plotter.mirror_mode)
            self.plotter.set_max_distance(self.parent_app.plotter.max_distance)
            self.plotter.set_min_speed(self.parent_app.plotter.min_speed)
            self.plotter.draw_rings(self.parent_app.rings)

            # 同步目标数据(直接使用主窗口已过滤的数据)
            self.plotter.update_targets(self.parent_app.current_targets)
            self.plotter.refresh()

    def _start_sync(self):
        """启动同步(使用更高效的同步策略)"""
        def sync():
            if not (self._sync_active and self.window and self.window.winfo_exists() and self.plotter):
                return

            try:
                needs_redraw = False

                # 检查设置是否变化
                if self.plotter.mirror_mode != self.parent_app.plotter.mirror_mode:
                    self.plotter.set_mirror_mode(self.parent_app.plotter.mirror_mode)
                    needs_redraw = True

                if self.plotter.max_distance != self.parent_app.plotter.max_distance:
                    self.plotter.set_max_distance(self.parent_app.plotter.max_distance)
                    needs_redraw = True

                if self.plotter.min_speed != self.parent_app.plotter.min_speed:
                    self.plotter.set_min_speed(self.parent_app.plotter.min_speed)
                    needs_redraw = True

                # 检查环设置是否变化
                if self.plotter.current_rings != self.parent_app.rings:
                    self.plotter.draw_rings(self.parent_app.rings)
                    needs_redraw = True

                # 检查目标数据是否变化(使用哈希快速判断)
                current_targets_hash = hash(tuple((t.index, t.distance, t.angle, t.velocity, t.timestamp.timestamp()) 
                                                  for t in self.parent_app.current_targets))
                if not hasattr(self, '_last_targets_hash') or self._last_targets_hash != current_targets_hash:
                    self.plotter.update_targets(self.parent_app.current_targets)
                    self._last_targets_hash = current_targets_hash
                    needs_redraw = True

                if needs_redraw:
                    self.plotter.refresh()
            except Exception as e:
                # 忽略错误，继续运行
                pass

            # 继续同步循环
            if self._sync_active and self.window and self.window.winfo_exists():
                self.sync_after_id = self.parent_app.root.after(Config.UPDATE_INTERVAL, sync)

        self.sync_after_id = self.parent_app.root.after(Config.UPDATE_INTERVAL, sync)

    def close(self):
        self._sync_active = False
        if self.sync_after_id:
            try:
                self.parent_app.root.after_cancel(self.sync_after_id)
            except:
                pass
        if self.plotter:
            self.plotter.on_closing()
            self.plotter = None
        if self.window:
            self.window.destroy()
            self.window = None
        if self.on_close_callback:
            self.on_close_callback()

    def is_open(self):
        return self.window is not None and self.window.winfo_exists()


# 串口管理器
class SerialManager:
    def __init__(self, data_queue: queue.Queue):
        self.data_queue = data_queue
        self.serial_port = None
        self.is_connected = False
        self.read_thread = None
        self._running = False
        self._buffer = ""

    def connect(self, port: str, baudrate: int) -> bool:
        try:
            self.serial_port = serial.Serial(
                port, 
                baudrate, 
                timeout=0.01,
                write_timeout=0.01,
                bytesize=serial.EIGHTBITS,
                parity=serial.PARITY_NONE,
                stopbits=serial.STOPBITS_ONE
            )
            self.serial_port.reset_input_buffer()
            self.serial_port.reset_output_buffer()

            self.is_connected = True
            self._running = True
            self._buffer = ""

            self.read_thread = threading.Thread(target=self._read_loop, daemon=True)
            self.read_thread.start()
            return True
        except Exception:
            return False

    def disconnect(self):
        self._running = False
        if self.serial_port:
            try:
                self.serial_port.cancel_read()
                self.serial_port.close()
            except:
                pass
        self.is_connected = False
        self.serial_port = None

    def _read_loop(self):
        while self._running and self.is_connected:
            try:
                if self.serial_port and self.serial_port.in_waiting > 0:
                    data = self.serial_port.read(self.serial_port.in_waiting)
                    if data:
                        try:
                            text = data.decode('utf-8', errors='ignore')
                            self._buffer += text

                            lines = self._buffer.split('\n')
                            self._buffer = lines[-1]

                            for line in lines[:-1]:
                                line = line.strip()
                                if line and 'R:' in line and 'A:' in line:
                                    try:
                                        self.data_queue.put_nowait(line)
                                    except queue.Full:
                                        try:
                                            self.data_queue.get_nowait()
                                            self.data_queue.put_nowait(line)
                                        except:
                                            pass
                        except Exception:
                            pass
                else:
                    time.sleep(0.001)
            except Exception:
                time.sleep(0.01)

    @staticmethod
    def get_available_ports() -> List[str]:
        ports = serial.tools.list_ports.comports()
        def get_port_number(port):
            match = re.search(r'(\d+)', port.device)
            return int(match.group(1)) if match else 999
        sorted_ports = sorted(ports, key=get_port_number)
        return [port.device for port in sorted_ports]


# GIF录制器
class GIFRecorder:
    def __init__(self, plotter: RadarPlotter, fps: int = 30, max_frames: int = 100):
        self.plotter = plotter
        self.fps = fps
        self.max_frames = max_frames
        self.frames = []
        self.is_recording = False
        self.frame_count = 0
        self._last_capture_time = 0
        self.current_target_type = None
        self._save_thread = None

    def start_recording(self):
        if self.is_recording:
            return False
        self.is_recording = True
        self.frames = []
        self.frame_count = 0
        return True

    def capture_frame(self):
        if not self.is_recording:
            return

        if self.frame_count >= self.max_frames:
            self.stop_recording()
            return

        current_time = time.time()
        if current_time - self._last_capture_time < 1.0 / self.fps:
            return
        self._last_capture_time = current_time

        try:
            image = self.plotter.get_current_image()
            if image:
                if image.mode != 'RGB':
                    image = image.convert('RGB')
                self.frames.append(image)
                self.frame_count += 1
        except Exception:
            pass

    def stop_recording(self, callback=None) -> Optional[str]:
        """停止录制并在后台线程保存GIF"""
        if not self.is_recording and not self.frames:
            return None

        self.is_recording = False

        if not self.frames:
            return None

        # 复制帧数据，避免在后台线程中使用可能被修改的列表
        frames_to_save = self.frames.copy()
        self.frames = []
        frame_count_temp = self.frame_count
        self.frame_count = 0

        # 在后台线程中保存
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        filename = f"{self.current_target_type}_{timestamp}.gif"
        duration = int(1000 / self.fps)

        # 启动后台保存线程
        self._save_thread = threading.Thread(
            target=self._save_gif_worker,
            args=(frames_to_save, filename, duration, frame_count_temp, callback),
            daemon=True
        )
        self._save_thread.start()

        return filename

    def _save_gif_worker(self, frames, filename, duration, frame_count, callback=None):
        """后台线程执行GIF保存"""
        try:
            # 使用optimize=False提高保存速度
            frames[0].save(
                filename,
                save_all=True,
                append_images=frames[1:],
                duration=duration,
                loop=0,
                optimize=False
            )
            # 在主线程中执行回调
            if callback:
                callback(filename, True, frame_count)
        except Exception as e:
            if callback:
                callback(filename, False, frame_count, str(e))

    def cancel_recording(self):
        self.is_recording = False
        self.frames = []
        self.frame_count = 0


# 主GUI应用
class RadarGUI:
    def __init__(self, root: tk.Tk):
        self.root = root
        self.running = True
        self.update_id = None
        self.detached_window = None

        self.data_queue = queue.Queue(maxsize=Config.MAX_QUEUE_SIZE)
        self.serial_manager = SerialManager(self.data_queue)
        self.current_targets: List[Target] = []

        self.mirror_mode = True  # 默认镜像模式：左侧为正角度，右侧为负角度
        self.rings: List[Ring] = [Ring.from_dict(r) for r in Config.DEFAULT_RINGS]
        self.max_distance = Config.DEFAULT_MAX_DISTANCE
        self.min_speed = Config.DEFAULT_MIN_SPEED

        # 平滑点显示相关
        self.smoothing_enabled = False
        self.smoothing_filter = SmoothingFilter()

        # GIF录制相关
        self.gif_recorder = GIFRecorder(None, Config.DEFAULT_GIF_FPS, Config.DEFAULT_GIF_FRAMES)
        self.recording_enabled = False
        self.max_frames_var = tk.StringVar(value=str(Config.DEFAULT_GIF_FRAMES))
        self.fps_var = tk.StringVar(value=str(Config.DEFAULT_GIF_FPS))

        Theme.apply_style()
        self._setup_window()
        self._create_ui()
        self._init_plotter()

        # 设置录制器的plotter引用
        self.gif_recorder.plotter = self.plotter

        self._start_update_loop()
        self._start_data_processor()
        self._start_timeout_checker()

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

    def _setup_window(self):
        title = f"广州市丰海科技股份有限公司 - 24G毫米波雷达辐射图展示({Config.VERSION} - {Config.VERSION_TIMESTAMP}) @ {Config.AUTHOR}"
        self.root.title(title)
        self.root.geometry(f"{Config.GUI_WIDTH}x{Config.GUI_HEIGHT}")
        self.root.resizable(True, True)
        self.root.configure(bg=Theme.BG)
        self.root.protocol("WM_DELETE_WINDOW", self.on_closing)

        # 设置图标
        self._set_icon()

        # 设置窗口最小尺寸
        self.root.minsize(Config.GUI_MIN_WIDTH, Config.GUI_MIN_HEIGHT)

    def _create_ui(self):
        """创建UI，支持滚动"""
        # 创建主框架
        main_frame = ttk.Frame(self.root)
        main_frame.pack(fill=tk.BOTH, expand=True)

        # 创建左右两个固定宽度的容器
        left_frame = ttk.Frame(main_frame, width=Config.LEFT_PANEL_WIDTH)
        right_frame = ttk.Frame(main_frame)

        left_frame.pack(side=tk.LEFT, fill=tk.BOTH, expand=False, padx=(0, 2))
        right_frame.pack(side=tk.LEFT, fill=tk.BOTH, expand=True)

        # 禁止左侧框架改变大小
        left_frame.pack_propagate(False)

        # 为左侧框架创建可滚动画布
        left_canvas = tk.Canvas(left_frame, borderwidth=0, highlightthickness=0, bg=Theme.BG)
        left_canvas.pack(side=tk.LEFT, fill=tk.BOTH, expand=True)

        # 创建滚动条（可见）
        left_scrollbar = ttk.Scrollbar(left_frame, orient="vertical", command=left_canvas.yview)
        left_scrollbar.pack(side=tk.RIGHT, fill=tk.Y)

        left_canvas.configure(yscrollcommand=left_scrollbar.set)

        # 创建可滚动的内部框架
        left_inner = ttk.Frame(left_canvas)
        left_canvas_window = left_canvas.create_window((0, 0), window=left_inner, anchor="nw")

        def on_left_frame_configure(event):
            left_canvas.configure(scrollregion=left_canvas.bbox("all"))

        left_inner.bind("<Configure>", on_left_frame_configure)

        def on_left_canvas_configure(event):
            # 设置内部框架宽度为Canvas宽度
            left_canvas.itemconfig(left_canvas_window, width=event.width)

        left_canvas.bind("<Configure>", on_left_canvas_configure)

        # 鼠标滚轮事件
        def on_left_mousewheel(event):
            left_canvas.yview_scroll(int(-1 * (event.delta / 120)), "units")

        def bind_left_mousewheel(event):
            left_canvas.bind_all("<MouseWheel>", on_left_mousewheel)

        def unbind_left_mousewheel(event):
            left_canvas.unbind_all("<MouseWheel>")

        left_canvas.bind("<Enter>", bind_left_mousewheel)
        left_canvas.bind("<Leave>", unbind_left_mousewheel)

        # 右侧放置绘图区域
        self.plot_frame = ttk.Frame(right_frame)
        self.plot_frame.pack(fill=tk.BOTH, expand=True)

        self._create_status_bar()

        # 创建各个功能区域
        self._create_serial_section(left_inner)
        self._create_display_section(left_inner)
        self._create_gif_section(left_inner)
        self._create_ring_section(left_inner)

        # 添加一个空白区域，确保底部有足够的空间
        tk.Frame(left_inner, height=20, bg=Theme.BG).pack()

    def _create_status_bar(self):
        """创建状态栏"""
        status_frame = tk.Frame(self.root, bg=Theme.HEADER_BG, height=25)
        status_frame.pack(side=tk.BOTTOM, fill=tk.X)
        status_frame.pack_propagate(False)

        self.status_var = tk.StringVar(value="就绪")
        status_label = tk.Label(status_frame, textvariable=self.status_var,
                               bg=Theme.HEADER_BG, fg=Theme.TEXT_LIGHT,
                               font=Theme.get_font(Theme.FONT_SIZE_SMALL),
                               anchor=tk.W)
        status_label.pack(side=tk.LEFT, padx=10, fill=tk.X, expand=True)

    def _create_serial_section(self, parent: ttk.Frame):
        frame = ttk.LabelFrame(parent, text="📡 串口设置", padding=10)
        frame.pack(fill=tk.X, padx=5, pady=5)

        port_row = ttk.Frame(frame)
        port_row.pack(fill=tk.X, pady=5)
        ttk.Label(port_row, text="端口号:", width=8).pack(side=tk.LEFT)
        self.port_var = tk.StringVar()
        self.port_combo = ttk.Combobox(port_row, textvariable=self.port_var, width=20)
        self.port_combo.pack(side=tk.LEFT, padx=5, fill=tk.X, expand=True)

        baud_row = ttk.Frame(frame)
        baud_row.pack(fill=tk.X, pady=5)
        ttk.Label(baud_row, text="波特率:", width=8).pack(side=tk.LEFT)
        self.baud_var = tk.StringVar(value=str(Config.DEFAULT_BAUDRATE))
        baud_combo = ttk.Combobox(baud_row, textvariable=self.baud_var, values=Config.BAUD_RATES, width=20)
        baud_combo.pack(side=tk.LEFT, padx=5, fill=tk.X, expand=True)

        btn_row = ttk.Frame(frame)
        btn_row.pack(fill=tk.X, pady=5)
        refresh_btn = ttk.Button(btn_row, text="🔄 刷新端口", command=self._refresh_ports)
        refresh_btn.pack(side=tk.LEFT, padx=2, expand=True, fill=tk.X)
        self.connect_btn = ttk.Button(btn_row, text="🔌 打开串口", command=self._toggle_serial)
        self.connect_btn.pack(side=tk.LEFT, padx=2, expand=True, fill=tk.X)

        self._refresh_ports()

    def _create_display_section(self, parent: ttk.Frame):
        frame = ttk.LabelFrame(parent, text="✨ 显示设置", padding=10)
        frame.pack(fill=tk.X, padx=5, pady=5)

        # 辅助函数：创建统一的左侧容器
        def create_left_container(parent):
            container = ttk.Frame(parent)
            container.pack(side=tk.LEFT)
            return container

        # 第一行：左向镜像选项和超时时间设置
        top_row = ttk.Frame(frame)
        top_row.pack(fill=tk.X, pady=5)

        # 左侧内容容器
        top_left = ttk.Frame(top_row)
        top_left.pack(side=tk.LEFT)

        # 左向镜像选项
        self.mirror_var = tk.BooleanVar(value=True)  # 默认镜像模式开启
        mirror_cb = ttk.Checkbutton(top_left, text="🔄左右镜像",
                                    variable=self.mirror_var,
                                    command=self._toggle_mirror)
        mirror_cb.pack(side=tk.LEFT)

        # 超时时间设置
        ttk.Label(top_left, text="⏱目标超时时间:", font=Theme.get_font(Theme.FONT_SIZE_SMALL)).pack(side=tk.LEFT, padx=(20, 5))
        self.timeout_var = tk.StringVar(value=str(Config.TARGET_TIMEOUT_SECONDS))
        timeout_entry = ttk.Entry(top_left, textvariable=self.timeout_var, width=6)
        timeout_entry.pack(side=tk.LEFT, padx=2)
        ttk.Label(top_left, text="秒", font=Theme.get_font(Theme.FONT_SIZE_SMALL)).pack(side=tk.LEFT)

        # 超时时间应用按钮 - 右对齐
        timeout_apply_btn = ttk.Button(top_row, text="应用", command=self._update_timeout, width=5)
        timeout_apply_btn.pack(side=tk.RIGHT, padx=5)

        # 第二行：最小速度设置
        speed_row = ttk.Frame(frame)
        speed_row.pack(fill=tk.X, pady=5)

        # 左侧内容容器
        speed_left = ttk.Frame(speed_row)
        speed_left.pack(side=tk.LEFT)

        ttk.Label(speed_left, text="🚀最小速度:", font=Theme.get_font(Theme.FONT_SIZE_SMALL)).pack(side=tk.LEFT)
        self.min_speed_var = tk.StringVar(value=str(Config.DEFAULT_MIN_SPEED))
        min_speed_entry = ttk.Entry(speed_left, textvariable=self.min_speed_var, width=8)
        min_speed_entry.pack(side=tk.LEFT, padx=5)
        ttk.Label(speed_left, text="m/s", font=Theme.get_font(Theme.FONT_SIZE_SMALL)).pack(side=tk.LEFT)

        # 最小速度应用按钮 - 右对齐
        min_speed_apply_btn = ttk.Button(speed_row, text="应用", command=self._update_min_speed, width=5)
        min_speed_apply_btn.pack(side=tk.RIGHT, padx=5)

        # 第三行：最大距离设置
        range_row = ttk.Frame(frame)
        range_row.pack(fill=tk.X, pady=5)

        # 左侧内容容器
        range_left = ttk.Frame(range_row)
        range_left.pack(side=tk.LEFT)

        ttk.Label(range_left, text="📏最大距离:", font=Theme.get_font(Theme.FONT_SIZE_SMALL)).pack(side=tk.LEFT)
        self.max_dist_var = tk.StringVar(value=str(self.max_distance))
        max_dist_entry = ttk.Entry(range_left, textvariable=self.max_dist_var, width=8)
        max_dist_entry.pack(side=tk.LEFT, padx=5)
        ttk.Label(range_left, text="米", font=Theme.get_font(Theme.FONT_SIZE_SMALL)).pack(side=tk.LEFT)

        # 最大距离应用按钮 - 右对齐
        max_dist_apply_btn = ttk.Button(range_row, text="应用", command=self._update_max_distance, width=5)
        max_dist_apply_btn.pack(side=tk.RIGHT, padx=5)

        # 第四行：平滑点显示设置
        smooth_row = ttk.Frame(frame)
        smooth_row.pack(fill=tk.X, pady=5)

        # 左侧内容容器
        smooth_left = ttk.Frame(smooth_row)
        smooth_left.pack(side=tk.LEFT)

        self.smoothing_var = tk.BooleanVar(value=False)
        smoothing_cb = ttk.Checkbutton(smooth_left, text="✨平滑点显示",
                                       variable=self.smoothing_var,
                                       command=self._toggle_smoothing)
        smoothing_cb.pack(side=tk.LEFT)

        # 平滑系数设置
        self.smooth_alpha_var = tk.StringVar(value=str(Config.SMOOTHING_ALPHA))
        ttk.Label(smooth_left, text="平滑系数:", font=Theme.get_font(Theme.FONT_SIZE_SMALL)).pack(side=tk.LEFT, padx=(10, 2))
        smooth_alpha_entry = ttk.Entry(smooth_left, textvariable=self.smooth_alpha_var, width=4)
        smooth_alpha_entry.pack(side=tk.LEFT, padx=2)
        ttk.Label(smooth_left, text="[0~1]越小越平滑", font=Theme.get_font(Theme.FONT_SIZE_SMALL)).pack(side=tk.LEFT)

        smooth_apply_btn = ttk.Button(smooth_row, text="应用", command=self._update_smoothing_alpha, width=5)
        smooth_apply_btn.pack(side=tk.RIGHT, padx=5)

        # 独立窗口按钮
        self.detached_btn = ttk.Button(frame, text="🗔 独立雷达辐射图", command=self._toggle_detached_window)
        self.detached_btn.pack(pady=5, fill=tk.X)

    def _toggle_smoothing(self):
        """切换平滑点显示"""
        self.smoothing_enabled = self.smoothing_var.get()
        if not self.smoothing_enabled:
            # 清空平滑缓存
            self.smoothing_filter.clear()
            self.status_var.set("✅ 已关闭点平滑显示")
        else:
            self.status_var.set(f"✅ 已开启点平滑显示 (平滑系数: {self.smoothing_filter.alpha})")

        # 重新处理当前目标
        if self.current_targets:
            self._update_targets(self.current_targets)

    def _update_smoothing_alpha(self):
        """更新平滑系数"""
        try:
            new_alpha = float(self.smooth_alpha_var.get())
            if 0 < new_alpha <= 1:
                self.smoothing_filter.alpha = new_alpha
                Config.SMOOTHING_ALPHA = new_alpha
                if self.smoothing_enabled:
                    self.status_var.set(f"✅ 平滑系数已更新为 {new_alpha}")
                else:
                    self.status_var.set(f"✅ 平滑系数已设置为 {new_alpha} (未启用)")
            else:
                messagebox.showwarning("警告", "平滑系数必须在 0 到 1 之间")
                self.smooth_alpha_var.set(str(self.smoothing_filter.alpha))
        except ValueError:
            messagebox.showerror("错误", "请输入有效的数字")
            self.smooth_alpha_var.set(str(self.smoothing_filter.alpha))

    def _create_gif_section(self, parent: ttk.Frame):
        frame = ttk.LabelFrame(parent, text="🎥 GIF录制设置", padding=10)
        frame.pack(fill=tk.X, padx=5, pady=5)

        # 第一行：帧数和帧率设置
        settings_row = ttk.Frame(frame)
        settings_row.pack(fill=tk.X, pady=5)

        # 帧数设置
        ttk.Label(settings_row, text="帧数:", width=6).pack(side=tk.LEFT)
        frames_entry = ttk.Entry(settings_row, textvariable=self.max_frames_var, width=8)
        frames_entry.pack(side=tk.LEFT, padx=2)
        ttk.Label(settings_row, text="帧").pack(side=tk.LEFT, padx=(0, 10))

        # 帧率设置
        ttk.Label(settings_row, text="帧率:", width=6).pack(side=tk.LEFT)
        self.fps_combo = ttk.Combobox(settings_row, textvariable=self.fps_var, values=Config.GIF_FPS_OPTIONS, width=6)
        self.fps_combo.pack(side=tk.LEFT, padx=2)
        ttk.Label(settings_row, text="fps").pack(side=tk.LEFT, padx=(0, 10))

        # 应用按钮
        apply_btn = ttk.Button(settings_row, text="应用", command=self._apply_gif_settings, width=6)
        apply_btn.pack(side=tk.LEFT)

        # 分隔线
        ttk.Separator(frame, orient='horizontal').pack(fill=tk.X, pady=5)

        # 录制勾选框
        self.recording_var = tk.BooleanVar(value=False)
        record_cb = ttk.Checkbutton(frame, text="📹 录制GIF(数据到达自动开始)",
                                    variable=self.recording_var,
                                    command=self._toggle_recording)
        record_cb.pack(anchor=tk.W, pady=5)

        # 状态显示
        self.recording_status_var = tk.StringVar(value="未开始录制")
        status_label = tk.Label(frame, textvariable=self.recording_status_var,
                               font=Theme.get_font(Theme.FONT_SIZE_SMALL),
                               foreground=Theme.INFO)
        status_label.pack(anchor=tk.W, pady=5)

    def _apply_gif_settings(self):
        """应用GIF设置"""
        try:
            max_frames = int(self.max_frames_var.get())
            if max_frames <= 0:
                messagebox.showwarning("警告", "帧数必须大于0")
                return

            fps = int(self.fps_var.get())
            if fps < Config.MIN_GIF_FPS or fps > Config.MAX_GIF_FPS:
                messagebox.showwarning("警告", f"帧率范围: {Config.MIN_GIF_FPS}-{Config.MAX_GIF_FPS} fps")
                return

            self.gif_recorder.max_frames = max_frames
            self.gif_recorder.fps = fps
            self.status_var.set(f"✅ GIF设置已应用: {max_frames}帧, {fps}fps")
        except ValueError:
            messagebox.showerror("错误", "请输入有效的数字")

    def _create_ring_section(self, parent: ttk.Frame):
        frame = ttk.LabelFrame(parent, text="⭕ 距离环设置", padding=10)
        frame.pack(fill=tk.X, padx=5, pady=5)

        # 创建带有滚动条的可滚动区域
        rings_container_outer = ttk.Frame(frame)
        rings_container_outer.pack(fill=tk.BOTH, expand=True, pady=5)
        rings_container_outer.configure(height=350)

        # 创建Canvas和滚动条
        ring_canvas = tk.Canvas(rings_container_outer, borderwidth=0, highlightthickness=0, bg=Theme.BG)
        ring_scrollbar = ttk.Scrollbar(rings_container_outer, orient="vertical", command=ring_canvas.yview)

        # 创建内容容器
        rings_container = ttk.Frame(ring_canvas)

        # 将内容容器放入Canvas
        ring_canvas_frame_id = ring_canvas.create_window((0, 0), window=rings_container, anchor="nw")
        ring_canvas.configure(yscrollcommand=ring_scrollbar.set)

        # 布局：Canvas和滚动条并排显示
        ring_canvas.pack(side=tk.LEFT, fill=tk.BOTH, expand=True)
        ring_scrollbar.pack(side=tk.RIGHT, fill=tk.Y)

        # 鼠标滚轮支持
        def _on_ring_mousewheel(event):
            ring_canvas.yview_scroll(int(-1 * (event.delta / 120)), "units")

        def _bind_ring_mousewheel(event):
            ring_canvas.bind_all("<MouseWheel>", _on_ring_mousewheel)

        def _unbind_ring_mousewheel(event):
            ring_canvas.unbind_all("<MouseWheel>")

        ring_canvas.bind("<Enter>", _bind_ring_mousewheel)
        ring_canvas.bind("<Leave>", _unbind_ring_mousewheel)

        # 当Canvas大小改变时，调整内部框架宽度
        def _on_ring_canvas_configure(e):
            ring_canvas.itemconfig(ring_canvas_frame_id, width=e.width)
        ring_canvas.bind("<Configure>", _on_ring_canvas_configure)

        # 更新滚动区域的关键函数
        def _update_scrollregion(event=None):
            ring_canvas.configure(scrollregion=ring_canvas.bbox("all"))

        # 绑定内容容器的配置变化事件
        rings_container.bind("<Configure>", _update_scrollregion)

        self.rings_container = rings_container
        self.ring_canvas = ring_canvas  # 保存canvas引用
        self.ring_rows = []
        self.ring_enabled_vars = []
        self.ring_dist_vars = []

        for i, ring in enumerate(self.rings):
            self._add_ring_row(i, ring)

        add_ring_btn = ttk.Button(frame, text="➕ 添加距离环", command=self._add_ring)
        add_ring_btn.pack(pady=5, fill=tk.X)

    def _add_ring_row(self, index: int, ring: Ring):
        row = ttk.Frame(self.rings_container)
        row.pack(fill=tk.X, pady=2)

        enabled_var = tk.BooleanVar(value=ring.enabled)
        cb = ttk.Checkbutton(row, variable=enabled_var, command=lambda idx=index: self._toggle_ring(idx))
        cb.pack(side=tk.LEFT)

        ttk.Label(row, text=f"环{index+1}:", width=5).pack(side=tk.LEFT, padx=5)

        dist_var = tk.StringVar(value=f"{ring.distance:.2f}")
        entry = ttk.Entry(row, textvariable=dist_var, width=8)
        entry.pack(side=tk.LEFT, padx=5)
        ttk.Label(row, text="米").pack(side=tk.LEFT)

        apply_btn = ttk.Button(row, text="应用", width=6, command=lambda idx=index: self._update_ring_distance(idx))
        apply_btn.pack(side=tk.LEFT, padx=5)
        del_btn = ttk.Button(row, text="删除", width=6, command=lambda idx=index: self._delete_ring(idx))
        del_btn.pack(side=tk.LEFT, padx=5)

        self.ring_rows.append(row)
        self.ring_enabled_vars.append(enabled_var)
        self.ring_dist_vars.append(dist_var)

        # 更新滚动区域
        if hasattr(self, 'ring_canvas'):
            self.ring_canvas.configure(scrollregion=self.ring_canvas.bbox("all"))

    def _add_ring(self):
        last_dist = self.rings[-1].distance if self.rings else 0
        new_ring = Ring(distance=last_dist + 0.5)
        self.rings.append(new_ring)
        new_index = len(self.rings) - 1
        self._add_ring_row(new_index, new_ring)
        self._update_rings()

    def _delete_ring(self, index: int):
        if index < 0 or index >= len(self.rings):
            return

        if len(self.rings) <= 1:
            messagebox.showwarning("警告", "至少保留一个环")
            return

        self.rings.pop(index)

        if index < len(self.ring_rows):
            self.ring_rows[index].destroy()
            self.ring_rows.pop(index)
            self.ring_enabled_vars.pop(index)
            self.ring_dist_vars.pop(index)

        for i, row in enumerate(self.ring_rows):
            for child in row.winfo_children():
                if isinstance(child, ttk.Label) and child.cget("text").startswith("环"):
                    child.config(text=f"环{i+1}:")
                    break

        self._rebind_ring_commands()
        self._update_rings()

        # 更新滚动区域
        if hasattr(self, 'ring_canvas'):
            self.ring_canvas.configure(scrollregion=self.ring_canvas.bbox("all"))

    def _rebind_ring_commands(self):
        for i, row in enumerate(self.ring_rows):
            for child in row.winfo_children():
                if isinstance(child, ttk.Checkbutton):
                    child.config(command=lambda idx=i: self._toggle_ring(idx))
                elif isinstance(child, ttk.Button):
                    text = child.cget("text")
                    if text == "应用":
                        child.config(command=lambda idx=i: self._update_ring_distance(idx))
                    elif text == "删除":
                        child.config(command=lambda idx=i: self._delete_ring(idx))

    def _toggle_ring(self, index: int):
        if index < len(self.rings) and index < len(self.ring_enabled_vars):
            self.rings[index].enabled = self.ring_enabled_vars[index].get()
            self._update_rings()

    def _update_ring_distance(self, index: int):
        if index < len(self.rings) and index < len(self.ring_dist_vars):
            try:
                new_dist = float(self.ring_dist_vars[index].get())
                if new_dist > 0:
                    self.rings[index].distance = new_dist
                    if new_dist > self.max_distance:
                        self.max_dist_var.set(f"{new_dist + 0.5:.2f}")
                        self._update_max_distance()
                    else:
                        self._update_rings()
                else:
                    messagebox.showwarning("警告", "距离必须大于0")
            except ValueError:
                messagebox.showerror("错误", "请输入有效的数字")

    def _update_rings(self):
        self.plotter.draw_rings(self.rings)

    def _update_min_speed(self):
        """更新最小速度阈值"""
        try:
            new_min_speed = float(self.min_speed_var.get())
            if new_min_speed < 0:
                messagebox.showwarning("警告", "最小速度不能为负数")
                self.min_speed_var.set(str(self.min_speed))
                return

            self.min_speed = new_min_speed
            self.plotter.set_min_speed(self.min_speed)

            # 重新过滤当前目标
            self.current_targets = [t for t in self.current_targets if abs(t.velocity) >= self.min_speed]
            self.plotter.update_targets(self.current_targets)

            self.status_var.set(f"✅ 最小速度阈值已更新为 {self.min_speed:.2f} m/s")
        except ValueError:
            messagebox.showerror("错误", "请输入有效的数字")
            self.min_speed_var.set(str(self.min_speed))

    def _update_timeout(self):
        """更新目标超时时间"""
        try:
            new_timeout = float(self.timeout_var.get())
            if new_timeout < Config.MIN_TARGET_TIMEOUT:
                messagebox.showwarning("警告", f"超时时间不能小于 {Config.MIN_TARGET_TIMEOUT} 秒")
                self.timeout_var.set(str(Config.MIN_TARGET_TIMEOUT))
                return
            if new_timeout > Config.MAX_TARGET_TIMEOUT:
                messagebox.showwarning("警告", f"超时时间不能大于 {Config.MAX_TARGET_TIMEOUT} 秒")
                self.timeout_var.set(str(Config.MAX_TARGET_TIMEOUT))
                return

            Config.TARGET_TIMEOUT_SECONDS = new_timeout

            self.status_var.set(f"✅ 目标超时时间已更新为 {new_timeout:.1f} 秒")

            current_time = datetime.now()
            filtered_targets = [t for t in self.current_targets 
                               if (current_time - t.timestamp).total_seconds() <= new_timeout]

            if len(filtered_targets) != len(self.current_targets):
                self.current_targets = filtered_targets
                self.plotter.update_targets(self.current_targets)
                if filtered_targets:
                    self.status_var.set(f"📡 当前目标数: {len(filtered_targets)} (已重新检查超时)")
                else:
                    self.status_var.set("📡 无有效目标 (所有目标已超时)")
        except ValueError:
            messagebox.showerror("错误", "请输入有效的数字")
            self.timeout_var.set(str(Config.TARGET_TIMEOUT_SECONDS))

    def _update_max_distance(self):
        try:
            distance = float(self.max_dist_var.get())
            if distance > 0:
                self.max_distance = distance
                self.plotter.set_max_distance(distance)
                self._update_rings()
                self.plotter.update_targets(self.current_targets)
                self.status_var.set(f"✅ 最大距离已更新为 {distance:.2f} 米")
            else:
                messagebox.showwarning("警告", "最大距离必须大于0")
        except ValueError:
            messagebox.showerror("错误", "请输入有效的数字")

    def _on_detached_window_closed(self):
        self.detached_window = None
        self.detached_btn.config(text="🗔 独立雷达辐射图")

    def _toggle_detached_window(self):
        if self.detached_window is None or not self.detached_window.is_open():
            self.detached_window = DetachedRadarWindow(self, on_close_callback=self._on_detached_window_closed)
            self.detached_window.show()
            self.detached_btn.config(text="🗔 恢复雷达辐射图")
        else:
            self.detached_window.close()

    def _refresh_ports(self):
        ports = SerialManager.get_available_ports()
        self.port_combo['values'] = ports
        if ports:
            self.port_combo.set(ports[0])

    def _toggle_serial(self):
        if not self.serial_manager.is_connected:
            port = self.port_var.get()
            baudrate = int(self.baud_var.get())
            if not port:
                messagebox.showerror("错误", "请选择串口")
                return
            if self.serial_manager.connect(port, baudrate):
                self.connect_btn.config(text="🔌 断开串口")
                self.status_var.set(f"✅ 已连接到 {port}")

                self.current_targets = []
                self.plotter.update_targets([])
                self.plotter.refresh()
            else:
                messagebox.showerror("错误", "无法连接串口")
                self.status_var.set("❌ 连接串口失败")
        else:
            self.serial_manager.disconnect()
            self.connect_btn.config(text="🔌 打开串口")
            self.status_var.set("🔌 已断开串口")

            self.current_targets = []
            self.plotter.update_targets([])
            self.plotter.refresh()

            if self.recording_enabled:
                self.recording_var.set(False)
                self._toggle_recording()

    def _toggle_mirror(self):
        self.mirror_mode = self.mirror_var.get()
        self.plotter.set_mirror_mode(self.mirror_mode)

    def _on_gif_save_complete(self, filename, success, frame_count, error_msg=None):
        if success:
            self.status_var.set(f"✅ GIF已保存: {filename} ({frame_count}帧)")
            self.recording_status_var.set(f"已保存: {filename}")
            result = messagebox.askyesno("录制完成", f"GIF已保存到当前目录:\n{filename}\n({frame_count}帧)\n\n是否打开所在文件夹？")
            if result:
                os.startfile(os.path.dirname(os.path.abspath(filename)))
        else:
            self.status_var.set(f"❌ GIF保存失败: {error_msg}")
            self.recording_status_var.set("保存失败")
            messagebox.showerror("错误", f"GIF保存失败:\n{error_msg}")

    def _toggle_recording(self):
        if not self.serial_manager.is_connected:
            messagebox.showwarning("警告", "请先连接串口")
            self.recording_var.set(False)
            return

        if self.recording_var.get():
            self.gif_recorder.current_target_type = None
            self.gif_recorder.start_recording()
            self.recording_enabled = True
            self.recording_status_var.set("等待数据到达...")
            self.status_var.set("🎥 已启用GIF录制，等待数据...")
        else:
            if self.gif_recorder.is_recording:
                def save_callback(filename, success, frame_count, error_msg=None):
                    self.root.after(0, lambda: self._on_gif_save_complete(filename, success, frame_count, error_msg))

                filename = self.gif_recorder.stop_recording(callback=save_callback)
                if filename:
                    self.status_var.set("💾 正在后台保存GIF，请稍候...")
                    self.recording_status_var.set("正在保存...")
                else:
                    self.status_var.set("❌ GIF保存失败")
                    self.recording_status_var.set("保存失败")

            self.recording_enabled = False

    def _init_plotter(self):
        self.plotter = RadarPlotter(self.plot_frame)
        self.plotter.min_speed = self.min_speed
        # 设置默认镜像模式
        self.plotter.set_mirror_mode(True)

    def _start_data_processor(self):
        def process_loop():
            while self.running:
                try:
                    batch = []
                    try:
                        for _ in range(Config.BATCH_PROCESS_SIZE):
                            data_str = self.data_queue.get_nowait()
                            target = Target.parse(data_str)
                            if target and Config.DEFAULT_ANGLE_MIN <= target.angle <= Config.DEFAULT_ANGLE_MAX:
                                batch.append(target)
                    except queue.Empty:
                        pass

                    if batch:
                        # 应用平滑滤波
                        if self.smoothing_enabled:
                            smoothed_batch = []
                            for target in batch:
                                smoothed_target = self.smoothing_filter.smooth_target(target, self.smoothing_enabled)
                                smoothed_batch.append(smoothed_target)
                            self.root.after(0, lambda b=smoothed_batch: self._update_targets(b))
                        else:
                            self.root.after(0, lambda b=batch: self._update_targets(b))

                    time.sleep(Config.DATA_PROCESS_INTERVAL / 1000.0)
                except Exception:
                    time.sleep(0.01)

        self.process_thread = threading.Thread(target=process_loop, daemon=True)
        self.process_thread.start()

    def _start_timeout_checker(self):
        def check_timeout():
            while self.running:
                if self.current_targets:
                    current_timeout = Config.TARGET_TIMEOUT_SECONDS
                    current_time = datetime.now()
                    filtered_targets = [t for t in self.current_targets 
                                       if (current_time - t.timestamp).total_seconds() <= current_timeout
                                       and abs(t.velocity) >= self.min_speed]

                    if len(filtered_targets) != len(self.current_targets):
                        self.current_targets = filtered_targets
                        self.root.after(0, lambda: self.plotter.update_targets(self.current_targets))

                        if filtered_targets:
                            self.root.after(0, lambda: self.status_var.set(f"📡 当前目标数: {len(filtered_targets)} (已清除超时/低速目标)"))
                        else:
                            self.root.after(0, lambda: self.status_var.set("📡 无有效目标 (所有目标已超时或速度过低)"))

                time.sleep(0.5)

        self.timeout_thread = threading.Thread(target=check_timeout, daemon=True)
        self.timeout_thread.start()

    def _update_targets(self, new_targets: List[Target]):
        if new_targets:
            # 先应用速度过滤
            filtered_targets = [t for t in new_targets if abs(t.velocity) >= self.min_speed]

            if filtered_targets:
                self.current_targets = filtered_targets
                self.plotter.update_targets(self.current_targets)
                self.status_var.set(f"📡 接收到 {len(filtered_targets)} 个目标 (速度≥{self.min_speed:.1f}m/s)")

                if self.recording_enabled and self.gif_recorder.is_recording:
                    target_type = "dbscan"
                    for target in filtered_targets:
                        if target.cluster_id is not None:
                            target_type = "cluster"
                            break
                        elif target.uid is not None:
                            target_type = "tracker"
                            break

                    if self.gif_recorder.current_target_type is None:
                        self.gif_recorder.current_target_type = target_type
                        self.recording_status_var.set(f"🎥 录制中 - 类型: {target_type.upper()}")
                        self.status_var.set(f"🎥 开始录制 {target_type.upper()} 目标")

                    self.gif_recorder.capture_frame()

                    if self.gif_recorder.is_recording:
                        self.recording_status_var.set(
                            f"🎥 录制中 - {self.gif_recorder.current_target_type.upper()} "
                            f"({self.gif_recorder.frame_count}/{self.gif_recorder.max_frames})"
                        )
                    else:
                        self.recording_var.set(False)
                        self.recording_enabled = False
                        self.recording_status_var.set("录制完成")

    def _start_update_loop(self):
        if self.running:
            self.update_id = self.root.after(Config.UPDATE_INTERVAL, self._start_update_loop)

    def on_closing(self):
        self.running = False

        if self.update_id:
            self.root.after_cancel(self.update_id)

        if self.gif_recorder and self.gif_recorder.is_recording:
            self.gif_recorder.cancel_recording()

        if self.detached_window:
            self.detached_window.close()

        self.serial_manager.disconnect()

        if hasattr(self, 'plotter'):
            self.plotter.on_closing()

        self.root.quit()
        self.root.destroy()


if __name__ == "__main__":
    plt.rcParams['axes.unicode_minus'] = False
    plt.rcParams['font.sans-serif'] = Theme.FONT_FAMILY

    root = tk.Tk()
    app = RadarGUI(root)
    root.mainloop()
