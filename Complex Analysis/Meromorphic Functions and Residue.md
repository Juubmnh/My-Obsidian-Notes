> [!hint] Definition 2.1
> Regarding $\infty$ as a point, we make a one point compactification such that $\mathbb C$ becomes the ***extended complex plane***:
> $$
> \mathbb C_\infty=\mathbb C\cup\{\infty\}.
> $$

> [!hint] Definition 2.2
> If $f$ is holomorphic on domain $D$ except the point $z_0$, we call the point $z_0$ a ***singularity***. Singularities can be classifed into three types.
> (1) ***Removable Singularities***:
> $$
> \exists M\gt0,\ s.t.\ \forall z\in P\setminus\{z_0\}:\ |f(z)|\le M
> $$
> (2) ***Poles***:
> $$
> \lim_{z\rightarrow z_0}|f(z)|=+\infty
> $$
> (3) ***Essential Singularities***:
> $$
> Neither\ (1)\ or\ (2)\ holds.
> $$

To determine the singularity type of $\infty$, we can consider $f(\frac{1}{z})$ at 0.

> [!note] Theorem 2.1 (Riemann Removable Singularity Theorem)
> Let $z_0$ be a removable singularity of $f$, then $f$ can be redefined at $z_0$ s.t. $f$ becomes a holomorphic function.

If $z_0$ is a pole of $f$, consider $g(z)=\frac{1}{f(z)}$, then $z_0$ becomes a removable singularity of $g$. So we can redefine $g$ at $z_0$ and expand it into
$$
g(z)=\sum\limits_{k=k_0}^\infty a_k(z-z_0)^k=(z-z_0)^k\left(\sum\limits_{m=0}^\infty a_{k_0+m}(z-z_0)^m\right)
$$
where $k_0$ is the smallest index s.t. $a_{k_0}\ne 0$. $k_0$ is called the ***order*** of the pole $z_0$. When $k_0=1$, we call it simple pole (e.g. $f(z)=\frac{1}{z}$). So $f(z)=\frac{1}{(z-z_0)^{k_0}\varphi(z)}\ (\varphi(z_0)\ne 0)$ and $\varphi$ is holomorphic, which means $\varphi$ can be expanded into power series. Above all, we have the following theorem.

> [!note] Theorem 2.2
> Let $z_0$ be a pole of $f$, then $f$ can be resolved into $I_{z_0}(z)+h_{z_0}(z)$, where
> $$
> I_{z_0}(z)=\sum\limits_{k=0}^{k_0-1}\frac{c_k}{(z-z_0)^{k_0-k}}
> $$
> is called the singular part, and
> $$
> h_{z_0}(z)=\sum\limits_{k=0}^\infty c_{k_0+k}(z-z_0)^{k}
> $$
> is called the holomorphic part.

Obviously, $f-I_{z_0}$ is holomorphic.

> [!hint] Definition 2.3
> We say $f$ is ***meromorphic*** if $f$ is holomorphic except for poles.

Although removable singularities and poles are similar to the discontinuities of real functions, essential singularities are totally different.

> [!note] Theorem 2.3 (Casorati-Weierstrass)
> Let $z_0$ be an essential singularity of $f$, $U$ be an open neighborhood of $z_0$ s.t. $f\in\mathcal O(U\setminus\{z_0\})$, then $f(U\setminus\{z_0\})$ is dense in $D$.

> [!note] Theorem 2.4 (Picard's Great Theorem)
> $f(U\setminus\{z_0\})$ misses at most one point.

Picard also proved another important theorem, Picard's little theorem, which describes the ranges of entire holomorphic functions.

> [!note] Theorem 2.5 (Picard's Little Theorem)
> Entire holomorphic function $f$ misses at most one point unless $f$ is a constant function.

> [!hint] Definition 2.4
> $z_0$ is an isolated singularity surrounded by curve $C$ (positively oriented). Define the residue of $f$ at $z_0$ by
> $$
> \mathrm{Res}(f;z_0)=\frac{1}{2\pi i}\oint_C f(z)\mathrm{d}z.
> $$

If $C_1$ and $C_2$ are two different paths, we use two lines to connect them together. When the two lines approach to each other, the integral approaches to the original integral, so that
$$
\oint_{C_1}-\oint_{C_2}=\oint_{C_1-C_2}=0.
$$
![[thm_2_6a.bmp]]
For all integral paths, the residue is uniquely determined,
or in other words, meromorphic functions are also path-independent.

> [!note] Theorem 2.6 (Residue Theorem)
> $$
> \mathrm{Res}(f;z_1,z_2,...,z_k)=\sum\limits_{j=1}^k\mathrm{Res}(f;z_j).
> $$
> ![[thm_2_6.bmp]]

Now we can write Cauchy's integral formula as
$$
f(z)=\mathrm{Res}(\frac{f(\omega)}{\omega-z}).
$$

While the residue theorem is easy to be understood and proven, it is an important tool for calculating integrals that are hard to solve on $\mathbb R$.

If we set $C$ as a circle, notice that:
$$
\forall n\in\mathbb Z\setminus\{0\}:\int_0^{2\pi}e^{in\theta}\mathrm{d\theta=0}.
$$
So when $z_0$ is a pole, set $z=z_0+re^{i\theta}$, then we have:
$$
\begin{align}
\mathrm{Res}(f;z_0)=\frac{1}{2\pi i}\int_0^{2\pi}\left(\frac{c_{-m}}{(re^{i\theta})^m}+...\frac{c_{-1}}{re^{i\theta}}+c_0+c_1re^{i\theta}+...\right)\cdot ire^{i\theta}\mathrm{d}\theta\\
=\frac{1}{2\pi}\int_0^{2\pi}\left(\frac{c_{-m}}{(re^{i\theta})^{m-1}}+...+c_{-1}+c_0re^{i\theta}+c_1(re^{i\theta})^2+...\right)\mathrm{d}\theta=c_{-1}.
\end{align}
$$
i.e.
$$
\mathrm{Res}(f;z_0)=\lim\limits_{z\rightarrow z_0}\frac{1}{(m-1)!}\left((z-z_0)^mf(z)\right)^{(m-1)}.
$$
This is the calculation formula for residues.

If the integral path is negatively oriented, it will surround $\infty$. We consider $\infty$ as a isolated singularity. By simple calculations, we know that
$$
\mathrm{Res}\left(f(\omega\right);\infty)=\mathrm{Res}\left(-\frac{1}{\omega^2}\cdot f\left(\frac{1}{\omega}\right);0\right).
$$
![[thm_2_6b.bmp]]

Since
$$
\oint_C+\oint_{-C}=0,
$$
we also get
$$
\sum\limits_{all\ singularies}\mathrm{Res}(f;z_k)=0,
$$
for $f$ with limited singularities.

> [!note] Theorem 2.7 (Jordan's Lemma)
> Let $C_R$ be an upper arc path of radius $R$ centered on the origin (real axis part not included). If $f(z)$ is continuous on the path and satisfies
> $$
> \lim\limits_{R\to+\infty}\max\limits_{z\in C_R}|f(z)|=0,
> $$
> then $\forall\lambda\gt0$:
> $$
> \lim\limits_{R\to+\infty}\int\limits_{C_R}f(z)e^{i\lambda z}\mathrm dz=0.
> $$

If $\lambda\lt0$, then the form becomes
$$
\lim\limits_{R\to+\infty}\int\limits_{C_R'}f(z)e^{i\lambda z}\mathrm dz=0
$$
where $C_R'$ becomes an lower arc path.

> [!note] Theorem 2.7 (Sokhotski-Plemelj Formula)
> Let $\widetilde f(z)=\frac{1}{2\pi i}\int_C\frac{f(\omega)}{\omega-z}$, then $\forall z_0\in C$:
> $$
> \lim\limits_{\substack{z\rightarrow z_0\\interior}}\widetilde f(z)=\mathrm{P.V.}\ \widetilde f(z_0)+\frac{1}{2}f(z_0),
> $$
> $$
> \lim\limits_{\substack{z\rightarrow z_0\\exterior}}\widetilde f(z)=\mathrm{P.V.}\ \widetilde f(z_0)-\frac{1}{2}f(z_0),
> $$
> where P.V. represents ***Cauchy principal value***.
> 
> ![[thm_2_7.bmp]]

> [!hint] Definition 2.5
> $$
> e^z:=1+z+\frac{z^2}{2!}+\frac{z^3}{3!}+...
> $$
> $$
> \mathrm{Ln}\ z:=\mathrm{ln}|z|+i(\mathrm{arg}\ z+2k\pi)\ (k\in\mathbb Z)
> $$
> $$
> a^b:=e^{b\ \mathrm{Ln}\ a}
> $$

> [!help] Corollary
> When $b$ and $c$'s argument ranges are unified,
> $$
> a^{b+c}=a^b\cdot a^c.
> $$

> [!example] Common Methods for Contour Integral Calculation.
> 1. Replace real variable $x$ with complex variable $z$ or $\mathrm{Re}\ z$, $\mathrm{Im}\ z$. Triangle functions can be substituted using Eular's formula.
> $$
> \mathrm{Re}\ e^{i\theta}=\cos\theta,\ \mathrm{Im}\ e^{i\theta}=\sin\theta.
> $$
> 1. Draw the integral path.
> 2. Apply the residue theorem.
> 3. Estimate the remainders.
>
> **Some ways to choose the integral path:**
> > [!example] a. integrals about angle variables
> > ![[thm_2_6c.bmp]]
> 
> > [!example] b. integrals in the form of $\int\limits_{-\infty\ or\ 0}^\infty\frac{P(x)}{Q(x)}\mathrm{dx}$, where $P$, $Q$ are polynomials and $Q(x)\ne 0$ in $\mathbb R$, $\mathrm{deg}\ Q\ge\mathrm{deg}\ P+2$
> > ![[thm_2_6d.bmp]]
> > ![[thm_2_6e.bmp]]
> > $(let\ R\rightarrow+\infty)$
> 
> > [!example] c. P.V. for integrals containing regularities
> > ![[thm_2_6f.bmp]]
> > ![[thm_2_6g.bmp]]
> > $(let\ R\rightarrow+\infty,\ \varepsilon\rightarrow0^+)$
> 
> > [!example] d. avoiding using L.D.C.T (Lebesgue Dominated Convergence Theorem) to estimate easier
> > ![[thm_2_6h.bmp]]
> > $(let\ R\rightarrow+\infty)$
> 
> > [!example] e. integrals with both singularities and infinite intervals (key hole contour)
> > ![[thm_2_6i.bmp]]
> > $(set\ \mathrm{arg}\ z\in[0,\ 2\pi);\ let\ R\rightarrow+\infty,\ \varepsilon\rightarrow0^+,\ \alpha\rightarrow0^+)$
