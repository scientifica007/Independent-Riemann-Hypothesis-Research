# Study 006 — Euler-corrected approximation and error budget
Date: 2026-11-28. Status: FORMAL-VERIFIED (analytic estimate completed in Study 009; see acceptance update). No novelty claim.

## Dependencies
Study 005 accepted at dcdc815ece7ec7e7e0b53687cc7318eab0f5e58e, run 46186201492. Pinned pre-announcement Mathlib, in particular [Integrals.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Integrals.lean) for integral_cpow. No Alpöge–Claude proof or derivative consulted.

## IRHR-006A — Classical analytic error (paper proof; formal OPEN)
For integer N≥1 and s≠1 with σ=Re(s)>0 put
A_N(s)=Σ_{n=1}^N n^{-s}+N^{1-s}/(s-1).
For K>N,
A_K(s)-A_N(s)=Σ_{n=N+1}^K (n^{-s}-∫_{n-1}^n x^{-s} dx).
This follows by integrating x^{-s} on [N,K].
On each cell, f(x)=x^{-s}, f'(x)=-s x^{-s-1}, so
|n^{-s}-∫_{n-1}^n x^{-s} dx|
≤ ∫_{n-1}^n ∫_x^n |s| t^{-σ-1} dt dx
≤ |s| ∫_{n-1}^n t^{-σ-1} dt.
Consequently |A_K-A_N|≤(|s|/σ)(N^{-σ}-K^{-σ}).
The bound implies local uniform Cauchy convergence on the connected open set {Re(s)>0} minus {1}: on a compact subset σ≥δ>0 and |s| is bounded. Each A_N is holomorphic there. The limit is holomorphic by local uniform convergence and equals ζ(s) for Re(s)>1 (ordinary series and vanishing correction). The identity theorem therefore identifies it with analytically continued ζ on the whole domain. Taking K→∞ gives
|ζ(s)-A_N(s)|≤E_N(s)=(|s|/σ)N^{-σ}.
The finite-cell norm estimate, local uniform convergence and analytic identity theorem application are NOT yet formalized here. This is a classical Euler-summation estimate, not an original theorem or a proof of RH.

## IRHR-006B — Exact corrected product (formal submitted)
Let B be the finite boundary sum of Study 005 and Q_N=N^{1-s}/(s-1). Then A_N M_M=1+B+Q_N M_M. Combining with the accepted pointwise certificate gives nonvanishing if an established error bound e≥|A_N-ζ| satisfies |B+Q_N M_M|+e|M_M|<1. The certificate theorem explicitly assumes the approximation error; it does NOT use the unverified analytic estimate as an axiom.

## IRHR-006C — Formal bridge
Five declarations submitted: integral of x^{-s} on a positive interval; exact corrected product; generic finite telescoping budget; transfer of a finite uniform error bound to a limit; conditional corrected Möbius certificate. The remaining analytical obligations are cell derivative/norm integral estimate, identification of the limit with zeta via holomorphicity and the identity theorem, then instantiation of the budget. Do not promote 006A to formal verification merely because these five declarations pass.

## Research bottleneck
Even granting the classical bound E_N, no inequality across the entire half-strip has been established. Increasing N shrinks E_N at fixed s, but does not independently control the corrected boundary residual or the mollifier norm. Next: close the analytic formalization and then assess how the choices of N and M affect the corrected residual. No global bound, no RH proof, no independent second kernel check claimed.

## Verification update
FV-006-02 passed at 6f596c1e8767b212c8879fc98c3eda159d5f0b98: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46188128111. Five bridge declarations accepted, all standard axioms only. Full Euler error estimate remains OPEN in Lean. Study 007 addresses the unit-cell estimate.

## FV-009-07 acceptance — 2026-11-28
Exact commit c252af2831af8af8f2437565ff2f7ac4ffc13315; [run 46195589543](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195589543), all 67 declarations passed strict build and axiom audit. Part D is FORMAL-VERIFIED, including riemann_zeta_euler_error_bound. This closes Study 009 and the analytic error obligation of Study 006. No nonvanishing is inferred. See [Study 010](010-certificate-attainability.md) for certificate feasibility.
