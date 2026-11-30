"""Exploratory double-precision checks; not a rigorous numerical certificate."""
import math
import cmath

max_m = 10000
mu = [1]*(2*max_m+1)
mu[0] = 0
p = [True]*(2*max_m+1)
p[0] = p[1] = False
for q in range(2, 2*max_m+1):
    if p[q]:
        for k in range(q, 2*max_m+1, q):
            mu[k] *= -1
            if k != q:
                p[k] = False
        for k in range(q*q, 2*max_m+1, q*q):
            mu[k] = 0
s = .75+1000j
z = [0]+[cmath.exp(-s*math.log(n)) for n in range(1,2*max_m+1)]
Z = [0j]
for v in z[1:]:
    Z.append(Z[-1]+v)
for m in (10,100,1000,10000):
    def H(x):
        return sum(mu[d]*z[d]*Z[x//d] for d in range(1,m+1))
    D = sum(mu[d]*z[d] for d in range(m+1,2*m+1))
    E = abs(s)/s.real*sum(abs(mu[d])*(d*(m//d))**(-s.real) for d in range(1,m+1))
    lower = abs(s)/s.real*m**(1-s.real)/4
    sq = sum(abs(mu[d]) for d in range(1,m+1))
    err1, err2 = abs(H(m)-1), abs(H(2*m)-(1-D))
    assert err1 < 1e-9 and err2 < 1e-9 and E >= lower
    print(m,sq,err1,err2,E,lower)
