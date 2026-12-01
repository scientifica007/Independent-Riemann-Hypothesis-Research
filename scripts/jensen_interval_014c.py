"""014C bounded-height Jensen calibration, mpmath 1.3.0 interval arithmetic.

Run: python scripts/jensen_interval_014c.py
No zero tables or evaluation at a hypothetical zero. See Study 014C for
Euler–Maclaurin remainder and disk geometry. Not a Lean-checked computation.
"""
import sys
import mpmath
from mpmath import iv

assert mpmath.__version__ == "1.3.0"
iv.dps = 30
I = iv.mpf
N = 64
M = int(sys.argv[1]) if len(sys.argv) > 1 else 4096
assert M > 0
T = I(14)
b = I(1) / 2
A = I(3) / 4
r = I(4) / 5
logs = [iv.ln(I(n)) for n in range(1, N + 1)]
# Re(s)>=1/2, |s|<25; |s+j|<=30, 0<=j<=5; |periodic B6|<8.
err = (I(8) / 720) * I(30)**6 * I(N)**(-I(11) / 2) / 5


def zeta_em(s):
    x = sum((iv.exp(-s*l) for l in logs[:-1]), iv.mpc(0))
    ns = iv.exp(-s*logs[-1])
    x += N*ns/(s-1) + ns/2
    prod = s
    for k, c in [(1, I(1)/12), (2, -I(1)/720), (3, I(1)/30240)]:
        if k > 1:
            prod *= (s+2*k-3)*(s+2*k-2)
        x += c*prod*ns*I(N)**(1-2*k)
    return x


center = iv.mpc(b+A, T)
lo = abs(zeta_em(center)) - err
assert lo.a > 0
center_log = iv.ln(lo).a
upper = I(0)
for j in range(M):
    theta = 2*iv.pi*I([j, j+1])/M
    co = iv.cos(theta)
    si = iv.sin(theta)
    den = 1-2*r*co+r*r
    assert den.a > 0
    s = iv.mpc(b+A*(1-r*r)/den, T+2*A*r*si/den)
    ub = abs(zeta_em(s)) + err
    upper += iv.ln(ub).b/M

r0 = I(77)/100
threshold = iv.ln(r/r0)
result = upper-center_log
print('N', N, 'M', M, 'err', err, 'center lower log', center_log,
      'mean upper', upper, 'Jensen upper', result, 'threshold', threshold,
      'PASS', bool(result.b < threshold.a))
assert result.b < I(37)/1000
assert threshold.a > I(38)/1000
assert result.b < threshold.a
assert I(173)/293 < r0*r0
