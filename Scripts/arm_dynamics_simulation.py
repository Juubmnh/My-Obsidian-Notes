# /// script
# requires-python = ">=3.14"
# dependencies = [
#     "matplotlib>=3.10.9",
#     "numpy>=2.4.6",
#     "scipy>=1.17.1",
# ]
# ///

import numpy as np
import matplotlib.pyplot as plt
import matplotlib.animation as animation
from scipy.integrate import solve_ivp

# ==========================================
# 1. 物理与生物力学参数配置
# ==========================================
# 骨骼物理参数
L1, L2 = 0.35, 0.30  # 上臂和前臂长度 (m)
m1, m2 = 2.0, 1.5    # 上臂和前臂质量 (kg)
g = 9.81             # 重力加速度

# 肌肉与关节囊的被动生物力学特性 (Passive Elements)
K_passive = 5.0      # 关节被动韧带弹簧刚度 (Nm/rad)
D_passive = 0.8      # 关节被动滑液阻尼系数 (Nms/rad)
theta2_rest = 0.3    # 肘关节完全放松时的自然微屈角度 (弧度，约17度)

# ==========================================
# 2. 拉格朗日动力学方程核心求解器
# ==========================================
def arm_equations(t, state):
    """
    state = [theta1, theta2, dtheta1, dtheta2]
    theta1: 肩关节角度 (相对向下垂直方向)
    theta2: 肘关节角度 (相对上臂的相对角度 —— 即IK关节参考系)
    """
    theta1, theta2, d1, d2 = state

    # 1. 外部驱动：假设肩膀在有意识地做周期性摆动 (比如走路时驱使上臂)
    # 我们强行给 theta1 施加一个正弦控制轨迹，释放 theta2 让其完全被动摆动
    if t < 1.0:
        # 前1秒静止挂空
        theta1_target = 0.2
        d1_target = 0.0
        d1_dot = 0.0
    elif 1.0 <= t < 5.0:
        # 1-5秒：肩膀主动甩动起来
        theta1_target = 0.4 * np.sin(2 * np.pi * 1.5 * (t - 1.0))
        d1_target = 0.4 * 2 * np.pi * 1.5 * np.cos(2 * np.pi * 1.5 * (t - 1.0))
        d1_dot = -0.4 * (2 * np.pi * 1.5)**2 * np.sin(2 * np.pi * 1.5 * (t - 1.0))
    else:
        # 5秒后：肩膀突然定住，看前臂如何由于惯性继续抽动和衰减
        theta1_target = 0.0
        d1_target = 0.0
        d1_dot = 0.0

    # 强行耦合肩关节的主动运动（FK控制）
    theta1 = theta1_target
    d1 = d1_target

    # 2. 针对【被动肘关节 theta2】计算多连杆动力学矩阵项
    # 计算转动惯量项
    I2 = (1/3) * m2 * L2**2
    
    # 质量矩阵中关于肘关节的耦合项
    M21 = I2 + 0.5 * m2 * L1 * L2 * np.cos(theta2)
    M22 = I2

    # 科里奥利力与离心力项 (Coriolis & Centrifugal forces)
    # 关键点：上臂速度 d1 的平方会产生离心力项扯动前臂！
    C2 = 0.5 * m2 * L1 * L2 * (d1**2) * np.sin(theta2)

    # 重力项 (Gravity)
    G2 = 0.5 * m2 * g * L2 * np.sin(theta1 + theta2)

    # 生理被动弹性力矩与阻尼力矩
    # 模拟真实手臂并非无摩擦死物，而是有张力的肉体
    tau_passive = -K_passive * (theta2 - theta2_rest) - D_passive * d2

    # 3. 求解前臂在当前时刻的角加速度 (dtheta2_dot)
    # 动力学方程： M21*d1_dot + M22*d2_dot + C2 + G2 = tau_passive
    d2_dot = (tau_passive - C2 - G2 - M21 * d1_dot) / M22

    return [d1, d2, d1_dot, d2_dot]

# ==========================================
# 3. 执行仿真积分
# ==========================================
t_span = (0, 8.0)
t_eval = np.linspace(0, 8.0, 800)
# 初始状态：手臂自然下垂，由于重力略微伸直
initial_state = [0.2, 0.1, 0.0, 0.0]

sol = solve_ivp(arm_equations, t_span, initial_state, t_eval=t_eval, method='RK45')

# 提取解
t_arr = sol.t
theta1_res = [arm_equations(t, y)[0] for t, y in zip(sol.t, sol.y.T)] # 重构被强控的theta1
theta2_res = sol.y[1] # 完全放松的肘关节IK相对角度
dtheta2_res = sol.y[3]

# 计算直角坐标系用于动画显示
x1 = L1 * np.sin(theta1_res)
y1 = -L1 * np.cos(theta1_res)
x2 = x1 + L2 * np.sin(np.array(theta1_res) + theta2_res)
y2 = y1 - L2 * np.cos(np.array(theta1_res) + theta2_res)

# ==========================================
# 4. 动画与可视化渲染
# ==========================================
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12, 5))

# 左图：手臂物理形态空间
ax1.set_xlim(-0.8, 0.8)
ax1.set_ylim(-0.8, 0.2)
ax1.set_aspect('equal')
ax1.grid(True, linestyle=':', alpha=0.5)
ax1.set_title("Relaxed Arm Passive Whiplash Motion", fontsize=11, fontweight='bold')
ax1.axhline(0, color='black', lw=1)

line_arm, = ax1.plot([], [], 'o-', lw=4, color='#34495e', label='Arm Segments')
point_joint, = ax1.plot([], [], 'o', ms=8, color='#e67e22')
traj_tip, = ax1.plot([], [], '--', color='#95a5a6', alpha=0.6, label='Hand Trajectory')
time_text = ax1.text(-0.7, 0.1, '', fontsize=10, fontfamily='monospace')
ax1.legend(loc='lower left')

# 右图：肘关节内部参考系的数据监测
ax2.set_xlim(0, 8.0)
ax2.set_ylim(np.min(theta2_res)-0.2, np.max(theta2_res)+0.2)
ax2.grid(True, linestyle=':', alpha=0.5)
ax2.set_title("Elbow Joint Angle (In Joint Local Frame)", fontsize=11, fontweight='bold')
ax2.set_xlabel("Time (s)")
ax2.set_ylabel("Relative Angle (rad)")

curve_theta2, = ax2.plot(t_arr, theta2_res, color='#2980b9', lw=2, label='Local Elbow Angle (IK Frame)')
ax2.axhline(theta2_rest, color='r', linestyle='--', alpha=0.6, label='Biological Rest Angle')
v_line = ax2.axvline(0, color='red', alpha=0.5)
ax2.legend(loc='upper right')

def init():
    line_arm.set_data([], [])
    point_joint.set_data([], [])
    traj_tip.set_data([], [])
    time_text.set_text('')
    v_line.set_xdata([0])
    return line_arm, point_joint, traj_tip, time_text, v_line

def animate(i):
    # 更新物理形态
    line_arm.set_data([0, x1[i], x2[i]], [0, y1[i], y2[i]])
    point_joint.set_data([0, x1[i], x2[i]], [0, y1[i], y2[i]])
    traj_tip.set_data(x2[:i], y2[:i])
    
    # 状态文本标签
    if t_arr[i] < 1.0:
        status = "Static"
    elif 1.0 <= t_arr[i] < 5.0:
        status = "Shoulder Driving / Forearm Whipping"
    else:
        status = "Shoulder Stopped / Passive Damping"
    time_text.set_text(f"Time: {t_arr[i]:.2f}s\nStatus: {status}")
    
    # 更新右图时间线
    v_line.set_xdata([t_arr[i]])
    return line_arm, point_joint, traj_tip, time_text, v_line

ani = animation.FuncAnimation(fig, animate, init_func=init, frames=len(t_arr), interval=10, blit=True)
plt.tight_layout()
plt.show()
