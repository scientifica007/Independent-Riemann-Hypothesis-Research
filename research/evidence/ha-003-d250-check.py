from fractions import Fraction as F
from math import isqrt
from pathlib import Path
import hashlib

# The alternating Taylor bounds bracket log(1+y) for 0<=y<=1.
# Verify exact rational truncation ordering and the second derivative polynomial.
cases = 0
for x in range(2, 101):
    for u in range(x//2+1):
        y = F(u,x)
        def p(k):
            return sum(((-1)**(j+1)*y**j/j for j in range(1,k+1)), F(0))
        assert p(6) <= p(8) <= p(10) <= p(11) <= p(9) <= p(7) <= p(5)
        assert p(5)-p(6) == y**6/6
        assert -1 <= -1+2*y-3*y*y+4*y**3 <= -F(1,4)
        cases += 1
print(f'D-250 exact Taylor brackets and curvature: {cases}/{cases} fixtures PASS')

# floor(N^(2/3)) computed with integers, and clipped blocks partition the band.
count=0
for N in range(8, 513):
    B=isqrt(N*N)
    lo,hi=1,B+1
    while hi-lo>1:
        mid=(lo+hi)//2
        if mid**3<=N*N: lo=mid
        else: hi=mid
    L=lo
    assert L**3<=N*N<(L+1)**3
    blocks=[range(x,min(x+L,2*N+1)) for x in range(N,2*N+1,L)]
    assert [n for block in blocks for n in block]==list(range(N,2*N+1))
    assert all(0<=n-block.start<L and F(n-block.start,block.start)<=F(1,2) for block in blocks for n in block)
    count+=1
print(f'D-250 exact integer block partitions: {count}/{count} fixtures PASS')

# Normalized exponents at the lower and upper endpoints.
a,b=F(5,8),F(2,3)
assert 1-F(7,4)*a==-F(3,32)
assert F(13,84)+2*F(1,2688)-a/4==-F(1,1344)
assert F(1,3)+F(2,3)*F(5,8)==F(3,4)
assert F(1,3)+F(2,3)*(F(5,8)-F(1,64))==F(3,4)-F(1,96)
assert a/96>F(1,4096)
assert F(1,2)-F(3,4)*a==F(1,32)
assert F(1,2)-F(3,4)*b==0
assert F(7,12)*b-F(1,2)==-F(1,9)
assert a/2-F(1,128)==F(39,128)
assert a/4-F(1,1344)>0
print('D-250 exact normalization, Taylor error, benchmark and curvature margins: PASS')
