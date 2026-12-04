#!/usr/bin/env python3
"""Independent exact-rational 014Z experiment, not a Lean proof."""
from fractions import Fraction as F
from math import factorial
import json, hashlib, argparse
D=10**18; K=221
Z=(F(0),F(0)); O=(F(1),F(0))
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def neg(a): return (-a[0],-a[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(t,a): return (t*a[0],t*a[1])
def total(xs):
    a=Z
    for x in xs: a=add(a,x)
    return a
def encode(a): return tuple((x*D).__floor__() for x in a)
def decode(a): return tuple(F(x,D) for x in a)
def rnd(a): return decode(encode(a))
def lograt(u): return 2*sum(((u-1)/(u+1))**(2*j+1)/(2*j+1) for j in range(16))
def logn(n):
    k=n.bit_length()-1
    return k*lograt(F(2))+lograt(F(n,2**k))
def expbase(l):
    w=(-F(5,512)*l,-F(14,128)*l)
    p=O; t=Z
    for j in range(24):
        t=add(t,scale(F(1,factorial(j)),p));p=mul(p,w)
    t=rnd(t)
    for _ in range(7): t=rnd(mul(t,t))
    return t
def poly(a,b):
    return [total(mul(a[i],b[j-i]) for i in range(len(a)) if 0<=j-i<len(b))
            for j in range(len(a)+len(b)-1)]
rows=[]
for n in range(1,129):
    l=logn(n); a=[expbase(l)]; y=F(37,50)*l
    for j in range(1,K): a.append(rnd(scale(-y/j,a[-1])))
    rows.append(a)
U=(F(4,3137),F(-224,3137)); r=scale(-F(37,50),U); b=[U]
for j in range(1,K): b.append(mul(b[-1],r))
P=[[(F(5,4)+k,F(14)),(F(37,50),F(0))] for k in range(5)]
p3=poly(poly(P[0],P[1]),P[2]); p5=poly(poly(p3,P[3]),P[4])
B=[total([((F(1,2),F(0)) if j==0 else Z),
          scale(F(1,12*128),P[0][j]) if j<2 else Z,
          scale(-F(1,720*128**3),p3[j]) if j<4 else Z,
          scale(F(1,30240*128**5),p5[j])]) for j in range(6)]
A=[]
for j in range(K):
    a=total(row[j] for row in rows[:127])
    p=scale(128,total(mul(rows[127][i],b[j-i]) for i in range(j+1)))
    q=total(mul(rows[127][j-i],B[i]) for i in range(min(j+1,6)))
    A.append(encode(total([a,p,q])))
a0=decode(A[0]); den=a0[0]**2+a0[1]**2; assert den>0
inv=(a0[0]/den,-a0[1]/den); I=[encode(inv)]
for j in range(1,K):
    c=total(mul(A[i],I[j-i]) for i in range(1,j+1))
    I.append(encode(neg(mul(inv,scale(F(1,D*D),c)))))
res=[]
for j in range(K):
    c=total(mul(A[i],I[j-i]) for i in range(j+1))
    res.append((int((D*D if j==0 else 0)-c[0]),int(-c[1])))
l1=lambda a:abs(a[0])+abs(a[1])
mass=sum(map(l1,I)); worst=max(map(l1,res))
assert mass==73197024329532704704 and mass<=100*D
assert worst==873608409741845611 and worst<=10**28
out={'schema':'irhr.014z.grid.v1','D':D,'K':K,'a':A,'b':I,
     'inverse_l1_integer':mass,'residual_max_l1_integer':worst,
     'residual_max_index':max(range(K),key=lambda j:l1(res[j]))}
raw=(json.dumps(out,separators=(',',':'))+'\n').encode()
digest=hashlib.sha256(raw).hexdigest()
assert digest=='23ff5a568e99ebd7930b3f2834c46a5748a636f8bd69c17ea799a33ff8a44bc1'
ap=argparse.ArgumentParser(description=__doc__)
ap.add_argument('--output',default='irhr_014z_grid.json')
args=ap.parse_args()
with open(args.output,'wb') as f: f.write(raw)
print('PASS — independent exact-rational experiment, not formal certification')
print('inverse L1 numerator:',mass)
print('maximum residual L1 numerator:',worst,'index:',out['residual_max_index'])
print('SHA256:',digest)
