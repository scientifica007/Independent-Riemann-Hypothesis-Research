"""Exact-integer exploratory checks of the CRT parity obstruction."""
from math import lcm, prod
for M in (10, 100, 1000, 10000):
    mu = [1] * (M + 1)
    mu[0] = 0
    prime = [True] * (M + 1)
    prime[:2] = [False, False]
    for p in range(2, M + 1):
        if prime[p]:
            for j in range(p, M + 1, p):
                mu[j] *= -1
                if j != p:
                    prime[j] = False
            for j in range(p * p, M + 1, p * p):
                mu[j] = 0
    S = [p for p in range(1, M + 1) if prime[p] and 2*p > M]
    SS = set(S)
    K = lcm(*(d for d in range(1, M + 1) if d not in SS))
    P = prod(S)
    a = K * ((-pow(K, -1, P)) % P) if P > 1 else 0
    x = K * P * (M + 1)
    y = x + a
    def parity(z):
        return sum(mu[d] * ((2*z//d) % 2) for d in range(1, M + 1))
    u, v = parity(x), parity(y)
    assert (u, v) == (0, -len(S))
    A = sum(mu)
    print(M, len(S), u, v, A, max(abs(2*u-A), abs(2*v-A)), x.bit_length(), y.bit_length())
