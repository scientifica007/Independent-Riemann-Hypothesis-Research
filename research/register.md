# Research register

| ID | Statement / task | Status | Evidence |
|---|---|---|---|
| IRHR-000 | Research charter and Lean baseline | CI-PASS | FV-001-03 |
| IRHR-001 | Reflection symmetry alone does not force critical-strip zeros to lie on the critical line, even for a nonzero polynomial | FORMAL-VERIFIED (stated six declarations only) | FV-001-03; Study 001 |
| IRHR-002 | Audit target equivalence, functional equation and analytic restrictions in pinned Mathlib | FORMAL-VERIFIED | FV-002-01 |
| IRHR-003 | Exact RH equivalent to right half-strip nonvanishing | FORMAL-VERIFIED | FV-003-01 |
| IRHR-004 | Quantitative approximate-inverse nonvanishing certificates and sharp threshold obstruction | FORMAL-VERIFIED | FV-004-01 |
| IRHR-005 | Exact finite Möbius convolution and truncation boundary decomposition | FORMAL-VERIFIED | FV-005-02 |
| IRHR-006 | Euler approximation and corrected residual | FORMAL-VERIFIED (analytic bound closed in Study 009) | FV-006-02; FV-009-07; Study 006 |
| IRHR-007 | Unit-cell quadrature and zeta cell error bound | FORMAL-VERIFIED | FV-007-02 |
| IRHR-008 | Finite Euler error budget and pointwise convergence | FORMAL-VERIFIED | FV-008-02; Study 008 |
| IRHR-009 | Analytic identification of the Euler limit | FORMAL-VERIFIED | FV-009-01; FV-009-03; FV-009-05; FV-009-07; Study 009 |
| IRHR-010 | Attainability and geometry of corrected Möbius certificates | Parts A–D FORMAL-VERIFIED; FV-010-09 accepted | FV-010-01; FV-010-02; FV-010-04; FV-010-09; Study 010 |
| IRHR-011 | Foundational limits: exact optimization of unrestricted inverse score | Parts A–B FORMAL-VERIFIED; Part C FORMAL-VERIFIED, FV-011-04 accepted; Part D FORMAL-VERIFIED, FV-011-08 accepted; Part E FORMAL-VERIFIED, FV-011-09 accepted; Part F FORMAL-VERIFIED, FV-011-13 accepted | Study 011 |
| RH | Mathlib RiemannHypothesis | OPEN in this project | No proof claimed |

Verification evidence is recorded below. A pending study cannot be used as a verified dependency.

## CI incident FV-001-01 — 2026-11-28
- Commit: b8d0938ce30b04ac5d07fda48da31d1174a86f24
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46183985124
- Observed failure: lean-action configuration stopped with “No lake-manifest.json found. Run lake update to generate manifest”. Elan and Lean 4.19.0 installed successfully; proof build and axiom audit skipped.
- Classification: infrastructure failure, not proof rejection; all theorem statuses remain pending.
- Remediation: add lockfile derived from Mathlib v4.19.0's exact upstream manifest (c44e0c8ee63ca166450922a373c7409c5d26b00b), pin Mathlib by SHA, use Ubuntu 24.04 and the exact lean-action revision recorded in the failing log. Disable duplicate action build/test/lint; strict build and axiom gate remain mandatory. Lockfile constructed from upstream metadata; actual compatibility pending CI.

## CI incident FV-001-02 — 2026-11-28
- Commit: a97fdfc9c20c2dc5d96ecdaca21ffef75158f3b9
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46184380969
- Environment and all nine pinned packages resolved; 6641 Mathlib cache files downloaded successfully. Strict build failed in polynomial_left_zero (unsolved goal after simp normalized 1/4 to 4⁻¹); dependent symmetry_insufficient consequently contained sorryAx. Four other declarations printed only allowlisted axioms, but batch acceptance remains pending. No explicit placeholder was added.
- FV-001-03 remediation: unfold counterexamplePolynomial and rewrite directly with the already-proved h and zero_mul. Statement, dependencies and verification gate unchanged. Await exact new CI result before advancing.

## FV-001-03 — PASS — 2026-11-28
- Exact commit: b02592ef546d62136dda6f89239e2a836ef2fab0
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46184637238 ; job 141101676254; conclusion success.
- Strict build and separate axiom report passed. All six declarations (target_iff_mathlib, polynomial_reflection, polynomial_nonzero, polynomial_left_zero, polynomial_right_zero, symmetry_insufficient) report exactly propext, Classical.choice, Quot.sound. No sorryAx. Statement review: the target is an alias, not a proof of RH; the counterexample proves reflection alone insufficient, not failure of RH. Entirety and real coefficients are elementary paper observations, not separately formalized here.
- Accepted scope: those six statements only. Dependency: pinned Mathlib v4.19.0 and Lean 4.19.0. No independent second kernel check performed.

## FV-002-01 — PASS — 2026-11-28
- Exact commit: ebcefd24f7498d742c6ea0e9d8b3b6068b9d7a69
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46184893963 ; job 141102483453; success.
- All eleven declarations report only propext, Classical.choice, Quot.sound; strict build and allowlist passed. Reviewed five new statements: two classical imported facts, reflection of strip zeros, half-strip equivalence, and target implies strip. No proof of RH or converse to full target asserted. Dependencies from pinned pre-cutoff Mathlib. No independent second kernel check.

## FV-003-01 — PASS — 2026-11-28
- Exact commit: 699c040c15fc0cade88086bf114a9c6b877b960a
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46185175400 ; success.
- All sixteen declarations report only propext, Classical.choice, Quot.sound; strict build and allowlist passed. Reviewed five new declarations, including treatment of totalized Gamma and zeta pole conventions. Exact target equivalence established, no proof of either side. No independent second kernel check.

## FV-004-01 — PASS — 2026-11-28
- Exact commit: b4387593b2a4fb952cd1abb3f2595498e242bd2a
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46185510559 ; success.
- All 23 declarations report only propext, Classical.choice, Quot.sound. Strict build and allowlist passed. Reviewed seven new statements: pointwise sufficient criterion and sharp boundary example; no uniform residual estimate or RH proof. No independent second kernel check.

## FV-005-01 — FAIL — 2026-11-28
- Commit: 906d16ad0e57b1f07c1f7308a820900e6224bc69
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46185905630 ; job 141105620435.
- Two direct elaboration/tactic failures: line 24 rewriting inside an unapplied lambda in moebius_divisor_cancellation; line 88 rewriting a product sum in finite_product_grouped.
- cut_coefficient_high and dirichlet_weight_mul reported only allowed axioms; the other five reports contained sorryAx as a consequence of the failed declarations. Full batch not accepted. Previously accepted 23 declarations unaffected.
- No explicit proof placeholder was added. No mathematical counterexample found.

## FV-005-02 — submitted
- Explicitly expose pointwise equality with change before rewriting the convolution identity.
- Apply the pinned Finset.sum_product theorem directly with both index sets and summand, in the reverse direction; avoid fragile rewrite matching.
- All theorem statements, hypotheses, library versions and axiom gate unchanged. CI pending.

## FV-005-02 — PASS — 2026-11-28
- Exact commit: dcdc815ece7ec7e7e0b53687cc7318eab0f5e58e
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46186201492 ; job 141106546525; success.
- All 30 declarations report only propext, Classical.choice, Quot.sound; strict build and allowlist passed. Statement audit: exact finite product and cancellation identities, not an infinite convergence or nonvanishing claim. No independent second kernel check.

## FV-006-01 — submitted
Five new declarations in IRHR/EulerApproximation.lean. Analytic Euler error bound supplied as paper proof only; cell norm estimate, holomorphic limit identification, and final instantiation remain OPEN in Lean. Conditional certificate assumes a proved error bound. CI pending.

## FV-006-01 — FAIL — 2026-11-28
- Exact commit: 3a909ebb9446b4ef6e05cc9ac51cb54b6eb7dcec
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46186513461 ; job 141107529506.
- Strict build failed at lines 63 and 66: the notation 𝓝 was not in scope in limit_error_of_finite_budget. The other four declarations reported only the permitted axioms. The failing declaration reported sorryAx as a consequence of the elaboration failure. Full batch remains unaccepted; previous 30 declarations remain accepted.

## FV-006-02 — submitted
- Open the Topology notation scope explicitly. No theorem statements, proof obligations, mathematical dependencies or audit conditions weakened. CI pending. The full Euler error estimate remains unformalized, regardless of whether this repair passes.

## FV-006-02 — PASS — 2026-11-28
- Exact commit: 6f596c1e8767b212c8879fc98c3eda159d5f0b98
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46188128111 ; job 141112540107; success.
- All 35 declarations report only propext, Classical.choice, Quot.sound. Strict build and allowlist passed. Reviewed five new declarations. The certificate is conditional on an error bound; the full analytic estimate is not yet verified. No independent second kernel check.

## FV-007-01 — submitted
Four new declarations in IRHR/EulerCellError.lean, including the actual unit-cell estimate. CI and audit pending. Finite approximation increments and identification of the analytic limit remain OPEN.

## FV-007-01 — FAIL — 2026-11-28
- Exact commit: b3a297a1f10f731092a226c64c8353344ac27ec7
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46188769861 ; job 141114551553.
- Strict build failed at EulerCellError.lean line 97 solely on linter.unnecessarySeqFocus: an unnecessary <;> combinator. All four declarations printed only propext, Classical.choice, Quot.sound; no sorryAx in their reports. The separate final audit step did not complete. Batch not accepted; 35 previous declarations remain accepted.

## FV-007-02 — submitted
- Replace the unnecessary <;> with ordinary sequential tactics (field_simp followed by ring). Keep all theorem statements, warnings-as-errors, linter and axiom gate unchanged. CI pending. Full Euler error estimate remains OPEN in Lean.

## FV-007-02 — PASS — 2026-11-28
- Exact commit: 6bf0e2f28bf21244499ed2be0e47ce25dc9912c4
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46189370216 ; job 141116419775; success.
- All 39 declarations report only propext, Classical.choice, Quot.sound. Strict build and allowlist passed. Four new declarations accepted, including actual unit-cell bound. Full Euler estimate for zeta remains OPEN in Lean. No independent second kernel check.

## FV-008-01 — submitted
Eight new declarations in IRHR/EulerConvergence.lean. Exact increment, finite budget and pointwise Cauchy limit with error; CI pending. Analytic identification with zeta is a separate outstanding obligation.

## FV-008-01 — FAIL — 2026-11-28
- Exact commit: 16dc44698ebdd7e536ff58af6c8e80f596e83e03
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46189915537 ; job 141118127682; conclusion failure.
- Strict build failed in EulerConvergence.lean line 73: unknown constant 'Real.tendsto_rpow_neg_atTop'; the budget limit goal remained unsolved.
- Five new declarations (finite_zeta_succ, corrected_step_identity, corrected_step_bound, corrected_finite_budget, euler_budget_nonneg) printed only allowed dependencies. The three remaining declarations (euler_budget_tendsto_zero, corrected_approx_cauchy, corrected_approx_limit_with_budget) reported sorryAx as a consequence of the elaboration error. The final allowlist gate was not reached. All eight remain unaccepted; 39 previously verified declarations remain accepted.
- No explicit proof placeholder was introduced; no mathematical counterexample was observed.

## FV-008-02 — corrective submission — 2026-11-28
- Verified the exact upstream Mathlib source at c44e0c8ee63ca166450922a373c7409c5d26b00b: [Pow/Asymptotics.lean, lines 39–42](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Pow/Asymptotics.lean#L39-L42). The theorem tendsto_rpow_neg_atTop is in the root namespace, not Real.
- Replace the incorrect qualified reference with _root_.tendsto_rpow_neg_atTop. Its hypotheses and conclusion match the required real-power limit exactly. All eight statements, the existing imports and the strict CI gate are unchanged.
- No Study 009 dependency is accepted or submitted before a successful strict build and audit of all 47 declarations. Full analytic identification remains OPEN.
- Documentation and source repair are committed sequentially; only the final source-repair commit is the FV-008-02 candidate. Intermediate documentation-only workflow runs are not acceptance evidence. Final CI result pending.

## FV-008-02 — PASS — 2026-11-28
- Exact commit: 58c12c347b7839878ad8681dfc44376e75b34742
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46190913149 ; job 141121246075; success.
- Reviewed raw log: exact checkout, strict build completed successfully and final allowlist passed. All 47 distinct declarations reported only propext, Classical.choice, Quot.sound; no disallowed dependencies. Eight new declarations accepted after statement audit: exact increment, finite telescoping bound, nonnegative vanishing budget, Cauchy convergence and existence of a limit with the bound; no equality to zeta asserted. No independent second kernel check.
- The three preceding documentation-only runs 46190904313, 46190907376, 46190910034 had failure conclusions and did not contain the source repair; not acceptance evidence. Their individual logs were not separately audited.

## FV-009-01 — submitted
Study 009 Part A: six declarations for the domain, chosen limit, uniqueness, uniform majorant, uniform and locally uniform convergence. CI pending; 47 accepted of 53 submitted. Holomorphicity and identification with zeta remain OPEN. One atomic commit for code, documentation, module import and strict gate expansion.

## FV-009-01 — PASS — 2026-11-28
- Exact commit: 9b99b4f3d2e0b218566b311bfb5a9df4dc1baf00
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46192266329 ; job 141125533324; success.
- Raw log reviewed: exact checkout, strict build success and final allowlist success. All 53 distinct declarations reported only propext, Classical.choice, Quot.sound. Six new declarations accepted after statement review. Uniform convergence is on bounded subsets separated from Re(s)=0, with local uniform convergence throughout D; no assertion of global uniform convergence or equality to zeta. No independent second kernel check.

## FV-009-02 — submitted
Study 009 Part B: five new declarations for holomorphicity of the finite sum, correction, corrected approximation and its limit. Eventual holomorphicity for N≥1 suffices for the locally uniform limit theorem. 53 of 58 submitted declarations accepted; CI pending. Agreement with zeta on Re(s)>1 and the connected-domain identity remain OPEN. No RH assumption.

## FV-009-02 — FAIL — 2026-11-28
- Exact commit: fe9d1c3c638df89a6f58218bfe4402a6f6c6e063
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46192697956 ; job 141126892204; failure.
- Strict build stopped in EulerHolomorphic.lean lines 31 and 35: invalid field notation on differentiableAt_const and application type mismatch in DifferentiableAt.sub. The required constant argument was omitted in both uses.
- The first two new declarations reported only allowed logical dependencies; euler_correction_differentiable_at failed directly and corrected_approx_holomorphic and euler_limit_holomorphic reported the inherited elaboration-error dependency sorryAx. The full final allowlist was not reached. All five remain unaccepted; 53 previously accepted declarations remain accepted.
- No explicit placeholder was added and no counterexample to a statement was identified.

## FV-009-03 — corrective submission
- Pinned [Mathlib FDeriv/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Calculus/FDeriv/Basic.lean) defines differentiableAt_const with explicit constant c. Supply (1 : ℂ) through a typed local proof hconst, then use hconst.sub and differentiableAt_id.sub hconst.
- All theorem statements, imports, dependency pins, warnings-as-errors and 58-declaration allowlist gate unchanged. No downstream identification proof submitted before acceptance. CI pending.

## FV-009-03 — PASS — 2026-11-28
- Exact commit: d37cae139f3fc5bf37dfc9e046ea9e943e2e7aeb
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46193016549 ; job 141127888184; success.
- Raw log reviewed: exact checkout, strict build success, final allowlist success. All 58 distinct declarations reported only propext, Classical.choice, Quot.sound. Five new declarations accepted after statement audit; L is holomorphic on D, not yet identified with zeta. No independent second kernel check.

## FV-009-04 — submitted
Study 009 Part C: five new declarations for reindexing finite sums, convergence to zeta for Re(s)>1, vanishing correction, corrected approximation convergence and equality of the chosen limit with zeta there. 58 of 63 submitted declarations accepted; strict CI pending. Connected-domain identity and full Euler estimate remain OPEN. No RH hypothesis.

## FV-009-04 — FAIL — 2026-11-28
- Exact mathematical commit: f723377ec435c31dc28d476887d55f3bfc86708d; [run 46193610950](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46193610950), job 141129734488.
- The documentation-only charter v0.2 commit b90941c604acfada1776adc69535db6c50abc7d1 also failed at [run 46194120162](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46194120162), job 141131343824. Both raw logs were reviewed; they exhibit the same two errors in unchanged mathematical code. Neither run is acceptance evidence.
- EulerRightHalfPlane.lean line 22: a general rewrite using Finset.sum_range_succ matched the range (N+1) on the left, not the range (N+1+1) on the right, leaving the successor goal unsolved.
- Line 38: simplification left HasSum of the explicit inverse-power function on one side and HasSum (dirichletWeight s) on the other; expose the lambda definition explicitly.
- euler_correction_tendsto_zero printed only permitted logical dependencies. Four other new declarations printed sorryAx due to the two direct elaboration failures and their downstream dependencies. Strict build failed before the final allowlist. No explicit placeholder or mathematical counterexample; all five remain unaccepted, 58 previously accepted.

## FV-009-05 — corrective submission under charter v0.2
- Use the already accepted finite_zeta_succ and the induction hypothesis, followed by the symmetric, explicitly instantiated Finset.sum_range_succ w (N+1). This fixes the direction and index rather than rewriting an unspecified occurrence.
- Explicitly change the HasSum goal to the lambda n ↦ (n:ℂ)^(-s), then normalize both sides by Complex.cpow_neg and one_div. No change to convergence hypotheses or mathematical content.
- Preserve all five statements, dependency pins, strict build and 63-declaration audit. Update the relevant discovery records in the same atomic commit, without rewriting the retrospective snapshot. No new mathematical route or rejected mathematical approach is asserted. Pending CI; connected-domain identity is still OPEN.

## FV-009-05 — PASS — 2026-11-28
- Exact commit: f0c53a6873456da87c67ed80ddcdecde940e30fd
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46194560378; job 141132716966; success.
- Reviewed raw log: matching checkout, strict build success, final allowlist success, 63 distinct declaration reports with only propext, Classical.choice, Quot.sound. All five Part C statements accepted after statement review. Agreement is only on Re(s)>1 at this milestone; no independent second kernel check.

## FV-009-06 — submitted
Study 009 Part D: four new declarations for preconnectedness of D, holomorphicity of zeta on D, identification L=ζ throughout D and the full Euler error estimate. 63 of 67 declarations accepted. The new proofs and associated records are submitted atomically; CI pending. The bound does not assert nonvanishing. No RH assumption or new mathematical dependency revision.

## FV-009-06 — FAIL — 2026-11-28
- Exact commit: ed04ca3f83bdded4036e57c95506a8787bb602cd; [run 46195178208](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195178208), job 141134645087.
- Strict build failed in EulerIdentification.lean line 107: field notation .mono on IsOpen.mem_nhds returns filter-set membership, not an explicitly typed Eventually proposition. Line 109: the line-leading dotted identity theorem invocation was parsed as an invalid dotted identifier (Complex.eqOn_of_preconnected_of_eventuallyEq); the equality goal remained unsolved.
- euler_domain_preconnected and riemann_zeta_holomorphic_on_euler_domain printed only propext, Classical.choice, Quot.sound. euler_limit_eq_zeta and riemann_zeta_euler_error_bound printed sorryAx due to elaboration failures. Final allowlist not reached. All four remain unaccepted; 63 prior declarations remain accepted.
- No mathematical counterexample or explicit proof placeholder; the convex-cover proof itself produced a clean dependency report.

## FV-009-07 — corrective submission
- Give the neighborhood condition a typed Eventually proof hnear, apply Eventually.mono to obtain eventual equality, and invoke AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq explicitly with typed analytic hypotheses hL and hZ and typed EqOn conclusion.
- Reviewed exact pinned Mathlib sources: [Order/Filter/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Order/Filter/Basic.lean), [Analysis/Analytic/Uniqueness.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Analytic/Uniqueness.lean), [Analysis/Complex/CauchyIntegral.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/Complex/CauchyIntegral.lean).
- No statement, hypothesis, import, dependency pin or strict verification gate change. 63 of 67 accepted; all four Part D declarations await CI. No downstream certificate submitted before acceptance.

## FV-009-07 — PASS — 2026-11-28
- Exact commit: c252af2831af8af8f2437565ff2f7ac4ffc13315; [run 46195589543](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195589543), job 141135920625; success.
- Reviewed raw log: matching checkout, strict build success, final allowlist success. All 67 distinct reports contain only permitted logical dependencies. All four Part D statements audited and accepted, including the full classical Euler bound on Re(s)>0, s≠1, N≥1. Study 009 complete; Study 006 analytic obligation closed. No second independent kernel check.

## FV-010-01 — submitted
Six declarations for generic certificate-score convergence and equivalence, exact Möbius specialization, discharge of the analytical error premise, fixed-M feasibility and sufficient RH target. 67 of 73 declarations accepted; strict CI pending. Universal existence of a suitable M in the right half-strip OPEN; no RH or novelty claim.

## FV-010-01 — PASS — 2026-11-28
- Exact commit: f1a24167d6ef2bb58fecf1105ed55764d2b3d95b; [run 46196373236](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46196373236), job 141138366525.
- Reviewed raw log and exact checkout: strict build success, final allowlist success; all 73 distinct reports match the expected declaration set, no unexpected logical axioms. All six Part A statements audited and accepted. Fixed-multiplier certificate feasibility is verified, not the universal existence of a Möbius multiplier. No independent second kernel check.

## FV-010-02 — submitted
Study 010 Part B: seven declarations concerning residual disk geometry, positive real scaling, a generic strictness counterexample, scaled Euler certificate feasibility and a sufficient directional RH criterion. 73 of 80 declarations accepted; strict CI pending. Universal positive-direction property of Möbius partial sums remains OPEN. No RH or novelty claim.

## FV-010-02 — PASS — 2026-11-28
- Exact commit: ab0dc04d3fc58b07f46ebca23cea1ef0111ef70b; [run 46196936635](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46196936635), job 141140178551.
- Reviewed raw log: exact checkout, strict build success, final allowlist success. All 80 distinct reports match the expected set, no unexpected logical axioms. Seven Part B statements audited and accepted. No universal directional assertion established; no independent second kernel check.

## FV-010-03 — submitted
Study 010 Part C: seven declarations for decreasing nonnegative weights preserving nonpositive partial sums, the positive damped-sum test, Möbius projection and real shifts, absolute-convergence reciprocal, and the shifted-ratio sufficient condition. 80 of 87 accepted; strict CI pending. No assertion of Möbius series convergence in the critical strip. Universal positivity of shifted ratios or other directional mechanism remains OPEN.

## FV-010-03 — FAIL — 2026-11-28
- Exact commit: 3c58b9e182f46da970c660bca5c00fdaa9ca5602; [run 46197706644](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46197706644), job 141142582109.
- Strict build stopped in MoebiusDamping.lean line 147. The preceding dsimp unfolded complex products and projections into real/imaginary coordinates; the subsequent rewrite by the complex associativity identity hm could no longer match the target. The raw goal explicitly showed the expanded coordinate expression.
- Six new declarations printed only propext, Classical.choice, Quot.sound. The final shifted_ratio_positive_implies_moebius_direction printed sorryAx due to the elaboration failure. Final allowlist not reached. All seven remain unaccepted; 80 prior declarations remain accepted.
- Technical proof-script failure, not a counterexample to the mathematical argument; no explicit placeholder was introduced.

## FV-010-04 — corrective submission
- Replace broad dsimp with an explicitly typed change preserving the complex product under the real projection. Instantiate the shift identity at n=i+1. Keep the existing ring identity hm and use a local lemma for real scalar multiplication under the real projection, avoiding ambiguous rewrites within nested products.
- Preserve all seven theorem statements, assumptions, imports, pinned dependencies, warnings-as-errors and the 87-declaration gate. 80 accepted; seven pending. No downstream mathematics submitted before acceptance.

## FV-010-04 — PASS — 2026-11-28
- Exact commit: c03b7926343e75d3cd9d5856554183b6d4a8d43c; [run 46198166647](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46198166647), job 141144036469.
- Raw log reviewed: exact checkout, strict build and final allowlist success; all 87 distinct reports match the expected set, no unexpected logical axioms. All seven Part C statements audited and accepted. No independent second kernel check.

## FV-010-05 — submitted
Eight declarations for real-axis zeta bounds and an explicit counterexample to necessity of the shifted-ratio sign test for Möbius directional feasibility. 87 of 95 declarations accepted; strict CI pending. The universal shifted-ratio test is rejected by a paper-proved real-axis obstruction, subject to formal acceptance. The broader directional condition and RH remain OPEN.

## FV-010-05 — FAIL — 2026-11-28
- Exact commit: 54a75e0b1d10c1d8613fb2cc4798d78ec656cd81; [run 46198896964](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46198896964), job 141146343995.
- Strict build failed in ShiftRatioObstruction.lean: line 46 used le_of_tendsto for the lower-bound goal 1≤Re ζ(x); its conclusion is an upper bound. Line 103 left a goal with dirichletWeight (2/3) after simp normalized the cast of the real fraction into complex division, preventing the real_dirichlet_weight rewrite.
- Four of eight new declarations printed clean dependency reports (real_dirichlet_weight, finite_zeta_real_coordinates, riemann_zeta_real_half_strip_negative_re, rpow_neg_two_thirds_lower). The two directly failed declarations and their two dependent declarations printed sorryAx. Final allowlist not reached. All eight remain unaccepted; 87 prior declarations remain accepted.
- Technical elaboration failures, no mathematical counterexample to the Part D argument.

## FV-010-06 — corrective submission
- Use ge_of_tendsto for the lower bound, checked against exact pinned [OrderClosed.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Topology/Order/OrderClosed.lean).
- Restore the explicit real-to-complex cast in the finite three-term calculation using change, then rewrite each dirichletWeight separately and simplify the natural casts and 1^r. The actual witness s=2/3, M=3 and all strict inequalities remain unchanged.
- No statement, assumption, import, dependency pin or audit change. 87 accepted, eight pending; no dependent research submitted before acceptance.

## FV-010-07 — preflight refinement of FV-010-06
- FV-010-06 commit 6d6b8590bbda9b4b207ccfe54736e0cbb016a582, [run 46199304267](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46199304267), was in progress at last observation; no outcome claimed.
- Preflight review identified an unnecessary reliance on definitional equality of real-cast division and complex division. Replace that change with a proved equality hcast using Complex.ofReal_div, and specialize the real weight lemma via an explicit local hw at the complex fraction.
- This is a proof-script refinement, not an observed additional CI failure. Preserve all eight statements and all 95 expected declarations. FV-010-07 pending.

## FV-010-06 and FV-010-07 — FAIL
- FV-010-06 exact commit 6d6b8590bbda9b4b207ccfe54736e0cbb016a582, [run 46199304267](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46199304267), job 141147682164: line 119 and 120, HPow ℂ ℝ synthesis failures in the explicitly cast real-power terms of the finite Möbius witness.
- FV-010-07 exact commit a668afd41d1356ea10d83ac2760ec2d7e455b789, [run 46199354589](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46199354589), job 141147844982: line 120, HPow ℂ ℝ synthesis failure in local hw, with subsequent unsolved goals at lines 120 and 103. The explicit fraction identity hcast itself succeeded.
- Both raw logs reviewed. Both corrected the limit lower-bound proof: six of eight new reports contain only allowed axioms, including real_half_strip_shift_ratio_negative. moebius_three_real_negative and its dependent shift_ratio_test_not_necessary printed sorryAx due to error recovery. Strict build failed; final allowlist not reached. All eight remain pending; 87 previously accepted.
- Classification: technical elaboration of overloaded power/coercion, not a mathematical counterexample.

## FV-010-08 — corrective submission
Use the explicit function Complex.ofReal on a real-power argument, rather than an outer type ascription to ℂ which propagates an unwanted expected type into the power expression. Keep the proved fraction cast hcast and specialize the already clean real_dirichlet_weight theorem directly with exact. Simplify only after rewriting the three terms. All eight theorem statements and 95-declaration audit unchanged. No downstream research until acceptance.

## FV-010-08 — FAIL (strict lint only)
- Exact commit: 4d4a35fe4e709415eb48a6d587d2165dbf314f39; [run 46199774523](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46199774523), job 141149133316.
- Raw log reviewed: sole Lean error at ShiftRatioObstruction.lean:123:24, unnecessarySeqFocus linter: "Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice".
- All eight new declarations printed exactly the permitted dependencies propext, Classical.choice, Quot.sound; no sorryAx in these reports. The proof elaboration errors from FV-010-05/06/07 are absent. However strict build returned exit code 1 and final 95-declaration gate was not reached. The eight declarations remain pending; 87 previously accepted.
- Classification: strict style-lint rejection, not mathematical or proof-elaboration failure.

## FV-010-09 — corrective submission
Replace the unnecessary sequence-focus operator with two sequential tactic lines (rw followed by simp). Keep warningAsError and unnecessarySeqFocus enabled. No theorem statement, premise, dependency pin, expected audit declaration or permitted axiom changed. 87 of 95 accepted; full strict CI pending.

## FV-010-09 — FORMAL-VERIFIED — 2026-11-29 (Algeria)
Exact verified commit 9fff1f5b1c98103ae5a1abf566b0bd43e0ab5f7e; [run 46200177488](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46200177488), job 141150374788. Strict build and explicit warningAsError audit passed. Independent log parsing matched 95 expected names to 95 unique names (190 reports including build and explicit audit), with zero missing, unexpected or disallowed reports. All eight new statements reviewed against Study 010 Part D; direct named project references inspected, with no RH or critical-strip inverse convergence premise. Pinned Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b unchanged. Runner emitted an actions/checkout Node.js 20 deprecation notice, not a Lean warning. Complete proof-term dependency extraction is not claimed.
95/95 declarations accepted; Part D and F-009 formally established. RH and the universal unshifted Möbius directional condition remain OPEN.

## FV-011-01 — submission (2026-11-29)
Five candidate declarations in InverseScoreOptimality.lean: inverse_score_at_reciprocal, inverse_score_large_error, inverse_score_small_error_optimal, inverse_score_exists_iff, adaptive_euler_disk_iff. Strict gate expanded to 100 names, all 95 accepted names retained. No dependency pin or allowlist change. 95 accepted, five pending. RH remains OPEN. [Study 011](../studies/011-inverse-score-optimality.md).

## FV-011-01 — FORMAL-VERIFIED — 2026-11-29 (Algeria)
Exact commit cece0818f68f6c88464e3445ecda74661113efa8; [run 46201393402](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46201393402), job 141154155832. Raw log inspected: strict build and explicit audit passed; 200 reports, 100 distinct expected declarations, no missing, unexpected or disallowed axiom reports. All five statements and named source dependencies reviewed. Nonvanishing is used only in the reverse direction of adaptive_euler_disk_iff, not as an unconditional premise for RH. The Node.js checkout deprecation notice is infrastructure-only. Complete proof-term dependency extraction remains outstanding.
100/100 declarations accepted. Study 011 Part A and the fixed-disk obstruction F-010 accepted (the minimum formula follows from the checked bounds and explicit attaining witnesses; no separate min declaration claimed). RH remains OPEN.

## FV-011-02 — submission
Study 011 Part B: finite multiplicative dilation sieve, exact corrected identity and explicit error. Eight new declarations: dilation_sum, dilation_sieved_sum, dirichlet_weight_norm, dilation_error_budget, dilation_euler_correction, sieve_approx_identity, sieve_approx_error, finite_euler_factor_nonzero. All 100 accepted declarations retained; gate expanded to 108. Pins and allowlist unchanged. Strict CI pending. RH OPEN.

## FV-011-02 — FORMAL-VERIFIED — 2026-11-29 (Algeria)
Exact commit 832c635b8f956e05784556e38fa3c1714ea5f864; [run 46202420881](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46202420881), job 141157396570. Strict build and explicit audit passed. Raw log parsed against expected names: 216 reports, 108 unique expected names, no missing, unexpected or disallowed reports. Eight new statements and named source references reviewed against Part B. No RH or critical-strip Euler-product convergence premise. Node.js checkout deprecation notice is infrastructure-only. Full proof-term dependency extraction not performed.
108/108 accepted. RH remains OPEN.

## FV-011-03 — submission
Study 011 Part C: correlated error via finite cell budgets, and dominance obstruction at equal maximum cutoff. Eight new declarations: shifted_disk_error, shifted_disk_certificate_dominated, dilation_increment_budget, sieve_correlated_error, sieve_correlated_budget_le, sieve_correlated_budget_le_old, sieve_correlated_certificate_dominated, sieve_original_certificate_dominated. All 108 accepted declarations retained; gate expanded to 116. Pins, strict lint and allowlist unchanged. Strict CI pending. RH OPEN.

## FV-011-03 — FAIL and charter-update reproducibility check (2026-11-29)
FV-011-03 failed at 0d0e46631e6fee75a25bce99161a6f62a542a604 ([run 46203249707](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46203249707), job 141160010081). The documentation-only charter v0.3 update at 7806ed28a633f474dda2a9f4917d50a05c897a1a reproduced the failure ([run 46204148235](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204148235), job 141162840040). Both raw logs inspected: sole original Lean error at CorrelatedSieve.lean:34:4, Nat.succ 0 * N <= p*N not simplified to N <= p*N by the restricted simp call. Four reports clean (shifted_disk_error, shifted_disk_certificate_dominated, sieve_correlated_error, sieve_correlated_certificate_dominated); four reports contain sorryAx from error recovery (dilation_increment_budget, sieve_correlated_budget_le, sieve_correlated_budget_le_old, sieve_original_certificate_dominated). Strict build failed; explicit final audit not reached. Technical elaboration/normalization failure, not mathematical refutation. All eight remain pending, 108 prior declarations accepted.

## FV-011-04 — corrective submission
FV-011-04 replaces the restricted simp proof by an explicit Nat inequality 1 <= p (omega) and a two-step calc using Nat.one_mul and Nat.mul_le_mul_right. No change to statements, assumptions, dependency pins, imports, 116-name audit or strict warnings.

## FV-011-04 — FORMAL-VERIFIED — 2026-11-29
Exact commit 7e17747881879bf555dca8b5bdbe6c3dda5dda4c; [run 46204725794](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204725794), job 141164649840. Raw log inspected: Lean 4.19.0, strict build and final explicit axiom audit passed; 232 reports, 116 distinct expected declarations, no missing, unexpected or disallowed reports. All eight statements and named source dependencies reviewed; proof-only Nat correction preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction remains outstanding.
116/116 accepted. F-011 accepted; RH OPEN.

## FV-011-05 — submission
Five declarations: weighted_cell_parts, midpoint_kernel_identity, bounded_weight_integral, midpoint_cell_bound, odd_sieve_midpoint_step. All 116 accepted declarations retained; strict 121-name gate pending. Local kernel and midpoint bound, not global tail bound or RH.

## FV-011-05 — FAIL (2026-11-29)
FV-011-05 failed at 42f5c901a84a6fccfd144f00c76226f93b28bf46, [run 46205856452](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46205856452), job 141168271591. Raw log inspected: four stuck IsLocallyFiniteMeasure metavariables at MidpointKernel.lean:21:13, 67:51, 82:13, 121:5; one unsolved coercion/reflexivity goal at 154:82. All five new axiom reports contain sorryAx from error recovery. Strict build failed before the explicit final audit. No mathematical counterexample identified; this is a technical elaboration/normalization incident, not a rejection of RP-009. 116 previously accepted declarations remain accepted.

## FV-011-06 — corrective submission
FV-011-06 specifies μ := volume at all 8 local intervalIntegrable_of_Icc calls (parameter inspected in pinned Mathlib MeasureTheory/Integral/IntervalIntegral/Basic.lean), explicitly rewrites the real endpoints of the two-unit integral, completes the cast equality by normalization/reflexivity, and uses a goal-safe final algebraic tactic sequence. All five statements and hypotheses, pins, 121-name gate and warning policy unchanged. No new mathematical results asserted.

## FV-011-06 — FAIL (2026-11-29)
FV-011-06 failed at b57e097108ade4a6ebe68c64243bf6e5bed4ebad, [run 46206249626](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46206249626), job 141169507713. Raw log inspected: previous IsLocallyFiniteMeasure and cast goal errors resolved. Strict lint errors unnecessarySeqFocus at lines 57 and 61, unreachableTactic at line 161; line 83 omitted the constant value in a local have, causing unsolved metavariables in bounded_weight_integral. Three reports clean (weighted_cell_parts, midpoint_kernel_identity, odd_sieve_midpoint_step); two contain sorryAx from error recovery (bounded_weight_integral, midpoint_cell_bound). Strict build failed before final explicit audit. All five remain pending. 116 accepted declarations unchanged. No mathematical counterexample identified.

## FV-011-07 — corrective submission
FV-011-07: use sequential convert/ring instead of unnecessary sequence focus; give hJ its exact IntervalIntegrable type with explicit constant 1/2 and volume; remove the unreachable trailing rfl in the cast proof. All theorem statements, hypotheses, dependencies, pins, strict warning policy and 121-name gate unchanged. No dependent global tail work submitted.

## FV-011-07 — FAIL (2026-11-29)
FV-011-07 failed at 039c086bb602e1256f3903a5bee46ba141a3b422, [run 46206695753](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46206695753), job 141170924114. Raw log inspected: all five new declarations report only propext, Classical.choice, Quot.sound; no unsolved mathematical goals or sorryAx reports in the new module. Four strict unnecessarySeqFocus lint errors at lines 157:16, 159:16, 164:14, 168:31. No other reported Lean errors in the module. Strict build failed before final explicit audit. The five declarations remain PAPER-PROVED pending the complete gate; 116 accepted declarations unchanged.

## FV-011-08 — corrective submission
FV-011-08 replaces the four flagged <;> tactic sequences with ordinary sequential tactics. The log explicitly identifies each sequence as unnecessary. No theorem statement, hypothesis, import, dependency pin, audit name, axiom allowlist or linter setting changes. No dependent tail proof submitted.

## FV-011-08 — FORMAL-VERIFIED — 2026-11-29
Exact commit 351f67428e6fb647383fbd5ee3e1e641b1fd1e41; [run 46207049371](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207049371), job 141172042744. Raw log inspected: Lean 4.19.0, strict build and explicit audit passed; 242 reports, 121 distinct expected names, no missing, unexpected or disallowed reports. All five statements and named source dependencies reviewed. Proof-only corrections preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction outstanding.
121/121 accepted. RH OPEN.

## FV-011-09 — submission
Eight declarations: zeta_power_second_derivative, zeta_power_second_derivative_norm, zeta_midpoint_cell_error, odd_sieve_step_bound, odd_sieve_finite_budget, odd_sieve_budget_nonneg, odd_sieve_second_order_error, odd_sieve_second_order_certificate. Global second-order error and strict nonvanishing test submitted; all 121 accepted names retained, 129-name strict audit pending. No certificate superiority or RH claimed.

## FV-011-09 — FORMAL-VERIFIED — 2026-11-29
Exact commit 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b; [run 46207775193](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207775193), job 141174320180. Raw log inspected: Lean 4.19.0, strict build and final explicit audit passed; 258 reports, 129 distinct expected names, no missing, unexpected or disallowed reports. All eight statements and named project/source dependencies reviewed. No nonvanishing assumption in the error theorem. Node.js checkout deprecation is infrastructure-only. Full proof-term extraction outstanding. Charter v0.4 commit acd8ee98bd322f268083f0b5c6f2bbbddd26041c also has a successful run 46208277975 (status checked, not used in place of the exact mathematical audit).
129/129 accepted. RH OPEN.

## FV-011-10 — submission
Eleven declarations: trapezoid_kernel_identity, trapezoid_cell_bound, zeta_trapezoid_cell_error, endpoint_step_identity, endpoint_step_bound, endpoint_finite_budget, endpoint_budget_nonneg, endpoint_second_order_error, endpoint_second_order_certificate, odd_sieve_endpoint_identity, odd_sieve_endpoint_budget_ratio. Stronger ordinary endpoint baseline and exact comparison identities; 129 accepted names retained; strict 140-name audit pending. No actual coverage superiority or RH claimed.

## FV-011-10 — FAIL (2026-11-29)
FV-011-10 failed at e7ab4828cb81dff515d14375af61795a23b71a79, [run 46233661254](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46233661254), job 141254822776. Raw log inspected: EndpointCorrection.lean:38:6 failed rewriting an unapplied lambda expression; line 63:62 parser rejected nested closing brackets (the bound goal remained); line 121:2 ring failed to identify integral endpoints with different Nat-to-real cast syntax; line 214:57 budget ratio left inverse denominators unnormalized. Of eleven new reports, endpoint_budget_nonneg and odd_sieve_endpoint_identity had only allowed axioms; nine contained sorryAx through error recovery. Strict build failed before final explicit audit. All eleven remain PAPER-PROVED, 129 accepted unchanged. No mathematical counterexample found.

## FV-011-11 — corrective submission
FV-011-11 corrective submission: use simp for beta reduction and boundary evaluations in weighted integration by parts; name the scalar norm equality separately; normalize the natural-to-real successor cast in both the identity and target; factor the budget denominator and rewrite nested division without imposing any nonzero hypothesis. Proof scripts only; all eleven statements, hypotheses, named dependencies, environment pins, warning policy and 140-name audit retained. No dependent comparative proof submitted before acceptance.

## FV-011-12 — targeted refinement
FV-011-12 preemptive refinement of FV-011-11: the latter is commit f2e9d6c926c161c9d1f4f4e7c65a225ca8f51c47, [run 46235050215](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46235050215), in progress when inspected. Diff review identified that the unrestricted reverse nested-division rewrite could match the left-hand denominator rather than the intended right-hand one. Instantiate all three arguments to target the factored right-hand denominator only. This is not an observed CI failure or new mathematical obstruction. All statements and gate unchanged; 129 accepted, 11 pending.

## FV-011-11 / FV-011-12 — FAIL (2026-11-29)
FV-011-11 (commit f2e9d6c926c161c9d1f4f4e7c65a225ca8f51c47, [run 46235050215](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46235050215), job 141259116592) and FV-011-12 (commit 405f22ef0a952e80ccd81c476ddbf80691138215, [run 46235110430](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46235110430), job 141259305491) both failed on the unknown identifier div_div_eq_div_mul at EndpointCorrection.lean:220:8. Raw logs inspected: the previous four-site failure was reduced to the budget ratio proof; the other ten new declarations printed clean axiom reports in FV-011-12. The final strict gate was not reached. No mathematical rejection and no separate acceptance.

## FV-011-13 — corrective submission and independent audit
FV-011-13 replaces the unknown identifier with div_mul_eq_div_div, checked in the pinned Mathlib [Algebra/Group/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Algebra/Group/Basic.lean). This lemma has the required direction a/(b*c)=a/b/c; no nonzero premise is added. All mathematical statements and dependency pins are unchanged. The existing gate is strengthened to check every explicit axiom report, unexpected names and duplicates, while retaining all 140 names and the identical axiom allowlist. A separate dependency-audit workflow is submitted; it does not substitute for the mathematical gate. All eleven remain PAPER-PROVED until exact CI acceptance.
Historical re-audit: [HA-001](historical-audit-001.md), all 21 previous accepted runs independently checked against their exact historical workflows and raw logs (2,714 reports, no missing, unexpected or disallowed entries). The local execution environment lacks Lean, Lake and Elan and cannot resolve github.com. No local build or completed graph extraction claimed.

### Independent extraction incident
Initial extraction run [46236424894](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46236424894), job 141263352800, exact commit 9b8d6be1aa32e81ba325c9597d8129a50ee77744: the strict project build completed and all eleven new endpoint declarations printed only allowed axioms, but the extractor stopped on a missing kernel declaration named _obj. The error is in the independent audit tool, not in the mathematical proof build. Its source and edge type are not yet established. Do not whitelist or discard it. The diagnostic refinement preserves every missing reference and all incoming edges, distinguishes elaborator-only from absent names, traverses all accessible nodes, and fails validation if any unresolved references remain. Upload the graph/diagnostic even on failure. Full extraction is not accepted before this issue is understood.

## FV-011-13 — FORMAL-VERIFIED — 2026-11-29
FV-011-13 FORMAL-VERIFIED under the charter v0.4 mathematical acceptance gate: exact commit 9b8d6be1aa32e81ba325c9597d8129a50ee77744, [run 46236424934](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46236424934), job 141263353089. Run metadata and raw logs independently inspected: successful strict build; 280 reports, exactly 140 distinct expected names, two reports per name, no missing/unexpected names or disallowed axioms; strengthened explicit gate printed 140 expected names with no duplicates, missing or unexpected reports. All eleven statements and named source dependencies reviewed in EndpointCorrection.lean: unchanged hypotheses and conclusions, no RH or nonvanishing premise in the global error bound; certificate is conditional, exact algebraic comparison does not establish coverage dominance. Lean 4.19.0 and Mathlib pin retained. Separate complete dependency extraction remains unresolved (_obj reference in audit tool); no independent local build claimed.
140/140 accepted. RH OPEN. The additional user-requested complete term extraction and local reproduction are separate unfinished audit obligations; do not infer their success from this acceptance.


## HA-002 — audited proof-term dependency extraction (2026-11-29)

Recovered graph artifact 15301931920 from [run 46237196070](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46237196070), generated at `2e6d5477e15b2ed09eb71f84c320cfaf2869cae6`. Extractor source, mathematical modules and the strict 140-name allowlist are unchanged at the later audit commits. Local optimized validation with all 140 roots: 140/140 present; 53,181 reachable kernel declarations; zero unresolved names in the audited closure; and only `propext`, `Classical.choice`, `Quot.sound`. The module-wide graph contains three unresolved names (`_obj`, `_neutral`, `Multiset.product._rarg`), all outside the audited closure. Their incoming edges are recorded in [dependency-graph.md](dependency-graph.md); none is whitelisted or deleted.

The local Python validator passed in 15.61 seconds at approximately 149 MB RSS. This is validation of the recovered graph, not a local Lean rebuild; the local container lacks Lean/Lake/Elan and cannot resolve github.com. Fresh remote extraction and validation completed successfully in [run 46242071545](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46242071545), commit `e049860ed7bf4b09c4a19160ae096a9b236a925c`, extract job `141280904947`, validate job `141281968842`. Artifacts: graph ID `15302318078`, validation ID `15302736162`. The inspector confirmed all six source declarations are `unsafe=true`, `partial=false`; all three unresolved names are absent from the 140-root audited closure. RH remains OPEN; no mathematical claim is changed by the graph audit.


### HA-002 final status — REMOTE AUDIT PASS

The 140-declaration proof-term dependency graph has been extracted from kernel-checked Lean expressions and independently validated. The exact run is [46242071545](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46242071545): build and provenance inspection succeeded; extraction succeeded; independent validation succeeded. Result: 140/140 roots, 53,181 reachable kernel declarations, zero unresolved names in the audited closure, 1,972,772 edge occurrences, and only `propext`, `Classical.choice`, `Quot.sound`. The three module-wide unresolved names are confined to six `unsafe` generated `_cstage2` declarations and remain outside the audited closure. No `sorry`, `admit`, or axiom allowance was introduced. Local Python validation passed; a local Lean rebuild remains unavailable in this execution environment, while the pinned remote Lean build passed. The complete module-wide graph still records the three non-kernel references separately; do not describe the entire module graph as having zero unresolved names.


### Independent repeat — PASS

A second complete remote extraction and validation after the workflow path-filter change succeeded at [run 46242214221](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46242214221), commit `3be93f11b8d21bbb6f6baa20cf0fa03bfdf3aa1e). Extract job `141281339066` and validate job `141282415477` both succeeded, including the targeted provenance inspector. Artifact IDs: graph `15302477765`; validation summary/diagnostic `15302626810`. The summary binds to commit `3be93f11b8d21bbb6f6baa20cf0fa03bfdf3aa1e` and independently reproduces the same counts: 140 audited roots, 53,181 reachable kernel declarations, zero unresolved names in the audited closure, 1,972,772 edge occurrences, and exactly the three permitted axioms. The three module-wide unresolved names remain separately reported and outside the audited closure.

## FV-011-14 — submission (Part G)
Five declarations: endpoint_dilation_budget, halfplane_norm_comparison, odd_sieve_endpoint_dominated_of_increment, odd_sieve_endpoint_dominated_in_sector, second_order_scalar_budget_countermodel. PAPER-PROVED; 145-name strict gate pending; 140 accepted unchanged. See Study 011 Part G. HA-002 audited 140-root closure complete remotely. Local Lean reproduction deferred by owner. No RH or universal dominance claim.

### FV-011-14 — FORMAL-VERIFIED (2026-11-29)
Exact commit e0d3752134b63ae5752b30277ee8d328617b53b2, [mathematical run 46280498757](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46280498757), job 141401341137. Raw log and exact workflow inspected: strict build, 290 reports, 145 expected distinct declarations, exactly two reports per name, no missing/unexpected/disallowed names; explicit audit passed. All five statements reviewed, with phase hypothesis and increment bound retained; scalar witness is abstract, not an actual zeta witness. Separate [dependency run 46280498768](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46280498768), validation job 141402602080: exact commit, 145 audited roots, 220 project roots, 53,188 reachable kernel declarations, 1,973,694 edge occurrences, zero unresolved in audited closure; only the three permitted axioms. RH OPEN; 145 accepted. Local Lean reproduction deferred.

## FV-011-15 — submission (Part H)
Five declarations: directional_square_identity, directional_disk_bound, directional_budget_le_triangle_of_failure, odd_sieve_endpoint_dominated_of_direction, directional_budget_strict_gain. PAPER-PROVED; strict 150-name gate and dependency audit pending; 145 accepted. See Part H. No unconditional nonvanishing or novelty claim.


### FV-011-15 — FORMAL-VERIFIED (2026-11-29)
Exact commit e80d81d05e572ae9744618688f732b2183808639; [strict run 46298203719](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46298203719), job 141456906853. Independently parsed raw logs against exact workflow: 300 genuine reports, 150 distinct names, twice each (build and explicit audit), no missing, extra or disallowed reports. Strict build and final explicit 150-name gate passed. Five statements and dependencies reviewed; finite-center diagnostic only. [Dependency audit 46298203629](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46298203629), extract 141456906675, validate 141458309537: 150 audited roots, 228 project roots, 53,201 reachable kernel declarations, 1,974,933 global edge occurrences, zero unresolved within audited closure, only the three allowed logical axioms. Three unresolved references remain outside closure. Artifacts 15325425897 (graph, 11,367,362 bytes) and 15324708862 (validation, 5,838 bytes). Lean 4.19.0 and Mathlib pin unchanged. Local Lean reproduction deferred. RH OPEN; 150 accepted.

## FV-011-16 — submission
Eight declarations, 158-name gate pending. 150 accepted. Study 011 Part I; independent recentering and strict same-cutoff comparison candidate, exploratory numeric scan only. RH OPEN.


## FV-011-16 failure / FV-011-17 corrective submission
Exact failed commit b0e0faed65411209353062c57996ad677396d5ae; [strict run 46300440969](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46300440969), job 141463863066; [dependency run 46300440921](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46300440921), extract job 141463862936, validation skipped. Raw logs show three primary sites: line 37 integral_sub rewrite cannot match pointwise scalar multiplication; lines 201 and 224 unexpected token closing brackets in inline norm proofs. Secondary unclosed goals and all eight reports contain error-recovery sorryAx; no new declaration accepted. FV-011-17 gives explicit IntervalIntegrable types for the two scaled integrands and separates the scalar norm equalities into named facts. Mathematical statements, hypotheses, imports, pins and 158-name gate unchanged. No dependent mathematical work until acceptance; 150 accepted, RH OPEN.


## FV-011-17 failure / FV-011-18 corrective submission
Exact failed commit 3a7f7d219e1d6163fa2d17ae8fec0c5693b6ac8c; [strict run 46302120068](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46302120068), job 141469166449; [dependency run 46302120065](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46302120065), extract job 141469166211, validation skipped. Both raw logs inspected: previous three primary sites eliminated. Single remaining error at CenteredEndpoint.lean:210:4, linarith cannot close convergence goal because unfolding endpointDerivative at hu changes the norm atom on its left side while the goal retains the definition. Six new declarations report only allowed axioms; centered_endpoint_error and centered_endpoint_certificate contain error-recovery sorryAx. FV-011-18 proves the exact derivative norm as a separate local equality and rewrites only that norm in hu; restricts linear arithmetic to the six relevant inequalities. No change to statements, hypotheses, pins, imports, 158-name gate or allowlist. 150 accepted; eight remain PAPER-PROVED pending complete gate; RH OPEN.


## FV-011-18 — FORMAL-VERIFIED (2026-11-29)
Exact commit 930d787c2ed069e1c5207a7bd6fa430ad9be88ef; [strict run 46302773847](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46302773847), job 141471214311. Independently parsed raw logs against exact workflow: 316 reports, 158 distinct names twice each, no missing, extra or disallowed names, strict build and explicit audit PASS. [Dependency run 46302773922](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46302773922), extract 141471214708, validate 141472690785 both PASS. 158 audited roots, 244 project roots, 53,217 audited reachable kernel declarations, 1,977,917 global edge occurrences, zero unresolved in audited closure; only propext, Classical.choice, Quot.sound. Three previously identified non-kernel references outside closure retained. Both artifacts downloaded and local SHA256 matched GitHub: graph 15327016560 (11,384,313 bytes; 9691ec3025386189f3f6dd396bc05cd904739a241132c6731e0d6410c0bd09fe), validation 15326666811 (6,139 bytes; 9d881ef7a25f1da62cbbfe0bf513d968d1579299e91b6c2831140b1940bc1242). Independent Python traversal from the 158 summary roots reproduced closure, edge count, zero missing and three axioms. Local Lean rebuild deferred. RH OPEN; 158 accepted.

## FV-011-19 — submission
mean_zero_trapezoid_cell_bound, zeta_power_third_derivative, zeta_power_third_derivative_norm, zeta_mean_trapezoid_cell_error, mean_endpoint_step_bound, mean_endpoint_finite_budget, mean_endpoint_error, mean_endpoint_certificate. PAPER-PROVED; 166-name gate pending. 158 accepted; Study 011 Part J. RH OPEN.


## FV-011-19 failure / FV-011-20 corrective submission
Exact failed commit 7381001be60448d3dc29e89a7d9f00469c0c1f87; [strict run 46304107214](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46304107214), job 141475426726; [dependency run 46304107138](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46304107138), extract 141475426415; validate 141476780312 skipped. Both raw logs inspected. Two primary errors: line 57 unnecessarySeqFocus linter under warningAsError; line 180 type mismatch after an unqualified reverse mul_sub rewrite factored the complex derivative difference rather than the intended real budget difference. Four declarations report only allowed axioms; remaining four report error-recovery sorryAx from mean_endpoint_step_bound. FV-011-20 replaces unnecessary sequencing with separate ring tactic, removes ambiguous reverse rewrite and normalizes multiplication over subtraction in both statement and source via simpa only. No statement, definition, hypotheses, workflow, pin or linter changes. 158 accepted, 8 pending full 166-name gate; RH OPEN.


## FV-011-20 — FORMAL-VERIFIED (2026-11-29)
Exact commit 78a5973277a540a59a61ce035df910103f5100a2; [strict run 46304699342](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46304699342), job 141477263291. Parsed raw logs against exact workflow: 332 reports, 166 distinct names twice each, no missing, extra or disallowed names. Strict build and explicit gate PASS. [Dependency run 46304699343](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46304699343), extract 141477263223 and validate 141478994255 PASS. 166 audited roots, 262 project roots, 53,240 audited reachable kernel declarations, 1,980,886 module-wide edge occurrences, zero unresolved in audited closure; only propext, Classical.choice, Quot.sound. Three previously identified non-kernel references outside closure retained. Both artifacts downloaded and SHA256 matched GitHub: graph 15327935212 (11,402,953 bytes; 98b91594892fbd22a0ec51f99a6683cc08898da205ba83902b393161d9776497), validation 15327717309 (6,445 bytes; dcf50b6f3ef7f42f39864f6c4541689009977faefa5d177f652ca9d52add69e5). Independent local Python traversal from the 166 summary roots reproduced counts, zero missing and three axioms. Local Lean rebuild deferred. Re-executed Part J numerical interval witness at 45 digits and reproduced all three published ratios. RH OPEN; 166 accepted.

## FV-011-21 — submission
fourth_trapezoid_cell_bound, zeta_power_fourth_derivative, zeta_power_fourth_derivative_norm, zeta_fourth_trapezoid_cell_error, fourth_endpoint_step_bound, fourth_endpoint_finite_budget, fourth_endpoint_error, fourth_endpoint_certificate, hybrid_endpoint_error, hybrid_endpoint_certificate. PAPER-PROVED; 176-name gate pending. 166 accepted; Study 011 Part K. RH OPEN.


## FV-011-21 — FORMAL-VERIFIED (2026-11-29)
Exact commit e93d797aa3477a87f7948bbf69792b179d3b364f; strict run 46305917867, job 141481089886: independently parsed exact workflow and raw logs, 352 reports, 176 distinct expected names twice each, no missing, extra, disallowed names; strict and explicit gates PASS. Dependency run 46305917859, extract 141481089897, validate 141482989495 PASS. 176 audited roots, 281 project roots, 53,259 audited kernel declarations, 1,983,758 global edge occurrences, zero unresolved in audited closure, only Classical.choice, Quot.sound, propext. Three known non-kernel references outside audited closure retained. Both ZIPs actually downloaded; local sha256sum matched metadata: graph 15327966323 (11,420,607 bytes; aa4685736dbe001d5fde15f63227fe5c989f2b6afa9448c74e44f4cfd5fc47bf), validation 15328056246 (6,759 bytes; b58fd69e5a5064741b313351089fced739a66ae8a750f89a2f757030b8a40519). Independent local Python JSONL adjacency traversal from 176 summary roots reproduced 53,259 nodes, 1,983,758 global edge occurrences, zero unresolved, three axioms. Re-executed Part K mpmath.iv 45-digit witness; reproduced scores 0.66831933249..., 4.10901146733..., W/R=0.16264722982.... Local Lean rebuild still unavailable. 176 accepted, RH OPEN.
FV-011-20 owner archive https://drive.google.com/drive/folders/19HcFnA_gE3-bn4PTN2SeiBH6LReqqri1 verified listing: both expected ZIP names and sizes (11,402,953 and 6,445); Drive-copy hashes not independently checked.

## FV-011-22 — submission
finite_dirichlet_norm_le_integral, mean_endpoint_norm_upper, hybrid_endpoint_fails_of_upper, scaled_height_obstruction. PAPER-PROVED; 180-name gate pending; 176 accepted. Study 011 Part L. The full normalized-height linkage is not yet formalized. RH OPEN.


## FV-011-22 — FORMAL-VERIFIED (2026-11-29)
Exact commit f363a5307ef4105dbdf64bdb985e2e35f841e71d; [strict run 46308332609](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46308332609), job 141488729896. Parsed raw logs against exact workflow: 360 reports, 180 distinct expected names twice each, no missing, extra or disallowed names. Strict build and explicit gate PASS. [Dependency run 46308332465](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46308332465), extract 141488729527 and validate 141490526390 PASS. 180 audited roots, 291 project roots, 53,269 audited reachable kernel declarations, 1,984,966 module-wide edge occurrences, zero unresolved in audited closure; only Classical.choice, Quot.sound, propext. Three known non-kernel references outside closure retained. Both downloaded ZIPs independently hashed in local container and matched metadata: graph 15329191413 (11,427,563 bytes; f5675cfdcbf9009a631c0a8a720ee569d6a2108631d8412e3206e99b5194695f), validation 15328104288 (6,917 bytes; a9725bf5f39e66af39e5459b2b98d141f5830e757744342f8f53bf1a699e2f95). Independent Python JSONL adjacency traversal reproduced all 180 roots, 291 project roots, 53,269 reachable nodes, 1,984,966 edges, zero missing and exactly three allowed axioms. Local Lean rebuild unavailable. The four component statements accepted; unconditional height linkage not covered by this gate. RH OPEN; 180 accepted.

## FV-011-23 — submission
height_normalized_upper, height_normalized_third_lower, height_normalized_fourth_lower, hybrid_height_obstruction, hybrid_strip_cutoff_obstruction. PAPER-PROVED; 185-name gate pending. 180 accepted. Study 011 Part M. RH OPEN.


## FV-011-23 failure / FV-011-24 corrective submission
Exact failed commit 5300d4d409909d703c2b6960620fcf9203518b48; strict run 46309627629 job 141492857378, dependency run 46309627560 extract job 141492857212, validation 141494350339 skipped. Both raw logs inspected. Eight reported error sites: six exact_mod_cast failures (lines 15,16,64,114,167,168) because local let n hid the real cast of N; two residual algebra goals at lines 82–86 and 136–140 after field_simp/ring (True ∨ p = 0). All five new axiom reports contain error-recovery sorryAx; no new statement accepted. FV-011-24 exposes the real casts explicitly using change before exact_mod_cast; replaces the two problematic denominator clearing proofs with eq_div_iff and explicit associativity and div_mul_cancel₀. All five theorem headers unchanged by exact comparison. No weakening of hypotheses, pins, allowlist, strict gate or linter. 180 accepted; five PAPER-PROVED pending full 185-name gate; RH OPEN. Owner archive of FV-011-22 https://drive.google.com/drive/folders/1MgbqwoKaiEKFu1ZuKbTduMAmIkxJOEvx verified listing: graph 15329191413 ZIP (11,427,563 bytes), validation 15328104288 ZIP (6,917 bytes). Both names and sizes match GitHub metadata; Drive-copy hashes not independently checked.


## FV-011-24 — FORMAL-VERIFIED (2026-11-29)
Exact commit 69d2197bd2e2c1b1e140e2b1fa01a4803e8547eb; [strict run 46311574004](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46311574004), job 141498930240. Independently parsed raw logs against exact workflow: 370 genuine reports, 185 distinct expected names twice each, no missing, extra, wrong multiplicity or disallowed axioms. Strict build and explicit gate PASS. [Dependency run 46311574027](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46311574027), extract 141498930177 and validate 141500848014 PASS. 185 audited roots, 298 project roots, 53,276 audited reachable kernel declarations, 1,986,550 module-wide edge occurrences, zero unresolved in audited closure; only Classical.choice, Quot.sound, propext. Three known module-wide unresolved outside closure retained (_obj, _neutral, Multiset.product._rarg). Both ZIPs downloaded and independently hashed in local container; match metadata: graph 15330092711 (11,436,101 bytes; 8ed8bd34ee24c50720633f9a490c692b196999d0eeabcfbf4c0d985f13219e53), validation 15330755620 (7,057 bytes; 7a708a735e5b42fcb4c37365951e3bf621f74f2966e5aee9a6834852bae8d537). Independent Python JSONL adjacency traversal from 185 summary roots reproduced 298 project roots, 53,276 reachable nodes, 1,986,550 edges, zero unresolved in closure and exactly the three allowed axioms. Local Lean rebuild deferred. Full height and strip cutoff obstructions now formally verified, 185 accepted. RH OPEN.

## FV-011-25 — submission
geometric_sum_identity, geometric_block_closed_form, geometric_block_error, block_square_sum, geometric_block_quadratic_error, geometric_block_norm_upper, block_recenter_error, hybrid_geometric_block_certificate. PAPER-PROVED; 193-name gate pending; 185 accepted. Study 011 Part N. Zeta-specific per-term bound and decomposition still paper-only. RH OPEN.


## FV-011-25 — FORMAL-VERIFIED (2026-11-29)
Exact commit 9976a6e7dfe41c1f0858c4e7e941bc85313704cd; strict run 46312911284 job 141503158762: 386 genuine reports, 193 expected names twice each, no missing, extra, wrong multiplicity or disallowed axioms. Strict build and explicit gate PASS. Dependency run 46312911280, extract 141503158627 and validate 141505026027 PASS. 193 audited roots, 307 project roots, 53,287 audited reachable kernel declarations, 1,987,786 module-wide edge occurrences, zero unresolved in audited closure; only Classical.choice, Quot.sound, propext. Three known unresolved outside closure retained. Downloaded ZIPs hashed in container and matched metadata: graph 15330980967 (11,442,987 bytes; 4b12454e8448906d40ebc29b0d6b58d6f0643e7301c973aeafd99212abec1599), validation 15330773114 (7,247 bytes; db4d2e1feb0527fc83f029480bed13dd93df2b30fa400f4598a699cf6cba0fde). Independent Python graph traversal reproduced all counts and three axioms. Re-executed 45-digit interval witness: new margin 0.0691329192836999..., old -0.1418901954531878..., actual block residual 0.00153079852193868...; asserts passed. Local Lean rebuild deferred. FV-011-24 archive https://drive.google.com/drive/folders/1GDmImvGd0HzHMTThld7ZgVh5guM9XAnE listing matches both expected names and sizes; Drive-copy hashes not checked directly. 193 accepted; RH OPEN.

## FV-011-26 — submission
log_linearization_error, negative_exp_segment_bound, dirichlet_block_exp_identity, geometric_ratio_power, dirichlet_geometric_point_error, dirichlet_geometric_block_error, dirichlet_geometric_block_norm_upper. PAPER-PROVED; 200-name gate pending; 193 accepted. Study 011 O. Exact full-center decomposition remains pending. RH OPEN.


## FV-011-26 failure / FV-011-27 corrective submission (2026-11-29)
Exact failed commit 0978c5761a35b3ceb970146156bc5ee7a50d04b6; strict run 46314717766 job 141508875230, dependency run 46314717715 extract job 141508875001, validation 141510508579 skipped. Both raw logs inspected. Four primary error sites in DirichletGeometricBlock.lean: 46:44 membership proof le_rfl not elaborated as 0∈Ici 0; 89:4 redundant ring after field_simp closed goal; 106:29 rewrite ofReal_div failed because target already displays complex division; 127:2 change failed because cast of real division and division of casts are not definitionally equal. negative_exp_segment_bound reports only the three allowed axioms; other six report error-recovery sorryAx, so none of the seven is accepted under the complete gate. FV-011-27 uses explicit Set.mem_Ici.mpr, removes redundant ring, normalizes nat casts after exp_nat_mul, and supplies a named cast equality via pinned Complex.ofReal_div (r s : ℝ) before changing the pointwise target. Exact comparison of all seven theorem headers confirms unchanged statements; no definitions, imports, dependency pins, allowlist, lint or gate altered. 193 accepted, seven PAPER-PROVED pending 200-name gate; RH OPEN. Owner archive FV-011-25 https://drive.google.com/drive/folders/1MNMM0VMWF3Aw68QC0sAmr4h2SJ3-V4Z7 verified listing: graph 15330980967 ZIP (11,442,987 bytes), validation 15330773114 ZIP (7,247 bytes). Names and sizes match GitHub; Drive-copy hashes not independently checked.


## FV-011-27 — FORMAL-VERIFIED (2026-11-29)
Exact commit 3b40720fab231a7074ad9ed4403671d57e88394b; strict run 46315868731 job 141512482591: independently parsed exact workflow and raw logs, 400 genuine reports, 200 expected names twice each, no missing, extra, wrong multiplicity or disallowed axioms. Strict build and explicit gate PASS. Dependency run 46315868725, extract 141512482492 and validate 141514526393 PASS. 200 audited roots, 319 project roots, 53,358 audited reachable kernel declarations, 1,992,741 module-wide edge occurrences, zero unresolved in audited closure; only Classical.choice, Quot.sound, propext. Three known unresolved outside closure retained. Both ZIPs downloaded and sha256sum executed in local container: graph 15332226609 (11,473,705 bytes; f7b4ba1ab359a7898c8e6b241a06310a31bc44e4febbe2555f03d9c3991aaab8), validation 15331234130 (7,464 bytes; b374a3b160a163a58bd855a60129474e1a0fdbb48add0f905b9943af2709bdd4); both match GitHub metadata. Independently executed Python JSONL adjacency traversal from summary roots, reproduced 200 audited roots, 319 project roots, 53,358 reachable nodes, 1,992,741 edges, empty missing set, exactly three allowed axioms and same three outside unresolved. Local Lean rebuild deferred. Seven analytic statements accepted; 200 accepted total, RH OPEN.

## FV-011-28 — submission
dirichlet_geometric_ratio_ne_one, dirichlet_geometric_closed_form, finite_zeta_block_split, partition_exact_sum, partition_geometric_error, partition_mean_error, partition_hybrid_error, partition_hybrid_certificate, partition_certificate_dominated. PAPER-PROVED; 209-name gate pending; 200 accepted. Study 011 P. Asymptotic representation count and empirical test not formalized. RH OPEN.


## FV-011-28 — FORMAL-VERIFIED (2026-11-29)
Exact commit fe32880f138a2865dc0943d0a0df21a9702348f9; strict run 46317383816 job 141517287598: parsed exact workflow and raw logs, 418 genuine reports, 209 expected names twice each, no missing, extra, wrong multiplicity or disallowed axioms. Dependency run 46317383841 extract 141517287786 and validate 141519284016 PASS. 209 audited roots, 353 project roots, 53,376 audited reachable kernel declarations, 1,994,438 module-wide edge occurrences, zero unresolved in audited closure; exactly Classical.choice, Quot.sound, propext. Four module-wide unresolved outside closure: previous three plus _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg (new private generated name; provenance classification not yet independently established). Both ZIPs downloaded and SHA256 computed via container sha256sum: graph 15332262550 (11,484,832 bytes, 762c0a66c9196d2d8ca5e8915a260fff529f4df843f30fc41267257c74421717), validation 15332293749 (7,956 bytes, 8ee85f615e75f4a95ed58438440b1b0f1e6ff812e80284274717a7e678183330); matched GitHub metadata. Independently executed Python JSONL adjacency traversal: reproduced 209 roots, 353 project roots, 53,376 reachable nodes, 1,994,438 edges, empty missing set, exactly three allowed axioms and four outside unresolved. Archive FV-011-27 https://drive.google.com/drive/folders/1LdAOzefCxvgCld6srKAfGrNrsD-ABEbE verified exact names/sizes; Drive hashes not checked directly. Local Lean rebuild deferred. 209 accepted, asymptotic representation result paper-only; RH OPEN.

## FV-011-29 submission
balanced_fourth_cell_bound, zeta_balanced_fourth_cell_error, balanced_fourth_step_bound, balanced_fourth_finite_budget, balanced_fourth_error, balanced_fourth_budget_half, balanced_fourth_displacement, oscillatory_fourth_error, oscillatory_fourth_dominates, oscillatory_fourth_certificate. PAPER-PROVED; 219-name gate pending. 209 accepted. Part Q. RH OPEN.

FV-011-29 submission revision: immediate readback detected one indentation defect in the nested convergence proof, corrected before evaluating gates. No declaration signature changed. Original submission 26ad2e05581685391f46c2657b49a69715244fc8 superseded by the corrective commit; only corrected exact head eligible for acceptance.


## D-030 — Structural separation takes priority (owner approved 2026-11-30)
The owner approved the assessment and the proposed redirection: retain the verified computational toolkit as support, but prioritize an independent arithmetic/analytic/geometric mechanism preventing exact cancellation in the right half-strip. On every fixed strip 1/2+δ≤Re s<1, seek a separation g(s)>0 at **all** sufficiently large |Im s|, not merely an unbounded sequence, with a separate obligation for bounded heights. g need not be a uniform constant. A sufficient margin |V_{N(s)}|-H_{N(s)}≥g(s) must be derived independently of the desired nonvanishing, not assumed or obtained by choosing N using unknown |ζ|. Other rigorous routes to the exact target remain admissible. Prioritize arithmetic multiplicative structure and directional/correlated bounds; tail improvements only if there is evidence of a qualitative gain or a concrete supporting role. Indicative 70/20/10 allocation is a flexible heuristic, not a quota, progress percentage or amendment of the formal gate. Prefer a scoped mathematical obstruction over repetitive radius improvements. Preserve v0.4 independence and verification rules; no excluded literature consulted.
FV-011-29 at 63a281b52f6644488cd6c8b8a8cb49412e954136 failed strict run 46319207740 job 141523150269 and dependency run 46319207691 extract job 141523150017, validation 141524984939 skipped. Raw logs inspected. Parser error at line 312 (nested show/norm_num brackets) caused remaining convergence/bound goals; seven other reports use only allowed axioms, three contain error-recovery sorryAx. FV-011-30 isolates norm equality in named hc before rw; unchanged ten theorem statements, no gate weakening. 209 accepted, 10 pending, exact new 219 gate. RP-013 limited supporting role after closure, not a prerequisite for the independent Study 012. No local Lean rebuild.


## FV-012-01 — independent structural submission (2026-11-30)
Study 012, RP-014. hyperbolic_product_grouped, hyperbolic_product_rows, hyperbolic_full_identity, hyperbolic_full_rows, hyperbolic_dyadic_boundary, dyadic_pole_elimination, dyadic_zero_obstruction, dyadic_correlated_certificate. PAPER-PROVED; eight new statements use only accepted EulerIdentification dependencies, not pending OscillatoryFourth. Combined gate 227 names (209 accepted +10 FV-011-30 pending +8 FV-012-01 pending). Real-cutoff analytical linkage and squarefree density/aggregate budget lower bound paper-only. Executed exploratory double-precision check. No global nonvanishing result. RH OPEN.


## FV-011-30 — FORMAL-VERIFIED (2026-11-30)
Exact commit 093e9abea50a7ac70bdfda93869dbcd1689198e7. Strict run 46362122468 job 141659416670 PASS: independently parsed raw logs against exact workflow; 438 genuine reports, 219 expected names twice each, no missing, extra, wrong multiplicity or disallowed axioms. Dependency run 46362122478 extract 141659416791 validate 141661894597 PASS. 219 audited roots, 379 project roots, 53,401 reachable kernel declarations in audited closure, 1,997,949 global edge occurrences, zero unresolved audited dependencies; exactly Classical.choice, Quot.sound, propext. Four existing outside-closure unresolved retained (Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg). Downloaded artifacts independently hashed using container sha256sum: graph 15350997295 (11,507,239 bytes, 11d896fceb06a9455607440772884307df37ac850640c78445ad2254dc09ed21), validation 15350658896 (8,466 bytes, 39d3e8c381392521ad306a0e5061fb988694aabc7cf17983900a6d1dc7ba973d); both match API metadata. Independent executed Python JSONL adjacency traversal from summary roots reproduced all counts, empty missing set, exactly three allowed axioms, and four outside unresolved. Local Lean rebuild deferred. Ten FV-011-30 statements accepted, total 219; RP-013 supporting role per D-030; RH OPEN.


## FV-012-01 failure / FV-012-02 corrective submission (2026-11-30)
Failed commit 229a53cfca3247be5fce701b9c3b83f7157c63bf; strict run 46362383629 job 141660222840, dependency run 46362383691 extract 141660223050 failed in pinned Lean build, validate 141661990133 skipped. Both raw logs inspected: HyperbolicConvolution.lean lines 77/79 rcases failed on product membership not decomposed by simp, line 82 generic sum_product rewrite did not match, lines 146/152/167 reserved token lambda (λ), causing three missing declarations at 183–185. Grouped and full identity reports only allowed axioms; row grouping and two dependents had error-recovery sorryAx. FV-012-02 replaces fragile simp/rcases with explicit Finset.mem_filter, mem_product, mem_Icc, mem_singleton, and explicit Finset.sum_product arguments; alpha-renames λ to lam. Exact comparison of all eight theorem headers after normalizing binder name confirms unchanged statements. Definitions, imports, allowlist, strict workflow and pins unchanged. No new mathematical result submitted. 219 accepted; 8 PAPER-PROVED pending 227-name gate. No use of pending statements as verified dependencies. RH OPEN.


## FV-012-02 failure / FV-012-03 corrective submission (2026-11-30)
Exact failed commit cc560f83d7c63fd3782568dd0856f6f5423cba3c; strict run 46363489138 job 141663705021 and dependency run 46363489145 extract 141663704986 failed in Lean build; validation 141665617114 skipped. Both raw logs inspected. Sole primary error site HyperbolicConvolution.lean:98:10, Finset.sum_product rewrite pattern uses scoped SProd notation ×ˢ whereas the goal uses explicit Finset.product. Previous membership and reserved binder repairs succeeded. Five of eight reports have only permitted axioms; row grouping and its two dependent declarations have error-recovery sorryAx. At pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, Mathlib/Data/Finset/Prod.lean explicitly proves product_eq_sprod : Finset.product s t = s ×ˢ t := rfl. Insert this normalization before sum_product. All eight theorem headers checked unchanged; no changes to definitions, pins, imports, workflows, or allowed axioms. 219 accepted, eight pending, 227-name gate. No new dependent mathematical work; local Lean rebuild deferred. Owner FV-011-30 archive https://drive.google.com/drive/folders/1WKt9Rmkkgg3Oahn-K9TByemeaCzpA3en verified listing: graph 15350997295 ZIP 11,507,239 bytes, validation 15350658896 ZIP 8,466 bytes. Both names and sizes match original metadata; Drive-copy hashes not independently checked. RH OPEN.


## FV-012-03 — FORMAL-VERIFIED (2026-11-30)
Exact commit 4eba5910c6b9f770973224b756cdcc6870dc2b21; strict run 46364569337 job 141667145462 PASS, independently parsed 454 genuine reports for 227 expected names twice each; zero missing, extra, wrong multiplicity or disallowed axioms. Dependency run 46364569281 extract 141667145132 validate 141669353435 PASS. 227 audited roots, 409 project roots, 53,423 audited reachable kernel declarations, 1,999,933 global edge occurrences, zero unresolved in closure, exactly Classical.choice, Quot.sound, propext. Five outside-closure unresolved: List.reverse._rarg (new, provenance not independently classified), Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Both ZIPs downloaded and local sha256sum matched API metadata: graph 15352695319 (11,521,669 bytes; ee85d917a015bc500477f7a4b7ae904622c6ae90dd5ff3ff128abd13f5bb6ab1); validation 15351264964 (8,887 bytes; 402abef134788bcf9f4466c511e4676d934659b1659c82d38401680a9cb71663). Independent Python JSONL adjacency traversal from summary roots reproduced all counts, empty missing set, three allowed axioms and five outside unresolved. Local Lean rebuild deferred. Eight new statements accepted; 227 accepted; RH OPEN.

## FV-012-04 submission
real_cutoff_pole_factor, hyperbolic_analytic_decomposition, hyperbolic_pole_dyadic, hyperbolic_actual_dyadic_identity, hyperbolic_actual_correlated_certificate, parity_row_period_sum. PAPER-PROVED; 233-name gate pending; 227 accepted. Study 012E. Actual integral and centered-kernel bound paper-only; RH OPEN.


## FV-012-04 — FORMAL-VERIFIED (2026-11-30)
Exact commit 826e0009c259d6d096986fad2f4433994ddbcc22; strict run 46366549368 job 141673481289 PASS; raw logs independently parsed, 466 reports, 233 expected names twice each, no missing, extra, wrong multiplicity or disallowed axioms. Dependency run 46366549422 extract 141673481230 validate 141676107704 PASS. 233 audited roots, 427 project roots, 53,439 audited reachable kernel declarations, 2,001,330 global edge occurrences, zero unresolved inside closure, exactly Classical.choice, Quot.sound, propext; five known outside unresolved retained. Downloaded graph 15352064040 (11,531,815 bytes; SHA256 18a6baaacc5c5b30fd0ddd72754b829325ee8d8e874c38692004b48597083c2a), validation 15352844233 (9,213 bytes; SHA256 5a8ac5a8a1e1709256b883e7bd739fc866bc7b59304de0c2697b0685ea2bdd42); local sha256sum and independent Python JSONL adjacency traversal executed, reproduced all counts, empty missing set and exact axioms/outside references. Owner archive FV-012-03 https://drive.google.com/drive/folders/1O0syKbTstCuicGBS880Padd5Iy3lVvMi listing matched both original names and sizes; Drive-copy hashes not checked. Local Lean rebuild deferred. Six statements accepted; 233 total; RH OPEN.

## FV-012-05 submission
parity_row_zero_of_dvd, parity_row_one_of_dvd_succ, large_parity_prime_coprime, parity_prime_spread, centered_parity_uniform_obstruction. PAPER-PROVED, 238-name gate pending, 233 accepted. Exact finite prime isolation lower bound; PNT asymptotic paper-only. Study 012F. RH OPEN.


## FV-012-05 — FORMAL-VERIFIED (2026-11-30)
Exact commit 25323d82cfb266e8250c06bbc4c640ecb379d7a5; strict run 46369016924 job 141681285658 PASS, independently parsed 476 reports for 238 exact names twice each, zero missing/extra/wrong multiplicity/disallowed axioms. Dependency run 46369017068 extract 141681285878 validate 141683813900 PASS: 238 audited roots, 459 project roots, 53,499 audited reachable kernel declarations, 2,004,712 edge occurrences, zero unresolved audited closure, only Classical.choice, Quot.sound, propext. Five outside-closure references unchanged. Graph 15354261250 (11,553,404 bytes, SHA256 2002df29d79813798899804c2606ff09cac09c740dcdc396203eaabbdb4648c8), validation 15353034507 (9,581 bytes, SHA256 925cd74b4cad3b97bb1c6b1f8b38c9003a22ae8dfa6cdea29078983530d71622) downloaded and hashed in container; independent JSONL adjacency traversal reproduced all counts, empty missing set, three allowed axioms, five outside references. Owner archive FV-012-04 https://drive.google.com/drive/folders/1zXUYF4zeOmsewRNw0r7qhaApdwRbTW2v listing matched both original names/sizes; Drive-copy hashes not checked. Local Lean rebuild deferred. Finite CRT obstruction accepted; PNT asymptotic paper-only. 238 accepted; RH OPEN.

## FV-012-06 submission
floor_rows_full, floor_rows_truncated, moebius_segment_difference, floor_rows_first_window, floor_rows_double_window, parity_row_floor_difference, parity_floor_rows_identity, local_parity_mertens_identity. PAPER-PROVED; 246-name gate pending, 238 accepted. Study 012G; local identity at natural integer samples, analytic anchored functional paper-only. RH OPEN.


## FV-012-06 — FORMAL-VERIFIED (2026-11-30)
Exact commit b71fa2050d9c4340bd4239733067353136d35f96; strict run 46371146240 job 141688002002 PASS, raw logs independently parsed 492 reports for 246 exact names twice each, no missing, extra, wrong multiplicity or disallowed axioms. Dependency run 46371146247 extract 141688002158 validate 141690470509 PASS; 246 audited roots, 495 project roots, 53,535 audited reachable kernel declarations, 2,007,790 global edge occurrences, zero unresolved in closure, exactly Classical.choice, Quot.sound, propext; five existing outside-closure references unchanged. Graph 15355130827 (11,571,811 bytes, SHA256 61d39cc5ca8adf685c678d2ef66f2fc6339f02360f66575b9d2a3b27c3c98f18) and validation 15353914881 (9,999 bytes, SHA256 00a6ad388c7e30628e93b7999d6a54ec60c4600f7f3825d5a2297f804ac44f9b) downloaded and locally rehashed; independently executed Python JSONL graph adjacency traversal reproduced all counts, empty missing set, exact three axioms and five outside references. Owner archive FV-012-05 https://drive.google.com/drive/folders/1HnJMjWeT2Gl_kwvaTT_XktFNQXo2WNO6 verified listing names and sizes, Drive-copy hashes not checked. Local Lean rebuild deferred. Eight finite statements accepted; 246 total. Integral linkage and weighted bound paper-only; RH OPEN.

## FV-012-07 submission
mertens_real_succ, local_parity_increment, mertens_halving_residual, mertens_halving_bound, dyadic_from_local_budget, mertens_from_dyadic_budget. PAPER-PROVED; 252-name gate pending; 246 accepted. Study 012H; abstract recursive transfer in Lean, actual power specialization and RH implication on paper. RH OPEN.


## FV-012-07 — FORMAL-VERIFIED (2026-11-30)
Exact commit b3b9213a8a1e11a277ab67e3c59a91bc462f9e6b; strict run 46373387347 job 141695191761 PASS, raw logs parsed 504 reports for 252 exact names twice each, zero missing/extra/wrong multiplicity/disallowed axioms. Compared exact workflow expected set with reports; graph summary root names corroborated by sorted-list length and FNV-1a checksum. Dependency run 46373387439 extract 141695191772 validate 141698207383 PASS. Independent Python JSONL adjacency traversal: 252 audited roots, 517 project roots, 53,557 audited reachable kernel declarations, 2,009,903 global edge occurrences, all direct root edge counts and edge-kind counts match, no missing declarations in audited closure, exactly Classical.choice, Quot.sound, propext. Total 53,626 records = 53,621 actual nodes + five outside-closure unresolved references: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Graph artifact 15356046053 (11,584,115 bytes, SHA256 5ccdefc1758012449f4ef642f68d0b6f17ba0146d9e979abd38a6569f6e38a36); validation artifact 15355244059 (10,277 bytes, SHA256 489fcdf54297a50d6c7a94171aced40c3ef9b4644699f10de21df11f19bcc3b3); downloaded, rehashed, independently traversed. Owner FV-012-06 archive https://drive.google.com/drive/folders/1TaLB1bCacSXrYLALM8D7awpXCe3jILCJ (names and sizes matched in prior handoff; Drive-copy hashes not rechecked). Six discrete statements accepted, 252 total; local Lean rebuild deferred. Integral linkage and power specialization paper-only. RH OPEN.

## FV-012-08 submission
contractive_halving_bound. PAPER-PROVED abstract real induction; 253-name gate pending, 252 accepted. Study 012I analytic diagnostics paper-only. RH OPEN.


## FV-012-08 — FORMAL-VERIFIED (2026-11-30)
Exact commit 1a9db2818378b90d5bfd91ae2338e5b3964e1103; strict run 46376966803 job 141706643387 PASS; independently parsed 506 reports for 253 exact names twice each, no missing/extra/wrong multiplicity/disallowed axioms, matched against pinned workflow expected set. Extraction run 46376966862 job 141706643518 PASS (253 build reports, same exact names); validate job 141708967701 PASS. Graph artifact 15356947953 (11,586,053 bytes; SHA256 c8a5b0e1582c3a564285751664fcc612879a8199454fbdf98c48ceb7eb9fe186); validation artifact 15356623877 (10,305 bytes; SHA256 b0019a4d2d11740f42602f9b6e54ec022924c368f8516ee9ab862da2eda089bc). Both downloaded and rehashed locally; independent Python JSONL adjacency traversal reproduced 253 audited roots, 520 project roots, 53,624 actual kernel nodes + 5 unresolved records, 53,560 audited closure nodes, 2,010,232 global edge occurrences, 53,581 edge sources, edge-kind and per-root direct edge counts and direct project dependencies. Zero missing/unresolved in audited closure; exact axioms Classical.choice, Quot.sound, propext. Five outside references unchanged (List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg). Sorted root names match logs by length 8087 and FNV-1a 37ac767683f7d54f. Owner FV-012-07 archive https://drive.google.com/drive/folders/14BSCyA28IcGQxZ_ggsjM3eS08nS87pix verified both filenames and sizes; Drive copies not independently rehashed. Local Lean rebuild deferred. contractive_halving_bound accepted; 253 total. 012I analytic claims remain PAPER-PROVED; RP-014 SUSPENDED; RH OPEN.

## FV-013-01 submission
weighted_variance_center_shift, weighted_variance_le_center. PAPER-PROVED finite algebra core; 255-name gate pending; 253 accepted. Study 013A actual theta curvature and strongly log-concave counterexample paper-only. RH OPEN.


## FV-013-01 — FORMAL-VERIFIED (2026-11-30)
Exact commit e617dbe204bf855b6f073792c1aa4ecdd189e779; strict run 46380304794 job 141717539097 PASS; raw logs independently parsed 510 reports for 255 exact expected names twice each, no missing/extra/wrong multiplicity/disallowed axioms. Extraction run 46380304762 job 141717538585 PASS (255 build reports, exact expected names); validation job 141720987556 PASS. Graph artifact 15357794561 (11,587,829 bytes; SHA256 172deb5f173431c25644d9b2f66f4a787ca9d667514dbe58f884e3ed4b474a2f); validation artifact 15358881139 (10,343 bytes; SHA256 1395506f07a6ea68824d59feba73f6e06f3233a01f94733c842cf8cb7450897b). Both downloaded and rehashed in container. Independent Python JSONL adjacency traversal reproduced 255 audited roots, 522 project roots, 53,626 actual kernel nodes plus 5 unresolved records, 53,562 audited closure nodes, 2,010,573 global edge occurrences, 53,583 edge sources, exact edge-kind counts, all per-root direct edge counts and direct project/axiom dependency pairs. Zero unresolved in audited closure; exact axioms Classical.choice, Quot.sound, propext. Five outside references unchanged: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Sorted root names matched log set by length 8156 and FNV-1a 4fbdf5fe0ae533ae. Owner FV-012-08 archive https://drive.google.com/drive/folders/1CN31grA6K0Lbo5a40L8n1Ig1iLw6x_ba both filenames and sizes match; Drive copies not rehashed. Local Lean rebuild deferred. Two weighted variance statements accepted, 255 total. Analytic specialization in 013A remains paper-only. RH OPEN.

## FV-013-02 submission
real_two_channel_cancellation. PAPER-PROVED explicit real determinant cancellation; 256-name gate pending, 255 accepted. Study 013B actual curvature-profile stability obstruction paper-only. RH OPEN.


## FV-013-02 — failed gate, style-only repair FV-013-03 (2026-11-30)
Exact failed commit f70113d79fd3ecb75768fd7181d6132a6ca52788; strict run 46385993273 job 141736329492 FAIL; extraction run 46385992702 job 141736327259 FAIL, validation 141739444127 SKIPPED. Both raw build logs identify the same two errors at IRHR/ThetaVariance.lean:42:20 and :43:20: unnecessarySeqFocus reports that tac1 <;> tac2 can be replaced by sequential tactics. The theorem's axiom report was printed with only propext, Classical.choice, Quot.sound, but the strict gate failed and no dependency graph was produced. Not accepted. FV-013-03 changes only the two tactic sequences to separate field_simp [hd] and ring lines; theorem statement, hypotheses, expected 256 names, pinned environment, warningAsError and linter settings remain unchanged. Owner FV-013-01 archive https://drive.google.com/drive/folders/1SDKx5IeHYpy1Krm-KbjBetvG_XnJ9bMv verified both filenames and sizes: 15357794561 ZIP 11,587,829 bytes and 15358881139 ZIP 10,343 bytes. Drive-copy SHA-256 not independently recomputed. 255 accepted; one pending. No new dependent mathematical work during repair; local Lean rebuild deferred. RH OPEN.


## FV-013-03 — FORMAL-VERIFIED (2026-12-01)
Exact commit e5ef5657979229dea9c9540461698e873506d0ca; strict run 46388782013 job 141745712106 PASS; independently parsed 512 reports for exactly 256 names twice each against pinned expected set; no missing/extra/wrong multiplicity/disallowed axioms. Extraction run 46388782109 job 141745712088 PASS (256 build reports, 256 distinct names, identical sorted name fingerprint); validation job 141749066276 PASS. Graph artifact 15362730860 (11,588,959 bytes; SHA256 d6d87eb50d212fecc93dcc85b5fb65171600961295780fb1c853727bece44a1f); validation artifact 15361174789 (10,363 bytes; SHA256 8d3549b32bd23d51a3388ae267a08f6e972fe03c774c42a6e9efe6d11b97193b). Both downloaded and independently hashed in container. Independent Python JSONL traversal reproduced 523 project roots, 53,627 actual kernel declarations plus five unresolved records (completion marker 523/53632), 256 audited roots, 53,563 audited closure nodes, 2,010,718 global edge occurrences, 53,584 edge sources, all ten edge-kind counts and exact per-root direct occurrence counts and direct project/axiom pairs. Zero missing/unresolved within audited closure. Axioms exactly Classical.choice, Quot.sound, propext. Five outside references unchanged: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Sorted audited-name set matches strict logs by length 8191 and FNV1a64 930b98ee104946fe. real_two_channel_cancellation accepted; 256 total. Owner external archive for this batch pending; prior FV-013-01 archived and recorded in FV-013-03. Local Lean rebuild deferred; 013B analytic specialization still PAPER-PROVED. RH OPEN.

## FV-013-04 submission
Two finite algebra statements theta_tail_log_slope_lt_neg and inverse_square_gap_strict; 258-name gate pending, 256 accepted. 013C fixed reflected theta truncation forced cusp and eventual negative spectral gap PAPER-PROVED. RH OPEN.


## FV-013-04 — FORMAL-VERIFIED (2026-12-01)
Exact commit 170194d9e6f53982b7ece36c9bdabb67f81124c8; strict run 46620358834 job 142548176062 PASS; independently parsed 516 reports for 258 exact names twice each, no missing/extra/wrong multiplicity/disallowed axioms against pinned expected set. Extraction run 46620358918 job 142548176190 PASS (258 reports, exact expected set); validation job 142552085654 PASS. Graph artifact 15473106738 (11,591,274 bytes; SHA256 351a9d9365767aaa82f779feab128493dade1ddd21eb427769db6ffb62010f93); validation artifact 15473500535 (10,407 bytes; SHA256 25ab70332cfea1911b8d6b105572e415e882bd2e4f629e020669a90d9d24dbc2). Both downloaded and rehashed in container. Independent Python JSONL traversal reproduced 525 project roots, 53,631 actual kernel declarations plus five unresolved records, completion 525/53636, 258 audited roots, 53,567 audited closure declarations, 2,011,235 global edge occurrences, 53,588 edge sources, all ten edge-kind counts and all direct per-root occurrence counts and project/axiom dependency pairs. Zero unresolved/missing in audited closure. Axioms exactly Classical.choice, Quot.sound, propext. Five unresolved outside closure unchanged: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Sorted names length 8255 and FNV1a64 2c6d802abcf3c82b match logs. Owner archive FV-013-03 https://drive.google.com/drive/folders/1JXgJOAYT_vEWbQrmGa_NcR0dmdgyS5mW contains both matching filenames and sizes; Drive copies not rehashed. Both new statements accepted, 258 total. Local Lean rebuild deferred; 013C analytic specialization remains PAPER-PROVED. RH OPEN.

## FV-013-05 submission
symmetric_dyadic_factor_identity, two_factor_norm_separation. 260-name gate pending, 258 accepted. 013D exact smooth symmetric dyadic pairing, weighted derivative L1 convergence and zero-preserving factor paper-only; no independent nonvanishing estimate. RH OPEN.


## FV-013-05 — failed gates; minimal repair FV-013-06 (2026-12-01)
Exact failed commit bf3a433f8ea694dfcad519f34d63b013236d7ddb. Strict run 46624320683 job 142561915206 FAIL during Mathlib cache setup, before the strict build: downloading leantar 0.1.15 returned 431 bytes, followed by tar "This does not look like a tar archive" and gzip "stdin: not in gzip format". The underlying reason for the malformed response is not established. Dependency run 46624320655 extract job 142561915020 FAIL during pinned build; validate job 142565695074 SKIPPED. Raw build log reports IRHR/ThetaVariance.lean:78:5 unused variable ha. Both new theorem axiom reports listed only propext, Classical.choice, Quot.sound, but neither strict gate completed and no dependency graph was produced. Not accepted. FV-013-06 replaces the last argument (norm_nonneg _) of mul_le_mul by (le_trans (sub_nonneg.mpr ha.le) h₁), deriving nonnegativity of ||1-a|| explicitly from the original hypothesis and the reverse-triangle bound. This uses ha and preserves the theorem statement, hypotheses and all 260 expected names. No workflow, toolchain, cache configuration, linter or warningAsError change. The setup failure is retried unchanged; a repeated malformed archive will require separate infrastructure diagnosis. Owner FV-013-04 archive https://drive.google.com/drive/folders/15sHZl3fEQZytWVxpumtpX4licvaSvKnS verified both filenames and byte sizes: 15473106738 ZIP 11,591,274 bytes and 15473500535 ZIP 10,407 bytes; Drive-copy SHA-256 not independently computed. 258 accepted; two pending. Local Lean rebuild deferred; no new dependent mathematics during repair. RH OPEN.


## FV-013-06 — FORMAL-VERIFIED (2026-12-01)
Exact commit b5a86ef826c594987540eb22152df56c7268a112; strict run 46626052976 job 142567949376 PASS; independent parsing matched 520 reports for 260 exact expected names twice each, no missing/extra/wrong multiplicity/disallowed axioms. Extraction run 46626053274 job 142567950439 PASS (260 reports, exact expected set); validation job 142571889106 PASS. Graph artifact 15477030785 (11,592,757 bytes; SHA256 b718e7c8a5d0bbf3de48f4d867777450f3b1bbd6190668d084cbdb4031ee9dc4); validation artifact 15476846059 (10,436 bytes; SHA256 4be3da65e7335a5e45e09a2e5e45a839a2ffc527c356411a47d0458180b7b97f). Both downloaded and rehashed in container. Independent Python JSONL traversal reproduced 527 project roots, 53,633 actual kernel nodes + five unresolved records, completion 527/53638, 260 audited roots, 53,569 audited closure declarations, 2,011,514 global edge occurrences, 53,590 edge sources, all ten edge-kind counts and all per-root direct occurrence counts and direct project/axiom dependency pairs. No missing/unresolved in audited closure; exact axioms Classical.choice, Quot.sound, propext. Five outside references unchanged: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Sorted audited-name fingerprint length 8325 and FNV1a64 6634d3b0624dbc3e match logs. Prior cache failure did not recur (root cause remains undetermined). Both factor statements accepted, 260 total. External archive for this batch pending owner link; prior FV-013-04 archive recorded in FV-013-06. Local Lean rebuild deferred; 013D analytic specialization remains PAPER-PROVED. RH OPEN.

## FV-013-07 submission
pair_phase_norm_sq and pair_phase_norm_sq_lower; 262-name gate pending, 260 accepted. 013E actual complete paired eta absolute mass comparable to t^(1-sigma) while mean square tends to zeta(2sigma), hence no uniform all-pair cone or absolute-mass lower ratio (paper). Analytic results not formalized. RH OPEN.


## FV-013-07 — FORMAL-VERIFIED (2026-12-01)
Exact commit a08e41dd204481d6a9901cf8a655f0ca45905135; strict run 46628923674 job 142577963154 PASS; independently parsed 524 reports for 262 exact expected names twice each, no missing/extra/wrong multiplicity/disallowed axioms. Extraction run 46628923746 job 142577963702 PASS (262 reports, exact expected set); validation job 142581632415 PASS. Graph artifact 15477633064 (11,594,339 bytes; SHA256 c7482a00792472e6590b8cb3c28c22c8a341b8ab1f5cba95f8608248a61ec32d); validation artifact 15476998579 (10,485 bytes; SHA256 c22b100d7a311802b95f9b9dcac8986d0a6bf90d39976abb7ee888be2727b12b). Both downloaded and rehashed in container. Independent Python JSONL traversal reproduced 529 project roots, 53,635 actual kernel nodes + five unresolved records, completion 529/53640, 262 audited roots, 53,571 audited closure declarations, 2,011,851 global edge occurrences, 53,592 edge sources, all ten edge-kind counts, and all per-root direct occurrence counts and project/axiom dependency pairs. No missing/unresolved in audited closure; exact axioms Classical.choice, Quot.sound, propext. Five outside references unchanged: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Sorted audited-name fingerprint length 8379 and FNV1a64 9351276ee0b02a78 match logs. Owner FV-013-06 archive https://drive.google.com/drive/folders/1oad-v_8MomJ-LQ9zvWyz9C6-ffx4WqD0 contains matching filenames and sizes; Drive copies not rehashed. Both phase statements accepted; 262 total. Local Lean rebuild deferred; 013E analytic specialization remains PAPER-PROVED. RH OPEN.

## FV-013-08 submission
weighted_phase_projection_lower; 263-name gate pending, 262 accepted. 013F paper: adaptive consecutive eta block mass lower bound c_sigma t^(1-sigma) H^(-sigma); uniform cone certificates with subcritical maximum block cardinality H=O(t^alpha), alpha<(1-sigma)/sigma, fail outside a set of relative outer measure O(T^(-2(1-sigma-alpha*sigma))). Necessary scale, not sufficiency or RH. RH OPEN.


## FV-013-08 — FORMAL-VERIFIED (2026-12-01)
Exact commit 8c5a820f627aa06219a8dd7201f8ef4c8fc1ee38; strict run 46631527753 job 142587021451 PASS; independently parsed 526 reports for 263 exact expected names twice each, no missing/extra/wrong multiplicity/disallowed axioms. Extraction run 46631527701 job 142587021349 PASS (263 reports, exact expected set); validation job 142590926045 PASS. Graph artifact 15480045937 (11,594,818 bytes; SHA256 bb7a0bbf6f7263af87b16b10528620f422537964ea48433ccc8ae3db8c6b8de5); validation artifact 15481205104 (10,497 bytes; SHA256 22a6ee05b79a5bf13814b279ccd60a6b9af68aaddd1aa9a2bc12c7e054290b91). Both downloaded and independently hashed in container. Independent Python /tmp/audit13_08.py parsed full JSONL, reproduced 530 project roots, 53,636 actual kernel nodes + 5 unresolved records, completion 530/53641, 263 audited roots, 53,572 audited closure declarations, 2,011,905 global edge occurrences, 53,593 edge sources, all ten edge-kind counts, and exact per-root direct occurrence counts and project/axiom dependency pairs. All module-wide records reachable from project roots; no missing/unresolved in audited closure; exact axioms Classical.choice, Quot.sound, propext. Five outside references unchanged: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Sorted audited names length 8416 and FNV1a64 299d3c87cdeef9b0 match logs. Owner FV-013-07 archive https://drive.google.com/drive/folders/1HqhUWyUDN18gZ3kwqEUJdAYpE0EVZJpA contains matching filenames and sizes; Drive copies not rehashed. weighted_phase_projection_lower accepted, 263 total. Local Lean rebuild deferred; 013F analytic specialization PAPER-PROVED. RH OPEN.

## FV-013-09 submission
Two finite statements dyadic_optimal_residual_identity and residual_budget_lower; 265-name gate pending, 263 accepted. 013G paper exact infimum of eta fixed ordinary Dirichlet polynomial vertical mean-square inverse residual: 1-2^(2sigma-2), sharp by dyadic Taylor and finite odd-prime products. Does not exclude pointwise residual <1 or Laurent multipliers. RH OPEN.


## FV-013-09 — FORMAL-VERIFIED (2026-12-01)
Exact commit 7086c07cceb539cfdbae05eb19109566d6bcb153; strict run 46634452874 job 142597171071 PASS; independent raw-log parsing found exactly 530 reports for 265 expected names twice each, no missing/extra/wrong multiplicity/forbidden axioms. Extraction run 46634452624 job 142597170078 PASS (265 reports, exact expected set); validation job 142600776120 PASS. Graph artifact 15481606175 (11,596,742 bytes; SHA256 2e10d2dfe6e7322c4e080f9047e803054978129bfa368d697d87e6895a43ba2e); validation artifact 15481323451 (10,525 bytes; SHA256 b290a8dcbf46b3acc49a2f21f489dff108b7daf783a9685f9408df668306c07f). Both downloaded and independently rehashed in container. Independent Python JSONL adjacency traversal reproduced 532 project roots, 53,638 actual kernel nodes, five unresolved records, completion 532/53643, 265 audited roots, 53,574 audited closure declarations, 2,012,197 global edge occurrences, 53,595 edge sources, exact edge-kind counts, and all per-root direct occurrence counts and project/axiom dependency pairs. No missing/unresolved in audited closure; axioms exactly Classical.choice, Quot.sound, propext. Five outside references unchanged: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Sorted audited-name fingerprint length 8481 and FNV1a64 d41e7de26e85aba5 match logs. Owner FV-013-08 archive https://drive.google.com/drive/folders/1tDGIbLGCPd8dMFCoK8zQGStdFtkfuze8 has matching filenames and sizes; Drive copies not independently rehashed. Two algebraic statements accepted, 265 total. Local Lean rebuild deferred. 013G analytic specialization remains PAPER-PROVED. RH OPEN.

## FV-014-01 submission
calibrated_zero_imprint_budget; 266-name gate pending, 265 accepted. Study 014A classical calibration, actual zero-imprint budget and conservative zero-free region sigma>=1-1/[35(log|t|+7)] for |t|>=2 PAPER-PROVED (weaker than 2024 published benchmark). Literature screening and local residual caution; analytic formalization OPEN. D-046 shifts priority to RP-016. RH OPEN.


## FV-014-01 — FORMAL-VERIFIED (2026-12-01)
Exact commit 80f6a91227c806d1281a09a8fb3d2a1218b5d483; strict run 46638932329 job 142612683627 PASS; independent raw-log parsing matched 532 reports for 266 exact expected names twice each, no missing/extra/wrong multiplicity/disallowed axioms. Dependency run 46638932131 extraction job 142612683443 PASS (266 exact reports), validation job 142616431390 PASS. Graph artifact 15485415970 (11,598,185 bytes; SHA256 6dc3aae0327ee5933764cebc9eb8b3ff032f504447f2b0ffad51e3b3ea2d9ab0), validation artifact 15484492201 (10,544 bytes; SHA256 3bdf52cf851f32d542ea8be170bf8288249e4c00cc05223aa071ba40795f12c0). Both downloaded and rehashed in container. Independent Python JSONL adjacency traversal verified 533 project roots, 53,639 actual kernel nodes + five unresolved records, completion 533/53644, 266 audited roots, 53,575 audited closure declarations, 2,012,415 global edge occurrences, 53,596 edge sources, all ten edge-kind counts and each per-root direct count and project/axiom dependency pair. No missing/unresolved in audited closure; axioms exactly Classical.choice, Quot.sound, propext. Five unresolved outside references unchanged: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Audited-name fingerprint length 8517 FNV1a64 5c3ef8f86e4b5ef0 matches logs. External owner archive pending for FV-013-09 and FV-014-01 (no new archive link supplied this turn). Scalar calibration accepted; 266 total. Local Lean rebuild deferred; analytic calibration of 014A remains PAPER-PROVED. RH OPEN.

## FV-014-02 submission
normalized_pair_kernel_comparison, reflected_kernel_normalized_comparison, two_anchor_calibration_budget. 269-name gate pending; 266 accepted. 014B paper: positive reflected two-anchor detector with quartic pair tail, actual distant-tail bound (10/R^2)S(2,t), conservative classical zero-free region sigma>=1-1/[24(log|t|+8)] for |t|>=2, wider than 014A but weaker than published 2024 result. Local background still logarithmic; no independent fixed-substrip exclusion. RH OPEN.


## FV-014-02 — FORMAL-VERIFIED (2026-12-01)
Exact commit de365787d87f7e2cd337fa3e2e76d7e77b21fdc5; strict run 46644175957 job 142630899258 PASS; independent raw-log parsing matched 538 reports for 269 exact expected names twice each, no missing/extra/wrong multiplicity/disallowed axioms. Dependency run 46644176152 extraction job 142630899643 PASS (269 exact reports), validation job 142634507617 PASS. Graph artifact 15487261844 (11,603,144 bytes; SHA256 a87748432654c8e808cc3bca20a53c7ccde796d6da93655cd087cfa82907701b), validation artifact 15486738024 (10,602 bytes; SHA256 4d695adde393630c9823c98e8cd8781a36ec4809533b417a116b76054da052b1). Both downloaded and independently rehashed in container. Independent Python /tmp/audit01402.py parsed the complete JSONL and reproduced 536 project roots, 53,642 actual kernel nodes plus five unresolved records, completion 536/53647, 269 audited roots, 53,578 audited closure declarations, 2,013,113 global edge occurrences, 53,599 edge sources, all ten edge-kind counts and all per-root direct occurrence counts and project/axiom dependency pairs. No missing/unresolved in audited closure; axioms exactly Classical.choice, Quot.sound, propext. Five outside references unchanged: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Sorted audited-name fingerprint length 8635 and FNV1a64 fed3199b9e892968 match logs. Owner FV-014-01 archive https://drive.google.com/drive/folders/1g2fT1fqHDrIzkSfM1zs3OqTQLIVEQ157 contains matching filenames and sizes for both artifacts; Drive copies not independently rehashed. FV-013-09 external archive link remains unrecorded. Three rational/order statements accepted, 269 total. Local Lean rebuild deferred; 014B analytical specialization remains PAPER-PROVED. RH OPEN.

## FV-014-03 submission
jensen_rectangle_radius_sq_bound; 270-name gate pending, 269 accepted. 014C finite-radius Jensen (paper) and executed mpmath interval calibration (N=64, M=4096) excludes mapped inner disk and rectangle Re in [3/5,1], Im in [13.9,14.1], conditional on interval implementation; no zero tables, no novelty or uniform-height assertion. D-048. RH OPEN.


## FV-014-03 — FORMAL-VERIFIED (2026-12-02)
Exact commit 7d140da0a35ae6e05bec4a16a26ee1ed06e2c96f; strict run 46648784837 job 142647018628 PASS; independently parsed 540 axiom reports for the exact 270 expected names twice each, no missing, extra, wrong multiplicity or forbidden axioms. Extraction run 46648784826 job 142647018057 PASS (270 exact reports); validation job 142651632748 PASS. Graph artifact 15489302593 (11,604,907 bytes; SHA256 04394ff573fc5678198ba01a40272ebe9213d242dc405e5b37164c2b6ef054e7); validation artifact 15490062293 (10,615 bytes; SHA256 1c4a9f1b9013c47d9f5a2ecabdb2b856f3de8dbcb90fc0fd2541852d42568763). Both downloaded and independently rehashed. A fresh independent Python parser /tmp/irhr_audit270.py traversed the full JSONL: 537 project roots, 53,643 actual kernel nodes, five unresolved records, completion 537/53648, all records reachable from project roots, 270 audited roots, 53,579 audited closure declarations, 2,013,377 global edge occurrences, 53,600 edge sources. Reproduced all ten edge-kind counts and per-root direct edge occurrences, project dependency pairs and axiom dependency pairs; no unresolved or missing nodes in audited closure. Exact axioms Classical.choice, Quot.sound, propext. Outside references unchanged: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Sorted audited-name fingerprint length 8673, FNV1a64 9f75af2ce459e409 matches raw logs. Geometry declaration accepted; 270 total. Owner archives FV-013-09 and FV-014-02 remain unrecorded; no new Drive link this turn. FV-014-03 external archive pending. Local Lean rebuild not performed; 014C analytical and numerical proof not formally verified. RH OPEN.

## FV-014-04 submission
inverse_moment_zero_budget, inverse_disk_rectangle_sq_bound; 272-name gate pending, 270 accepted. 014D paper exact finite center reciprocal coefficient zero-imprint inequality at K~log T; independent signed upper bound OPEN. Executed bounded interval calibration of EM polynomial inverse with N=128,K=220, residual <0.013, rectangle Re>=0.56 up to 1, Im in [13.9,14.1], conditional on analytic and interval correctness. No new region in literature. D-049. RH OPEN.

## FV-014-04 — FORMAL-VERIFIED (2026-12-02)
Exact commit 2334c261568d0dcd65d04aa2d73dbba54f7700fc; strict run 46837731009 job 143310235235 SUCCESS; extraction run 46837731038 job 143310235474 SUCCESS; validation job 143313891886 SUCCESS (job conclusions independently rechecked in continuation). Prior-session independent raw-log, SHA256 and JSONL audit reported in owner handoff: 272 accepted names, 544 strict reports, 272 extraction reports; sorted name list length 8742, FNV1a64 cd9ea1307e6b3201; 539 project roots, 53645 actual kernel nodes, 53581 audited closure nodes, 2013811 full edge occurrences, 53602 edge sources, ten edge kinds checked; zero forbidden axioms and zero unresolved in audited closure. Five outside unresolved references retained: List.reverse._rarg, Multiset.product._rarg, _neutral, _obj, _private.IRHR.GeometricPartition.0.IRHR.partitionExact.match_1.splitter._rarg. Graph artifact 15581969564 (11606713 bytes, SHA256 5d61039410d833bab4e883d365cfea3339ac8104883cd63873430827ca2aad7d); validation artifact 15583695496 (10656 bytes, SHA256 9cfa80f73fa8eef730acba98607e740b10686879259685635fc41d85794e665f). Accepted inverse_moment_zero_budget and inverse_disk_rectangle_sq_bound. This entry records previous-session audit, not a fresh rehash/traversal. Drive filenames/sizes rechecked directly; no rehash of Drive copies. Local rebuild deferred. 014D analytic and interval proof not Lean-verified. RH OPEN.

## Archive reconciliation (2026-12-02)
All eight folders below were re-listed through Drive in this continuation; each contains exactly the two indicated ZIP files and byte sizes. Prior owner handoff reports matching expected filenames/sizes and full archive inventory. No Drive-copy hashes recomputed. Historical pending archive entries superseded, not erased.
| Batch | Drive folder | Artifact IDs (bytes) |
|---|---|---|
| FV-011-14 | https://drive.google.com/drive/folders/1mqN6hSjb1x4Rmm7FmBxtDW6I-6fGMwNN | 15317583944 (5668); 15317364899 (11359935) |
| FV-011-18 | https://drive.google.com/drive/folders/1JdXHxMv1BbRVl__t4n4NMdFGnxInGet4 | 15326666811 (6139); 15327016560 (11384313) |
| FV-011-21 | https://drive.google.com/drive/folders/1kQvKw2Ti52foPBuTJfsgaWw7IcDGv8ma | 15328056246 (6759); 15327966323 (11420607) |
| FV-011-28 | https://drive.google.com/drive/folders/12GEUysqdynyQPUtski6c_dCAEzUrFWMh | 15332293749 (7956); 15332262550 (11484832) |
| FV-013-09 | https://drive.google.com/drive/folders/1EeJveZ085S5frS79DFWcfYTFWFA1WNkE | 15481323451 (10525); 15481606175 (11596742) |
| FV-014-02 | https://drive.google.com/drive/folders/1_PRlUDhLNE_GBAkZMWGPZoIq5_MzezSo | 15486738024 (10602); 15487261844 (11603144) |
| FV-014-03 | https://drive.google.com/drive/folders/1xkNRf1QA_Q-t3ZVDPHV3pTVnVFsQBm9J | 15490062293 (10615); 15489302593 (11604907) |
| FV-014-04 | https://drive.google.com/drive/folders/1qJvFCCusKun_bTjE_3IcosvPzJh7HZ2O | 15583695496 (10656); 15581969564 (11606713) |
Main archive https://drive.google.com/drive/folders/16pUBW0mVMgD4wlZh_zHDcK0GHXPyrn3E ; owner-reported backup of 2334c261568d0dcd65d04aa2d73dbba54f7700fc: https://drive.google.com/file/d/17W0wcT65xtDjwAFc3iFKl-UmqgoVGwMa/view (not rebuilt or inspected this turn). Git Bundle remains pending.

## FV-014-05 submission
inverse_moment_geometric_sum_bound; 273-name gate pending, 272 accepted. 014E paper slope identity and finite reciprocal/log-derivative triangular equivalence. No independent cancellation or new zero-free region. D-050. RH OPEN.
