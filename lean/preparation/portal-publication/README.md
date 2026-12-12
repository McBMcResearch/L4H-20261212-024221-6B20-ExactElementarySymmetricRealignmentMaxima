# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact elementary symmetric maxima for realigned quantum states

## Original statement

    For all natural numbers $m,n,\ell$ with $2\le m\le n$ and $2\le\ell\le m^2$, determine both exact maxima
    $$
    \begin{aligned}
    B_\ell(m,n)&=\max_{\rho\in D_s(m,n)} f_\ell(s(R(\rho))),\\
    \widetilde B_\ell(m,n)&=\max_{\substack{\rho\in D(m,n)\\ \sum_{i=1}^{m^2}s_i(R(\rho))\le1}} f_\ell(s(R(\rho))).
    \end{aligned}
    $$
    Theorem 2.3 gives $\widetilde B_\ell(m,n)=f_\ell(\alpha,\beta,\ldots,\beta)$ with $\alpha=1/\sqrt{mn}$ and $\beta=(1-\alpha)/(m^2-1)$ when $m\le n\le m^3-m/2$. For $n\ge m^3$ it gives $\widetilde B_\ell(m,n)=\binom{m^2}{\ell}(1/m^2)^\ell$. Theorem 2.4 also gives $B_\ell(m,m)=\widetilde B_\ell(m,m)$ and hence the same exact value in equal dimensions.
    
    Give exact values for the cases left by these formulas, namely $B_\ell(m,n)$ for $m<n$ and $\widetilde B_\ell(m,n)$ for $m^3-m/2<n<m^3$. A complete solution must give formulas or an exact evaluation rule in terms of the parameters for both maxima. The Lean target checks that each proposed value is attained and bounds the corresponding objective on its full feasible set.

## Source or original work

    Problem One in Section One, page four, of A note on the realignment criterion by Chi-Kwong Li, Yiu-Tung Poon and Nung-Sing Sze, fixed arXiv version two, July 4, 2011. The paper attributes the question to C. Lupo, P. Aniello and A. Scardicchio, whose 2008 paper is reference ten.

## Definitions and assumptions

    Use the standard product basis on $\mathbb C^m\otimes\mathbb C^n$. Write $D(m,n)$ for the positive semidefinite complex matrices on this space with trace one. Write $D_s(m,n)$ for the separable states, the finite convex combinations of $\sigma\otimes\tau$ with $\sigma$ and $\tau$ local density matrices.
    
    For $\rho\in D(m,n)$, define $R(\rho)_{(i,j),(a,b)}=\rho_{(i,a),(j,b)}$. For an $m^2$ by $n^2$ matrix $A$, write $s(A)=(s_1(A),\ldots,s_{m^2}(A))$ for its singular values in nonincreasing order, including zeros and counting multiplicities. Their sum is its trace norm. For a real vector $s$ of this length, put
    $$
    f_\ell(s)=\sum_{1\le i_1<\cdots<i_\ell\le m^2}\prod_{j=1}^{\ell}s_{i_j}.
    $$
    The threshold $m^3-m/2$ uses ordinary division.
