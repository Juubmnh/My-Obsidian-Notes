设 $A,B\in\mathcal C$，我们已经用 $\operatorname{Hom}(A,B)$ 表示范畴 $\mathcal C$ 中所有从 $A$ 到 $B$ 的态射类.
下面假定 $\mathcal C$ 是局部小的，即态射类能够构成一个集合.

现在我们要定义 $\operatorname{Hom}$ 在态射上的作用，使其成为一个函子.
我们先将 $\operatorname{Hom}$ 的其中一个位置留空，向另外一个位置填入固定对象 $X$，考察空位置的性质.

固定第一个位置，$\operatorname{Hom}(X,f)$ 是一个从 $\operatorname{Hom}(X,A)$ 到 $\operatorname{Hom}(X,B)$ 的映射，要使
$$
\operatorname{Hom}(X,f)\operatorname{Hom}(X,A)=\operatorname{Hom}(X,B)
$$
则 $\forall g: X\rightarrow A,\quad\operatorname{Hom}(X,f)g: X\rightarrow B$，我们可以定义
$$
\operatorname{Hom}(X,f)g:=f\circ g
$$
这样的函子称作**协变 Hom 函子**.

对于另外一个位置，要使上述关系成立，我们需要取 $f: B\rightarrow A$，才能使得
$$
\operatorname{Hom}(f,X)\operatorname{Hom}(A,X)=\operatorname{Hom}(B,X)
$$
并且有 $\forall g: A\rightarrow X$
$$
\operatorname{Hom}(f,X)g:=g\circ f
$$
这样的函子称作**逆变 Hom 函子**.

根据上述定义，$\forall f: A\rightarrow B$
$$
\begin{align}
&\operatorname{Hom}(A,h)\operatorname{Hom}(g,B)f=\operatorname{Hom}(A,h)(f\circ g)=h\circ(f\circ g)\\
&=(h\circ f)\circ g=\operatorname{Hom}(g,B)(h\circ f)=\operatorname{Hom}(g,B)\operatorname{Hom}(A,h)f
\end{align}
$$
即含有一个空位置的 $\operatorname{Hom}$ 函子交换.
于是我们可以定义**双变 Hom 函子**如下
$$
\begin{align}
&\operatorname{Hom}(\_,\_):\mathcal C^{op}\times\mathcal C\rightarrow\mathcal{Set}\\
&\operatorname{Hom}(g,h)f:=h\circ f\circ g
\end{align}
$$
其中 $h\circ f\circ g:g(A)\rightarrow A\rightarrow B\rightarrow h(B)$.
验证 $\operatorname{Hom}$ 满足函子的性质.
$$
\begin{align}
1.\quad&\operatorname{Hom}(id_A,id_B)\operatorname{Hom}(A,B)=\operatorname{Hom}(id_A(A),id_B(B))=\operatorname{Hom}(A,B)\\
2.\quad&\operatorname{Hom}(f_1\circ f_2,g_1\circ g_2)\operatorname{Hom}(A,B)=\operatorname{Hom}(f_1\circ f_2(A),g_1\circ g_2(B))\\
&=\operatorname{Hom}(f_1,g_1)\operatorname{Hom}(f_2(A),g_2(B))\\
&=\operatorname{Hom}(f_1,g_1)\circ\operatorname{Hom}(f_2,g_2)\operatorname{Hom}(A,B)
\end{align}
$$

现在我们可以展示 Yoneda 引理的内容了.
$$
\forall X\in\mathcal C,\forall F\in[\mathcal C,\mathcal{Set}]:[\mathcal C,\mathcal{Set}](\operatorname{Hom}(X,\_),F)\cong F(X)
$$
并且这个同构对 $X$ 和 $F$ 都是自然的.

记 $H(X,F):=\{\operatorname{Hom}(X,\_)\Rightarrow F\}$，任取 $\alpha\in H(X,F)$，我们能够得出如下图.
![[Yoneda 引理-1.jpg]]
我们要证明 $H(X,F)$ 与 $F(X)$ 中的元素一一对应.

令 $A=X$. 特别地，我们取 $id_X\in\operatorname{Hom}(X,X)$.
![[Yoneda 引理-2.jpg]]

作 Yoneda 变换
$$
\begin{align}
&\phi(\alpha)=\alpha_X(id_X)\\
&\psi(u)=(f\mapsto(Ff)u)
\end{align}
$$
根据 $\alpha$ 的自然性，容易证明 $\phi\circ\psi=id_{F(X)},\psi\circ\phi=id_{H(X,F)}$.
因此根据替换公理，$H(X,F)$ 是一个集合，$\phi$ 是一个双射.

设 $f: X\rightarrow Y$，用 $H(f,F)$ 表示逐个对自然变换进行横向拼接.
具体来说，任取 $\alpha\in H(X,F)$，其在映射 $H(f,F)$ 作用下的像为
$$
(H(f,F)(\alpha))(\_)=\beta(\_)=\alpha(\_\circ f)
$$
![[Yoneda 引理-3.png]]

接下来，固定 $F$，变动 $X$，求证 $\phi$ 对于 $X$ 是自然的，即证明下面的图交换.
![[Yoneda 引理-4.png]]

任取 $\alpha\in H(X,F)$，我们有
$$
\begin{align}
&(Ff)\circ\phi_X(\alpha)=(Ff)(\alpha_X(id_X))=\alpha_Y(f)\\
&=(H(f,F)(\alpha))_Y(id_Y)=\phi_Y\circ H(f,F)(\alpha)
\end{align}
$$

设 $\eta: F\Rightarrow G$，用 $H(X,\eta)$ 表示逐个对自然变换进行纵向拼接.
具体来说，任取 $\alpha\in H(X,F)$，其在映射 $H(X,\eta)$ 作用下的像为
$$
H(X,\eta)(\alpha)=\eta\circ\alpha
$$
![[Yoneda 引理-5.png]]

固定 $X$，变动 $F$，求证 $\phi$ 对于 $F$ 是自然的，即证明下面的图交换.
![[Yoneda 引理-6.png]]

任取 $\alpha\in H(X,F)$，我们有
$$
\eta_X\circ\phi_F(\alpha)=\eta_X\circ\alpha_X(id_X)=(H(X,\eta)(\alpha))_X(id_X)=\phi_G\circ H(X,\eta)(\alpha)
$$

证毕.

在 Haskell 中，Yoneda 引理可以表达如下.
```haskell
toYoneda :: (forall a. (x -> a) -> f a) -> f x
toYoneda alpha = alpha id

fromYoneda :: f x -> (forall a. (x -> a) -> f a)
fromYoneda u f = fmap f u
```
