#!/usr/bin/env python3
"""HA-003-R2 finite algebra/exponent checks. Standard library; offline.
These are retrospective finite checks, not analytic or formal proof validation."""
from fractions import Fraction as F
from itertools import product
from math import comb, gcd, prod

PRIMES = ((2,), (2, 3), (2, 3, 5))
def multiply(a, b):
    out = {}
    for m, c in a.items():
        for n, d in b.items():
            out[m*n] = out.get(m*n, 0) + c*d
    return {n:c for n,c in out.items() if c}

def rpoly(ps, k):
    r = {1:1}
    for p in ps:
        r = multiply(r, {p**j:(-1)**j*comb(k,j) for j in range(k+1)})
    return r

def wpoly(r):
    out = {}
    norm = sum(c*c for c in r.values())
    for m, c in r.items():
        for n, d in r.items():
            g = gcd(m,n)
            key = (m//g,n//g)
            out[key] = out.get(key,F(0)) + F(c*d,norm)
    return out

n239 = n240 = 0
for ps in PRIMES:
    P = prod(ps)
    for k in (1,2,3):
        R = rpoly(ps,k)
        W = wpoly(R)
        M = P**k
        assert W[(1,1)] == 1
        assert all(gcd(a,b)==1 and max(a,b)<=M for a,b in W)
        c = lambda j: F((-1)**abs(j)*comb(2*k,k+j),comb(2*k,k))
        D = sum(w/F(a*b) for (a,b),w in W.items())
        Euler = prod(1+2*sum(c(j)/p**j for j in range(1,k+1)) for p in ps)
        assert D == Euler and D > 0
        n239 += 1
        for X in (10,31,64):
            E = {1:1}
            for p in ps:
                E = multiply(E,{1:1,p:-1})
            DX = {n:1 for n in range(1,X+1)}
            B = {n:1 for n in DX if gcd(n,P)==1}
            ED = multiply(E,DX)
            H = {n:ED.get(n,0)-B.get(n,0) for n in ED.keys()|B.keys()}
            H = {n:h for n,h in H.items() if h}
            assert all(X<n<=X*P and abs(h)<=2**len(ps) for n,h in H.items())
            for n in range(1,X+1):
                assert ED.get(n,0)==int(gcd(n,P)==1)
            assert sum(v*v for v in R.values())==comb(2*k,k)**len(ps)
            for p in ps:
                assert W[(p,1)]==F(-k,k+1)
                assert 2+W[(p,1)]+W[(1,p)]==F(2,k+1)
            pairs=[a*n for a in R for n in B if n>1]
            assert len(pairs)==len(set(pairs))
            n240 += 1
assert (n239,n240)==(9,27)
print("D-239 finite reduced-ratio diagonal identities and positivity: 9/9 PASS")
print("D-240 finite cutoff/normalization/adjacent-correlation/injectivity: 27/27 PASS")
# Exact rational margins (each inequality is checked, not rounded).
kappa=F(139,896)
assert 2*kappa-F(5,16)==-F(1,448)
assert kappa-F(5,32)==-F(1,896)
assert (1+F(1,64)+F(3,32)-F(75,64))/2==-F(1,32)
assert -F(1,2)+F(9,32)*F(3,2)==-F(5,64)
assert F(9,16)*F(1,80)-F(1,128)==-F(1,1280)
assert F(1,128)/F(9,16)==F(1,72)
assert -1+F(15,8)/4==-F(17,32)<-F(1,2)
assert 1-F(27,32)==F(5,32)
assert F(15,16)/2==F(15,32)
assert F(9,16)-4*F(7,16)==-F(19,16)
assert -F(3,4)+F(1,16)==-F(11,16)
assert -1+F(15,128)==-F(113,128)<-F(3,4)
assert -1+F(15,64)==-F(49,64)<-F(3,4)
for a in (F(1,2),F(1,4),F(1,8),F(1,16)):
    b=a*a/100
    j=(2/a).__ceil__()
    e=b/2**j
    assert 2*b/5>e
    assert b<a/10 and e<=F(1,6400)
    assert F(9,2240)>3*e/4
    assert -3*e/4+e/4==-e/2
a=F(1,16)
e=a*a/100/2**32
assert e==F(1,109951162777600)
assert F(15,16)-2*a==F(13,16)>F(4,5)
assert F(15,16)-a==F(7,8)
assert F(5,4)-F(100,20)+F(1,20)<-2
print("D-236--242 listed exact rational margins: PASS")
print(f"D-242 epsilon = {e}")
print("LIMIT: finite identities and arithmetic margins only; no analytic proof or Lean validation.")
