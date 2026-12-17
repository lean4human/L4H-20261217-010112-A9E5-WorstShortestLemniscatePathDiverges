# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s conjecture on divergence of the worst-case shortest path length to the unit circle

## Original statement

    For each $f\in\mathcal P_n$, let $L(f)$ be the infimum of the lengths of the rectifiable paths for $f$. Use $+\infty$ if there are no such paths. Define the worst-case value by
    $$
    S(n)=\sup_{f\in\mathcal P_n} L(f).
    $$
    Does $S(n)$ tend to $+\infty$ as $n\to\infty$? Equivalently, for every finite $B\ge 0$ there is a positive integer $N$ such that $S(n)>B$ for all $n\ge N$.

## Source or original work

    W. K. Hayman, “New problems,” Proceedings of the Symposium on Complex Analysis Canterbury 1973 (1974), Problem 4.22.

## Definitions and assumptions

    For a positive integer $n$, let $\mathcal P_n$ be the monic complex polynomials of degree $n$ whose roots lie in the closed unit disk. For $f\in\mathcal P_n$ put $E_f=\{z\in\mathbb C:|f(z)|\le 1\}$. A path for $f$ is a continuous map $\gamma:[0,1]\to E_f$ with $\gamma(0)=0$ and $|\gamma(1)|=1$. Its length $\ell(\gamma)$ is its Euclidean total variation, and the path is rectifiable when this length is finite.
