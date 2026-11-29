"""Numerical interval witness for a finite block; not a Lean proof. Requires mpmath."""
from mpmath import iv

iv.dps = 45
s = iv.mpc(iv.mpf(11)/20, iv.mpf(15371)/5)
sigma = s.real
m, k = 1000, 10
N = m+k-1

def z(n):
    return iv.exp(-s*iv.ln(n))

anchor = sum(z(n) for n in range(1, m)) + N*z(N)/(s-1) - z(N)/2 + s*z(N)/(12*N)
w = iv.exp(-s/m)
G = z(m)*(1-w**k)/(1-w)
E = iv.exp(-sigma*iv.ln(m))*abs(s)*k*(k-1)*(2*k-1)/(12*m*m)
R = abs(s)*abs(s+1)*abs(s+2)/(48*(sigma+2))*iv.exp((-sigma-2)*iv.ln(N))
W = abs(s)*abs(s+1)*abs(s+2)*abs(s+3)/(384*(sigma+3))*iv.exp((-sigma-3)*iv.ln(N))
assert W < R
H = W
triangle = sum(iv.exp(-sigma*iv.ln(n)) for n in range(m, N+1))
B = sum(z(n) for n in range(m, N+1))
for name, value in (
    ("anchor", abs(anchor)), ("H", H), ("model", abs(G)),
    ("E", E), ("model_norm_bound", abs(G)+E), ("triangle", triangle),
    ("new_margin", abs(anchor+G)-H-E), ("old_margin", abs(anchor)-H-triangle),
):
    print(name, value)
assert abs(B-G) <= E
assert abs(anchor+G) > H+E
assert abs(anchor) <= H+triangle
