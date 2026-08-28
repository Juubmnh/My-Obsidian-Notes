> [!note] Theorem 3.1 (Henri Cartan)
> Let $\Omega$ be a bounded domain, $f:\Omega\rightarrow\Omega$ be a holomorphic function. If $\exists z_0\in\Omega$, s.t. $f(z_0)=z_0$, $f'(z_0)=1$, then $f(z)\equiv z$ on $\Omega$.

> [!note] Theorem 3.2 (Schwarz Lemma)
> Let $U=\{z\big||z|<1\}$, $f:U\rightarrow U\in\mathcal O(U)$. If $f(0)=0$, then:
> (1) $|f(z)|\le|z|,\ \forall z\in U$;
> (2) $|f'(0)|\le1$.
> In addition, if "equality" holds in (1) for some $z\ne0\in U$ or "equality" holds in (2), then $f(z)=\lambda z$ for some $|\lambda|=1$.

> [!note] Theorem 3.3 (Laurent Series)
> Let $V$ be a domain, $z_0\in V$, $f\in\mathcal O(V\setminus\{z_0\})$.
> Consider $0\lt r\lt R$, $C_r=\{z\big||z-z_0|=r\}$, $C_R=\{z\big||z-z_0|=R\}$ (both positively oriented), s.t. $C_r$, $C_R\subseteq V$, i.e. annulus $A=\{z\in V|r\lt|z|\lt R\}\subseteq V$, then
> $$
> \begin{align}
> f(z)&=\frac{1}{2\pi i}\int\limits_{C_R}\frac{f(\omega)}{\omega-z}\mathrm{d}\omega-\frac{1}{2\pi i}\int\limits_{C_r}\frac{f(\omega)}{\omega-z}\mathrm{d}\omega\\
> &=\frac{1}{2\pi i}\int\limits_{C_R}\frac{f(\omega)}{\omega-z_0}\cdot\frac{1}{1-\frac{z-z_0}{\omega-z_0}}\mathrm{d}\omega-\frac{1}{2\pi i}\int\limits_{C_r}\frac{f(\omega)}{z-z_0}\cdot\frac{1}{1-\frac{\omega-z_0}{z-z_0}}\mathrm{d}\omega\\
> &=\frac{1}{2\pi i}\int\limits_{C_R}f(\omega)\sum\limits_{k=0}^\infty\frac{(z-z_0)^k}{(\omega-z_0)^{k+1}}\mathrm{d}\omega-\frac{1}{2\pi i}\int\limits_{C_r}f(\omega)\sum\limits_{k=0}^\infty\frac{(\omega-z_0)^k}{(z-z_0)^{k+1}}\mathrm{d}\omega\\
> &=\frac{1}{2\pi i}\sum\limits_{k=0}^\infty(z-z_0)^k\int\limits_{C_R}f(\omega)(\omega-z_0)^{-k-1}\mathrm{d}\omega\\
> &\quad-\frac{1}{2\pi i}\sum\limits_{k=0}^\infty(z-z_0)^{-k-1}\int\limits_{C_r}f(\omega)(\omega-z_0)^k\mathrm{d}\omega\\
> &=\sum\limits_{-\infty}^\infty a_n(z-z_0)^n,\ a_n=\frac{1}{2\pi i}\int\limits_C\frac{f(\omega)}{(\omega-z_0)^{n+1}}\mathrm{d}\omega
> \end{align}
> $$
> where $C$ is an arbitrary curve that surrounds $z_0$.
> 
> The part of $n\ge0$ is called ***holomorphic part*** and the part of $n\lt0$ is called ***principal part***.
> 
> ![[thm_3_3.bmp]]

> [!help] Corollary
> Principal part equals 0 $\Rightarrow z_0$ is removable.
> Only limited terms are in the principal part $\Rightarrow z_0$ is a pole.
> An infinite number of terms are in the principal part $\Rightarrow z_0$ is essential.

> [!help] Corollary
> Let $a_n$, $b_n$, $c_n$ respectively be the coefficients of $f$'s Laurent series at $z_1$, $z_2$, both $z_1$ and $z_2$, then
> $$
> a_n+b_n=c_n.
> $$

> [!note] Theorem 3.4 (Argument Principle)
> Let $D$ be a domain, $f\in\mathfrak M(D)$, $\gamma\subseteq D$. Assume that $\forall z\in\gamma$, $f(z)\ne0$ and $f(z)\ne\infty$, then
> $$
> \frac{1}{2\pi i}\int\limits_\gamma\frac{f'(z)}{f(z)}\mathrm{d}z=\mathcal N-\mathcal P
> $$
> where $\mathcal N$ is the number of zeros surrounded by $\gamma$ (with multiplicities) and  $\mathcal P$ (with multiplicities) is the number of poles surrounded by $\gamma$.

> [!hint] Proof
> Locally, $\forall$ singularity $z_0$ of $\frac{f'(z)}{f(z)}$:
> $$
> f(z)=\left\{\begin{align}
> &(z-z_0)^\mathcal N\varphi(z),\quad&f(z_0)=0,\\
> &(z-z_0)^\mathcal P\psi(z),\quad&f(z_0)=\infty.
> \end{align}\right.
> $$
> Just calculate it.

> [!help] Corollary
> Let $D$ be a domain, $f\in\mathcal O(D)$, $\gamma\subseteq D$. Assume that $f$ has no zeros on $\gamma$, then
> $$
> \frac{1}{2\pi i}\int\limits_\gamma\frac{f'(z)}{f(z)}\mathrm{d}z=\mathcal N.
> $$

> [!help] Corollary
> $$
> \begin{align}
> &\frac{1}{2\pi i}\int\limits_\gamma\frac{f'(z)}{f(z)}\mathrm{d}z=\frac{1}{2\pi i}\int\limits_\gamma\mathrm{d}(\mathrm{ln}f)=\frac{1}{2\pi i}\mathrm{ln}f\big|_\gamma\\
> &=\frac{1}{2\pi i}(\mathrm{ln}|f|+i\mathrm{arg}f)\big|_\gamma=\frac{1}{2\pi}\Delta_\gamma\mathrm{arg}f=\mathrm{Ind}_\Gamma(0)=\mathcal N-\mathcal P,
> \end{align}
> $$
> where
> $$
> \mathrm{Ind}_\Gamma(z_0):=\frac{1}{2\pi i}\int\limits_\Gamma\frac{\mathrm{d}z}{z-z_0}
> $$
> is called the ***index*** of $z_0$ with respect to $\Gamma$.

Note that $\mathrm{Ind}_\Gamma(0)\ne0$ if and only if $\Gamma$ surrounds origin.

Argument Principle shows that the number of turns when $f$ integrates around $\gamma$ equals to $\mathcal N-\mathcal P$. From this we can get the following theorem.

> [!note] Theorem 3.5 (Rouche)
> Let $f$, $g\in\mathcal O(D)$ and $\forall z\in\gamma$, $|g(z)|\lt|f(z)|$, then
> $$
> \mathcal N_f=\mathcal N_{f+g}.
> $$

Argument principle and Rouche's thoerem are two very useful tools. Now we can get the following theorem.

> [!note] Theorem 3.6 (Hurwitz)
> Let $f_n\in\mathcal O(D)$, $f_n\rightarrow f$ u.c.c. If $\forall z\in D$, $f_n(z)\ne0$, then either $\forall z\in D$, $f(z)\ne0$ or $f(z)\equiv 0$ on D.

Similarly, we have:

> [!note] Theorem 3.7
> Let $f_n\in\mathcal O(D)$, $f_n\rightarrow f$ u.c.c. If $f_n$ is 1-1 ($\forall n$), then either $f$ is also 1-1 or $f$ is a constant function.

Open mappings map open sets to open sets. As long as a holomorphic is not a constant function, it is an open mapping. That is the open mapping theorem.

> [!note] Theorem 3.8 (Open Mapping Theorem)
> Non-constant holomorphic functions are open mappings.

> [!hint] Definition 3.1
> We say a complex set $A$ is ***biholomorphic*** to another complex set $B$ if and only if there exists a holomorphic function $f$ between $A$ and $B$ that is 1-1. The holomorphic function $f$ is called a ***biholomorphism***. It is evident to see that $A$ is biholomorphic to $f(A)$.

According to the definition of complex differentiability, we can get the inverse function derivative formula
$$
\frac{\mathrm{d}f^{-1}(\omega)}{\mathrm{d}\omega}=\frac{1}{f'(z)}
$$
as the same as real functions.

> [!note] Theorem 3.9 (Darboux-Picard)
> Suppose $f\in\mathcal O(D)\cap\mathcal C(\overline D)$. If $f$ is 1-1 on $\partial D$, then $f$ is 1-1 on $\overline D$.

> [!hint] Proof
> Set $\partial D=\gamma$ (positively oriented), $f\big|_\gamma(\gamma)=\Gamma$.
> $$
> \begin{align}
> &\forall\omega_1\ surrounded\ by\ \gamma:&\mathcal N_{f(z)-\omega_1}=1;\\
> &\forall\omega_2\ outside\ \gamma:&\mathcal N_{f(z)-\omega_1}=0.
> \end{align}
> $$
> 
![[thm_3_9.bmp]]

> [!note] Theorem 3.10
> $D\subseteq \mathbb C$ is a bounded domain. $f$ is a holomorphic function on $D$. Suppose $\exists M\gt0$, s.t. ${\overline\lim}\limits_{z-z_0\in\partial D}|f(z)|\le M$, then $\sup\limits_{z\in D}|f(z)|\le M$.

Weakened the condition, maximum modulus principle still holds.

> [!note] Theorem 3.11 (Caratheodory)
> Let $f\in\mathcal O(|z|\le R)$. Set $A(r)=\max\limits_\theta\mathrm{Re}f(re^{i\theta})$ on $[0,R]$. For $r\lt R$, then
> $$
> |f(re^{i\theta})|\le|f(0)|+\frac{2r}{R-r}\left(A(R)-\mathrm{Re}f(0)\right).
> $$

Even if holomorphic function $f$'s real part or imaginary part is controlled, there is no guarantee that the whole $f$ is controlled.

> [!note] Theorem 3.12
> Suppose $f\in\mathcal O(\mathbb C)$ and $\mathrm{Re}f$ is bounded on $\mathbb C$, then $f$ is a constant function.

This theorem strengthens Liouville's theorem.
