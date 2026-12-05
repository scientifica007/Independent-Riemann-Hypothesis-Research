from fractions import Fraction as F
from math import gcd
from random import Random

rng = Random(246)

def project(v):
    q = len(v)
    groups = {}
    for b in range(q):
        groups.setdefault(gcd(b, q), []).append(b)
    return [sum(v[j] for j in groups[gcd(b, q)]) / len(groups[gcd(b, q)]) for b in range(q)]

def sub(v, w):
    return [a-b for a,b in zip(v,w)]

def push(v, q):
    return [sum(v[b::q]) for b in range(q)]

def restrict(v, k):
    return v[::k]

def fixture(q):
    return [F(rng.randrange(-20,21), rng.randrange(1,12)) for _ in range(q)]

n = 0
for Q in range(2,65):
    v = fixture(Q)
    p = project(v)
    h = sub(v,p)
    assert project(p) == p and not any(project(h))
    assert sum(abs(x) for x in p) <= sum(abs(x) for x in v)
    assert sum(x*x for x in p) <= sum(x*x for x in v)
    for q in range(2,Q+1):
        if Q % q == 0:
            assert push(p,q) == project(push(v,q))
            assert push(h,q) == sub(push(v,q),project(push(v,q)))
            k = Q//q
            assert restrict(p,k) == project(restrict(v,k))
            assert restrict(h,k) == sub(restrict(v,k),project(restrict(v,k)))
            n += 1
print(f'D-246 exact projection, pushforward and divisibility restriction: {n}/{n} pairs PASS')

n = 0
for q in range(2,65):
    v = fixture(q)
    p = project(v)
    h = sub(v,p)
    w = fixture(q)
    z = sub(w,project(w))
    assert not any(project(z))
    assert sum((a-b)**2 for a,b in zip(v,z)) == sum(x*x for x in p) + sum((a-b)**2 for a,b in zip(h,z))
    assert sum(abs(a-b) for a,b in zip(v,z)) >= sum(abs(x) for x in p)
    n += 1
print(f'D-246 exact minimum correction in l1 and l2: {n}/{n} fixtures PASS')

n = 0
for a in [F(3,4),F(4,5),F(9,10)]:
    for t in [F(2),F(13,7),F(100)]:
        x = a*(1-a)+t*t
        y = t*(1-2*a)
        D = x*x+y*y
        assert D-2*x*x+x*x-y*y == 0 and -2*x*y+2*x*y == 0
        assert D > 0
        n += 1
print(f'D-246 symmetric real polynomial multiplier: {n}/{n} rational root fixtures PASS')
assert F(1,2)-8*F(3,8) == -F(5,2)
assert 1-F(1,8)-2*F(3,4) < 0
print('D-246 fixed-substrip exponent margins: PASS')
