#!/usr/bin/env python3
"""014Z-B3a exact integer Taylor/grid experiment. Not a Lean proof."""
from math import factorial
from fractions import Fraction as F
import json, hashlib
D=10**18
C=4512611027925
P2=1932022846636618564260061056
Q2=2787319779726827946846219975
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(k,a): return (k*a[0],k*a[1])
def lograt(u): return 2*sum(((u-1)/(u+1))**(2*j+1)/(2*j+1) for j in range(16))
def tay(a,b):
    p=s=(1,0); direct=(0,0)
    for j in range(24):
        direct=add(direct,scale((factorial(23)//factorial(j))*b**(23-j),p))
        if j<23:
            p=mul(p,a); s=add(scale((j+1)*b,s),p)
    assert s==direct
    q=factorial(23)*b**23
    g=tuple(x*D//q for x in s)
    assert all(k*q<=x*D<(k+1)*q for x,k in zip(s,g))
    return g
rows=[]
for n in range(1,129):
    k=n.bit_length()-1; d=2**k; a=n-d; b=n+d
    N=2*sum((C//(2*j+1))*a**(2*j+1)*b**(30-2*j) for j in range(16))
    Q=C*b**31
    P=k*P2*Q+Q2*N; B=512*Q2*Q
    assert F(P,Q2*Q)==k*lograt(F(2))+lograt(F(n,d))
    g=tay((-5*P,-56*P),B); initial=g
    # Cross-check against the original rational Taylor algorithm.
    w=(F(-5*P,B),F(-56*P,B)); p=(F(1),F(0)); t=(F(0),F(0))
    for j in range(24):
        t=add(t,scale(F(1,factorial(j)),p)); p=mul(p,w)
    assert tuple(x*D//1 for x in t)==initial
    for _ in range(7):
        u=mul(g,g); g=tuple(x//D for x in u)
        assert all(k*D<=x<(k+1)*D for x,k in zip(u,g))
    rows.append({"n":n,"initial":initial,"final":g})
assert tay((-1,-2),4)==(683461986410031898,-373376984889383342)
raw=(json.dumps(rows,separators=(',',':'))+'\n').encode()
print('PASS: 128 logarithm identities, 128 Taylor identities, 256 initial floor checks, 1792 square floor checks')
print('SHA256:',hashlib.sha256(raw).hexdigest())
print('Pilot:',tay((-1,-2),4))
