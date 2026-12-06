from fractions import Fraction as F
from itertools import product

# Exact exponent budgets for the source-compatibility tests.
C=F(2,3); sigma=F(3,4); theta=F(7,10)
lo,hi=F(5,8),F(2,3)
assert lo*(1-sigma)==F(5,32)
assert hi*(1-sigma)==F(1,6)
assert theta>F(2,3)
assert 1-4*(1-theta)*hi==F(1,5)
assert 1-4*lo==-F(3,2)
assert 1-lo*(7*(1-theta)+sigma-1)==-F(5,32)
assert theta-sigma==-F(1,20)
assert 1-F(4,3)*hi==F(1,9)
assert 1-F(7,4)*lo==-F(3,32)
assert F(2,3)-sigma==-F(1,12)
assert (4-F(1,2))*(1-sigma)==F(7,8)
for K in (1,2,4,10,100):
    A=2+K
    assert C*K+2-A < 0
assert F(1,420)-F(1,1458)==F(173,102060)>F(1,840)
print('D-253 exact source-weight, inverse-resonance, Taylor and near-one margins: PASS')

# Discrete Abel summation: exact identity and sup-plus-variation bound.
count=0
for a in product((-2,0,3),repeat=4):
    for w in ((F(1),F(3,4),F(1,2),F(0)),(F(0),F(1,2),F(1,4),F(1)),(F(1,3),)*4):
        pref=[sum(a[:j+1]) for j in range(4)]
        direct=sum(F(x)*y for x,y in zip(a,w))
        abel=pref[-1]*w[-1]+sum(pref[j]*(w[j]-w[j+1]) for j in range(3))
        assert direct==abel
        assert abs(direct)<=max(map(abs,pref))*(abs(w[-1])+sum(abs(w[j]-w[j+1]) for j in range(3)))
        count+=1
print(f'D-253 exact Abel summation and variation bound: {count}/{count} fixtures PASS')

# Alternating log expansion: sixth-order lower and seventh-order upper.
count=0
for x in range(2,81):
    for u in range(x//2+1):
        y=F(u,x)
        def trunc(k):
            return sum(((-1)**(r+1)*y**r/r for r in range(1,k+1)),F(0))
        assert trunc(6)<=trunc(8)<=trunc(9)<=trunc(7)
        assert trunc(7)-trunc(6)==y**7/7
        count+=1
print(f'D-253 exact sixth-order Taylor brackets: {count}/{count} fixtures PASS')

# Sliding-window integration of a finite integer sequence, exact rational lengths.
# The weight of n is length([a,b] intersect [n-H,n])/H.
count=0
for a in (F(0), F(1,3), F(3,2)):
    for span in (F(1,4), F(1), F(7,2), F(5)):
        b=a+span
        for H in (F(1,2),F(1),F(5,3),F(3)):
            for n in range(-1,10):
                wt=max(F(0),min(b,F(n))-max(a,F(n)-H))/H
                assert 0<=wt<=1
                if a+H<=n<=b: assert wt==1
                if n<=a or n>=b+H: assert wt==0
                if wt!=int(a<n<=b):
                    assert a<n<a+H or b<n<b+H
                count+=1
print(f'D-253 exact sliding-window boundary weights: {count}/{count} fixtures PASS')
