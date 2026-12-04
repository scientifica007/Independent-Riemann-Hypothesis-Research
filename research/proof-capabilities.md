# Proof capability inventory — IRHR
Adopted 2026-11-29 under [charter v0.4](charter.md). Initial entries are a retrospective synthesis at parent 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b, not claims of novel mathematics. The [formal register](register.md) governs acceptance; the [path atlas](research-paths.md) governs research dispositions. Capability IDs describe reusable mathematical interfaces, not automatically composable theorems.

| ID / source path | Input and capability | Output and proven scope | Limitation / potential reuse |
|---|---|---|---|
| PC-001 / RP-001, RP-002 | Actual zeta functional equation and classical zero-location facts; Studies 001–003, FV-003-01 | Exact right-half-strip nonvanishing target equivalent to RH | Reflection alone fails; reuse reduction, not a symmetry-only proof |
| PC-002 / RP-003 | Re(s)>0, s≠1, N≥1; corrected finite Euler sum; FV-009-07 | Certified enclosure of ζ(s), with explicit vanishing pointwise error E_N=|s|N^(-Re(s))/Re(s) | No global separation from zero; reusable enclosure and limit |
| PC-003 / RP-004 | Finite zeta and Möbius sums; Study 005, FV-005-02 | Exact finite convolution and cancellation below the shared cutoff | Truncation boundary remains; candidate for independent arithmetic control |
| PC-004 / RP-004 | Approximate inverse and rigorous error; Studies 004 and 010 A–B, FV-010-01/02 | Strict residual gives nonvanishing; positive scaling succeeds iff positive real direction | Existence of a universal successful multiplier is open; separate phase and magnitude |
| PC-005 / RP-005 | Nonnegative decreasing damping and shift into Re(s)>1; Study 010 C–D, FV-010-04/09 | Conditional positive prefix implication; explicit counterexample to universal shifted-ratio coverage | Local test retained; cannot assume original critical-strip inverse convergence |
| PC-006 / RP-006 | Fixed complex center a, error e≥0 and unrestricted multiplier; FV-011-01 | Optimal norm-triangle certificate; strict feasibility iff e<|a| | No change of multiplier alone can rescue a disk containing zero; benchmark for independent information |
| PC-007 / RP-007 | Finite multiplicative weights and dilation p≥2; FV-011-02 | Exact sieved sum and explicit error; nonzero finite factor | No infinite Euler product in strip; no superiority established by identity alone |
| PC-008 / RP-008 | Coarse/fine Euler approximations and finite increment budget; FV-011-04 | Translated-disk correlated certificates dominated at equal maximum index | Scoped obstruction; does not reject new derivative information or imply runtime dominance |
| PC-009 / RP-009 | Midpoint kernel for p=2, local second derivative control; FV-011-08 | Exact local cancellation and second-order cell bound | Global enclosure and coverage must be assessed separately; usable with PC-007 |
| PC-010 / RP-009 | Global odd-sieve second-order estimate; FV-011-09 FORMAL-VERIFIED | Explicit global error and strict certificate | Smaller radius alone not proof of superiority or RH |

## Maintenance
For each additional capability: ID; precise Lean declaration(s) or study; verification status; inputs/domain/hypotheses; output; proof mechanism; exact evidence; information lost or limitations; potential interfaces and compatibility conditions. Keep candidate abilities visibly distinct from accepted ones. Link any new synthesis to the relevant missing-tool and path IDs. Do not conflate capability with scientific novelty.

PC-010 acceptance: Exact commit 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b; [run 46207775193](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207775193), job 141174320180. Raw log inspected: Lean 4.19.0, strict build and final explicit audit passed; 258 reports, 129 distinct expected names, no missing, unexpected or disallowed reports. All eight statements and named project/source dependencies reviewed. No nonvanishing assumption in the error theorem. Node.js checkout deprecation is infrastructure-only. Full proof-term extraction outstanding. Charter v0.4 commit acd8ee98bd322f268083f0b5c6f2bbbddd26041c also has a successful run 46208277975 (status checked, not used in place of the exact mathematical audit).

## PC-011 — ordinary endpoint second-order enclosure (candidate, 2026-11-29)
Source RP-010, PS-005, FV-011-10 PAPER-PROVED. Input sigma>0,s!=1,N>=1; output |zeta-T_N|<=J_N and strict certificate. T_N=A_N-f(N)/2, J_N=|s||s+1|N^(-sigma-1)/[8(sigma+1)]. Interface: reuses PC-009 integration by parts, PC-010 second derivative and PC-002 limit. Does not supply unconditional magnitude separation. Declarations trapezoid_kernel_identity through endpoint_second_order_certificate. Pending gate.

## PC-012 — exact center and radius interface (candidate, 2026-11-29)
Source RP-009/010, PS-005, FV-011-10 PAPER-PROVED. For N,s, B_(2,N)=T_(2N)-wT_N, G_N=2J_(2N). Outputs exact relationship for comparative tests, not certificate dominance. Declarations odd_sieve_endpoint_identity and odd_sieve_endpoint_budget_ratio. Pending gate.

PC-011 and PC-012 acceptance: FV-011-13 FORMAL-VERIFIED under the charter v0.4 mathematical acceptance gate: exact commit 9b8d6be1aa32e81ba325c9597d8129a50ee77744, [run 46236424934](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46236424934), job 141263353089. Run metadata and raw logs independently inspected: successful strict build; 280 reports, exactly 140 distinct expected names, two reports per name, no missing/unexpected names or disallowed axioms; strengthened explicit gate printed 140 expected names with no duplicates, missing or unexpected reports. All eleven statements and named source dependencies reviewed in EndpointCorrection.lean: unchanged hypotheses and conclusions, no RH or nonvanishing premise in the global error bound; certificate is conditional, exact algebraic comparison does not establish coverage dominance. Lean 4.19.0 and Mathlib pin retained. Separate complete dependency extraction remains unresolved (_obj reference in audit tool); no independent local build claimed.
PC-011 supplies the second-order direct enclosure and conditional strict certificate on sigma>0, s!=1, N>=1. PC-012 supplies the exact center and budget relations for all N,s as formally stated. Neither gives unconditional separation or an extra certified point. Retain these precise interfaces for comparison. Independent full-term graph outstanding.

PC-013 (candidate FV-011-14): exact second-order dilation and phase/realized-increment certificate comparison, domain sigma>0,s!=1,N>=1 for sector theorem. Gives scoped dominance, not universal dominance or an RH bridge. Abstract countermodel describes limits. Pending gate.

PC-013 FORMAL-VERIFIED (FV-011-14, e0d3752134b63ae5752b30277ee8d328617b53b2, run 46280498757); 145-root dependency audit passed. PC-014 candidate FV-011-15: signed squared-norm comparison with finite known centers, no worse than triangle under endpoint failure. Does not bound unknown tail independently.

PC-014 FORMAL-VERIFIED FV-011-15 (150-root audit passed). PC-015 candidate FV-011-16 / RP-011: for sigma>0,s!=1,N>=1, U_N=T_N+sN^(-s-1)/16, radius J_N/2, nested within old endpoint disk. Exact analytic component from centered kernel, same order. Eight declarations in CenteredEndpoint.lean pending. No universal separation.

PC-016 pending: zero-mean integration-by-parts cell residual and third-derivative tail; exact fixed-cutoff comparative numerical witness. Not uniform nonvanishing.

PC-017 pending: second primitive, fourth-derivative tail with unchanged mean center; minimum-radius hybrid and strict same-cutoff numerical gain. No uniform lower bound.

PC-015 FORMAL-VERIFIED FV-011-18 (158 roots); PC-016 FV-011-20 (166 roots); PC-017 FV-011-21 (176 roots). PC-018 candidate FV-011-22: upper envelope of V_N, failure criterion and scalar normalized height comparison. Full height theorem not yet formalized; not an RH bridge.

PC-018 FORMAL-VERIFIED FV-011-22 (180 roots); PC-019 candidate FV-011-23: unconditional cutoff failure threshold in actual hybrid family and fixed-strip variant. Gate pending.

PC-019 FORMAL-VERIFIED FV-011-24 (185 roots). PC-020 candidate FV-011-25: exact geometric block and quadratic error interface; phase-preserving recentering with accepted hybrid tail. Analytic zeta-specific premises paper-only. Numeric witness relative to omitted-block triangle baseline; no full-center dominance or complexity claim.

PC-020 FORMAL-VERIFIED FV-011-25 (193 roots). PC-021 candidate FV-011-26: actual Dirichlet point and block norm estimates; no global nonvanishing or full-center split theorem yet.

PC-021 FORMAL-VERIFIED FV-011-27 (200 roots). PC-022 candidate FV-011-28: contiguous arbitrary-length suffix partitions with exact prefix and endpoint corrections, aggregate finite modeling budget and hybrid certificate. Exact-center dominance limits scope. Asymptotic finite representation count paper-only.

PC-022 FORMAL-VERIFIED FV-011-28 (209 roots); PC-023 candidate FV-011-29: constant-mode separation at fourth derivative order, same-center radius J≤W and interval strict comparison versus R,W.


PC-024 candidate FV-012-08: contractive dyadic halving induction with bounded forcing and invariant budget; actual eta contraction and Abel transfer paper-only. Diagnostic, not independent RH mechanism.


PC-024 FORMAL-VERIFIED FV-012-08 (253 roots). PC-025 candidate FV-013-01: normalized finite weighted variance centering identity and arbitrary-center upper bound; used on paper for actual theta mixture curvature estimate and Gaussian countermodel. No spectral positivity theorem.


PC-025 FORMAL-VERIFIED FV-013-01 (255 roots). PC-026 candidate FV-013-02: exact real two-channel cancellation with nonzero determinant; used to design perturbation countermodels; analytic specialization paper-only.


PC-026 FORMAL-VERIFIED FV-013-03 (256 roots). PC-027 candidate FV-013-04: explicit rational tail slope negativity and leading inverse-square spectral gap comparison. Analytic truncation obstruction remains paper-only.


PC-027 FORMAL-VERIFIED FV-013-04 (258 roots). PC-028 candidate FV-013-05: dyadic factor identity and quantitative lower bound for product of two complex norm-separated factors. 013D actual specialization paper-only.


PC-028 FORMAL-VERIFIED FV-013-06 (260 roots). PC-029 candidate FV-013-07: real-coordinate unit-phase squared norm decomposition and lower bound with a phase gap. Analytic eta mean-square and ratio results paper-only.


PC-029 FORMAL-VERIFIED FV-013-07 (262 roots). PC-030 candidate FV-013-08: finite weighted phase projection lower bound. 013F integral and measure specialization paper-only.


PC-030 FORMAL-VERIFIED FV-013-08 (263 roots). PC-031 candidate FV-013-09: rational dyadic optimal residual identity and order conversion from product budgets. Full mean-square optimization remains paper-only.


PC-031 FORMAL-VERIFIED FV-013-09 (265 roots). PC-032 candidate FV-014-01: scalar strict calibration of actual classical zero-imprint budget. Analytic zero sum, arithmetic identity and gamma bounds paper-only/classical imported. Prioritize meaningful analytic formalization, not declaration count.


PC-032 FORMAL-VERIFIED FV-014-01 (266 roots). PC-033 candidate FV-014-02: rational two-anchor sign and actual reflected-pair specialization, scalar calibrated budget. 014B analytic whole-zero sums, gamma/prime arithmetic and tail comparison paper-only.


PC-033 FORMAL-VERIFIED FV-014-02 (269 roots). PC-034 candidate FV-014-03 rational rectangle containment in finite Jensen disk. 014C PAPER-PROVED analytical interface and executed interval calculation (external mpmath dependency not verified). Height-uniform estimate OPEN.


PC-034 FORMAL-VERIFIED FV-014-03 (270 roots). PC-035 candidate FV-014-04 scalar reciprocal-coefficient budget and disk rectangle geometry. Actual 014D analytic detector and IV computation not formalized. Signed moment bound OPEN.

PC-035 FORMAL-VERIFIED FV-014-04 (272 roots). PC-036 candidate FV-014-05 finite geometric majorization; 014E analytic slope theorem paper only.

PC-036 FORMAL-VERIFIED FV-014-05: inverse_moment_geometric_sum_bound; 273 accepted. Full analytical 014E theorem and coefficient recurrence not Lean-verified.

PC-037 candidate FV-014-06: critical_line_annihilation_distance_bound and critical_line_annihilation_log_budget, scalar inputs to Jensen bandwidth obstruction. Full analytic and literature specialization PAPER-PROVED.

PC-037 FORMAL-VERIFIED FV-014-06 (275 roots); PC-038 candidate FV-014-07 prime_gap_quadratic_response_bound. Full analytical 014G results paper only.

PC-038 FORMAL-VERIFIED FV-014-07 (276 roots); PC-039 candidate FV-014-08 weil_reflected_pair_decomposition. 014H growing-band positivity PAPER-PROVED.


PC-039 FORMAL-VERIFIED FV-014-08 (277). 014I-J paper-only; source-level Mathlib max modulus and zeta differentiability available at pinned revision, integrated 014D residual certificate prioritized before new auxiliary algebra gates.


PC-040 candidate FV-014-09: zeta_disk_factored_residual_certificate (actual zeta, Mathlib complex maximum modulus, norm estimate, nonvanishing implication). Requires supplied factor and error/bound data; not integrated proof of 014D yet. 014K paper-only.


PC-040 FORMAL-VERIFIED FV-014-09 (278 accepted): zeta_disk_factored_residual_certificate. Actual zeta and maximum modulus propagation with supplied analytic factorization and norm bounds; concrete 014D certificate remains open.


PC-041 candidate FV-014-10: analytic_residual_factor_of_order and zeta_disk_order_residual_certificate, construct global analytic factor from vanishing order and propagate boundary residual bound. Actual 014D order and error data remain OPEN; no claim of verified build yet.


PC-041 FORMAL-VERIFIED FV-014-10 (280): analytic_residual_factor_of_order and zeta_disk_order_residual_certificate. Construct analytic factor from supplied vanishing order and propagate residual boundary bound to actual zeta. Concrete 014D order and numeric data remain OPEN.


PC-042 candidate FV-014-11: power_series_order_of_zero_coefficients and zeta_disk_approx_taylor_residual_certificate. Generic analytic coefficient cancellation and actual-zeta approximate Taylor norm-budget integration; finite EM coefficient instantiation and numeric bounds OPEN. Pending verification.


PC-042 FORMAL-VERIFIED FV-014-11 (282): power_series_order_of_zero_coefficients and zeta_disk_approx_taylor_residual_certificate. Generic coefficient cancellation gives analytic order; integrated approximate Taylor budget implies actual zeta nonvanishing under stated hypotheses. Concrete EM series and bounds OPEN.


PC-043 candidate FV-014-12: em_three_analyticAt, disk_polynomial_analyticAt, disk_polynomial_norm_le, zeta_disk_em_three_taylor_certificate. Concrete three-correction approximant and polynomial coefficient-budget specialization. Pending verification; actual remainder and residual series still OPEN.


PC-043 FORMAL-VERIFIED FV-014-12 (286): em_three_analyticAt, disk_polynomial_analyticAt, disk_polynomial_norm_le, zeta_disk_em_three_taylor_certificate. Concrete three-correction approximation and coefficient budgets with integrated analytic disk propagation. Actual approximation error, residual series and numeric bounds OPEN.


PC-044 candidate FV-014-13: exact polynomial, product, affine exponential, EM summand Taylor series; zeta_disk_em_three_convolution_certificate removes residual-cancellation input; riemann_zeta_norm_bound_from_euler gives concrete modulus control. Pending strict and dependency checks.


PC-044 FORMAL-VERIFIED FV-014-13 (292): disk_polynomial_hasFPowerSeriesAt, scalar_power_series_product_at_zero, affine_exponential_hasFPowerSeriesAt, em_dirichlet_hasFPowerSeriesAt, zeta_disk_em_three_convolution_certificate, riemann_zeta_norm_bound_from_euler. Exact coefficient algebra and residual cancellation from genuine EM Taylor series; independent zeta modulus bound. Full EM series, remainder and numerical bounds OPEN.


PC-045 candidate FV-014-14: explicit complete EM Taylor coefficient assembly and specialized actual-zeta disk certificate without power-series input. Nine targets; pending strict/dependency checks. Actual approximation and numerical budgets OPEN.


PC-045 FORMAL-VERIFIED FV-014-14 (301): scalar_series_mul_at_zero, scalar_const_series_at_zero, scalar_series_finset_sum_at_zero, scalar_affine_series_at_zero, scalar_shifted_affine_series_at_zero, scalar_reciprocal_series_at_zero, em_bernoulli_series_at_zero, em_three_hasFPowerSeriesAt, zeta_disk_em_three_explicit_series_certificate. Complete explicit EM series; integrated actual-zeta certificate with no supplied series. Remaining actual approximation and numerical budgets OPEN.


PC-046 candidate FV-014-15: sixth-order actual Euler-Maclaurin remainder and equality to explicit emThree. Fourteen targets pending. Geometry and numerical certification OPEN.


PC-046 FORMAL-VERIFIED FV-014-15 (315): actual sixth-order Euler-Maclaurin error for concrete emThree (N>=1, Re(s)>0, s!=1), from unit-cell integration by parts, derivative norms, telescoping, convergence and exact identity. Remaining disk geometry and numerical budgets OPEN.


PC-047 candidate FV-014-16: integrated calibration disk certificate with derived analytic budgets, explicit finite coefficient inequality as remaining substantive hypothesis. Pending.


PC-047 FORMAL-VERIFIED FV-014-16 (322): calibration_disk_geometry, calibration_disk_pole_avoided, calibration_disk_zeta_bound, calibration_disk_error_budget, calibration_disk_actual_error, calibration_disk_em_bound, calibration_disk_certificate. Derived analytic and geometric budgets; conditional certificate with explicit finite coefficient inequality. Concrete instantiation OPEN.


PC-048 candidate FV-014-17: propagate actual Taylor coefficient approximation errors to correction budget and specialize disk certificate at height 14; remaining concrete coefficient and residual proofs OPEN.


PC-048 FORMAL-VERIFIED FV-014-17 (329): uniform convolution correction error bound, coefficient budgets and monotonicity, rational error majorant, specialized height-14 conditional certificate. Actual coefficient and rational residual proofs remain OPEN.


PC-049 candidate FV-014-18: log_odd_series_enclosure, complex_exp_unit_enclosure, log_two_rational_enclosure. FV-014-18 PENDING (2026-12-03): 014T actual log/exp enclosure candidates and a concrete rational enclosure of log 2. Three exact new targets, 332 submitted, 329 accepted. Reuse of pinned Mathlib series and exponential remainder; no further generic conditional certificate layer. Concrete full EM coefficient and rational residual proofs OPEN; no new zero-free region. RH OPEN. FV-014-17 archive files and Drive-reported SHA256 match recorded originals; independent local ZIP rehash not repeated.


PC-049 FORMAL-VERIFIED FV-014-18 (332): log_odd_series_enclosure, complex_exp_unit_enclosure, log_two_rational_enclosure. Actual transcendental enclosures and first concrete rational instantiation; full EM coefficient/residual data OPEN.


PC-050 candidate FV-014-19: normalized_log_enclosure, dyadic_log_enclosure, unit_square_error, dyadic_power_error, complex_exp_dyadic_enclosure, calibration_dirichlet_exp_enclosure. D-085 (2026-12-03): 014U PAPER-PROVED. Dyadic normalized log approximation and error bound, controlled complex squaring, dyadic actual exponential and concrete uniform height-14 Dirichlet factor truncation for 1<=n<=128. FV-014-19 PENDING, six candidates, 338 targets, 332 accepted. True logarithms still occur in the exponential input: rational input perturbation and coefficient recurrence/data verification remain OPEN. No new disk exclusion or zero-free region. RH OPEN.


PC-050 FORMAL-VERIFIED FV-014-19 (338): normalized_log_enclosure, dyadic_log_enclosure, unit_square_error, dyadic_power_error, complex_exp_dyadic_enclosure, calibration_dirichlet_exp_enclosure. Rational-input perturbation and concrete Taylor data remain OPEN.


PC-051 candidate FV-014-20: complex_exp_left_nonexpansive, normalized_log_rat_cast, normalized_log_nonneg, calibration_log_rat_enclosure, calibration_exp_real_input_enclosure, calibration_dirichlet_rat_input_enclosure. D-088 (2026-12-03): 014V PAPER-PROVED, FV-014-20 PENDING: six new candidates, 344 targets, 338 accepted. Left-half-plane actual complex exponential nonexpansiveness, rational normalized log cast/nonnegativity, computable Nat.log dyadic normalization and refined uniform log bound 8/10^15 for 1<=n<=128, scaled exponential with real input and concrete Dirichlet factor error <=10^-12 using a rational log input. Exact rational complex evaluation/rounding and all coefficient and residual verification remain OPEN. No new disk exclusion or zero-free region. RH OPEN.


PC-051 FORMAL-VERIFIED FV-014-20 (344): complex_exp_left_nonexpansive, normalized_log_rat_cast, normalized_log_nonneg, calibration_log_rat_enclosure, calibration_exp_real_input_enclosure, calibration_dirichlet_rat_input_enclosure. Actual rational-log input verified; executable rational complex arithmetic and concrete Taylor data OPEN.


PC-052 candidate FV-014-21: rc_embed_add, rc_embed_mul, rc_embed_scale, rc_embed_pow, rc_embed_taylor, rc_round_scalar_error, rc_round_error, rc_rounded_square_error, rc_rounded_exp_enclosure, calibration_rat_argument_cast, calibration_dirichlet_computable_enclosure. D-091 (2026-12-03): 014W PAPER-PROVED, FV-014-21 PENDING: eleven new candidates, 355 targets, 344 accepted. Computable rational-coordinate addition, multiplication, scaling, power and Taylor polynomial; floor-grid error, rounded repeated squaring, concrete executable rational-coordinate Dirichlet approximation with uniform error <=10^-12. External Python Fraction checked all 128 inputs, 1024 rounding steps and exact error budgets; max final denominator bit length 60. This is not a Lean build or verification of numerical output against zeta. Actual coefficient recurrence, data/residual verification and disk/rectangle exclusion OPEN. No new zero-free region. RH OPEN.


PC-052 FORMAL-VERIFIED FV-014-21 (355): rational-coordinate embedding for add/mul/scale/pow/Taylor, rational and complex rounding bounds, rounded squaring and exp enclosure, concrete argument cast and computable Dirichlet enclosure. Coefficient verification OPEN.


PC-053 candidate FV-014-22: calibration_dirichlet_computable_sharp, calibration_dirichlet_coeff_zero, calibration_dirichlet_coeff_succ, rc_coefficient_step_bound, coefficient_budget_step, rc_coefficient_recurrence_bound, calibration_dirichlet_coeff_enclosure, rc_dirichlet_sum_cast, calibration_dirichlet_sum_enclosure. D-094 (2026-12-03): 014X PAPER-PROVED, FV-014-22 PENDING: nine new candidates, 364 targets, 355 accepted. Sharpen existing concrete Dirichlet factor to 2/10^13 using unchanged error analysis; exact emDirichletSeries coefficient recurrence; rational rounded recurrence with piecewise error and norm budgets; uniform actual coefficient error <=2500/10^15 for n=1..128, all j; finite sum of first 127 Dirichlet terms error <=317500/10^15, leaving room in 10^-9 total coefficient budget. Euler--Maclaurin corrections, complete coefficient data, residual and disk/rectangle certification OPEN. No new zero-free region. RH OPEN.


PC-053 FORMAL-VERIFIED FV-014-22 (364): sharp Dirichlet factor, exact zero and successor coefficient, one-step error, piecewise budget, induction, concrete uniform coefficient enclosure and first 127-term sum cast/enclosure. EM corrections and full coefficient verification OPEN.


PC-054 candidate FV-014-23: rc_convolution_partial_cast, rc_convolution_error, scalar_series_mul_coeff, scalar_const_mul_coeff, calibration_pole_inverse_cast, calibration_pole_inverse_norm, calibration_reciprocal_cast, calibration_reciprocal_norm, calibration_reciprocal_budget, calibration_pole_correction_enclosure, calibration_dirichlet_pole_sum_enclosure. D-097 (2026-12-03): 014Y-A PAPER-PROVED, FV-014-23 PENDING: eleven candidates, 375 targets, 364 accepted. Exact rational reciprocal of s0-1; exact rational reciprocal coefficients, geometric finite mass <=1/8, generic rational convolution embedding and weighted error, actual pole correction enclosure <=4*10^-11 at every order, combined Dirichlet plus pole enclosure <=3.575*10^-10. Remaining 6.425*10^-10 in full 10^-9 coefficient budget. Bernoulli polynomial correction and full coefficient/residual certification OPEN. No new zero-free region. RH OPEN.


PC-054 FORMAL-VERIFIED FV-014-23 (375): exact reciprocal coefficients and geometric budget, generic convolution cast and error, actual pole correction and combined Dirichlet-pole enclosure. Bernoulli correction and full coefficient verification OPEN.


PC-055 candidate FV-014-24: scalar_add_coeff, scalar_sub_coeff, scalar_sum_coeff, rc_affine_cast, rc_const_coeff_cast, rc_poly_mul_cast, rc_poly_mul_support, calibration_bernoulli_affine_cast, calibration_bernoulli_affine_support, calibration_bernoulli_cast, calibration_bernoulli_support, calibration_bernoulli_small_norm, calibration_bernoulli_budget, calibration_bernoulli_correction_enclosure, calibration_em_three_coeff_enclosure. D-100 (2026-12-03 UTC): 014Y-B PAPER-PROVED, FV-014-24 PENDING: fifteen candidates, 390 targets, 375 accepted. Exact rational affine/product Bernoulli coefficients tied to actual emBernoulliSeries; support j<=5; six rational L1 checks <=1 each, uniform mass <=6; Bernoulli correction enclosure <=1.5*10^-11; full actual emThreeSeries 128 coefficient enclosure <=3.725*10^-10 at every natural order. Remaining 6.275*10^-10 of 10^-9 allowance for further rounding/data. Complete numerical coefficient data, inverse residual and disk/rectangle instantiation OPEN. No new zero-free region. RH OPEN.


PC-055 FORMAL-VERIFIED FV-014-24 (390): exact Bernoulli coefficients and support, structural norm budget, actual Bernoulli correction and complete actual emThreeSeries coefficient enclosure. Finite data and inverse residual OPEN.


PC-056 candidate FV-014-25: grid_raw_add, grid_raw_sub, grid_raw_mul, grid_raw_convolution, grid_encode_cast, grid_raw_norm, grid_val_norm, grid_val_mul, grid_unit_scaled, grid_residual_cast, grid_residual_bound, grid_inverse_budget, calibration_grid_coeff_enclosure, calibration_grid_table_certificate. D-103 (2026-12-04): 014Z-A PAPER-PROVED / FV-014-25 PENDING: 14 candidates, 404 targets, 390 accepted. Integer grid D=10^18; exact embedding of gridEncode into rcRound, full EM coefficient enclosure <=372500002/10^18; integer pair convolution and residual numerator at denominator D^2, integer budget <=100D and residual L1 <=10^28 imply actual calibration_height14_certificate conditional on table equality to calibrationEMGrid. Exact Python Fraction experiment on 221 coefficients and inverse coefficients PASS: inverse L1 numerator 73197024329532704704, max residual L1 numerator 873608409741845611 at j=22; output SHA256 23ff5a568e99ebd7930b3f2834c46a5748a636f8bd69c17ea799a33ff8a44bc1. Data equality and finite integer inequalities remain unverified in Lean. No native_decide; no new zero-free region. FV-014-24 archive COMPLETE D-102; RH OPEN.


PC-056 FORMAL-VERIFIED FV-014-25 (404): integer grid embedding and convolution, integer residual/mass implies analytic budgets, rounded EM coefficient enclosure and conditional grid table certificate. Finite table equality and inequalities OPEN.


PC-057 candidate FV-014-26: log_weight_identity, log_numerator_cast, log_integer_ratio_sum, normalized_log_integer_ratio, calibration_log_integer_eq, log_ratio_from_integer_certificate, log_integer_pilot_2, log_integer_pilot_3, log_integer_pilot_5, log_integer_pilot_127, log_integer_pilot_128. D-106 (2026-12-04): 014Z-B1 integer logarithm evaluator PAPER-PROVED; FV-014-26 PENDING, 11 candidates, 415 targets, 404 accepted. C=lcm(1,3,...,31)=4512611027925. Exact integer numerator S(a,b)=sum_{j<16} 2*(C/(2j+1))*a^(2j+1)*b^(31-(2j+1)), denominator C*b^31. General rational equivalence to normalizedLogRat and calibrationLogRat, integer certificate interface and five pilot numerator/denominator equalities submitted. Independent Python Fraction test 128/128 normalized and full dyadic log identities PASS; JSON SHA256 915c3cad329985cefa2ed9177eed93a69616d797b65c61a8af31e299306294eb; max numerator 84 and denominator 88 decimal digits. No approximation error added. Full 128-row finite data not yet Lean-certified; pilot computational cost to be tested, no local Lean build. Next certify all 128 rows in bounded blocks, then avoid rational expansion in initial exponential and subsequent coefficient generation. No new zero-free region. Concurrent main update from independent LV-001 was checked to change only local-verification/ and all records preserved; no force push. RH OPEN.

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
