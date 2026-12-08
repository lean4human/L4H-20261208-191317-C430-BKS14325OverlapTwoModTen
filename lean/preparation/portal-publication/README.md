# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Modulo-ten congruence for overlap-2 packings of 14325 (Blitvić–Kammoun–Steingrímsson, §7 item 11)

## Original statement

    For every integer $j\ge 1$, let $A(j)$ count the permutations of $\{1,\ldots,3j+2\}$ with a consecutive occurrence of $14325$ starting at each position $1+3t$ for $0\le t<j$. Does the following formula hold for every such $j$?
    $$
    A(j)\bmod 10 =
    \begin{cases}
    1 & \text{if } j+1=2^k \text{ for some integer } k\ge 1,\\
    6 & \text{otherwise}.
    \end{cases}
    $$

## Source or original work

    Natasha Blitvić, Mohammed Slim Kammoun, and Einar Steingrímsson. Permutations, Pattern Covers, Posets and Positivity: Part I: Patterns and Posets. arXiv:2610.29846v1 (21 October 2026). §7, item 11, first assertion (printed and PDF p. 49). Definitions 2.2, 2.3 and 2.6 and Remark 2.7 specify the packing convention.

## Definitions and assumptions

    Use one-based positions. Write $p=(1,4,3,2,5)$. An occurrence in a prescribed window means that for every pair $a,b\in\{1,\ldots,5\}$, $\sigma_{3t+a}<\sigma_{3t+b}$ if and only if $p_a<p_b$. Successive prescribed windows overlap in two positions. Additional occurrences are allowed, and each qualifying permutation is counted once.
