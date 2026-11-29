"""Numerical interval witness, not a Lean proof. Requires mpmath."""
from mpmath import iv
iv.dps = 45
s = iv.mpc(iv.mpf(11)/20, iv.mpf(281)/20)
sigma = s.real
n = 8
def p(k):
    return iv.exp(-s*iv.ln(k))
T = sum(p(k) for k in range(1,n+1)) + n*p(n)/(s-1) - p(n)/2
V = T + s*p(n)/(12*n)
R = abs(s)*abs(s+1)*abs(s+2)/(48*(sigma+2))*iv.exp((-sigma-2)*iv.ln(n))
W = abs(s)*abs(s+1)*abs(s+2)*abs(s+3)/(384*(sigma+3))*iv.exp((-sigma-3)*iv.ln(n))
for ratio in (abs(V)/R, abs(V)/W, W/R):
    print(ratio)
assert abs(V)<R and abs(V)>W
