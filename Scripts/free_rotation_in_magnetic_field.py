# /// script
# requires-python = ">=3.14"
# dependencies = [
#     "matplotlib>=3.11.2",
#     "numpy>=2.5.3",
#     "scipy>=1.18.1",
# ]
# ///

import numpy as np
import matplotlib.pyplot as plt
from matplotlib.animation import FuncAnimation
from scipy.integrate import solve_ivp

# ==================== 1. 系统物理与几何参数 ====================
m = 1.0        # 小物体质量 (kg)
g = 9.81       # 重力加速度 (m/s^2)
L = 2.0        # 动杆半总长 a = L (m)
L0 = 2.0       # 定长棒长，半焦距 c = L0/2 = 1.0 (m)
R = 1.0        # 回路电阻 (Ω)
B0 = 0.5       # 磁感应强度 (T)

# 衍生几何参数
a = L
c = L0 / 2.0
b = np.sqrt(a**2 - c**2)  # 短半轴
gamma = (B0**2 * L0**2) / (m * R)  # 电磁阻尼率

# ==================== 2. 微分方程与数值求解 ====================
def f(z):
    return (a**4 - (a**2 - b**2) * z**2) / (a**2 * (a**2 - z**2))

def df_dz(z):
    numer = -2 * z * (a**2 - b**2) * a**2 * (a**2 - z**2) - (a**4 - (a**2 - b**2) * z**2) * (-2 * a**2 * z)
    denom = (a**2 * (a**2 - z**2))**2
    return numer / denom

def system_equations(t, Y, J0):
    z, vz, theta = Y
    z = np.clip(z, -a + 1e-4, a - 1e-4)
    
    r_sq = b**2 * (1 - (z / a)**2)
    omega = (J0 * np.exp(-gamma * t)) / (m * r_sq)
    cent_term = (J0**2 * b**2 * z * np.exp(-2 * gamma * t)) / (m**2 * a**2 * (b**2 * (1 - (z / a)**2))**2)
    
    dvz_dt = (-0.5 * df_dz(z) * vz**2 - cent_term - g) / f(z)
    return [vz, dvz_dt, omega]

# 初始条件与求解
Y0 = [0.5, 0.0, 0.0]  # [z0, vz0, theta0]
J0 = 15.0             # 初始角动量
t_span = (0, 10.0)
t_eval = np.linspace(t_span[0], t_span[1], 600)  # 600 帧

sol = solve_ivp(system_equations, t_span, Y0, args=(J0,), t_eval=t_eval, method='RK45', rtol=1e-8)

z_sol = sol.y[0]
theta_sol = sol.y[2]
r_sol = b * np.sqrt(np.maximum(0, 1 - (z_sol / a)**2))
x_sol = r_sol * np.cos(theta_sol)
y_sol = r_sol * np.sin(theta_sol)

# ==================== 3. 动画绘制设置 ====================
fig = plt.figure(figsize=(9, 8))
ax = fig.add_subplot(111, projection='3d')

# 绘制背景椭球面
u = np.linspace(0, 2 * np.pi, 40)
v = np.linspace(0, np.pi, 40)
x_ellip = b * np.outer(np.cos(u), np.sin(v))
y_ellip = b * np.outer(np.sin(u), np.sin(v))
z_ellip = a * np.outer(np.ones(np.size(u)), np.cos(v))

ax.plot_surface(x_ellip, y_ellip, z_ellip, color='cyan', alpha=0.1, edgecolor='none')
ax.plot_wireframe(x_ellip, y_ellip, z_ellip, color='gray', alpha=0.08, rstride=4, cstride=4)

# 绘制固定转轴 AB
ax.plot([0, 0], [0, 0], [-c, c], color='blue', linestyle='--', linewidth=2, label='Fixed Axis (AB)')
ax.scatter([0, 0], [0, 0], [c, -c], color='blue', s=40, marker='^')

# 动态绘制对象（轨迹线、小物体、动金属杆）
trail_line, = ax.plot([], [], [], color='crimson', linewidth=2, label='Trajectory')
mass_point, = ax.plot([], [], [], marker='o', color='gold', markeredgecolor='black', markersize=8, label='Mass M')
rod_A, = ax.plot([], [], [], color='black', linewidth=1.5)  # AM 杆
rod_B, = ax.plot([], [], [], color='black', linewidth=1.5)  # BM 杆

# 文本提示
time_text = ax.text2D(0.05, 0.95, '', transform=ax.transAxes)

ax.set_title("3D Trajectory Animation with Electromagnetic Damping", fontsize=12)
ax.set_xlabel("X (m)")
ax.set_ylabel("Y (m)")
ax.set_zlabel("Z (m)")
ax.legend(loc='upper right')
ax.set_box_aspect([b, b, a])

# ==================== 4. 动画更新函数 ====================
def init():
    trail_line.set_data([], [])
    trail_line.set_3d_properties([])
    mass_point.set_data([], [])
    mass_point.set_3d_properties([])
    rod_A.set_data([], [])
    rod_A.set_3d_properties([])
    rod_B.set_data([], [])
    rod_B.set_3d_properties([])
    time_text.set_text('')
    return trail_line, mass_point, rod_A, rod_B, time_text

def update(frame):
    # 当前时刻位置
    cx, cy, cz = x_sol[frame], y_sol[frame], z_sol[frame]
    
    # 1. 更新历史轨迹
    trail_line.set_data(x_sol[:frame+1], y_sol[:frame+1])
    trail_line.set_3d_properties(z_sol[:frame+1])
    
    # 2. 更新小物体位置
    mass_point.set_data([cx], [cy])
    mass_point.set_3d_properties([cz])
    
    # 3. 更新两根动杆 AM 和 BM 的连接线
    # A 点 (0, 0, c), B 点 (0, 0, -c)
    rod_A.set_data([0, cx], [0, cy])
    rod_A.set_3d_properties([c, cz])
    
    rod_B.set_data([0, cx], [0, cy])
    rod_B.set_3d_properties([-c, cz])
    
    # 4. 更新时间显示
    time_text.set_text(f'Time: {t_eval[frame]:.2f} s\nHeight z: {cz:.2f} m')
    
    # 视角缓慢旋转，增强 3D 立体感
    ax.view_init(elev=20, azim=frame * 0.3)
    
    return trail_line, mass_point, rod_A, rod_B, time_text

# 创建并播放动画
ani = FuncAnimation(fig, update, frames=len(t_eval), init_func=init, interval=20, blit=False)

plt.tight_layout()
plt.show()

# 如需保存为 GIF 动画文件，可取消下句注释（需要 pillow 库）：
# ani.save("ellipsoid_helix_animation.gif", writer='pillow', fps=30)
