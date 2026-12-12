# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanaoka and Konno’s conjecture on the scaling limit of the Riesz walk

## Original statement

    Let $X_t$ be the position at time $t$ of the half-line Riesz walk with initial state $\Psi_0=(1,0)^\mathsf{T}\delta_0$, defined below. Define the closed self-similar set
    
    $$
    K=\left\{1-\sum_{j=1}^{\infty}\frac{b_j}{4^j} : b_j\in\{0,1\}\text{ for every } j\ge1\right\}.
    $$
    
    Equivalently, $K=\frac13D+\frac23\subseteq[2/3,1]$, where $D$ is obtained from $[0,1]$ by deleting the middle two quarters of each interval at every stage and retaining the outer quarters.
    
    Prove that the laws of $X_{4^n}/4^n$, for positive integers $n$, converge weakly as $n\to\infty$ to a Borel probability measure $\nu$ on $\mathbb R$ with
    
    $$
    \nu(\{0\})=\frac14,\qquad \operatorname{supp}\nu=\{0\}\cup K.
    $$
    
    The convergence means that for every bounded continuous $f\colon\mathbb R\to\mathbb R$,
    
    $$
    \lim_{n\to\infty}\sum_{x=0}^{4^n}\mu_{4^n}(x)\,
     f\!\left(\frac{x}{4^n}\right)=\int_{\mathbb R}f\,d\nu.
    $$

## Source or original work

    Ryota Hanaoka and Norio Konno, Return probability and self-similarity of the Riesz walk, Quantum Information and Computation 21 (2021), 409–422. DOI 10.26421/QIC21.5-6-5. Section Four, Conjecture Four dot Three on PDF page twelve and the description of the self-similar set through page thirteen of the third arXiv version.

## Definitions and assumptions

    The walk is on $\mathbb Z_{\ge0}$. For the base-four Riesz measure, the moments $m_j$ for $j\in\mathbb Z$ are $m_0=1$ and $m_j=2^{-p}$ whenever $j=\sum_{i=1}^{p}\varepsilon_i4^{k_i}$ with $p\ge1$, $k_1>\cdots>k_p\ge1$ and $\varepsilon_i\in\{-1,1\}$. All other moments are zero. Define the Carathéodory and Schur series and the real Verblunsky coefficients by
    
    $$
    F(z)=1+2\sum_{j=1}^{\infty}m_jz^j,\qquad f_0(z)=\frac{F(z)-1}{z(F(z)+1)},\qquad
    \alpha_k=f_k(0),\qquad f_{k+1}(z)=\frac{f_k(z)-\alpha_k}{z(1-\alpha_k f_k(z))}\quad(k\ge0).
    $$
    
    The divisions by $z$ remove a zero constant term. Put $\rho_k=\sqrt{1-|\alpha_k|^2}$. For $x\ge0$ define $P_x$, use the boundary block $R_0$ at the origin, and for $x\ge1$ define $R_x$ and $Q_x$ by the following matrices.
    
    
    $$
    \begin{aligned}
     R_0&=\begin{pmatrix}\alpha_0&\rho_0\\ \rho_0\alpha_1&-\alpha_0\alpha_1\end{pmatrix},&
     P_x&=\begin{pmatrix}\rho_{2x}\rho_{2x+1}&-\alpha_{2x}\rho_{2x+1}\\0&0\end{pmatrix},\\
     R_x&=\begin{pmatrix}-\alpha_{2x-1}\alpha_{2x}&-\alpha_{2x-1}\rho_{2x}\\
      \rho_{2x}\alpha_{2x+1}&-\alpha_{2x}\alpha_{2x+1}\end{pmatrix},&
     Q_x&=\begin{pmatrix}0&0\\ \rho_{2x-1}\alpha_{2x}&\rho_{2x-1}\rho_{2x}\end{pmatrix}.
    \end{aligned}
    $$
    
    Writing the left and right amplitudes at site $x$ as the column $\Psi_t(x)=(\Psi_t^L(x),\Psi_t^R(x))^\mathsf{T}$, start with $(1,0)^\mathsf{T}$ at zero and the zero column elsewhere. For all integers $t,x\ge0$ the evolution is
    
    $$
    \Psi_{t+1}(x)=R_x\Psi_t(x)+P_{x-1}\Psi_t(x-1)+Q_{x+1}\Psi_t(x+1).
    $$
    
    Omit the $P_{x-1}$ term at $x=0$. The position law is $\mathbb P(X_t=x)=\mu_t(x)=|\Psi_t^L(x)|^2+|\Psi_t^R(x)|^2$. The transition moves by at most one site in each step, so the law is supported on the sites $0\le x\le t$.

## Source attribution

Authors: Ryota Hanaoka, Norio Konno

Location: Section Four, Conjecture Four dot Three on PDF page twelve and the description of the self-similar set through page thirteen of the third arXiv version.

Hanaoka and Konno posed the scaling limit conjecture and proved the return probability at the origin. Trureturing proved the finite-time block probability identity in the immediately preceding conjecture.

Previous manuscript commit: `f50f1675fca8c3f470a9a6b2ef987a9db40c016d`

## 中文题面

设 $X_t$ 是下述半直线 Riesz 游走在时刻 $t$ 的位置，初态为 $\Psi_0=(1,0)^\mathsf{T}\delta_0$。定义闭自相似集

$$
K=\left\{1-\sum_{j=1}^{\infty}\frac{b_j}{4^j} : b_j\in\{0,1\},\quad j\ge1\right\}.
$$

等价地，$K=\frac13D+\frac23\subseteq[2/3,1]$，其中 $D$ 从 $[0,1]$ 出发，每一步对当前每段区间四等分，保留外侧两个闭区间。

证明当正整数 $n\to\infty$ 时，$X_{4^n}/4^n$ 的分布弱收敛到 $\mathbb R$ 上的一个 Borel 概率测度 $\nu$，满足

$$
\nu(\{0\})=\frac14,\qquad \operatorname{supp}\nu=\{0\}\cup K.
$$

这里的弱收敛指对每个有界连续函数 $f\colon\mathbb R\to\mathbb R$，都有

$$
\lim_{n\to\infty}\sum_{x=0}^{4^n}\mu_{4^n}(x)\,
 f\!\left(\frac{x}{4^n}\right)=\int_{\mathbb R}f\,d\nu.
$$
