> [!hint] 域扩张
> $$
> E/F\iff F\ \text{is\ a\ subfield\ of}\ E
> $$

> [!hint] 由子集 $S$ 生成的扩域
> $$
> F(S):=\bigcap\limits_{F,S\subseteq K\subseteq E}K
> $$

> [!help] $F(S)(T)=F(S\cup T)$

> [!hint] 代数扩域
> $$
> F(u)=F[u]\cong F[x]/(m(x))
> $$

> [!hint] 超越扩域
> $$
> F(u)\ \text{is\ the\ fraction\ field\ of}\ F[u]\cong F[x]
> $$

> [!hint] 扩张维数
> 设 $E/F$，将 $E$ 视作 $F$ 上的线性空间，则线性空间的维数记作 $[E:F]$

> [!help] $[K:F]=[K:E][E:F]$

> [!hint] 极小多项式
> 代数元适合的次数最小的首一多项式

> [!help] 极小多项式不可约

> [!help] 极小多项式就是代数扩域商掉主理想的生成元

> [!help] $[E:F]=\deg m(x)$

> [!hint] 代数数域
> 两个代数数的和、差、积、商仍是代数数

> [!help] 有限维扩域必是代数扩域，代数扩域具有传递性

> [!hint] 代数闭域
> 无真代数扩张

> [!hint] 代数闭包
> 封闭的代数扩域

> [!help] 任何域都有代数闭域，且在同构意义下唯一

> [!help] 尺规作图可行 $\iff$ 有理数域的有限次二次根扩张

> [!hint] 分裂域
> 对于任何次数不小于 1 的多项式 $f(x)\in F[x]$，总存在扩域 $E$ 使得
> (1) $f(x)=a(x-r_1)\cdots(x-r_n)$ 能在 $E$ 中完全分解
> (2) $E=F(r_1,\cdots,r_n)$
> 且在同构意义下唯一

> [!hint] 有限域
> 阶数有限的域总是形如 $F_{p^n}$，其中 $p$ 是域的特征
> $$
> \begin{align}
> n=1:\ &F_p\cong\mathbb Z_p\\
> n>1:\ &F_{p^n}\cong F_p[x]/(f(x))\quad(f\ \text{is\ an\ irreducible\ polynomial})
> \end{align}
> $$

> [!help] 四则命题
> (1) $\displaystyle F_{p^n}\cong\bigotimes\limits_{n\ \text{times}}F_p$
> (2) $F_{p^n}^\ast=\langle\alpha\rangle$
> (3) $\operatorname{Aut}F_{p^n}=\langle\sigma_p\rangle$，其中 $\sigma_p:\ a\mapsto a^p$ 是 Frobenius 同构，其周期为 $n$，Fermat 小定理表明 $\sigma_p\big|_{F_p}=Id$
> (4) 若 $u$ 是 $n$ 次不可约多项式 $f(x)$ 的一个根，则 $f(x)$ 的全部根为 $u,\ u^p,\ u^{p^2},\ \cdots,\ u^{p^{n-1}}$

> [!hint] 可分多项式
> 每个不可约因式都无重根

> [!hint] 完全域
> 每个不可约多项式都可分

> [!help] 特征为 0 的域和有限域都是完全域

> [!hint] 可分元素
> 某个可分多项式的根，或等价地，极小多项式无重根

> [!hint] 可分扩域
> 设 $E/F$，若 $\forall a\in E:\ a$ 都在 $F$ 上可分

> [!help] 本原元定理
> 有限可分扩张都是单扩张

> [!hint] 正规扩域
> 对于每个有根的不可约多项式，其所有根都在扩域内，或等价地，每个不可约多项式都分裂

> [!hint] 固定子域的自同构群（F-自同构群、Galois 群）
> $$
> \operatorname{Aut}E/F:=\{f\in\operatorname{Aut}E\ |\ f\big|_F=Id\}
> $$

> [!example] F-自同构的性质
> 设 $E$ 是 $F$ 的分裂域，$f(x)\in F[x]$，$\sigma\in\operatorname{Aut}E/F$，则对于任意 $u\in E$
> $$
> \begin{gather}
> f(x)=a_0+a_1x+\cdots+a_{n-1}x^{n-1}+a_nx^n\\
> f(u)=a_0+a_1u+\cdots+a_{n-1}u^{n-1}+a_nu^n\\
> \sigma(f(u))=a_0+a_1\sigma(u)+\cdots+a_{n-1}\sigma(u)^{n-1}+a_n\sigma(u)^n=f(\sigma(u))
> \end{gather}
> $$
> 特别地，若 $u$ 是 $f(x)$ 的根，则 $\sigma(u)$ 也是 $f(x)$ 的根

> [!hint] Galois 扩域
> 可分正规扩域

> [!hint] Abel 扩域
> Galois 群交换

> [!hint] 分圆扩域
> 记 $n$ 次单位根为 $\zeta$，则 $f(x)$ 的全部根形如 $1,\ \zeta,\ \zeta^2,\ \cdots,\ \zeta^n$，有理数域上 $f(x)=x^n-1$ 的分裂域是 $\mathbb Q(\zeta)$；设 $\sigma\in\operatorname{Aut}\mathbb Q(\zeta)/\mathbb Q$，由于 $1\in\mathbb Q$，故 $\sigma(1)=1$，而 $\sigma(\zeta^k)=\sigma(\zeta)^k$，即除 1 外所有根的变换由 $\zeta$ 的变换唯一确定；进一步，记 $\sigma_k(\zeta)=\zeta^k$，则 $\sigma_k\sigma_l=\sigma_l\sigma_k$，这说明 $\operatorname{Aut}\mathbb Q(\zeta)/\mathbb Q$ 是 Abel 群

> [!hint] Kummer 扩域
> 记 $n$ 次单位根为 $\zeta$，$\alpha$ 是 $f(x)=x^n-\theta$ 的某个根，则 $f(x)$ 的全部根形如 $\alpha,\ \alpha\zeta,\ \alpha\zeta^2,\ \cdots,\ \alpha\zeta^n$，有理数域上 $f(x)$ 的分裂域是 $\mathbb Q(\zeta,\alpha)$；设 $\sigma\in\operatorname{Aut}\mathbb Q(\zeta,\alpha)/\mathbb Q(\zeta)$，则 $\sigma(\alpha\zeta^k)=\sigma(\alpha)\zeta^k$，由 $\alpha$ 的变换唯一确定；进一步，记 $\sigma_k(\alpha)=\alpha\zeta^k$，则  $\sigma_k\sigma_l=\sigma_l\sigma_k$，这说明 $\operatorname{Aut}\mathbb Q(\zeta,\alpha)/\mathbb Q(\zeta)$ 是 Abel 群

> [!help] 分圆扩域和 Kummer 扩域都是 Abel 扩域

> [!example] Galois 群的性质
> 设 $K/E=F(\alpha_1,\cdots,\alpha_n)/F$，其中 $E$ 是 $f(x)$ 的分裂域，则 $f(x)$ 的全部根 $\alpha_1,\cdots,\alpha_n$ 也落在 $K$ 中，对于任意 $g\in\operatorname{Aut}K/F,\ h\in\operatorname{Aut}K/E$，$g$ 保持 $f(x)$ 的系数不变，进而保持 $f(x)$ 的全部根不变，这说明 $g(\alpha_i)=g(\alpha_j)$，所以 $(g^{-1}hg)\big|_E=(g^{-1}g)\big|_E=Id\in\operatorname{Aut}K/E$，亦即 $\operatorname{Aut}K/E\trianglelefteq\operatorname{Aut}K/F$，同时 $\operatorname{Aut}E/F=\operatorname{Aut}K/F\Big/\operatorname{Aut}K/E$

> [!example] 任何根扩域都可以视作分圆扩域和 Kummer 扩域的组合

> [!help] 两则命题
> 设 $E=F(x_1,\cdots,x_n)$ 是某个 $n$ 次多项式 $f(x)\in F[x]$ 的分裂域
> (1) $\forall\sigma\in\operatorname{Aut}E/F$，$\sigma$ 将 $f(x)$ 的根映为 $f(x)$ 的根，从而 $\operatorname{Aut}E/F\le S_n$
> (2) $\exists a\in E:\ E=F(a)$，其中 $a$ 的极小多项式次数为 $[E:F]$，且存在 $f:\ a\mapsto x_i$ 与 $\sigma$ 的一一对应，从而 $[E: F]=|\operatorname{Aut}E/F|$

> [!hint] 不动子域
> 设 $H\le\operatorname{Aut}E$，其中 $E$ 是域
> $$
> \operatorname{Fix}H:=\{x\in E\ |\ \forall\sigma\in H:\ \sigma(x)=x\}
> $$

> [!help] $\operatorname{Fix}\operatorname{Aut}E/F=F\qquad\operatorname{Fix}\{Id\}=E$

> [!help] Galois 理论基本定理
> 设 $E/F$ 是有限 Galois 扩张
> $$
> \begin{align}
> \exists\ \text{bijection}:\ \{\text{intermediate\ fields\ of}\ E/F\}&\longleftrightarrow\{\text{subgroups\ of}\ \operatorname{Aut}E/F\}\\
> K&\longrightarrow\operatorname{Aut}E/K\\
> \operatorname{Fix}H&\longleftarrow H
> \end{align}
> $$
> 并且 $K/F$ 是正规扩张 $\iff\operatorname{Aut}E/K\trianglelefteq\operatorname{Aut}E/F$

![[Galois 理论基本定理.png]]

> [!example] 将 $f(x)\in F[x]$ 分裂域 $E$ 上保持域 $F$ 不变的自同构群简记为 $G_F(f)$

> [!help] Galois 判别定理
> $f(x)$ 可用根式求解 $\iff G_F(f)$ 是可解群

> [!help] 素数 $p$ 次不可约多项式恰有两个复根 $\Rightarrow$ Galois 群是 $S_p$

> [!help] Abel-Ruffini 定理
> 一元五次以上方程没有求根公式

> [!note] 例题
> $F=\mathbb Q,\ f(x)=x^3-2$

$$
\begin{align}
&E=\mathbb Q(\sqrt[3]{2},e^{\frac{2\pi}{3}i})\\
&\deg f=3\Rightarrow\operatorname{Aut}E/F\le S_3\\
&|\operatorname{Aut}E/F|=[E:F]=[E:\mathbb Q(\sqrt[3]{2})][\mathbb Q(\sqrt[3]{2}):F]=3\times2=6=|S_3|\\
&\operatorname{Aut}E/F=S_3\\
&(x_1,x_2,x_3)=(\sqrt[3]{2},\sqrt[3]{2}\zeta,\sqrt[3]{2}\zeta^2)\\
&\zeta=\frac{x_2}{x_1}=\frac{x_3}{x_2}\\\\
&\begin{cases}
|G|=6:\ S_3\longleftrightarrow\mathbb Q\\
|G|=3:\ A_3=\{(1),(x_1,x_2,x_3),(x_1,x_3,x_2)\}\longleftrightarrow\mathbb Q(\zeta)\\
|G|=2:\begin{cases}
H_1=\{(1),(x_2,x_3)\}\longleftrightarrow\mathbb Q(x_1)\\
H_2=\{(1),(x_1,x_3)\}\longleftrightarrow\mathbb Q(x_2)\\
H_3=\{(1),(x_1,x_2)\}\longleftrightarrow\mathbb Q(x_3)\\
\end{cases}\\
|G|=1:\ \{(1)\}\longleftrightarrow E
\end{cases}
\end{align}
$$

![[Galois 理论例题.png]]