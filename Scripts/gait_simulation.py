# /// script
# requires-python = ">=3.14"
# dependencies = [
#     "matplotlib>=3.10.9",
#     "numpy>=2.4.6",
# ]
# ///

import numpy as np
import matplotlib.pyplot as plt
import matplotlib.animation as animation

# ==========================================
# 1. 参数配置与物理常量
# ==========================================
g = 9.81         # 重力加速度 (m/s^2)
H_nominal = 1.0  # 质心标称高度 (m)
m = 70.0         # 人体重量 (kg)

# 仿真时间设置
dt = 0.01        # 时间步长 (s)
T_total = 12.0   # 总仿真时间 (s)
time_steps = int(T_total / dt)

# 运动阶段划分 (秒)
T_START = 1.0    # 1秒时开始起步
T_CRUISE = 5.0   # 5秒时达到完全稳定匀速阶段
T_STOP = 9.0     # 9秒时开始减速停止

# 目标速度配置
V_TARGET = 1.34  # 正常成年人步行速度约为 1.34 m/s (约 4.8 km/h)

# ==========================================
# 2. 状态机控制与轨迹生成
# ==========================================
# 初始化数据阵列
t_array = np.linspace(0, T_total, time_steps)
x_pos = np.zeros(time_steps)
y_pos = np.zeros(time_steps)
x_vel = np.zeros(time_steps)
y_vel = np.zeros(time_steps)

# 初始状态：静止立正
x_pos[0] = 0.0
y_pos[0] = H_nominal
x_vel[0] = 0.0
y_vel[0] = 0.0

# 支撑脚（Foot Placement）位置初始化
foot_x = 0.0
is_stance = True
step_count = 0
phase_time = 0.0

# 预设每步的周期 (单步支撑期约 0.5 秒)
T_step_nominal = 0.5 

for i in range(1, time_steps):
    t = t_array[i-1]
    
    # 确定当前阶段的目标宏观速度
    if t < T_START:
        v_ref = 0.0
    elif T_START <= t < T_CRUISE:
        # 起步阶段：最小加加速度/线性过渡到目标速度
        v_ref = V_TARGET * ((t - T_START) / (T_CRUISE - T_START))
    elif T_CRUISE <= t < T_STOP:
        # 稳定匀速阶段
        v_ref = V_TARGET
    else:
        # 减速停止阶段
        v_ref = V_TARGET * (1.0 - (t - T_STOP) / (T_total - T_STOP))
        if v_ref < 0: v_ref = 0.0

    # 获取当前状态
    x = x_pos[i-1]
    y = y_pos[i-1]
    vx = x_vel[i-1]
    vy = y_vel[i-1]

    # --- 离散步长状态机逻辑 ---
    phase_time += dt
    # 当单步时间到了，或者跨越了支撑脚，进行换腿（落脚点更新）
    if phase_time >= T_step_nominal and v_ref > 0.05:
        phase_time = 0.0
        step_count += 1
        
        # 核心控制策略（预测控制）：根据目标速度决定落脚点
        # 经典倒立摆中，落脚点超前量决定了减速，落脚点滞后决定了加速
        # 预测落脚点公式：修正量 = 速度误差反馈 + 惯性前瞻
        v_error = vx - v_ref
        Kp_foot = 0.15 # 类似于变增益反馈
        
        # 计算下一脚应该踩在质心前方多少距离
        lead_distance = (vx * T_step_nominal / 2) + Kp_foot * v_error
        foot_x = x + lead_distance

    # 如果完全停止，脚收回质心正下方
    if v_ref <= 0.05 and vx <= 0.05:
        foot_x = x
        phase_time = 0.0

    # --- 物理动力学计算（非线性倒立摆） ---
    if v_ref < 0.05 and vx < 0.05:
        # 静止状态，无动力学扰动
        ax = 0.0
        ay = 0.0
        y_target = H_nominal
    else:
        # 步行状态：计算质心相对支撑脚的相对位置
        dx = x - foot_x
        # 倒立摆的水平加速度：ax = (g / H) * dx
        # 当 dx > 0 (质心越过脚)，ax为正，向前加速；当 dx < 0 (脚在身前)，ax为负，产生制动
        ax = (g / H_nominal) * dx 
        
        # 为了维持能量，在离白期（phase_time接近结束时）注入肌肉推力
        if phase_time > T_step_nominal * 0.8:
            ax += (v_ref - vx) * 0.8 # 肌肉脉冲式补偿
            
        # 垂直方向：倒立摆几何弧线导致的非线性几何波动（倒置几何+弹簧阻尼）
        y_target = H_nominal - 0.04 * np.cos(2 * np.pi * phase_time / T_step_nominal)
        ay = 15.0 * (y_target - y) - 3.0 * vy # 弹簧PD维持高度波动

    # 数值积分更新状态（欧拉方法）
    x_vel[i] = vx + ax * dt
    y_vel[i] = vy + ay * dt
    
    # 强行切断反向速度（防止停止时后退）
    if v_ref == 0.0 and x_vel[i] < 0: 
        x_vel[i] = 0.0
        y_vel[i] = 0.0
        
    x_pos[i] = x + x_vel[i] * dt
    y_pos[i] = y + y_vel[i] * dt

# ==========================================
# 3. 动画与可视化渲染
# ==========================================
fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(10, 8), gridspec_kw={'height_ratios': [1, 1]})
fig.suptitle('Human Gait Simulation: From Start to Steady Cruise to Stop', fontsize=14, fontweight='bold')

# 上图：空间几何动画（物理模型）
ax1.set_xlim(-1, 13)
ax1.set_ylim(-0.2, 1.4)
ax1.set_ylabel('Height (m)', fontsize=10)
ax1.grid(True, linestyle=':', alpha=0.6)
ax1.axhline(0, color='black', lw=2) # 地面

# 实例化动画元素
line_leg, = ax1.plot([], [], 'o-', lw=3, color='#2c3e50', label='Leg (Inverted Pendulum)')
point_com, = ax1.plot([], [], 'o', ms=12, color='#e74c3c', label='Center of Mass (COM)')
traj_com, = ax1.plot([], [], '--', color='#e74c3c', alpha=0.4)
stage_text = ax1.text(0.5, 1.2, '', transform=ax1.transAxes, fontsize=12, fontweight='bold', color='#16a085')
ax1.legend(loc='upper right')

# 下图：速度与加速度实时曲线
ax2.set_xlim(0, T_total)
ax2.set_ylim(-0.2, V_TARGET + 0.5)
ax2.set_xlabel('Time (s)', fontsize=10)
ax2.set_ylabel('Velocity (m/s)', fontsize=10)
ax2.grid(True, linestyle=':', alpha=0.6)

curve_v_ref, = ax2.plot(t_array, [0]*time_steps, 'g--', lw=1.5, label='Target Velocity Profile')
curve_v_real, = ax2.plot([], [], color='#2980b9', lw=2, label='Actual COM Velocity')
time_bar = ax2.axvline(0, color='red', alpha=0.7)
ax2.legend(loc='upper left')

# 动态计算曲线背景的 v_ref 阵列用于静态显示
v_ref_static = []
for t in t_array:
    if t < T_START: v_ref_static.append(0.0)
    elif T_START <= t < T_CRUISE: v_ref_static.append(V_TARGET * ((t - T_START) / (T_CRUISE - T_START)))
    elif T_CRUISE <= t < T_STOP: v_ref_static.append(V_TARGET)
    else:
        v = V_TARGET * (1.0 - (t - T_STOP) / (T_total - T_STOP))
        v_ref_static.append(max(0.0, v))
curve_v_ref.set_ydata(v_ref_static)

# 动画初始化函数
def init():
    line_leg.set_data([], [])
    point_com.set_data([], [])
    traj_com.set_data([], [])
    curve_v_real.set_data([], [])
    stage_text.set_text('')
    return line_leg, point_com, traj_com, curve_v_real, stage_text, time_bar

# 动画逐帧更新函数 (抽样抽取以提高流畅度)
skip_frames = 4
def animate(frame_idx):
    idx = frame_idx * skip_frames
    if idx >= time_steps:
        idx = time_steps - 1
        
    t = t_array[idx]
    
    # 判断当前文字状态
    if t < T_START:
        status = "Phase 1: Standing Still (Static Balance)"
    elif T_START <= t < T_CRUISE:
        status = "Phase 2: Starting & Accelerating (Step-by-step Energy Injection)"
    elif T_CRUISE <= t < T_STOP:
        status = "Phase 3: Steady State Cruise (Nonlinear Limit Cycle Oscillation)"
    else:
        status = "Phase 4: Decelerating to Stop (Energy Absorption & Braking)"
        
    stage_text.set_text(status)
    
    # 更新上图：物理模型
    # 找到当前时刻对应的最近一次落脚点位置
    # 为了动画好看，简易推算当前脚的位置
    current_x = x_pos[idx]
    current_y = y_pos[idx]
    
    # 动态计算当前帧处于哪个支撑脚
    current_foot_x = foot_x
    # 动画回溯逻辑，寻找当前真正的支撑脚
    # 在本仿真中简化处理：用一条线连接质心与当前脚
    # 限制脚在地面上 (y=0)
    line_leg.set_data([current_foot_x, current_x], [0, current_y])
    point_com.set_data([current_x], [current_y])
    traj_com.set_data(x_pos[:idx], y_pos[:idx])
    
    # 追踪视窗移动，形成“往前走”的感觉
    if current_x > 5.0:
        ax1.set_xlim(current_x - 6, current_x + 7)
    else:
        ax1.set_xlim(-1, 13)
        
    # 更新下图：速度曲线
    curve_v_real.set_data(t_array[:idx], x_vel[:idx])
    time_bar.set_xdata([t])
    
    return line_leg, point_com, traj_com, curve_v_real, stage_text, time_bar

# 创建动画
ani = animation.FuncAnimation(
    fig, animate, init_func=init, 
    frames=time_steps // skip_frames, 
    interval=dt * skip_frames * 1000, blit=False, repeat=False
)

plt.tight_layout()
plt.show()
