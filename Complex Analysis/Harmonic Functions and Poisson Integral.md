> [!hint] Definition 4.1
> If $f:\mathbb R^2\rightarrow\mathbb R$, $f(x,y)\in\mathcal C^2(\mathbb R^2)$ satisfies
> $$\Delta f=\frac{\partial^2f}{\partial x^2}+\frac{\partial^2f}{\partial y^2}=0$$
> ($\Delta=\frac{\partial^2}{\partial x^2}+\frac{\partial^2}{\partial y^2}$ is ***Laplace operator***), we say $f$ is a ***harmonic*** function. 

Since a holomorphic function $f$ is infinitely differentiable, through the CR-Equation, we know that $\mathrm{Re}f$ and $\mathrm{Im}f$ are harmonic functions.

> [!hint] Definition 4.2
> Given a real-valued harmonic function $u$ on $D\in\mathbb C$. If there exists a real harmonic function $v$ on $D$ s.t. $u+iv\in\mathcal O(D)$, then $v$ is called a ***harmonic conjugate*** of $u$.

> [!example] Calculating Harmonic Conjugates Using CR-Equation
> $$
> \left\{\begin{align}
> &\frac{\partial u}{\partial x}=\frac{\partial v}{\partial y}\Rightarrow v(x,y)=\int u_x(x,y)\mathrm{d}y+\varphi(x)=g(x,y)+\varphi(x),\\
> &\frac{\partial u}{\partial y}=-\frac{\partial v}{\partial x}\Rightarrow v_x(x,y)=-u_y(x,y)=g_x(x,y)+\varphi'(x)\Rightarrow \varphi(x).\\
> \end{align}\right.
> $$

> [!note] Theorem 4.1
> Let $D\subseteq\mathbb C$ be a simply-connected domain, $u$ be a real-valued harmonic function, then $u$'s harmonic conjugate
> $$
> v(x,y)=\int\limits_{z_0}^z-u_y(s,t)\mathrm{d}s+u_x(s,t)\mathrm{d}t.
> $$

> [!hint] Proof
> Obtain from Green formula.

Locally, let $u$ be a real-valued harmonic function near $z_0$, $v$ be the harmonic conjugate of $u$, then:
$$
\begin{align}
f(x,y)&=u(x,y)+iv(x,y)\Rightarrow f(x,y)=2u(x,y)-\overline f(x,y)\\
&\Rightarrow f(z)=2u(\frac{z+\overline z}{2},\frac{z-\overline z}{2i})-\overline{f(z)}.
\end{align}
$$
Notice that LHS does not contain $\overline z$ when expanded, and therefore RHS is independent of $\overline z$. Since:
$$
\overline{f(z)}=\overline{f(z_\star)}+\overline a_1(\overline z-\overline{z_\star})+\overline a_2(\overline z-\overline{z_\star})^2+...
$$
We substitute $\overline z$ with an arbitrary value $\overline{z_\star}$:
$$
\begin{align}
f(z)&=2u(\frac{z+\overline{z_\star}}{2},\frac{z-\overline{z_\star}}{2i})-\overline{f({z_\star})}\\
&=2u(\frac{z+\overline{z_\star}}{2},\frac{z-\overline{z_\star}}{2i})-u(z_\star)+iv(z_\star)\\
&=2u(\frac{z+\overline{z_\star}}{2},\frac{z-\overline{z_\star}}{2i})-u(z_\star)+ci.
\end{align}
$$
$c$ is an arbitrary real number because the harmonic conjugate of a harmonic function is non-unique. The harmonic conjugates differ by pure imaginary number. Finally, we can get $v=\mathrm{Re}f$. This method is much easier than calculating integrals.

> [!note] Theorem 4.2 (Mean Value Theorem)
> If $u$ is a harmonic function on $D$, then
> $$
> u(a)=\frac{1}{2\pi}\int_0^{2\pi}u(a+re^{i\theta})\mathrm{d}\theta
> $$
> as long as $\overline B(a;r)\subseteq D$.

> [!note] Theorem 4.3 (Maximum Principle)
> If $u$ is a real-valued harmonic function on $D$, then $u$ does not attain <u>local maximum</u> in $D$, unless $f$ is a constant function.

> [!note] Theorem 4.4
> Suppose $u\in\mathcal C(\overline D)$ is harmonic in $D$ and $u\big|_{\partial D}\equiv0$, then $u\equiv0$ on $D$.

> [!hint] Definition 4.3 (Mean Value Property)
> Let $D\subseteq\mathbb C$ be a domain, $f\in\mathcal C(D)$ be a real-valued function. $a$ is a point in $D$. If $\exists\{r_n\}$, $r_n\gt0$, $\lim\limits_{n\rightarrow\infty}r_n=0$, s.t
> $$
> f(a)=\frac{1}{2\pi}\int_0^{2\pi}f(a+re^{i\theta})\mathrm{d}\theta,
> $$
> then we say $f$ satisfies ***mean value property***.

> [!note] Theorem 4.5
> If $f$ satisfies mean value property, then $f$ is harmonic.

> [!hint] Definition 4.4
> Define the **Poisson kernel** for $r\in[0,1)$:
> $$
> P_r(t)=\sum\limits_{-\infty}^\infty r^{|n|}e^{int}.
> $$

For one thing, when $z$ is in the open unit disc:
$$
\begin{align}
&\frac{e^{it}+z}{e^{it}-z}=\frac{1+re^{i(\theta-t)}}{1-re^{i(\theta-t)}}=(1+re^{i(\theta-t)})\sum\limits_{n=0}^\infty r^ne^{in(\theta-t)}=1+2\sum\limits_{n=1}^\infty r^ne^{in(\theta-t)}\\
&\Rightarrow\mathrm{Re}\left(\frac{e^{it}+z}{e^{it}-z}\right)=1+\sum\limits_{n=1}^\infty r^ne^{in(\theta-t)}+\sum\limits_{n=1}^\infty r^ne^{-in(\theta-t)}=P_r(\theta-t).
\end{align}
$$
For another thing, we have:
$$
\begin{align}
&\frac{e^{it}+z}{e^{it}-z}=\frac{1-|z|^2+ze^{-it}-\overline ze^{it}}{|e^{it}-z|^2}\\
&\Rightarrow \mathrm{Re}\left(\frac{e^{it}+z}{e^{it}-z}\right)=\frac{1-|z|^2}{|e^{it}-z|^2}=\frac{1-r^2}{|1-re^{i(\theta-t)}|^2}=\frac{1-r^2}{1-2r\cos(\theta-t)+r^2}\ge1.
\end{align}
$$
Note that when $\theta=t$,
$$
\frac{1-r^2}{1-2r\cos(\theta-t)+r^2}=\frac{1+r}{1-r}\rightarrow+\infty\quad(r\rightarrow1^-).
$$

> [!hint] Definition 4.5
> For $f\in\mathcal C(\partial B(z_0;R))$, define
> $$
> P[f](z)=\frac{1}{2\pi}\int\limits_0^{2\pi}P_r(\theta-t)f(Re^{it}+z_0)\mathrm{d}t.
> $$
> where $z\in B(z_0;R)$, $r=\frac{|z-z_0|}{R}$, $\theta=\mathrm{arg}(z-z_0)$. In particular, for continuous function $f$ on unit circle, we have
> $$
> P[f](z)=\frac{1}{2\pi}\int\limits_0^{2\pi}P_r(\theta-t)f(e^{it})\mathrm{d}t.
> $$

Poisson integral is real-valued and harmonic since it can be denoted as the real part of a holomorphic function:
$$
P[f](z)=\frac{1}{2\pi}\int\limits_0^{2\pi}P_r(\theta-t)f(Re^{it}+z_0)\mathrm{d}t=\mathrm{Re}\left(\frac{1}{2\pi}\int\limits_0^{2\pi}\frac{e^{it}+z}{e^{it}-z}f(Re^{it}+z_0)\mathrm{d}t\right).
$$
> [!example] Example
> $$
> P[c](z)=\sum\limits_{-\infty}^\infty\frac{c}{2\pi}r^{|n|}e^{in\theta}\int\limits_0^{2\pi}e^{-int}\mathrm{d}t=\left(\frac{c}{2\pi}r^{|n|}e^{in\theta}\int\limits_0^{2\pi}e^{-int}\mathrm{d}t\right)\Bigg|_{n=0}=c.
> $$

> [!note] Theorem 4.6 (Dirichlet Problem on Open Unit Disc)
> $U$ is the open unit disc. Let real-valued function $f\in\mathcal C(\partial U)$. Define
> $$
> F(z)=\left\{\begin{align}
> &P[f](z),\quad&z\in U,\\
> &f(z),\quad&z\in\partial U.
> \end{align}\right.
> $$
> Then
> $$
> F(z)\in\mathcal C(\overline U).
> $$

> [!hint] Proof
> Just need to prove $F(z)\in\mathcal C(\partial U)$. Take any point $z_0\in\partial U$. Let $\{z_k\}$ be a sequence that approaches to $z_0$. Given $\varepsilon\gt0$,
> $$
> \begin{align}
> &F(z_k)-F(z_0)\\
> &=\frac{1}{2\pi}\int\limits_0^{2\pi}\frac{1-|z_k|^2}{|e^{it}-z_k|^2}f(e^{it})\mathrm{d}t-\frac{1}{2\pi}\int\limits_0^{2\pi}\frac{1-|z_k|^2}{|e^{it}-z_k|^2}f(z_0)\mathrm{d}t\\
> &=\frac{1}{2\pi}\int\limits_0^{2\pi}\frac{1-|z_k|^2}{|e^{it}-z_k|^2}\left(f(e^{it})-f(z_0)\right)\mathrm{d}t.
> \end{align}
> $$
> Since $f$ is continuous on $\partial U$, therefore $\exists2\delta\gt0$, s.t.
> $$
> \left|f(e^{it})-f(z_0)\right|\lt\varepsilon
> $$
> when
> $$
> |e^{it}-z_0|\lt2\delta.
> $$
> We split the original integral into two part:
> $$
> \begin{align}
> I&=\frac{1}{2\pi}\left(\int_{|e^{it}-z_0|\lt2\delta}+\int_{|e^{it}-z_0|\ge2\delta}\right)\frac{1-|z_k|^2}{|e^{it}-z_k|^2}\left(f(e^{it})-f(z_0)\right)\mathrm{d}t\\
> &=I_1+I_2.
> \end{align}
> $$
> Then we estimate the first term:
> $$
> \begin{align}
> |I_1|&\le\frac{1}{2\pi}\int_{|e^{it}-z_0|\lt2\delta}\frac{1-|z_k|^2}{|e^{it}-z_k|^2}\left|f(e^{it})-f(z_0)\right|\mathrm{d}t\\
> &\lt\frac{\varepsilon}{2\pi}\int_{|e^{it}-z_0|\lt2\delta}\frac{1-|z_k|^2}{|e^{it}-z_k|^2}\mathrm{d}t\\
> &\lt\frac{\varepsilon}{2\pi}\int\limits_0^{2\pi}\frac{1-|z_k|^2}{|e^{it}-z_k|^2}\mathrm{d}t\\
> &=\varepsilon\cdot P[1](z_k)=\varepsilon.
> \end{align}
> $$
> Now we estimate the second part. Since $\partial U$ is a compact set, $f$ is bounded on $\partial U$, i.e.
> $$
> \forall t\in\mathbb R:|f(e^{it})|\le M.
> $$
> When $|z_k-z_0|\lt\delta$, we have $\max\limits_{|e^{it}-z_0|\ge2\delta}|z_k-e^{it}|\gt\delta$, so that
> $$
> \begin{align}
> |I_2|&\le\frac{1}{2\pi}\int_{|e^{it}-z_0|\ge2\delta}\frac{1-|z_k|^2}{|e^{it}-z_k|^2}\left|f(e^{it})-f(z_0)\right|\mathrm{d}t\\
> &\le\frac{2M}{2\pi}\int_{|e^{it}-z_0|\ge2\delta}\frac{1-|z_k|^2}{|e^{it}-z_k|^2}\mathrm{d}t\\
> &\lt\frac{M}{\pi\delta^2}\int_{|e^{it}-z_0|\ge2\delta}(1-|z_k|^2)\mathrm{d}t\\
> &\lt\frac{2M(1-|z_k|^2)}{\delta^2}.
> \end{align}
> $$
> There exists a $K_0$ such that when $k\gt K_0$, $1-|z_k|^2\lt\frac{\delta^2}{2M}\varepsilon$, i.e. $|I_2|\lt\varepsilon$. Above all, $I\lt2\varepsilon$, which means $F(z)$ is continuous on $\partial U$.

> [!note] Theorem 4.7
> Let $D$ be a domain and $p\in D$. Suppose $u$ is a real-valued harmonic function on $D\setminus\{p\}$ and $u$ is bounded on $D\setminus\{p\}$. Then $u$ can be redefined at $p$ s.t. $u$ becomes harmonic on $D$.

> [!note] Theorem 4.8 (Harnack Inequality)
> $$
> \frac{R-r}{R+r}u(a)\le u(a+re^{i\theta})\le\frac{R+r}{R-r}u(a).
> $$

> [!hint] Proof
> Just estimate Poisson kernel via $\cos(\theta-t)$ and utilize mean value property to calculate $u$'s Poisson integral.

From Harnack inequality, we can get Harnack's theorem.

> [!note] Theorem 4.9 (Harnack)
> Let $D\subseteq\mathbb C$ be a domain. $u_n$ is a real-valued harmonic function sequence on $D$.
> (i) If $u_n\rightarrow u$ u.c.c., then $u$ is also harmonic on $D$.
> (ii) If $u_1\le u_2\le u_3\le...\le u_n\le...$, $\forall z\in D$, then either $u_n$ converges uniformly on compact subsets, or $u_n(z)$ diverges to $+\infty$ for every $z\in D$.

> [!note] Theorem 4.10 (Schwarz Reflection Principal)
> Let $D\subseteq\Pi_+$ be a domain. $I$ is the intersection of $\partial D$ and x-axis. $D^\star=\{z|\overline z\in D\}$. Suppose $u$ is real-valued and harmonic on $D$. If $u\in\mathcal C(D\cup\mathring I)$ and $u\big|_{\mathring I}\equiv0$, set
> $$
> h(z)=\left\{\begin{align}
> &u(z),\quad&z\in D\cup\mathring I,\\
> &-u(\overline z),\quad&z\in D^\star,
> \end{align}\right.
> $$
> then $h$ is harmonic on $(D\cup\mathring I\cup D^\star)$.
