#!/usr/bin/env python3
"""Offline finite group checks for D-244; no analytic proof validation."""
from collections import Counter
from fractions import Fraction as F
from math import gcd

def projection(q):
    units = [u for u in range(q) if gcd(u, q) == 1]
    return [[F(sum((u*a-b)%q==0 for u in units), len(units))
             for b in range(q)] for a in range(q)]

P = {q: projection(q) for q in range(2, 33)}
for q, p in P.items():
    assert all(p[a][b] == p[b][a] for a in range(q) for b in range(q))
    assert all(sum(p[a][j]*p[j][b] for j in range(q)) == p[a][b]
               for a in range(q) for b in range(q))
    assert sum(p[a][a] for a in range(q)) == sum(q%d==0 for d in range(1,q+1))
    for a in range(q):
        orbit = [b for b in range(q) if gcd(a,q)==gcd(b,q)]
        assert all(p[a][b] == (F(1,len(orbit)) if b in orbit else 0)
                   for b in range(q))
        for b in range(q):
            # Compare coefficients of formal q-th-root monomials, before
            # imposing cyclotomic relations; this is an exact sufficient test.
            left, right = Counter(), Counter()
            for j in range(q):
                left[(j*b)%q] += p[a][j]
                right[(a*j)%q] += p[j][b]
            assert left == right
print('D-244 orthogonal unit projections and Fourier commutation: 31/31 PASS')
count = 0
for Q, big in P.items():
    for q, small in P.items():
        if Q<=q or Q%q:
            continue
        for a in range(q):
            for b in range(Q):
                assert sum(big[j][b] for j in range(a,Q,q)) == small[a][b%q]
        count += 1
print(f'D-244 coherent residue pushforwards: {count}/{count} PASS')
assert F(5,8)/4 == F(5,32) and F(2,3)/4 == F(1,6)
assert 1+8*(F(1,2)-F(3,4)) == -1
assert 8*(1-2*F(3,4)) == -4
print('D-244 fixed-substrip and large-modulus rational margins: PASS')
print('LIMIT: finite identities and exponents only; no zeta/prime sum evaluation or Lean validation.')
