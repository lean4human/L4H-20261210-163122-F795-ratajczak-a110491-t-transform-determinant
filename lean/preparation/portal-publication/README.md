# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ratajczak’s T-transform determinant conjecture for OEIS A110491

## Original statement

    For each integer $n\ge 1$, let $M_n$ be the $n\times n$ integer matrix with entries indexed by $1\le i,j\le n$ and defined by
    
    $$
    (M_n)_{ij}=\begin{cases}
    b(2j), & i>j,\\
    b(i+j-1), & i\le j.
    \end{cases}
    $$
    
    Ratajczak conjectured that $\det(M_n)=a(n-1)$ for every $n\ge 1$.

## Source or original work

    Lechoslaw Ratajczak, OEIS A110491, COMMENTS, 4 August 2021. https://oeis.org/A110491

## Definitions and assumptions

    Let $b$ be OEIS A093178 on the positive integers. For each $r\ge 1$, set $b(r)=1$ if $r$ is even and $b(r)=r$ if $r$ is odd. Write $a$ for OEIS A110491, the integer sequence determined by
    
    $$
    a(0)=1,\qquad a(1)=2,\qquad
    a(m+2)=2a(m+1)+4(m+1)m\,a(m)\quad(m\ge 0).
    $$
