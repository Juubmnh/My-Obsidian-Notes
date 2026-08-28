> [!hint] Definition 6.1
> ***Linear fractional transformation (Mobius transformation)*** is defined as
> $$
> \varphi(z)=\frac{az+b}{cz+d}
> $$
> where $a,b,c,d\in\mathbb C$ and $ad-bc\ne0$.

Linear fractional transformations are biholomorphisms. If we write its coefficients as a matrix
$$
\left(
\begin{matrix}
a&b\\
c&d
\end{matrix}
\right)
$$
then the coefficient matrix of the inverse mapping is
$$
\left(
\begin{matrix}
d&-b\\
-c&a
\end{matrix}
\right)=\mathrm{diag}\{ad-bc,ad-bc\}\cdot
\left(
\begin{matrix}
a&b\\
c&d
\end{matrix}
\right)^{-1}.
$$
And the coefficient matrix of a composition of two linear fractional transformations is
$$
\left(
\begin{matrix}
Aa+Bc&Ab+Bd\\
Ca+Dc&Cb+Dd
\end{matrix}
\right)=
\left(
\begin{matrix}
A&B\\
C&D
\end{matrix}
\right)\cdot
\left(
\begin{matrix}
a&b\\
c&d
\end{matrix}
\right).
$$

> [!example] Special Cases
> (i) Translation: $\varphi(z)=z+b$;
> (ii) Dilation: $\varphi(z)=az\quad(0\ne a\in\mathbb R)$;
> (iii) Rotation: $\varphi(z)=e^{i\theta}z$;
> (iv) Inversion: $\varphi(z)=\frac{1}{z}$.

Every linear fractional transformation can be a composition of these special cases.

> [!note] Theorem 6.1
> A linear fractional transformation has at most two fixed points unless it is an identity transformation.

> [!hint] Definition 6.2
> Let $z_1$, $z_2$, $z_3$, $z_4$ be four distinct points in $\mathbb C_\infty$. Define their ***cross ratio*** by
> $$
> [z_1,z_2,z_3,z_4]=\frac{(z_1-z_2)(z_3-z_4)}{(z_1-z_4)(z_3-z_2)}.
> $$
> If some of them are infinity points, then consider the limit.

Cross ratios are also linear fractional transformations.

> [!example]
> Let $z_2$, $z_3$, $z_4$ be three distinct points in $\mathbb C_\infty$. Define:
> $$
> T(z)=[z,z_1,z_2,z_3].
> $$
> Then:
> $$
> \begin{align}
> T:\quad&\mathbb C\,\rightarrow\,\mathbb C\\
> &z_2\,\mapsto\,0\\
> &z_3\,\mapsto\,1\\
> &z_4\,\mapsto\,\infty
> \end{align}
> $$

> [!note] Theorem 6.2
> Cross ratio of any four distinct points $z_1$, $z_2$, $z_3$, $z_4$ is invariant under every linear fractional transformation $\varphi$, i.e.
> $$
> [z_1,z_2,z_3,z_4]=[\varphi(z_1),\varphi(z_2),\varphi(z_3),\varphi(z_4)].
> $$

> [!note] Theorem 6.3 (Automorphisms on Riemann Sphere)
> $$
> \mathrm{Aut}(\mathbb C_\infty)=\left\{\varphi(z)=\frac{az+b}{cz+d}\Bigg|ad-bc\ne0\right\}.
> $$

We consider a line is a circle that passes through the infinity point.

> [!note] Theorem 6.4
> Let $z_1$, $z_2$, $z_3$, $z_4$ be four distinct points in $\mathbb C_\infty$. Then $z_1$, $z_2$, $z_3$, $z_4$ are in the same circle (generalized) if and only if $[z_1,z_2,z_3,z_4]$ is real.

> [!note] Theorem 6.5
> Linear fractional transformations map circles to circles.

> [!note] Theorem 6.6
> Let $C$ be a circle and $z_2$, $z_3$, $z_4$ be three distinct points in $C$. Then $z$, $z^\star$ are symmetric w.r.t. $C$ if and only if
> $$
> [z^\star,z_2,z_3,z_4]=\overline{[z,z_2,z_3,z_4]}.
> $$

> [!note] Theorem 6.7
> Let $C$ be a circle and $z$, $z^\star$ be two distinct points which are symmetric w.r.t. $C$. $\varphi$ is a linear fractional transformation. Then $\varphi(z)$, $\varphi(z^\star)$ are two distinct points which are symmetric w.r.t. $\varphi(C)$.

> [!example] Big Circle Covering Small Circle
> Let $C_1$ be a big circle that contains another circle $C_2$. We find two points $\alpha$, $\beta$ on the line connecting the two centers, where $\alpha$ is inner, $\beta$ is outer and $\alpha$, $\beta$ are on the same side that are symmetric w.r.t. both $C_1$ and $C_2$. Then the domain surrounded by $C_1$ and $C_2$ is biholomorphic to an annulus under
> $$
> \varphi(z)=\frac{z-\alpha}{z-\beta}.
> $$

> [!example] Crescent Shaped Domain
> Let $C_1$ and $C_2$ be two intersecting circles. $C_1\cap C_2=\{\alpha,\beta\}$. Using $\varphi_1(z)=\frac{z-\alpha}{z-\beta}$, the domain is mapped to another domain that is surrounded by two straight lines. Then we use $\varphi_2(z)=z^\frac{\pi}{\theta}$ to expand the domain into a half plane so that we can use $\varphi_3(z)=e^{i\psi}z$ to rotate the domain to the upper half plane. Now we use the Cayley transform $\varphi_4(z)=\frac{z-i}{z+i}$ to map the domain to the open unit disc.

> [!hint] Definition 6.3
> Let $C$ be a circle and $z_2$, $z_3$, $z_4$ be three distinct points in $C$. Then we say the ordered triple $(z_2,z_3,z_4)$ defines an orientation of $C$.

> [!hint] Definition 6.4
> The left side of $C$ is $\{z\big|\mathrm{Im}[z,z_2,z_3,z_4]\gt0\}$.

> [!note] Theorem 6.8 (Orientation Principle)
> Let $C$ be a circle and $z_2$, $z_3$, $z_4$ be three distinct points in $C$. $\varphi$ is a linear fractional transformation. Then the orientation w.r.t. $(z_2,z_3,z_4)$ of $C$ is the same as the orientation w.r.t. $(\varphi(z_2),\varphi(z_3),\varphi(z_4))$ of $\varphi(C)$, which means the left side of $C$ corresponds to the left side of $\varphi(C)$.

> [!note] Theorem 6.9
> $\varphi(z)=\frac{az+b}{cz+d}:\mathbb R_\infty\rightarrow\mathbb R_\infty\iff$ We can choose $a,b,c,d\in\mathbb R$.

> [!note] Theorem 6.10
> $$
> \mathrm{Aut}(\Pi_+)=\left\{\varphi(z)=\frac{az+b}{cz+d}\Bigg|a,b,c,d\in\mathbb R,ad-bc\gt0\right\}.
> $$
