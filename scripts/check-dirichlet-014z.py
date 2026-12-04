#!/usr/bin/env python3
"""Independent exact Fraction reconstruction and integer recurrence comparison."""
from fractions import Fraction as F
from math import factorial
import hashlib, json

D=10**18
def mul(a,b):
    return a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0]
def lograt(u):
    return 2*sum(((u-1)/(u+1))**(2*j+1)/(2*j+1) for j in range(16))
def encode(a):
    return tuple(x*D//1 for x in a)
rows=[]; sums=[[0,0] for _ in range(221)]
for n in range(1,129):
    k=n.bit_length()-1
    l=k*lograt(F(2))+lograt(F(n,2**k))
    w=(-F(5,512)*l,-F(14,128)*l)
    p=(F(1),F(0)); s=(F(0),F(0))
    for j in range(24):
        s=tuple(a+b/factorial(j) for a,b in zip(s,p))
        p=mul(p,w)
    g=encode(s)
    for _ in range(7):
        g=encode(mul(tuple(F(x,D) for x in g),tuple(F(x,D) for x in g)))
    y=F(37,50)*l; row=[g]
    for j in range(1,221):
        h=tuple(-y.numerator*x//(y.denominator*j) for x in g)
        g=encode(tuple(-y*F(x,D)/j for x in g))
        assert h==g
        row.append(g)
    rows.append(row)
    if n<=127:
        for j,g in enumerate(row):
            sums[j]=[sums[j][i]+g[i] for i in range(2)]
raw=(json.dumps({'rows':rows,'sums':sums},separators=(',',':'))+'\n').encode()
digest=hashlib.sha256(raw).hexdigest()
assert digest=='a9465d4cc395c75a3bb496909eec1612bbe824c3dfdf5bacdf1ce95ad40c498d'
print('PASS: 28288 complex coefficients, 28160 exact recurrence steps, 221 sums')
print('SHA256:',digest)
