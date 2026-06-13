import os
import datetime
import numpy as np
import tkinter as tk
from tkinter import ttk, scrolledtext, messagebox, filedialog


# ===================== 全局样式配置 =====================
# 主色调配置
PRIMARY_COLOR = "#2E86AB"      # 主色(蓝绿色)
SECONDARY_COLOR = "#A23B72"    # 辅助色(紫红色)
BG_COLOR = "#F7F9FC"           # 背景色(浅灰蓝)
FRAME_BG = "#FFFFFF"           # 框架背景色(白色)
TEXT_COLOR = "#2D3047"         # 文本颜色(深灰蓝)
BUTTON_HOVER = "#1E6A8A"       # 按钮悬停色

# 字体配置
FONT_MAIN = ("Microsoft YaHei", 10)
FONT_TITLE = ("Microsoft YaHei", 12, "bold")
FONT_MONO = ("Consolas", 10)

# ===================== 窗函数映射关系 =====================
# 中文显示名 -> 英文标识
WINDOW_CN_MAP = {
    "矩形窗": "Rectangular",
    "汉宁窗": "Hann",
    "汉明窗": "Hamming",
    "布莱克曼窗": "Blackman",
    "布莱克曼-哈里斯窗": "Blackman-Harris",
    "凯泽窗": "Kaiser",
    "巴特利特窗": "Bartlett",
    "图基窗": "Tukey"
}

# 英文标识 -> C语言数组名
WINDOW_NAME_MAP = {
    "Rectangular": "rectangular_win",
    "Hann": "hanning_win",
    "Hamming": "hamming_win",
    "Blackman": "blackman_win",
    "Blackman-Harris": "blackman_harris_win",
    "Kaiser": "kaiser_win",
    "Bartlett": "bartlett_win",
    "Tukey": "tukey_win"
}

# 生成点数选项：2的幂次，2^1 ~ 2^12 (2~4096)
POINTS_OPTIONS = [str(2**i) for i in range(1, 13)]

# ===================== 窗函数核心逻辑 =====================
def rectangular_window(N):
    """生成矩形窗（Rectangular Window）"""
    return np.ones(N)

def hann_window(N):
    """生成汉宁窗（Hann Window）"""
    if N == 1:
        return np.array([1.0])
    n = np.arange(N)
    return 0.5 * (1 - np.cos(2 * np.pi * n / (N - 1)))

def hamming_window(N):
    """生成汉明窗（Hamming Window）"""
    if N == 1:
        return np.array([1.0])
    n = np.arange(N)
    return 0.54 - 0.46 * np.cos(2 * np.pi * n / (N - 1))

def blackman_window(N):
    """生成布莱克曼窗（Blackman Window）"""
    if N == 1:
        return np.array([1.0])
    n = np.arange(N)
    return 0.42 - 0.5 * np.cos(2 * np.pi * n / (N - 1)) + 0.08 * np.cos(4 * np.pi * n / (N - 1))

def blackman_harris_window(N):
    """生成布莱克曼-哈里斯窗（Blackman-Harris Window）"""
    if N == 1:
        return np.array([1.0])
    n = np.arange(N)
    a0 = 0.35875
    a1 = 0.48829
    a2 = 0.14128
    a3 = 0.01168
    return (a0 - a1 * np.cos(2 * np.pi * n / (N - 1)) + 
            a2 * np.cos(4 * np.pi * n / (N - 1)) - 
            a3 * np.cos(6 * np.pi * n / (N - 1)))

def kaiser_window(N, beta=6.0):
    """生成凯泽窗（Kaiser Window）"""
    if N == 1:
        return np.array([1.0])
    n = np.arange(N)
    alpha = (N - 1) / 2.0
    return np.i0(beta * np.sqrt(1 - ((n - alpha) / alpha) ** 2)) / np.i0(beta)

def bartlett_window(N):
    """生成巴特利特窗（三角窗，Bartlett Window）"""
    if N == 1:
        return np.array([1.0])
    n = np.arange(N)
    return 1 - np.abs((n - (N - 1) / 2) / ((N - 1) / 2))

def tukey_window(N, alpha=0.5):
    """生成图基窗（Tukey Window），alpha为过渡区比例(0-1)"""
    if N == 1:
        return np.array([1.0])
    n = np.arange(N)
    tukey = np.ones(N)
    # 计算过渡区边界
    cutoff = int(np.floor(alpha * (N - 1) / 2))
    
    # 左过渡区
    if cutoff > 0:
        tukey[:cutoff] = 0.5 * (1 + np.cos(np.pi * (2 * n[:cutoff] / (alpha * (N - 1)) - 1)))
        # 右过渡区
        tukey[-cutoff:] = 0.5 * (1 + np.cos(np.pi * (2 * n[-cutoff:] / (alpha * (N - 1)) - 2 / alpha + 1)))
    
    return tukey

def convert_window(window, dtype):
    """将窗函数值转换为指定数据类型"""
    if dtype == 'float':
        return window

    # 确定数据类型的范围
    dtype_info = {
        'i16': (-32768, 32767),
        'u16': (0, 65535),
        'i32': (-2147483648, 2147483647),
        'u32': (0, 4294967295)
    }
   
    min_val, max_val = dtype_info[dtype]

    # 归一化并转换
    if 'u' in dtype:  # 无符号类型
        scaled = window * max_val
    else:  # 有符号类型
        scaled = (window * 2 - 1) * abs(min_val)

    # 四舍五入并转换为指定类型
    rounded = np.round(scaled)
    clipped = np.clip(rounded, min_val, max_val)

    # 转换数据类型
    numpy_dtype = {
        'i16': np.int16,
        'u16': np.uint16,
        'i32': np.int32,
        'u32': np.uint32
    }[dtype]

    return clipped.astype(numpy_dtype)

def get_c_dtype(py_dtype):
    """将Python数据类型字符串转换为C语言数据类型"""
    dtype_mapping = {
        'i16': 'int16_t',
        'u16': 'uint16_t',
        'i32': 'int32_t',
        'u32': 'uint32_t',
        'float': 'float'
    }
    return dtype_mapping.get(py_dtype, 'uint16_t')

def get_window_name(window_cn_name):
    """根据中文显示名获取C语言数组名称"""
    en_name = WINDOW_CN_MAP[window_cn_name]
    return WINDOW_NAME_MAP.get(en_name, 'window')

def generate_selected_window(window_cn_name, N):
    """根据中文选择名生成对应的窗函数"""
    en_name = WINDOW_CN_MAP[window_cn_name]

    if en_name == 'Rectangular':
        return rectangular_window(N)
    elif en_name == 'Hann':
        return hann_window(N)
    elif en_name == 'Hamming':
        return hamming_window(N)
    elif en_name == 'Blackman':
        return blackman_window(N)
    elif en_name == 'Blackman-Harris':
        return blackman_harris_window(N)
    elif en_name == 'Kaiser':
        return kaiser_window(N)
    elif en_name == 'Bartlett':
        return bartlett_window(N)
    elif en_name == 'Tukey':
        return tukey_window(N)
    else:
        return hann_window(N)

# ===================== GUI操作函数 =====================
def generate_window():
    try:
        # 获取用户输入(中文名称)
        window_cn_name = window_var.get()
        dtype = dtype_var.get()
        points = int(points_var.get())  # 直接转换为整数

        # 生成窗函数
        window = generate_selected_window(window_cn_name, points)

        # 转换数据类型
        converted = convert_window(window, dtype)

        # 清空结果框
        result_text.delete(1.0, tk.END)

        # 格式化输出
        result_text.insert(tk.END, f"// {points}点{window_cn_name} - {dtype}类型\n", "comment")
        result_text.insert(tk.END, "// 数值范围：整数类型为对应类型的取值范围，float为0.0~1.0\n\n", "comment")

        for i, val in enumerate(converted):
            if dtype == 'float':
                # 浮点数保留6位小数
                line = f"{val:.6f},"
            else:
                # 整数显示十进制
                line = f"{int(val)},"

            result_text.insert(tk.END, line + "\n", "value")

        # 显示统计信息
        stats = f"\n// 统计信息：最小值={np.min(window):.6f}, 最大值={np.max(window):.6f}, 均值={np.mean(window):.6f}"
        result_text.insert(tk.END, stats, "comment")

        # 保存生成的数据到全局变量，供保存文件使用
        global generated_data, current_window_cn, current_dtype, current_points
        generated_data = converted
        current_window_cn = window_cn_name
        current_dtype = dtype
        current_points = points
    except ValueError as e:
        messagebox.showerror("输入错误", str(e))
    except Exception as e:
        messagebox.showerror("错误", f"生成失败：{str(e)}")

def copy_to_clipboard():
    root.clipboard_clear()
    root.clipboard_append(result_text.get(1.0, tk.END))
    messagebox.showinfo("成功", "结果已复制到剪贴板！", parent=root)

def save_to_c_file():
    try:
        # 检查是否已生成数据
        if 'generated_data' not in globals() or generated_data is None:
            messagebox.showwarning("警告", "请先生成窗函数数据！", parent=root)
            return

        # 获取C语言类型和数组名称
        c_dtype = get_c_dtype(current_dtype)
        window_array_name = get_window_name(current_window_cn)

        # 构建文件名
        default_filename = f"{window_array_name}_{current_points}pts.c"
        file_path = filedialog.asksaveasfilename(
            defaultextension=".c",
            filetypes=[("C文件", "*.c"), ("所有文件", "*.*")],
            initialfile=default_filename,
            title="保存C文件",
            parent=root
        )

        if not file_path:  # 用户取消保存
            return

        # 获取当前时间
        current_time = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")

        # 构建C文件内容
        c_content = f"// {current_points}点{current_window_cn}窗函数定义\n"
        c_content += f"// 数据类型：{c_dtype}\n"
        c_content += f"// 生成时间：{current_time}\n\n"
        c_content += f"#include <stdint.h>\n\n"
        c_content += f"static {c_dtype} {window_array_name}[] = {{\n"

        # 格式化数组元素(每行8个元素，便于阅读)
        line_count = 0
        for i, val in enumerate(generated_data):
            if current_dtype == 'float':
                c_content += f"    {val:.6f},"
            else:
                # C文件中显示十进制整数
                c_content += f"    {int(val)},"

            line_count += 1
            if line_count % 8 == 0 and i != len(generated_data) - 1:
                c_content += "\n"
            elif i != len(generated_data) - 1:
                c_content += " "

        # 补充换行(如果最后一行未满8个元素)
        if line_count % 8 != 0:
            c_content += "\n"
        c_content += f"}};\n\n"

        # 写入文件
        with open(file_path, 'w', encoding='utf-8') as f:
            f.write(c_content)
        messagebox.showinfo("成功", f"C文件已保存到：\n{file_path}", parent=root)
    except Exception as e:
        messagebox.showerror("保存失败", f"文件保存出错：{str(e)}", parent=root)

# ===================== 自定义控件 =====================
class HoverButton(ttk.Button):
    """带悬停效果的按钮"""
    def __init__(self, master=None, **kwargs):
        ttk.Button.__init__(self, master, **kwargs)
        self.default_bg = self.cget('style')
        self.bind("<Enter>", self.on_enter)
        self.bind("<Leave>", self.on_leave)

    def on_enter(self, e):
        self.config(style='Accent.TButton')

    def on_leave(self, e):
        self.config(style='TButton')

# ===================== 主窗口创建 =====================
if __name__ == "__main__":
    # 创建主窗口
    root = tk.Tk()
    # 添加图标设置
    try:
        # 方法1：直接尝试当前目录
        root.iconbitmap("infohand.ico")
    except:
        try:
            # 方法2：尝试使用完整路径
            import os
            script_dir = os.path.dirname(os.path.abspath(__file__))
            icon_path = os.path.join(script_dir, "infohand.ico")
            root.iconbitmap(icon_path)
        except Exception as e:
            pass
    root.title("窗函数生成工具 v2.4")
    root.geometry("900x750")
    root.resizable(True, True)
    root.configure(bg=BG_COLOR)

    # ===================== 样式配置 =====================
    style = ttk.Style(root)
    style.theme_use('clam')  # 使用clam主题，支持更多样式定制

    # 配置全局样式
    style.configure('.', 
                   font=FONT_MAIN,
                   background=BG_COLOR,
                   foreground=TEXT_COLOR)

    # 配置框架样式
    style.configure('Card.TFrame',
                   background=FRAME_BG,
                   relief=tk.RAISED)

    # 配置标签框架样式
    style.configure('Title.TLabelframe',
                   font=FONT_TITLE,
                   background=BG_COLOR,
                   foreground=PRIMARY_COLOR)

    style.configure('Title.TLabelframe.Label',
                   font=FONT_TITLE,
                   background=FRAME_BG,
                   foreground=PRIMARY_COLOR)

    # 配置按钮样式
    style.configure('TButton',
                   font=FONT_MAIN,
                   padding=8,
                   background=PRIMARY_COLOR,
                   foreground=FRAME_BG)

    style.configure('Accent.TButton',
                   font=FONT_MAIN,
                   padding=8,
                   background=BUTTON_HOVER,
                   foreground=FRAME_BG)

    # 配置输入框样式
    style.configure('TEntry',
                   font=FONT_MAIN,
                   padding=6,
                   relief=tk.FLAT)

    # 配置下拉框样式
    style.configure('TCombobox',
                   font=FONT_MAIN,
                   padding=6)

    # ===================== 界面布局 =====================
    # 标题栏
    title_frame = ttk.Frame(root, style='Card.TFrame')
    title_frame.pack(fill=tk.X, padx=20, pady=(20, 10))

    # 控制面板
    control_frame = ttk.LabelFrame(root, text="参数设置", style='Title.TLabelframe')
    control_frame.pack(fill=tk.X, padx=20, pady=10)

    # 内部卡片框架
    inner_control = ttk.Frame(control_frame, style='Card.TFrame')
    inner_control.pack(fill=tk.X, padx=15, pady=15)

    # 第一行：窗函数类型 + 数据类型 + 生成点数（均匀分布）
    top_row = ttk.Frame(inner_control, style='Card.TFrame')
    top_row.pack(fill=tk.X, pady=(0, 20))

    # 配置列权重，实现均匀分布
    for col in range(6):
        top_row.columnconfigure(col, weight=1, uniform="equal")

    # 1. 窗函数类型选择（中文显示）
    window_label = ttk.Label(top_row, text="窗函数类型：", font=FONT_MAIN)
    window_label.grid(row=0, column=0, padx=(0, 5), pady=5, sticky=tk.W)

    window_var = tk.StringVar(value="汉宁窗")
    window_combo = ttk.Combobox(top_row, 
                               textvariable=window_var, 
                               values=list(WINDOW_CN_MAP.keys()),  # 中文选项列表
                               state='readonly',
                               width=18)
    window_combo.grid(row=0, column=1, padx=(0, 15), pady=5, sticky=tk.EW)

    # 2. 数据类型选择
    dtype_label = ttk.Label(top_row, text="数据类型：", font=FONT_MAIN)
    dtype_label.grid(row=0, column=2, padx=(0, 5), pady=5, sticky=tk.W)
    
    dtype_var = tk.StringVar(value="u16")
    dtype_combo = ttk.Combobox(top_row, 
                              textvariable=dtype_var, 
                              values=['i16', 'u16', 'i32', 'u32', 'float'],
                              state='readonly',
                              width=18)
    dtype_combo.grid(row=0, column=3, padx=(0, 15), pady=5, sticky=tk.EW)

    # 3. 生成点数选择（2的幂次下拉框）
    points_label = ttk.Label(top_row, text="生成点数：", font=FONT_MAIN)
    points_label.grid(row=0, column=4, padx=(0, 5), pady=5, sticky=tk.W)
    
    points_var = tk.StringVar(value="128")  # 默认128 = 2^7
    points_combo = ttk.Combobox(top_row, 
                               textvariable=points_var, 
                               values=POINTS_OPTIONS,
                               state='readonly',
                               width=18)
    points_combo.grid(row=0, column=5, padx=(0, 0), pady=5, sticky=tk.EW)

    # 第二行：功能按钮（均匀分布）
    btn_row = ttk.Frame(inner_control, style='Card.TFrame')
    btn_row.pack(fill=tk.X, pady=(0, 10))

    # 配置按钮行的列权重
    for col in range(3):
        btn_row.columnconfigure(col, weight=1, uniform="btn")

    # 功能按钮
    generate_btn = HoverButton(btn_row, text="生成窗函数", command=generate_window)
    generate_btn.grid(row=0, column=0, padx=5, pady=5, sticky=tk.EW)

    copy_btn = HoverButton(btn_row, text="复制结果", command=copy_to_clipboard)
    copy_btn.grid(row=0, column=1, padx=5, pady=5, sticky=tk.EW)

    save_btn = HoverButton(btn_row, text="保存为C文件", command=save_to_c_file)
    save_btn.grid(row=0, column=2, padx=5, pady=5, sticky=tk.EW)

    # 结果显示区域
    result_frame = ttk.LabelFrame(root, text="生成结果", style='Title.TLabelframe')
    result_frame.pack(fill=tk.BOTH, expand=True, padx=20, pady=10)

    # 内部滚动文本框
    result_text = scrolledtext.ScrolledText(result_frame, 
                                          font=FONT_MONO,
                                          bg=FRAME_BG,
                                          fg=TEXT_COLOR,
                                          relief=tk.FLAT,
                                          wrap=tk.NONE)
    result_text.pack(fill=tk.BOTH, expand=True, padx=15, pady=15)

    # 设置文本样式
    result_text.tag_configure("comment", foreground="#6C757D")  # 注释灰色
    result_text.tag_configure("value", foreground=SECONDARY_COLOR)  # 值用辅助色

    # 初始化全局变量
    generated_data = None
    current_window_cn = "汉宁窗"
    current_dtype = "u16"
    current_points = 128

    # 初始化生成
    generate_window()

    # 运行主循环
    root.mainloop()
