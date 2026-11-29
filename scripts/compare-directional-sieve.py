"""Directional comparison of actual finite centers; exploratory floating point."""
import numpy as np

for sigma in [.501, .55, .7, .9, .99]:
    t = np.arange(0, 250, .025)
    s = sigma + 1j*t
    w = 2**(-s)
    total = np.zeros_like(s)
    approximations = {}
    failures = triangle_misses = signed_misses = sieve_only = endpoint_only = 0
    max_signed = 0.0
    for m in range(1, 401):
        total += m**(-s)
        b = total + m**(1-s)/(s-1) - .5*m**(-s)
        approximations[m] = b.copy()
        if m % 2:
            continue
        e = abs(s)*abs(s+1)/(8*(sigma+1))*m**(-sigma-1)
        u = (1-w)*b/e
        v = w*(b-approximations[m//2])/e
        failed = abs(b)<=e
        sieve_pass = abs(b-w*approximations[m//2])>2*e
        triangle = abs(1-w)+abs(v)
        signed = abs(1-w)**2+abs(v)**2+2*(u*v.conj()).real
        missed = failed & (triangle>2)
        failures += int(np.count_nonzero(failed))
        triangle_misses += int(np.count_nonzero(missed))
        signed_misses += int(np.count_nonzero(missed & (signed>4)))
        sieve_only += int(np.count_nonzero(failed & sieve_pass))
        endpoint_only += int(np.count_nonzero(~failed & ~sieve_pass))
        if np.any(missed):
            max_signed = max(max_signed,float(signed[missed].max()))
    print(sigma, failures, triangle_misses, signed_misses,
          sieve_only, endpoint_only, max_signed)
