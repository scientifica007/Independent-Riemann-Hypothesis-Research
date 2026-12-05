from fractions import Fraction as F
from random import Random
from math import gcd
from pathlib import Path

rng = Random(247)
# Work in Z[i][X]/(X^q-1), with exact integer real/imaginary pairs.
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def total(xs):
    z=(0,0)
    for x in xs: z=add(z,x)
    return z
def fixture(q): return [(rng.randrange(-5,6),rng.randrange(-5,6)) for _ in range(q)]
def conv(a,b):
    q=len(a)
    return [total(mul(a[m],b[(k-m)%q]) for m in range(q)) for k in range(q)]

# Exact coefficient at each character exponent in the Fourier integral;
# this is group-ring orthogonality, not floating point quadrature.
count=0
for q in (3,4,5,7,8,11,16,19,23):
    for _ in range(8):
        a,b,k=fixture(q),fixture(q),fixture(q)
        direct=total(mul(mul(a[m],b[n]),k[(m+n)%q]) for m in range(q) for n in range(q))
        assert direct==total(mul(x,y) for x,y in zip(conv(a,b),k))
        # Product of Fourier polynomials: A(X) B(X) K(X^-1).
        assert direct==conv(conv(a,b),[k[(-j)%q] for j in range(q)])[0]
        # Simultaneously keep sum and difference in a two-variable group ring.
        d=fixture(q)
        cells=[[(0,0) for _ in range(q)] for _ in range(q)]
        for m in range(q):
            for n in range(q):
                u,v=(m+n)%q,(n-m)%q
                cells[u][v]=add(cells[u][v],mul(a[m],b[n]))
        masked=total(mul(mul(mul(a[m],b[n]),k[(m+n)%q]),d[(n-m)%q]) for m in range(q) for n in range(q))
        assert masked==total(mul(mul(cells[u][v],k[u]),d[v]) for u in range(q) for v in range(q))
        count+=1
print(f'D-247 exact convolution and sum/difference mask identities: {count}/{count} fixtures PASS')

# Triangular mask is the autocorrelation of an interval (nonnegative Fourier density).
count=0
for q in range(4,40):
    for H in range(1,q//2+1):
        u=[int(j<H) for j in range(q)]
        c=[sum(u[j]*u[(j+h)%q] for j in range(q)) for h in range(q)]
        assert c==[max(0,H-min(h,q-h)) for h in range(q)]
        assert c[0]==H
        count+=1
print(f'D-247 exact triangular-mask autocorrelation: {count}/{count} cases PASS')

kappa=F(13,84); a=F(5,8); eps=F(1,2688)
assert kappa-a/4 == -F(1,672)
assert kappa+eps-a/4 == -F(1,896)
assert kappa+eps+F(1,2688)-a/4 == -F(1,1344)
assert 4*kappa == F(13,21)
assert F(1,2)-F(3,4)*(F(2,3)+F(1,48)) == -F(1,64)
# A unit-modulus N by N kernel has Frobenius norm squared N^2;
# the average squared singular value is N, hence op norm >= sqrt(N).
print('D-247 exact exponent margins and Frobenius lower-bound arithmetic: PASS')

# Rademacher second/fourth moments for complex unit entries, exhaustive small rows.
from itertools import product
count=0
for n in range(1,9):
    for _ in range(4):
        row=[rng.choice([(1,0),(-1,0),(0,1),(0,-1)]) for j in range(n)]
        vals=[]
        for signs in product((-1,1),repeat=n):
            x,y=total((sign*r,sign*i) for sign,(r,i) in zip(signs,row))
            vals.append(x*x+y*y)
        assert sum(vals)==n*2**n
        assert sum(x*x for x in vals)<=3*n*n*2**n
        count+=1
print(f'D-247 Rademacher second/fourth moment fixtures: {count}/{count} PASS')
