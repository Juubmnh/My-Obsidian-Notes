> [!hint] Definition 5.1
> Let $D\subseteq\mathbb C$ be a domain and $f$ be a function on $D$. Assume $z_0\in D$, $\overline B(z_0;R)\subseteq D$ and $\forall z\in B(z_0;R)\setminus\{z_0\}$, $f(z)\ne f(z_0)$. We say $f$ is ***conformal*** at $z_0$ if
> $$
> \lim\limits_{r\rightarrow0}e^{-i\theta}A(f(z_0+re^{i\theta})-f(z_0))\quad(0\lt r\lt R)
> $$
> exists and is independent of $\theta$, where
> $$
> A(z)=\frac{z}{|z|}.
> $$
> If $f$ is conformal for every point in $D$, then we say $f$ is conformal on $D$.

> [!note] Theorem 5.1
> Let $D\subseteq\mathbb C$ be a domain, $f:D\rightarrow\mathbb C$, $z_0\in D$, then:
> (1) If $f\in\mathcal O(D)$ and $f'(z_0)\ne0$, then $f$ is conformal at $z_0$;
> (2) If $f$ has a nonzero differential at $z_0$ and $f$ is conformal at $z_0$, then $f$ is differentiable at $z_0$ and $f'(z_0)\ne0$.

> [!hint] Definition 5.2
> Let $D\subseteq\mathbb C$ be a domain. If $f:D\rightarrow D$ is a biholomorphism, then we say $f$ is an ***automorphism*** on $D$. All the automorphisms on $D$ together with composition forms a group, which is called an ***automorphism group*** and denoted as $\mathrm{Aut}(D)$.

> [!note] Theorem 5.2
> $$
> \mathrm{Aut}(U)=\left\{e^{i\theta}\varphi_\alpha(z)\big|\alpha\in U\right\}\quad\left(\varphi_\alpha(z)=\frac{\alpha-z}{1-\overline\alpha z}\right).
> $$
>  $\varphi_\alpha(z)$ is called Mobius mapping.

> [!note] Theorem 5.3
> $$
> \mathrm{Aut}(\mathbb C)=\left\{a+bz\big|a,b\in\mathbb C,b\ne0\right\}.
> $$

> [!note] Theorem 5.4
> Let $A_1=\{z\big|r_1\lt|z|\lt R_1\}$ and $A_2=\{z\big|r_2\lt|z|\lt R_2\}$ be two annuluses. Then $A_1\cong A_2\iff\frac{R_1}{r_1}=\frac{R_2}{r_2}$.

> [!note] Theorem 5.5
> $$
> \mathrm{Aut}(A)=\left\{e^{i\theta}z,e^{i\theta}\sigma(z)\right\}\quad\left(\sigma(z)=\frac{rR}{z}\right).
> $$

> [!note] Theorem 5.6
> Let $D\subseteq\mathbb C$ be a simply-connected domain and $f\in\mathcal O(D)$. If $\forall z\in D$, $f(z)\ne0$, then $\exists g\in\mathcal O(D)$ s.t. $f(z)=e^{g(z)}$.

> [!hint] Definition 5.3
> Let $D\subseteq\mathbb C$ be a domain, $\mathscr F\subseteq\mathcal O(D)$ be a family. $\mathscr F$ is called a ***normal family*** on $D$ if every sequence of functions $\{f_n\}\subseteq\mathscr F$ contains a subsequence that converges uniformly on compact subsets of $D$.

Notice that the limit function is not required to be in $\mathscr F$.

> [!hint] Definition 5.4
> Let $D\subseteq\mathbb C$ be a domain, $\mathscr F\subseteq\mathcal C(D)$ be a family. $\mathscr F$ is called to be ***equicontinuous*** if $\forall\varepsilon\gt0$, $\exists\delta\gt0$ s.t. $\forall f\in\mathscr F:$
> $$
> |f(z')-f(z'')|\lt\varepsilon
> $$
> when
> $$
> |z'-z''|\lt\delta.
> $$

> [!note] Theorem 5.7 (Arzela-Ascoli)
> Let $D\subseteq\mathbb C$ be a domain, $\mathscr F\subseteq\mathcal C(D)$ be a family. Suppose $\mathscr F$ is uniformly bounded and equicontinuous, then $\mathscr F$ is normal.

> [!note] Theorem 5.8 (Montel)
> Let $D\subseteq\mathbb C$ be a domain, $\mathscr F\subseteq\mathcal O(D)$ be a family. Suppose $\mathscr F$ is uniformly bounded, then $\mathscr F$ is normal.

> [!note] Theorem 5.9 (Vitali)
> Let $D\subseteq\mathbb C$ be a domain, $f_n\in\mathcal O(D)$ be a function sequence. Suppose $f_n$ is uniformly bounded and converges on a set of uniqueness, then $f_n$ converges uniformly on every compact subsets of $D$.

> [!note] Theorem 5.10 (Riemann Mapping Theorem)
> If $D\subsetneq\mathbb C$ is a simply-connected domain, then $D\cong U$.

Now Dirichlet problem can be solved on such $D$ that satisfies $\partial D$ is a Jordan curve.

> [!note] Theorem 5.11 (Caratheodory)
> If $D\subsetneq\mathbb C$ is a simply-connected domain and $\partial D$ is a Jordan curve, then the biholomorphism can be extended continuously up to the boundary such that it is a homeomorphism.

> [!note] Theorem 5.12 (Poincare)
> There is no biholomorphism between $B_n$ and $P(a;r)$.

Riemann mapping theorem no longer holds on $\mathbb C^n$ ($n\ge2$).