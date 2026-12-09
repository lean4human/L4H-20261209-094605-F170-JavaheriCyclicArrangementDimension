# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Javaheri’s cyclic arrangement conjecture on the largest valid dimension

## Original statement

    Let $a,b\ge 0$ be real with $a+b\ne 1$, and set $c=(a+b+1)/2$. A positive integer $n$ is valid for $(a,b)$ if every tuple $x_1,\dots,x_n\ge 0$ satisfies
    
    $$
    \left(\sum_{i=1}^{n}x_i\right)
    \left(\sum_{i=1}^{n}x_i^a x_{i+1}^b\right)
    \le \left(\sum_{i=1}^{n}x_i^c\right)^2 .
    $$
    
    Let $N(a,b)$ be the largest valid dimension, with the value $\infty$ if the valid dimensions are unbounded. Set
    
    $$
    N^*(a,b)=\max\left\{n\in\mathbb{Z}_{\ge 1}\mid
    n=1\ \text{or}\ (a+b-1)^2\le 8ab\sin^2\!\left(\frac{\pi}{n}\right)
    \right\}.
    $$
    
    Is $N(a,b)=N^*(a,b)$ for every such pair $(a,b)$?

## Source or original work

    Mohammad Javaheri, A new arrangement inequality (revised and extended version), arXiv:2610.33653v1 (2026). §1, p. 2, Conjecture 1.3. The threshold is defined in Theorem 1.2 on p. 2. Inequality (1.1) and the definition of N(a,b) are on p. 1.

## Definitions and assumptions

    The tuple is in its given cyclic order, with $x_{n+1}=x_1$. Zero exponents and zero coordinates are allowed, using $0^0=1$. Dimension $1$ is explicitly included in the set defining $N^*$.
