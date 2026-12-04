#!/usr/bin/env python3
"""Independent exact Fraction reconstruction of the complete Lean exp table."""
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import hashlib, json, re

D=10**18
def mul(a,b):
    return a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0]
def lograt(u):
    return 2*sum(((u-1)/(u+1))**(2*j+1)/(2*j+1) for j in range(16))
def encode(a):
    return tuple(x*D//1 for x in a)
rows=[]
for n in range(1,129):
    k=n.bit_length()-1
    l=k*lograt(F(2))+lograt(F(n,2**k))
    w=(-F(5,512)*l,-F(14,128)*l)
    p=(F(1),F(0)); s=(F(0),F(0))
    for j in range(24):
        s=tuple(a+b/factorial(j) for a,b in zip(s,p))
        p=mul(p,w)
    initial=encode(s); g=initial
    for _ in range(7):
        a=tuple(F(x,D) for x in g)
        g=encode(mul(a,a))
    rows.append({'n':n,'initial':initial,'final':g})
source=(Path(__file__).resolve().parents[1]/'IRHR/ExponentialTable.lean').read_text(encoding='utf-8')
table=source.split('def expTablePair',1)[1].split('] : List GridComplex)',1)[0]
pairs=[tuple(map(int,m)) for m in re.findall(r'^    \((-?\d+), (-?\d+)\)',table,re.M)]
assert len(pairs)==128
assert pairs==[x['final'] for x in rows]
raw=(json.dumps(rows,separators=(',',':'))+'\n').encode()
digest=hashlib.sha256(raw).hexdigest()
assert digest=='211fe1c56f4f9ad75c634f93a0fa663a1ac616d7609533929411e123f2ef4628'
print('PASS: all 128 stored final pairs match independent rational algorithm')
print('SHA256:',digest)
