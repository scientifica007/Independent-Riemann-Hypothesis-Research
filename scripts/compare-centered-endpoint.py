"""Exploratory, non-rigorous fixed-cutoff comparison (NumPy)."""
import numpy as np

n = np.arange(1, 401)
t = np.arange(0, 250, .025)
for sigma in [.501, .55, .70, .90, .99]:
    s = sigma + 1j * t[:, None]
    p = np.exp(-s * np.log(n))
    a = np.cumsum(p, axis=1) + n*p/(s-1)
    b = a - p/2
    e = abs(s)/sigma * n**(-sigma)
    j = abs(s)*abs(s+1)/(8*(sigma+1)) * n**(-sigma-1)
    d = s*p/n/16
    u = b+d
    new = (abs(u) > j/2) & (abs(b) <= j) & (abs(a) <= e)
    sieve = b[:, 1::2] - np.exp(-s*np.log(2))*b[:, :200]
    extra = new[:, 1::2] & (abs(sieve) <= 2*j[:, 1::2])
    print(sigma, int(new.sum()), int(extra.sum()))
    if sigma == .55:
        i, h = 538, 7
        print("witness", t[i], n[h], abs(a[i,h])/e[i,h],
              abs(b[i,h])/j[i,h], abs(sieve[i,3])/(2*j[i,h]),
              abs(u[i,h])/(j[i,h]/2))
