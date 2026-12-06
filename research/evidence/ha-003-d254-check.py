from fractions import Fraction as F

C = F(2, 3)
a = F(1, 4096)
gate = F(1, 840)
kappa = F(1, 420) - F(1, 1458)
loss = a*C*C
assert kappa == F(173, 102060)
assert loss == F(1, 9216)
assert kappa - loss > gate
assert F(3)*(1-F(37,50))/(2-F(37,50)) == F(13,21) < F(9,10)
assert F(99,100)**2 > F(34,35)
print(f'D-254 exact strength-check margins: loss={loss}, retained={kappa-loss}, gap={kappa-loss-gate} PASS')

# Disk radii using d=max(delta,1/4) rather than delta itself.
count = 0
for j in range(241,501):
    delta = F(j,1000)
    d = max(delta,F(1,4))
    beta = F(1,2)+delta
    D = F(3,2)-2*d
    R1,R2,R3 = (D+k*d/4 for k in (1,2,3))
    assert F(1,2)<R1<R2<R3<2-beta
    assert R3-R2>=F(1,16) and D+d/8<R1
    count += 1
print(f'D-254 exact capped-damping disk geometry: {count}/{count} fixtures PASS')
