# Independent Riemann Hypothesis Research (IRHR)

Started 2026-11-28. Objective: independently investigate the Riemann hypothesis, without consulting the Alpöge–Claude proof or its derivatives.

**Current status: RH not proved by this project.** Study 001's six formal declarations passed CI and axiom audit at b02592ef. Study 002 passed CI and axiom audit at ebcefd24. Study 003 passed CI and axiom audit at 699c040c. Study 004 passed CI and axiom audit at b4387593. Study 005 passed CI and axiom audit at dcdc815e. Study 006: five bridge declarations accepted at 6f596c1e; full Euler estimate accepted in Study 009. Study 007: unit-cell error bound accepted at 6bf0e2f2. Study 008: FV-008-02 passed strict CI and axiom audit at 58c12c34. Study 009 Part A: six declarations accepted at 9b99b4f3; Part B accepted at d37cae13 (holomorphicity); Part C accepted at f0c53a68 (agreement on Re(s)>1); Part D accepted at c252af28 (identity and full Euler estimate). Study 010 Part A accepted at f1a24167; Part B accepted at ab0dc04d (positive scaling); Part C accepted at c03b7926; Part D (real-axis obstruction): FV-010-05 failed on two technical proof steps; FV-010-06/07 failed on power coercion; FV-010-08 produced eight clean axiom reports but failed strict lint; FV-010-09 passed strict CI and statement/axiom review at 9fff1f5b. All 95 declarations formally accepted; Study 010 Parts A–D FORMAL-VERIFIED. Universal Möbius directional condition remains OPEN. Study 011 Part A: exact optimization of the unrestricted inverse score; 108 declarations accepted; Study 011 Parts A–B FORMAL-VERIFIED (FV-011-01/02); Part C correlated error and dominance obstruction, FV-011-04 FORMAL-VERIFIED after technical correction; 116/116 accepted. RP-008 LIMITED (F-011). Part D midpoint kernel (RP-009), FV-011-05 failed on technical elaboration; FV-011-06 failed on local constant inference and strict lint; FV-011-07 produced five clean reports but failed strict lint; FV-011-08 FORMAL-VERIFIED, 121/121 accepted; Part E second-order odd-sieve enclosure, FV-011-09 FORMAL-VERIFIED, 129/129 accepted; Part F endpoint baseline: FV-011-10 failed on four technical proof sites; FV-011-11/12 failed on the remaining budget ratio identifier; FV-011-13 FORMAL-VERIFIED at 9b8d6be1 (140 of 140 accepted under the charter mathematical gate). HA-002: complete 140-root audited dependency closure validated twice; local Lean reproduction deferred. Part G FV-011-14 FORMAL-VERIFIED, 145/145 accepted; dependency audit passed. Part H FV-011-15 signed directional comparison PAPER-PROVED, 150-name gate pending. RH OPEN.

- [Research charter v0.4](research/charter.md)
- [Proof capability inventory](research/proof-capabilities.md)
- [Missing mathematical tools](research/missing-tools.md)
- [Creative synthesis register](research/proof-synthesis.md)
- [Research path register and obstruction atlas](research/research-paths.md)
- [Research register](research/register.md)
- [Research decisions](research/decision-log.md)
- [Mathematical dependency map](research/dependency-graph.md)
- [Failed approaches and obstructions](research/failed-approaches.md)
- [Mathematical insights](research/insights.md)
- [Living proof narrative](research/proof-narrative.md)
- [Study 001](studies/001-symmetry-obstruction.md)
- [Study 002](studies/002-half-strip-reduction.md)
- [Study 003](studies/003-exact-target.md)
- [Study 004](studies/004-nonvanishing-certificates.md)
- [Study 005](studies/005-finite-convolution.md)
- [Study 006](studies/006-euler-approximation.md)
- [Study 007](studies/007-euler-cell-error.md)
- [Study 008](studies/008-euler-convergence.md)
- [Study 009](studies/009-euler-limit-identification.md)
- [Study 010](studies/010-certificate-attainability.md)
- [Study 011](studies/011-inverse-score-optimality.md)
- [Lean sources](IRHR/Foundations.lean)
- [CI](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions)

## Reproduce

Install elan, then use the pinned Lean/mathlib v4.19.0 environment:
```sh
lake exe cache get
lake build
lake env lean -DwarningAsError=true IRHR/Foundations.lean
```

Do not use a newer mathematical dependency without documenting its provenance and checking the independence policy.

## Independent audit and reproduction
See [historical audit](research/historical-audit-001.md) and [mechanical dependency extraction protocol](research/proof-term-audit.md). HA-002 validated the 140-root closure twice; three module-wide compiler references remain separately recorded. Local Lean rebuild remains outstanding.


Current research checkpoint (2026-11-30): FV-012-07 FORMAL-VERIFIED, 252 accepted after independent artifact traversal; FV-012-08 abstract contraction submission pending. Study 012I Mertens-strength diagnostics motivate suspension of RP-014, candidate RP-015 theta-kernel structure. RH OPEN. See research/register.md and research/decision-log.md.


Current checkpoint: FV-012-08 FORMAL-VERIFIED, 253 accepted. RP-014 suspended; Study 013A/RP-015 explores completed xi theta kernel, actual explicit log-curvature bound and countermodel to generic constant strong log concavity (paper). FV-013-01 finite variance core pending. RH OPEN.


Current checkpoint (2026-11-30): FV-013-01 FORMAL-VERIFIED, 255 accepted. Study 013B paper countermodel preserves exact theta curvature profile under tiny frequency-dependent perturbations; geometry-only subroute obstructed, RP-015 exact theta structure exploratory. FV-013-02 finite determinant cancellation pending. RH OPEN.


Current checkpoint (2026-12-01): FV-013-03 FORMAL-VERIFIED, 256 accepted. 013C fixed reflected theta cutoff loses modular derivative cancellation and has eventually negative spectral gap (paper); RP-015b remains exploratory for exact modular arithmetic. FV-013-04 two finite algebra statements pending. RH OPEN.


Current checkpoint (2026-12-01): FV-013-04 FORMAL-VERIFIED, 258 accepted. 013D smooth symmetric dyadic theta pairing and zero-preserving factor paper-only, classical eta relation, no independent nonvanishing. RP-015b2 exploratory; FV-013-05 two finite factor lemmas pending. RH OPEN.


Current checkpoint (2026-12-01): FV-013-06 FORMAL-VERIFIED, 260 accepted. 013E paper actual eta pair mass grows as t^(1-sigma), signed mean-square bounded; uniform all-pair direction/absolute mass criterion obstructed. RP-015b2 cancellation-aware exploration; FV-013-07 two finite phase statements pending. RH OPEN.


Current checkpoint (2026-12-01): FV-013-07 FORMAL-VERIFIED, 262 accepted. 013F paper adaptive consecutive block mass bound and density-one obstruction to subcritical uniform cone/ratio certificates. FV-013-08 finite weighted projection lemma pending. RH OPEN.


Current checkpoint (2026-12-01): FV-013-08 FORMAL-VERIFIED, 263 accepted. 013G paper sharp dyadic mean-square eta inversion obstruction for fixed ordinary Dirichlet polynomials, infimum 1-2^(2sigma-2); not a zeta or RH obstruction. FV-013-09 two finite lemmas pending. RH OPEN.


Current checkpoint (2026-12-01): FV-013-09 FORMAL-VERIFIED, 265 accepted. D-046 prioritizes direct zero-imprint/local arithmetic detection (RP-016), suspends RP-015 refinements. Study 014A classical calibration PAPER-PROVED, weaker than published zero-free regions; FV-014-01 one scalar calibration pending. Analytic formalization and fixed right-half-strip separation OPEN. RH OPEN.


Current checkpoint (2026-12-01): FV-014-01 FORMAL-VERIFIED, 266 accepted. 014B reflected two-anchor positive detector and quartic tail, conservative calibration 1-1/[24(log|t|+8)] PAPER-PROVED, weaker than published regions. Local background remains logarithmic. FV-014-02 three rational/order statements pending; RP-016 exploratory. RH OPEN.


Current checkpoint (2026-12-01): FV-014-02 FORMAL-VERIFIED, 269 accepted. 014C finite Jensen detector with executed interval calibration at height 14 (N=64,M=4096), bounded rectangle only, analytic and numerical proof not Lean-verified. FV-014-03 rational containment pending. RP-016 exploratory; RH OPEN.


Current checkpoint (2026-12-02): FV-014-03 FORMAL-VERIFIED, 270 accepted. 014D finite inverse Taylor zero-imprint and executed bounded EM/interval calibration (t=14, residual <0.013, rectangle Re>=0.56). FV-014-04 two scalar/geometric declarations pending. Analytic formalization and high-height signed estimate OPEN. RH OPEN.

Current checkpoint (2026-12-02): FV-014-04 FORMAL-VERIFIED, 272 accepted; archives reconciled. 014E PAPER-PROVED exact asymptotic growing-order inverse-moment slope encodes rightmost high-height zero boundary; finite triangular equivalence with log-derivative coefficients. FV-014-05 one finite sum bound pending. No new zero-free region. RP-016 active, moment-only refinements suspended pragmatically. RH OPEN.

Current checkpoint (2026-12-02): FV-014-05 FORMAL-VERIFIED, 273 accepted. Independent raw-log, artifact rehash and graph traversal completed at exact a9eee7157dc26f23b290fc4d0b8bc965ec16c3fe. 014E analytical slope theorem PAPER-PROVED; no new region; RP-016 active, RP-016a suspended. External archive pending. RH OPEN.

Current checkpoint (2026-12-02): FV-014-05 accepted (273); external archive partial, validation present, graph missing. 014F PAPER-PROVED: exact analytic critical-line suppression obstruction, quantitative finite-bandwidth/normalization tradeoff via Jensen and unconditional simple-zero density; finite interpolation possible at cost. FV-014-06 two scalar/geometric declarations pending; RP-016 active, exact cumulative annihilation route limited. RH OPEN.

Current checkpoint (2026-12-03): FV-014-06 FORMAL-VERIFIED, 275 accepted; FV-014-05 archive complete by listing/size, FV-014-06 pending. 014G PAPER-PROVED positive horizontal response with prime-gap rapid total cancellation, negative-part background and low-band model ambiguity. FV-014-07 one finite scalar bound pending. RP-016 active; RH OPEN.

Current checkpoint (2026-12-03): FV-014-07 FORMAL-VERIFIED, 276 accepted; FV-014-06 archive complete, FV-014-07 pending. 014H PAPER-PROVED: localized Weil quadratic tests with support length <=(2-epsilon)log log t and derivative ratio <=t^(1-alpha) are eventually positive unconditionally, despite a possible negative target pair. FV-014-08 exact pair identity pending; no new region. RH OPEN.


Current checkpoint (2026-12-03): FV-014-08 FORMAL-VERIFIED, 277 accepted after independent logs, original ZIP SHA256 and graph traversal. FV-014-07/08 external archives independently rehashed, COMPLETE. D-054 owner anti-compensation priority: fixed substrip Re>=3/4 at large heights. 014I/014J PAPER-PROVED sharp pair response, separated-packet signed prime/off-line compensation constraint and independent mean-square estimate; pointwise exceptional heights and off-line clusters OPEN. 014D integrated verification priority; no new exclusion. RH OPEN.


Current checkpoint (2026-12-03): 014K PAPER-PROVED multi-scale compensation at locally rightmost zeros; either arithmetic exception (count O_epsilon(T^(1/2+epsilon)) for fixed tests) or any fixed number of distinct near-maximal neighbors in shrinking disjoint annuli. No new region, not a global density estimate. D-055. FV-014-09 analytic 014D residual propagation interface pending; 277 accepted. RH OPEN.


Current checkpoint (2026-12-03): FV-014-09 FORMAL-VERIFIED, 278 accepted, independent raw-log, SHA256 and graph checks complete. Actual-zeta factored residual disk certificate accepted at 9d955b85c0e6109af74d759c0b14bef366bc131b; concrete 014D factorization and numerical bounds still OPEN. 014K PAPER-PROVED; FV-014-09 external archive pending. RH OPEN.


Current checkpoint (2026-12-03): FV-014-09 archive COMPLETE with Drive SHA256 rehash. 014L PAPER-PROVED abstract full quadratic sampling ambiguity and finite local approximation, exact model resolving threshold. Phase-only refinements suspended D-057; actual zeta constraints remain OPEN. FV-014-10 analytic order/factor certificate candidates pending (278 accepted). RH OPEN.


Current checkpoint (2026-12-03): FV-014-10 FORMAL-VERIFIED, 280 accepted after independent logs, SHA256 and graph checks. Analytic residual factor from vanishing order and actual-zeta disk order certificate accepted. Concrete Taylor/EM and numerical bounds remain OPEN; 014L PAPER-PROVED, phase-only refinement suspended. FV-014-10 archive pending. RH OPEN.


Archive checkpoint (2026-12-03): FV-014-10 external archive COMPLETE, both Drive ZIPs independently rehashed and matched. D-059. 280 accepted, no change to proof scope. RH OPEN.


Current checkpoint (2026-12-03): 014M PAPER-PROVED actual prime-frequency cross trace and quantitative lattice-deformation constraint (both ideal grids; not an off-line-zero exclusion). D-060. FV-014-11 Taylor coefficient/order and integrated approximate residual candidates pending, 280 accepted, FV-014-10 archive complete. RH OPEN.


Current checkpoint (2026-12-03): FV-014-11 FORMAL-VERIFIED, 282 accepted after independent raw logs, SHA256 and graph checks. Taylor coefficient cancellation to order and actual-zeta approximate residual certificate accepted at 8b49f94a978b654d101a539ac2ce954bb15d22e8. Concrete EM instantiation and numerical certification OPEN. 014M PAPER-PROVED; FV-014-11 archive pending. RH OPEN.


Archive checkpoint (2026-12-03): FV-014-11 external archive COMPLETE, both Drive ZIPs independently rehashed and matched. D-062. 282 accepted, no change to proof scope. RH OPEN.


Current checkpoint (2026-12-03): 014N PAPER-PROVED arithmetic-aware displaced-pair model below c loglog T, c<4, with uniform o(1) matching of actual test values under stated hypotheses. Not actual zeros. D-063. FV-014-12 concrete EM/polynomial certificate candidates pending (282 accepted); FV-014-11 archive complete. RH OPEN.


Current checkpoint (2026-12-03): FV-014-12 FORMAL-VERIFIED, 286 accepted after independent raw logs, SHA256 and graph checks. Concrete EM/polynomial specialization accepted at 53476a15d5269985eb039eae246a5eaf4b54e4f6. Actual Taylor series cancellation, EM remainder, boundary and numerical bounds remain OPEN. 014N PAPER-PROVED; FV-014-12 archive pending. RH OPEN.


Archive checkpoint (2026-12-03): FV-014-12 external archive COMPLETE, both Drive ZIPs independently rehashed and matched. D-065. 286 accepted, no change to proof scope. RH OPEN.


Current checkpoint: 014O PAPER-PROVED Taylor algebra and reuse of verified Euler error for outer zeta modulus; FV-014-13 six candidates pending, 286 accepted, FV-014-12 archive complete. D-066. Full EM Taylor assembly, remainder and numeric bounds OPEN; RH OPEN.


Current checkpoint (2026-12-03): FV-014-13 FORMAL-VERIFIED, 292 accepted after independent raw logs, SHA256 and graph checks. Taylor product, EM summand coefficients, automatic correction and actual zeta modulus accepted at 58de9cfba7d6177ebffc81fb0be5d9e4d2ca2ae9. Complete EM Taylor assembly, remainder, geometry and numerical bounds OPEN. FV-014-13 archive pending. RH OPEN.


Archive checkpoint (2026-12-03): FV-014-13 external archive COMPLETE; both stored Drive ZIPs independently rehashed and matched. D-068. 292 accepted; RH OPEN.


Current checkpoint: 014P PAPER-PROVED complete explicit EM Taylor assembly, FV-014-14 nine candidates pending, 292 accepted, FV-014-13 archive complete. D-069. Remainder, geometry and numerical certificate OPEN; RH OPEN.


Current checkpoint (2026-12-03): FV-014-14 FORMAL-VERIFIED, 301 accepted after independent raw logs, SHA256 and graph checks at 072bace7d979a8922648c0ef0cc468e870647ac7. Complete EM Taylor assembly and integrated automatic correction certified under remaining geometric/approximation/numerical hypotheses. Actual remainder, geometry and numerical enclosure OPEN. FV-014-14 archive pending. RH OPEN.


Archive checkpoint (2026-12-03): FV-014-14 external archive COMPLETE; both Drive ZIPs independently rehashed and matched. D-071. 301 accepted; RH OPEN.


Current checkpoint: 014Q PAPER-PROVED actual sixth-order EM remainder via local kernel; FV-014-15 fourteen candidates pending, 301 accepted, FV-014-14 archive complete. D-072. No new zero-free region; RH OPEN.


Current checkpoint (2026-12-03): FV-014-15 FORMAL-VERIFIED, 315 accepted after independent raw logs, SHA256 and graph checks at baa83d3f6df4bc79e3ac54825737eb618e02d715. Actual sixth-order EM remainder for concrete emThree verified. Uniform disk geometry, error specialization and concrete numerical enclosure OPEN. FV-014-15 archive pending. RH OPEN.


Archive checkpoint (2026-12-03): FV-014-15 external archive COMPLETE; both stored ZIPs independently rehashed and matched. D-074. 315 accepted; RH OPEN.


Current checkpoint: 014R PAPER-PROVED uniform calibration disk budgets and integrated certificate, FV-014-16 seven candidates pending, 315 accepted, FV-014-15 external archive complete. D-075. Numerical enclosures OPEN; RH OPEN.


Current checkpoint (2026-12-03): FV-014-16 FORMAL-VERIFIED, 322 accepted after independent raw logs, SHA256 and graph checks at 014358b92b52990134115f21b3afebd64f5042c2. Integrated calibration disk certificate with derived analytic/geometry budgets verified; explicit finite coefficient inequality remains the substantive hypothesis. Concrete numerical enclosure and rectangle embedding OPEN. FV-014-16 archive pending. RH OPEN.


014S COMPUTATIONALLY-CHECKED: exact integer outward interval check at t=14,N=128,k=221,q=35/37 with rational centers and inverse coefficients. Coarse budget <0.054. Paper enclosure proof; actual Lean coefficient enclosures OPEN. FV-014-16 external archive PENDING, one upload incomplete per user; work continues. 322 accepted; RH OPEN.


FV-014-17 PENDING: 014S certified-inequality bridge from true Taylor coefficient enclosures, inverse polynomial budget, approximate convolution residuals to the height-14 concrete calibration disk certificate. Seven source candidates, 329 exact targets, 322 accepted. Exact integer computation already PASS outside Lean; actual transcendental/finite arithmetic enclosure proofs OPEN. FV-014-16 external archive still PENDING. No new region; RH OPEN.


Current checkpoint: FV-014-16 archive COMPLETE (D-079), FV-014-17 FORMAL-VERIFIED (D-080), 329 accepted. Height-14 conditional certificate and error propagation verified; actual rational coefficient enclosure and data proofs OPEN. FV-014-17 archive pending. RH OPEN.


FV-014-18 PENDING (2026-12-03): 014T actual log/exp enclosure candidates and a concrete rational enclosure of log 2. Three exact new targets, 332 submitted, 329 accepted. Reuse of pinned Mathlib series and exponential remainder; no further generic conditional certificate layer. Concrete full EM coefficient and rational residual proofs OPEN; no new zero-free region. RH OPEN. FV-014-17 archive files and Drive-reported SHA256 match recorded originals; independent local ZIP rehash not repeated.


D-083 (2026-12-03): FV-014-18 FORMAL-VERIFIED at d71c8ed54d1b43d7ef6c6d45ad8dae1b5d29f16c after independent raw-log parsing, original ZIP SHA256 and full graph traversal. 332 accepted. Actual log/exp bounds and concrete rational log 2 enclosure verified. Next: dyadic log reduction and actual exponential argument reduction with certified propagation, followed by concrete Taylor data. No new zero-free region. FV-014-17 archive COMPLETE (D-082); FV-014-18 archive PENDING. RH OPEN.


D-084 (2026-12-03): FV-014-18 external archive COMPLETE. Both ZIPs independently downloaded from https://drive.google.com/drive/folders/1duNjtOxnBq8ACDZJpQurfQHWUD1TLjXx and locally SHA256-rehashed, matching GitHub originals: graph file 1bjVove32h2QcJQLxvm7quu5vI2e7dc-Q, 11773026 bytes, 172ddb003556fbf08c0c4059a56b64beab6eddd7b3b51634e19c0bcdca65240a; validation file 1AGCkA-SMU_Rz6eX7VDp0OabbIZyeVzvO, 13013 bytes, 7fea36c1f021b5f24b71659458ec8e0ddcd8b78ca7121788c15f68bd1a404254. 332 accepted; local rebuild and Git Bundle pending.

D-085 (2026-12-03): 014U PAPER-PROVED. Dyadic normalized log approximation and error bound, controlled complex squaring, dyadic actual exponential and concrete uniform height-14 Dirichlet factor truncation for 1<=n<=128. FV-014-19 PENDING, six candidates, 338 targets, 332 accepted. True logarithms still occur in the exponential input: rational input perturbation and coefficient recurrence/data verification remain OPEN. No new disk exclusion or zero-free region. RH OPEN.


D-086 (2026-12-03): FV-014-19 FORMAL-VERIFIED at 73aad49bc3890fdde5444e64bc41c9764bee5dd0 after independent raw-log parsing, ZIP SHA256 recomputation and complete graph traversal. 338 accepted. Normalized/dyadic log and exponential scaling/error bounds including actual height-14 Dirichlet truncation verified. Actual logarithm still occurs in the input. Next: certified input perturbation on the left half-plane and concrete rational evaluation, then coefficient recurrence/data verification. No new zero-free region. FV-014-18 archive COMPLETE; FV-014-19 archive PENDING. RH OPEN.


D-087 (2026-12-03): FV-014-19 external archive COMPLETE. Both ZIPs independently downloaded from https://drive.google.com/drive/folders/1L2LP639v_D7To8aovbpSvnZxMDLqJW8- and locally SHA256-rehashed via sha256sum, matching originals: graph file 1WgxBdralZ-k6hQGxABJFNG_BHaPa3fjO, 11784180 bytes, a8dab0cd18fda962ce09cd3180a7f2ade5a98a0a7bc0795146453512db91a136; validation file 1FyX8vKfwHqBIvmwX761KFzp59dn6vQMI, 13207 bytes, 05e677b14a884ec824679974ba91be3b0bb5f3d7dcff9a5a54ce4d263dc04a99. 338 accepted; local rebuild and Git Bundle pending.

D-088 (2026-12-03): 014V PAPER-PROVED, FV-014-20 PENDING: six new candidates, 344 targets, 338 accepted. Left-half-plane actual complex exponential nonexpansiveness, rational normalized log cast/nonnegativity, computable Nat.log dyadic normalization and refined uniform log bound 8/10^15 for 1<=n<=128, scaled exponential with real input and concrete Dirichlet factor error <=10^-12 using a rational log input. Exact rational complex evaluation/rounding and all coefficient and residual verification remain OPEN. No new disk exclusion or zero-free region. RH OPEN.


D-089 (2026-12-03): FV-014-20 FORMAL-VERIFIED at 9ed9b4bf4b72931cf479e8d118af3252604dc8d7 after independent raw-log parsing, actual ZIP SHA256 recomputation and complete graph traversal. 344 accepted. Actual rational-log input Dirichlet enclosure <=10^-12 for n=1..128 verified. Two new module-wide unresolved normalizedLogRat compiler-shaped references outside audited proof closure retained; exact origin OPEN, zero unresolved inside audited closure. Next: rational-coordinate evaluation/rounding, coefficient and residual verification. No new zero-free region. FV-014-19 archive COMPLETE; FV-014-20 archive PENDING. RH OPEN.


D-090 (2026-12-03): FV-014-20 external archive COMPLETE. Both ZIPs independently downloaded from https://drive.google.com/drive/folders/1raWwPA0i8BWCZEqxMmEMkLwnF-A5qNg6 and locally rehashed with sha256sum, matching originals: graph file 15utVd5nt1k2oGH-ZtzvzHa7kg48UolnK, 11804731 bytes, f3c2f9e6eeff0388a7112af6e2459fa0e8e4df167213d1cbfa38f360a1581a5b; validation file 1hmUrJUglsEoRdt1fPLoUOT8Kbz87mPVj, 13604 bytes, 94e943fdc91029f63ace049b30aa12d40c1d83c65909a334f8f881f971ef2726. 344 accepted; local rebuild and Git Bundle pending.

D-091 (2026-12-03): 014W PAPER-PROVED, FV-014-21 PENDING: eleven new candidates, 355 targets, 344 accepted. Computable rational-coordinate addition, multiplication, scaling, power and Taylor polynomial; floor-grid error, rounded repeated squaring, concrete executable rational-coordinate Dirichlet approximation with uniform error <=10^-12. External Python Fraction checked all 128 inputs, 1024 rounding steps and exact error budgets; max final denominator bit length 60. This is not a Lean build or verification of numerical output against zeta. Actual coefficient recurrence, data/residual verification and disk/rectangle exclusion OPEN. No new zero-free region. RH OPEN.


D-092 (2026-12-03): FV-014-21 FORMAL-VERIFIED at 99b412490600cb2eb9a7c70a2e1d61b48dce20a2 after independent raw-log parsing, actual ZIP SHA256 recomputation and full graph traversal. 355 accepted. Concrete computable rational-coordinate rounded Dirichlet factor enclosure <=10^-12 for n=1..128 verified. Nineteen module-wide unresolved references retained outside proof closure (12 new); all incoming sources end in ._cstage2, independently checked; compiler execution completeness not claimed. Zero unresolved inside audited closure. Next: actual coefficient recurrence and error propagation, EM corrections and residual verification. No new zero-free region. FV-014-20 archive COMPLETE; FV-014-21 archive PENDING. RH OPEN.


D-093 (2026-12-03): FV-014-21 archive COMPLETE. Both ZIPs independently downloaded from https://drive.google.com/drive/folders/1pP49zXvoaavj9OwlgZLFf87UurUi9BeP and locally rehashed using sha256sum: graph file 1d6-CPFsO9zv9dDBy7UX_e_90QNYJ4wg2, 11825774 bytes, 7b7b082aacd09bfa67b84fe7447677d949c6849c19630c42c73e5078c57f2b00; validation file 1Fqreif_Bui80cEEOIHn6NQAihL2dWPLy, 14799 bytes, f22358c976fd1b8ad16c364b5c11c47d4a672491dabbde1b556fe0fae4b216e4. Both match original bytes. 355 accepted. Local Lean rebuild and Git Bundle pending.

D-094 (2026-12-03): 014X PAPER-PROVED, FV-014-22 PENDING: nine new candidates, 364 targets, 355 accepted. Sharpen existing concrete Dirichlet factor to 2/10^13 using unchanged error analysis; exact emDirichletSeries coefficient recurrence; rational rounded recurrence with piecewise error and norm budgets; uniform actual coefficient error <=2500/10^15 for n=1..128, all j; finite sum of first 127 Dirichlet terms error <=317500/10^15, leaving room in 10^-9 total coefficient budget. Euler--Maclaurin corrections, complete coefficient data, residual and disk/rectangle certification OPEN. No new zero-free region. RH OPEN.


D-095 (2026-12-03): FV-014-22 FORMAL-VERIFIED at 72a862699deeb9edc264d9acd0bcf7134666fff2 after independent raw-log parsing, actual ZIP SHA256 recomputation and full graph traversal. 364 accepted. Actual Dirichlet coefficient recurrence, computable rounded coefficient enclosure <=2.5*10^-12 at all natural orders for n=1..128, and first 127 Dirichlet sum enclosure <=3.175*10^-10 verified. Twenty-five module-wide unresolved references retained outside proof closure (6 new); all immediate incoming sources end in ._cstage2, independently checked; compiler execution completeness not claimed. Zero unresolved inside audited closure. Next: actual EM correction coefficients, full coefficient and inverse residual verification. No new zero-free region. FV-014-21 archive COMPLETE; FV-014-22 archive PENDING. RH OPEN.


D-096 (2026-12-03): FV-014-22 external archive COMPLETE. Both ZIPs downloaded from https://drive.google.com/drive/folders/1wJ4ODiJnLnrqtsFcgBClBxUYFwBAkNk7 and locally rehashed by sha256sum, matching originals: graph file 1qkm507hZOYQJTElwdUlSrIF7xR_-o7Yc, 11850177 bytes, 6cb15a8a8ad4d953a5022e357054da50b5258ab74097260c442efabf93cfec92; validation file 1VErR9c-FFhFaROT26gqA9T8Wt24lxcCm, 15725 bytes, 95ffc4300516dc0b926fda0ca8310ea33ca2b4f659568ba4df75d0e45df6cb58. 364 accepted. Local Lean rebuild and Git Bundle pending.

D-097 (2026-12-03): 014Y-A PAPER-PROVED, FV-014-23 PENDING: eleven candidates, 375 targets, 364 accepted. Exact rational reciprocal of s0-1; exact rational reciprocal coefficients, geometric finite mass <=1/8, generic rational convolution embedding and weighted error, actual pole correction enclosure <=4*10^-11 at every order, combined Dirichlet plus pole enclosure <=3.575*10^-10. Remaining 6.425*10^-10 in full 10^-9 coefficient budget. Bernoulli polynomial correction and full coefficient/residual certification OPEN. No new zero-free region. RH OPEN.


D-098 (2026-12-03 UTC): FV-014-23 FORMAL-VERIFIED at 280822d2dbe913e70c6fde5bdc56bc751461590e after independent raw-log parsing, actual ZIP SHA256 recomputation and full graph traversal. 375 accepted. Exact reciprocal coefficients, finite norm mass <=1/8, rational convolution error, actual pole correction enclosure <=4*10^-11 and Dirichlet plus pole enclosure <=3.575*10^-10 at every natural order verified. Thirty-seven module-wide unresolved references retained outside proof closure (12 new); all immediate incoming sources end in ._cstage2, independently checked; compiler execution completeness not claimed. Zero unresolved inside audited closure. Next: exact Bernoulli polynomial coefficients and full EM coefficient enclosure, then inverse residual. No new zero-free region. FV-014-22 archive COMPLETE; FV-014-23 archive PENDING. RH OPEN.


D-099 (2026-12-03 UTC): FV-014-23 external archive COMPLETE. Both ZIPs downloaded from https://drive.google.com/drive/folders/1THTjK9EbxKO4Jw2IAKbSAUhrZbg6MlMr and locally rehashed by sha256sum; both match originals: graph file 1YyAWi-A63LzCjWeKsq0HDHZM4NxgwukC, 11871663 bytes, 5b6d04347965eb0e4945d61995b2bfcb5b15c492832ada081ae808f9ec927065; validation file 1YUfEibjOP4tLTbCi7p9cOaficXyHREk7, 17035 bytes, 3d651496881a077a265029dac3c5a458e1652818efd4979d283388791cd2277b. Optional audit script not in archive folder; two required artifacts complete. 375 accepted.

D-100 (2026-12-03 UTC): 014Y-B PAPER-PROVED, FV-014-24 PENDING: fifteen candidates, 390 targets, 375 accepted. Exact rational affine/product Bernoulli coefficients tied to actual emBernoulliSeries; support j<=5; six rational L1 checks <=1 each, uniform mass <=6; Bernoulli correction enclosure <=1.5*10^-11; full actual emThreeSeries 128 coefficient enclosure <=3.725*10^-10 at every natural order. Remaining 6.275*10^-10 of 10^-9 allowance for further rounding/data. Complete numerical coefficient data, inverse residual and disk/rectangle instantiation OPEN. No new zero-free region. RH OPEN.


D-101 (2026-12-03 UTC; 2026-12-04 Algeria): FV-014-24 FORMAL-VERIFIED at 9bebe6288642ad3b71d740adf032d49503b963af after independent raw-log parsing, actual ZIP SHA256 recomputation and full graph traversal. 390 accepted. Exact Bernoulli coefficient embedding/support, structural norm <=1 for j<6, mass <=6, correction enclosure <=1.5*10^-11 and full actual emThreeSeries coefficient enclosure <=3.725*10^-10 at all natural orders verified. Sixty-three module-wide unresolved references retained outside proof closure (26 new); all immediate incoming sources end ._cstage2; zero inside audited closure. No compiler execution completeness claim. Next 014Z: certified finite coefficient data, efficient rational rounding and inverse residual, not merely evaluating the current nested algorithms. No new zero-free region. FV-014-23 archive COMPLETE; FV-014-24 archive PENDING. RH OPEN.


D-102 (2026-12-04 Algeria / 2026-12-03 UTC): FV-014-24 external archive COMPLETE. Both original ZIPs found in https://drive.google.com/drive/folders/1ZYjkkyrqasT_84BHlMXzC_ToPGFi2AO4, downloaded, and independently rehashed with sha256sum in the local working container. Graph file 13ArTKn08Q3Jsp8c4Cuav0H4sHlLxSAyh: 11905572 bytes, SHA256 415189247c35449c4bb487ead618a3d78b684564991f98747458f07ed5c4f92e. Validation file 1Y7PWkRn5O72lPo8jYcKZANujJu2Sx6Rs: 18886 bytes, SHA256 042990f05a889374251b04f155246b1d571557dc9f04ec6e83d7dadd0dd04751. Both actual downloaded digests match Drive metadata and original GitHub artifact digests. Optional irhr_audit390.py absent from folder, not required. 390 accepted declarations per D-101; next study 014Z not started in this archive-only checkpoint. Local Lean rebuild and Git Bundle pending. RH OPEN.


D-103 (2026-12-04): 014Z-A PAPER-PROVED / FV-014-25 PENDING: 14 candidates, 404 targets, 390 accepted. Integer grid D=10^18; exact embedding of gridEncode into rcRound, full EM coefficient enclosure <=372500002/10^18; integer pair convolution and residual numerator at denominator D^2, integer budget <=100D and residual L1 <=10^28 imply actual calibration_height14_certificate conditional on table equality to calibrationEMGrid. Exact Python Fraction experiment on 221 coefficients and inverse coefficients PASS: inverse L1 numerator 73197024329532704704, max residual L1 numerator 873608409741845611 at j=22; output SHA256 23ff5a568e99ebd7930b3f2834c46a5748a636f8bd69c17ea799a33ff8a44bc1. Data equality and finite integer inequalities remain unverified in Lean. No native_decide; no new zero-free region. FV-014-24 archive COMPLETE D-102; RH OPEN.


D-104 (2026-12-04): FV-014-25 FORMAL-VERIFIED at eafaa9bbe41ba593c3f3205654e3c81b8a05c0d0 after independent raw-log parsing, actual ZIP rehash and full graph traversal. 404 accepted. Fixed-grid embedding, convolution, integer inverse budget/residual bounds, coefficient enclosure <=372500002/10^18 and conditional table-to-disk certificate verified. 73 unresolved references outside audited proof closure (10 new), all immediate sources end ._cstage2; zero inside. Compiler completeness not claimed. Next 014Z-B: efficient kernel-checkable finite coefficient data, then certify inverse budget and residual inequalities. No new zero-free region. FV-014-25 archive PENDING. Preserve LV-001-08D for FV-014-21; local verification of this batch pending. RH OPEN.


D-105 (2026-12-04): FV-014-25 external archive COMPLETE. Both original ZIPs found in https://drive.google.com/drive/folders/1zLvKYalbDQ1Wu4fzP46rvhLSUpiU9kxQ, downloaded and locally rehashed with sha256sum. Graph file 1FeCmtaCJqJrTJ5WPujUX17X38LAW5r0R: 11923460 bytes, d0b31d9c8c011dfa00ad4cb3ad739b716a22ddcbd6c36417053e870407fdbb6a; validation file 1SeHNjtByUyaLEg-FMEayDzI_8Xv-85OW: 20474 bytes, 4745639b9617f2df3f868d8652de427ead06b2f72567b6966f3698bd9d6e278a. Actual digests match metadata and GitHub. No Drive writes. Optional audit script absent, not required. 404 accepted.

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

D-123 (2026-12-04): FV-014-31 FORMAL-VERIFIED at f5564a95a2c7182d9f18ee76403d9e694635b08f, strict run 47315228787/job 144980441043 PASS (491 exact explicit names, all allowed axioms, no missing/duplicate/unexpected reports); dependency run 47315228755/extract 144980440960, validate 144985605775 PASS. 491 audited roots, 2987 project roots, 57813 module-reachable records, 54398 audited kernel declarations, 2091733 edges, 56281 edge sources, zero missing roots/unresolved inside audited closure. 1489 unresolved outside closure retained (three new not independently classified). All 18 new declarations accepted, including recurrence and sum equality for arbitrary degree and four pilots. Archive PENDING under D-117: graph artifact 15829864499, 12142731 bytes, SHA256 76dac5acb9e4990af3114d3fddb6e697cdbb5e5e019f4fac3415d5896cf9a8b1; validation 15831910835, 56513 bytes, SHA256 e0ad9b4322a14e3864baf42ce18e0e46ff5e4e898affaded5fa70d12dd5db5dd; both expire 2027-03-04. No Drive action or local Lean rebuild. Intervening commit d6d1a355 preserves owner-approved VA/LV policy and is included without modification. M2 computational infrastructure; no new LV now; not an independent anti-compensation result.

D-124 (2026-12-04): 014Z-B4b / FV-014-32 PENDING. Investigate exact absorbing rounded tail rather than certifying 221 large sums independently. BigInt recomputation of actual stored log/exp pairs across all 128 rows through j=220 found maximum first-zero index 31, attained in 21 rows; 56320 signed floor inequalities checked; sum last nonzero index 30, sum at j=30=(-16,-5). Repeat computation through j=31 checked 7936 signed floor inequalities; witness row n=100 at j=30=(0,-1) nonzero. Establish general zero absorption, 128 private row certificates at 31, 16 audited blocks, aggregate zero at 31, universal tail j>=31 by induction, sum zero for m<=128 and analytic sum tail enclosure, plus nonzero row witness at 30. 23 new explicit targets, 514 total / 491 accepted; private rows included in audited dependency closure. Existing resource limits scoped per row, unchanged global gates. Only rounded computational coefficients vanish; true analytic coefficients and EM pole/correction need not vanish. This reduces nontrivial Dirichlet sum entries from 221 to 31 (190 automatic zeros); full low-degree sums and corrections still pending. M2 computational checkpoint, no new LV under owner-approved milestone policy; no new zero exclusion, no evidence of independent high-height anti-compensation. No local Lean build or new axioms. RH OPEN.

D-125 (2026-12-04): FV-014-31 archive COMPLETE, independently rechecked reported GitHub and Google Drive metadata in the resumed session, not a local ZIP byte rehash. Folder https://drive.google.com/drive/folders/1ohlHiOOKlRbSdAydLyuhY3l3dooi8jRk is a direct child of active root 1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG. Both ZIPs are direct children of the FV folder; names, sizes and SHA256 metadata match artifacts of dependency run 47315228755 at f5564a95a2c7182d9f18ee76403d9e694635b08f. Graph artifact 15829864499, Drive 1lco6k0XIypbmGf_JjM0LD92WbbIE4kJa, 12142731 bytes, SHA256 76dac5acb9e4990af3114d3fddb6e697cdbb5e5e019f4fac3415d5896cf9a8b1; validation artifact 15831910835, Drive 1Fwm0nrU7PEV75m_sv6GEkHHBK-tdmCnW, 56513 bytes, SHA256 e0ad9b4322a14e3864baf42ce18e0e46ff5e4e898affaded5fa70d12dd5db5dd. No Drive writes. Formal acceptance remains D-123; outside-closure references remain diagnostic.

FV-014-32 attempt 1 FAILED at 1812abcdce5792b6477d2da123bc105f141d4a12: strict run 47319134363/job 144993768453 and dependency run 47319134411/extract 144993768682 (validate 144998359227 skipped). Both actual build logs report DirichletTail.lean:1798:14 unsolved goal gridAdd (0,0) (0,0) = (0,0) after the inductive rewrites. The other 21/23 explicit new declarations report only allowed axioms; grid_dirichlet_sum_zero_tail and dependent dirichlet_sum_tail_enclosure report sorryAx in failed elaboration. No artifacts from either failed run. Fix: close the residual definitional equality with rfl after the existing rw, using gridAdd's actual definition (coordinatewise Int addition). No changes to theorem statements, numerical tables, explicit targets, imports, CI gates, scoped resource limits, Lean or Mathlib. Recomputed using BigInt from actual stored LogTable and ExponentialTable pairs and IntegerTaylor full-log constants: 128 rows, 221 degrees, 56320 signed floor inequalities, first-zero maximum 31 attained by 21 rows, n=100 degree 30=(0,-1), 127-term sum degree 30=(-16,-5), degree 31=(0,0); canonical serialization 244925 bytes, FNV1a64 1db720865b070d79 matches prior record. SHA256 of that serialization not recomputed in this session. 491 accepted / 514 targets; corrected FV-014-32 pending exact CI and dependency audit, no local Lean build, no new LV or VA change, M2; RH OPEN. Do not advance formal acceptance until both gates pass.
