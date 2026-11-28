# Study 008 — Telescoping approximation error and pointwise convergence
Date: 2026-11-28. Status: FORMAL-VERIFIED (eight stated declarations only).

## Dependencies
Study 007 verified at 6bf0e2f28bf21244499ed2be0e47ce25dc9912c4, run 46189370216. Pinned pre-cutoff Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, including Order/Interval/Finset/Nat.lean, Analysis/SpecialFunctions/Pow/Asymptotics.lean and Topology/MetricSpace/Cauchy.lean. No modern claimed proof or derivative consulted.

## IRHR-008A — Exact increment
For N≥1, s≠1, write A_N=Z_N+N^{1-s}/(s-1). The finite sum increases by (N+1)^{-s}, while the correction changes by minus the integral of x^{-s} on [N,N+1]. Thus
A_{N+1}-A_N=(N+1)^{-s}-∫_N^{N+1} x^{-s}dx.

## IRHR-008B — Accumulated budget
For σ=Re(s)>0 put E_N=|s| N^{-σ}/σ. Study 007 gives |A_{N+1}-A_N|≤E_N-E_{N+1}. Inductively, for K≥N≥1,
|A_K-A_N|≤E_N-E_K≤E_N.
The initial index must be positive. No claim at N=0.

## IRHR-008C — Pointwise Cauchy limit
For each s with Re(s)>0 and s≠1, E_N≥0 and E_N→0. The finite budget shows that A_N is Cauchy in the complete complex field. Its limit L(s) exists, uniquely by the Hausdorff property (uniqueness not separately formalized here), and satisfies |L(s)-A_N(s)|≤E_N for N≥1. The submitted Lean theorem asserts existence of a limit with the error estimate, not equality to zeta.

## Remaining analytic obligation
The equality L(s)=ζ(s) on the domain Re(s)>0, s≠1, still requires proof in Lean. The paper proof uses locally uniform convergence on this domain, holomorphicity of the approximants and the limit, agreement with the ordinary Dirichlet series for Re(s)>1, and the identity theorem on the connected punctured half-plane. A pointwise limit alone does not imply holomorphicity or identify it with ζ. No use of the full Euler estimate as an assumption of an unconditional theorem. Eight formal declarations accepted by FV-008-02. No novel mathematics or RH progress claim.

## Verification incident and correction
FV-008-01 (commit 16dc44698ebdd7e536ff58af6c8e80f596e83e03, [run 46189915537](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46189915537)) failed because the real-power limit theorem was incorrectly qualified with the Real namespace. The first five declarations reported permitted logical dependencies; the limit theorem and its two downstream declarations reported an elaboration-error dependency. No batch acceptance is recorded. FV-008-02 uses the root-qualified theorem in the pinned [Mathlib source](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Asymptotics.lean#L39-L42). No statement or audit change. The final source-repair commit must pass before Study 009 begins.

## FV-008-02 acceptance
Exact commit 58c12c347b7839878ad8681dfc44376e75b34742; [run 46190913149](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46190913149). Strict build and all 47 declaration reports passed the allowlist. The analytic identification is still open.
