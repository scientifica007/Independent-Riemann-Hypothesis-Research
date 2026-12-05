#!/usr/bin/env python3
"""Offline exact finite algebra for D-245; no analytic proof validation."""
from fractions import Fraction as F
from itertools import product

# Gaussian rationals represented by (real, imaginary), no floating point.
Z = (F(0), F(0))
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def sub(a,b): return (a[0]-b[0],a[1]-b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(a,c): return (a[0]*c,a[1]*c)
def sq(a): return a[0]**2+a[1]**2
def total(xs):
    a=Z
    for x in xs: a=add(a,x)
    return a
def norm2(xs): return sum(map(sq,xs))
def joint(f,g,q):
    out={}
    for x,y in product(range(q),repeat=2):
        key=((x+y)%q,(x*y)%q)
        out[key]=add(out.get(key,Z),mul(f[x],g[y]))
    return out

def zero_sector(f,q):
    m=(q-1)//2
    g=f.copy(); g[0]=Z
    c=scale(total(g[1:]),F(1,q-1-m))
    for x in range(m+1,q): g[x]=sub(g[x],c)
    return g,c,m

counts=[0,0,0]
for q in (3,5,7,11,13,17,19,23,29,31):
    fibers={}
    for x,y in product(range(q),repeat=2):
        key=((x+y)%q,x*y%q)
        fibers.setdefault(key,[]).append((x,y))
    for (u,v),pairs in fibers.items():
        assert len(pairs) in (1,2)
        assert len(pairs)==1 if (u*u-4*v)%q==0 else len(pairs)==2
        assert all(sorted(pair)==sorted(pairs[0]) for pair in pairs)
    counts[0]+=1
    for k in range(1,5):
        f=[(F((x*k+2)%7-3,x+1),F((x+2*k)%5-2,x+2)) for x in range(q)]
        g,c,m=zero_sector(f,q)
        assert g[0]==Z and total(g[1:])==Z and g[1:m+1]==f[1:m+1]
        assert norm2(sub(a,b) for a,b in zip(f,g))==sq(f[0])+(q-1-m)*sq(c)
        for h in (f,g):
            j=joint(h,h,q)
            assert norm2(j.values())==2*norm2(h)**2-sum(sq(a)**2 for a in h)
            diag=total(z for (u,v),z in j.items() if (u*u-4*v)%q==0)
            assert diag==total(mul(a,a) for a in h)
            assert total(j.values())==mul(total(h),total(h))
            for u in range(q):
                assert total(z for (a,b),z in j.items() if a==u)==total(mul(h[x],h[(u-x)%q]) for x in range(q))
            for v in range(q):
                assert total(z for (a,b),z in j.items() if b==v)==total(mul(h[x],h[y]) for x,y in product(range(q),repeat=2) if x*y%q==v)
            for unit in (1,q-1):
                jj=joint([h[unit*x%q] for x in range(q)],[h[unit*x%q] for x in range(q)],q)
                assert all(z==j.get((unit*u%q,unit*unit*v%q),Z) for (u,v),z in jj.items())
        counts[1]+=1
        fg=joint(f,g,q)
        assert norm2(fg.values())<=2*norm2(f)*norm2(g)
        counts[2]+=1
assert counts==[10,40,40]
# An exact zero-sector example with nonzero signed diagonal.
f=[Z,(F(1),F(0)),(F(-1),F(0))]
j=joint(f,f,3)
assert total(j.values())==Z
assert total(z for (u,v),z in j.items() if (u*u-4*v)%3==0)==(F(2),F(0))
assert 1+8*(F(1,2)-F(3,4))==-1
assert F(1,2)-F(8,2)==-F(7,2)
assert 8*(1-2*F(3,4))==-4
print('D-245 sum/product fiber structure: 10/10 PASS')
print('D-245 Gaussian-rational joint/marginal/zero-sector fixtures: 40/40 PASS')
print('D-245 bilinear norm inequality fixtures: 40/40 PASS')
print('D-245 signed diagonal counterexample and rational margins: PASS')
print('LIMIT: finite algebra only; no numerical zeta evaluation or Lean validation.')
