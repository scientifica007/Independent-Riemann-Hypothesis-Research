from fractions import Fraction as F
from math import gcd
from random import Random

# Exact residue projection and bounded, nonnegative rough-support model.
rng = Random(251)
count = 0
for M in (31, 64, 101, 137):
    for q in (1, 2, 3, 6, 10, 15, 30):
        for x in (101, 108, 129):
            z = [rng.choice([-1, 0, 1]) for _ in range(M)]
            groups = [[u for u in range(M) if (x+u)%q==r] for r in range(q)]
            phi = sum(gcd(r,q)==1 for r in range(q))
            b = F(q,phi)
            weights = [F(rng.randrange(0, 17), 3) if gcd(x+u,q)==1 else F(0) for u in range(M)]
            actual_mean = [F(0)]*M
            actual_model = [F(0)]*M
            model = [F(0)]*M
            baseline = [F(0)]*M
            projected = [F(0)]*M
            for r, idx in enumerate(groups):
                if not idx:
                    continue
                avg = F(sum(z[u] for u in idx),len(idx))
                a_r = sum(weights[u] for u in idx)/len(idx)
                for u in idx:
                    projected[u] = avg
                    actual_mean[u] = a_r
                    actual_model[u] = a_r*(1+(z[u]-avg)/2)
                    if gcd(r,q)==1:
                        baseline[u] = b
                        model[u] = b*(1+(z[u]-avg)/2)
                assert sum(model[u]-baseline[u] for u in idx)==0
                assert sum(z[u]-projected[u] for u in idx)==0
                assert sum(actual_model[u] for u in idx)==sum(weights[u] for u in idx)
            assert all(0<=a<=2*b for a in model)
            assert all(a==0 for u,a in enumerate(model) if gcd(x+u,q)>1)
            assert sum((model[u]-baseline[u])*z[u] for u in range(M)) == sum(baseline[u]*(z[u]-projected[u])**2/2 for u in range(M))
            assert all(0<=a<=2*b0 for a,b0 in zip(actual_model,actual_mean))
            assert sum((actual_model[u]-actual_mean[u])*z[u] for u in range(M)) == sum(actual_mean[u]*(z[u]-projected[u])**2/2 for u in range(M))
            count += 1
print(f'D-251 exact residue projection and rough-support model: {count}/{count} fixtures PASS')

# Coefficient nonresonance implication: rational positive coefficient c,
# allowed error e<c, rational approximation a/q then q>=1/(c+e).
count=0
for N in (64,125,216,512,1000,4096):
    L=int(round(N**(2/3)))
    while (L+1)**3<=N*N: L+=1
    while L**3>N*N: L-=1
    for x in (N, N+L, 2*N):
        t=N**2//2
        for r in (2,3,4):
            c=F(t,r*x**r); e=F(1,L**r)
            if e>=c: continue
            qmin=1/(c+e)
            for q in (1, 7, 31, max(1,int(qmin)), int(qmin)+1):
                a=(c*q).numerator//(c*q).denominator
                for k in (a,a+1):
                    if abs(c-F(k,q))<=e:
                        assert k>=1 and q>=qmin
            count+=1
print(f'D-251 exact rational coefficient separation: {count}/{count} fixtures PASS')

lo,hi=F(5,8),F(2,3); d=F(1,64)
assert 1-F(4,3)*hi==F(1,9)
assert 1-F(5,3)*lo==-F(1,24)
assert 4*lo-1==F(3,2)
assert d+F(1,2)-lo==-F(7,64)
assert hi/3-F(1,2)==-F(5,18)
assert d+F(1,2)-F(3,4)*lo==F(3,64)
assert d+F(1,2)-F(3,4)*hi==d
assert F(7,12)*hi-F(1,2)==-F(1,9)
assert lo-F(2,3)*lo-d>F(7,64)
assert d+F(1,2)-lo < 0
print('D-251 exact coefficient, progression and normalization margins: PASS')
