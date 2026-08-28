> [!hint] Definition 1.1
> Let $f:\mathbb C\rightarrow\mathbb C$ be a function of one complex variable. If the limit
> $$
> \lim_{z\to z_0}\frac{f(z)-f(z_0)}{z-z_0}
> $$
> exists, we say $f(z)$ ***holomorphic*** at $z_0$. If $f(z)$ is holomorphic at every point in domain $D$, we say $f(z)$ is holomorphic on $D$ and denoted as $f\in\mathcal O(D)$.

Unless otherwise specified, the following domains are simply-connected and the curves are simple-closed.

> [!note] Theorem 1.1
> If $f=u+iv\in\mathcal C^1(\Omega)$, where $u=\mathrm{Re}\ f$ and $v=\mathrm{Im}\ f$, set $\frac{\partial}{\partial\overline z}=\frac{1}{2}(\frac{\partial}{\partial x}+i\frac{\partial}{\partial y})$ which is called ***Cauchy-Riemann Operator***, then
> $$
> f\in\mathcal O(\Omega)\iff\left\{\begin{align}
&\frac{\partial u}{\partial x}=\frac{\partial v}{\partial y}\\
&\frac{\partial u}{\partial y}=-\frac{\partial v}{\partial x}\\
\end{align}\right.$$
> $$
\iff\frac{\partial f}{\partial\overline z}=0\iff\oint_\Gamma f(z)\mathrm{d}z=0\ for\ every\ curve\ \Gamma\ in\ \Omega.
> $$

> [!note] Theorem 1.2 (Cauchy's Theorem)
> $$f\in\mathcal O(D)\Rightarrow\oint_Cf(z)\mathrm{d}z=0.$$

This theorem shows that the line integrals of holomorphic functions are path-independent.

> [!note] Theorem 1.3 (Cauchy's Integral Formula)
> $$f\in\mathcal O(D)\Rightarrow f(z)=\oint_C\frac{f(\omega)}{\omega-z}\mathrm{d}\omega=0.$$
> $\frac{1}{\omega-z}$ in the formula is called ***Cauchy Kernel***.

Cauchy's integral formula is the most basic and important theorem in complex analysis. Many of the theorems that follow are derived from it.

> [!note] Theorem 1.4 (Higher Derivative Formula)
> $$f\in\mathcal O(D)\Rightarrow f\in\mathrm{C}^\omega(D)$$
> which means
> $$f^{(n)}(z)=\frac{n!}{2\pi i}\oint_C\frac{f(\omega)}{(\omega-z)^{n+1}}\mathrm{d}\omega.$$

Locally, holomorphic functions can be expanded as complex power series which are similar to the Taylor series of real functions.
$$
f(z)=\sum\limits_{n=0}^\infty a_n(z-z_0)^n, a_n=\frac{f^{(n)}(z_0)}{n!}
$$
To estimate the coefficients, here are Cauchy's estimates.

> [!note] Theorem 1.5 (Cauchy's Estimates)
> Let $M=\max\limits_{|z-z_0|\le R}|f(z)|$, then $|a_k|\le\frac{M}{R^k}$.

> [!note] Theorem 1.6 (Liouville)
> Any bounded entire function is constant.

With Liouville's Theorem, we can prove the fundamental theorem of algebra.

> [!note] Theorem 1.7 (Fundamental Theorem of Algebra)

> [!note] Theorem 1.8 (Zero Isolation Theorem)
> If $f\in\mathcal O(D)$ is not a constant function, then every zero of $f$ must be isolated.

From the isolation of zeros, we can get the identity theorem.

> [!note] Theorem 1.9 (Identity Theorem)
> Let $f$,$g\in\mathcal O(D)$. If $f=g$ on an open subset of $D$, then $f\equiv g$ on $D$.

> [!hint] Proof
> Consider the function $h=f-g$, then $h=0$ on an open subset of $D$. Therefore, $h\equiv0$ on $D$ i.e. $f\equiv g$ on $D$.

> [!note] Theorem 1.10 (Weierstrass)
> $\forall\{z_k\}$ with no limits, $\exists f\in\mathcal O(D)$ s.t. the zeros of $f$ are exactly $z_k$'s (with multiplicity).

Sometimes, the power series can extend the domain the holomorphic function across the boundary point, which is called ***analytic continuation***. But not all the holomorphic functions can be extended.

> [!note] Theorem 1.11
> There exists a $f\in\mathcal O(D)$ such that $f$ cannot be holomorphically extended across any boundary point.

> [!note] Theorem 1.12 (Morera)
> Let $f\in\mathcal C(D)$. If $\oint_{\partial\triangle}f(z)\mathrm{d}z=0$ for every triangle path in $D$, then $f\in\mathcal O(D)$.

Morera's theorem implies that the converse theorem of Cauchy's theorem also holds.

> [!note] Theorem 1.13 (Schwarz Reflection Principal)
> Let $D\subseteq\Pi_+$ (open upper half space) be a domain. $I$ is the intersection of $\partial D$ and x-axis. $D^\star=\{z|\overline z\in D\}$. If $f\in\mathcal O(D)\cap\mathcal C(D\cup\mathring I)$ and $f\big|_{\mathring I}$ is real, set
> $$
> g(z)=\left\{\begin{align}
> &f(z),\quad&z\in D\cup\mathring I,\\
> &\overline{f(\overline z)},\quad&z\in D^\star,
> \end{align}\right.
> $$
> then $g\in\mathcal O(D\cup\mathring I\cup D^\star)$.
> 
![[thm_1_13.bmp]]

> [!note] Theorem 1.14 (Mean Value Theorem)
> If $f\in\mathcal O(D)$, then
> $$
> f(p)=\frac{1}{2\pi}\int_0^{2\pi}f(p+re^{i\theta})\mathrm{d}\theta
> $$
> as long as $\overline B(p;r)\subseteq D$.

Mean value theorem can be derived directly from Cauchy's Integral formula.

> [!note] Theorem 1.15 (Maximum Modulus Principle)
> If $f\in\mathcal O(D)$, then $|f|$ cannot attain <u>local maximum</u> in $D$, unless $f$ is a constant function.

> [!help] Corollary
> If $f\in\mathcal O(D)\cap\mathcal C(\overline D)$, then the maximum of $|f|$ on $\overline D$ must occur at some boundary points unless $f$ is a constant function.

> [!note] Theorem 1.16 (Weierstrass)
> Let $f_n\in\mathcal O(D)$ and $f_n\rightarrow f$ u.c.c. (uniformly converge on any compact subset) on $D$, then:
> (1)  $f\in\mathcal O(D)$;
> (2) $f_n^{(k)}\rightarrow f^{(k)}$ u.c.c. on $D$.
