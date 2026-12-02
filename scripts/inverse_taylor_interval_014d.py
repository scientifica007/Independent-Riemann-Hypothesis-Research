"""014D bounded-height center-coefficient inverse calibration.
Run: python scripts/inverse_taylor_interval_014d.py
mpmath 1.3.0, no zero table. Proof and scope in Study 014D.
"""
import mpmath as m
from mpmath import iv, mp
import time
assert m.__version__=='1.3.0'
iv.dps=mp.dps=100
I=iv.mpf; C=iv.mpc
T=I(14); a=I(5)/4; R=I(37)/50; r=I(7)/10; q=r/R
N=128; K=220
s=C(a,T)
def exp_coeff(logn):
    a=[iv.exp(-s*logn)]
    for k in range(1,K+1): a.append(a[-1]*(-R*logn)/k)
    return a
z=[C(0) for _ in range(K+1)]
for n in range(1,N):
    e=exp_coeff(iv.ln(I(n)))
    for k in range(K+1): z[k]+=e[k]
e=exp_coeff(iv.ln(I(N)))
# N*exp(-s log N)/(s-1) by linear power series division
u=[]
for k in range(K+1):
    u.append((N*e[k]-(R*u[-1] if k else 0))/(s-1))
    z[k]+=u[k]+e[k]/2
p=[C(1)]
for j in range(6):
    p=[(p[k]*(s+j) if k<len(p) else C(0))+(R*p[k-1] if k else C(0)) for k in range(len(p)+1)]
    if j in (0,2,4):
        l=(j+2)//2
        c={1:I(1)/12,2:-I(1)/720,3:I(1)/30240}[l]*I(N)**(1-2*l)
        for k in range(K+1): z[k]+=c*sum((p[i]*e[k-i] for i in range(min(k,len(p)-1)+1)),C(0))
def midpoint(v):
    return mp.mpc(mp.mpf(v.real.mid._mpi_[0]),mp.mpf(v.imag.mid._mpi_[0]))
zz=list(map(midpoint,z))
pp=[1/zz[0]]
for k in range(1,K+1): pp.append(-sum(zz[i]*pp[k-i] for i in range(1,k+1))/zz[0])
# Choose finite decimal coefficients; correctness of approximate recurrence not relied on.
P=[C(mp.nstr(v.real,90),mp.nstr(v.imag,90)) for v in pp]
U=sum((abs(v) for v in P),I(0)); Ur=sum((abs(v)*q**k for k,v in enumerate(P)),I(0))
low=[]
for k in range(K+1):
    low.append(abs((1 if k==0 else 0)-sum((z[i]*P[k-i] for i in range(k+1)),C(0))))
L=sum(low,I(0)); Lr=sum((v*q**k for k,v in enumerate(low)),I(0))
E=(I(8)/720)*(T+7)**6 * I(N)**(-I(11)/2)/5
B=3*(T+2)
H=E*Ur+Lr+q**(K+1)*(1+(B+E)*U+L)
print('N',N,'K',K,'E',E,'U',U,'Ur',Ur,'L',L,'Lr',Lr,'tail',q**(K+1)*(1+(B+E)*U+L),'H',H, 'PASS',H.b<1)
assert H.b<1
assert (I(5)/4-I(14)/25)**2 + (I(1)/10)**2 < r*r
