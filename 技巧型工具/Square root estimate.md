> [!note] Task
> Given a positive integer $N$. Define a sequence by
> $$S_n^2+2S_na_{n+1}=N,$$
> i.e.
> $$a_{n+1}=\frac{N-S_n^2}{2S_n}$$
> where
> $$a_0=\lfloor\sqrt N\rfloor.$$
> Solve
> $$\lim\limits_{n\to\infty}S_n.$$
> By the result, summarize a method to estimate square roots for positive integers.

Solution:
When $\lfloor\sqrt N\rfloor=\sqrt N$, $\{S_n\}$ is constant and the limit exists obviously. Now we assume that it is not this case.
$$
S_{n+1}-S_n=\frac{N-S_n^2}{2S_n},\quad S_{n+1}=\frac{S_n^2+N}{2S_n}.
$$
For $n$ = 1:
$$
S_0=a_0=\lfloor\sqrt N\rfloor\in(\sqrt N-1,\sqrt N),
$$
$$
S_1=\frac{S_0^2+N}{2S_0}=\frac12\left(S_0+\frac{N}{S_0}\right)\gt\sqrt N.
$$
Assume that $S_n\ge\sqrt N$ holds for $n=k\ge1$, then
$$
S_{k+1}=\frac{S_k^2+N}{2S_k}=\frac12\left(S_k+\frac{N}{S_k}\right)\gt\sqrt N.
$$
Therefore
$$
S_{n+1}-S_n=\frac{N-S_n^2}{2S_n}\lt0,
$$
i.e. $S_n$ monotonously decreases and has a lower bound, so the limit exists.
Denote the limit by $S$, then take the limit of the recurrence formula:
$$
S=\frac{S^2+N}{2S}\Rightarrow S=\sqrt N.
$$
Let
$$
T_n=S_n-\sqrt N\Rightarrow T_{n+1}=\frac{T_n^2}{2(T_n+\sqrt N)}.
$$
Estimate order (Alice):
$$
\frac{T_n}{T(n)}=\frac{T_{n+1}-T_n}{T(n+1)-T(n)}=\frac{f(T_n)-T_n}{T'(n)}=1\quad(n\to\infty).
$$
$$
\frac{\mathrm dT}{\mathrm dn}=f(T_n)-T_n,
$$
$$
n\sim\int_C^{T_n}\frac{\mathrm dx}{f(x)-x}=\int_C^{T_n}\frac{\mathrm dx}{\frac{x^2}{2(x+\sqrt N)}-x}\sim-2\log T_n,
$$
$$
T_n\sim e^{-n/2}.
$$

> [!help] Summary
> To estimate $\sqrt N$, we first get $S_0=\lfloor N\rfloor$.
> We assume that the offset for the real value is $a_n$, such that
> $$
> (S_n+a_{n+1})^2=N.
> $$
> Then we ignore $a_{n+1}^2$ and get an estimate.
> $$
> S_n^2+2S_na_{n+1}\approx N.
> $$
> Repeat the operation to get a higher precision.

When the function is $f(x)=x^2-N$, Newton's tangent method has the following form to get the zero point.
$$
x_{n+2}=\frac{x_nx_{n+1}+N}{x_n+x_{n+1}}-x_n+x_{n+1}
$$
