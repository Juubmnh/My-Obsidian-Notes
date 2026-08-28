> [!hint] Difinition 2.1 (Regular parametric curve)
> A ***regular parametric curve*** $\boldsymbol r(t)$ is a parametric curve that satisfies:
> (1) $\boldsymbol r(t)$ is differentiable at least three times consecutively;
> (2) Every point on $\boldsymbol r(t)$ is regular, i.e. $\forall t$: $\boldsymbol r'(t)\ne\boldsymbol0$.
> The direction in which the parameter increases is called the positive direction of the curve, i.e. the direction of $\boldsymbol r'(t)$.

> [!hint] Definition 2.2 (Parameter transformation)
> A valid ***parameter transformation*** should satisfies:
> (1) $t(u)$ is differentiable at least three times consecutively about $u$;
> (2) $\forall u$: $t'(u)\ne0$.
> If $t'(u)>0$ is always held, then the transformation is orientation-preserving.

The equivalent classes of regular parametric curves under (directed) parameter transformations are called (directed) regular curves.

> [!hint] Definition 2.3 (Arc length of curve)
> Let the parametric equation of a regular curve $C$ in $E^3$ be $\boldsymbol r=\boldsymbol r(t)$, $a\le t\le b$, then
> $$
> s:=\int_a^b|\boldsymbol r'(t)|\mathrm dt
> $$
> is an invariant of the curve, called the arc length of the curve.

> [!hint] Definition 2.4 (Arc length element)
> The following variable-limit integral
> $$
> s(t):=\int_a^t|\boldsymbol r'(t)|\mathrm dt
> $$
> is called the arc length parameter. And
> $$
> \mathrm ds=|\boldsymbol r'(t)|\mathrm dt
> $$
> is called the arc length element.

> [!note] Theorem 2.1
> $t$ is the arc length parameter $\iff|\boldsymbol r'(t)|\equiv1$.

When $s$ is the arc length parameter, $\boldsymbol\alpha(s):=\boldsymbol r'(s)$ is the unit tangent vector field of $\boldsymbol r(s)$.

---

> [!note] Theorem 2.2
> $$
> \lim\limits_{\Delta s\to0}\left|\frac{\Delta\theta}{\Delta s}\right|=\left|\frac{\mathrm d\alpha}{\mathrm ds}\right|.
> $$

> [!hint] Definition 2.5 (Curvature)
> $$
> \kappa(s)=\left|\frac{\mathrm d\alpha}{\mathrm ds}\right|=|\boldsymbol r''(s)|
> $$
> where $\displaystyle\frac{\mathrm d\alpha}{\mathrm ds}$ is called the ***curvature vector***.

> [!note] Theorem 2.3
> $C$ is a line $\iff\kappa(s)\equiv0$.

> [!hint] Definition 2.6 (Tangential image)
> $$
> \boldsymbol r=\boldsymbol\alpha(s).
> $$

From the expression of the arc length element of the tangential image
$$
\mathrm d\tilde s=\left|\frac{\mathrm d\alpha}{\mathrm ds}\right|,
$$
we have
$$
\kappa(s)=\frac{\mathrm d\tilde s}{\mathrm ds}.
$$

> [!hint] Definition 2.7
> When $\kappa(s)\ne0$, define the ***principal normal vector*** by
> $$
> \boldsymbol\alpha'(s)=\kappa(s)\boldsymbol\beta(s).
> $$
> The unit tangent vector and the principal normal vector uniquely determine the ***secondary normal vector***
> $$
>\boldsymbol\gamma(s):=\boldsymbol\alpha(s)\times\boldsymbol\beta(s).
> $$
> $\{\boldsymbol r(s);\boldsymbol\alpha(s),\boldsymbol\beta(s),\boldsymbol\gamma(s)\}$ becomes a orthogonal frame which is called a ***Frenet frame***.

> [!hint] Definition 2.8 (Torsion)
> $$
> \tau(s):=-\boldsymbol\gamma'(s)\cdot\boldsymbol\beta(s).
> $$

When $\tau(s)>0$, the curve passes through the osculation plane from bottom to top; when $\tau(s)<0$, the curve passes through the osculation plane from top to bottom.

> [!note] Theorem 2.4
> $C$ is a plane curve $\iff\tau(s)\equiv0$.

***Frenet formula***:
$$
\left(
\begin{matrix}
\boldsymbol\alpha'(s)\\
\boldsymbol\beta'(s)\\
\boldsymbol\gamma'(s)
\end{matrix}
\right)
=
\left(
\begin{matrix}
&\kappa(s)\\
-\kappa(s)&&\tau(s)\\
&\tau(s)
\end{matrix}
\right)
\left(
\begin{matrix}
\boldsymbol\alpha(s)\\
\boldsymbol\beta(s)\\
\boldsymbol\gamma(s)
\end{matrix}
\right).
$$
The Frenet frame $\{\boldsymbol r(s);\boldsymbol\alpha(s),\boldsymbol\beta(s),\boldsymbol\gamma(s)\}$ is essentially the result of the Schmidt orthogonalization of $\{\boldsymbol r(s);\boldsymbol r'(s),\boldsymbol r''(s),\boldsymbol r'''(s)\}$.


|     **Symbol**     |                  **$\boldsymbol\alpha(s)$**                   |                  **$\boldsymbol\beta(s)$**                   |                  **$\boldsymbol\gamma(s)$**                   |
| :----------------: | :-----------------------------------------------------------: | :----------------------------------------------------------: | :-----------------------------------------------------------: |
|      **Name**      |                        tangent vector                         |                   principal normal vector                    |                    secondary normal vector                    |
|   **Definition**   |              unit vector of $\boldsymbol r'(s)$               |             unit vector of $\boldsymbol r''(s)$              |        $\boldsymbol\alpha(s)\times\boldsymbol\beta(s)$        |
| **Line equation**  | $\boldsymbol r=\boldsymbol r(s)+\lambda\boldsymbol\alpha(s)$  | $\boldsymbol r=\boldsymbol r(s)+\lambda\boldsymbol\beta(s)$  | $\boldsymbol r=\boldsymbol r(s)+\lambda\boldsymbol\gamma(s)$  |
|     **Plane**      |                         normal plane                          |                        tangent plane                         |                       osculating plane                        |
| **Plane equation** | $(\boldsymbol r-\boldsymbol r(s))\cdot\boldsymbol\alpha(s)=0$ | $(\boldsymbol r-\boldsymbol r(s))\cdot\boldsymbol\beta(s)=0$ | $(\boldsymbol r-\boldsymbol r(s))\cdot\boldsymbol\gamma(s)=0$ |

> [!note] Theorem 2.5
> $C$ is a plane curve $\iff(\boldsymbol\alpha(s),\boldsymbol\beta(s),\boldsymbol\gamma(s))\equiv0$.

> [!note] Theorem 2.6
> Provided $\kappa(s)\ne0$ and $\tau(s)\ne0$, if $C$ is on a spherical surface, then
> $$
> \left(\frac{1}{\kappa(s)}\right)^2+\left(\frac{1}{\tau(s)}\frac{\mathrm d}{\mathrm ds}\left(\frac{1}{\kappa(s)}\right)\right)^2=const.
> $$

> [!note] Theorem 2.7 (Fundamental theorem of curve theory)
> Curvature and torsion are invariants of regular parametric curves under rigid body motion and parameter transformations.

---

> [!hint] Definition 2.9
> Standard expansion of curve $\boldsymbol r=\boldsymbol r(s)$ at $s=0$:
> $$
> \left\{\begin{align}
> &x=s-\frac{\kappa_0^2}{6}s^3+o(s^3),\\
> &y=\frac{\kappa_0}{2}s^2+\frac{\kappa_0'}{6}s^3+o(s^3),\\
> &z=\frac{\kappa_0\tau_0}{6}s^3+o(s^3).
> \end{align}\right.
> $$
> Its main part forms a new curve
> $$
> \boldsymbol{\tilde r}(s)=\left(s,\frac{\kappa_0}{2}s^2,\frac{\kappa_0\tau_0}{6}s^3\right)
> $$
> which reflects the shape of the original curve.

> [!hint] Definition 2.10 (Contact)
> Let $C_k:\boldsymbol r=\boldsymbol r_k(s_k)\ (k=1,2)$ be two curves and assume that $\boldsymbol r_1(p_0)=\boldsymbol r_2(q_0)$. Take $\boldsymbol r_1(p)$, $\boldsymbol r_2(q)$ s.t.
> $$
> \left|\int_{p_0}^{p}|\boldsymbol r_1'(s_1)|\mathrm ds_1\right|=\left|\int_{q_0}^{q}|\boldsymbol r_2'(s_2)|\mathrm ds_1\right|=\Delta s.
> $$
> If there exists
> $$
> N=\max\left\{n\ \bigg|\ \lim_{\Delta s\to0}\frac{|\boldsymbol r_1(p)-\boldsymbol r_2(q)|}{(\Delta s)^n}=0,\ n\in\mathbb N^*\right\},
> $$
> then we say the curves $C_1$ and $C_2$ have a contact of order $N$ at the intersection $\boldsymbol r_1(p_0)=\boldsymbol r_2(q_0)$.

> [!note] Theorem 2.8
> If the curves $\boldsymbol r_1(s)$ and $\boldsymbol r_2(s)$ both take $s$ as their arc length parameter and $\boldsymbol r_1(0)=\boldsymbol r_2(0)$, then the necessary and sufficient condition for them to have contact of order $N$ at $s=0$ is that
> $$
> N=\max\left\{n\ \bigg|\ \boldsymbol r_1^{(i)}(0)=\boldsymbol r_2^{(i)}(0)\ (\forall1\le i\le n),\ n\in\mathbb N^*\right\}.
> $$

> [!help] Corollary
> The necessary and sufficient condition for two intersecting regular curves to have contact of more than 2 orders at the intersection point is that the two curves have the same directed osculation plane and the same curvature.

|     **Object**     |                     **Circle of curvature**                     |                                                                                                                **Osculating sphere**                                                                                                                 |
| :----------------: | :-------------------------------------------------------------: | :--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------: |
|     **Centre**     | $\displaystyle{\boldsymbol r(s)+\boldsymbol\beta(s)/\kappa(s)}$ |                                                   $\displaystyle{\boldsymbol r(s)+\frac{1}{\kappa(s)}\boldsymbol\beta(s)+\frac{1}{\tau(s)}\left(\frac{1}{\kappa(s)}\right)'\boldsymbol\gamma(s)}$                                                    |
|     **Radius**     |                  $\displaystyle{1/\kappa(s)}$                   |                                                             $\displaystyle{\sqrt{\left(\frac{1}{\kappa(s)}\right)^2+\left(\frac{1}{\tau(s)}\left(\frac{1}{\kappa(s)}\right)'\right)^2}}$                                                             |
| **Tangency point** |                $\displaystyle{\boldsymbol r(s)}$                |                                                                                                          $\displaystyle{\boldsymbol r(s)}$                                                                                                           |
|    **Contact**     |                      $\displaystyle{\ge2}$                      |                                                                                                                $\displaystyle{\ge3}$                                                                                                                 |
|   **Properties**   |                 have the same osculating plane                  | the osculating sphere centre and curvature centre are on the curvature axis $\displaystyle{l:\boldsymbol r=\boldsymbol r(s)+\frac{1}{\kappa(s)}\boldsymbol\beta(s)+\lambda\boldsymbol\gamma(s)}$ and $\displaystyle{l\parallel\boldsymbol\gamma(s)}$ |

---

> [!hint] Definition 2.11 (Bertrand curve couple)
>If there is a correspondence between the curves $C_1$ and $C_2$ that do not coincide so that they have a common principal normal at each pair of corresponding points, the two curves are called ***Bertrand curve couple***, where each curve is called the ***partner curve*** of the other curve, or the ***conjugate curve***.

> [!note] Theorem 2.9
> If the curves $C_1$ and $C_2$ are Bertrand curve couple, then the distance between the corresponding points of $C_1$ and $C_2$ is constant, and the tangent lines of $C_1$ and $C_2$ are at a constant Angle.

> [!note] Theorem 2.10
> If neither the curvature $\kappa$ nor the torsion $\tau$ of the regular parametric curve $C$ is zero, then the necessary and sufficient condition for $C$ to have a conjugate curve is that there exists constants $\lambda\ne0$ and $\mu$ such that
> $$
> \lambda\kappa+\mu\tau=1.
> $$

> [!hint] Definition 2.12
> If there is a correspondence between the curves $C_1$ and $C_2$ such that the tangent line of the curve $C_1$ at any point is exactly the normal line of the curve $C_2$ at the corresponding point, then the curve $C_2$ is said to be the ***involute*** of $C_1$ and the curve $C_1$ is said to be the ***evolute*** of $C_2$.

|  **Curve**   |                                                                                  **Equation**                                                                                   |
| :----------: | :-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------: |
| **Involute** |                                                    $\displaystyle{\boldsymbol r=\boldsymbol r(s)+(c-s)\boldsymbol\alpha(s)}$                                                    |
| **Evolute**  | $\displaystyle{\boldsymbol r=\boldsymbol r(s)+\frac{1}{\kappa(s)}\boldsymbol\beta(s)-\frac{1}{\kappa(s)}\left(\tan\int\boldsymbol\tau(s)\mathrm ds\right)\boldsymbol\gamma(s)}$ |

---

> [!hint] Definition 2.13
> The ***relative normal vector*** of a regular parametric plane curve is defined by
> $$
>\boldsymbol\beta(s)=\left(\begin{matrix}0&-1\\1&0\\\end{matrix}\right)\boldsymbol\alpha(s).
> $$
> And
> $$
> \kappa_r(s):=\boldsymbol\alpha'(s)\cdot\boldsymbol\beta(s)=
> \left|\begin{matrix}
> x'(s)&y'(s)\\
> x''(s)&y''(s)
> \end{matrix}\right|
> $$
> is called the ***relative curvature*** of the plane curve.

(1) Curvature:
$$
\kappa(s)=|\kappa_r(s)|.
$$
(2) Frenet formula for plane curves:
$$
\left(
\begin{matrix}
\boldsymbol\alpha'(s)\\
\boldsymbol\beta'(s)
\end{matrix}
\right)
=
\left(
\begin{matrix}
&\kappa_r(s)\\
-\kappa_r(s)&
\end{matrix}
\right)
\left(
\begin{matrix}
\boldsymbol\alpha(s)\\
\boldsymbol\beta(s)
\end{matrix}
\right).
$$
(3) Curvature centre:
$$
\boldsymbol r(s)+\boldsymbol\beta(s)/\kappa(s).
$$
(4) Evolute equation:
$$
\boldsymbol r=\boldsymbol r(s)+\boldsymbol\beta(s)/\kappa(s).
$$
(5) Let $\boldsymbol\alpha(s)=(\cos\theta(s),\sin\theta(s))$, then
$$
\kappa_r(s)=\frac{\mathrm d\theta(s)}{\mathrm ds}.
$$
The fundamental theorem of curve theory becomes
$$
\theta(s)=\theta(s_0)+\int_{s_0}^{s}\kappa_r(s)\mathrm ds,
$$
$$
x(s)=x(s_0)+\int_{s_0}^{s}\cos\theta(s)\mathrm ds,
$$
$$
y(s)=y(s_0)+\int_{s_0}^{s}\sin\theta(s)\mathrm ds.
$$

> [!hint] Definition 2.14
> Define the rotation index for the (piecewise) continuously differentiable closed curve $C:\boldsymbol r=\boldsymbol r(s)\ (a\le s\le b)$ by
> $$
> i(C):=\frac{1}{2\pi}(\theta(b)-\theta(a)).
> $$

> [!note] Theorem 2.11 (Rotation index theorem)
> If $C$ is a (piecewise) continuously differentiable simple closed curve, then
> $$
> i(C)=\pm1.
> $$
