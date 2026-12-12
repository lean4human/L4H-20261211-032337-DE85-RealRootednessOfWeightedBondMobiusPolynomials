# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Real-rootedness of weighted bond Möbius polynomials

## Original statement

    Let $G$ be any finite simple graph with $n$ vertices and $k$ connected components. Define its weighted bond Möbius polynomial by
    $$
    \mu_G(t)=\sum_{\pi\in\operatorname{Max}(W\Pi_G)}
      \mu_{W\Pi_G}(\hat{0},\pi)\,t^{w(\pi)},
    $$
    where $w(\pi)$ is the sum of the block weights, $\hat{0}$ is the singleton partition with all weights zero, and $\mu_{W\Pi_G}$ is the incidence Möbius function. González D’León and Wachs conjecture that $(-1)^{n-k}\mu_G(t)$ is real-rooted. In other words, every complex zero of this polynomial is real.

## Source or original work

    Rafael S. González D’León and Michelle L. Wachs, Weighted Bond Posets and a New Chromatic Symmetric Function, arXiv:2608.08692v1 (2026). Conjecture 4.13, item 1, pages 26–27. Section 2 gives the definitions on pages 8–10.

## Definitions and assumptions

    An element of $W\Pi_G$ is a partition of the vertex set into blocks $B$ that induce connected subgraphs, with an integer weight $w_B$ satisfying $0\le w_B\le |B|-1$ on each block. The order is refinement with a condition on weights. If an upper block $B$ is the union of $\ell$ lower blocks $A_1,\ldots,A_\ell$, then its weight $v_B$ must satisfy
    $$
    0\le v_B-\sum_{i=1}^{\ell} w_{A_i}\le \ell-1.
    $$
    The maximal elements have the vertex sets of the connected components as their blocks, with all allowed choices of weights. The incidence Möbius values are defined by $\mu_P(x,x)=1$ and $\mu_P(x,y)=-\sum_{x\le z<y}\mu_P(x,z)$ when $x<y$. The graph may be disconnected.

## Source attribution

Authors: Rafael S. González D’León, Michelle L. Wachs

Location: ArXiv version one, Conjecture 4.13, item 1, pages 26–27. Definitions are in Section 2, pages 8–10.

González D’León and Wachs posed the conjecture and report the computer checks and established component classes on page 27. The paper credits Haglund and Zhang for the binomial-Eulerian case and cites work of Avila, Carrillo, and González D’León for the cycle case. González D’León 和 Wachs 提出猜想，并在第 27 页记载计算机核验及已证的连通分量类型。原文将二项欧拉多项式的实根性归功于 Haglund 和 Zhang，将圈图情形归于 Avila、Carrillo 和 González D’León 的工作。

Previous manuscript commit: `a228ce28af8e422f38a8783fc0af24c9cbe0036c`

## 中文题面

设 $G$ 为任意有限简单图，有 $n$ 个顶点和 $k$ 个连通分量。定义它的加权键莫比乌斯多项式为
$$
\mu_G(t)=\sum_{\pi\in\operatorname{Max}(W\Pi_G)}
  \mu_{W\Pi_G}(\hat{0},\pi)\,t^{w(\pi)}
$$
其中 $w(\pi)$ 是各块的权重之和，$\hat{0}$ 是各块均为单点且权重均为零的划分，$\mu_{W\Pi_G}$ 是该偏序集的关联莫比乌斯函数。González D’León 和 Wachs 猜想 $(-1)^{n-k}\mu_G(t)$ 只有实根，即它的每个复零点都是实数。
