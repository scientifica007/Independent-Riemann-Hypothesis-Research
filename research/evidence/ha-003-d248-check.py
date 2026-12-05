from fractions import Fraction as F
from math import isqrt, gcd
from collections import defaultdict
from random import Random

# Exact prime-power support and prime-pair frequency uniqueness.
def prime(n):
    return n >= 2 and all(n % d for d in range(2,isqrt(n)+1))
def pps(n):
    if prime(n): return n,1
    for p in range(2,isqrt(n)+1):
        if prime(p) and n%p==0:
            q,k=n,0
            while q%p==0: q//=p; k+=1
            if q==1: return p,k
    return None
count=0
for N in range(3,251):
    ps=[p for p in range(N,2*N+1) if prime(p)]
    D={}
    for i,p in enumerate(ps):
        for q in ps[i:]:
            r=F(p*q,p+q)
            assert r.numerator==(p if p==q else p*q)
            assert r.denominator==(2 if p==q else p+q)
            assert r not in D
            D[r]=(p,q)
    R=sorted(D)
    assert all(b-a >= F(1,16*N*N) for a,b in zip(R,R[1:]))
    count+=1
print(f'D-248 exact prime-pair rational uniqueness and gap: {count}/{count} blocks PASS')

# Support split, symbolic weight 1 per nonzero von Mangoldt coefficient;
# phase labels are exact rational harmonic values, no transcendental evaluation.
count=0
for N in range(2,81):
    A=[n for n in range(N,2*N+1) if pps(n)]
    P=[n for n in A if prime(n)]
    Q=[n for n in A if not prime(n)]
    assert sorted(P+Q)==A and not set(P)&set(Q)
    def freq(a,b):
        v=defaultdict(int)
        for m in a:
            for n in b: v[F(m*n,m+n)]+=1
        return v
    D=freq(A,A); E=freq(P,P)
    for x,y in [(P,Q),(Q,P),(Q,Q)]:
        for k,v in freq(x,y).items(): E[k]+=v
    assert D==E
    count+=1
print(f'D-248 exact prime/proper-power support decomposition: {count}/{count} blocks PASS')

# If reciprocal sums are within delta/N, solve for y from x and a.
# Use a restricted small delta; all inequalities here are rational.
rng=Random(248)
count=0
for _ in range(12000):
    N=rng.randint(3,100)
    m,n,x,y=[rng.randint(N,2*N) for i in range(4)]
    a=F(m*n,m+n)
    d=abs(F(1,x)+F(1,y)-1/a)*N
    if d<=F(1,16):
        assert x-a>=F(N,8)
        f=a*x/(x-a)
        assert abs(y-f)<=16*N*d
        count+=1
assert count>0
print(f'D-248 exact reciprocal-level inversion: {count}/{count} near-pair fixtures PASS')

# Exponent and exceptional-measure margins (fixed eta=1/16 illustration).
k=F(13,84); eps=F(1,2688)
assert k+2*eps-F(5,32)==-F(1,1344)
assert F(1,2)-F(3,4)*F(11,16)==-F(1,64)
assert F(5,8)/3==F(5,24)
eta=F(1,16); v=min(eta,F(5,24)); c=v/4
assert -v+2*c==-v/2
assert 3-F(8,3)==F(1,3)
print('D-248 exact exponent and exceptional-measure margins: PASS')
