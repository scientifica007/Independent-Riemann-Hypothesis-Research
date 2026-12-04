# Research path register — IRHR
Adopted 2026-11-29 under [charter v0.3](charter.md).

Purpose: track research mechanisms, not merely theorem counts. Initial entries are a retrospective synthesis of the linked studies and decisions at parent commit 0d0e46631e6fee75a25bce99161a6f62a542a604; not a contemporaneous reconstruction of hidden reasoning. The [verification register](register.md) is authoritative for formal acceptance; refresh pending statuses from exact CI and audits before relying on them.

## Path dispositions (separate from theorem verification)
- EXPLORING: concrete test in progress or proposed.
- RETAINED: established tool or local implication, not a global solution.
- LIMITED: an established obstruction rules out a specified capability; retain valid portions.
- OBSTRUCTED: stated route or universal claim refuted within explicit assumptions; no claim about all related methods.
- SUSPENDED: pragmatic pause or insufficient evidence, mathematical viability unresolved.
- CANDIDATE: not yet studied sufficiently.
- COMPLETED: stated local objective achieved; this does not imply RH.

## Initial atlas
| ID / parent | Mechanism and intended bridge | Evidence and scope | Disposition / next discriminating test or reopening condition |
|---|---|---|---|
| RP-001 / — | Reflection symmetry alone forces all zeros onto the critical line | Study 001, FV-001-03: symmetric polynomial with off-line zeros; does not concern actual zeta zeros | OBSTRUCTED as a symmetry-only implication; reopen only with additional independent properties of zeta |
| RP-002 / — | Exact right half-strip reduction | Studies 002–003, FV-003-01: exact equivalence to RH; neither side proved | COMPLETED local objective; retained as target |
| RP-003 / RP-002 | Corrected Euler approximation with explicit error | Studies 006–009, FV-009-07: full estimate on Re(s)>0, s≠1; no uniform zero-free conclusion | RETAINED; improve only with independent error or magnitude control |
| RP-004 / RP-002, RP-003 | Finite Möbius inverse residual or positive real scaling | Studies 004–005, 010 A–B, FV-010-01/02: sufficient criteria and direction/size separation; universal positive projection remains OPEN | EXPLORING or suspend if no independent arithmetic control; test a concrete universal directional mechanism without assuming critical-strip inverse convergence |
| RP-005 / RP-004 | Universal positive horizontally shifted ratio, shifted into Re(s)>1 | Study 010 C–D, F-009, FV-010-09: real interval refutes universal coverage; x=2/3 also refutes necessity for directional criterion | OBSTRUCTED for original universal shift test; retain conditional implication; reopen with genuinely different transform/weight |
| RP-006 / RP-003, RP-004 | Improve fixed-error-disk norm-triangle score by changing unrestricted multiplier | Study 011 A, F-010, FV-011-01: exact optimal score; strict certificate iff disk excludes zero | LIMITED: multiplier choice cannot rescue disk containing zero; reopen with additional independent information, not another optimization of same score |
| RP-007 / RP-003 | Finite multiplicative sieve and independent arithmetic error | Study 011 B, FV-011-02: exact sieved representation and error bound; no infinite Euler product or global coverage | EXPLORING: seek actual cancellation/stronger independent estimate and compare with ordinary disk |
| RP-008 / RP-007 | Translated-disk correlated sieve certificate at equal maximum cutoff | Study 011 C, F-011, FV-011-04: formally accepted dominance by ordinary disk | LIMITED (FV-011-04, F-011); these certificates only; no runtime dominance or rejection of all sieves |
| RP-009 / RP-007 | Direct blockwise derivative-weight kernel, coarse minus fine | Study 011 D: formally verified second-order local kernel for p=2; FV-011-08 | EXPLORING: local midpoint kernel accepted; test global error and certificate comparison |
| RP-010 / RP-003 | Endpoint corrections to ordinary Euler enclosure | Study 011 C alternative; no checked improvement at snapshot | CANDIDATE: compare rigorous enclosure with baseline, using independent information; no presupposition of global separation |

Evidence links: [studies](../README.md), [failed approaches](failed-approaches.md), [decisions](decision-log.md), [formal register](register.md). RP IDs do not imply logical dependency edges; see [dependency map](dependency-graph.md).

## Entry and review template
For each new path or revision record:
- Stable RP ID; date; parent(s); exact mechanism, hypotheses and intended bridge to the target.
- What is actually new relative to the accepted baseline? Is the intended claim sufficient, necessary, equivalent or merely heuristic?
- Supporting evidence; opposing evidence; smallest useful counterexample or discriminating test; alternatives; source provenance.
- Mathematical status of each consequential result, exact commit and CI/audit links; distinguish a technical failure from a mathematical obstruction.
- Disposition, rationale and scope; salvageable results; next concrete test or explicit suspension/reopening conditions.
- Resource judgment when relevant (qualitative, not a fabricated probability of success).

Record revisions with dates and links rather than erasing history. No need to repeat unrelated entries in every batch. A decision to stop work is not necessarily a theorem; a theorem of impossibility requires exact quantified hypotheses and formal acceptance. No claim of novelty, completeness of the atlas or proof of RH follows from this register.

## RP-008 / RP-009 — verification review (2026-11-29)
FV-011-03 failed at 0d0e46631e6fee75a25bce99161a6f62a542a604 ([run 46203249707](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46203249707), job 141160010081). The documentation-only charter v0.3 update at 7806ed28a633f474dda2a9f4917d50a05c897a1a reproduced the failure ([run 46204148235](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204148235), job 141162840040). Both raw logs inspected: sole original Lean error at CorrelatedSieve.lean:34:4, Nat.succ 0 * N <= p*N not simplified to N <= p*N by the restricted simp call. Four reports clean (shifted_disk_error, shifted_disk_certificate_dominated, sieve_correlated_error, sieve_correlated_certificate_dominated); four reports contain sorryAx from error recovery (dilation_increment_budget, sieve_correlated_budget_le, sieve_correlated_budget_le_old, sieve_original_certificate_dominated). Strict build failed; explicit final audit not reached. Technical elaboration/normalization failure, not mathematical refutation. All eight remain pending, 108 prior declarations accepted.
FV-011-04 replaces the restricted simp proof by an explicit Nat inequality 1 <= p (omega) and a two-step calc using Nat.one_mul and Nat.mul_le_mul_right. No change to statements, assumptions, dependency pins, imports, 116-name audit or strict warnings.
RP-008 remains EXPLORING pending formal acceptance of the scoped dominance obstruction; F-011 remains PAPER-PROVED. RP-009 remains CANDIDATE: no dependent proof started while the gate is pending. RP-007 remains EXPLORING, not rejected. After acceptance, the next discriminating test is an independently derived fine/coarse cell kernel estimate compared against the ordinary Euler enclosure. RP-010 remains an alternative candidate. No path disposition change follows from a technical CI failure.

## RP-008 acceptance and disposition (2026-11-29)
Exact commit 7e17747881879bf555dca8b5bdbe6c3dda5dda4c; [run 46204725794](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204725794), job 141164649840. Raw log inspected: Lean 4.19.0, strict build and final explicit axiom audit passed; 232 reports, 116 distinct expected declarations, no missing, unexpected or disallowed reports. All eight statements and named source dependencies reviewed; proof-only Nat correction preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction remains outstanding.
RP-008 LIMITED: both stated sieve certificates are dominated at equal maximum index. Retain exact sieve identities and error bounds; reopen only with independent enclosure information. RP-007 remains EXPLORING; RP-009 now eligible for an independent blockwise test. No general impossibility of sieving claimed.

## RP-009 — first discriminating test (2026-11-29)
Choose p=2 since the retained odd integer is the midpoint of each two-unit block; first-order affine contribution cancels exactly. FV-011-05 submits the exact derivative kernel, norm estimate and sieve increment identity. This adds local derivative information not used by RP-008. Status EXPLORING; global tail estimate and additional certified points remain OPEN. Compare against RP-003 and RP-010. Stop or redirect if no independent advantage beyond endpoint correction is established; no impossibility claim for general p.

## RP-009 — technical verification review (2026-11-29)
FV-011-05 failed at 42f5c901a84a6fccfd144f00c76226f93b28bf46, [run 46205856452](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46205856452), job 141168271591. Raw log inspected: four stuck IsLocallyFiniteMeasure metavariables at MidpointKernel.lean:21:13, 67:51, 82:13, 121:5; one unsolved coercion/reflexivity goal at 154:82. All five new axiom reports contain sorryAx from error recovery. Strict build failed before the explicit final audit. No mathematical counterexample identified; this is a technical elaboration/normalization incident, not a rejection of RP-009. 116 previously accepted declarations remain accepted.
FV-011-06 specifies μ := volume at all 8 local intervalIntegrable_of_Icc calls (parameter inspected in pinned Mathlib MeasureTheory/Integral/IntervalIntegral/Basic.lean), explicitly rewrites the real endpoints of the two-unit integral, completes the cast equality by normalization/reflexivity, and uses a goal-safe final algebraic tactic sequence. All five statements and hypotheses, pins, 121-name gate and warning policy unchanged. No new mathematical results asserted.
RP-009 remains EXPLORING. Local midpoint cancellation PAPER-PROVED, formal acceptance pending. Global tail estimate and comparative certificate test remain OPEN; no dependent work submitted. Reassess only on mathematical evidence or a documented pragmatic decision, not a failed elaboration.

RP-009 verification review: FV-011-06 failed at b57e097108ade4a6ebe68c64243bf6e5bed4ebad, [run 46206249626](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46206249626), job 141169507713. Raw log inspected: previous IsLocallyFiniteMeasure and cast goal errors resolved. Strict lint errors unnecessarySeqFocus at lines 57 and 61, unreachableTactic at line 161; line 83 omitted the constant value in a local have, causing unsolved metavariables in bounded_weight_integral. Three reports clean (weighted_cell_parts, midpoint_kernel_identity, odd_sieve_midpoint_step); two contain sorryAx from error recovery (bounded_weight_integral, midpoint_cell_bound). Strict build failed before final explicit audit. All five remain pending. 116 accepted declarations unchanged. No mathematical counterexample identified.
FV-011-07: use sequential convert/ring instead of unnecessary sequence focus; give hJ its exact IntervalIntegrable type with explicit constant 1/2 and volume; remove the unreachable trailing rfl in the cast proof. All theorem statements, hypotheses, dependencies, pins, strict warning policy and 121-name gate unchanged. No dependent global tail work submitted.
EXPLORING unchanged; no path-level mathematical rejection or formal acceptance.

RP-009 verification review: FV-011-07 failed at 039c086bb602e1256f3903a5bee46ba141a3b422, [run 46206695753](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46206695753), job 141170924114. Raw log inspected: all five new declarations report only propext, Classical.choice, Quot.sound; no unsolved mathematical goals or sorryAx reports in the new module. Four strict unnecessarySeqFocus lint errors at lines 157:16, 159:16, 164:14, 168:31. No other reported Lean errors in the module. Strict build failed before final explicit audit. The five declarations remain PAPER-PROVED pending the complete gate; 116 accepted declarations unchanged.
FV-011-08 replaces the four flagged <;> tactic sequences with ordinary sequential tactics. The log explicitly identifies each sequence as unnecessary. No theorem statement, hypothesis, import, dependency pin, audit name, axiom allowlist or linter setting changes. No dependent tail proof submitted.
EXPLORING remains unchanged; no formal acceptance or mathematical obstruction inferred from lint failure.

## RP-009 — local kernel accepted (2026-11-29)
Exact commit 351f67428e6fb647383fbd5ee3e1e641b1fd1e41; [run 46207049371](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207049371), job 141172042744. Raw log inspected: Lean 4.19.0, strict build and explicit audit passed; 242 reports, 121 distinct expected names, no missing, unexpected or disallowed reports. All five statements and named source dependencies reviewed. Proof-only corrections preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction outstanding.
EXPLORING: local cancellation is established. Next test the global tail and compare with RP-003 and RP-010. No global nonvanishing or certificate superiority established.

## RP-009 — global second-order test (2026-11-29)
FV-011-09 submits global G_N=|s||s+1|/[4(sigma+1)](2N)^(-sigma-1), telescoping proof, correct limit and strict nonvanishing test. PAPER-PROVED, gate pending. EXPLORING. Smaller radius at sufficiently large N is a paper comparison, not yet a formal dominance result. Next test actual coverage versus ordinary and endpoint-corrected disks. RP-010 remains CANDIDATE; no global RH bridge established.

## RP-009 — global estimate accepted (2026-11-29)
Exact commit 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b; [run 46207775193](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207775193), job 141174320180. Raw log inspected: Lean 4.19.0, strict build and final explicit audit passed; 258 reports, 129 distinct expected names, no missing, unexpected or disallowed reports. All eight statements and named project/source dependencies reviewed. No nonvanishing assumption in the error theorem. Node.js checkout deprecation is infrastructure-only. Full proof-term extraction outstanding. Charter v0.4 commit acd8ee98bd322f268083f0b5c6f2bbbddd26041c also has a successful run 46208277975 (status checked, not used in place of the exact mathematical audit).
EXPLORING: global second-order enclosure established; comparative certificate strength remains OPEN (MT-003).
## RP-010 / RP-009 — endpoint transfer (2026-11-29)
RP-010 EXPLORING; FV-011-10 submits T_N=A_N-f(N)/2, trapezoid kernel, global J_N and strict test. Exact B_(2,N)=T_(2N)-wT_N and G_N=2J_(2N) submitted. RP-009 EXPLORING; order alone cannot distinguish arithmetic advantage. MT-003 actual comparative coverage remains OPEN. No broader path rejection pending gate.

RP-009/RP-010 update: FV-011-13 FORMAL-VERIFIED under the charter v0.4 mathematical acceptance gate: exact commit 9b8d6be1aa32e81ba325c9597d8129a50ee77744, [run 46236424934](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46236424934), job 141263353089. Run metadata and raw logs independently inspected: successful strict build; 280 reports, exactly 140 distinct expected names, two reports per name, no missing/unexpected names or disallowed axioms; strengthened explicit gate printed 140 expected names with no duplicates, missing or unexpected reports. All eleven statements and named source dependencies reviewed in EndpointCorrection.lean: unchanged hypotheses and conclusions, no RH or nonvanishing premise in the global error bound; certificate is conditional, exact algebraic comparison does not establish coverage dominance. Lean 4.19.0 and Mathlib pin retained. Separate complete dependency extraction remains unresolved (_obj reference in audit tool); no independent local build claimed.
Both remain EXPLORING. MT-003 coverage comparison remains OPEN; audit phase does not reject or advance either mathematical path.

RP-009/RP-010: FV-011-14 candidate sector dominance and realized-increment test at equal cutoff. 10 million floating-point comparisons found no sieve-only success; scoped abstract obstruction is not an actual zeta witness. Both EXPLORING, do not mark global dominance or reject RP-009 pending evidence.

RP-009/RP-010: Part G FORMAL-VERIFIED at e0d3752134b63ae5752b30277ee8d328617b53b2. Phase sector dominance established; universal comparison OPEN. Part H FV-011-15 candidate signed dominance diagnostic; no sieve-only success in repeated 10-million scan; no path elimination from numerical evidence. Next seek independent directional tail bound after gate.

Part H FV-011-15 accepted; RP-009/010 comparison remains scoped. RP-011 EXPLORING (parent RP-010): centered Peano kernel, exact derivative component and residual bound, PS-006. FV-011-16 PAPER-PROVED; early scan finds candidate extra fixed-cutoff coverage vs all three baselines. Next: gate, rigorous witness, stronger oscillation control; no global RH implication or elimination.

RP-011 EXPLORING: FV-011-18 accepted; FV-011-19 zero-mean cancellation submitted. Fixed-s radius gain but no uniform high-height control; investigate antisymmetric primitive after gate.

RP-011 EXPLORING: FV-011-20 accepted; FV-011-21 fourth-order same-center hybrid submitted. Next after gate: evaluate high-height bottleneck and correlated combinations instead of indefinite automatic derivative escalation.

RP-011 EXPLORING: FV-011-21 accepted. Fourth-order enclosure retained; stop automatic escalation. RP-012 CANDIDATE (parent RP-011, MT-001/002): high-height magnitude obstruction and search for independent phase/arithmetic control. FV-011-22 submits envelope + scalar comparison. Full height linkage pending; no path-wide rejection.

RP-012 EXPLORING: FV-011-22 components accepted, FV-011-23 full height linkage and fixed-strip corollary submitted. No dependent work until gate; next phase-sensitive bounds beyond triangle estimates.

RP-012 EXPLORING: FV-011-24 full height obstruction accepted. FV-011-25 tests phase-preserving local geometric block model. Interval witness beats anchor-only triangle baseline. Does not reduce N or establish RH separation. Next after gate: formalize analytic per-term bound and exact block splitting; measure coverage/cost of many blocks before any escalation.

RP-012 EXPLORING: FV-011-25 generic interface accepted; FV-011-26 actual Dirichlet block linkage submitted. Exact V_N block decomposition still pending. Evaluate aggregate model after gate; no RH bridge.

RP-012 EXPLORING: FV-011-27 actual Dirichlet block bound accepted. FV-011-28 complete exact partition and hybrid certificate submitted. Paper sublinear finite representation count, floating-point adaptive test; same-cutoff dominance explicitly limits analytical value. No dependent formal work before gate.

RP-012 finite partition interface accepted FV-011-28; computational scope limited by dominance. RP-013 EXPLORING: constant-mode cancellation FV-011-29, actual strict same-center improvement interval witness. No global lower bound or new RH bridge.

D-030: RP-012 finite compression retained as auxiliary; RP-013 constant-mode radius refinement limited supporting role, FV-011-30 syntax repair pending. RP-014 CANDIDATE: hyperbolic Möbius convolution and correlated arithmetic residual, independent of FV-011-29/30; new Study 012. Probe cancellation of pole corrections and test absolute-budget obstruction early.

RP-014 EXPLORING (parent RP-001/Study 005, D-030): hyperbolic convolution, full triangle exact cancellation, dyadic difference and correlated residual. FV-012-01 pending. Paper lower bound B_M≥|s|M^(1−σ)/(4σ) rejects vanishing of the stated absolute aggregate only; does not reject all correlated estimates. Next test kernel and Möbius correlation; independent arithmetic input required.

RP-013 FV-011-30 FORMAL-VERIFIED, 219 accepted; supporting role. RP-014 FV-012-01 build failure; FV-012-02 proof syntax and membership correction, eight statements unchanged. No mathematical path rejection from CI failure.


## FV-012-02 failure / FV-012-03 corrective submission (2026-11-30)
Exact failed commit cc560f83d7c63fd3782568dd0856f6f5423cba3c; strict run 46363489138 job 141663705021 and dependency run 46363489145 extract 141663704986 failed in Lean build; validation 141665617114 skipped. Both raw logs inspected. Sole primary error site HyperbolicConvolution.lean:98:10, Finset.sum_product rewrite pattern uses scoped SProd notation ×ˢ whereas the goal uses explicit Finset.product. Previous membership and reserved binder repairs succeeded. Five of eight reports have only permitted axioms; row grouping and its two dependent declarations have error-recovery sorryAx. At pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, Mathlib/Data/Finset/Prod.lean explicitly proves product_eq_sprod : Finset.product s t = s ×ˢ t := rfl. Insert this normalization before sum_product. All eight theorem headers checked unchanged; no changes to definitions, pins, imports, workflows, or allowed axioms. 219 accepted, eight pending, 227-name gate. No new dependent mathematical work; local Lean rebuild deferred. Owner FV-011-30 archive https://drive.google.com/drive/folders/1WKt9Rmkkgg3Oahn-K9TByemeaCzpA3en verified listing: graph 15350997295 ZIP 11,507,239 bytes, validation 15350658896 ZIP 8,466 bytes. Both names and sizes match original metadata; Drive-copy hashes not independently checked. RH OPEN.

RP-014 EXPLORING: FV-012-03 accepted (227); FV-012-04 actual dyadic analytic linkage pending. Paper centered parity kernel formula; uncentered uniform bound implies Mertens bound, but functional annihilates constants. Zero mean alone does not estimate short intervals. Next discriminate centered correlation and Δ; no RH result.

RP-014 EXPLORING: FV-012-04 accepted (233); RP-014a global uniform centered parity bound PAPER-OBSTRUCTED by upper-half prime isolation (FV-012-05 pending exact finite gate, PNT corollary paper-only); RP-014b local/weighted correlation OPEN. Do not mistake global sup impossibility for obstruction to weighted integral or RH.

RP-014a finite CRT obstruction FORMAL-VERIFIED FV-012-05; global little-o impossible via classical PNT paper corollary. RP-014b local weighted route EXPLORING: local parity identity in first window submitted FV-012-06, anchored primitive/tail bound paper-only. Far term large at U=1.5M; longer-range independent control missing.

RP-014b: FV-012-06 local finite identity accepted. RP-014b1 universal first-window pointwise power bound PAPER-EQUIVALENT to classical Mertens bound (012H), not a weaker intermediate target; suspended absent independent breakthrough. RP-014b2 signed weighted/primitive route OPEN for discriminating test. FV-012-07 pending, RH OPEN.


RP-014b2 and RP-014 SUSPENDED (D-036): signed prefix bounds and universal real full-tail boundedness targets are Mertens/RH strength (012I paper). No impossibility asserted for adaptive complex high-height estimate. Reopen only with independent quantitative mechanism. RP-015 EXPLORING candidate: completed xi theta-kernel correlation, positivity-only countermodel; actual theta-specific estimate OPEN.


RP-015 EXPLORING (013A): actual theta kernel log curvature <= -2 pi exp(2|u|) PAPER-PROVED by first-term slope-variance control. Constant strong log-concavity-only route OBSTRUCTED by Gaussian shift mixture (paper); special theta curvature/correlation route OPEN. FV-013-01 finite variance core pending. No revival of RP-014. RH OPEN.


RP-015a OBSTRUCTED (PAPER, 013B): curvature-only class, including exact 013A superexponential curvature profile and fixed finite relative smooth closeness, admits nonreal Fourier zeros. RP-015b EXPLORING: exact arithmetic theta expansion and modular correlation, no independent bound yet. RP-015 retained; 013A accepted finite variance core, 013B finite cancellation core pending. RH OPEN.


RP-015b1 OBSTRUCTED (013C paper) for fixed reflected finite theta cutoffs and a positive high-frequency spectral gap: modular odd-derivative cancellation lost, leading gap -8 d_N^2 y^2 x^-6. RP-015b EXPLORING for modularity-preserving analytic structure; adaptive truncation and exact regrouping not excluded. FV-013-03 accepted, FV-013-04 pending. RH OPEN.


RP-015b2 EXPLORING (013D paper): whole-line paired theta terms, dyadic correction, smooth evenization and nonzero multiplier. Specific 013C boundary defect removed. Absolute convergence estimates and classical eta identity do not imply independent nonvanishing. Need signed/frequency-relative structural mechanism; no further absolute-only refinement priority. FV-013-05 pending; RH OPEN.


RP-015b2a OBSTRUCTED (013E paper): uniform positive all-pair cone, even with height-dependent axis, or uniform signed-to-absolute-mass lower ratio fails for the actual complete eta series at each fixed sigma in (1/2,1) on a positive-density collection of high heights. RP-015b2 exploratory for cancellation-aware adaptive/block arithmetic correlations. No independent separation yet. FV-013-06 accepted; FV-013-07 pending. RH OPEN.


RP-015b2b OBSTRUCTED (013F paper) for uniform positive ratio/common cone among consecutive blocks with adaptive but subcritical maximum length H=O(t^alpha), alpha<(1-sigma)/sigma at each fixed 1/2<sigma<1. Exceptions have vanishing relative outer measure on dyadic height intervals. Larger caps, nonconsecutive/weighted/signed correlations not excluded. RP-015b2 remains exploratory, prioritize independent signed arithmetic structure, not larger absolute-mass budgets. FV-013-07 accepted; FV-013-08 pending. RH OPEN.


RP-015c EXPLORING multiplicative signed correlations. RP-015c1 OBSTRUCTED (013G paper) for arbitrarily small vertical mean-square eta inversion by fixed ordinary Dirichlet polynomials: exact infimum 1-2^(2sigma-2), due to dyadic auxiliary factor. Negative 2-frequencies or division by known eta factor remove this local barrier. No exclusion of residual <1 or zeta mechanisms. FV-013-08 accepted; FV-013-09 pending. RH OPEN.


D-046: RP-015 and remaining exploratory descendants SUSPENDED pragmatically; scoped OBSTRUCTED results unchanged, not general impossibility. Reopen only on independent pointwise arithmetic information relevant to one hypothetical zero. RP-016 EXPLORING — direct zero-imprint/local signed detector. 014A classical calibration PAPER-PROVED, establishes conservative region sigma>=1-1/[35(log|t|+7)] (|t|>=2), known much wider published benchmark. Goal fixed beta0>1/2; exact contribution C(a,beta0), background O(log t). Next choose local zero detector with independently bounded arithmetic/contour term and sign; compare actual domain to known results. FV-014-01 pending; RH OPEN.


RP-016 EXPLORING (014B paper): reflected two-anchor subtraction retains nonnegative paired contributions and cancels the u^-2 term, with explicit independently controlled distant-zero tail. Actual calibration widens internal 014A region but not known results. At a=5/4 and R=10 local background >=0.2 log|t|-O(1); next horizontal displacement detector with independently controlled local population or contour term. FV-014-01 accepted; FV-014-02 pending. RH OPEN.


RP-016 EXPLORING (014C): finite-radius Jensen disk detector ignores critical-line background and yields independent finite arithmetic certificate using EM + interval upper mean, actually calibrated at height 14 in a bounded rectangle. Not yet a height-uniform analytic bound. Next seek independent estimate at arbitrary heights, with known benchmarks; do not infer universal exclusion from finite calibration. FV-014-02 accepted; FV-014-03 pending. RH OPEN.


RP-016 EXPLORING (014D paper): center reciprocal Taylor polynomial provides a pointwise finite necessary signature of a hypothetical zero, at K~log T, in actual signed Möbius moments. A rigorously scoped EM/interval residual calibration at t=14 succeeds to Re=0.56. Independent height-uniform signed estimate remains OPEN; no novelty or global exclusion. FV-014-03 accepted; FV-014-04 pending. Next test arithmetic cancellation in growing-order moments, not more finite scans.

RP-016 active; RP-016a inverse-moment refinements SUSPENDED pragmatically (014E, D-050). Exact asymptotic slope encodes high-height boundary; triangular equivalence with log derivatives gives no new finite information by itself. Reopen on genuinely independent signed arithmetic estimate. No no-go theorem for all moment methods. Next discriminate an independent explicit-formula test with suppressed critical-line background. FV-014-04 accepted; FV-014-05 pending. RH OPEN.

FV-014-05 FORMAL-VERIFIED (273 accepted); RP-016 remains EXPLORING, RP-016a remains SUSPENDED pragmatically, pending independent signed input. No new exclusion.

RP-016b EXPLORING (014F): signed explicit-formula local detector. RP-016b1 exact global finite-bandwidth critical-line annihilation OBSTRUCTED (paper); adaptive cumulative exact annihilation through t with polynomial normalization requires bandwidth >= (log(4/3)/40-o(1))log t. Finite interpolation possible, not independent. Local/approximate suppression not ruled out; next seek independently bounded prime-side margin. FV-014-06 pending. RH OPEN.

FV-014-06 accepted (275). RP-016b2 fixed prime-gap collective cancellation ALONE INSUFFICIENT (014G paper): actual total small, off-line pair needs compensation, abstract equal-band ambiguity. No obstruction to higher-frequency zeta-specific or nonlinear discriminators. RP-016b EXPLORING; test nontrivial prime-frequency information/independent signed remainder. FV-014-07 pending. RH OPEN.

FV-014-07 accepted (276). RP-016b3 EXPLORING Weil quadratic discrimination; 014H paper scoped limitation: localized family L<=(2-epsilon)log log t, D<=t^(1-alpha) eventually positive unconditionally, hence cannot witness off-line pair by negative total within that regime; not a restriction on all tests or quantitative values of Q. Explore competing signed prime interactions or independent spectral constraints. FV-014-08 pending. RH OPEN.


RP-016b3 EXPLORING, D-054/014I-J: abstract unlocalized prime spectrum refinement SUSPENDED (unitary modulation); separated-packet actual-zeta constraint controls critical-line background O(log T) uniformly in separation and forces signed prime/off-line compensation. Gate on independent pointwise arithmetic at hypothetical zero ordinates and a cluster constraint, not measure alone. Intermediate fixed Re>=3/4 at high heights, RH OPEN.


RP-016b3 EXPLORING (014K): local rightmost selection + averaged normalized packet tests + discrete arithmetic high moments impose simultaneous near-maximal cluster constraint. Gate on independent exclusion of cluster or exceptional-ordinate alternatives; ordinary density or moment-only refinement insufficient. No loss for existence of arbitrarily high counterexamples by local maximum selection. FV-014-09 analytic 014D bridge pending.


FV-014-09 accepted (278). 014D analytic residual propagation interface FORMAL-VERIFIED, concrete analytic factor construction and numerical bounds OPEN. RP-016b3 retains D-055 gate; no new exclusion.


RP-016b3a SUSPENDED (014L): phase-only refinements of separated packets and multiscale compensation cannot exclude abstract grid-like clusters compatible with coarse bounds; no global Weil obstruction. Reopen with actual arithmetic discrimination or independently controlled resolving-scale tests. RP-016 active. 014D analytic order/factor construction FV-014-10 pending.


FV-014-10 accepted (280). 014D analytic factor construction and order-based disk certificate FORMAL-VERIFIED under stated hypotheses; Taylor-convolution order and concrete bounds OPEN. D-057 phase-only suspension unchanged.


RP-016 EXPLORING (014M): actual prime 2 cross-packet arithmetic distinguishes ideal 014L lattice from actual zeros even at every height; forces spacing-scale deformation, not horizontal exclusion. RP-016b3a remains suspended; require additional horizontal-sensitive independent input. 014D FV-014-11 integrated Taylor/order approximate certificate pending.


FV-014-11 accepted (282). 014D generic approximate Taylor residual certificate and coefficient-order bridge FORMAL-VERIFIED under stated hypotheses. Next construct actual finite EM approximant and its Taylor coefficients, prove concrete coefficient convolution and analytic error, certify bounds. D-057/D-060 unchanged; no new exclusion.


RP-016 (014N): actual low-band arithmetic can be absorbed in positive displaced density and discretized to o(1) for L=c loglog T, c<4, stated smooth family. D-063 retains RP-016b3a suspension; do not treat these traces as independent horizontal exclusion. Beyond-model scale/invariant OPEN. FV-014-12 concrete EM/polynomial specialization pending.


FV-014-12 accepted (286). 014D concrete EM function/polynomial specialization FORMAL-VERIFIED at stated hypotheses. Next derive actual Taylor cancellation and EM remainder; certify concrete boundary and numerical bounds. D-063 unchanged; no new exclusion.


014D FV-014-13: explicit polynomial/Dirichlet-term Taylor series, Cauchy product and automatic residual cancellation, outer zeta bound from verified Euler error. Pending. Pole component/complete emThree series, remainder and numeric enclosure OPEN. D-063 retained, no new high-height exclusion.


FV-014-13 accepted (292). 014D actual EM summand Taylor series, exact product and automatic residual cancellation (given genuine full EM series), actual-zeta modulus from Euler error FORMAL-VERIFIED. Next assemble complete EM coefficients, derive remainder, link geometry and certify numerical bounds. D-063/D-066 unchanged; no new exclusion.


014D FV-014-14: complete explicit emThreeSeries constructed from finite sums, reciprocal geometric series, affine factors and verified Cauchy product. Integrated certificate without series input pending. Actual EM remainder, disk geometry and numerical enclosure next; D-063 retained.


FV-014-14 accepted (301). 014D full explicit EM Taylor series and integrated automatic correction certificate FORMAL-VERIFIED at stated hypotheses. Next actual sixth-derivative EM remainder, disk geometry/bound and concrete numerical inequalities. D-063/D-066/D-069 retained; no new exclusion.


014D FV-014-15: actual sixth-order error, unit-cell kernel and telescoping to zeta, bridge sixthEndpoint=emThree pending. Geometry and numerical inequalities OPEN. D-072.


FV-014-15 accepted (315). 014D actual sixth-order EM remainder FORMAL-VERIFIED. Next uniform disk geometry/bound and integrated actual-error specialization, then concrete numerical inequalities. D-063/D-066/D-069/D-072 retained; no new exclusion.


FV-014-16 PENDING: 014R uniform calibration disk geometry, pole avoidance, actual zeta modulus, sixth-order actual EM error and boundary budget, integrated explicit-series certificate with only finite coefficient budget inequality remaining (besides parameter domain and point membership). Seven candidates, 322 targets, 315 accepted. Numerical enclosures and concrete rectangle embedding OPEN. RH OPEN.


FV-014-16 accepted (322). 014D all analytic and geometric budgets discharged in integrated conditional certificate; next rigorous finite numerical enclosures and rectangle embedding. No independent high-height discriminator, no new exclusion. RH OPEN.


FV-014-17 PENDING: 014S certified-inequality bridge from true Taylor coefficient enclosures, inverse polynomial budget, approximate convolution residuals to the height-14 concrete calibration disk certificate. Seven source candidates, 329 exact targets, 322 accepted. Exact integer computation already PASS outside Lean; actual transcendental/finite arithmetic enclosure proofs OPEN. FV-014-16 external archive still PENDING. No new region; RH OPEN.


D-080 (2026-12-03): FV-014-17 FORMAL-VERIFIED at b0e5ec8bb35daf0034086604eb21cff7090f7b7f after independent raw log, actual SHA256 and full graph checks. 329 accepted. Error propagation and specialized conditional height-14 certificate verified; true Taylor coefficient enclosure and actual rational data proofs OPEN. 014S external computation remains COMPUTATIONALLY-CHECKED. Prioritize log/exp enclosures and finite computation bridge, no further generic conditional layers without concrete instantiation. No new zero-free region. FV-014-17 archive pending. RH OPEN.


D-083 / 014T: accepted actual transcendental enclosure tools, 332 formal declarations. RP-016 priorities unchanged; next concrete coefficient-data step uses dyadic logarithm reduction and complex exponential scaling. No new high-height exclusion; RH OPEN.


D-085 (2026-12-03): 014U PAPER-PROVED. Dyadic normalized log approximation and error bound, controlled complex squaring, dyadic actual exponential and concrete uniform height-14 Dirichlet factor truncation for 1<=n<=128. FV-014-19 PENDING, six candidates, 338 targets, 332 accepted. True logarithms still occur in the exponential input: rational input perturbation and coefficient recurrence/data verification remain OPEN. No new disk exclusion or zero-free region. RH OPEN.


D-086 / 014U: six argument reduction declarations accepted, 338 total. Next focus concrete rational input propagation and evaluation for height-14 data, without changing RP-016 priorities. No new high-height exclusion; RH OPEN.


D-088 (2026-12-03): 014V PAPER-PROVED, FV-014-20 PENDING: six new candidates, 344 targets, 338 accepted. Left-half-plane actual complex exponential nonexpansiveness, rational normalized log cast/nonnegativity, computable Nat.log dyadic normalization and refined uniform log bound 8/10^15 for 1<=n<=128, scaled exponential with real input and concrete Dirichlet factor error <=10^-12 using a rational log input. Exact rational complex evaluation/rounding and all coefficient and residual verification remain OPEN. No new disk exclusion or zero-free region. RH OPEN.


D-089 / 014V: six rational-input declarations accepted, 344 total. Next focus rational-coordinate evaluation and rounding for height-14 coefficient data, without changing RP-016 priorities. No new high-height exclusion; RH OPEN.


D-091 (2026-12-03): 014W PAPER-PROVED, FV-014-21 PENDING: eleven new candidates, 355 targets, 344 accepted. Computable rational-coordinate addition, multiplication, scaling, power and Taylor polynomial; floor-grid error, rounded repeated squaring, concrete executable rational-coordinate Dirichlet approximation with uniform error <=10^-12. External Python Fraction checked all 128 inputs, 1024 rounding steps and exact error budgets; max final denominator bit length 60. This is not a Lean build or verification of numerical output against zeta. Actual coefficient recurrence, data/residual verification and disk/rectangle exclusion OPEN. No new zero-free region. RH OPEN.


D-092 / 014W: eleven rational-complex declarations accepted, 355 total. Next focus actual Dirichlet Taylor coefficient recurrence and error propagation, EM correction terms and residual. RP-016 priorities unchanged. No new high-height exclusion; RH OPEN.


D-094 (2026-12-03): 014X PAPER-PROVED, FV-014-22 PENDING: nine new candidates, 364 targets, 355 accepted. Sharpen existing concrete Dirichlet factor to 2/10^13 using unchanged error analysis; exact emDirichletSeries coefficient recurrence; rational rounded recurrence with piecewise error and norm budgets; uniform actual coefficient error <=2500/10^15 for n=1..128, all j; finite sum of first 127 Dirichlet terms error <=317500/10^15, leaving room in 10^-9 total coefficient budget. Euler--Maclaurin corrections, complete coefficient data, residual and disk/rectangle certification OPEN. No new zero-free region. RH OPEN.


D-095 / 014X: nine declarations accepted, 364 total. Next focus actual EM rational correction coefficients and convolution error, then full data and inverse residual. RP-016 priorities unchanged. No new high-height exclusion; RH OPEN.


D-097 (2026-12-03): 014Y-A PAPER-PROVED, FV-014-23 PENDING: eleven candidates, 375 targets, 364 accepted. Exact rational reciprocal of s0-1; exact rational reciprocal coefficients, geometric finite mass <=1/8, generic rational convolution embedding and weighted error, actual pole correction enclosure <=4*10^-11 at every order, combined Dirichlet plus pole enclosure <=3.575*10^-10. Remaining 6.425*10^-10 in full 10^-9 coefficient budget. Bernoulli polynomial correction and full coefficient/residual certification OPEN. No new zero-free region. RH OPEN.


D-098 / 014Y-A: eleven declarations accepted, 375 total. Next focus exact degree-five Bernoulli polynomial coefficients and finite coefficient mass, actual convolution and full EM coefficient enclosure; then data and inverse residual. RP-016 priorities unchanged. No new high-height exclusion; RH OPEN.


D-100 (2026-12-03 UTC): 014Y-B PAPER-PROVED, FV-014-24 PENDING: fifteen candidates, 390 targets, 375 accepted. Exact rational affine/product Bernoulli coefficients tied to actual emBernoulliSeries; support j<=5; six rational L1 checks <=1 each, uniform mass <=6; Bernoulli correction enclosure <=1.5*10^-11; full actual emThreeSeries 128 coefficient enclosure <=3.725*10^-10 at every natural order. Remaining 6.275*10^-10 of 10^-9 allowance for further rounding/data. Complete numerical coefficient data, inverse residual and disk/rectangle instantiation OPEN. No new zero-free region. RH OPEN.


D-101 / 014Y-B: fifteen declarations accepted, 390 total. Next 014Z: efficient certified finite coefficient data, inverse budget and residual. RP-016 priorities unchanged; no new high-height exclusion; RH OPEN.


D-103 (2026-12-04): 014Z-A PAPER-PROVED / FV-014-25 PENDING: 14 candidates, 404 targets, 390 accepted. Integer grid D=10^18; exact embedding of gridEncode into rcRound, full EM coefficient enclosure <=372500002/10^18; integer pair convolution and residual numerator at denominator D^2, integer budget <=100D and residual L1 <=10^28 imply actual calibration_height14_certificate conditional on table equality to calibrationEMGrid. Exact Python Fraction experiment on 221 coefficients and inverse coefficients PASS: inverse L1 numerator 73197024329532704704, max residual L1 numerator 873608409741845611 at j=22; output SHA256 23ff5a568e99ebd7930b3f2834c46a5748a636f8bd69c17ea799a33ff8a44bc1. Data equality and finite integer inequalities remain unverified in Lean. No native_decide; no new zero-free region. FV-014-24 archive COMPLETE D-102; RH OPEN.


D-104 / 014Z-A: fourteen declarations accepted, 404 total. Next 014Z-B efficient finite evaluator and coefficient data certification; then 014Z-C integer residual/mass; 014Z-D unconditional instantiation. RP-016 priorities unchanged; RH OPEN.


D-106 (2026-12-04): 014Z-B1 integer logarithm evaluator PAPER-PROVED; FV-014-26 PENDING, 11 candidates, 415 targets, 404 accepted. C=lcm(1,3,...,31)=4512611027925. Exact integer numerator S(a,b)=sum_{j<16} 2*(C/(2j+1))*a^(2j+1)*b^(31-(2j+1)), denominator C*b^31. General rational equivalence to normalizedLogRat and calibrationLogRat, integer certificate interface and five pilot numerator/denominator equalities submitted. Independent Python Fraction test 128/128 normalized and full dyadic log identities PASS; JSON SHA256 915c3cad329985cefa2ed9177eed93a69616d797b65c61a8af31e299306294eb; max numerator 84 and denominator 88 decimal digits. No approximation error added. Full 128-row finite data not yet Lean-certified; pilot computational cost to be tested, no local Lean build. Next certify all 128 rows in bounded blocks, then avoid rational expansion in initial exponential and subsequent coefficient generation. No new zero-free region. Concurrent main update from independent LV-001 was checked to change only local-verification/ and all records preserved; no force push. RH OPEN.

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
