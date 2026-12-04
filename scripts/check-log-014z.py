#!/usr/bin/env python3
"""Exact integer logarithm data experiment; not a Lean certificate."""
from fractions import Fraction as F
from math import lcm
from pathlib import Path
import argparse, hashlib, json
C = lcm(*range(1,32,2))
assert C == 4512611027925
W = [C // (2*j+1) for j in range(16)]
assert all(w*(2*j+1)==C for j,w in enumerate(W))
def numerator(a,b):
    return sum(2*W[j]*a**(2*j+1)*b**(31-(2*j+1)) for j in range(16))
def ratio(n,d):
    a,b=n-d,n+d
    return numerator(a,b), C*b**31
def original(u):
    return 2*sum(((u-1)/(u+1))**(2*j+1)/(2*j+1) for j in range(16))
N2,D2=ratio(2,1)
assert F(N2,D2)==original(F(2))
rows=[]
for n in range(1,129):
    k=n.bit_length()-1; d=2**k
    N,Q=ratio(n,d)
    assert F(N,Q)==original(F(n,d))
    v=k*F(N2,D2)+F(N,Q)
    assert v==k*original(F(2))+original(F(n,d))
    rows.append({'n':n,'k':k,'d':d,'numerator':str(N),'denominator':str(Q),'log_numerator':str(v.numerator),'log_denominator':str(v.denominator)})
obj={'schema':'irhr.014z.log.v1','C':C,'weights':W,'log2_numerator':str(N2),'log2_denominator':str(D2),'rows':rows}
raw=(json.dumps(obj,separators=(',',':'))+'\n').encode()
digest=hashlib.sha256(raw).hexdigest()
assert digest=='915c3cad329985cefa2ed9177eed93a69616d797b65c61a8af31e299306294eb'
p=argparse.ArgumentParser(description=__doc__);p.add_argument('--output',default='irhr_014z_log.json');args=p.parse_args()
Path(args.output).write_bytes(raw)
print('PASS: 128 exact rational identities; independent computation, not formal verification')
print('C =',C,'log2=',N2,D2)
print('SHA256:',digest)
print('max numerator digits:',max(len(r['numerator']) for r in rows),'max denominator digits:',max(len(r['denominator']) for r in rows))
for n,d in [(2,1),(3,2),(5,4),(127,64),(128,128)]:
    print('pilot:',n,d,*ratio(n,d))
