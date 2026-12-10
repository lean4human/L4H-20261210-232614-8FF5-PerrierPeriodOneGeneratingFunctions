# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Perrier’s conjecture on period-one generating functions

## Original statement

    For the period-one recurrence, define the shifted ordinary generating functions and their proposed common denominator by
    
    $$
    R_i(t)=\sum_{n\ge 0}r_i^{(n-1)}t^n\quad (1\le i\le k),
    \qquad
    D(t)=1-\sum_{j=1}^{k-1}m_jt^{k-j}-t^k.
    $$
    
    Prove both formulas as identities of formal power series in $K[[t]]$.
    
    $$
    \begin{aligned}
    R_1(t)&=\frac{1+\sum_{j=1}^{k-1}(a_j-m_j)t^{k-j}}{D(t)},\\
    R_k(t)&=\frac{t^{k-1}+\sum_{j=1}^{k-1}a_jt^{k-1-j}}{D(t)}.
    \end{aligned}
    $$
    
    The quotients are defined because $D(0)=1$. In Lean, each identity is expressed by multiplying by $D(t)$.

## Source or original work

    Rachel Perrier, Multidimensional Continued Fractions and Riordan Arrays. Enumerative Combinatorics and Applications 6(4), 2026. Section 5, printed pp. 14–15. The shifted-series convention is on pp. 8 and 12. DOI 10.54550/ECA2026V6S4R33.

## Definitions and assumptions

    Let $K$ be any commutative ring with identity and let $k\ge1$ be an integer. Choose $m_1,\ldots,m_{k-1},a_1,\ldots,a_{k-1}\in K$. The coefficients $m_j$ are fixed in time (period one). Let $r_i^{(n)}\in K$ for $1\le i\le k$ and integer $n\ge-1$ have initial values
    
    $$
    r_1^{(-1)}=1,\qquad r_{j+1}^{(-1)}=a_j\quad (1\le j\le k-1).
    $$
    
    and satisfy the recurrence
    
    $$
    r_1^{(n+1)}=r_k^{(n)},\qquad
    r_{j+1}^{(n+1)}=r_j^{(n)}+m_jr_k^{(n)}
    \quad(n\ge -1,\ 1\le j\le k-1).
    $$
    
    The initial vector and the recurrence determine a unique sequence. Sums with no terms are zero.
