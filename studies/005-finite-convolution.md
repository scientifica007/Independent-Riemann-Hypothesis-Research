# Study 005 — Finite Dirichlet convolution and the truncation boundary
Date: 2026-11-28. Status: FORMAL-VERIFIED at dcdc815ece7ec7e7e0b53687cc7318eab0f5e58e. Classical identities, no novelty claim.

## Scope and provenance
Study 004 accepted at b4387593b2a4fb952cd1abb3f2595498e242bd2a, run 46185510559. Use only the pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, notably [ArithmeticFunction.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/NumberTheory/ArithmeticFunction.lean), [Divisors.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/NumberTheory/Divisors.lean) and [Pow/Complex.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Complex.lean). No post-cutoff proof or derivative consulted.

## IRHR-005A: Finite cancellation
For N,M≥1 define Z_N(s)=Σ_{a=1}^N a^{-s}, M_M(s)=Σ_{b=1}^M μ(b)b^{-s}. Define C_{N,M}(n)=Σ_{ab=n,1≤a≤N,1≤b≤M} μ(b).
For 1≤n≤min(N,M), every factor pair is present, so C_{N,M}(n)=Σ_{b|n}μ(b)=1 if n=1, else 0. If n>NM the sum is empty. No convergence hypothesis is needed.

## IRHR-005B: Exact boundary decomposition
For any multiplicative weight w with w(1)=1, the product of the two finite sums equals Σ_{1≤n≤NM} C_{N,M}(n)w(n). The low range cancels except n=1. In particular w(n)=n^{-s} for positive integers:
Z_N(s) M_M(s) = 1 + Σ_{min(N,M)<n≤NM} C_{N,M}(n)n^{-s}.
This uses only finite rearrangements, no interchange of infinite sums or assumption of RH.

## Example (paper illustration, not separately formalized)
N=M=2: Z=1+2^{-s}, M=1-2^{-s}; their product is 1-4^{-s}. C(2)=0, C(4)=-1. The boundary is not generally zero.

## IRHR-005C: Actual analytic bottleneck (OPEN)
The preceding equality alone does not estimate ζ(s), because Z_N(s) is not a convergent approximation of analytically continued ζ(s) in the critical half-strip. Euler summation suggests A_N(s)=Z_N(s)+N^{1-s}/(s-1), for Re(s)>0, s≠1, with an additional controlled remainder. Combining the formal product identity with the Study 004 certificate would require bounding
|Σ_{min(N,M)<n≤NM} C(n)n^{-s} + (N^{1-s}/(s-1)) M_M(s)| + E_N(s)|M_M(s)| < 1.
No such bound is asserted here, and the Euler approximation/error is not yet formalized in this batch. The two terms within the absolute value may cancel; treating them separately by absolute values may lose the needed information. Next: establish a rigorous corrected approximation and error bound, then test the actual residual, including parameter dependence. A finite grid cannot prove RH.

## Formal gate
Seven declarations in IRHR/FiniteConvolution.lean; CI and axiom audit passed: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46186201492. Exact finite identity is the claimed formal target, not any infinite limit or analytic bound.

## Verification incident
FV-005-01 failed on two tactic rewrites (see research/register.md). FV-005-02 corrects proof scripts only; no statement has been weakened. FV-005-02 passed; the seven finite identities are accepted.
