from fractions import Fraction as F
from math import gcd, lcm, isqrt
from itertools import product


def prime(p):
    return p >= 2 and all(p % k for k in range(2, isqrt(p)+1))


def factors(n):
    return [p for p in range(2,n+1) if n % p == 0 and prime(p)]


def mu(n):
    ps = factors(n)
    return 0 if any(n % (p*p) == 0 for p in ps) else (-1)**len(ps)


def prod(xs):
    result = F(1)
    for x in xs:
        result *= x
    return result


def nu(p,h):
    return 1 if h % p == 0 else 2


def g(d,h):
    assert mu(d) != 0
    return prod(F(nu(p,h),p) for p in factors(d))


def b(d,h):
    assert mu(d) != 0
    return prod(F(nu(p,h),p-nu(p,h)) for p in factors(d))


count = 0
for h in range(2,25,2):
    for R in (2,3,5,8,12,16,24):
        D = [d for d in range(1,R+1) if mu(d)]
        G = sum(b(d,h) for d in D)
        y = {r:F(mu(r))*b(r,h)/G for r in D}
        w = {d:sum(mu(r//d)*y[r] for r in D if r%d==0)/g(d,h) for d in D}
        assert w[1] == 1
        assert all(abs(x)<=1 for x in w.values())
        for r in D:
            assert y[r] == sum(w[d]*g(d,h) for d in D if d%r==0)
        Q = sum(w[d]*w[e]*g(lcm(d,e),h) for d in D for e in D)
        assert Q == 1/G
        assert Q == sum(y[r]**2/b(r,h) for r in D)
        for n in range(R+1, R+100):
            if prime(n) and prime(n+h):
                assert sum(w[d] for d in D if n*(n+h)%d==0) == 1
        # h=2 has baseline local multiplicities at every odd prime.
        K = prod(1+F(p,(p-2)*(p-1)) for p in factors(h) if p>2)
        assert sum(b(d,2) for d in D) <= K*G
        count += 1
print(f'D-249 exact two-prime Selberg weights, quadratic minimum, majorant and comparison: {count}/{count} fixtures PASS')

count=0
for h in range(2,21,2):
    for d in range(1,61):
        if mu(d):
            actual = sum(n*(n+h)%d==0 for n in range(d))
            assert actual == g(d,h)*d
            count+=1
print(f'D-249 exact CRT root counts: {count}/{count} fixtures PASS')

count=0
for L in (5,10,20,30,50,80):
    O=list(range(1,L+1,2)); H=sum(F(1,a) for a in O)
    good=sum(F(1,a*b0) for a in O for b0 in O if mu(a) and mu(b0) and gcd(a,b0)==1)
    assert good >= H*H/6
    count+=1
print(f'D-249 odd squarefree coprime harmonic lower bound: {count}/{count} fixtures PASS')

# Exact arithmetic of margins, including range T^5/8 <= N <= T^2/3.
c=F(1,128)
assert F(1,2)+F(5,2)*c-F(5,4)*F(5,8)==-F(67,256)
assert (F(2,3)-1)/2 == -F(1,6)
assert -F(1,8)+3*c == -F(13,128)
assert -F(13,128)<-F(1,16)
assert 4*c < F(5,8)-F(1,16)
assert F(1,2)*F(5,8)>F(1,16)
assert 3*(F(1,9)+F(1,6))==F(5,6)
print('D-249 exact derivative, sieve error and harmonic-union margins: PASS')
