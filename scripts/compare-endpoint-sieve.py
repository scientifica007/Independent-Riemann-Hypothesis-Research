"""Exploratory floating-point comparison; not certified interval arithmetic."""
import numpy as np

for sigma in [.501, .55, .7, .9, .99]:
    t = np.arange(0, 250, .025)
    s = sigma + 1j*t
    w = 2**(-s)
    total = np.zeros_like(s)
    approximations = {}
    sieve_only = endpoint_only = comparisons = 0
    for m in range(1, 401):
        total += m**(-s)
        b = total + m**(1-s)/(s-1) - .5*m**(-s)
        approximations[m] = b.copy()
        if m % 2:
            continue
        e = abs(s)*abs(s+1)/(8*(sigma+1))*m**(-sigma-1)
        B = b - w*approximations[m//2]
        u = abs(b)/e
        v = abs(B)/(2*e)
        sieve_only += int(np.count_nonzero((u<=1)&(v>1)))
        endpoint_only += int(np.count_nonzero((u>1)&(v<=1)))
        comparisons += len(t)
    print(sigma, sieve_only, endpoint_only, comparisons)
