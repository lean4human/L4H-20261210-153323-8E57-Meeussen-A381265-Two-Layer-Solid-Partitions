# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Meeussen's conjecture on two-layer solid partitions with three cells in the second layer

## Original statement

    Prove Meeussen's conjecture that for every natural number $n\ge 3$, the number $a(n)$ of two-layer solid partitions with $n$ cells in the first layer and exactly three cells in the second satisfies
    $$
    a(n)=3\bigl(2P(n)-R(n)-2p(n)+1\bigr).
    $$

## Source or original work

    Wouter Meeussen, OEIS A381265 (18 February 2025), COMMENTS, the conjectured counting formula.

## Definitions and assumptions

    Use $\mathbb{N}=\{0,1,2,\ldots\}$. A plane partition of size $m$ is a lower set of $m$ cells in $\mathbb{N}^3$ ordered coordinatewise. In other words, if it contains $x$ and $y_i\le x_i$ for each coordinate $i$, then it contains $y$.
    
    A two-layer solid partition here is an ordered pair $(P_1,P_2)$ of plane partitions with $P_2\subseteq P_1$, $|P_1|=n$, and $|P_2|=3$. The index $n$ measures the first layer. The total number of cells is $n+3$.
    
    Write $P(n)$ for the number of all plane partitions of size $n$ (A000219), $R(n)$ for the number of these with at most two rows (A000990), and $p(n)$ for the number of ordinary integer partitions of $n$ (A000041). Taking the first coordinate as the row index, the row restriction means that each cell has first coordinate at most $1$. Interpret the subtractions in the identity in $\mathbb{Z}$.
