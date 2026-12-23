# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Squaring the integers with a consecutive block of distinct prime factors

## Original statement

    Let $B$ consist of the positive integers with at least two distinct prime factors such that every prime strictly between any two of those factors also divides the integer. Let $S$ consist of the perfect squares in $B$. List $B$ and $S$ in increasing order, starting at index $1$, as $b(n)$ and $a(n)$ respectively.
    
    Then $a(n)=b(n)^2$ for every $n\ge 1$. The sequence $a$ lists the intersection of the perfect squares with $B$.
    
    Both the squares of products of two consecutive primes and the squares whose distinct prime factors are exactly two consecutive primes form subsequences of $a$. The latter may have larger even exponents.

## Source or original work

    Antti Karttunen states the identity, intersection and both subsequence relations in A401378. The sequence of roots is Leroy Quet’s A066312. Vladimir Joseph Stephan Orlovsky contributed A166329 and Karttunen contributed A401377.

## Definitions and assumptions

    Use positive integers. There must be at least two distinct prime divisors, with no prime missing between the least and the greatest. Multiplicities are unrestricted except that a square has even exponents.
