# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Benfield–Lippard Conjecture 5.4 on Infinite Fibers of Pisano Zero Counts

## Original statement

    Fix any pair of integers \((a,b)\) that falls under the printed case (vi) of Conjecture 5.3. Define the \((a,b)\)-Fibonacci sequence by
    \[
    F_0=0,\qquad F_1=1,\qquad F_{k+2}=aF_{k+1}+bF_k\quad(k\ge 0).
    \]
    
    For each integer \(m>1\), let \(p\) be the least positive shift for which some index \(s\ge 0\) satisfies \(F_{k+p}\equiv F_k\pmod m\) for all \(k\ge s\). The zero count in a block of length \(p\) at any such start is
    \[
    \omega_{(a,b)}(m)=\#\{k\in\mathbb{Z}:s\le k<s+p,\ F_k\equiv 0\pmod m\}.
    \]
    This count is independent of the valid start and equals zero when the block has no zero residues.
    
    For every natural number \(n\), are there infinitely many integers \(m>1\) with \(\omega_{(a,b)}(m)=n\)?

## Source or original work

    Brennan Benfield and Oliver Lippard, Connecting Zeros in Pisano Periods to Prime Factors of K-Fibonacci Numbers, arXiv:2407.20048v2 (30 January 2025), Section 5, p. 15, Conjecture 5.4.

## Definitions and assumptions

    Let \(a,b\in\mathbb{Z}\). Exclude a pair whenever it satisfies any of the following conditions.
    
    - \((a,b)\in\{(0,1),(1,0),(-1,-1),(-2,-1),(2,-1)\}\).
    - \((a,b)\in\{(-1,0),(1,-1),(0,-1)\}\). The original cases (i) and (ii) cover these three pairs at \(m=2\) and \(m>2\), respectively.
    - \(b=1\) and \(a\ne 0\).
    - \(b=-1\) and \(a\notin\{-2,-1,0,1,2\}\).
    - \(b\ne 1\), \(b\ne -1\), and \(|a|-|b|=1\).
