# Failed approaches and obstructions — IRHR
Initial retrospective inventory, 2026-11-28. This register concerns mathematical sufficiency and research routes. Technical verification failures are documented separately in [research/register.md](register.md). An unsuccessful tactic is not a mathematical counterexample.

| ID | Attempt or possible inference | Evidence and outcome | Status / lesson |
|---|---|---|---|
| F-001 | Derive RH from reflection symmetry alone | P(z)=(4z-1)(4z-3) is symmetric under z↦1-z and has zeros at 1/4 and 3/4. [Study 001](../studies/001-symmetry-obstruction.md). | REJECTED as a sufficient condition. Not a counterexample to RH. |
| F-002 | Replace the strict residual criterion by ≤1 | z=0, a=m=1 attains the boundary; [Study 004](../studies/004-nonvanishing-certificates.md). | REJECTED in general. Strict inequality matters. |
| F-003 | Use small absolute error without controlling inverse amplification | z=0, a=ε, m=1/ε gives am=1 but weighted error 1 for every ε>0. [Study 004](../studies/004-nonvanishing-certificates.md). | REJECTED as a general inference. Example is a paper-level specialization of the verified exact-inverse identity. |
| F-004 | Transfer absolute-convergence convolution directly into the critical strip | The ordinary zeta Dirichlet series does not converge there; the cancellation identity for finite sums has a nonzero boundary in general (N=M=2 gives 1-4^{-s}). [Study 005](../studies/005-finite-convolution.md). | Invalid transfer; truncated Möbius route itself remains OPEN. |
| F-005 | Infer holomorphicity or equality to zeta merely from pointwise convergence | [Study 008](../studies/008-euler-convergence.md) proves a pointwise limit; local uniform convergence and an identity argument are separate obligations. | INSUFFICIENT reasoning, not a claim that the chosen limit differs from zeta. |
| F-006 | Control corrected residual by discarding every complex phase | [Study 005](../studies/005-finite-convolution.md) notes possible cancellation between the boundary and correction. | PROVISIONAL RISK, not a proved impossibility. Test before rejecting. |

## Technical incidents
The authoritative CI incident log remains [register.md](register.md). At the snapshot, the most recent Part C run [46193610950](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46193610950) has a failure conclusion; its detailed cause is not audited in this methodological update. Do not attribute mathematical falsity to it.

## Future entry template
ID, date, question, precise attempted statement/method, assumptions, actual evidence, counterexample or obstruction (if available), mathematical/technical/numerical classification, scope, decision, salvageable ideas, evidence links. Distinguish REJECTED, INCONCLUSIVE, OPEN, and repaired technical incident. Do not fabricate past failed attempts.

## Technical follow-up — FV-009-05 (2026-11-28)
Both Part C failure logs are now audited in [register.md](register.md): two elaboration/rewrite failures, not a mathematical obstruction. The documentation-only rerun reproduces the same errors. No new F-series mathematical rejection is warranted. Corrective submission FV-009-05 remains pending.

## Technical follow-up — FV-009-06 / FV-009-07
[Run 46195178208](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195178208) failed on elaboration of the neighborhood condition and identity theorem invocation. This is documented in [register.md](register.md), not classified as a new mathematical obstruction. The geometric cover produced a clean dependency report. Corrective FV-009-07 pending.

## F-007 — fixed-multiplier rescue by approximation alone (2026-11-28)
Classification: mathematical insufficiency, PAPER-PROVED in Study 010 Part A, pending FV-010-01. If |1-ζ(s)m|≥1, the verified approximation bound and residual_approx_bound imply C_N(s,m)≥1 for all N≥1. Thus increasing N alone cannot rescue that fixed m; a new multiplier or certificate is needed. No claim that any particular s in the critical strip lacks a suitable M, no counterexample to RH, and no rejection of the entire Möbius route. See [Study 010](../studies/010-certificate-attainability.md).

## F-008 — magnitude alone or positive scaling of a wrong direction (2026-11-28)
PAPER-PROVED; pending FV-010-02. Generic w=3 shows that positive real part does not alone imply the unscaled disk condition. If Re(w)≤0, no positive scale can satisfy the disk condition; this follows from positive_scaled_residual_iff and positive_scale_exists_iff. These are elementary geometric limitations, not counterexamples involving zeta or the actual Möbius family. No mathematical rejection of the scaled route. [Study 010](../studies/010-certificate-attainability.md).

## F-009 — universal coverage by positive horizontally shifted ratios
Classification: explicit mathematical counterexample (FORMAL-VERIFIED, FV-010-09). For every real x∈(1/2,1), Re ζ(x)<0, while ζ(x+d)≥1 is real for x+d>1, so Re(ζ(x)/ζ(x+d))<0. At x=2/3, M=3, the directional criterion succeeds because both Re ζ(x) and the real Möbius sum are negative. Thus the Part C sufficient condition is not necessary for directional feasibility and cannot be universal. This rejects that strategy under the original shift domain, not RH or all weighted tests. [Study 010 Part D](../studies/010-certificate-attainability.md).

## Technical follow-up on F-009
FV-010-05 failed on two formal elaboration steps, not on the mathematical counterexample. See [register.md](register.md), [run 46198896964](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46198896964). F-009 remains PAPER-PROVED; FV-010-06 correction pending.

FV-010-06/07 both failed on real-power coercion elaboration; F-009 remains PAPER-PROVED and FV-010-08 pending. See register for detailed logs.

FV-010-08 produced eight clean reports but failed strict lint; FV-010-09 removes only unnecessary tactic sequencing. F-009 remains PAPER-PROVED until the full gate passes.

## F-009 — formal acceptance (2026-11-29)
Exact verified commit 9fff1f5b1c98103ae5a1abf566b0bd43e0ab5f7e; [run 46200177488](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46200177488), job 141150374788. Strict build and explicit warningAsError audit passed. Independent log parsing matched 95 expected names to 95 unique names (190 reports including build and explicit audit), with zero missing, unexpected or disallowed reports. All eight new statements reviewed against Study 010 Part D; direct named project references inspected, with no RH or critical-strip inverse convergence premise. Pinned Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b unchanged. Runner emitted an actions/checkout Node.js 20 deprecation notice, not a Lean warning. Complete proof-term dependency extraction is not claimed.
The original universal shift strategy is mathematically rejected. This does not reject RH or the unshifted directional criterion.

## F-010 — provisional limitation of multiplier optimization at a fixed error disk
FORMAL-VERIFIED; FV-011-01. If the available enclosure contains zero, no complex multiplier can make the existing norm-triangle certificate strict. This excludes improving feasibility by multiplier choice alone, not sharper error bounds or arithmetic structure. See Study 011.

F-010 acceptance: Exact commit cece0818f68f6c88464e3445ecda74661113efa8; [run 46201393402](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46201393402), job 141154155832. Raw log inspected: strict build and explicit audit passed; 200 reports, 100 distinct expected declarations, no missing, unexpected or disallowed axiom reports. All five statements and named source dependencies reviewed. Nonvanishing is used only in the reverse direction of adaptive_euler_disk_iff, not as an unconditional premise for RH. The Node.js checkout deprecation notice is infrastructure-only. Complete proof-term dependency extraction remains outstanding.

## F-011 — dominance of translated-disk sieve certificates at equal maximum cutoff
FORMAL-VERIFIED; FV-011-04. Let a=A_N, b=A_(pN), w=p^(-s), e=E_(pN). H=|1-w|e+|w||b-a|<=2e. Both |b-wa|>H and |b-wa|>2e imply |b|>e by the triangle inequality. The earlier sieve certificate and this correlated radius do not certify an extra point at equal maximum index. This does not reject independently derived blockwise estimates or arithmetic sieves. See Study 011 Part C.

F-011 verification review: FV-011-03 failed at 0d0e46631e6fee75a25bce99161a6f62a542a604 ([run 46203249707](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46203249707), job 141160010081). The documentation-only charter v0.3 update at 7806ed28a633f474dda2a9f4917d50a05c897a1a reproduced the failure ([run 46204148235](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204148235), job 141162840040). Both raw logs inspected: sole original Lean error at CorrelatedSieve.lean:34:4, Nat.succ 0 * N <= p*N not simplified to N <= p*N by the restricted simp call. Four reports clean (shifted_disk_error, shifted_disk_certificate_dominated, sieve_correlated_error, sieve_correlated_certificate_dominated); four reports contain sorryAx from error recovery (dilation_increment_budget, sieve_correlated_budget_le, sieve_correlated_budget_le_old, sieve_original_certificate_dominated). Strict build failed; explicit final audit not reached. Technical elaboration/normalization failure, not mathematical refutation. All eight remain pending, 108 prior declarations accepted.
FV-011-04 replaces the restricted simp proof by an explicit Nat inequality 1 <= p (omega) and a two-step calc using Nat.one_mul and Nat.mul_le_mul_right. No change to statements, assumptions, dependency pins, imports, 116-name audit or strict warnings.
F-011 is still PAPER-PROVED; do not confuse this CI incident with a mathematical obstruction to the dominance theorem itself.

F-011 acceptance: Exact commit 7e17747881879bf555dca8b5bdbe6c3dda5dda4c; [run 46204725794](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204725794), job 141164649840. Raw log inspected: Lean 4.19.0, strict build and final explicit axiom audit passed; 232 reports, 116 distinct expected declarations, no missing, unexpected or disallowed reports. All eight statements and named source dependencies reviewed; proof-only Nat correction preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction remains outstanding.
RP-008 LIMITED only for specified translated-disk certificates.

## F-012 — candidate scalar-information obstruction (FV-011-14)
PAPER-PROVED: a=3,b=1,w=-2/3,e=1 satisfies the scalar increment budget and failed endpoint test but passes abstract sieve test. Reject only inference of unconditional dominance from those constraints alone; not an actual zeta counterexample or rejection of RP-009. Gate pending.

F-012 accepted at e0d3752134b63ae5752b30277ee8d328617b53b2 (FV-011-14); strict gate and 145-root closure audit passed. Scoped abstract scalar obstruction only. No actual zeta counterexample.

FV-011-15 accepted: finite-center signed comparison diagnostic is not an independent zeta tail estimate; exact identity C=|B|²+|c|²(e²-|b|²) limits scope. This is not a rejection of all directional approaches. Part I uses independent analytic kernel information instead.

FV-011-22 scoped obstruction (PAPER-PROVED): the specific hybrid radius and mean center cannot certify at t≥16N/(1−σ), 0<σ<1; no implication about actual zeros, higher-order families, or methods with different information. Full analytic linkage awaits formalization. Retain validated enclosure for other cutoffs.

FV-011-25 scoped limitation (paper): adding modeled finite-block error to the unchanged hybrid radius cannot rescue failure of the full exact V_N disk at equal N. Potential value is less individual power evaluation / structural cancellation, not stronger exact-center coverage. Do not equate this with an algorithmic lower bound.

D-030: constant-factor error improvements alone do not close MT-001; finite compression is dominated at equal cutoff. Preserve both as computational tools; no automatic escalation without new evidence.

Study 012C PAPER-PROVED scoped obstruction: summing independent Euler row radii under full hyperbola cutoff yields B_M≥|s| M^(1−σ)/(4σ) for 0<σ<1 by elementary squarefree counting. It cannot give a radius tending to zero with M; does not bound actual residual from below or reject correlated method.

FV-012-01: technical CI failure, not counterexample; see decision log. FV-012-02 corrects row membership and reserved identifier.

Study 012E paper diagnostic: uncentered uniform parity sum bound controls Mertens by averaging over a common period. This is not a proof that centered parity estimates fail. Functional kills constants; full-period mean alone gives no local tail control.

RP-014a scoped paper obstruction (FV-012-05 pending): uniform centered parity sup on every x≥M at least half number of primes in (M/2,M], ~M/(4log M) via PNT. Thus cannot be o(M^σ) for fixed σ<1. Does not reject correlated weighted Mellin error. Keep evidence and reopen only with genuinely localized/weighted hypothesis.

RP-014b1 suspended, not disproved: 012H shows uniform local anchored O(M^θ) iff Mertens O(n^θ), θ>0. Family θ=1/2+ε implies RH. This is a strength diagnosis (paper), not an unconditional contradiction. Reopen if independent arithmetic estimate available; weighted route separate.


012I: uniform signed weighted prefixes on first windows recover pointwise differences by overlap; full-tail boundedness at each real sigma>1/2 recovers Mertens through contraction. Strength diagnosis, not impossibility. Suspend RP-014 active search, retain identities. Positive even Gaussian-decaying Fourier kernel alone insufficient (explicit mixture in 012I); RP-015 must use theta-specific structure.


013A: positive even strongly log-concave strictly decreasing Gaussian-decaying kernels can have prescribed nonreal Fourier zeros with real part arbitrarily large. Obstructs generic constant strong-log-concavity criterion, not the special theta superexponential curvature profile or its specific arithmetic structure. Signed cosine correlation not automatically nonnegative just because its spatial kernel is nonnegative.


013B: previous Gaussian countermodel did not match theta superexponential curvature. New two-channel perturbation of actual Phi preserves the exact advertised curvature inequality globally and produces a nonreal Fourier zero at chosen fixed positive imaginary part and sufficiently large real part. Therefore suspend universal geometry-only criterion even with this profile. Perturbation does not preserve exact theta arithmetic, and depends on real frequency; not a counterexample to RH or to every stronger criterion.


FV-013-02: technical CI failure only, unnecessarySeqFocus on two field_simp/ring sequences; not a counterexample to 013B. FV-013-03 replaces the two sequences with consecutive tactics, preserving all mathematical statements and strict checks. See register and D-039.


013C: fixed finite reflected half-line theta truncation has right derivative d_N>0, left derivative -d_N, unlike actual even smooth Phi. Its Fourier tail is -2d_N/z^2+O(x^-4) and its squared-norm gap eventually negative for fixed y!=0. Cannot use fixed-N high-frequency limit to certify positive actual gap. No claim against adaptive cutoffs, other smooth/modular truncations or actual Xi.


FV-013-05 technical failures: malformed leantar archive during strict setup, and unused-variable linter in dependency build. No mathematical counterexample. FV-013-06 explicitly uses ha via sub_nonneg and le_trans, without weakening the theorem or checks. Retry existing cache setup without guessing at the download failure's cause. See D-042 and register.


013E: a uniform positive all-pair direction cone or signed-to-absolute-mass bound cannot certify actual eta on a fixed right half-strip line. Complete pair mass comparable to t^(1-sigma), but mean square bounded, yielding ratio ->0 along positive-density sets in dyadic intervals. Does not imply eta ->0, a zero, or an obstruction to adaptive signed block criteria.


013F: adapting consecutive eta pair block boundaries cannot rescue a uniform positive cone/absolute mass ratio if their maximum lengths grow slower than t^((1-sigma)/sigma) by a fixed power. A far-tail coherent-block lower bound plus 013E mean square gives a density-one obstruction. Necessary cap scale only, not optimality, sufficiency, or obstruction to all arithmetic regroupings.


013G: fixed ordinary Dirichlet polynomial eta mollifiers cannot make limiting vertical mean-square residual arbitrarily small. Sharp floor 1-2^(2sigma-2), from pure 2-power coefficients and auxiliary disk evaluation. This is below 1 and does not rule out strict pointwise certificates <1; not an obstruction to Laurent frequencies or zeta itself. No RH implication.


D-046 literature screen: fixed-polynomial uniform positive residual margins on fixed right-half-strip lines and fixed translated disks are impossible by classical Voronin universality (pre-cutoff). Local disk criterion is valid but existential optimization over constants alone is circular. Suspend further RP-015 mean-square-only work pragmatically, not a claim against every adaptive or multiplicative method.

014E: moment-budget slope improvement without independent arithmetic input is an equivalent high-height boundary formulation when all radii are tested. Not an obstruction to proving the arithmetic estimate; no claim of impossibility. D-050 suspends refinements pragmatically.

014F PAPER-PROVED scoped obstruction: fixed finite-bandwidth real-pair test vanishing at all distinct simple critical ordinates is identically zero, by Jensen and unconditional density. Adaptive cumulative annihilation through t at polynomial normalization cannot have A=o(log t). Finite interpolation possible at arbitrary positive bandwidth, so no bandwidth-only impossibility for finite sets. Does not reject approximate, localized, nonlinear, or general signed tests.

014G: total prime-gap cancellation cannot be identified with critical-line cancellation; low band admits equal observations on real and displaced lattice models (not zeta). Actual negative-part mean >>log T prevents uniform small absolute-only background budget. No impossibility claim for signed remainder or general explicit-formula methods.

014H paper: eventual positivity of localized low/slow-growing-band Weil forms is unconditional, not independent evidence of zero exclusion; negative centered pair can be masked by positive aggregate. Scope L<=(2-epsilon)log log t and D<=t^(1-alpha), not all Weil tests or high-frequency mechanisms.


014I: unlocalized prime-side operator spectra independent of t by modulation; does not extend to derivative-constrained subspaces. 014J: independent mean-square exceptional-set smallness does not exclude all hypothetical zero ordinates, and no bound preventing off-line cluster compensation established. Do not replace pointwise exclusion by measure estimate.


014K: high moments and separated sampling count arithmetic exceptions, but even O(T^(1/2+epsilon)) can contain every locally rightmost target. For fixed m, disjoint annuli requiring m neighbors still fit O(log T) local zero count. No extrapolation to growing m or pointwise exclusion. Do not claim global density improvement.


014L PAPER-PROVED scoped model obstruction: exact full-family Weil sampling aliasing for L<=2pi/a; finite truncated displaced and real grids near T match uniformly to o(1) for L<c log T, c<1/2, polylog derivative norm, while displaced grid has beta=3/4 pairs and permissible coarse population. Does NOT match all actual prime-side data or global zero constraints; resolving-scale witness exists for the model. D-057 suspends phase-only refinement, not general Weil tests.


014M: exact lattice aliasing is broken by actual fixed prime cross trace, but both displaced and real grids are broken. Spacing-scale deformations and localized clusters remain possible under this constraint; do not claim that discriminating ideal grids distinguishes RH from its negation.


014N extends 014L/M: low-band fixed-prime discrimination alone insufficient even with all actual prime coefficients through exp L, in approximate test model with L<c loglog T (c<4) and poly(L) derivative bounds. Finite reflected all-displaced model, no assertion of exact global or larger-scale matching. D-063.


HA-003 D-239 (paper-level): uniform fixed positive margin above -1/2 for the oriented primitive square, or uniform fixed positive modulus bound for the ordinary short sum, fails on actual heights for growing X<=sqrt T and beta in [3/4,1]. Finite positive prime weights and exact arithmetic diagonal, not a free-phase countermodel. No refutation of decaying error-beating or zero-conditioned lower bounds; pragmatically stop this narrow target pending further review.


HA-003 D-246 (paper-level): compatibility of all moduli, vector functional equation, divisibility scaling and recovery of fixed ordinary coefficients do not suffice to force nonvanishing: H=(1-P)R is coherent and zero-sector; W preserves pole residues with prescribed sector zero. No claim under actual Dirichlet-series normalization or full global growth hypotheses. Pragmatically suspend primary residue-transform refinements; reopen on genuinely new independent quantitative input.


HA-003 D-247 (paper-level): arbitrary separate bounded phases cannot give o(N^3/2) for any unit-entry N by N matrix (Rademacher moment argument), so coefficient-size-only uniform estimates cannot give o(1) at product weights N^-3/4 each. This does not rule out actual prime weights. Additive log-phase transfer does not bound the previous separable product/prime shift phase, nor an arbitrary third coupled coefficient.


HA-003 D-248 (paper-level): exact prime support and weights log p do not suffice for o(N^3/2) uniformly in arbitrary separate phases (weighted Rademacher lower bound). Actual phase mean-square and unique rational frequencies do not exclude exceptional selected heights. Not a refutation of actual pointwise cancellation; suspend the specific undamped candidate under the approved gate.


HA-003 D-249 (paper-level): pointwise positive sieve angular domination does not imply signed first Fourier coefficient o(sqrt(N)); abstract density N(1+2N^-1/2 cos(2pi theta)) gives compatible arc bounds and exact sqrt(N) first coefficient. Not an actual prime-pair countermodel. No signed conclusion by replacing actual coefficients with a positive majorant inside cosine integral. Stop primary positive sieve refinements absent new signed input.


HA-003 D-250: all-polynomial-phase centered-prime local bound is false: actual linear parity phase yields aggregate >>N. This does not refute the prescribed log-Taylor family. Elementary local second derivative bound also does not reach the stronger local benchmark. Do not transfer arbitrary polynomial bounds or count local Taylor reduction as signed cancellation. Maintain earlier scoped suspensions.


HA-003 D-251 (paper-level): absence of simultaneous small-denominator coefficient approximation is not a prime-sum bound. Exact local prime mass per residue class and bounded rough-support surrogate still permit order-N aggregate centered correlation for actual log-Taylor phases; not actual P counterexample. Periodic projection estimate misses critical scale, class-centered remainder OPEN. Suspend this local candidate as primary under approved stop gate.


HA-003 D-252: do not treat D-173 uniform complex/block and signed shift estimates as necessary for exclusion. Macroscopic mean-square/exceptional-density bounds do not establish the actual all-height microscopic signed average. Smoothed gate trades detector margin for averaging; no claim of strict actual-prime separation, equivalence to RH or solved estimate. Maintain prior scoped suspensions.


HA-003 D-253: direct screened prime and polynomial log-saving bounds do not imply D-252 log-scale one-sided lower bound at sigma=3/4. Inverse-theorem exclusions and spatial averaging valid only at stated scopes, no power-saving upgrade or all-grid implication. No inference of impossibility for actual gate. Maintain scoped suspensions; no more speculative candidates without owner review.
