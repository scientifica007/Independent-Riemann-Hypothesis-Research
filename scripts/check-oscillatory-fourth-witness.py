"""Strict interval witness for same-center fourth-radius improvement; not a Lean proof."""
from mpmath import iv

iv.dps = 45
s = iv.mpc(iv.mpf(51)/100, iv.mpf(239)/20)
sigma, N = s.real, 2

def z(n):
    return iv.exp(-s*iv.ln(n))

p = z(N)
V = sum(z(n) for n in range(1,N+1)) + N*p/(s-1) - p/2 + s*p/(12*N)
P = abs(s)*abs(s+1)*abs(s+2)
R = P/(48*(sigma+2))*iv.exp((-sigma-2)*iv.ln(N))
W = P*abs(s+3)/(384*(sigma+3))*iv.exp((-sigma-3)*iv.ln(N))
C = P/768*iv.exp((-sigma-3)*iv.ln(N))
J = W/2+C
assert J < abs(V) and abs(V) < R and abs(V) < W
for name, value in (("V", abs(V)), ("R", R), ("W", W), ("C", C), ("J", J), ("margin", abs(V)-J)):
    print(name, value)
