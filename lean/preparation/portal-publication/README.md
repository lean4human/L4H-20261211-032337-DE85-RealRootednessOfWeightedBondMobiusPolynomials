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
