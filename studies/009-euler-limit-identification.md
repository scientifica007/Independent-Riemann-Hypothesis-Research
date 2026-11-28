# Study 009 — Analytic identification of the Euler limit (Parts A–D)
Date: 2026-11-28. Status: Parts A–D FORMAL-VERIFIED at FV-009-07.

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
Six declarations in IRHR/EulerLimit.lean accepted by FV-009-01.

## Sources and independence
Pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b: [Pow/Asymptotics](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Asymptotics.lean), [Pow/Real](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean), [MetricSpace/Pseudo/Basic](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Topology/MetricSpace/Pseudo/Basic.lean), [Topology/Order/OrderClosed](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Topology/Order/OrderClosed.lean). These are classical limit and continuity tools, pre-cutoff. No claimed modern proof or derivatives consulted.

## Remaining work
After acceptance, prove differentiability of A_N for N≥1 on D and use the pinned locally uniform limit theorem (eventual differentiability suffices), establish agreement with zeta for Re(s)>1, and apply the identity theorem on connected D. The equality L=ζ and the full Euler estimate remain OPEN in Lean. Neither RH nor a new nonvanishing bound is claimed.

## FV-009-01 acceptance
Exact commit 9b99b4f3d2e0b218566b311bfb5a9df4dc1baf00; [run 46192266329](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46192266329). All 53 declarations passed strict build and the logical allowlist. Part A is FORMAL-VERIFIED.

## Part B — Holomorphicity (FV-009-02)
Status: PAPER-PROVED; submitted for CI.

For n≥1, the map s ↦ n^{-s} = exp(-s log n) is entire, hence the finite sum Z_N is entire (also for the empty sum). For N≥1, s ↦ N^{1-s} is entire and s ↦ s-1 is entire and nonzero at every s≠1. Their quotient is holomorphic away from 1. Therefore A_N is holomorphic on D for every N≥1.

By Part A, A_N converges locally uniformly to L on the open set D. The sequence is eventually holomorphic there because N≥1 eventually at atTop. The classical locally uniform limit theorem for holomorphic functions implies L is holomorphic on D.

Submitted declarations in IRHR/EulerHolomorphic.lean:
- dirichlet_weight_differentiable
- finite_zeta_differentiable
- euler_correction_differentiable_at
- corrected_approx_holomorphic
- euler_limit_holomorphic

Sources (exact pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b): [Pow/Deriv](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Deriv.lean) (const_cpow differentiation), [FDeriv/Add](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Calculus/FDeriv/Add.lean) (finite sum), [Complex/LocallyUniformLimit](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Complex/LocallyUniformLimit.lean) (TendstoLocallyUniformlyOn.differentiableOn). Only classical pre-cutoff material consulted.

Remaining: prove agreement with the ordinary Dirichlet series for Re(s)>1 and apply the identity theorem on D after establishing connectedness. Equality L=ζ and the full Euler estimate still OPEN in Lean. No claim at s=1 or Re(s)≤0.

## FV-009-02 incident and FV-009-03 correction
Commit fe9d1c3c638df89a6f58218bfe4402a6f6c6e063; [run 46192697956](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46192697956) failed on two uses of differentiableAt_const without its required explicit constant argument. Both occur in euler_correction_differentiable_at; the next two declarations inherit the failure. The repair uses a typed local proof of differentiability of the constant function 1, passed to both subtraction proofs. See pinned [FDeriv/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Calculus/FDeriv/Basic.lean) and [FDeriv/Add.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Calculus/FDeriv/Add.lean). Statements and verification gate unchanged. Part B awaits FV-009-03; no analytic identification submitted.

## FV-009-03 acceptance
Exact commit d37cae139f3fc5bf37dfc9e046ea9e943e2e7aeb; [run 46193016549](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46193016549). All 58 declarations passed strict build and logical allowlist. Part B is FORMAL-VERIFIED.

## Part C — Identification on the absolute-convergence half-plane (FV-009-04)
Status: PAPER-PROVED; submitted for CI.

Let Re(s)>1. By the classical Dirichlet series identity, ζ(s)=Σ_{n≥1} n^{-s}; this series is absolutely convergent. Mathlib uses a series over natural numbers including zero with term 1/(n:ℂ)^s, whose n=0 term is zero in the totalized convention (s≠0). Our finite sums over Icc 1 N agree with sums over range (N+1) whenever the zero term is zero, by induction using finite_zeta_succ. Consequently Z_N(s) tends to ζ(s).

For N≥1 the norm of the correction numerator N^{1-s} is N^{1-Re(s)}, which tends to zero since Re(s)>1. The denominator s-1 is fixed and nonzero, so the correction tends to zero. Therefore A_N(s)→ζ(s). Uniqueness of the pointwise limit on D gives L(s)=ζ(s) when Re(s)>1.

Submitted declarations in IRHR/EulerRightHalfPlane.lean:
- finite_zeta_eq_range
- finite_zeta_tendsto_riemannZeta
- euler_correction_tendsto_zero
- corrected_approx_tendsto_riemannZeta_right
- euler_limit_eq_zeta_right

Sources: exact pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, [RiemannZeta](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/NumberTheory/LSeries/RiemannZeta.lean), [PSeriesComplex](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/PSeriesComplex.lean), [InfiniteSum/NatInt](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Topology/Algebra/InfiniteSum/NatInt.lean), [Pow/Asymptotics](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Asymptotics.lean), [Normed/Group/Continuity](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Normed/Group/Continuity.lean). Only classical pre-cutoff tools consulted.

Remaining: prove D is connected (or preconnected), use holomorphic identity theorem to extend the equality throughout D, then transfer the verified budget to ζ. The full estimate remains OPEN in Lean; no nonvanishing or RH claim.

## Part C verification incident and correction (FV-009-05)
Both [mathematical run 46193610950](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46193610950) and [documentation-only run 46194120162](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46194120162) failed on the same reindexing rewrite and HasSum lambda mismatch. The first fix uses the explicitly indexed sum_range_succ in reverse after the induction hypothesis; the second exposes the definition of dirichletWeight before simplifying. Mathematical argument, hypotheses, formal statements and strict gate unchanged. See the register for exact commits, jobs and dependency reports. Part C remains unaccepted. The pointwise convergence route remains mathematically justified at paper level; no new mathematical obstruction was found.

## FV-009-05 acceptance
Exact commit f0c53a6873456da87c67ed80ddcdecde940e30fd; [run 46194560378](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46194560378). Strict build and all 63 declaration reports passed the allowlist. Part C FORMAL-VERIFIED.

## Part D — Connected domain, identity and quantitative error (FV-009-06)
Status: PAPER-PROVED; formal submission pending.

D={Re(s)>0, s≠1} is not convex: the segment joining 1/2 and 2 contains the excluded point. Use four convex pieces: R={Re(s)>1}, U={Re(s)>0, Im(s)>0}, B={Re(s)>0, Im(s)<0}, L={0<Re(s)<1}. They are inverse images/intersections of real intervals under real-linear coordinate projections. Their union is exactly D: any point not in the four pieces would have real part 1 and imaginary part 0. The intersections R∩U, (R∪U)∩B, ((R∪U)∪B)∩L are witnessed by 2+i, 2-i, 1/2+i respectively. Successive unions of intersecting preconnected sets give preconnectedness of D. D is nonempty (2 belongs), hence connected as well.

The pinned classical differentiability theorem for riemannZeta away from 1 gives holomorphicity on D. Part B proves L holomorphic there. Since D is open both are analytic on a neighborhood of each point. Part C gives equality on the open half-plane Re(s)>1, in particular a neighborhood of 2. The analytic identity theorem on preconnected D yields L(s)=ζ(s) for all s in D. Substituting this equality into the error bound from Part A yields
|ζ(s)-A_N(s)| ≤ |s|/Re(s) · N^{-Re(s)}   (Re(s)>0, s≠1, N≥1).
No assertion at the pole or the boundary Re(s)=0. This is a classical estimate; no novelty claim.

Submitted declarations in IRHR/EulerIdentification.lean:
- euler_domain_preconnected
- riemann_zeta_holomorphic_on_euler_domain
- euler_limit_eq_zeta
- riemann_zeta_euler_error_bound

Pinned sources (c44e0c8ee63ca166450922a373c7409c5d26b00b): [Convex/Basic](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Convex/Basic.lean), [Convex/Topology](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Convex/Topology.lean), [Connected/Basic](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Topology/Connected/Basic.lean), [Complex/Module](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Data/Complex/Module.lean), [Analytic/Uniqueness](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Analytic/Uniqueness.lean), [Complex/CauchyIntegral](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Complex/CauchyIntegral.lean), RiemannZeta (cited above). Only classical pre-cutoff tools consulted.

Next after acceptance: discharge the conditional analytic error hypothesis in corrected_moebius_certificate, then investigate whether the residual criterion can actually be attained; the arithmetic obstacle is not solved by this estimate.

## Part D verification incident and correction (FV-009-07)
Exact failed commit ed04ca3f83bdded4036e57c95506a8787bb602cd, [run 46195178208](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195178208). The convex cover and zeta differentiability declarations printed clean reports, but the identity theorem proof failed on filter-membership field notation and a line-leading dotted identifier. The revised proof explicitly separates the neighborhood predicate, eventual equality, the two analytic hypotheses, and the EqOn conclusion. All mathematical statements and the classical argument are unchanged. The technical incident is recorded in the register; full Part D acceptance remains pending.

## FV-009-07 acceptance — 2026-11-28
Exact commit c252af2831af8af8f2437565ff2f7ac4ffc13315; [run 46195589543](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195589543), all 67 declarations passed strict build and axiom audit. Part D is FORMAL-VERIFIED, including riemann_zeta_euler_error_bound. This closes Study 009 and the analytic error obligation of Study 006. No nonvanishing is inferred. See [Study 010](010-certificate-attainability.md) for certificate feasibility.
