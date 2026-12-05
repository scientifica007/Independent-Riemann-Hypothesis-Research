# Dependency map — IRHR
Initial retrospective map, 2026-11-28, based on project files at f723377ec435c31dc28d476887d55f3bfc86708d. This is a curated mathematical map, not a mechanically extracted complete Lean proof-term dependency graph. Edges below represent conceptual prerequisites unless explicitly labeled otherwise. The authoritative acceptance evidence is [register.md](register.md). Module imports alone do not establish logical dependency or absence of circularity.

## Main mathematical route

```mermaid
flowchart TD
  S1["001: symmetry obstruction"] -. motivates .-> S3["003: exact half-strip equivalence"]
  S2["002: reflection and strip reduction"] --> S3
  S4["004: strict residual certificate"] --> Cert["006: conditional corrected certificate"]
  S5["005: finite Möbius boundary identity"] --> Cert
  S6["006: cell integral and limit budget"] --> S8["008: telescoping budget and pointwise limit"]
  S7["007: unit-cell error"] --> S8
  S8 --> A["009 A: locally uniform limit"]
  A --> B["009 B: holomorphic limit"]
  A --> C["009 C: agreement on Re(s)>1"]
  B --> ID["OPEN: connected-domain identity"]
  C --> ID
  ID --> E["OPEN: full Euler error for zeta"]
  Cert --> G["OPEN: strict corrected residual for every point"]
  E --> G
  G --> RH["OPEN: RH via exact equivalence"]
  S3 --> RH
```

Dotted edge = motivation rather than necessity. OPEN nodes are obligations, not established results. The graph is not a proof of RH.

## Key declaration relationships
| Declaration / milestone | Mathematical prerequisites | Scope |
|---|---|---|
| target_iff_right_zero_free | target_iff_strip; strip_iff_right_zero_free | Accepted equivalence, neither side established |
| zeta_nonzero_of_certificate | inverse_residual_nonzero; residual_approx_bound | Conditional |
| finite_dirichlet_residual | finite_product_residual; dirichlet_weight_mul | Finite identity |
| corrected_moebius_certificate | corrected_product; zeta_nonzero_of_certificate | Assumes valid approximation error bound and strict certificate |
| zeta_cell_error | unit_cell_quadrature_bound; zeta_power_derivative; zeta_power_derivative_norm; real power integral | Accepted local estimate |
| corrected_approx_limit_with_budget | finite budget; Cauchy convergence; completeness; limit_error_of_finite_budget | Accepted pointwise limit, not zeta identification |
| corrected_approx_locally_uniform | euler_limit_spec; euler_uniform_budget; uniform convergence on bounded subsets away from Re(s)=0 | Accepted on D |
| euler_limit_holomorphic | corrected_approx_holomorphic; corrected_approx_locally_uniform; pinned locally uniform limit theorem | Accepted on D |
| euler_limit_eq_zeta_right | corrected_approx_tendsto_riemannZeta_right; euler_limit_unique | Part C candidate; run 46193610950 failed at snapshot; not accepted |
| Full error estimate | analytic identification throughout D plus euler_limit_spec | OPEN in Lean at snapshot |
| RH | verified target equivalence plus an unconditional proof of right-strip nonvanishing | OPEN |

## Maintenance
For new essential declarations record exact names, source locations, hypotheses, local prerequisites and imported facts. Mark proposed or failed dependencies, and distinguish a sufficient criterion from an established conclusion. Periodically audit statement fidelity, actual proof-term dependencies and circularity separately from imports and axiom reports. Before any final proof, construct a minimal backward dependency closure from Mathlib's RiemannHypothesis and verify each edge; leave exploratory results available but outside that closure. No complete mechanically extracted theorem-level graph exists yet.

## FV-009-05 — current dependency clarification (2026-11-28)
This supplements the retrospective map; the following are direct named references in the submitted source, not a complete extracted proof-term graph.

| Declaration (Part C, pending) | Direct project references | Principal imported tools / assumptions |
|---|---|---|
| finite_zeta_eq_range | finite_zeta_succ | Finset.sum_range_succ; w(0)=0 |
| finite_zeta_tendsto_riemannZeta | finite_zeta_eq_range | zeta_eq_tsum_one_div_nat_cpow, Complex.summable_one_div_nat_cpow, Complex.cpow_neg, HasSum.tendsto_sum_nat; Re(s)>1 |
| euler_correction_tendsto_zero | none among previous project theorems (uses eulerCorrection definition) | real-power limit, norm of positive-base complex power, norm convergence; Re(s)>1 |
| corrected_approx_tendsto_riemannZeta_right | finite_zeta_tendsto_riemannZeta, euler_correction_tendsto_zero | addition of limits |
| euler_limit_eq_zeta_right | euler_limit_unique, corrected_approx_tendsto_riemannZeta_right | uniqueness on D; Re(s)>1 |

Both FV-009-04 runs (including documentation-only run 46194120162) failed; the corrective FV-009-05 is pending. The correction-limit report was clean but is not separately accepted. The later identity theorem still needs connectedness of D, holomorphicity of both functions, and an agreement set with an interior accumulation point; these are proposed obligations, not completed edges.

## FV-009-05 acceptance and FV-009-06 proposed bridge (2026-11-28)
Part C is FORMAL-VERIFIED at f0c53a6873456da87c67ed80ddcdecde940e30fd, [run 46194560378](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46194560378). The table above remains the snapshot of direct named references, not a kernel-extracted closure. Part D is submitted, not accepted.

| Declaration | Direct named project prerequisites | Principal imported results and scope |
|---|---|---|
| euler_domain_preconnected | eulerDomain definition | Convex.linear_preimage, Convex.inter, Convex.isPreconnected, IsPreconnected.union'; explicit four-piece cover |
| riemann_zeta_holomorphic_on_euler_domain | eulerDomain definition | differentiableAt_riemannZeta; s≠1 |
| euler_limit_eq_zeta | euler_domain_open, euler_domain_preconnected, euler_limit_holomorphic, riemann_zeta_holomorphic_on_euler_domain, euler_limit_eq_zeta_right | DifferentiableOn.analyticOnNhd, AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq; equality near 2 |
| riemann_zeta_euler_error_bound | euler_limit_eq_zeta, euler_limit_spec | Re(s)>0, s≠1, N≥1; substitution |

The four submitted declarations would close the analytic estimate, not the strict residual obligation. No reverse edge from RH or nonvanishing to these declarations is used in the source. Complete proof-term extraction remains outstanding.

## FV-009-06 failure and FV-009-07 correction
The proposed Part D edges above remain pending. [Run 46195178208](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195178208) failed on the identity theorem invocation and its neighborhood premise; the two geometric/holomorphic prerequisites printed clean reports but were not accepted separately. FV-009-07 makes the same named dependency explicit as AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq, using Eventually.mono on a typed predicate. No mathematical dependency is removed or added; the full estimate remains unaccepted.

## FV-009-07 acceptance and Study 010 Part A (2026-11-28)
All Part D proposed edges now have accepted statements at c252af2831af8af8f2437565ff2f7ac4ffc13315, [run 46195589543](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195589543). Full Euler estimate is verified; the universal strict residual obligation is still open. New direct named source references (not a complete extracted dependency graph):
| Declaration (pending FV-010-01) | Direct named prerequisites |
|---|---|
| euler_certificate_score_limit | euler_limit_spec, euler_limit_eq_zeta, euler_budget_tendsto_zero; continuity of operations |
| euler_certificate_score_iff | riemann_zeta_euler_error_bound, residual_approx_bound, euler_certificate_score_limit |
| moebius_certificate_score_eq | corrected_product |
| verified_corrected_moebius_certificate | corrected_moebius_certificate, riemann_zeta_euler_error_bound |
| fixed_moebius_certificate_iff | moebius_certificate_score_eq, euler_certificate_score_iff |
| target_of_moebius_exact_residual | target_iff_right_zero_free, inverse_residual_nonzero; universal residual hypothesis OPEN |

No equivalence of the universal Möbius residual hypothesis with RH has been proved. The final sufficient implication uses the exact residual directly; the finite-certificate branch is useful for validation and feasibility analysis but is not an essential dependency of that implication.

## FV-010-01 acceptance and FV-010-02 candidate
Part A accepted at f1a24167d6ef2bb58fecf1105ed55764d2b3d95b, [run 46196373236](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46196373236). Direct named project dependencies of Part B (pending, not a complete proof-term graph):
| Declaration | Direct project prerequisites / tools |
|---|---|
| residual_square_identity | Complex.sq_norm, normSq_apply; ring |
| residual_disk_iff | residual_square_identity; square inequality |
| positive_scaled_residual_iff | residual_disk_iff; normSq_mul, normSq_ofReal; a>0 |
| positive_scale_exists_iff | positive_scaled_residual_iff; normSq_pos |
| unscaled_magnitude_obstruction | residual_disk_iff, positive_scale_exists_iff |
| scaled_euler_certificate_iff | euler_certificate_score_iff, positive_scale_exists_iff |
| target_of_moebius_positive_direction | target_iff_right_zero_free; universal directional hypothesis OPEN |

The sufficient implication to Target only needs positive real projection; neither the scaled certificate equivalence nor the geometric counterexample is necessary in that proof. These are explanatory and constructive-certificate branches, not claims of a complete RH proof.

## FV-010-02 acceptance and FV-010-03 candidate
Part B accepted at ab0dc04d3fc58b07f46ebca23cea1ef0111ef70b, [run 46196936635](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46196936635). Direct named project prerequisites of Part C (pending):
| Declaration | Direct named references / imported tools |
|---|---|
| weighted_prefix_le_last | finite sum successor; antitone weights and nonpositive prefixes |
| weighted_prefix_nonpos | weighted_prefix_le_last; nonnegative weights |
| positive_damped_sum_has_positive_prefix | weighted_prefix_nonpos; limit preserves nonpositivity |
| moebius_projection_prefix | finite_zeta_succ; real-part additivity |
| dirichlet_weight_real_shift | Complex.cpow_add, Complex.ofReal_cpow; n≥1 |
| finite_moebius_tendsto_reciprocal | finite_zeta_eq_range, zeta_nonzero_closed_right; pinned ArithmeticFunction.LSeriesSummable_moebius_iff, LSeries_zeta_mul_Lseries_moebius, LSeries_zeta_eq_riemannZeta; Re(s)>1 only |
| shifted_ratio_positive_implies_moebius_direction | positive_damped_sum_has_positive_prefix, moebius_projection_prefix, dirichlet_weight_real_shift, finite_moebius_tendsto_reciprocal; d≥0 and Re(s+d)>1 and positive ratio |

The shift criterion is conditional; no edge establishes the universal directional hypothesis. The proof uses nonvanishing only in the classical half-plane Re(s+d)>1. Complete proof-term extraction remains outstanding.

## FV-010-03 failure and FV-010-04 correction
[Run 46197706644](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46197706644) failed at the last Part C declaration; six prerequisites printed clean reports, without separate acceptance. The correction changes proof elaboration only: explicit summand shape, existing complex associativity identity, local real-scalar projection identity. The proposed named dependency map above remains valid and pending; no new global theorem or mathematical assumption.

## FV-010-04 acceptance and FV-010-05 candidate
Part C accepted at c03b7926343e75d3cd9d5856554183b6d4a8d43c, [run 46198166647](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46198166647). Direct named source dependencies (Part D pending):
| Declaration | Direct project references / tools |
|---|---|
| real_dirichlet_weight | Complex.ofReal_cpow |
| finite_zeta_real_coordinates | finite_zeta_succ, real_dirichlet_weight |
| riemann_zeta_real_right_positive | finite_zeta_tendsto_riemannZeta, finite_zeta_real_coordinates |
| riemann_zeta_real_half_strip_negative_re | riemann_zeta_euler_error_bound at N=1 |
| real_half_strip_shift_ratio_negative | riemann_zeta_real_right_positive, riemann_zeta_real_half_strip_negative_re |
| rpow_neg_two_thirds_lower | Real.rpow_mul, rpow_natCast, rpow_neg; cube order |
| moebius_three_real_negative | rpow_neg_two_thirds_lower, real_dirichlet_weight; moebius_apply_prime |
| shift_ratio_test_not_necessary | real_half_strip_shift_ratio_negative, riemann_zeta_real_half_strip_negative_re, moebius_three_real_negative |

No RH or unproved inverse-series convergence is a premise. This is a mathematical limitation of a sufficient test; full proof-term dependency extraction remains outstanding.

## FV-010-05 failure and FV-010-06 correction
[Run 46198896964](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46198896964) failed on two proof-script steps in Part D. The lower-bound limit argument now explicitly uses ge_of_tendsto; the three-term sum proof restores the real cast of 2/3 before using real_dirichlet_weight. All direct project references and proposed edges above remain unchanged and pending.

FV-010-07 preflight refinement: local cast equality via Complex.ofReal_div and specialized weight rewrite; no change to project theorem dependencies. FV-010-06 outcome not yet audited.

FV-010-06/07 both failed on coercion/power elaboration in the witness proof, while the first six Part D declarations printed clean reports. FV-010-08 uses Complex.ofReal with an explicitly real argument and the existing real_dirichlet_weight theorem. Proposed direct named dependencies remain unchanged and pending.

FV-010-08: all eight proposed reports clean, strict lint rejected the final rewrite sequence. FV-010-09 changes only tactic sequencing. No changes to the named dependency map; acceptance pending.

## FV-010-09 acceptance
Exact verified commit 9fff1f5b1c98103ae5a1abf566b0bd43e0ab5f7e; [run 46200177488](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46200177488), job 141150374788. Strict build and explicit warningAsError audit passed. Independent log parsing matched 95 expected names to 95 unique names (190 reports including build and explicit audit), with zero missing, unexpected or disallowed reports. All eight new statements reviewed against Study 010 Part D; direct named project references inspected, with no RH or critical-strip inverse convergence premise. Pinned Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b unchanged. Runner emitted an actions/checkout Node.js 20 deprecation notice, not a Lean warning. Complete proof-term dependency extraction is not claimed.
The eight named source dependencies in the Part D table are now accepted; no new mathematical premise or dependency edge was introduced by the lint correction.

## FV-011-01 candidate (named source references, not extracted proof-term graph)
- inverse_score_at_reciprocal: norm_inv, inverse cancellation.
- inverse_score_large_error: residual_lower_bound.
- inverse_score_small_error_optimal: residual_lower_bound, nonnegative scalar multiplication of inequalities.
- inverse_score_exists_iff: inverse_score_large_error, inverse_score_at_reciprocal.
- adaptive_euler_disk_iff: inverse_score_exists_iff, euler_budget_nonneg, euler_certificate_score_iff, inverse_residual_nonzero.
All new edges pending strict CI and statement audit. No RH assumption; nonvanishing is a hypothesis only for the reverse implication of the equivalence.

FV-011-01 accepted: Exact commit cece0818f68f6c88464e3445ecda74661113efa8; [run 46201393402](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46201393402), job 141154155832. Raw log inspected: strict build and explicit audit passed; 200 reports, 100 distinct expected declarations, no missing, unexpected or disallowed axiom reports. All five statements and named source dependencies reviewed. Nonvanishing is used only in the reverse direction of adaptive_euler_disk_iff, not as an unconditional premise for RH. The Node.js checkout deprecation notice is infrastructure-only. Complete proof-term dependency extraction remains outstanding.
The five named source edges above are accepted; not a full extracted dependency graph.

## FV-011-02 proposed named source dependencies
- dilation_sum: finite sum reindexing and multiplicativity.
- dilation_sieved_sum: dilation_sum and partition by divisibility.
- dirichlet_weight_norm: norm of complex power of positive real.
- dilation_error_budget: dirichlet_weight_norm and Real.mul_rpow.
- dilation_euler_correction: positive-base power laws.
- sieve_approx_identity: dilation_euler_correction, dilation_sieved_sum, dirichlet_weight_mul.
- sieve_approx_error: riemann_zeta_euler_error_bound, dilation_error_budget.
- finite_euler_factor_nonzero: dirichlet_weight_norm, Real.rpow_lt_one_of_one_lt_of_neg.
Candidate edges, not extracted full proof terms. No assumption of RH or infinite Euler-product convergence.

FV-011-02 accepted: Exact commit 832c635b8f956e05784556e38fa3c1714ea5f864; [run 46202420881](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46202420881), job 141157396570. Strict build and explicit audit passed. Raw log parsed against expected names: 216 reports, 108 unique expected names, no missing, unexpected or disallowed reports. Eight new statements and named source references reviewed against Part B. No RH or critical-strip Euler-product convergence premise. Node.js checkout deprecation notice is infrastructure-only. Full proof-term dependency extraction not performed.
All eight named source edges above accepted, not a full proof-term graph.

## FV-011-03 proposed named source dependencies
- shifted_disk_error, shifted_disk_certificate_dominated: complex algebra, norm triangle inequalities and ordered real inequalities.
- dilation_increment_budget: corrected_finite_budget, N<=pN.
- sieve_correlated_error: shifted_disk_error, riemann_zeta_euler_error_bound.
- sieve_correlated_budget_le: dilation_increment_budget, dilation_error_budget.
- sieve_correlated_budget_le_old: sieve_correlated_budget_le, euler_budget_nonneg, norm_sub_le.
- sieve_correlated_certificate_dominated: shifted_disk_certificate_dominated.
- sieve_original_certificate_dominated: sieve_correlated_certificate_dominated, sieve_correlated_budget_le_old.
Candidate edges, not a full extracted proof-term graph. No RH assumption.

FV-011-03 failed at dilation_increment_budget, and propagated to the three named downstream declarations. FV-011-04 changes only the proof of N<=p*N, using explicit Nat.one_mul and multiplication monotonicity. Named project dependency edges unchanged and pending; no full proof-term graph claimed. See register for both runs.

FV-011-04 accepted: Exact commit 7e17747881879bf555dca8b5bdbe6c3dda5dda4c; [run 46204725794](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204725794), job 141164649840. Raw log inspected: Lean 4.19.0, strict build and final explicit axiom audit passed; 232 reports, 116 distinct expected declarations, no missing, unexpected or disallowed reports. All eight statements and named source dependencies reviewed; proof-only Nat correction preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction remains outstanding.
Eight named source edges in Part C accepted (not full extracted proof terms).

## FV-011-05 proposed named source dependencies
- weighted_cell_parts: FTC, product derivative for real scalar times complex function, integral add.
- midpoint_kernel_identity: weighted_cell_parts applied twice on each unit half, integral adjacency.
- bounded_weight_integral: integral norm and monotonicity.
- midpoint_cell_bound: midpoint_kernel_identity, bounded_weight_integral, integral adjacency.
- odd_sieve_midpoint_step: finite_zeta_succ, dirichlet_weight_mul, dilation_euler_correction, euler_cell_integral.
No global tail declaration in this batch. Candidate named edges only.

FV-011-05 failed on measure inference and cast normalization; FV-011-06 makes these explicit. No named mathematical dependency edges changed. Five new declarations remain pending; full proof-term extraction outstanding.

FV-011-06 technical incident: three clean reports and two affected by the missing local constant type. FV-011-07 changes proof scripts only; named source edges unchanged and pending. See register.

FV-011-07: all five new declarations have clean axiom reports but strict lint failed. FV-011-08 modifies tactic sequencing only; named mathematical edges unchanged, full gate pending. See register.

FV-011-08 accepted: Exact commit 351f67428e6fb647383fbd5ee3e1e641b1fd1e41; [run 46207049371](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207049371), job 141172042744. Raw log inspected: Lean 4.19.0, strict build and explicit audit passed; 242 reports, 121 distinct expected names, no missing, unexpected or disallowed reports. All five statements and named source dependencies reviewed. Proof-only corrections preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction outstanding.
Five named source edges in Part D accepted (not full proof-term extraction).

## FV-011-09 proposed named source dependencies
- zeta_power_second_derivative and norm: pinned cpow derivative and norm rules.
- zeta_midpoint_cell_error: zeta_power_derivative, new second derivative/norm, midpoint_cell_bound, integral_rpow.
- odd_sieve_step_bound: zeta_midpoint_cell_error, odd_sieve_midpoint_step.
- odd_sieve_finite_budget: odd_sieve_step_bound and induction.
- odd_sieve_budget_nonneg: real-power nonnegativity.
- odd_sieve_second_order_error: odd_sieve_finite_budget/nonneg, sieve_approx_error, euler_budget_tendsto_zero, euler_budget_nonneg, limit_error_of_finite_budget.
- odd_sieve_second_order_certificate: odd_sieve_second_order_error and contradiction at zero.
Candidate edges; no RH dependency; no full proof-term extraction.

FV-011-09 accepted: Exact commit 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b; [run 46207775193](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207775193), job 141174320180. Raw log inspected: Lean 4.19.0, strict build and final explicit audit passed; 258 reports, 129 distinct expected names, no missing, unexpected or disallowed reports. All eight statements and named project/source dependencies reviewed. No nonvanishing assumption in the error theorem. Node.js checkout deprecation is infrastructure-only. Full proof-term extraction outstanding. Charter v0.4 commit acd8ee98bd322f268083f0b5c6f2bbbddd26041c also has a successful run 46208277975 (status checked, not used in place of the exact mathematical audit).
Eight named project/source edges above accepted, not full proof-term extraction.

## FV-011-10 proposed named source dependencies
- trapezoid_kernel_identity: weighted_cell_parts twice, integral_smul; trapezoid_cell_bound: preceding identity and bounded_weight_integral.
- zeta_trapezoid_cell_error: preceding bound, zeta_power_derivative, second derivative and norm, integral_rpow.
- endpoint_step_identity: corrected_step_identity; endpoint_step_bound: identity and zeta_trapezoid_cell_error; endpoint_finite_budget: step bound.
- endpoint_budget_nonneg: real-power nonnegativity.
- endpoint_second_order_error: endpoint_finite_budget/nonneg, euler_limit_spec, euler_limit_eq_zeta, dirichlet_weight_norm, limit_error_of_finite_budget, rpow limit.
- endpoint_second_order_certificate: endpoint_second_order_error; odd_sieve_endpoint_identity: dirichlet_weight_mul; odd_sieve_endpoint_budget_ratio: algebra and definitions.
Candidate edges, no RH dependency; no full proof-term extraction.

FV-011-10 failed on technical proof elaboration/normalization; FV-011-11 corrects proof scripts only. The eleven named source dependency edges remain candidates; no proof-term extraction or acceptance claimed.

## HA-001 / proof-term extraction submission (2026-11-29)
See [historical audit](historical-audit-001.md) for reconciliation of earlier snapshots and [proof-term audit](proof-term-audit.md) for the separate mechanical extraction workflow. The historical map above remains a named-source and conceptual map; no extracted graph is asserted until the independent tool has run successfully and its artifact has been inspected. FV-011-11/12 failed only on the budget-ratio identifier; FV-011-13 retains the mathematical statements and candidate edges.

FV-011-13 acceptance: FV-011-13 FORMAL-VERIFIED under the charter v0.4 mathematical acceptance gate: exact commit 9b8d6be1aa32e81ba325c9597d8129a50ee77744, [run 46236424934](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46236424934), job 141263353089. Run metadata and raw logs independently inspected: successful strict build; 280 reports, exactly 140 distinct expected names, two reports per name, no missing/unexpected names or disallowed axioms; strengthened explicit gate printed 140 expected names with no duplicates, missing or unexpected reports. All eleven statements and named source dependencies reviewed in EndpointCorrection.lean: unchanged hypotheses and conclusions, no RH or nonvanishing premise in the global error bound; certificate is conditional, exact algebraic comparison does not establish coverage dominance. Lean 4.19.0 and Mathlib pin retained. Separate complete dependency extraction remains unresolved (_obj reference in audit tool); no independent local build claimed.
The eleven named edges in the Part F table are accepted statements/source dependencies; complete term extraction is not established. Structural and proof-term graph review is separate.


## HA-002 — mechanically extracted audited proof-term graph (2026-11-29)

The graph artifact was recovered from the timed-out [run 46237196070](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46237196070), artifact ID 15301931920, generated at commit `2e6d5477e15b2ed09eb71f84c320cfaf2869cae6`. The extractor source, mathematical source modules, and exact 140-name allowlist are byte-identical between that extraction commit and the later audit-tool commits. The cancellation occurred after graph traversal had finished; the old Python validator was still recomputing per-root closures.

### Extracted graph

| Measure | Result |
|---|---:|
| Project-module roots | 215 |
| Kernel declarations in module graph | 53,203 |
| Module-wide unresolved references | 3 |
| Edge occurrences | 1,972,772 |
| Audited proof roots | 140 |
| Kernel declarations reachable from the 140 audited roots | 53,181 |
| Unresolved references reachable from audited roots | 0 |

The complete closure of the 140 audited declarations contains exactly the permitted axiom nodes: `propext`, `Classical.choice`, and `Quot.sound`. All 140 expected roots were present. No unresolved name occurs in this audited proof closure. The local optimized validator completed this full 140-root test in 15.61 seconds at approximately 149 MB RSS. Its Python syntax check also passed.

### Module-wide unresolved references, explicitly outside the audited proof closure

| Name | Incoming edge occurrences | Source declarations |
|---|---:|---|
| `_obj` | 8 | `IRHR.counterexamplePolynomial._cstage2`, `IRHR.counterexamplePolynomial._closed_2._cstage2`, `IRHR.rectangle._cstage2`, `IRHR.counterexamplePolynomial._closed_1._cstage2`, `Nat.cast._at.IRHR.counterexamplePolynomial._spec_1._cstage2` |
| `_neutral` | 2 | `IRHR.eulerDomain._cstage2` |
| `Multiset.product._rarg` | 1 | `IRHR.rectangle._cstage2` |

These references are retained in the module-wide diagnostic; none is reachable from the 140 audited proof roots. Their precise compiler/kernel provenance is a separate diagnostic question, not a missing premise in the audited proofs. Do not delete or whitelist them. The whole-module auxiliary graph is therefore not claimed fully resolved; the audited proof-term closure is.

The raw graph is preserved as a GitHub Actions artifact rather than committed as a 146 MB text file. A fresh remote build, provenance inspection, extraction and independent validation completed successfully in [run 46242071545](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46242071545), on commit `e049860ed7bf4b09c4a19160ae096a9b236a925c`. Both jobs succeeded: extract job `141280904947`, validate job `141281968842`. The graph artifact is ID `15302318078`; the validation summary/diagnostic artifact is ID `15302736162`. The summary records 140 audited roots, 53,181 reachable kernel declarations, zero unresolved references in the audited closure, 1,972,772 edge occurrences, and exactly the three permitted axiom nodes.

This is a dependency-structure audit, not a new mathematical theorem and not progress toward RH by itself. RH remains OPEN.


### Remote reproduction and provenance resolution — PASS

The fresh run [46242071545](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46242071545) completed successfully. The pinned project build passed; the targeted provenance inspector passed; extraction and independent graph validation passed. The validation artifact binds to commit `e049860ed7bf4b09c4a19160ae096a9b236a925c`.

The inspector found all six incoming source declarations to be definitions with `unsafe=true` and `partial=false`. `_obj` and `_neutral` are absent from both the kernel constant map and module-index map. `Multiset.product._rarg` is absent from the kernel constant map but has module index 1833, consistent with Lean 4.19.0's documented extra code-generator names in `const2ModIdx`. All three remain outside the 140 audited proof roots' transitive closure. They are not axioms or premises of those proofs, and no allowlist exception was introduced.

The mathematical Lean gate separately passed on commit `f62f19f6246c2f461c6fa5467d49bfcc74c3d77b`, [run 46241710284](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46241710284): 140 distinct expected declarations, 280 axiom reports, strict build and final allowlist audit. No mathematical source or expected declaration changed in the later audit-only commits. RH remains OPEN.


### Independent repeat — PASS

A second complete remote extraction and validation after the workflow path-filter change succeeded at [run 46242214221](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46242214221), commit `3be93f11b8d21bbb6f6baa20cf0fa03bfdf3aa1e). Extract job `141281339066` and validate job `141282415477` both succeeded, including the targeted provenance inspector. Artifact IDs: graph `15302477765`; validation summary/diagnostic `15302626810`. The summary binds to commit `3be93f11b8d21bbb6f6baa20cf0fa03bfdf3aa1e` and independently reproduces the same counts: 140 audited roots, 53,181 reachable kernel declarations, zero unresolved names in the audited closure, 1,972,772 edge occurrences, and exactly the three permitted axioms. The three module-wide unresolved names remain separately reported and outside the audited closure.

## FV-011-14 candidate edges
- endpoint_dilation_budget: dirichlet_weight_norm; pinned real power laws.
- halfplane_norm_comparison: residual_square_identity, Complex.sq_norm, order.
- odd_sieve_endpoint_dominated_of_increment: odd_sieve_endpoint_identity, shifted_disk_certificate_dominated.
- odd_sieve_endpoint_dominated_in_sector: endpoint_finite_budget, endpoint_dilation_budget, halfplane_norm_comparison, endpoint_budget_nonneg, odd_sieve_endpoint_budget_ratio, realized-increment theorem.
- second_order_scalar_budget_countermodel: explicit rational complex witness, norm algebra.
Named source edges only; new 145-root graph pending. Previous 140-root HA-002 acceptance unchanged.

### FV-011-14 — FORMAL-VERIFIED (2026-11-29)
Exact commit e0d3752134b63ae5752b30277ee8d328617b53b2, [mathematical run 46280498757](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46280498757), job 141401341137. Raw log and exact workflow inspected: strict build, 290 reports, 145 expected distinct declarations, exactly two reports per name, no missing/unexpected/disallowed names; explicit audit passed. All five statements reviewed, with phase hypothesis and increment bound retained; scalar witness is abstract, not an actual zeta witness. Separate [dependency run 46280498768](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46280498768), validation job 141402602080: exact commit, 145 audited roots, 220 project roots, 53,188 reachable kernel declarations, 1,973,694 edge occurrences, zero unresolved in audited closure; only the three permitted axioms. RH OPEN; 145 accepted. Local Lean reproduction deferred.

## FV-011-15 candidate edges
- directional_square_identity: Complex.normSq_apply, coordinate addition.
- directional_disk_bound: directional_square_identity, Complex.normSq_mul, Complex.sq_norm, order.
- directional_budget_le_triangle_of_failure: directional_square_identity, norm triangle, real arithmetic.
- odd_sieve_endpoint_dominated_of_direction: directional_disk_bound, odd_sieve_endpoint_identity, endpoint/odd budget nonnegativity.
- directional_budget_strict_gain: explicit rational complex witness.
Named source edges; fresh 150-root audit pending.


### FV-011-15 — FORMAL-VERIFIED (2026-11-29)
Exact commit e80d81d05e572ae9744618688f732b2183808639; [strict run 46298203719](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46298203719), job 141456906853. Independently parsed raw logs against exact workflow: 300 genuine reports, 150 distinct names, twice each (build and explicit audit), no missing, extra or disallowed reports. Strict build and final explicit 150-name gate passed. Five statements and dependencies reviewed; finite-center diagnostic only. [Dependency audit 46298203629](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46298203629), extract 141456906675, validate 141458309537: 150 audited roots, 228 project roots, 53,201 reachable kernel declarations, 1,974,933 global edge occurrences, zero unresolved within audited closure, only the three allowed logical axioms. Three unresolved references remain outside closure. Artifacts 15325425897 (graph, 11,367,362 bytes) and 15324708862 (validation, 5,838 bytes). Lean 4.19.0 and Mathlib pin unchanged. Local Lean reproduction deferred. RH OPEN; 150 accepted.

FV-011-16 candidate named source edges: centered_trapezoid_cell_bound -> trapezoid_kernel_identity, FTC, integral norm; zeta_centered_trapezoid_cell_error -> centered_trapezoid_cell_bound, zeta derivative/norm identities; centered_endpoint_step_bound -> zeta_centered_trapezoid_cell_error, endpoint_step_identity; centered_endpoint_finite_budget -> step bound; centered_endpoint_error -> finite bound, euler limit, limit_error_of_finite_budget; centered_endpoint_certificate -> error; centered_endpoint_displacement_bound -> derivative norm and Complex.re_le_norm; centered_endpoint_dominates -> displacement and triangle. Full term graph pending.

FV-011-19 (pending): weighted_cell_parts + trapezoid_kernel_identity → mean_zero_trapezoid_cell_bound → zeta_mean_trapezoid_cell_error (third derivative and norm) → mean_endpoint_step_bound → finite_budget → mean_endpoint_error → certificate. FV-011-18 accepted.

FV-011-21 pending: weighted_cell_parts + trapezoid_kernel_identity → fourth_trapezoid_cell_bound → zeta_fourth_trapezoid_cell_error (fourth derivative and norm) → fourth_endpoint_step_bound → finite_budget → fourth_endpoint_error → fourth_endpoint_certificate. mean_endpoint_error + fourth_endpoint_error → hybrid_endpoint_error → hybrid_endpoint_certificate.

FV-011-22 pending: finite_zeta_succ + dirichlet_weight_norm + integral_rpow → finite_dirichlet_norm_le_integral → mean_endpoint_norm_upper → hybrid_endpoint_fails_of_upper. Independent scaled_height_obstruction; actual normalization linkage still paper only.

FV-011-23 pending: height_normalized_upper + height_normalized_third_lower + height_normalized_fourth_lower + scaled_height_obstruction + hybrid_endpoint_fails_of_upper → hybrid_height_obstruction → hybrid_strip_cutoff_obstruction.

FV-011-25 pending: geometric_sum_identity → geometric_block_closed_form; geometric_block_error + block_square_sum → geometric_block_quadratic_error; hybrid_endpoint_error + quadratic_error + block_recenter_error → hybrid_geometric_block_certificate (conditional on exact center split and pointwise bound). Paper analytic linkage remains pending.

FV-011-26 pending: log_linearization_error + negative_exp_segment_bound + dirichlet_block_exp_identity + geometric_ratio_power → dirichlet_geometric_point_error → dirichlet_geometric_block_error (accepted generic aggregation) → dirichlet_geometric_block_norm_upper.

FV-011-28 pending: dirichlet_geometric_ratio_ne_one → dirichlet_geometric_closed_form; finite_zeta_succ → finite_zeta_block_split → partition_exact_sum; dirichlet_geometric_block_error → partition_geometric_error; exact_sum + geometric_error → partition_mean_error → partition_hybrid_error → partition_hybrid_certificate; partition_mean_error → partition_certificate_dominated.

FV-011-29 pending: fourth cell kernel derivation + constant FTC → balanced_fourth_cell_bound → zeta_balanced_fourth_cell_error → balanced_fourth_step_bound → balanced_fourth_finite_budget → balanced_fourth_error. Displacement + half-budget → oscillatory_fourth_error/dominates → oscillatory_fourth_certificate.

D-030: Study 012 independent of OscillatoryFourth pending gate; uses only accepted FiniteConvolution and EulerIdentification, later possible linkage to other accepted enclosures.

FV-012-01 pending: cut_coefficient_low + finite_product grouping technique → hyperbolic_product_grouped; row grouping and floor division → hyperbolic_product_rows; these → hyperbolic_full_identity/full_rows → hyperbolic_dyadic_boundary. dyadic_pole_elimination → dyadic_zero_obstruction and dyadic_correlated_certificate. No OscillatoryFourth import. Real-cutoff linkage and arithmetic residual estimate unresolved.

FV-012-04 pending: real_cutoff_pole_factor → hyperbolic_analytic_decomposition; dilation_euler_correction → hyperbolic_pole_dyadic; these + accepted dyadic boundary and elimination → hyperbolic_actual_dyadic_identity / hyperbolic_actual_correlated_certificate. parity_row_period_sum independent. Integral linkage paper-only.

FV-012-05 pending: Nat.chineseRemainder + coprime product + prime divisor isolation + moebius_apply_prime → parity_prime_spread using parity_row_zero_of_dvd and parity_row_one_of_dvd_succ; spread → centered_parity_uniform_obstruction. PNT asymptotic only paper, not part of Lean gate.

FV-012-06 pending: hyperbolic_full_rows → floor_rows_full → floor_rows_truncated → floor_rows_first_window and floor_rows_double_window; moebius_segment_difference + parity_row_floor_difference → parity_floor_rows_identity → local_parity_mertens_identity with both window lemmas. Integral split paper-only.

FV-012-07 pending: moebius_segment_difference → mertens_real_succ → mertens_halving_residual → mertens_halving_bound → mertens_from_dyadic_budget. local_parity_mertens_identity → local_parity_increment → dyadic_from_local_budget. Power budgets and analytic implication paper-only.


FV-012-07 accepted after exact gates. FV-012-08 pending: contractive_halving_bound uses strong natural induction and monotone scalar multiplication; paper-only actual dyadic residual recurrence + eta contraction + Abel transfer. No analytic theorem added.


FV-012-08 accepted after independent gates. FV-013-01 pending: weighted_variance_center_shift -> weighted_variance_le_center. Finite real algebra; theta series specialization, curvature proof and Fourier countermodel paper-only, no actual xi theorem in Lean yet.


FV-013-01 accepted. FV-013-02 pending: real_two_channel_cancellation explicit real 2x2 cancellation; paper-only chain from 013A margin + repeated Fourier integration by parts + determinant limit + log-derivative stability to countermodel. No actual xi theorem formalized.


FV-013-03 accepted. FV-013-04 pending: theta_tail_log_slope_lt_neg and inverse_square_gap_strict. 013C paper chain modular derivative cancellation + negative omitted slopes -> cusp -> Fourier boundary asymptotics -> gap sign reversal. No analytic asymptotic formalized.


FV-013-04 accepted; FV-013-05 pending symmetric_dyadic_factor_identity and two_factor_norm_separation. 013D paper: scale derivative -> weighted pair summability -> shifted evenization -> Fourier multiplier -> zero-set equivalence. Gamma/eta identification and analytic estimates paper-only.


FV-013-06 accepted. FV-013-07 pending: pair_phase_norm_sq -> pair_phase_norm_sq_lower. 013E analytic chain exact phase identity + mass estimate + alternating phase telescoping + finite polynomial mean-square + Markov -> cone obstruction; paper-only analytic specialization. No new RH implication.


FV-013-07 accepted. FV-013-08 pending weighted_phase_projection_lower. 013F paper chain exact pair integral + local phase cap + tail integral -> uniform block mass lower bound; 013E mean square + Chebyshev -> subcritical cone obstruction and necessary scale. Only finite weighted projection step submitted, no analytic claim formalized.


FV-013-08 accepted. FV-013-09 pending dyadic_optimal_residual_identity and residual_budget_lower. 013G paper: 013E uniform eta tail + finite weighted mean square -> coefficient identity -> pure 2-power residual evaluation and Cauchy-Schwarz -> sharp lower bound; Taylor and odd-prime convolution -> infimum. Analytic steps paper-only.


FV-013-09 accepted (265 roots). FV-014-01 pending calibrated_zero_imprint_budget. 014A paper chain classical Hadamard product + gamma recurrence -> positive zero sum; Euler product -> nonnegative prime-power polynomial -> exact budget -> hypothetical-zero term -> conservative region. Classical inputs and analytic steps not yet verified in Lean. RP-016 local detector obligation OPEN; no implication proving RH.


FV-014-01 accepted. FV-014-02 pending normalized_pair_kernel_comparison -> reflected_kernel_normalized_comparison; two_anchor_calibration_budget. 014B paper chain reflected symmetry + rational sign -> positive quartic kernel -> actual arithmetic and far-tail bound -> local background estimate and classical calibration. Analytic dependencies not formalized. RH OPEN.


FV-014-02 accepted. FV-014-03 pending jensen_rectangle_radius_sq_bound. 014C analytic chain Möbius map -> disk Jensen -> finite arithmetic Euler–Maclaurin remainder -> interval arc upper mean and center lower bound -> bounded-region exclusion. Analytic and interval implementation not formally verified. No RH implication.


FV-014-03 accepted. FV-014-04 pending inverse_moment_zero_budget and inverse_disk_rectangle_sq_bound. 014D paper chain reciprocal Euler product derivatives -> finite inverse Taylor convolution -> max modulus -> necessary zero signature at K~log T. Parallel EM coefficients + numerical enclosure -> bounded local exclusion. Analytic steps and interval implementation outside Lean verification.

FV-014-04 accepted. 014E paper: 014D zero budget -> lower slope; eventual zero-free wider disks + anchored Euler log + Borel–Caratheodory + Cauchy + finite norm-sum bound -> upper slope. FV-014-05 inverse_moment_geometric_sum_bound pending; all analytical links remain paper-only.

FV-014-05 accepted at a9eee7157dc26f23b290fc4d0b8bc965ec16c3fe; independent closure 53582 declarations, zero unresolved within audited closure. 014E analytic dependencies remain paper-only.

014F paper: real analytic symmetrization -> identity obstruction; Fourier support -> exponential growth -> Jensen disk distance and log budget -> simple critical-zero density (BCY 2011) + Riemann–von Mangoldt -> asymptotic bandwidth lower bound. FV-014-06 two finite statements pending; analytic links not formally verified.

FV-014-06 accepted at 3cdebf1a88cb5f3258bf00de53e7024dfbe26927, 53584 audited closure nodes, no unresolved inside. 014G paper: modulation -> prime-free support and response -> explicit formula/digamma -> rapid total -> remainder; BCY/counting -> negative-part mean; periodization -> ambiguity. FV-014-07 scalar response pending.

FV-014-07 accepted at 11896e71d3364bb38bc652cafc96e5bd58c35ded, closure 53585, no unresolved within. 014H paper: reflection pair norm identity -> negative test; autocorrelation and exact explicit formula + Plancherel/Stirling + prime/pole estimates -> uniform positivity. FV-014-08 identity pending; analytic links paper-only.


FV-014-08 accepted at 051dfc83fbfd2563865bbf13205df44991181a12, audited closure 53586, no unresolved inside; 014H full analysis paper only. 014I-J paper: parity/Cauchy-Schwarz -> sharp pair bound; disjoint packets -> constant derivative and real envelope -> classical local zero counting + explicit formula -> signed compensation; arithmetic frequency spacing -> mean square -> exceptional set; strip decay -> weak/distant pair restriction. Integrated 014D analytic and interval links still OPEN.


014K paper: Ingham + finite ascent -> local rightmost selection; 014J + smooth averaged phases + strip decay + RvM -> annular constraint; unique factorization + finite Cauchy-Schwarz + elementary mean value + separated sampling -> discrete arithmetic exception count; disjoint scales -> simultaneous clusters. FV-014-09 candidate actual-zeta max-modulus residual propagation (conditional on holomorphic factor and certified bounds), pending strict/dependency gates.


FV-014-09 accepted at 9d955b85c0e6109af74d759c0b14bef366bc131b, audited closure 53654 kernel declarations, no unresolved within. New target has 176 direct occurrences, including value edges to IRHR.inverse_residual_nonzero and propext. Concrete 014D EM/factorization and numeric verification links still OPEN.


014L paper: Fourier basis Parseval -> exact full-family aliasing; integration by parts -> uniform finite-tail estimate; reciprocal-spacing packet sampling -> model resolving threshold. No actual-zeta exclusion. FV-014-10 candidate AnalyticAt.natCast_le_order_iff -> analytic quotient extension -> boundary norm factor -> FV-014-09 actual zeta certificate. Pending gates.


FV-014-10 accepted at 8e669a6685a83ef61f80745ee156b425c0554704, audited closure 53688, zero unresolved inside. Factor theorem 211 direct occurrences; order certificate 207, direct value edges to factor theorem, prior factored certificate and two generated own proof auxiliaries. Actual Taylor/EM and numerical links still OPEN.


014M paper: 014H polarized explicit formula + isolated prime frequency + disjoint-support Plancherel + digamma/strip decay -> actual nonzero cross trace; 014L cross-Parseval + tails + derivative -> weighted deformation bound. FV-014-11 candidate: HasSum shifted coefficient series + analytic order characterization -> power_series_order_of_zero_coefficients -> FV-014-10 actual zeta order certificate with constructed residual/error. Concrete EM and convolution links OPEN.


FV-014-11 accepted at 8b49f94a978b654d101a539ac2ce954bb15d22e8, audited closure 53690, zero unresolved inside. Coefficient-order theorem 233 direct occurrences; approximate Taylor certificate 305, direct value edges to coefficient-order theorem and prior zeta order certificate. Concrete EM, convolution and numerical links OPEN.


014N paper: polarized explicit formula + strip Fourier contour translation -> arithmetic density identity; elementary positivity + centroid quadrature + tails -> finite displaced test model. FV-014-12 candidate: explicit emThree + analytic finite sums/exp/quotient; diskPolynomial + finite norm sum -> zeta_disk_approx_taylor_residual_certificate specialization. Series/EM error and numerical bounds OPEN.


FV-014-12 accepted at 53476a15d5269985eb039eae246a5eaf4b54e4f6, audited closure 53710, zero unresolved inside. New direct occurrence counts 124, 50, 82, 240 respectively for em_three_analyticAt, disk_polynomial_analyticAt, disk_polynomial_norm_le, zeta_disk_em_three_taylor_certificate. Last depends directly on the three supporting results and prior approximate Taylor certificate. Actual EM remainder, Taylor cancellation and numerical links OPEN.


FV-014-13 candidates: Mathlib finite/absolute HasSum and exponential -> polynomial and Dirichlet-term series + Cauchy convolution -> exact correction -> FV-014-12 certificate; earlier riemann_zeta_euler_error_bound -> N=1 modulus estimate. Concrete EM remainder/series assembly OPEN.


FV-014-13 accepted at 58de9cfba7d6177ebffc81fb0be5d9e4d2ca2ae9, audited closure 53731, zero unresolved inside. New direct occurrence counts 181, 284, 231, 171, 283, 203 in submission order. EM summand series directly uses affine exponential; integrated convolution certificate directly uses polynomial series, Cauchy product and FV-014-12 certificate. Modulus bound directly uses earlier riemann_zeta_euler_error_bound. Complete EM assembly and numerical links OPEN.


FV-014-14 candidates: FV-014-13 Taylor polynomial and Cauchy product + Mathlib geometric/constant series -> reciprocal and affine expansions + finite sums -> Bernoulli and complete emThreeSeries -> integrated FV-014-13 certificate with no supplied series. Actual remainder and numerical links OPEN.


FV-014-14 accepted at 072bace7d979a8922648c0ef0cc468e870647ac7, audited closure 53752, zero unresolved inside. Nine direct occurrence counts in submission order 117, 87, 192, 114, 79, 292, 181, 240, 144. Full EM series directly uses Bernoulli, Dirichlet, reciprocal, finite sum, constant and product Taylor results. Integrated certificate directly uses full EM series and FV-014-13 convolution certificate. Remainder/geometry/numeric links OPEN.


FV-014-15 candidates: weighted_cell_parts + trapezoid_kernel_identity -> sixth cell bound; prior four derivatives + fifth/sixth -> zeta cell error; endpoint_step_identity -> telescoping + actual zeta limit -> sixth endpoint error; cpow and finite sum bridge -> riemann_zeta_em_three_error for actual emThree. Pending strict build.


FV-014-15 accepted at baa83d3f6df4bc79e3ac54825737eb618e02d715, audited closure 53781, zero unresolved inside. Actual error directly uses sixth_endpoint_eq_em_three and sixth_endpoint_error, latter uses convergence, telescoping and prior limit bound. Uniform disk specialization and numerical links OPEN.


FV-014-16 candidates: actual EM error FV-014-15 + modulus FV-014-13 + geometry -> uniform disk budgets -> explicit-series certificate FV-014-14. Numerical instantiation remains open.


FV-014-16 accepted at 014358b92b52990134115f21b3afebd64f5042c2, audited closure 53805, zero unresolved inside. New direct occurrence counts 307, 225, 294, 311, 231, 169, 203. Actual error uses FV-014-15 remainder; boundary uses actual error and modulus; integrated certificate directly uses explicit-series certificate, actual error, boundary and pole avoidance. Numerical link OPEN.


FV-014-17 candidates: finite convolution difference + uniform error -> exact correction budget; FV-014-16 + monotone coefficient budgets and exact rational inequalities -> specialized height-14 certificate. True coefficient enclosure and concrete rational budgets remain OPEN.


FV-014-17 accepted at b0e5ec8bb35daf0034086604eb21cff7090f7b7f, audited closure 53816, zero unresolved inside. Seven direct occurrence counts 325,85,57,59,178,157,417. Correction budget uses uniform pointwise convolution bound; height-14 conditional certificate directly uses FV-014-16 integrated certificate, error majorant, monotonicity, nonnegative budgets and correction budget. Concrete numerical input links OPEN.


FV-014-18 candidates: pinned Real.hasSum_log_sub_log_of_abs_lt_one + shifted HasSum and geometric comparison -> logarithm tail -> concrete log 2; pinned Complex.exp_bound' -> unit exponential error. FV-014-18 PENDING (2026-12-03): 014T actual log/exp enclosure candidates and a concrete rational enclosure of log 2. Three exact new targets, 332 submitted, 329 accepted. Reuse of pinned Mathlib series and exponential remainder; no further generic conditional certificate layer. Concrete full EM coefficient and rational residual proofs OPEN; no new zero-free region. RH OPEN. FV-014-17 archive files and Drive-reported SHA256 match recorded originals; independent local ZIP rehash not repeated.


FV-014-18 accepted at d71c8ed54d1b43d7ef6c6d45ad8dae1b5d29f16c, audited closure 53838, zero unresolved inside. New direct occurrence counts 354, 290, 256. Pinned logarithmic series and shifted geometric majorant -> log enclosure -> actual rational log 2; pinned complex exponential remainder -> unit disk error. Concrete EM coefficient verification OPEN.


FV-014-19 candidates: FV-014-18 actual log tail and log 2 -> normalized and dyadic log; complex factorization and norm triangle -> square and dyadic power error -> actual exponential via FV-014-18; FV-014-16 center geometry -> uniform calibration Dirichlet factors. D-085 (2026-12-03): 014U PAPER-PROVED. Dyadic normalized log approximation and error bound, controlled complex squaring, dyadic actual exponential and concrete uniform height-14 Dirichlet factor truncation for 1<=n<=128. FV-014-19 PENDING, six candidates, 338 targets, 332 accepted. True logarithms still occur in the exponential input: rational input perturbation and coefficient recurrence/data verification remain OPEN. No new disk exclusion or zero-free region. RH OPEN.


FV-014-19 accepted at 73aad49bc3890fdde5444e64bc41c9764bee5dd0, audited closure 53850, zero unresolved inside. New direct occurrence counts 315,252,190,225,123,391. Normalized and dyadic logs use FV-014-18; dyadic exponential uses controlled squaring and verified exponential tail; concrete Dirichlet bound uses calibration center geometry and actual log bound. Rational input and full coefficient verification OPEN.


FV-014-20 candidates: pinned convex mean-value theorem + exp derivative/norm -> nonexpansiveness; FV-014-19 normalized log -> rational cast and Nat.log normalization; FV-014-19 dyadic exp -> real-input truncation; nonexpansiveness + rational log + truncation -> concrete Dirichlet enclosure. D-088 (2026-12-03): 014V PAPER-PROVED, FV-014-20 PENDING: six new candidates, 344 targets, 338 accepted. Left-half-plane actual complex exponential nonexpansiveness, rational normalized log cast/nonnegativity, computable Nat.log dyadic normalization and refined uniform log bound 8/10^15 for 1<=n<=128, scaled exponential with real input and concrete Dirichlet factor error <=10^-12 using a rational log input. Exact rational complex evaluation/rounding and all coefficient and residual verification remain OPEN. No new disk exclusion or zero-free region. RH OPEN.


FV-014-20 accepted at 9ed9b4bf4b72931cf479e8d118af3252604dc8d7, audited closure 53891, zero unresolved inside. New direct occurrence counts 139,121,199,331,379,345. Two new module-wide unresolved references retained outside audited closure: IRHR.normalizedLogRat._closed_1 and IRHR.normalizedLogRat._lambda_1. Pinned mean-value and exp derivative -> nonexpansiveness; FV-014-19 -> normalized rational log and scaled exp; both -> actual rational-input Dirichlet enclosure. Coefficient verification OPEN.


FV-014-21 candidates: rational embedding operations -> Taylor bridge; floor scalar bound -> complex grid error; FV-014-19 square bound + grid -> rounded dyadic error; FV-014-20 rational input and nonexpansiveness -> concrete computable Dirichlet enclosure. D-091 (2026-12-03): 014W PAPER-PROVED, FV-014-21 PENDING: eleven new candidates, 355 targets, 344 accepted. Computable rational-coordinate addition, multiplication, scaling, power and Taylor polynomial; floor-grid error, rounded repeated squaring, concrete executable rational-coordinate Dirichlet approximation with uniform error <=10^-12. External Python Fraction checked all 128 inputs, 1024 rounding steps and exact error budgets; max final denominator bit length 60. This is not a Lean build or verification of numerical output against zeta. Actual coefficient recurrence, data/residual verification and disk/rectangle exclusion OPEN. No new zero-free region. RH OPEN.


FV-014-21 accepted at 99b412490600cb2eb9a7c70a2e1d61b48dce20a2, audited closure 53918, zero unresolved inside. New direct occurrence counts 45,60,77,87,182,257,169,301,291,231,371. 19 unresolved outside audited closure, every immediate incoming source ends ._cstage2; preserve full list in proof-term audit. Rounded Taylor and repeated squaring -> executable rational-coordinate factor theorem. Coefficient recurrence and data OPEN.


FV-014-22: FV-014-21 sharpen factor bound; emDirichletSeries -> exact recurrence; rational grid error + log enclosure -> step budget -> induction -> actual coefficient enclosure -> finite Dirichlet sum enclosure. D-094 (2026-12-03): 014X PAPER-PROVED, FV-014-22 PENDING: nine new candidates, 364 targets, 355 accepted. Sharpen existing concrete Dirichlet factor to 2/10^13 using unchanged error analysis; exact emDirichletSeries coefficient recurrence; rational rounded recurrence with piecewise error and norm budgets; uniform actual coefficient error <=2500/10^15 for n=1..128, all j; finite sum of first 127 Dirichlet terms error <=317500/10^15, leaving room in 10^-9 total coefficient budget. Euler--Maclaurin corrections, complete coefficient data, residual and disk/rectangle certification OPEN. No new zero-free region. RH OPEN.


FV-014-22 accepted at 72a862699deeb9edc264d9acd0bcf7134666fff2, audited closure 53953, zero unresolved inside. New direct occurrence counts 369,105,229,326,285,357,322,113,192. 25 unresolved outside audited closure, every immediate incoming source ends ._cstage2; preserve prior 19 and six new in proof-term audit. Exact series recurrence + rational grid and sharp factor -> coefficient error budget -> finite Dirichlet sum. EM corrections OPEN.


FV-014-23: rational pair operations -> convolution cast and weighted error; actual scalarSeriesMul coefficient and constant coefficient -> pole series; exact inverse -> geometric mass; FV-014-22 coefficient bound -> pole correction and partial EM sum enclosure. D-097 (2026-12-03): 014Y-A PAPER-PROVED, FV-014-23 PENDING: eleven candidates, 375 targets, 364 accepted. Exact rational reciprocal of s0-1; exact rational reciprocal coefficients, geometric finite mass <=1/8, generic rational convolution embedding and weighted error, actual pole correction enclosure <=4*10^-11 at every order, combined Dirichlet plus pole enclosure <=3.575*10^-10. Remaining 6.425*10^-10 in full 10^-9 coefficient budget. Bernoulli polynomial correction and full coefficient/residual certification OPEN. No new zero-free region. RH OPEN.


FV-014-23 accepted at 280822d2dbe913e70c6fde5bdc56bc751461590e, audited closure 53987, zero unresolved inside. New direct occurrence counts 121,165,154,206,195,150,184,284,259,314,275. 37 unresolved outside audited closure, every immediate incoming source ends ._cstage2; preserve prior 25 and twelve new in proof-term audit. Exact reciprocal series + convolution error + FV-014-22 -> actual pole and partial EM coefficient enclosure. Bernoulli correction OPEN.


FV-014-24: scalar coefficient add/sub/sum, rational affine/constant and convolution cast/support -> exact Bernoulli coefficient embedding/support -> L1 mass -> weighted convolution error -> full emThreeSeries coefficient enclosure. D-100 (2026-12-03 UTC): 014Y-B PAPER-PROVED, FV-014-24 PENDING: fifteen candidates, 390 targets, 375 accepted. Exact rational affine/product Bernoulli coefficients tied to actual emBernoulliSeries; support j<=5; six rational L1 checks <=1 each, uniform mass <=6; Bernoulli correction enclosure <=1.5*10^-11; full actual emThreeSeries 128 coefficient enclosure <=3.725*10^-10 at every natural order. Remaining 6.275*10^-10 of 10^-9 allowance for further rounding/data. Complete numerical coefficient data, inverse residual and disk/rectangle instantiation OPEN. No new zero-free region. RH OPEN.


FV-014-24 accepted at 9bebe6288642ad3b71d740adf032d49503b963af, audited closure 54035, zero unresolved inside. New direct occurrence counts 135,141,176,128,213,148,79,196,83,309,125,264,130,170,243. 63 unresolved outside audited closure, every immediate incoming source ends ._cstage2. Preserve prior 37 and 26 new in proof-term audit. Structural convolution bounds and exact polynomial coefficient embeddings + FV-014-23 -> actual full EM coefficient enclosure. Finite data and inverse residual OPEN.


FV-014-25: integer pair raw embedding -> convolution and L1 bounds -> grid residual and mass -> actual conditional certificate; rc_round_error + FV-014-24 -> grid coefficient enclosure. D-103 (2026-12-04): 014Z-A PAPER-PROVED / FV-014-25 PENDING: 14 candidates, 404 targets, 390 accepted. Integer grid D=10^18; exact embedding of gridEncode into rcRound, full EM coefficient enclosure <=372500002/10^18; integer pair convolution and residual numerator at denominator D^2, integer budget <=100D and residual L1 <=10^28 imply actual calibration_height14_certificate conditional on table equality to calibrationEMGrid. Exact Python Fraction experiment on 221 coefficients and inverse coefficients PASS: inverse L1 numerator 73197024329532704704, max residual L1 numerator 873608409741845611 at j=22; output SHA256 23ff5a568e99ebd7930b3f2834c46a5748a636f8bd69c17ea799a33ff8a44bc1. Data equality and finite integer inequalities remain unverified in Lean. No native_decide; no new zero-free region. FV-014-24 archive COMPLETE D-102; RH OPEN.


FV-014-25 accepted at eafaa9bbe41ba593c3f3205654e3c81b8a05c0d0, audited closure 54070, zero unresolved inside. New direct occurrence counts 42,41,62,119,126,60,167,149,210,140,214,259,165,172. 73 unresolved outside audited closure; every immediate source ends ._cstage2. Full list retained in proof-term audit. Integer grid embedding plus FV-014-24 -> full rounded coefficient enclosure; integer residual/mass -> conditional certificate. Finite table certification OPEN.


FV-014-26: odd integer weight identities + integer numerator cast -> exact rational ratio -> normalizedLogRat and calibrationLogRat equality -> integer certificate interface + five pilots. D-106 (2026-12-04): 014Z-B1 integer logarithm evaluator PAPER-PROVED; FV-014-26 PENDING, 11 candidates, 415 targets, 404 accepted. C=lcm(1,3,...,31)=4512611027925. Exact integer numerator S(a,b)=sum_{j<16} 2*(C/(2j+1))*a^(2j+1)*b^(31-(2j+1)), denominator C*b^31. General rational equivalence to normalizedLogRat and calibrationLogRat, integer certificate interface and five pilot numerator/denominator equalities submitted. Independent Python Fraction test 128/128 normalized and full dyadic log identities PASS; JSON SHA256 915c3cad329985cefa2ed9177eed93a69616d797b65c61a8af31e299306294eb; max numerator 84 and denominator 88 decimal digits. No approximation error added. Full 128-row finite data not yet Lean-certified; pilot computational cost to be tested, no local Lean build. Next certify all 128 rows in bounded blocks, then avoid rational expansion in initial exponential and subsequent coefficient generation. No new zero-free region. Concurrent main update from independent LV-001 was checked to change only local-verification/ and all records preserved; no force push. RH OPEN.

D-107 (2026-12-04): FV-014-26 FORMAL-VERIFIED at ef2fb681d87e818ad4c899c7ea4bb2644454e7c7; strict run 47241767441 job 144734401667 PASS; dependency run 47241811755 extract job 144734503815 and validate job 144739901115 PASS. All 415 expected names passed the exact axiom allowlist; 415 audited roots, 1198 project roots, 54578 module-reachable records, 54097 audited kernel declarations, 2063960 edge occurrences, no missing roots or unresolved references within audited closure. Allowed axioms only propext, Classical.choice, Quot.sound. Module-wide unresolved references outside closure explicitly retained in diagnostic. The eleven candidates accepted, including all five pilot pairs and general equality. Initial failed runs 47239062040/47239062035 repaired at 3d63ed08790b9351cb236f26918b76f162d2e5e2: cast goal closed by rfl, redundant tactics removed, no statement or gate change. Manual workflow dispatch tested current main including LV-001 documentation only. No independent local Lean rebuild or ZIP graph traversal in this conversation; verification grounded in GitHub logs and artifact metadata. No new zero-free region. RH OPEN.

D-108 (2026-12-04): FV-014-26 external archive COMPLETE by matching Google Drive size and reported SHA256 against original GitHub metadata; not independently rehashed from downloaded bytes. Folder https://drive.google.com/drive/folders/1Pqwbz4vb4L3WVReXh5Te6lfik-MrpmZG. Graph artifact 15792342046 / Drive file 1BZ5yvsUSkJmrcHRco2JunxgvFD5VDfeA, 11937935 bytes, d43d020b4196e5e9ba4bb1048a82e261861812c6ee8118167bc0f60124a0bf5d; validation artifact 15793145647 / Drive file 1GfKg7Sx-hralyLkzKAi8fXZyyjvxRAWG, 21144 bytes, 44ad6e4ab147eb189b4ef5f2a096adaa221d097631307611c5998e7e2aa74d61. No Drive writes.

D-109 (2026-12-04): 014Z-B2 PAPER-PROVED / FV-014-27 PENDING: 18 candidate declarations, 433 targets, 415 accepted. New LogTable.lean contains 128 raw integer numerator/denominator pairs, generated by the exact sum formula from D-106 and reproducible via scripts/check-log-014z.py. Sixteen blocks of eight indices prove both integer equalities using closed norm_num calculations and kernel decidable Nat.log values; aggregate certificate covers exactly 1<=n<=128; calibration_log_table_eq uses D-107's verified integer certificate and log2 pilot to prove equality of the stored evaluator and calibrationLogRat. No compiler trust shortcut, new assumptions, or relaxed lint. Increased heartbeat/recursion budget scoped to block proofs only. Outside domain table default is not certified. No local Lean build; block performance and elaboration remain pending. Subsequent work: exploit certified lookup for initial rounded exponentials and coefficient generation. No new zero-free region. RH OPEN.

D-110 (2026-12-04): FV-014-27 FORMAL-VERIFIED at 22d0de29a354aefe5c29c07a3e0791d5c26ba8e8; strict run 47293454679/job 144907173855 PASS (433 exact explicit names, no missing, duplicates or unexpected; all allowed axioms); dependency run 47293454638/extract 144907173206, validate 144911717215 PASS. 433 audited roots, 1998 project roots, 56151 module-reachable records, 54148 audited kernel declarations, 2070145 edge occurrences, zero missing roots or unresolved references inside audited closure. 834 module-wide unresolved references outside proof closure retained in diagnostic; not independently classified here. Sixteen blocks certify all 128 pairs, aggregate certificate and exact table equality accepted. Verification grounded in CI logs, not independent local build or graph traversal. Intervening changes only local-verification/; RH OPEN.

D-111 (2026-12-04): FV-014-27 external archive COMPLETE by matching Drive sizes and reported SHA256 with GitHub artifact metadata, not local ZIP rehash. Folder https://drive.google.com/drive/folders/1d2iHZIF-vDPX5vowApwrky-zW423k5UT; graph artifact 15821332491 / Drive 1Pu33Z0MNtXIY_jP3h8XXI379dCKRiq5i, 11990359 bytes, dfafdea7685fa65d870a61ace57e924c0b7b00e500a5872fedd6b531a3b7a755; validation artifact 15821362104 / Drive 15H9fJn0rL9Umt8FAnM6xqhk1DvX8VPEv, 36796 bytes, 6714b84d7c4d589664074c2a2b04111bdd9d75dfe18bd2236cf0f635f9a8757f. No Drive writes.

D-112 (2026-12-04): 014Z-B3a PAPER-PROVED / FV-014-28 PENDING; 11 candidate declarations, 444 targets, 433 accepted. For Gaussian numerator a and nonzero integer b, S0=1, S_(m+1)=(m+1)b S_m+a^(m+1), T_m=m! b^m. Exact integer recurrence decodes to rcTaylor(a/b,m+1), in particular m=23 for existing 24-term Taylor. The certified log table supplies common numerator P=k*P2*Q+Q2*N and positive denominator B=512*Q2*Q, with actual argument (-5P,-56P)/B. Integer interval inequalities g*T<=10^18*S<(g+1)*T certify signed floor without rational normalization. Conditional exact initial grid interface and signed non-real pilot (-1,-2)/4 included; no new rounding error. Exact BigInt experiment on all 128 actual arguments compared recurrence with explicit sum, checked all 256 initial floors and 1792 square floors; max denominator 2725 decimal digits; example n=127 initial (823021600299124058,-482037704884348190), final (635521737725229,2257816086952463). Independent Python reproduction script scripts/check-exp-014z.py includes original Fraction Taylor cross-check; not executed here. Full actual 128-row Taylor and seven-square data not Lean-certified; next stage use bounded integer quotient certificates and test kernel performance. No new zero-free region. No local Lean build, no new assumptions or relaxed gates. Preserve current local-verification changes. RH OPEN.

D-113 (2026-12-04): FV-014-28 FORMAL-VERIFIED at 7a566df5b874a0faacc57ec06f03fc7525df8843; strict run 47298687985/job 144924485899 PASS (444 exact names; no missing/duplicate/unexpected reports; all allowed axioms); dependency run 47298687964/extract 144924485885, validate 144928493734 PASS. 444 audited roots, 2072 project roots, 56233 module-reachable records, 54173 audited kernel declarations, 2072289 edge occurrences, zero missing roots or unresolved references in audited closure. 841 unresolved outside closure retained, seven new not independently classified here. Eleven accepted declarations establish general integer Taylor recurrence, signed floor certificates, actual argument connection and signed non-real pilot. No independent local Lean rebuild or ZIP traversal here. RH OPEN.

D-114 (2026-12-04): FV-014-28 archive COMPLETE by matching Drive sizes and reported SHA256 with GitHub metadata, not independent local ZIP rehash. Folder https://drive.google.com/drive/folders/1MhO0xxb0G7K4tS46CN_HSNb05m9fqOxJ; graph artifact 15824005673 / Drive 1xGQW1Pd3pHY_lj-9CJg0B57YkLKd1oCc, 12005953 bytes, 3b0a87a12da26a16c6c94fbc26dd75a964697d37a9da44683c1ff991dd145890; validation artifact 15822434935 / Drive 17uxBEvAJz58mfXrxwnIjr_kp-MDZwHOh, 38145 bytes, c5d89a2ccbba17c904a53d35a22dd73ae0c5e313ae59910bbbe64503633f5e00. No Drive writes.

D-115 (2026-12-04): 014Z-B3b PAPER-PROVED / FV-014-29 PENDING; 11 candidates, 455 targets, 444 accepted. For integer pair (u,v) and D=10^18, rounded complex square is exactly ((u^2-v^2) div D,(2uv) div D) decoded on the same grid; use Rat.floor_intCast_div_natCast and FV-014-28 integer pair multiplication, prove repeated squares by induction for arbitrary k. Transfer an initial Taylor grid certificate through seven squares to calibrationDirichletRat and its existing sharp analytic error 2/10^13. Four actual-row candidates n=1,2,127,128 check Nat.log via dyadic inequalities and logTablePair via definitional equality; then four closed integer floor inequalities and seven integer squares. Pilot denominators 1222,1437,2634,2725 decimal digits, scoped resource limits 4096 recursion/5000000 heartbeats; performance unverified. Independent BigInt computation read actual 128 pairs from LogTable.lean, checked 256 initial floor and 1792 square floor inequalities. Separate Python Fraction experiment reconstructed logs by the integer formula, evaluated all 128 rational Taylor polynomials and verified all 896 rational/integer square identities. Compact JSON rows with trailing LF SHA256 211fe1c56f4f9ad75c634f93a0fa663a1ac616d7609533929411e123f2ef4628. All four pilots match across computations. Full 128-row formal exponential certification deferred until pilot resource behavior is known; no local Lean build. No new approximation error, new axioms, relaxed lint or zero-free region. Concurrent local-verification-only changes preserved. RH OPEN.

D-116 (2026-12-04): FV-014-29 FORMAL-VERIFIED at adfc381fb8724ded9d33c84ba36ce36814ac0cc1; strict run 47304001406/job 144942287275 PASS (455 exact names, no missing/duplicate/unexpected reports, all permitted axioms); dependency run 47304001295/extract 144942287176, validate 144946629071 PASS. 455 audited roots, 2104 project roots, 56284 module-reachable records, 54204 audited kernel declarations, 2074079 edges, 55398 edge sources, zero missing roots or unresolved references in audited closure. 843 unresolved outside closure retained, two new not independently classified. All four actual exponential pilots accepted. CI evidence only; no local rebuild or graph traversal here. RH OPEN.

D-117 (2026-12-04): user explicitly authorizes continuation without waiting for external archive of FV-014-29. Archive remains PENDING (not verified). Preserve artifact references: graph 15826341221, 12015187 bytes, SHA256 a2464232d2bf46e8207902caf48d9ad9133306629c35bbc17fb63604e0b2e897; validation 15824783865, 38900 bytes, SHA256 b9bb12cf54b8f3705515f041b5ba5c7d5f6f1a6fc5a03e67b0ae9a0b7a4f162b; both expire 2027-03-04. No Drive read/write or assumption of completion. Formal acceptance and external preservation remain distinct.

D-118 (2026-12-04): 014Z-B3c / FV-014-30 PENDING. Full final exponential table expTablePair (128 entries) and calibrationExpTable exact rational decoding; 128 internal row proofs (124 new numerical checks, four reuse accepted pilots), 16 explicit audited blocks of eight rows, aggregate exact equality and sharp analytic enclosure, 18 new explicit targets, 473 total / 455 accepted. Each row uses the actual previously certified log data, dyadic inequalities, four signed integer initial Taylor floor inequalities, seven integer squares, and a definitional table lookup; private row lemmas are reachable from audited block roots, not independent explicit audit names. Each row has the same scoped 4096 recursion/5000000 heartbeat limits as accepted pilots, no global relaxation. Independent BigInt run checked 128 exact stored log pairs against integer formula, 256 initial and 1792 square floor inequalities; Python Fraction reconstruction executed separately on 128 rows, compact JSON with trailing LF 13458 bytes, SHA256 211fe1c56f4f9ad75c634f93a0fa663a1ac616d7609533929411e123f2ef4628, both serializations FNV1a64 d32cfcac9e283c5b. New reproducibility script scripts/check-exp-table-014z.py checks actual Lean table against independent rational algorithm (script itself not yet run against committed source). No local Lean build; table acceptance pending; no new zero exclusion. Current local-verification-only commit preserved. Next: exact integer recurrence for rounded Dirichlet coefficients and sum, then EM grid and residual; RH OPEN.

D-119 (2026-12-04): FV-014-29 archive COMPLETE by matching reported Drive and GitHub metadata (not independent ZIP rehash), graph Drive 1FWG54AlJdRkRPFlVkFlnmmn_b7yvbkDj 12015187 bytes a2464232d2bf46e8207902caf48d9ad9133306629c35bbc17fb63604e0b2e897; validation Drive 1xMfXupc7lUlejordgIl7iypULd8ccZ1W 38900 bytes b9bb12cf54b8f3705515f041b5ba5c7d5f6f1a6fc5a03e67b0ae9a0b7a4f162b. Folder https://drive.google.com/drive/folders/1p-U747YXpGvZLXM6F1_bcu93bheOlHU-. User reorganized archive; new active root https://drive.google.com/drive/folders/1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG; observed FV-014-01..29 present (historical contents not independently re-audited). Earlier individual folder links retained. No Drive writes.

D-120 (2026-12-04): FV-014-30 FORMAL-VERIFIED at 74b4e00df139ac4f23d21e9119ec00205923bc5d, strict run 47308045820/job 144955984119 PASS (473 exact explicit names, all allowed axioms, no missing/duplicate/unexpected reports); dependency run 47308045802/extract 144955983199, validate 144960849908 PASS. 473 audited roots, 2918 project roots, 57741 module-reachable records, 54368 audited kernel declarations, 2089389 edge occurrences, 56212 edge sources, zero missing roots/unresolved inside audited closure. 1486 outside closure retained (643 new not independently classified). All 128 exponential rows and sharp error 2/10^13 accepted. External archive PENDING: graph artifact 15827313187, 12127452 bytes, SHA256 f0f93a1721ad7b7ba93470e324b20f6674b71f549453d882b4d38e3dbf891944; validation 15828542282, 55318 bytes, SHA256 1d11735a10954266556dac62308313dedc73949125e4a765344b264fc1288123; both expire 2027-03-04. Continue under D-117. No independent local Lean rebuild or graph traversal here.

D-121 (2026-12-04): 014Z-B4a / FV-014-31 PENDING. 18 new explicit targets, 491 total / 473 accepted. Integer recurrence for grid coefficient (u,v), y=p/q, q positive: next coordinates floor(-p*u/(q*(j+1))) and floor(-p*v/(q*(j+1))); exact equality by cancellation of grid scale and rational floor lemma, induction for arbitrary j, using certified full log ratio and exponential table for n=1..128. Integer sum over m<=128 exactly matches existing rational sum, retains existing coefficient bound 2500/10^15 and 127-term sum bound 317500/10^15. Four numeric pilots (1,220),(2,1),(127,3),(128,220). Independent Python Fraction reconstruction executed for 28288 complex coefficients and 221 sums; independent BigInt using actual stored tables checked 56320 signed floor inequalities (28160 recurrence steps). Compact JSON 244925 bytes, SHA256 a9465d4cc395c75a3bb496909eec1612bbe824c3dfdf5bacdf1ce95ad40c498d (Python), matching FNV1a64 1db720865b070d79; j=0 sum (429187281542855109,-4145624274083340), j=1 sum (384055048034459996,23411544953085150), j=220 sum (0,0). Reproduction script added (not yet executed as committed file). Full numerical sum table not formally certified; next: efficient sum table and pole/Bernoulli contributions. No local Lean build, new error, new axioms or relaxed lint. RH OPEN.

D-122 (2026-12-04): FV-014-30 archive COMPLETE by matching Drive metadata to GitHub artifacts from verified commit 74b4e00df139ac4f23d21e9119ec00205923bc5d, not an independent local ZIP rehash. Folder https://drive.google.com/drive/folders/1T2YWmOs-5q9whMao8-q6XBZ0G3GofDTn under active root 1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG. Graph Drive 1ApSiBql5kxEYu-57ua86ZHR_o7-5uPd4, artifact 15827313187, 12127452 bytes, SHA256 f0f93a1721ad7b7ba93470e324b20f6674b71f549453d882b4d38e3dbf891944; validation Drive 108QRbYWEsrr-mYxNkBPbWGWJBERKfIHQ, artifact 15828542282, 55318 bytes, SHA256 1d11735a10954266556dac62308313dedc73949125e4a765344b264fc1288123. No Drive writes.

D-123 (2026-12-04): FV-014-31 FORMAL-VERIFIED at f5564a95a2c7182d9f18ee76403d9e694635b08f, strict run 47315228787/job 144980441043 PASS (491 exact explicit names, all allowed axioms, no missing/duplicate/unexpected reports); dependency run 47315228755/extract 144980440960, validate 144985605775 PASS. 491 audited roots, 2987 project roots, 57813 module-reachable records, 54398 audited kernel declarations, 2091733 edges, 56281 edge sources, zero missing roots/unresolved inside audited closure. 1489 unresolved outside closure retained (three new not independently classified). All 18 new declarations accepted, including recurrence and sum equality for arbitrary degree and four pilots. Archive PENDING under D-117: graph artifact 15829864499, 12142731 bytes, SHA256 76dac5acb9e4990af3114d3fddb6e697cdbb5e5e019f4fac3415d5896cf9a8b1; validation 15831910835, 56513 bytes, SHA256 e0ad9b4322a14e3864baf42ce18e0e46ff5e4e898affaded5fa70d12dd5db5dd; both expire 2027-03-04. No Drive action or local Lean rebuild. Intervening commit d6d1a355 preserves owner-approved VA/LV policy and is included without modification. M2 computational infrastructure; no new LV now; not an independent anti-compensation result.

D-124 (2026-12-04): 014Z-B4b / FV-014-32 PENDING. Investigate exact absorbing rounded tail rather than certifying 221 large sums independently. BigInt recomputation of actual stored log/exp pairs across all 128 rows through j=220 found maximum first-zero index 31, attained in 21 rows; 56320 signed floor inequalities checked; sum last nonzero index 30, sum at j=30=(-16,-5). Repeat computation through j=31 checked 7936 signed floor inequalities; witness row n=100 at j=30=(0,-1) nonzero. Establish general zero absorption, 128 private row certificates at 31, 16 audited blocks, aggregate zero at 31, universal tail j>=31 by induction, sum zero for m<=128 and analytic sum tail enclosure, plus nonzero row witness at 30. 23 new explicit targets, 514 total / 491 accepted; private rows included in audited dependency closure. Existing resource limits scoped per row, unchanged global gates. Only rounded computational coefficients vanish; true analytic coefficients and EM pole/correction need not vanish. This reduces nontrivial Dirichlet sum entries from 221 to 31 (190 automatic zeros); full low-degree sums and corrections still pending. M2 computational checkpoint, no new LV under owner-approved milestone policy; no new zero exclusion, no evidence of independent high-height anti-compensation. No local Lean build or new axioms. RH OPEN.

D-125 (2026-12-04): FV-014-31 archive COMPLETE, independently rechecked reported GitHub and Google Drive metadata in the resumed session, not a local ZIP byte rehash. Folder https://drive.google.com/drive/folders/1ohlHiOOKlRbSdAydLyuhY3l3dooi8jRk is a direct child of active root 1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG. Both ZIPs are direct children of the FV folder; names, sizes and SHA256 metadata match artifacts of dependency run 47315228755 at f5564a95a2c7182d9f18ee76403d9e694635b08f. Graph artifact 15829864499, Drive 1lco6k0XIypbmGf_JjM0LD92WbbIE4kJa, 12142731 bytes, SHA256 76dac5acb9e4990af3114d3fddb6e697cdbb5e5e019f4fac3415d5896cf9a8b1; validation artifact 15831910835, Drive 1Fwm0nrU7PEV75m_sv6GEkHHBK-tdmCnW, 56513 bytes, SHA256 e0ad9b4322a14e3864baf42ce18e0e46ff5e4e898affaded5fa70d12dd5db5dd. No Drive writes. Formal acceptance remains D-123; outside-closure references remain diagnostic.

FV-014-32 attempt 1 FAILED at 1812abcdce5792b6477d2da123bc105f141d4a12: strict run 47319134363/job 144993768453 and dependency run 47319134411/extract 144993768682 (validate 144998359227 skipped). Both actual build logs report DirichletTail.lean:1798:14 unsolved goal gridAdd (0,0) (0,0) = (0,0) after the inductive rewrites. The other 21/23 explicit new declarations report only allowed axioms; grid_dirichlet_sum_zero_tail and dependent dirichlet_sum_tail_enclosure report sorryAx in failed elaboration. No artifacts from either failed run. Fix: close the residual definitional equality with rfl after the existing rw, using gridAdd's actual definition (coordinatewise Int addition). No changes to theorem statements, numerical tables, explicit targets, imports, CI gates, scoped resource limits, Lean or Mathlib. Recomputed using BigInt from actual stored LogTable and ExponentialTable pairs and IntegerTaylor full-log constants: 128 rows, 221 degrees, 56320 signed floor inequalities, first-zero maximum 31 attained by 21 rows, n=100 degree 30=(0,-1), 127-term sum degree 30=(-16,-5), degree 31=(0,0); canonical serialization 244925 bytes, FNV1a64 1db720865b070d79 matches prior record. SHA256 of that serialization not recomputed in this session. 491 accepted / 514 targets; corrected FV-014-32 pending exact CI and dependency audit, no local Lean build, no new LV or VA change, M2; RH OPEN. Do not advance formal acceptance until both gates pass.

D-126 (2026-12-04): FV-014-32 FORMAL-VERIFIED at f6f2cb4021800c8f3c082787cda86ed694415376. Strict run 47321611783/job 145002243693 PASS: 514 exact explicit names, no duplicate/missing/unexpected reports, allowlisted axioms only. Dependency run 47321611941/extract 145002261047, validate 145007526948 PASS: 514 audited roots, 3157 project roots, 57986 module-wide reachable records, 54570 audited kernel declarations, 2103224 edge occurrences, 56454 edge sources, zero missing roots/unresolved inside audited closure; 1489 unresolved outside closure retained (same count, not claimed individually reclassified). All 23 new targets accepted, including the universal absorbing rounded tail and 127-term analytic tail bound. Archive PENDING: graph artifact 15834666616, 12209790 bytes, SHA256 38eaa226c5edfa66038246547cb25855bdac194a4f2443497b66c48971888b10; validation 15835560883, 57663 bytes, SHA256 2beb7c88cf7432089c57076f38afbd2fef08a1b190c749882e59a0a324c0dcf1; expiry 2027-03-04. No local ZIP rehash or Lean rebuild; no new zero exclusion.

D-127 (2026-12-04): 014Z-B4c / FV-014-33 PENDING. Introduce finite forward row run (each next coefficient computed from previous), total list lookup, pointwise addition, and prefix accumulation. Prove lookup equivalence to existing gridCoefficient and gridDirichletSum for j<31, certify 16 cumulative prefixes (8 rows each, final 7), exact 127-term table and use accepted absorbing tail for all j>=31; retain analytic error 317500/10^15. Independent BigInt run on actual stored log and exponential pairs, full-log constants: 3937 complex coefficients in 127 rows, 3810 forward recurrence steps, 7620 signed floor inequalities checked; degree 30=(-16,-5). Exact 31-entry JSON with trailing LF: 876 bytes, FNV1a64 8e77f511eb56fd91. Forward arithmetic step count 3810 instead of 59055 for independent per-degree recurrence, theoretical reduction only, not a measured Lean runtime. 23 new explicit targets, 537 total / 514 accepted. Prefix computations use kernel decide, no native evaluation trust or global resource change. No local Lean build; pending exact CI and dependency audit. M2; no LV-002, no new zero exclusion, independent anti-compensation remains OPEN. Next: pole and Bernoulli correction contributions after table acceptance.

FV-014-33 attempt 1 FAILED at fb2170a30daf5be446cf5aaa589f1626f63a2fb8: strict run 47348124999/job 145093118909 and dependency run 47348125020/extract 145093097425 (validate 145097713097 skipped). Both logs show 16 unsolved goals in the first calc equality of each prefix certificate, beginning at 113:2424 and ending at 739:4068. After simp only, the goal compares identical row expressions except explicit Nat-to-Int casts of concrete dyadic exponents on the left versus Int numerals on the right (e.g. ↑1 versus 1). The four general equivalence lemmas report only allowed axioms; the 16 prefixes and three downstream table lemmas report sorryAx in failed elaboration. Remove the unnecessary intermediate calc equality in each prefix: change directly to the nested row-add expression equaling the stored prefix data, simp only with the same prior prefix and concrete log/exp facts, then decide on the resulting closed integer/list equality. This follows the previously accepted concrete row pilot proof pattern, not a change of algorithm or theorem statement. Independent BigInt recomputation from actual committed log/exp data and constants checked 7620 signed floor inequalities and matched every stored prefix (16*31=496 complex entries) plus 31 final table entries; FNV1a64 8e77f511eb56fd91, 876 bytes unchanged. No new numeric values, definitions, imports, explicit audit targets, resource limits, toolchain or workflow changes. 514 accepted / 537 targets; retry PENDING; no local Lean build, no new LV, no zero exclusion. RH OPEN.

D-128 (2026-12-04): FV-014-32 archive COMPLETE. Direct folder 10Q2RA24Hf1Onfx8l9OL6z1f61Yab4qzj under active root 1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG; graph Drive 15ZDxiRX_mkgSMDuGZs1g-dkA5RAXQ_ed, 12209790 bytes SHA256 38eaa226c5edfa66038246547cb25855bdac194a4f2443497b66c48971888b10, validation Drive 1K6zNNaiSv1oYCSwLnKgL1lE7HAaEzqgl, 57663 bytes SHA256 2beb7c88cf7432089c57076f38afbd2fef08a1b190c749882e59a0a324c0dcf1; names, sizes, parents and service SHA256 metadata match D-126 GitHub artifacts. No Drive writes or local ZIP byte rehash.

D-129 (2026-12-04): FV-014-33 FORMAL-VERIFIED at 768ca93e864c033229d9e43213c189b6f1c4b792. Strict run 47350241720/job 145100431986 PASS: 537 exact explicit names; no duplicates, missing or unexpected reports, allowed axioms only. Dependency run 47350241539/extract 145100431959/validate 145106536392 PASS: 537 audited roots, 3409 project roots, 58397 module-wide records, 54610 audited kernel declarations, 2106668 edge occurrences, 56706 edge sources, zero missing audited roots and zero unresolved within closure. Outside closure diagnostic references 1648 (+159), retained, not individually classified here. All 23 new targets accepted, exact 31-entry table with universal rounded tail and analytic error. Archive PENDING: graph artifact 15850476798, 12236763 bytes SHA256 d7ec73eccf551eda3e76d171d6ad611b29eb8a50ef2b2771ddf171749ad821e6; validation artifact 15848868785, 63211 bytes SHA256 bb2cc0582e2de38712476a0a02c78ef5f244612383c69be6d46445642c8bdf52; expiry 2027-03-04. No local Lean rebuild.

D-130 (2026-12-04): 014Z-B5a / FV-014-34 PENDING. Certify n=128 input row (31 stored entries, degree 30 zero) using actual tables and forward row lemma; universal input equivalence and tail. Prove bounded partial convolution with at most 31 terms and geometric shift recurrence, exact pole ratio (-148,8288)/156850, exact recurrence P_j = I*A_j + r*P_(j-1) before scaling by 128, no intermediate rounding; prove equivalence to accepted pole correction and preserve analytic error 4/10^11. Four gridEncode pilots j=0,1,30,31. Independent BigInt calculation from committed n=128 log/exp pairs and constants: 62 floor inequalities for row through degree 31, 221 pole coefficients checked by equality of integer numerator recurrence and direct finite convolution, 442 signed floor inequalities. Exact common denominator before scaling 10^18*3137*156850^j; integer recurrence N_j=(4,-224)*A_j*156850^j+(-148,8288)*N_(j-1), N_(-1)=0. Pole-only grid JSON 2204 bytes (LF), FNV1a64 3d7009f811e7f08a; j0 (19823671875714469,-7605211060061762), j30 (-2,-2), j31 (0,-1), j220 (-1,-1). Only four pilot grid values targeted now; full integer recurrence/table certificate pending. Never sum separately floored pole and Bernoulli values as a substitute for floor of the exact combined EM coefficient. 18 new explicit targets, 555 total / 537 accepted. No change to trust settings, toolchain, global resource limits, LV or VA. No local Lean build; M2, no new zero exclusion, independent high-height anti-compensation OPEN. RH OPEN.

D-131 (2026-12-04): FV-014-33 archive COMPLETE; direct folder 14op8eW7_TYiruFvTcxE7yD6kjybTBOK9 under active root 1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG. Graph Drive 1w53xnZZxGj_AitlU5lKODWBCT84uv1cW, 12236763 bytes, SHA256 d7ec73eccf551eda3e76d171d6ad611b29eb8a50ef2b2771ddf171749ad821e6; validation Drive 1FXDhIce4vgdBO9DInJ16xzxTsNHSgspT, 63211 bytes, SHA256 bb2cc0582e2de38712476a0a02c78ef5f244612383c69be6d46445642c8bdf52. Verified service metadata names, sizes, hashes and parents against D-129. No Drive writes or local ZIP rehash.

D-132 (2026-12-04): FV-014-34 attempt 1 FAILED at 63d5e3622739808bf3f28130dc2c74c4bc5879db. Strict 47354492089/job 145115289346 and dependency 47354492225/extract 145115289694 (validate 145120762845 skipped). Six errors: PoleFast.lean:53 base-case rfl cannot reduce min 0 L for variable L; :78 rational equality decide stuck; :151,:157,:163,:169 gridEncode rational-floor decide stuck. Eleven of 18 new targets report allowed axioms; seven report sorryAx in failed elaboration (cutoff, bounded equivalence, ratio, four pilots). Core geometric recurrence, fast equivalence and analytic enclosure built with allowed axioms. Fix zero case using min_eq_left (Nat.zero_le L), ratio using Prod.ext and norm_num. Bring forward exact Gaussian-integer representation planned for B5b: numerator recurrence, positive denominator D*3137*156850^j, exact inverse and rescaling, decode equivalence and scaled identity; six added explicit audit targets, 24 new / 561 total / 537 accepted. Replace all four failed rational-floor decisions by rewriting through integer decode and applying existing grid_encode_integer_certificate with kernel-decided signed integer inequalities. No original statement or data changes, no weakening of tests, no native evaluation, no resource-limit or trust changes. Recomputed from actual committed log/exp tables: 62 row inequalities, 31 stored row entries match, 221 exact numerator recurrence versus direct convolution matches, 442 signed floor inequalities checked including D factor, four pilot values match, FNV1a64 3d7009f811e7f08a unchanged. Full finite pole table formal certificate still pending; no local Lean build, no LV/VA change, M2, no new zero exclusion. RH OPEN.

D-133 (2026-12-04): FV-014-34 FORMAL-VERIFIED at 047404c2269443ab4e7490b3df8395f1742828da. Strict run 47357744792/job 145126702626 PASS: 561 exact explicit names, no duplicates, missing or unexpected reports; allowlisted axioms only. Dependency run 47357744978/extract 145126704881/validate 145132420230 PASS: 561 audited roots, 3662 project roots, 58818 module-wide reachable records, 54656 audited kernel declarations, 2110370 edge occurrences, 56959 edge sources, zero missing roots and unresolved inside audited closure, 1816 outside-closure references (+168) retained without individual reclassification. All 24 new targets accepted, including exact pole recurrence, Gaussian numerator decode and four signed floor pilots. Archive PENDING: graph artifact 15853367381, 12266256 bytes, SHA256 8087e6448435a1b828465e7f64ebe2b8e5dcd83ef514d47dd6325f7cc787e036; validation artifact 15851324807, 69123 bytes, SHA256 196a4e45da888c909318e4cf2e79713f0c57e5a814a2459fcabec44429c9be92, expiry 2027-03-04. No local Lean rebuild or ZIP rehash.

D-134 (2026-12-04): 014Z-B5b / FV-014-35 PENDING. Complete pole-only grid table for degrees 0..220. General positive-denominator rational-floor to signed integer division lemma, grid decode, forward exact numerator/power block evaluator and lookup theorem; 28 blocks of at most 8 coefficients, 28 private exact numerator checkpoints at degrees 0,8,...,216 and 28 private block-run equalities, each subsequent checkpoint expands only 8 recurrence steps from prior checkpoint; 28 audited block theorems and global equivalence to gridEncode of the original calibrationPoleCorrectionRat for j<221. Independent BigInt recomputation from actual log/exp tables and constants, 62 row floor inequalities, stored n=128 row 31/31 match, 221 exact numerator comparisons against direct finite convolution, 442 signed floor inequalities; pole-only table serialization 2204 bytes (LF), FNV1a64 3d7009f811e7f08a unchanged. 32 new explicit targets, 593 total / 561 accepted. Do not use separately floored pole contribution as exact combined EM floor: retain exact pole numerator/denominator for later combination with Bernoulli and Dirichlet. Next: exact Bernoulli polynomial/convolution and combined EM grid certificate. No native evaluation, no changes to global limits or trust settings, no local Lean build, no new LV/VA; M2, no zero exclusion, independent anti-compensation remains OPEN. RH OPEN.

D-135 (2026-12-04): FV-014-34 archive COMPLETE. Direct folder 1CPWEuYT1ye3Ce7sEgDjgkW9hrNUSFHL2 under active root 1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG. Graph Drive 1BpH1hSWj6pJqanhNes82pNLTUvKT2TtL, 12266256 bytes SHA256 8087e6448435a1b828465e7f64ebe2b8e5dcd83ef514d47dd6325f7cc787e036; validation Drive 1Z-u-RkUr2OmdVhBrWSIKlTVoHk6HdRTN, 69123 bytes SHA256 196a4e45da888c909318e4cf2e79713f0c57e5a814a2459fcabec44429c9be92. Verified names, sizes, service hashes and parent metadata against D-133. No Drive writes or local ZIP rehash.

FV-014-35 attempt 1 FAILED at cd75837c052f260e2b0159cbdeb8e8568bc5c001: strict 47362613981/job 145143897890 and dependency 47362614089/extract 145143898623 (validate 145148948625 skipped). Both actual logs report exactly 56 linter.unnecessarySeqFocus errors in PoleGridTable.lean, no other source proof error: line 15 norm_num <;> ring and 55 checkpoint/block-run rewrites followed by <;> decide (lines 83..731). All 32 new explicit axiom reports contain only allowlisted axioms, no sorryAx; this is preliminary elaboration evidence, not full acceptance because strict build failed. Correct precisely these 56 occurrences to separate sequential tactics. Retain the 28 interval_cases j <;> decide multi-goal tactics, all definitions, theorem statements, checkpoint constants and 221-entry table, exact 593-target audit, warningAsError, linter configuration, resource limits, toolchain and trust policy. No numeric data changes or local Lean rebuild. Retry PENDING; 561 accepted / 593 targeted, no new LV/VA or zero exclusion. RH OPEN.

D-136 (2026-12-04): FV-014-35 FORMAL-VERIFIED at d5e630c668a2f7523f5f5090b8128b68e3cbd11b. Strict run 47365971561/job 145155722486 PASS: 593 exact explicit names, no duplicates/missing/unexpected reports, allowlisted axioms only. Dependency run 47365971524/extract 145155722788/validate 145163719893 PASS: 593 audited roots, 4231 project roots, 59747 module-wide records, 54840 audited kernel declarations, 2124398 edges, 57528 edge sources, zero missing roots and unresolved within closure, 2176 outside closure (+360) retained without individual classification. All 32 targets accepted, complete 221-degree pole grid table. Archive PENDING: graph 15858167977, 12359108 bytes SHA256 8cb4be3050286ad5ed1c411b1db4c6e72f01ee284efd6acab24de7cb25d4b6c9; validation 15857818375, 81563 bytes SHA256 376c25722afa10151bc922c287defd113679d470285e42ead9d14570f3c6094f; expiry 2027-03-04. No local rebuild or ZIP rehash.

D-137 (2026-12-04): 014Z-B6a / FV-014-36 PENDING. Exact Gaussian-integer Bernoulli polynomial of degree 5, affine factors denominator 100, common denominator K=30240*128^5*100^5=10390384882483200000000000; integer scale K/2=5195192441241600000000000, K/(12*128*100)=67645734912000000000, -K/(720*128^3*100^3)=-6881280000, quintic numerator unscaled. Prove reusable fixed-denominator convolution decode, affine/product decode, exact common-denominator identity, embedding injectivity, rational zero tail, finite table equality for all j and actual analytic Bernoulli series cast. Six numerator pairs (5203657204807198251953125,94721546988445234375000), (5008707307740819531250,-963674657925000000), (-25538308770875000,-158391053471000000), (-2795994440470000,3687538400000), (48728186000,209906032000), (2219006624,0). Independent BigInt polynomial multiplication and separately normalized exact rational polynomial multiplication matched all 12 coordinates; independent 36-coefficient convolution of stored n=128 row with polynomial compared using exact normalized rational direct convolution (72 coordinates, all matched, last coefficient zero because input degree 30 is zero). These correction convolution comparisons are external only, not yet formally certified. Numerator table canonical JSON LF 216 bytes, FNV1a64 dca12f7ad5f63b5a. No separately rounded Bernoulli/pole contributions added to exact combined EM grid. 15 new audited targets, 608 total / 593 accepted. Next B6b exact correction convolution and combined EM grid. No global resource or trust changes, no local Lean build or LV/VA change; M2, no new zero exclusion, independent anti-compensation OPEN. RH OPEN.

D-138 (2026-12-04): FV-014-35 archive COMPLETE. Direct folder 16d9bleSdQq0MZSkPZe_1zQ-aflfgohg9 under active root 1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG. Graph Drive 1HXxG3--0g7rPnV6J7wWgJ5nab43P-fG-, 12359108 bytes SHA256 8cb4be3050286ad5ed1c411b1db4c6e72f01ee284efd6acab24de7cb25d4b6c9; validation Drive 16B3LgKLXWu54ZUp81dweIICHmmGSqKk5, 81563 bytes SHA256 376c25722afa10151bc922c287defd113679d470285e42ead9d14570f3c6094f. Verified names, sizes, service hashes and parent metadata against D-136. No Drive writes or local ZIP rehash.

D-139 (2026-12-04): FV-014-36 FORMAL-VERIFIED at 4e49296c13158d53386950064d50180ccced5bea. Strict 47370789687/job 145172813268 PASS: 608 exact explicit names, no duplicates/missing/unexpected reports, allowlisted axioms only. Dependency 47370789694/extract 145172812388/validate 145180495974 PASS: 608 audited roots, 4342 project roots, 59894 module-wide records, 54870 audited kernel declarations, 2126256 edge occurrences, 57639 edge sources, zero missing roots/unresolved inside closure; 2212 outside closure (+36) retained without individual reclassification. All 15 new targets accepted, exact Bernoulli polynomial six numerator pairs, universal rational zero tail and convolution decode. Archive PENDING: graph artifact 15860735826, 12372821 bytes SHA256 65525983afd5100a6c40dd56adce28c026cbbbb6a8be41cd869e03b296f84e6e; validation artifact 15861190240, 84102 bytes SHA256 179b1fa05671ba831d014af95a5a1509fa1ff382eef17355fc65d1d72d14bd1f; expiry 2027-03-04. No local Lean rebuild.

D-140 (2026-12-04): 014Z-B6b / FV-014-37 PENDING. Exact Bernoulli correction numerator convolution of committed n=128 row (31 entries) and certified six Bernoulli numerator pairs, denominator D*K=10390384882483200000000000000000000000000000. Six six-degree kernel-decided blocks cover 0..35, universal zero tail j>=36 for the rounded-input rational correction only via accepted finite polynomial support, exact table decode for every j, preserve actual analytic coefficient enclosure 15000/10^15. Independent BigInt direct polynomial multiplication (186 products including zero entries) versus separately normalized rational convolution at all 221 degrees, 442 coordinate comparisons match, 185 degrees 36..220 zero; degree 35 zero as input degree 30 zero. Exact numerator JSON LF 2481 bytes, FNV1a64 f6bab64ad973b0e1, degree 0 (4326012086098400527734539323462949218750,11287806946290358184243510572541083984375), degree 34 (-4438013248,-6657019872), degree 35 (0,0). No rounding of pole or Bernoulli before combined EM floor. 11 new explicit targets, 619 total / 608 accepted. Next exact combined EM common denominator with certified Dirichlet sums and pole recurrence, then EM grid table. No local Lean build, global trust or resource change, LV/VA change or new zero exclusion. M2; independent anti-compensation OPEN; RH OPEN.

D-143 (2026-12-04): FV-014-37 FORMAL-VERIFIED at 9d0187287e907c440d85c3faed711e0cf9ce89fa. Strict run 47378685568/job 145200572324 PASS, 619 exact targets, no duplicate/missing/unexpected reports; allowed axioms only. Dependency run 47378685634/extract 145200572273/validate 145207184130 PASS: 619 audited roots, 4621 project roots, 60415 module reachable records, 54895 audited kernel declarations, 2128360 edge occurrences, 57918 edge sources; no missing roots or unresolved inside closure; 2454 outside closure (+242), retained without individual reclassification. All 11 new declarations accepted. Archive PENDING: graph 15862798016, 12393370 bytes SHA256 04b90b775521298285b3addcfe3843f7d6ddc9c693971e1560587fde46b2872a; validation 15861934661, 90858 bytes SHA256 2aa3f1bcc8ce19e0873e86b6c3ba912db4dde8c53b82bbfc390bdc0f0225d0c0; expiry 2027-03-04. No local rebuild.

D-144 (2026-12-04): 014Z-B7a / FV-014-38 PENDING. Exact combined EM bridge: D=10^18, K=bernoulliDenom, Q_j=3137*156850^j, W_j=K*Q_j*S_j+128*K*N_j+Q_j*C_j, E_j=W_j/(D*K*Q_j). Cancel D before signed floor; no premature rounding. Generic three-denominator identity, positivity, decode against actual calibrationEMCoeffRat, floor cancellation and exact calibrationEMGrid identity, four kernel-decided pilots 0,1,30,31. Independent BigInt Gaussian numerator recurrence versus normalized rational recurrence, with independently recomputed Bernoulli convolution, all 442 grid coordinates match across 221 degrees; all 221 Bernoulli pairs match stored data. Early separate rounding differs in 34 coordinates, demonstrating actual non-equivalence. Canonical grid JSON LF 1942 bytes FNV1a64 6b9ff10ceca5d09f. Samples j=0 (449427301045248112,-10664464898982484), j=1 (311766785803262816,47873160517891325), j=30 (-18,-7), j=31 (0,-1), j=34 (-1,-1), j=35 (0,-1), j=36 (0,0), j=220 (-1,-1). Full table external only; next B7b certify all 221 coefficients with blocked exact-state evaluator; then inverse grid and residual budget. 10 new targets, 629 total / 619 accepted. No global trust/resource change or local build, LV/VA change or new zero exclusion. M2; independent anti-compensation OPEN; RH OPEN.

D-148 (2026-12-04): FV-014-38 FORMAL-VERIFIED at 838bd0b60aeafe8ab1b38f156914780750daa846. Strict 47398183757/job 145269215485 PASS: 629 exact unique targets, no missing/duplicate/unexpected reports, allowlisted axioms only. Dependency 47398183557/extract 145269214976/validate 145275429754 PASS: 629 audited roots, 4653 project roots, 60448 module records, 54912 audited kernel declarations, 2129245 edges, 57950 edge sources, zero missing roots/unresolved inside closure; 2455 outside closure retained without individual reclassification. All ten new declarations accepted. Archive PENDING: graph 15873499547, 12398073 bytes SHA256 47312978d17a9a13aae1a18e87c8dc3df2bd634c837147c2b632914ddad2aaf5; validation 15877162529, 91610 bytes SHA256 6e3c5cb5705f622d085919abd5e3331d2f6490e105e1ebd997a2f84466852516; expiry 2027-03-04. No local rebuild.

D-149 (2026-12-04): 014Z-B7b / FV-014-39 PENDING. Exploit exact rational zero tails of Dirichlet sum (j>=31) and Bernoulli correction (j>=36): combined rational EM coefficient equals exact pole correction for j>=36, hence reuse certified pole grid for degrees 36..220 without new rounding. Store only 36 combined prefix pairs; five blocks 0..7,8..15,16..23,24..31,32..35 with five exact numerator checkpoints copied from accepted PoleGridTable proof pattern. Exact-state evaluator and universal indexed decode; full 221-degree table theorem and conditional certificate with first hypothesis discharged. Independently recomputed convolution and integer floor inequalities: 442/442 coordinates satisfy g* KQ <= W < (g+1)*KQ; 221/221 Bernoulli pairs agree, 185/185 tail pairs match accepted pole grid, canonical full JSON LF 1942 bytes FNV1a64 6b9ff10ceca5d09f matches D-144. Analytic coefficient tail not claimed zero. Ten new explicit targets, 639 total / 629 accepted; 65 imports and 65 unique strict report invocations, all matched. Next inverse table and residual/budget certification. No changes to global resources or trust settings, no local build or LV/VA change, no new zero exclusion. M2; independent anti-compensation OPEN; RH OPEN.

D-150 (2026-12-04): FV-014-39 FORMAL-VERIFIED at 58555bd5d407dd101eae990a4737a007195ce5ee. Strict 47402882289/job 145285688785 PASS: 639 exact unique reports, no missing/duplicate/unexpected declarations, allowed axioms only. Dependency 47402882352/extract 145285688458/validate 145292993424 PASS: 639 audited roots, 4893 project roots, 60856 module records, 54960 audited kernel declarations, 2133041 edges, 58190 edge sources, zero missing roots/unresolved inside closure; 2623 outside (+168), retained without individual reclassification. All ten targets accepted. Archive PENDING: graph 15878881924, 12426934 bytes SHA256 f0e71c132f0570ac627c4ba3b04892512e70af62a3657b50f72c6a4ed1d9aca3; validation 15880145877, 97139 bytes SHA256 8fe2e03458da8f55fbb19d127dc6576fc50d23db7319d62131a0b4ee775a3e97; expiry 2027-03-04. FV-014-38 archive not confirmed this turn.

D-151 (2026-12-04): 014Z-B8a / FV-014-40 PENDING. Generate candidate integer inverse B_0=floor_coord(D^2*conj(A_0)/|A_0|^2), B_j=floor_coord(-conj(A_0)*sum_{i=1}^j A_i B_{j-i}/|A_0|^2) for 1<=j<=220, D=10^18, exact signed floor. Independently recompute all 221 residual pairs by reversed-index direct integer convolution; 221/221 agree. 24531 products per full residual pass. Budget 73197024329532704704 < 100*10^18, maximum residual L1 873608409741845611 at j=22 < 10^28. Full EM canonical JSON LF FNV1a64 6b9ff10ceca5d09f, inverse 8617 bytes FNV b87ab79076d039af, residual FNV 98ab2c803be586a1. Explicit inverse table, length theorem, recursive budget equivalence, 14 checkpoint blocks, exact budget and bound, four residual pilots j=0,1,8,16, conditional certificate with only full residual hypothesis remaining. No inverse-generation proof needed: the final certificate depends only on verified table inequalities. Full residual still computational only until next formal batch. 9 new targets / 648 total / 639 accepted; 66 imports and 66 unique strict report invocations matched. No new zero exclusion, no local build, no global resource or trust change, no LV/VA change. M2; independent anti-compensation OPEN; RH OPEN.

D-152 (2026-12-04): FV-014-38 and FV-014-39 archives COMPLETE. Verified both folders under active root 1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG and four ZIP files against accepted GitHub metadata, exact filenames, sizes, SHA-256 and parent IDs. FV-014-38 folder 1i4epHf5OnF-Yk_jOzQw8AJsl45GK7Bt-, graph artifact 15873499547 / Drive 1966nBAJsB8j8RL446s3_Oj9Lz9OtoRhn, 12398073 bytes SHA256 47312978d17a9a13aae1a18e87c8dc3df2bd634c837147c2b632914ddad2aaf5; validation 15877162529 / Drive 1wxEUfdKHOA0hilWuhenP1qYgLXzz5hzD, 91610 bytes SHA256 6e3c5cb5705f622d085919abd5e3331d2f6490e105e1ebd997a2f84466852516. FV-014-39 folder 1TxRsL7-rTFxK55OY6qhcAnQOK5LCCsZf, graph 15878881924 / Drive 1lMJ3kCHG5ovMZgHRr2n97pdWiGVYasC7, 12426934 bytes SHA256 f0e71c132f0570ac627c4ba3b04892512e70af62a3657b50f72c6a4ed1d9aca3; validation 15880145877 / Drive 1UmC8arBk1oPo_VM8zGTX80dH20Ep0KqR, 97139 bytes SHA256 8fe2e03458da8f55fbb19d127dc6576fc50d23db7319d62131a0b4ee775a3e97. Service metadata match only, no local rehash or Drive writes.

D-153 (2026-12-04): FV-014-40 FORMAL-VERIFIED at 24e790432d287acfb69c5ff2e4a69c31a8620633. Strict 47407938146/job 145303387587 PASS: 648 exact reports, no missing/duplicate/unexpected names, allowed axioms only. Dependency 47407938192/extract 145303387746/validate 145309790589 PASS: 648 audited roots, 6040 project roots, 63103 module records, 54988 audited kernel declarations, 2137824 edges, 59337 edge sources, zero missing roots/unresolved inside closure; 3723 outside (+1100), retained without individual reclassification. All nine targets accepted; exact inverse budget 73197024329532704704, 4 residual pilots. Archive PENDING: graph 15881640975, 12477613 bytes SHA256 782867d10af65909669e6cdd9f69c47794bb3ee90fc0a7e7dfadd25cc47f0749; validation 15881772193, 123420 bytes SHA256 72a9b0897efc92bb093ee456a04e85e5fd79734b9a1f2ef1614e1209e59c83ca; expiry 2027-03-04.

D-154 (2026-12-04): 014Z-B8b / FV-014-41 PENDING. Recompute exact residuals from accepted repository tables with 24531 Gaussian integer products; 221 entries, EM FNV1a64 6b9ff10ceca5d09f, inverse b87ab79076d039af, residual 98ab2c803be586a1, inverse budget unchanged 73197024329532704704, max L1 873608409741845611 at j=22. Flatten EM table by append/drop, prove total lookup, generic convolution shift and dot against reverse prefix, stateful block evaluator, exact residual data, 28 blocks of up to 8 entries, block bounds, universal residual equality and bound, exact maximum witness, final calibration_height14_grid_verified with only geometric hypothesis |z|<=35/37. This corresponds to the closed disk centered 5/4+14i of radius 7/10. No new zero exclusion is accepted until both gates pass on exact commit. 69 new explicit targets / 717 total / 648 accepted; 67 imports and matching unique explicit report invocations. Local theorem resource limits only, no global resources or trust changes; no local build, no LV/VA change. M2 remains; independent anti-compensation OPEN; RH OPEN.

D-157 (2026-12-04): FV-014-41 FORMAL-VERIFIED at 77e8ef2179c79bbe789338e4d555e9bad3dfd867. Strict 47417100674/job 145335606510 PASS: 717 exact reports, no missing/duplicate/unexpected names, allowed axioms only. Dependency 47417100762/extract 145335606425/validate 145344548258 PASS: 717 audited roots, 7198 project roots, 65153 module records, 55218 audited kernel declarations, 2156026 edges, 60496 edge sources, zero missing roots/unresolved inside closure; 4614 outside (+891), retained without individual reclassification. All 69 targets accepted, including em_residual_bound_all, em_residual_max_attained and calibration_height14_grid_verified. Full finite calibration certificate now FORMAL-VERIFIED: zeta(calibrationPoint 14 z) !=0 for |z|<=35/37, equivalent to closed disk center 5/4+14i radius 7/10. No claim of novelty, no general high-height exclusion, M2 finite calibration closure. Archive PENDING: graph 15886460879, 12602521 bytes SHA256 66c9a75597003671a9792d9670b07a3bfc49ff40ec1216cbe829c3650f1ba0a1; validation 15885571565, 148252 bytes SHA256 c85ccc4fd2afb930382f12f991cf18eec21ef9f9ec9003788790f5211b316567; expiry 2027-03-04. No local build, independent ZIP rehash or independent graph traversal in this turn.

D-158 (2026-12-04): 015A PAPER-PROVED reduction (studies/015-positive-damped-prime-trace.md). Return to independent anti-compensation priority, no more automatic disk scans. Use even smooth autocorrelation phi, I=int_0^1 phi>0, c(v)=phi(v/L)exp(-delta|v|), L=C log t, delta=beta-1/2 at a locally rightmost zero beta>=3/4. Pair response J_(delta-eta)+J_(delta+eta)>=0 for eta<=delta by positive-definite damping; target pair >=2LI, all local cluster contributions nonnegative. Far tail o(1) via separate endpoint O(x^-2) and smooth remainder O(L exp(L/4)x^-N), N fixed sufficiently large for C; arch main log(t/(2pi))+o(1). Explicit formula yields necessary prime-only S_p(t,beta,C)<=(1/2-CI)log t+O(1); for C=2/I, <=-3/2 log t+O(1). S_p uses actual primes p<=t^C with weights log p p^-beta phi(log p/L) cos(t log p); proper powers O(1). This removes local cluster compensation for this detector, but independent pointwise lower bound S_p>=-log t remains OPEN; no claim of new high-height exclusion or historical novelty. Use existing pre-cutoff formula and density input; no external search this turn. Next audit arithmetic feasibility and avoid circular log-derivative continuation. FV-014-42 PENDING: one coordinate-free disk wrapper calibration_height14_closed_disk, 718 targets / 717 accepted; 68 imports and matched report invocations. No additional finite scans, no global resource or trust changes, no new LV/VA launched. RH OPEN.

D-159 (2026-12-04): FV-014-41 archive COMPLETE. Drive folder 1SPoObzyo4zNBeMl0stA_kicgLxSkMAgD under active root 1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG, exact names, sizes, SHA-256 and parent IDs match D-157. Graph 15886460879 / Drive 1g5vEcccMlirHaLxba5HF95j3IS2SkbkV, 12602521 bytes SHA256 66c9a75597003671a9792d9670b07a3bfc49ff40ec1216cbe829c3650f1ba0a1; validation 15885571565 / Drive 1k7tVPBY1uXxK8f8UZ37atc5g1jygaNSL, 148252 bytes SHA256 c85ccc4fd2afb930382f12f991cf18eec21ef9f9ec9003788790f5211b316567. Service metadata match only; no local rehash or Drive writes.

D-160 (2026-12-04): FV-014-42 FORMAL-VERIFIED at 049feb7cc8aae109ab9f8fa68e73b1056a11ba09. Strict 47422977812/job 145356063791 PASS: 718 exact reports, no missing/duplicate/unexpected names, allowed axioms only. Dependency 47422977928/extract 145356064595/validate 145363858166 PASS: 718 audited roots, 7199 project roots, 65154 module records, 55220 audited kernel declarations, 2156314 edges, 60497 edge sources, zero missing roots/unresolved inside closure; 4614 outside unchanged, retained without individual reclassification. calibration_height14_closed_disk accepted. Archive PENDING: graph 15888429296, 12604102 bytes SHA256 a58a76543a00a63230a11cd108638b6c40eb8adac5db0d50b87bf49f0277fa1a; validation 15887754806, 148287 bytes SHA256 1182217e6b43ed4604d6cca07e41deedb28474a5825f1d87ae2883c7daf30b1f; expiry 2027-03-04. No independent local build, ZIP rehash or graph traversal in this turn.

D-161 (2026-12-04): 015B PAPER-PROVED reduction appended to study 015. Restore unconditional positive background from a fixed annulus (A,2A] using Riemann-von Mangoldt and uniform J_r(x)=2r/(r^2+x^2)+O_phi(L^-2) for 1/4<=r<=1. Annulus >=kappa log t, kappa=A/[32 pi (1+4A^2)]>0, with A sufficiently large but not explicit. Choose fixed C=1-kappa/4 in (0.9,1) and smooth h with 2I>=(1-kappa/4) by approximation to unit interval indicator. Target + annulus >=(1+kappa/2)log t; necessary S_p<=-kappa log t/4+O(1) at locally rightmost zeros beta>=3/4, now length t^C<t, no local opposite-sign compensation. Independent sufficient pointwise lower bound >=-kappa log t/8 remains OPEN. For T<=t<=2T split at T^0.9, variable beta/taper controlled by Abel summation, dyadic maximal prefix and separated sampling gives long-part exceptional zero count O(T^(11/20) log^4 T), not all off-line zeros; nonexceptional local rightmost zeros require short prime trace <=-kappa log t/8. Sparse exceptions may contain all targets; short trace and exceptional containment OPEN. No external new source used or novelty claim; pre-cutoff literature-strength audit pending. Research/documentation only, no new FV or proof/workflow change, 718 accepted, no LV/VA launched. M2, RH OPEN.

D-162 (2026-12-05): FV-014-42 archive COMPLETE by Drive service metadata comparison. Folder 1zAyjHz447FkpJBdcFe6em_M3dUwIp43N has parent 1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG. Graph 15888429296 / Drive 19oiHlgZQQusl5nXedfkE65Xj7OHFNQOi, exact name irhr-kernel-dependency-graph-049feb7cc8aae109ab9f8fa68e73b1056a11ba09.zip, 12604102 bytes SHA256 a58a76543a00a63230a11cd108638b6c40eb8adac5db0d50b87bf49f0277fa1a. Validation 15887754806 / Drive 19exCL7QtWcnuFY-fVGXGb7vcY4zZqF8e, exact name irhr-kernel-dependency-validation-049feb7cc8aae109ab9f8fa68e73b1056a11ba09.zip, 148287 bytes SHA256 1182217e6b43ed4604d6cca07e41deedb28474a5825f1d87ae2883c7daf30b1f. Both parent IDs and sizes match D-160. Actual workflow metadata reconfirms both SUCCESS at 049feb7c; no fresh raw-log parsing, local ZIP rehash, graph traversal or Drive writes.

D-163/164 are PAPER-PROVED analytical reductions only (fixed-gap converse CONDITIONAL), no new formal dependency nodes or graph extraction. D-165 recommends scoped standard LV candidate; no new LV/VA executed. FV-014-42 audited graph remains unchanged.

HA-002 (D-211/212), snapshot e0d7c8c: curated PAPER-LEVEL dependencies only: 014K selection -> 015I rightmost reference -> HA-002 heat-velocity inequality (plus Polymath 2019 Prop.3.1(i)); D-178 -> 016E/017I -> 018A/019A,C -> 020A/B -> 020C/D. No new formal dependency nodes or closure extraction. Formal-first acceptance gate unchanged. See historical-audit-002.md for scope, checked exponents and 020 scale limitation.
