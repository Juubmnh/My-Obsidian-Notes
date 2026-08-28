> [!hint] Definition 1.1
> Define the vector operations in Euclidean Space ($E^3$) as follows:
> (1) $\boldsymbol a\cdot\boldsymbol b:=|\boldsymbol a|\cdot|\boldsymbol b|\cos\angle(\boldsymbol a,\boldsymbol b)$;
> (2) $\boldsymbol a\times\boldsymbol b:=\boldsymbol c$ s.t. $\boldsymbol c\perp\boldsymbol a$, $\boldsymbol c\perp\boldsymbol b$ and $|\boldsymbol c|=|\boldsymbol a|\cdot|\boldsymbol b|\sin\angle(\boldsymbol a,\boldsymbol b)$;
> (3) (Scalar mixed product) $(\boldsymbol a,\boldsymbol b,\boldsymbol c):=\boldsymbol a\cdot(\boldsymbol b\times\boldsymbol c)$
> which represents the volume of a parallelepiped defined by three vectors;
> (4) (Vector mixed product) $\boldsymbol a\times(\boldsymbol b\times\boldsymbol c)$.

> [!help] Corollary
> As column vectors:
> (1) $\boldsymbol a\cdot\boldsymbol b=\boldsymbol a^T\boldsymbol b$;
> (2)
> $$
> \boldsymbol a\times\boldsymbol b=\left|\begin{matrix}
> \boldsymbol i&&\\
> \boldsymbol j&\boldsymbol{a}&\boldsymbol{b}\\
> \boldsymbol k&&
> \end{matrix}\right|;
> $$
> (3)
> $$
> (\boldsymbol a,\boldsymbol b,\boldsymbol c)=\left|\begin{matrix}
> &&\\
> \boldsymbol a&\boldsymbol b&\boldsymbol c\\
> &&
> \end{matrix}\right|;
> $$
> (4) (Lagrange triple product expansion) $\boldsymbol a\times(\boldsymbol b\times\boldsymbol c)=(\boldsymbol a\cdot\boldsymbol c)\boldsymbol b-(\boldsymbol a\cdot\boldsymbol b)\boldsymbol c$.

> [!hint] Definition 1.2
> A ***frame*** in $E^3$ is formed by a point $\boldsymbol p$ and three linearly independent vectors $\boldsymbol e_1,\boldsymbol e_2,\boldsymbol e_3$, which is denoted as $\{\boldsymbol p;\boldsymbol e_1,\boldsymbol e_2,\boldsymbol e_3\}$. If $\boldsymbol e_1,\boldsymbol e_2,\boldsymbol e_3$ are three unit vectors that are perpendicular to each other and form a right-handed system, then such a frame is called a ***right-handed unit orthogonal frame***, or orthogonal frame for short.

> [!help] Corollary
> The relation of coordinates in different Cartesian coordinates is presented as
> $$
> (x,y,z)^T=\boldsymbol a+A(\tilde x,\tilde y,\tilde z)^T
> $$
> where $\boldsymbol a$ is the coordinate of $\boldsymbol p$ under $\{\boldsymbol O;\boldsymbol i,\boldsymbol j,\boldsymbol k\}$, $A$ is the transition matrix from frame $\{\boldsymbol O;\boldsymbol i,\boldsymbol j,\boldsymbol k\}$ to $\{\boldsymbol p;\boldsymbol e_1,\boldsymbol e_2,\boldsymbol e_3\}$.

> [!note] Theorem 1.1
> The rigid body motion in $E^3$ transforms an orthogonal frame into an orthogonal frame. For any two orthogonal frames in $E^3$, there must be a rigid body motion in $E^3$ that transforms one into another.

> [!hint] Definition 1.3
> Differential properties of vector-valued functions are equivalent to differential properties of components.

> [!help] Corollary
> Let $\boldsymbol a(t)$ be a continuously differentiable vector function that is everywhere nonzero, then:
> (1) $|\boldsymbol a(t)|\equiv\boldsymbol{const}\iff \boldsymbol a'(t)\cdot\boldsymbol a(t)\equiv\boldsymbol0$;
> (2) $\boldsymbol a(t)$'s direction is fixed $\iff\boldsymbol a'(t)\times\boldsymbol a(t)\equiv\boldsymbol0$;
> (3) $\boldsymbol a(t)$ is perpendicular to a fixed direction $\iff (\boldsymbol a(t),\boldsymbol a'(t),\boldsymbol a''(t))\equiv\boldsymbol0$.
