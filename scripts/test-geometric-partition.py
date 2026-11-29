"""Exploratory double-precision test, not interval arithmetic or a Lean proof."""
import math
import numpy as np

for t in (1000, 10000, 100000):
    s = .75 + 1j*t
    N, eps = 2*t, .1
    m, E = 1, 0.
    starts, lengths = [], []
    while m <= N:
        k = max(1, min(N-m+1, int(math.sqrt(6*eps*m**(s.real+2)/(N*abs(s))))))
        starts.append(m)
        lengths.append(k)
        E += m**(-s.real)*abs(s)*k*(k-1)*(2*k-1)/(12*m*m)
        m += k
    assert sum(lengths) == N and m == N+1
    assert E <= eps
    a = np.array(starts, dtype=float)
    k = np.array(lengths, dtype=float)
    G = np.exp(-s*np.log(a))*np.expm1(-s*k/a)/np.expm1(-s/a)
    B = np.exp(-s*np.log(np.arange(1,N+1,dtype=float))).sum()
    print(t, N, len(a), 1-len(a)/N, E, abs(B-G.sum()), int(k.max()))
