> [!note] Theorem 1 (Transformation between $max$ and $abs$)
> $$
> \max\{f,g\}=\frac{f+g+|f-g|}{2}
> $$

> [!note] Theorem 2 (Polarization identity)
> $$
> \vec a\cdot\vec b=\frac{1}{4}\left((\vec a+\vec b)^2-(\vec a-\vec b)^2\right)
> $$

> [!note] Theorem 3 (Contour line)
> Let $\overrightarrow{PA}$ and $\overrightarrow{PB}$ be two non-collinear vectors in the plane. A vector $\overrightarrow{PC}$ satisfies $\overrightarrow{PC}=m\overrightarrow{PA}+n\overrightarrow{PB}$ where $m+n=t$ is a constant. Then the moving point $C$ is on a line that is parallel to $AB$, where $|t|$ is the similitude ratio.

![[t3.bmp]]

> [!note] Theorem 4 (Extremum point shifting)
> Let $x_0$ be a extremum point of $f(x)$. If the inequation $f'''(x_0)<0$ holds near $x_0$, then $x_0$ shifts to the left. Oppositely, if the inequation $f'''(x_0)>0$ holds near $x_0$, then $x_0$ shifts to the right.

> [!note] Theorem 5 (Tangent scaling)
> Let $x_0$ be an unique maximum point of $f(x)$ on $[a,b]$. Two tangents $l_1$, $l_2$ of $f(x)$ at two zeros intersects the line $y=a$ at $p_1$, $p_2$. Two secants $m_1$, $m_2$ of $f(x)$, through $x_0$ and two zeros, intersects the line $y=a$ at $q_1$, $q_2$.
> 
> To prove that for all $x_1$, $x_2$ which are two zeros of the equation $f(x)=a$, the inequation $|x_1-x_2|\lt g(a)$ holds, we can prove $|p_1-p_2|\le g(a)$. Analogously, to prove $x_1+x_2\gt h(a)$, we can prove $q_1+q_2\ge h(a)$.

![[t5.bmp]]

> [!note] Theorem 6 (Hamilton distance)
> Define the Hamilton distance between two points $x$ and $y$ in $\mathbb R^n$ as:
> $$
> H(x,y):=\sum\limits_{k=1}^{n}|x_k-y_k|.
> $$
> In $\mathbb R^2$, the curve $H(x,y)=r$ is an oblique square that takes $2r$ as the diagonal length.

![[t6.bmp]]

> [!note] Theorem 7 (Number of tangents)
> For a curve $f(x)$, to get the number of tangents through a point in the plane, we draw the tangents at inflection points ($f''(x)=0$) to divide the plane to some areas. Then we discuss the number of tangents in each areas.

![[t7.bmp]]

> [!note] Theorem 8 (Fixed point)
> (I) $f(x_0)=x_0\Rightarrow f(f(x_0))=x_0\Rightarrow...$;
> (II) If $f(x)$ is monotonic, then $f(x_0)=x_0\iff f(f(x_0))=x_0\iff...$;
> (III) $f(f(x_0))=x_0\Rightarrow(x_0,f(x_0))$ and $(f(x_0),x_0)$ are on the curve.

> [!note] Theorem 9 (Chebyshev's optimum approximation)
> Let $f(x)$ be a curve on $[m,n]$ with an unique extremum $f(x_0)$. We want to find a line $y=ax+b$ such that $\max\limits_{m\le x\le n}|f(x)-(ax+b)|$ is minimized.
> 
> Connect $(a,f(a))$ and $(b,f(b))$ with line $y=kx+b_1$. Then we find a parallel line $y=kx+b_2$ that is tangent to $f(x)$. It is not difficult to find the optimum approximate line is
> $$
> y=kx+\frac{b_1+b_2}{2}
> $$
> and
> $$
> \min\limits_{a,b\in\mathbb R}\max\limits_{m\le x\le n}|f(x)-(ax+b)|=\left|\frac{b_1-b_2}{2}\right|.
> $$

![[t9.bmp]]

> [!note] Theorem 10 (Extreme value of piecewise functions)
> Let $f(x)$ be a function on $D$. $I_n$ satisfies $\bigcup I_n=D$ and $\bigcap I_n=\varnothing$. Then $f_\max(x)=\max\limits_{n}\max\limits_{x\in I_n}f(x)$.

> [!note] Theorem 11 (Envelope curve)
> The envelope curve of curve $F(x,y,t)=0$ satisfies the equation set
> $$
> \left\{\begin{align}
&F(x,y,t)=0,\\
&F_t(x,y,t)=0.\\
\end{align}\right.
> $$
> Eliminating the parameter $t$, we can get the equation of the envelope curve.

> [!note] Theorem 12 (Focus chord ratio)
> Let $\mathscr l$ be a line passing through the focus $\mathrm F$ of a conic $\mathrm C$, intersecting $\mathrm C$ at two points $\mathrm A$ and $\mathrm B$. If the angle of $\mathscr l$ and the major axis of $\mathrm C$ is $\theta$, the ratio between chord $\mathrm{FA}$ and $\mathrm{FB}$ is $\lambda$ (needn't to care which the denominator is), then we have the formula about the eccentricity:
> $$
> e\left|\cos\theta\right|=\left|\frac{\lambda-1}{\lambda+1}\right|,
> $$
> or
> $$
> e=\sqrt{1+k^2}\left|\frac{\lambda-1}{\lambda+1}\right|
> $$
> where $k=\tan\theta$. This formula also holds for parabolas and notice that $e=1$. For hyperbolas, points A and B should be on the same side, otherwise the formula becomes:
> $$
> e\left|\cos\theta\right|=\left|\frac{\lambda+1}{\lambda-1}\right|
> $$
> where the right-hand side is just reciprocal.

> [!note] Theorem 13 (Simpson formula)
> Let the height of a pseudo-cylinder (the distance between the two bottom surfaces $\alpha$, $\beta$) be $h$. When the graph is truncated by a plane $\gamma$ parallel to $\alpha$, the section area obtained is a polynomial about $d(\gamma,\alpha)$ with the degree up to 3. Then the volume $V$ of the pseudo-cylinder is
> $$
> V=\frac{1}{6}h(S_\alpha+4S_\frac{\alpha+\beta}{2}+S_\beta).
> $$

Let E stand for Ellipse, H stand for Hyperbola and use subscript to show the axis that the ellipse or hyperbola is on.
$$
S_{\triangle F_1PF_2}=\begin{cases}
\displaystyle b^2\tan\frac{\angle F_1PF_2}{2}&(E)\\
\displaystyle b^2\cot\frac{\angle F_1PF_2}{2}&(H)
\end{cases}
$$
$$
|PF_1||PF_2|=\begin{cases}
\displaystyle b^2\sec^2\frac{\angle F_1PF_2}{2}&(E)\\
\displaystyle b^2\csc^2\frac{\angle F_1PF_2}{2}&(H)
\end{cases}
$$

$$
k=\begin{cases}
&\displaystyle\pm\frac{b}{a}i&(E_x)
\qquad&\displaystyle\pm\frac{a}{b}i&(E_y)\\
&\displaystyle\pm\frac{b}{a}&(H_x)
\qquad&\displaystyle\pm\frac{a}{b}&(H_y)\\
\end{cases}
$$
$$
e=\sqrt{k_x^2+1}=\begin{cases}
\displaystyle \sin\frac{(\angle F_1PF_2)_{max}}{2}&(E)\\
\displaystyle \bigg|\sec(\angle PF_1F_2)_{max}\bigg|&(H)
\end{cases}
$$
$$
\begin{cases}
\displaystyle |PF_1|+|PA|\le|AF_2|+2a&(E)\\
\displaystyle \bigg||PF_1|-|P_A||\bigg|\le\bigg||AF_2|-2a\bigg|&(H)
\end{cases}
$$
$$
k_{OM}k_{AB}=k^2
$$
$$
L_m=\frac{2b^2}{a}
$$
$$
d_{F-l_\infty}=\begin{cases}
\displaystyle b&(H_x)\\
\displaystyle a&(H_y)
\end{cases}
$$
Let P stand for Parabola.
$$
L=\begin{cases}
\displaystyle \frac{2p}{\sin^2\theta}=2p\left(\frac{1}{k^2}+1\right)&(P_x)\\
\displaystyle \frac{2p}{\cos^2\theta}=2p\left(k^2+1\right)&(P_y)
\end{cases}
$$
$$
L_m=2p
$$
$$
\begin{cases}
\displaystyle y_M=\frac{p}{k_{AB}}&(P_x)\\
\displaystyle x_M=pk_{AB}&(P_y)
\end{cases}
$$
$$
r=\frac{p}{1-\cos(\theta_{P-F-axis_+})}=\begin{cases}
\displaystyle |x_0|+\frac{p}{2}&(P_x)\\
\displaystyle |y_0|+\frac{p}{2}&(P_y)
\end{cases}
$$
$$
\frac{1}{|AF|}+\frac{1}{|BF|}=\frac{2}{p}
$$

> [!note] Theorem 14
> Let $\mathcal F(k_1,k_2)=Ak_1k_2+B(k_1+k_2)+C\equiv0$ be a conjugate transformation. Then the fixed element is determined by $\mathcal F(K,K)=AK^2+2BK+C\equiv0$, which is a quadratic equation. To make $\mathcal F(k_1,k_2)$ has the form of:
> (1) $\mathcal F(k_1,k_2)=Ak_1k_2+C\equiv0\Longleftarrow B=0\Longleftarrow K_1+K_2=0$;
> (2) $\mathcal F(k_1,k_2)=B(k_1+k_2)+C\equiv0\Longleftarrow A=0\Longleftarrow K_1=\infty$.

> [!note] Theorem 15
> Let $\Sigma$ be a parametric surface.
> $$
> \Sigma\cap B(x,r)=\varnothing\iff d(\Sigma,B(x,r))=d(\Sigma,x)-r
> $$

We negligently introduce the formal infinitesimal $\varepsilon$ by setting
$$
\forall a\in\mathbb{R}^+:\quad0<\varepsilon<a
$$

> [!note] Theorem 16.1
> $$
> \min(a,+\infty)=a+\varepsilon
> $$

Just prove $\min(a,+\infty)-a$ is an infinitesimal.
Obviously $\min(a,+\infty)-a>0$.
$$
\begin{align}
\forall b\in\mathbb{R}^+,\quad &a+b>a\Rightarrow a+b\in(a,+\infty)\\
\Rightarrow &a+b>\min(a,+\infty)\quad\text{ i.e. }\min(a,+\infty)-a<b
\end{align}
$$

We can also define the infinity $G$ by setting
$$
\forall a\in\mathbb{R},\quad a<G
$$

> [!note] Theorem 16.2
> $$
> \max(a,+\infty)=G
> $$

$$
\begin{align}
\forall b\in\mathbb R,\quad&\text{ if }b\le a,\text{ then }b<\max(a,+\infty)\\
&\text{ if }b>a,\text{ then }b\in(a,+\infty)\Rightarrow b<\max(a,+\infty)
\end{align}
$$

> [!note] Theorem 16.3
> $$
> \varepsilon G=1
> $$

$$
\begin{align}
(\Rightarrow)\quad&\forall a\in\mathbb{R}^+,\quad\frac{1}{a}<G\Rightarrow a>\frac{1}{G}\\
(\Leftarrow)\quad&\forall a\in\mathbb{R}^+,\quad \frac{1}{a}>\varepsilon\Rightarrow a<\frac{1}{\varepsilon}\\
&\forall a\le0<\frac{1}{\varepsilon}
\end{align}
$$

> [!note] Theorem 16.4
> $$
> |f(a^+)-f(a+\varepsilon)|=\varepsilon
> $$

$$
\begin{align}
&\forall t>0,\quad\exists\delta>0,\quad\text{ when }a<x<a+\delta:\quad|f(x)-f(a)|<t\\
&a<a+\varepsilon<a+\delta\Rightarrow|f(a+\varepsilon)-f(a)|<t\\
&|f(x)-f(a+\varepsilon)|\le|f(x)-f(a)|+|f(a+\varepsilon)-f(a)|<2t
\end{align}
$$

> [!note] Theorem 16.5
> $$
> |f(+\infty)-f(G)|=\varepsilon
> $$

$$
\begin{align}
&\forall t>0,\quad\exists N>0,\quad\text{ when }x>N:\quad|f(x)-L|<t\\
&G>N\Rightarrow|f(G)-L|<t\\
&|f(x)-f(G)|\le|f(x)-L|+|f(G)-L|<2t
\end{align}
$$

> [!note] Theorem 16.6
> $$
> \begin{align}
> x>(a,b)\ &(\forall)\iff x>\max(a,b)=b-\varepsilon\iff x\ge b\\
> x>(a,b]\ &(\forall)\iff x>\max(a,b]=b\\
> x\ge(a,b)\ &(\exists)\iff x>\min(a,b)=a+\varepsilon\iff x>a\\
> x\ge[a,b)\ &(\exists)\iff x>\min[a,b)=a
> \end{align}
> $$

> [!note] Theorem 16.7
> $$
> \begin{align}
> &f'_+(x)>0\iff f(x+\varepsilon)-f(x)>0\iff f(x+\varepsilon)=f(x)+\varepsilon\\
> &f'_-(x)>0\iff f(x+\varepsilon)-f(x)<0\iff f(x-\varepsilon)=f(x)-\varepsilon
> \end{align}
> $$

We denote a combinatorics problem by $(S,M;r)$ where $S$ is a set of source objects, $M$ is the number of target objects and $r$ is the number of previous solutions for recursion. $|S|$ is denoted as $N$.

> [!note] Theorem 17.1 (Permutation with group)
> If the objects $\displaystyle\{A_i\}_{i=1}^n$ require adjacency, then the equivalent problem is $$(S-\{A_i\}_{i=1}^n+\{A_1A_2\cdots A_n\},N-n+1;n!)=(\varnothing,0;n!(N-n+1)!)$$

> [!note] Theorem 17.2 (Permutation with insertion)
> If the objects $\displaystyle\{A_i\}_{i=1}^n$ require not adjacent, then the equivalent problem is $$(\{A_i\}_{i=1}^n,N-n+1;(N-n)!)=(\varnothing,0;(N-n)!A_{N-n+1}^{n})$$

> [!note] Theorem 17.3 (Permutation with order)
> If the objects $\displaystyle\{A_i\}_{i=1}^n$ require to follow a fixed order, then the equivalent problem is $$(S-\{A_i\}_{i=1}^n,n+j;1)=(\varnothing,0;A_N^{N-n})$$

> [!note] Theorem 17.4 (Targeted allocation of non-equivalent elements)
> Given the quantities for each group in order as $$N=\sum\limits_{i=1}^Tp_is_i\quad(\forall i\ne j:\ s_i\ne s_j)\qquad M=\sum\limits_{i=1}^Tp_i$$
> Then the number of the allocation solutions is $$\prod\limits_{i=1}^T\prod\limits_{j=1}^{p_i}\large C_{N-\sum\limits_{k=1}^{i-1}p_ks_k-(j-1)s_i}^{s_i}$$

> [!note] Theorem 17.5 (Untargeted allocation of non-equivalent elements)
> Given the quantities of each group as $$N=\sum\limits_{i=1}^Tp_is_i\quad(\forall i\ne j:\ s_i\ne s_j)\qquad M=\sum\limits_{i=1}^Tp_i$$
> Then the number of the allocation solutions is $$\prod\limits_{i=1}^T\frac{1}{p_i!}\prod\limits_{j=1}^{p_i}\large C_{N-\sum\limits_{k=1}^{i-1}p_ks_k-(j-1)s_i}^{s_i}$$

> [!note] Theorem 17.6 (Random allocation of non-equivalent elements)
> Given the quantities for each group as $$N=\sum\limits_{i=1}^Tp_is_i\quad(\forall i\ne j:\ s_i\ne s_j)\qquad M=\sum\limits_{i=1}^Tp_i$$
> Then the number of the allocation solutions is $$M!\prod\limits_{i=1}^T\frac{1}{p_i!}\prod\limits_{j=1}^{p_i}\large C_{N-\sum\limits_{k=1}^{i-1}p_ks_k-(j-1)s_i}^{s_i}$$

> [!note] Theorem 17.7 (Reserved allocation of equivalent elements)
> If each target must have at least one object, then the equivalent problem is $$(\{B_i\}_{i=1}^{M-1},N-1;1)=(\varnothing,0;C_{N-1}^{M-1})$$

> [!note] Theorem 17.8 (Greedy allocation of equivalent elements)
> If each target can get no object, then the equivalent problem is $$(\{B_i\}_{i=1}^{M-1},N+M-1;1)=(\varnothing,0;C_{N+M-1}^{M-1})$$

> [!note] Theorem 18.1 (Some useful equations)
> $$
> \begin{align}
> &|z_1z_2|^2=|z_1|^2|z_2|^2\Rightarrow(ac-bd)^2+(ad+bc)^2=(a^2+b^2)(c^2+d^2)\\
> &|q_1q_2|^2=|q_1|^2|q_2|^2\Rightarrow\dots\\
> &|a|^2|b|^2=(a\cdot b)^2+|a\times b|^2\Rightarrow\dots\\
> &a^4+4b^4=(a^2+2ab+2b^2)(a^2-2ab+2b^2)\\
> &a^3+b^3+c^3-3abc=(a+b+c)(a^2+b^2+c^2-ab-bc-ca)
> \end{align}
> $$

> [!note] Theorem 19.1 (Solid angle)
> $$
> \begin{align}
> \theta&:=\frac{l}{r}\\
> S&=\frac{1}{2}r^2\theta\\
> \Omega&:=\frac{A}{r^2}\\
> V&=\frac{1}{3}r^3\Omega\\\\
> \mathrm dA&=(r\mathrm d\theta)(r\sin\theta\mathrm d\phi)\\
> &=r^2\sin\theta\mathrm d\theta\mathrm d\phi\\
> \mathrm d\Omega&=\sin\theta\mathrm d\theta\mathrm d\phi\\\\
> \Omega(S^2)&=4\pi
> \end{align}
> $$

> [!note] Theorem 19.2 (Pappus-Guldinus centroid formula)
> $$
> V=2\pi\int_D r(x,y)\mathrm d\sigma=2\pi Sr(\bar x,\bar y)
> $$

> [!note] Theorem 19.3 (Scale factor formula of affine transformations)
> $$\frac{L_1}{\sin(OQ,v)}=\frac{L_2}{\sin(OP,v)}\iff J_\Pi=\frac{\sin(OP,v)}{\sin(OQ,v)}$$
> where $$\Pi:\Sigma_1\rightarrow\Sigma_2,\angle(\Sigma_1,\Sigma_2)=POQ$$

