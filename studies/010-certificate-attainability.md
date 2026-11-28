# Study 010 — Attainability of the corrected Möbius certificate (Parts A–D)
Date: 2026-11-28. Status: Parts A–D FORMAL-VERIFIED (FV-010-09).

## Question and motivation
Study 009 closes the analytic approximation bound at c252af2831af8af8f2437565ff2f7ac4ffc13315, [run 46195589543](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195589543), all 67 declarations accepted. The remaining route requires a strict corrected residual certificate. Can increasing the approximation cutoff N rescue any fixed Möbius cutoff M? Distinguish error control from inverse construction; do not assume the inverse series converges in the critical strip.

## 1. Generic score
For s in D, m∈ℂ fixed and N≥1, set C_N(s,m)=|1-A_N(s)m|+E_N(s)|m|. The accepted error bound and residual_approx_bound give |1-ζ(s)m|≤C_N(s,m). Also A_N(s)→ζ(s) by euler_limit_spec and euler_limit_eq_zeta; E_N(s)→0. By continuity of multiplication, subtraction and norm, C_N(s,m)→|1-ζ(s)m|. This convergence holds with m fixed, not for arbitrary m depending on N.

Consequently there exists N≥1 with C_N(s,m)<1 if and only if |1-ζ(s)m|<1. Necessity is the inequality above. Sufficiency follows from convergence and the positive gap 1-|1-ζ(s)m|; every sufficiently large N works. Equality at the boundary does not suffice.

## 2. Möbius specialization and discharge of analytic hypothesis
Write M_M(s)=finiteMoebius M (dirichletWeight s). For positive N,M, corrected_product rewrites C_N(s,M_M(s)) exactly as |B_{N,M}(s)+Q_N(s)M_M(s)|+E_N(s)|M_M(s)|. The accepted Euler error bound supplies the formerly conditional error premise (after norm symmetry). Hence the strict computable-form inequality implies ζ(s)≠0 without a separate analytic assumption.

For fixed M≥1, a successful finite certificate exists for some N≥1 iff |1-ζ(s)M_M(s)|<1. This is an exact reduction of the certificate feasibility question, not an equivalence of this Möbius condition with nonvanishing. In particular no choice of N can rescue a fixed M whose exact residual is ≥1. Increasing N alone cannot establish the universal existence of M.

## 3. Remaining target and limits
If for every s with 1/2<Re(s)<1 there exists M≥1 with |1-ζ(s)M_M(s)|<1, then RH follows from inverse_residual_nonzero and target_iff_right_zero_free. This is a sufficient statement only; neither its truth nor necessity for RH is established. It still contains ζ itself, so the reduction is analytical, not an effective procedure for finding M or a proof of nonvanishing. The original finite certificate can be used to certify individual points with rigorous evaluation; no numerical experiment or universal certificate is supplied in this batch.

## Formal declarations
New definition certificateScore in IRHR/CertificateAttainability.lean.
- euler_certificate_score_limit
- euler_certificate_score_iff
- moebius_certificate_score_eq
- verified_corrected_moebius_certificate
- fixed_moebius_certificate_iff
- target_of_moebius_exact_residual
All submitted, none accepted until strict CI and audit.

## Provenance and next work
Use only the previously accepted project results and classical continuity/limit tools in the exact pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, including [Normed/Group/Continuity](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Normed/Group/Continuity.lean). No new dependency version, no claimed modern proof consulted. The reduction is a direct consequence of the preceding estimates; novelty unassessed. Next: analyze exact residual geometry and arithmetic restrictions on the unscaled Möbius partial sums; compare permissible modifications only after this batch is accepted. Do not confuse unverified uniform or pointwise inverse convergence with a theorem.

## FV-010-01 acceptance
Exact commit f1a24167d6ef2bb58fecf1105ed55764d2b3d95b; [run 46196373236](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46196373236). All 73 expected declarations passed strict CI and logical dependency audit. Part A is FORMAL-VERIFIED.

## Part B — Geometry and positive real scaling (FV-010-02)
Status: PAPER-PROVED; formal submission pending.

Question: can an unscaled Möbius partial sum fail merely because its product with zeta has excessive magnitude, despite pointing in a useful direction? For any w in C,
|1-w|² = 1+|w|²-2 Re(w).
Thus |1-w|<1 iff |w|²<2 Re(w). The unscaled criterion imposes a positive direction and a magnitude restriction. For a positive real a, substituting aw and dividing by a>0 gives
|1-aw|<1 iff a |w|²<2 Re(w).
Such an a exists iff Re(w)>0: necessity follows by nonnegativity of a|w|², and sufficiency by choosing a=Re(w)/|w|² (the denominator is positive). In fact all a in (0, 2 Re(w)/|w|²) work when Re(w)>0. For the generic example w=3, the unscaled residual is 2, but scaling by 1/3 yields zero residual. This shows strict inclusion of admissible product regions, not a strict inclusion proved for actual Möbius partial sums in the critical strip.

For fixed s in D and m, Part A now yields the exact equivalence:
(there exist a>0, N≥1 with C_N(s,a m)<1) iff Re(ζ(s)m)>0.
For m=M_M(s), the new sufficient target is existence of M≥1 with Re(ζ(s)M_M(s))>0 at each point of the right critical half-strip. This implies RH because a zero of zeta makes every such product zero. The converse and the universal directional assertion remain open. No convergence of the Möbius inverse is assumed. Positive real scaling cannot rotate a product, nor can it certify a zero. Choosing an arbitrary complex multiplier equal to 1/ζ would presume nonvanishing, and is not adopted as an independent construction. The scale above is existential and uses exact zeta; no algorithm for choosing it or rigorous numerical experiment is supplied.

Formal declarations in IRHR/ResidualGeometry.lean:
- residual_square_identity
- residual_disk_iff
- positive_scaled_residual_iff
- positive_scale_exists_iff
- unscaled_magnitude_obstruction
- scaled_euler_certificate_iff
- target_of_moebius_positive_direction

Sources: accepted IRHR results and pinned pre-cutoff Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, [Complex/Basic](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Data/Complex/Basic.lean), [Complex/Norm](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Data/Complex/Norm.lean). Elementary algebra; originality unassessed. Next: investigate the real projections Re(ζ(s)M_M(s)), especially restrictions on their signs across M. Consider positive combinations or arithmetic cancellation only with explicit hypotheses; no assumption of reciprocal convergence.

## FV-010-02 acceptance
Exact commit ab0dc04d3fc58b07f46ebca23cea1ef0111ef70b; [run 46196936635](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46196936635). All 80 declarations passed strict CI and logical audit. Part B FORMAL-VERIFIED.

## Part C — Abel damping and a shifted-ratio sign test (FV-010-03)
Status: PAPER-PROVED; formal submission pending.

For real sequences a_i,b_i indexed from zero, put S_k=Σ_{i<k} a_i. Suppose S_k≤0 for every k and b_i is nonnegative and nonincreasing. Discrete summation by parts gives
Σ_{i=0}^n a_i b_i = b_n S_{n+1} + Σ_{i=0}^{n-1} (b_i-b_{i+1}) S_{i+1} ≤ b_n S_{n+1} ≤0.
The formal proof establishes the first inequality by induction rather than introducing the entire identity. If the weighted sums converge to v>0, the assumption that all S_k≤0 is contradicted, so some positive-length prefix has positive sum. Only convergence of the weighted sums is required.

Apply to a_i=Re(ζ(s) μ(i+1)(i+1)^(-s)), b_i=(i+1)^(-d) with d≥0. The prefix is P_M(s)=Re(ζ(s)M_M(s)). Since positive real bases satisfy n^(-(s+d))=n^(-s)n^(-d), the weighted prefix is Re(ζ(s)M_M(s+d)). For Re(s+d)>1, the classical absolute-convergence identity gives M_M(s+d)→1/ζ(s+d). Hence the weighted prefix tends to Re(ζ(s)/ζ(s+d)). Consequently if d≥0, Re(s+d)>1 and Re(ζ(s)/ζ(s+d))>0, there exists M≥1 with P_M(s)>0. The unshifted series is never presumed convergent.

This is a one-way sufficient condition for directional feasibility, not a necessary condition, not a proof that every point has a suitable shift, and not an independent nonvanishing proof based on the ratio alone (its positivity itself implies ζ(s)≠0). The motivation is to relate the sign obstruction to a family of absolutely convergent transforms, a potential way to exploit arithmetic and analytic structure. In particular the pole at 1 and possible zeros along a horizontal ray prevent simply taking d→0 in the absolute-convergence argument. Investigate the limits of this route before relying on it; analytic continuation of a transform is not convergence of its series. No numerical experiment or originality claim.

Formal declarations in IRHR/MoebiusDamping.lean:
- weighted_prefix_le_last
- weighted_prefix_nonpos
- positive_damped_sum_has_positive_prefix
- moebius_projection_prefix
- dirichlet_weight_real_shift
- finite_moebius_tendsto_reciprocal
- shifted_ratio_positive_implies_moebius_direction

Pinned pre-cutoff Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b sources: [LSeries/Dirichlet](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/NumberTheory/LSeries/Dirichlet.lean), [LSeries/Basic](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/NumberTheory/LSeries/Basic.lean), [Pow/Complex](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Complex.lean), [Pow/Real](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean). Classical partial summation and reciprocal identity; no new dependency version or post-cutoff material.

## Part C verification incident and correction (FV-010-04)
[Run 46197706644](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46197706644) failed at the final shifted-ratio theorem: broad definitional simplification expanded complex multiplication before the complex associativity rewrite. The six preceding declarations produced clean reports but were not accepted separately. The correction preserves the complex expression by an explicit change and uses the local identity Re(z t)=Re(z)t for real t. Statements, mathematical argument and audit gate unchanged. See the register for exact evidence.

## FV-010-04 acceptance
Exact commit c03b7926343e75d3cd9d5856554183b6d4a8d43c; [run 46198166647](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46198166647). All 87 expected reports passed strict CI and logical audit; Part C FORMAL-VERIFIED.

## Part D — A real-axis obstruction to the shifted-ratio test (FV-010-05)
Status: FORMAL-VERIFIED (FV-010-09).

Question: does the Part C sufficient condition cover every point of the open right critical half-strip? Test the real interval 1/2<x<1 before attempting a general analytic positivity argument.

For real x>1, ordinary partial sums consist of nonnegative real terms and for N≥1 their real part is at least 1. The verified Dirichlet-series limit proves ζ(x) is real and at least 1. For 1/2<x<1 the verified Euler bound at N=1 gives |ζ(x)-(1+1/(x-1))|≤1. Taking real parts yields Re ζ(x)≤2-1/(1-x)<0. No assertion of imaginary part zero on this interval is needed. Thus ζ(x)≠0 and for every real d with x+d>1, Re(ζ(x)/ζ(x+d))<0, including every admissible d≥0. This disproves universal coverage by the shifted-ratio criterion; not a counterexample to RH.

It also fails as a necessary criterion for the unshifted directional test. Take x=2/3, M=3. μ(1)=1, μ(2)=μ(3)=-1. The inequalities 2^(-2/3)>3/5 and 3^(-2/3)>2/5 follow by cubing positive quantities: 1/4>27/125 and 1/9>8/125. Hence M_3(2/3)=1-2^(-2/3)-3^(-2/3)<0, a real number. Since Re ζ(2/3)<0, the real part of their product is positive. Yet every admissible shifted ratio is strictly negative. This is a rigorous explicit witness, not numerical evidence.

Conclusion: do not try to prove universal positivity of a shifted ratio in the previously justified domain Re(s+d)>1. The method remains a sufficient test where applicable; it does not cover even this witness. The unshifted directional criterion is not refuted. A future extension using a wider class of weights would require a separate argument, not unsupported continuation of an infinite series. Prefer to reassess the arithmetic inverse route before adding further equivalent conditions. No RH or novelty claim.

Formal declarations in IRHR/ShiftRatioObstruction.lean:
- real_dirichlet_weight
- finite_zeta_real_coordinates
- riemann_zeta_real_right_positive
- riemann_zeta_real_half_strip_negative_re
- real_half_strip_shift_ratio_negative
- rpow_neg_two_thirds_lower
- moebius_three_real_negative
- shift_ratio_test_not_necessary

Sources: accepted Euler estimate and finite zeta convergence; exact pinned classical Mathlib [Pow/Real](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean), [Complex/Norm](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Data/Complex/Norm.lean), [Complex/Basic](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Data/Complex/Basic.lean). No post-cutoff proof consulted.

## Part D verification incident and correction (FV-010-06)
[Run 46198896964](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46198896964) failed on the orientation of the limit inequality and the normalization of the cast of 2/3 during the three-term Möbius calculation. Four declarations had clean reports but none of the eight is accepted separately. The revised proof uses the lower-bound limit lemma and explicitly restores the real cast before rewriting the three weights. No mathematical claim or witness changed. See register for exact evidence.

### FV-010-07 preflight refinement
Use a proved cast identity rather than relying on definitional equality of real and complex division. FV-010-06 was still running at the last observation; no failure inferred. All statements unchanged.

## FV-010-06/07 incidents and FV-010-08 correction
Both runs failed on HPow ℂ ℝ synthesis, not the limit bound (now clean). See [FV-010-06](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46199304267) and [FV-010-07](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46199354589). Six new declarations printed clean reports, without separate acceptance. The explicit Complex.ofReal function fixes the real argument type before applying the embedding. The witness and all hypotheses remain unchanged. See register for evidence.

## FV-010-08 lint incident and FV-010-09 correction
[Run 46199774523](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46199774523) printed eight clean axiom reports; the only Lean error was unnecessarySeqFocus on the final rewrite/simplification sequence. Replace the unnecessary operator with separate sequential tactics. Do not disable lint or warnings-as-errors. The batch remains unaccepted until the complete strict build and 95-declaration audit succeed.

## FV-010-09 acceptance
Exact verified commit 9fff1f5b1c98103ae5a1abf566b0bd43e0ab5f7e; [run 46200177488](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46200177488), job 141150374788. Strict build and explicit warningAsError audit passed. Independent log parsing matched 95 expected names to 95 unique names (190 reports including build and explicit audit), with zero missing, unexpected or disallowed reports. All eight new statements reviewed against Study 010 Part D; direct named project references inspected, with no RH or critical-strip inverse convergence premise. Pinned Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b unchanged. Runner emitted an actions/checkout Node.js 20 deprecation notice, not a Lean warning. Complete proof-term dependency extraction is not claimed.
All 95 declarations accepted. Part D is FORMAL-VERIFIED. No universal directional condition or RH proof obtained.
