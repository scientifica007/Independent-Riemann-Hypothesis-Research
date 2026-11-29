"""Numerical interval witness, not a Lean proof. Requires mpmath."""
from mpmath import iv

iv.dps = 45
s = iv.mpc(iv.mpf(11)/20, iv.mpf(269)/20)
sigma = s.real
n = 8

def p(k):
    return iv.exp(-s*iv.ln(k))

def a(k):
    return sum(p(j) for j in range(1,k+1)) + k*p(k)/(s-1)

def b(k):
    return a(k)-p(k)/2

E = abs(s)/sigma*iv.exp(-sigma*iv.ln(n))
J = abs(s)*abs(s+1)/(8*(sigma+1))*iv.exp((-sigma-1)*iv.ln(n))
B = b(n)-p(2)*b(n//2)
U = b(n)+s*p(n)/n/16
ratios = [abs(a(n))/E, abs(b(n))/J, abs(B)/(2*J), abs(U)/(J/2)]
for ratio in ratios:
    print(ratio)
assert all(r.b < 1 for r in ratios[:3])
assert ratios[3].a > 1
