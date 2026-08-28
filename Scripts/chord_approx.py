# /// script
# dependencies = [
#   "numpy",
#   "scipy"
# ]
# ///

import numpy as np
import scipy.io.wavfile as wav

# ==========================================
# 1. 基础音频参数设置
# ==========================================
sr = 44100  # 采样率 (Hz)
f_C = 261.63  # 基准音 C4 频率 (Hz)

# 琶音时间设计：每个音间隔 0.4 秒步入，总长 3.0 秒
t_total = 3.0
t = np.linspace(0, t_total, int(sr * t_total), endpoint=False)

# 构建每个音符的时间遮罩 (按下前为0，按下后开始计算时间)
t_C = t
t_E = np.maximum(0, t - 0.4)
mask_E = (t >= 0.4).astype(float)
t_G = np.maximum(0, t - 0.8)
mask_G = (t >= 0.8).astype(float)

# 模拟按键时差带来的随机初相位 (弧度)
phi_1 = 0.75  # E4 的初相位
phi_2 = 1.32  # G4 的初相位

# 钢琴式衰减系数：基频衰减慢，高阶泛音衰减快
alpha_k1 = 0.4  # 基频衰减系数
alpha_k2 = 0.8  # 2倍泛音衰减系数
alpha_k3 = 1.5  # 3倍泛音衰减系数


# ==========================================
# 2. 真实情况：精确十二平均律 (12-EDO) 信号合成
# ==========================================
def gen_real_chord():
    # 12-EDO 精确频率关系
    f_E_real = f_C * (2 ** (4 / 12))  # 约 259.63 * 1.2599
    f_G_real = f_C * (2 ** (7 / 12))  # 约 259.63 * 1.4983

    # C4 分量 (包含3项泛音与指数衰减)
    c4 = (
        np.exp(-alpha_k1 * t_C) * np.cos(2 * np.pi * 1 * f_C * t_C)
        + 0.5 * np.exp(-alpha_k2 * t_C) * np.cos(2 * np.pi * 2 * f_C * t_C)
        + 0.33 * np.exp(-alpha_k3 * t_C) * np.cos(2 * np.pi * 3 * f_C * t_C)
    )

    # E4 分量
    e4 = mask_E * (
        np.exp(-alpha_k1 * t_E) * np.cos(2 * np.pi * 1 * f_E_real * t_E + phi_1)
        + 0.5 * np.exp(-alpha_k2 * t_E) * np.cos(2 * np.pi * 2 * f_E_real * t_E + 2 * phi_1)
        + 0.33 * np.exp(-alpha_k3 * t_E) * np.cos(2 * np.pi * 3 * f_E_real * t_E + 3 * phi_1)
    )

    # G4 分量
    g4 = mask_G * (
        np.exp(-alpha_k1 * t_G) * np.cos(2 * np.pi * 1 * f_G_real * t_G + phi_2)
        + 0.5 * np.exp(-alpha_k2 * t_G) * np.cos(2 * np.pi * 2 * f_G_real * t_G + 2 * phi_2)
        + 0.33 * np.exp(-alpha_k3 * t_G) * np.cos(2 * np.pi * 3 * f_G_real * t_G + 3 * phi_2)
    )

    return c4 + e4 + g4


# ==========================================
# 3. 估计情况：极简纯分数化 (Pure Fraction Approximation) 信号合成
# ==========================================
def gen_neat_chord():
    # 纯分数化后的频率关系 (大三度 5/4, 纯五度 3/2)
    f_E_neat = f_C * (5 / 4)
    f_G_neat = f_C * (3 / 2)

    # 使用我们化简合并后的整齐通式进行合成
    # C4 项
    c4 = (
        np.exp(-alpha_k1 * t_C) * np.cos(2 * np.pi * 1 * f_C * t_C)
        + 0.5 * np.exp(-alpha_k2 * t_C) * np.cos(2 * np.pi * 2 * f_C * t_C)
    )

    # E4 项
    e4 = mask_E * (
        np.exp(-alpha_k1 * t_E) * np.cos(2 * np.pi * f_E_neat * t_E + phi_1)
        + 0.5 * np.exp(-alpha_k2 * t_E) * np.cos(2 * np.pi * 2 * f_E_neat * t_E + 2 * phi_1)
        + 0.33 * np.exp(-alpha_k3 * t_E) * np.cos(2 * np.pi * 3 * f_E_neat * t_E + 3 * phi_1)
    )

    # G4 项
    g4 = mask_G * (
        np.exp(-alpha_k1 * t_G) * np.cos(2 * np.pi * f_G_neat * t_G + phi_2)
        + 0.33 * np.exp(-alpha_k3 * t_G) * np.cos(2 * np.pi * 3 * f_G_neat * t_G + 3 * phi_2)
    )

    # 核心合并项：3f 位置的对撞 (C4的第3泛音与G4的第2泛音完美合流)
    # 我们这里直接将两项代数相加，让其在时域自动根据初相位耦合
    c4_k3 = 0.33 * np.exp(-alpha_k3 * t_C) * np.cos(2 * np.pi * 3 * f_C * t_C)
    g4_k2 = mask_G * (0.5 * np.exp(-alpha_k2 * t_G) * np.cos(2 * np.pi * 2 * f_G_neat * t_G + 2 * phi_2))
    merged_k3 = c4_k3 + g4_k2

    return c4 + e4 + g4 + merged_k3


# ==========================================
# 4. 音频导出与归一化
# ==========================================
audio_real = gen_real_chord()
audio_neat = gen_neat_chord()

# 归一化防止爆音
audio_real /= np.max(np.abs(audio_real))
audio_neat /= np.max(np.abs(audio_neat))

# 导出为 WAV 文件
wav.write("chord_real_12EDO.wav", sr, (audio_real * 32767).astype(np.int16))
wav.write("chord_neat_fraction.wav", sr, (audio_neat * 32767).astype(np.int16))

print("音频生成成功！已生成以下两个文件：")
print("1. chord_real_12EDO.wav (真实平均律情况)")
print("2. chord_neat_fraction.wav (纯分数合并估计情况)")
