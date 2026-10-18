设单峰函数 $h(x)$ 有极值 $h(x_0)=y_0$，并有二阶导数 $k$.

> [!hint] 二次抛物型
> $$
> P(x)=y_0+\frac{k}{2}(x-x_0)^2
> $$

$$
\begin{align}
P(x)=a\Rightarrow&\frac{k}{2}x^2-kx_0x+\frac{kx_0^2}{2}+y_0-a=0\\
&|x_1-x_2|=2\sqrt{\frac{2(a-y_0)}{k}}
\end{align}
$$

> [!hint] 对勾/双曲分式型
> $$
> P(x)=\frac{kx_0^2}{2}\left(\frac{x}{x_0}+\frac{x_0}{x}\right)+y_0-kx_0^2
> $$

$$
\begin{align}
P(x)=a\Rightarrow&\frac{kx_0}{2}x^2+(y_0-kx_0^2-a)x+\frac{kx_0^3}{2}=0\\
&x_1x_2=x_0^2
\end{align}
$$

> [!hint] 柯西/洛伦兹型分式（钟形衰减核，要求 $y_0k\ne0$）
> $$
> P(x)=\frac{y_0}{1-\frac{k}{2y_0}(x-x_0)^2}
> $$
> 分母恒正时单峰，分母不定时两次发散

$$
\begin{align}
P(x)=a\Rightarrow&\frac{ka}{2y_0}x^2-\frac{kx_0a}{y_0}x+y_0+\frac{kx_0^2a}{2y_0}-a=0\\
&|x_1-x_2|=2\sqrt{\frac{2y_0(a-y_0)}{ka}}
\end{align}
$$

> [!note] 插值函数与原函数的位置关系
> $$
> \begin{align}
> P(x)-h(x)\approx&\frac{P^{(3)}(x_0)-h^{(3)}(x_0)}{6}(x-x_0)^3\\
> +&\frac{P^{(4)}(x_0)-h^{(4)}(x_0)}{24}(x-x_0)^4
> \end{align}
> $$

若 $P^{(3)}(x_0)\ne h^{(3)}(x_0)$，则曲线相切并穿过.
若 $P^{(3)}(x_0)=h^{(3)}(x_0),P^{(4)}(x_0)\ne h^{(4)}(x_0)$，则严格上下包络.