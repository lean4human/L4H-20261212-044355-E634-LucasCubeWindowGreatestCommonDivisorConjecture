# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mbirika and Spilker’s conjecture on the greatest common divisor of consecutive Lucas cube sums

## Original statement

    For each positive even integer $k$, let
    $$
    C(k)=\gcd\left\{\sum_{i=1}^{k} L_{t+i}^{3} \;\middle|\; t\in\mathbb{Z}_{\ge 0}\right\},
    \qquad
    D(k)=\gcd\!\left(L_{k+1}^{3}-1,\, L_{k+2}^{3}-9\right).
    $$
    Here the greatest common divisor of the window sums is taken over every nonnegative shift, including zero. Does the following identity hold for every positive even integer $k$?
    $$
    C(k)=
    \begin{cases}
    D(k), & \text{if } 6\mid k,\\
    \tfrac12 D(k), & \text{if } 6\nmid k.
    \end{cases}
    $$
    The factor $\tfrac12$ denotes exact multiplication in the rational numbers.

## Source or original work

    aBa Mbirika and Jürgen Spilker, Greatest common divisors of sums of consecutive squares of generalized Fibonacci numbers, second arXiv version, revised January 13, 2023. The Lucas cube conjecture in Question Six dot One appears on page fourteen.

## Definitions and assumptions

    Let $(L_n)_{n\ge 0}$ be the Lucas sequence with $L_0=2$, $L_1=1$, and $L_{n+2}=L_{n+1}+L_n$ for every integer $n\ge 0$.
