# Study 009 — Analytic identification of the Euler limit (Part A)
Date: 2026-11-28. Status: PAPER-PROVED; FV-009-01 submitted, formal verification pending.

## Question and dependency
Construct a single function L on D = {s : ℂ | Re(s)>0 and s≠1}, identify its local uniform limit property and prepare the analytic continuation argument. Dependency: Study 008, formally accepted at 58c12c347b7839878ad8681dfc44376e75b34742 (run 46190913149). No RH hypothesis or full Euler estimate for zeta is used.

## A. Definition and uniqueness
Use Classical.choose applied to the existence theorem of Study 008 for s in D. The resulting total Lean function eulerLimit is defined to be zero outside D solely as a convention; no convergence is asserted there. On D it satisfies A_N(s) → L(s) and |L(s)-A_N(s)| ≤ E_N(s) for N≥1. Hausdorff uniqueness gives equality with any other pointwise limit.

## B. Uniform majorant
For δ>0, N≥1, Re(s)≥δ, |s|≤R, we have |s|/Re(s)≤R/δ and N^{-Re(s)}≤N^{-δ} because N≥1. Both factors are nonnegative, so
E_N(s) ≤ (R/δ) N^{-δ}.
For any subset S of D satisfying these bounds, the right side tends to zero independently of s. Thus A_N converges uniformly to L on S. This does not assert uniform convergence on the entire punctured half-plane.

## C. Locally uniform convergence
For any x in D take δ=Re(x)/2 and R=|x|+1. The open neighborhood t = D ∩ {Re(s)>δ} ∩ {|s|<R} contains x and admits the uniform bound from B. D is open by continuity of the real part and exclusion of the closed singleton {1}. Hence convergence is locally uniform on D.

## Formal declarations
- euler_domain_open
- euler_limit_spec
- euler_limit_unique
- euler_uniform_budget
- corrected_approx_uniform_on
- corrected_approx_locally_uniform
Six declarations submitted in IRHR/EulerLimit.lean, not yet accepted.

## Sources and independence
Pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b: [Pow/Asymptotics](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Asymptotics.lean), [Pow/Real](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean), [MetricSpace/Pseudo/Basic](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Topology/MetricSpace/Pseudo/Basic.lean), [Topology/Order/OrderClosed](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Topology/Order/OrderClosed.lean). These are classical limit and continuity tools, pre-cutoff. No claimed modern proof or derivatives consulted.

## Remaining work
After acceptance, prove differentiability of A_N for N≥1 on D and use the pinned locally uniform limit theorem (eventual differentiability suffices), establish agreement with zeta for Re(s)>1, and apply the identity theorem on connected D. The equality L=ζ and the full Euler estimate remain OPEN in Lean. Neither RH nor a new nonvanishing bound is claimed.
