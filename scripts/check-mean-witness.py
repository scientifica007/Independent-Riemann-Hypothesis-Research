"""Numerical interval witness, not a Lean proof. Requires mpmath."""
from mpmath import iv
iv.dps = 45
s = iv.mpc(iv.mpf(11)/20, iv.mpf(123)/10)
sigma = s.real
n = 3
def p(k):
    return iv.exp(-s*iv.ln(k))
T = sum(p(k) for k in range(1,n+1)) + n*p(n)/(s-1) - p(n)/2
U = T+s*p(n)/(16*n)
V = T+s*p(n)/(12*n)
J = abs(s)*abs(s+1)/(8*(sigma+1))*iv.exp((-sigma-1)*iv.ln(n))
R = abs(s)*abs(s+1)*abs(s+2)/(48*(sigma+2))*iv.exp((-sigma-2)*iv.ln(n))
for ratio in (abs(U)/(J/2),abs(V)/R,R/(J/2)):
    print(ratio)
assert abs(U)<J/2 and abs(V)>R and R<J/2
