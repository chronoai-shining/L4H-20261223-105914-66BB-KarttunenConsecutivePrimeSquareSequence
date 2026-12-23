# Squaring the integers with a consecutive block of distinct prime factors

## Original statement

Let $B$ consist of the positive integers with at least two distinct prime factors such that every prime strictly between any two of those factors also divides the integer. Let $S$ consist of the perfect squares in $B$. List $B$ and $S$ in increasing order, starting at index $1$, as $b(n)$ and $a(n)$ respectively.

Then $a(n)=b(n)^2$ for every $n\ge 1$. The sequence $a$ lists the intersection of the perfect squares with $B$.

Both the squares of products of two consecutive primes and the squares whose distinct prime factors are exactly two consecutive primes form subsequences of $a$. The latter may have larger even exponents.

## Source or original work

Antti Karttunen states the identity, intersection and both subsequence relations in A401378. The sequence of roots is Leroy Quet’s A066312. Vladimir Joseph Stephan Orlovsky contributed A166329 and Karttunen contributed A401377.

## Definitions and assumptions

Use positive integers. There must be at least two distinct prime divisors, with no prime missing between the least and the greatest. Multiplicities are unrestricted except that a square has even exponents.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Prime divisors of the divisor sum of a square with consecutive prime factors

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A401/A401378.seq

Paper 6b2b6e3e48baa47a9b8b3ac8 / 3 / root

SHA-256: d83e7d8795688900d1ed3f4279dd85d0733171427c21ad2eace3f44e4a0f7ddd

OEIS A401378, revision eleven, lines five, eight, thirteen to fifteen. Squaring, intersection and subsequences.

%N A401378 Square numbers, other than prime powers, whose distinct prime factors are consecutive primes.
%H A401378 Antti Karttunen, <a href="/A401378/b401378.txt">Table of n, a(n) for n = 1..10000</a>
%H A401378 <a href="/index/Pri#prime_indices">Index entries for sequences related to prime indices in the factorization of n</a>.
%F A401378 a(n) = A066312(n)^2.
%F A401378 Conjecture: A401379(a(n)) >= 2 for all n.
%o A401378 (PARI) A401378(n) = (A066312(n)^2);
%o A401378 (PARI) is_A401378(n) = if(omega(n)<2 || !issquare(n), 0, f=factor(n); ((primepi(f[#f~,1])-primepi(f[1,1])) == (omega(n)-1)));
%o A401378 (PARI) is_A401378(k) = if(!issquare(k), 0, my(f=factor(k)); if(#f~<2, 0, forprime(p=f[1,1],f[#f~,1],if(k%p, return(0))); (1)));
%Y A401378 Terms of A066312 squared.
%Y A401378 Intersection of A000290 and A066312.
%Y A401378 Subsequences: A166329, A401377.
