from fractions import Fraction as F

# The following are exact finite algebra checks, not numerical zeta tests.
C=F(2,3); I0=F(17,35); Imax=F(1,2)
eps=F(1,6); k0=C*I0-F(9,28)
loss=C*Imax*(eps*C)**2/6
k1=k0-loss; gate=F(1,840)
assert k0==F(1,420)
assert loss==F(1,1458)
assert k1>gate>0
assert F(3,5)<F(9,10)
assert C/4-F(1,2)<0
assert C/4-1<0
print(f'D-252 exact margins: original={k0}, smoothing_loss={loss}, smoothed={k1}, gate={gate}, gap={k1-gate} PASS')

# 015I: fixed positive disk margins, and the uniform three-circles
# exponent is strictly below 1 by continuity on this compact interval.
count=0
for j in range(251):
    d=F(1,4)+F(j,1000)
    beta=F(1,2)+d; distance=F(3,2)-2*d
    R1=distance+d/4; R2=distance+d/2; R3=distance+3*d/4
    assert F(1,2)<R1<R2<R3<2-beta
    assert min(R2-R1,R3-R2,2-beta-R3)>=F(1,16)
    assert distance+d/8<R1
    count+=1
print(f'D-252 exact reference disk margins: {count}/{count} fixtures PASS')

# Pair comparison with the near-side term discarded in the specified ranges.
# y=(x/delta)^2; at u=1 the zero-width near-side term is never evaluated.
def P(r,y):
    return r/(r*r+y)
count=0
for j in range(1,141):
    u=F(j,140)
    b,c=2-u,2+u; r=1+u
    for y in [F(0),F(1,100),F(1,4),F(1),F(4),F(100),F(10000)]:
        ref=P(b,y)+P(c,y)
        target=P(r,y)
        if u<=F(3,7):
            target+=P(1-u,y)
        assert target>=F(5,14)*ref
        count+=1
print(f'D-252 exact pair comparison: {count}/{count} fixtures PASS')

# Alternating-series brackets for sinc on 0<=x<=eps*C.
count=0
for j in range(201):
    x=eps*C*F(j,200)
    lower=1-x*x/6
    upper=lower+x**4/120
    tighter=upper-x**6/5040
    assert 0<lower<=tighter<=upper<=1
    assert lower>=1-(eps*C)**2/6
    count+=1
print(f'D-252 exact sinc Taylor brackets: {count}/{count} fixtures PASS')
