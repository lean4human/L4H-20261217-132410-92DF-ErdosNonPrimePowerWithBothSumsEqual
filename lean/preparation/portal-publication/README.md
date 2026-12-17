# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can a non-prime-power integer equal both its prime-power sum and its maximal coprime sum?

## Original statement

    For each positive integer $n$, let $f(n)$ be the sum, over the distinct prime divisors $p$ of $n$, of the largest power of $p$ at most $n$.
    
    $$
    f(n)=\sum_{\substack{p\mid n\\p\ \text{prime}}}p^{\lfloor\log_p n\rfloor}.
    $$
    
    Let $\mathcal{A}_n$ be the collection of sets $S$ of pairwise coprime integers $a$ with $2\le a\le n$ such that every prime divisor of each $a$ divides $n$. The empty set is allowed. Define
    
    $$
    F(n)=\max_{S\in\mathcal{A}_n}\sum_{a\in S}a.
    $$
    
    Does there exist a positive integer $n$ with at least two distinct prime divisors such that
    
    $$
    F(n)=f(n)=n\,?
    $$

## Source or original work

    Paul Erdős. On two unconventional number theoretic functions and on some related problems. Calcutta Mathematical Society, Diamond-cum-Platinum Jubilee Commemoration Volume, Part I (1984), pp. 113–121. Printed p. 115 (PDF p. 3), first question after the proof of Theorem 2, asking whether equations (7) and (8) can hold simultaneously. The author archive dates the work to 1984. The printed heading gives 1983.

## Definitions and assumptions

    An empty sum is zero, so $f(1)=F(1)=0$.
