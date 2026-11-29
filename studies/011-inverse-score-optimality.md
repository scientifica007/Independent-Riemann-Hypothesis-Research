# Study 011 — Foundational limits of approximate-inverse certificates (Parts A–F)
Date: 2026-11-29 (Algeria). Status: Parts A–B FORMAL-VERIFIED (FV-011-01/02); Part C FORMAL-VERIFIED (FV-011-04); Part D FORMAL-VERIFIED (FV-011-08); Part E FORMAL-VERIFIED (FV-011-09); Part F PAPER-PROVED, FV-011-10 pending.

## Question and motivation
Study 010 Parts A–D accepted at 9fff1f5b1c98103ae5a1abf566b0bd43e0ab5f7e, run 46200177488 (95 declarations). Instead of generating more sufficient Möbius sign tests, ask what the existing error-disk data alone can certify, when the multiplier is unrestricted. This is a diagnostic baseline, not an arithmetic inverse construction or a proof of RH.

## Exact optimization
For a,m in C and e>=0 define F(m)=|1-am|+e|m|. If |a|<=e then the triangle inequality yields 1<=|1-am|+|a||m|<=F(m). The choice m=0 attains 1. This includes a=0.
If a!=0 and 0<=e<=|a|, set q=e/|a| in [0,1]. Multiply 1<=|1-am|+|a||m| by q. Then q<=q|1-am|+e|m|<=F(m). The explicit choice m=1/a attains F(m)=q because am=1. Therefore for a!=0 the minimum over all complex m is min(1,e/|a|); for a=0 it is 1. There is a strict certificate iff e<|a|. The reciprocal of the known approximation (not the unknown target) attains the minimum when the inequality holds.

Interpretation: the closed error disk centered at a with radius e excludes zero exactly when e<|a|. If it includes zero, no inference that every number in the disk is nonzero is possible from disk membership alone. No alternative multiplier can improve the optimized norm-triangle score at that fixed N. This does not exclude stronger enclosures, correlated error information or arithmetic estimates.

## Application to zeta
Let Re(s)>0, s!=1, N>=1. Use accepted A_N and E_N with |zeta(s)-A_N(s)|<=E_N(s). If E_N<|A_N|, set m=1/A_N, which is defined since E_N>=0. The certified score is E_N/|A_N|<1. Conversely, any successful multiplier at the same N implies E_N<|A_N|. If zeta(s)!=0, then A_N->zeta(s) and E_N->0 imply eventually E_N<|A_N| (e.g. take both errors below |zeta(s)|/3). Conversely any such N excludes zero. The Lean proof of the existential equivalence uses the accepted fixed-m certificate equivalence, taking the exact reciprocal only as a witness in a proof conditional on nonvanishing, then eliminating it via the optimization theorem. The operational candidate never requires knowing that reciprocal. Lean's noncomputable complex operations and the strict comparison are not by themselves a numerical algorithm or interval implementation. A certified numerical implementation would require effective representations and rigorously enclosed evaluations.

## Research consequence
The unrestricted pointwise inverse-existence difficulty is no stronger than reliable magnitude separation of A_N from zero. Möbius structure can still be useful if it gives independent control of the error/residual or stronger correlated enclosures; it is not logically required for the unrestricted pointwise certificate. A search over N can certify a nonzero point in principle, but termination at every point in the right half-strip is exactly the still-open obligation. Neither pointwise completeness nor finite sampling is a uniform zero-free theorem. Do not claim the disk comparison alone is progress toward RH. Next investigate genuinely independent arithmetic bounds, or restricted multiplier classes with explicit quantitative control; avoid substituting another equivalent goal for a mechanism.

## Formal batch
IRHR/InverseScoreOptimality.lean:
- inverse_score_at_reciprocal
- inverse_score_large_error
- inverse_score_small_error_optimal
- inverse_score_exists_iff
- adaptive_euler_disk_iff

Named source dependencies: residual_lower_bound, euler_budget_nonneg, euler_certificate_score_iff, inverse_residual_nonzero; elementary ordered-field and norm identities. Pinned Mathlib norm_inv inspected in Mathlib/Analysis/Normed/Field/Basic.lean at c44e0c8ee63ca166450922a373c7409c5d26b00b. Other standard lemma names are candidates pending strict CI. No post-cutoff mathematical source or proof consulted. No novelty claim. Complete proof-term extraction not performed.

## Acceptance
Exact commit cece0818f68f6c88464e3445ecda74661113efa8; [run 46201393402](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46201393402), job 141154155832. Raw log inspected: strict build and explicit audit passed; 200 reports, 100 distinct expected declarations, no missing, unexpected or disallowed axiom reports. All five statements and named source dependencies reviewed. Nonvanishing is used only in the reverse direction of adaptive_euler_disk_iff, not as an unconditional premise for RH. The Node.js checkout deprecation notice is infrastructure-only. Complete proof-term dependency extraction remains outstanding.

## Part B — Finite dilation sieve and explicit error (FV-011-02)
Status: FORMAL-VERIFIED (FV-011-02). Part A accepted at cece0818f68f6c88464e3445ecda74661113efa8 (run 46201393402).

### Question
Can multiplicative structure give an arithmetic representation different from merely choosing a multiplier for a fixed disk? Start with one prime p (the identity actually holds for any integer p>=2). For a completely multiplicative weight w, the multiples of p up to pN are precisely pk for 1<=k<=N. Consequently
S_(pN)(w)-w(p) S_N(w)=sum_{1<=n<=pN,p not dividing n} w(n).
This is finite, exact, and independent of analytic continuation or series convergence.

### Corrected sieve
Put w_s(n)=n^(-s), C_N=N^(1-s)/(s-1), A_N=S_N+C_N. For p>=1, C_(pN)=p w_s(p) C_N by the power law for positive natural bases (the formal identity also holds at N=0 using the library convention). For N>=1 and s!=1, define B_(p,N)=A_(pN)-w_s(p) A_N. Then
B_(p,N)=sum_{1<=n<=pN,p not dividing n} n^(-s)+(p-1)p^(-s) C_N.
Equivalently its correction is (1-1/p) C_(pN): the exact density of retained residue classes. For prime p the multiplier 1-p^(-s) is the finite inverse Euler factor, the local Möbius polynomial (mu(1)=1, mu(p)=-1). No claim of an infinite Euler product inside the strip.

### Explicit error
Write sigma=Re(s)>0. The exact magnitude identity |p^(-s)|=p^(-sigma) gives |w_s(p)| E_N=E_(pN). The two verified Euler approximation bounds and the triangle inequality yield
|(1-p^(-s)) zeta(s)-B_(p,N)(s)| <= 2 E_(pN)(s).
For p>=2, |p^(-s)|<1, so the factor is nonzero. In particular |B_(p,N)|>2 E_(pN) is a sound nonvanishing test, by the triangle inequality and the zero contradiction. The formal batch checks the displayed error bound and factor nonvanishing; the immediate test is a consequence, not an additional audited declaration.

### Critical assessment
At the same largest cutoff pN, the ordinary scaled disk centered at (1-p^(-s)) A_(pN) has radius |1-p^(-s)| E_(pN)<2E_(pN). Thus the new radius alone is not a proven improvement; centers differ, so radius comparison does not establish containment or relative success. The benefit is the exact arithmetic sieve representation, permitting direct control of retained residue classes or correlated errors. Do not mistake a finite factor or an alternate enclosure for a proof of global nonvanishing. Next examine the cancellation in the difference of quadrature errors rather than adding their absolute values; a direct blockwise estimate or a rigorously tighter enclosure would be evidence of actual improvement. For multiple distinct primes, inclusion-exclusion gives a formalization target, not a checked theorem in this batch.

### Formal declarations
IRHR/DilationSieve.lean: dilation_sum, dilation_sieved_sum, dirichlet_weight_norm, dilation_error_budget, dilation_euler_correction, sieve_approx_identity, sieve_approx_error, finite_euler_factor_nonzero.
Direct named project references: dirichlet_weight_mul, riemann_zeta_euler_error_bound, and the preceding new lemmas. Pinned Mathlib Finset sum_bij (additive form of prod_bij in Group/Finset/Defs), Complex.natCast_mul_natCast_cpow, cpow_add, cpow_one (Pow/Complex), Real.mul_rpow and rpow_lt_one_of_one_lt_of_neg (Pow/Real), and Lean 4.19 Nat.eq_of_mul_eq_mul_left and Nat.le_of_mul_le_mul_left inspected. No excluded source consulted; no novelty claim or complete proof-term extraction.

## Part B acceptance
Exact commit 832c635b8f956e05784556e38fa3c1714ea5f864; [run 46202420881](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46202420881), job 141157396570. Strict build and explicit audit passed. Raw log parsed against expected names: 216 reports, 108 unique expected names, no missing, unexpected or disallowed reports. Eight new statements and named source references reviewed against Part B. No RH or critical-strip Euler-product convergence premise. Node.js checkout deprecation notice is infrastructure-only. Full proof-term dependency extraction not performed.

## Part C — Correlated errors and a dominance obstruction (FV-011-03)
Status: FORMAL-VERIFIED (FV-011-04). Part B accepted at 832c635b8f956e05784556e38fa3c1714ea5f864 (run 46202420881).

### Question
Can the correlation of the two corrected Euler errors in the finite sieve improve the estimate and produce a stronger certificate at the same largest cutoff? Use the accepted cell-budget telescoping bound (Study 008) before developing new integration lemmas. Distinguish a smaller error radius from a stronger nonvanishing test.

### Correlation identity and bound
Write w=p^(-s), a=A_N, b=A_(pN), e=E_(pN), D=b-a and R_K=zeta-A_K. Then R_N=R_(pN)+D exactly. The sieve error is
(1-w)zeta-B = (1-w)R_(pN)-wD.
Consequently its norm is at most H=|1-w|e+|w||D|. This is an explicit computable expression in the same approximations (rigorous numerical evaluation is a separate task).

The accepted corrected_finite_budget gives |D|<=E_N-E_(pN) for p>=1, N>=1, Re(s)>0, s!=1. Since |w|E_N=e, we obtain
H <= (|1-w|+1-|w|)e <= 2e,
using |1-w|<=1+|w|. This improves or preserves the Part B radius; it is strictly smaller than 2e whenever e>0 and the triangle inequality for 1-w is strict (for example real s>0, s!=1, p>=2, since 0<w<1). The final coefficient is a consequence of the checked bound, not a separate strictness declaration.

### Dominance theorem at the same cutoff
The new radius is not sufficient to outperform the original Euler disk, even though it is no larger than the old sieve radius. In fact, for arbitrary a,b,w in C and real e, if
|1-w|e+|w||b-a| < |b-wa|,
then e<|b|. Proof: b-wa=(1-w)b+w(b-a). If |b|<=e, the triangle inequality gives |b-wa|<=|1-w|e+|w||b-a|, contradiction.
Geometrically, for e>=0 the disk centered at (1-w)b with radius |1-w|e is contained in the disk centered at B=b-wa with radius H: their center displacement is |w||D|. The first disk is the exact affine image of the ordinary Euler enclosure. Thus if the latter shifted disk excludes zero, the former does too; the algebraic theorem does not require division by 1-w.
In particular, the original Part B test |B|>2e and the correlated test |B|>H both imply |A_(pN)|>E_(pN). The intermediate coefficient bound is also dominated, by transitivity. This is a theorem about these specific certificates, not a rejection of the sieve representation or of other possible correlated estimates. Equal largest cutoff means equal maximum index, not a benchmark of runtime or number of operations.

### Consequence and next concrete obligation
The finite increment budget alone gives a smaller radius by retaining correlation but no stronger certificate at equal cutoff. Record this negative result (F-011); do not spend time optimizing the same translated-disk estimate. A genuinely independent blockwise estimate must use more information than the single large-cutoff disk and deterministic center translation. Candidate for Part D: derive the exact derivative-weight kernel of each right-endpoint quadrature cell, rescale the coarse cells by p and subtract the fine-cell kernel on each block of length p. Investigate cancellation and compare the resulting enclosure with the ordinary disk. The kernel identity and any further error estimate are OPEN here, not used as dependencies. Also consider improving the ordinary Euler enclosure by endpoint corrections as an alternative baseline.

### Formal declarations
IRHR/CorrelatedSieve.lean: shifted_disk_error, shifted_disk_certificate_dominated, dilation_increment_budget, sieve_correlated_error, sieve_correlated_budget_le, sieve_correlated_budget_le_old, sieve_correlated_certificate_dominated, sieve_original_certificate_dominated.
Named source references: corrected_finite_budget, riemann_zeta_euler_error_bound, dilation_error_budget, euler_budget_nonneg; elementary complex algebra and norm inequalities. No RH assumption, no infinite Euler product, no new mathematical library or excluded source. Full proof-term dependency extraction and novelty review not performed.

## Part C verification incident and correction (FV-011-04)
FV-011-03 failed at 0d0e46631e6fee75a25bce99161a6f62a542a604 ([run 46203249707](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46203249707), job 141160010081). The documentation-only charter v0.3 update at 7806ed28a633f474dda2a9f4917d50a05c897a1a reproduced the failure ([run 46204148235](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204148235), job 141162840040). Both raw logs inspected: sole original Lean error at CorrelatedSieve.lean:34:4, Nat.succ 0 * N <= p*N not simplified to N <= p*N by the restricted simp call. Four reports clean (shifted_disk_error, shifted_disk_certificate_dominated, sieve_correlated_error, sieve_correlated_certificate_dominated); four reports contain sorryAx from error recovery (dilation_increment_budget, sieve_correlated_budget_le, sieve_correlated_budget_le_old, sieve_original_certificate_dominated). Strict build failed; explicit final audit not reached. Technical elaboration/normalization failure, not mathematical refutation. All eight remain pending, 108 prior declarations accepted.
FV-011-04 replaces the restricted simp proof by an explicit Nat inequality 1 <= p (omega) and a two-step calc using Nat.one_mul and Nat.mul_le_mul_right. No change to statements, assumptions, dependency pins, imports, 116-name audit or strict warnings.

## Part C acceptance
Exact commit 7e17747881879bf555dca8b5bdbe6c3dda5dda4c; [run 46204725794](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204725794), job 141164649840. Raw log inspected: Lean 4.19.0, strict build and final explicit axiom audit passed; 232 reports, 116 distinct expected declarations, no missing, unexpected or disallowed reports. All eight statements and named source dependencies reviewed; proof-only Nat correction preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction remains outstanding.

## Part D — Direct block cancellation: the odd-integer midpoint kernel (FV-011-05)
Status: FORMAL-VERIFIED (FV-011-08). Part C accepted at 7e17747881879bf555dca8b5bdbe6c3dda5dda4c (run 46204725794). RP-008 LIMITED. Start RP-009 with p=2, the simplest exact discriminator.

### Mechanism and early test
On a length-two block [a,a+2], the sieve removes the even endpoint and keeps the midpoint a+1. For f(x)=x^(-s), the accepted corrected identity yields
B_(2,N+1)-B_(2,N) = f(2N+1) - (1/2) integral_(2N)^(2N+2) f(x) dx.
This follows from finiteZeta succession, cancellation of f(2N+2)=2^(-s)f(N+1), and C_(2N)=2*2^(-s)*C_N. It uses s!=1, N>=1. The block rule is exact on affine f, unlike the right endpoint rule. Thus its first derivative constant term cancels before taking a norm.

### Exact kernel and local bound
For arbitrary complex-valued f with derivative g and second derivative h continuous on [a,a+2], integration by parts on the two unit halves gives
f(a+1) - (1/2) integral f =
 - (1/4) [integral_a^(a+1) (x-a)^2 h(x) dx
          + integral_(a+1)^(a+2) (a+2-x)^2 h(x) dx].
Derive this without any statement about zeta nonvanishing: on the left, f(c)-integral f = integral (x-a) g = g(c)/2 - integral ((x-a)^2/2)h; on the right f(c)-integral f = -integral (a+2-x)g = -g(c)/2 - integral ((a+2-x)^2/2)h, where c=a+1. Add and divide by two. The two g(c)/2 terms cancel exactly. The squares are between 0 and 1, so the absolute error is at most (1/4) integral_a^(a+2) |h(x)| dx. This is a genuine second-order local bound, not translated-disk algebra.

### Discriminating test and outstanding obligations
For f=x^(-s), the second derivative is s(s+1)x^(-s-2). In a paper calculation, integrating the proposed local bound over all blocks past 2N would give a tail budget |s||s+1|/[4(sigma+1)] (2N)^(-sigma-1), sigma=Re(s)>0. This is a target for the next formal batch, NOT an accepted global bound. Need to check specialization, integral evaluation, finite telescoping, convergence to the correct target using accepted zeta identification, and strict comparison with the original scaled Euler disk. A smaller radius at fixed s and sufficiently large N would not alone establish certificate superiority or RH. Compare also against the endpoint-corrected baseline RP-010 before investing in many primes. The test of additional certified points remains OPEN; no runtime comparison or novelty claim. RP-009 EXPLORING.

### Formal declarations
IRHR/MidpointKernel.lean: weighted_cell_parts, midpoint_kernel_identity, bounded_weight_integral, midpoint_cell_bound, odd_sieve_midpoint_step.
Named project sources: finite_zeta_succ, dirichlet_weight_mul, dilation_euler_correction, euler_cell_integral; pinned Mathlib FTC, HasDerivAt.smul and pow, integral add/mono/norm inequalities, Complex.real_smul. Inspected pinned sources Analysis/Calculus/Deriv/Mul.lean, Pow.lean, Basic.lean, MeasureTheory/Integral/IntervalIntegral/Basic.lean, Data/Complex/Basic.lean. No excluded sources consulted. Full proof-term extraction outstanding.

## Part D verification incident and correction
FV-011-05 failed at 42f5c901a84a6fccfd144f00c76226f93b28bf46, [run 46205856452](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46205856452), job 141168271591. Raw log inspected: four stuck IsLocallyFiniteMeasure metavariables at MidpointKernel.lean:21:13, 67:51, 82:13, 121:5; one unsolved coercion/reflexivity goal at 154:82. All five new axiom reports contain sorryAx from error recovery. Strict build failed before the explicit final audit. No mathematical counterexample identified; this is a technical elaboration/normalization incident, not a rejection of RP-009. 116 previously accepted declarations remain accepted.
FV-011-06 specifies μ := volume at all 8 local intervalIntegrable_of_Icc calls (parameter inspected in pinned Mathlib MeasureTheory/Integral/IntervalIntegral/Basic.lean), explicitly rewrites the real endpoints of the two-unit integral, completes the cast equality by normalization/reflexivity, and uses a goal-safe final algebraic tactic sequence. All five statements and hypotheses, pins, 121-name gate and warning policy unchanged. No new mathematical results asserted.

## Part D second verification incident
FV-011-06 failed at b57e097108ade4a6ebe68c64243bf6e5bed4ebad, [run 46206249626](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46206249626), job 141169507713. Raw log inspected: previous IsLocallyFiniteMeasure and cast goal errors resolved. Strict lint errors unnecessarySeqFocus at lines 57 and 61, unreachableTactic at line 161; line 83 omitted the constant value in a local have, causing unsolved metavariables in bounded_weight_integral. Three reports clean (weighted_cell_parts, midpoint_kernel_identity, odd_sieve_midpoint_step); two contain sorryAx from error recovery (bounded_weight_integral, midpoint_cell_bound). Strict build failed before final explicit audit. All five remain pending. 116 accepted declarations unchanged. No mathematical counterexample identified.
FV-011-07: use sequential convert/ring instead of unnecessary sequence focus; give hJ its exact IntervalIntegrable type with explicit constant 1/2 and volume; remove the unreachable trailing rfl in the cast proof. All theorem statements, hypotheses, dependencies, pins, strict warning policy and 121-name gate unchanged. No dependent global tail work submitted.

## Part D third verification incident
FV-011-07 failed at 039c086bb602e1256f3903a5bee46ba141a3b422, [run 46206695753](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46206695753), job 141170924114. Raw log inspected: all five new declarations report only propext, Classical.choice, Quot.sound; no unsolved mathematical goals or sorryAx reports in the new module. Four strict unnecessarySeqFocus lint errors at lines 157:16, 159:16, 164:14, 168:31. No other reported Lean errors in the module. Strict build failed before final explicit audit. The five declarations remain PAPER-PROVED pending the complete gate; 116 accepted declarations unchanged.
FV-011-08 replaces the four flagged <;> tactic sequences with ordinary sequential tactics. The log explicitly identifies each sequence as unnecessary. No theorem statement, hypothesis, import, dependency pin, audit name, axiom allowlist or linter setting changes. No dependent tail proof submitted.

## Part D acceptance
Exact commit 351f67428e6fb647383fbd5ee3e1e641b1fd1e41; [run 46207049371](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207049371), job 141172042744. Raw log inspected: Lean 4.19.0, strict build and explicit audit passed; 242 reports, 121 distinct expected names, no missing, unexpected or disallowed reports. All five statements and named source dependencies reviewed. Proof-only corrections preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction outstanding.

## Part E — Global second-order odd-sieve enclosure (FV-011-09)
Status: PAPER-PROVED; strict CI pending. Part D accepted at 351f67428e6fb647383fbd5ee3e1e641b1fd1e41 (run 46207049371). RP-009 EXPLORING.

### Mechanism
Let sigma=Re(s)>0, s!=1 and N>=1. Write f_s(x)=x^(-s), x>0. Differentiating the accepted first derivative yields f_s''(x)=s(s+1)x^(-s-2), hence its norm is |s||s+1| x^(-sigma-2). The accepted midpoint_cell_bound applied to a=2N, together with odd_sieve_midpoint_step, gives
|B_(2,N+1)-B_(2,N)| <= K(s)[(2N)^(-sigma-1)-(2N+2)^(-sigma-1)]
where K(s)=|s||s+1|/[4(sigma+1)]. Define G_N=K(s)(2N)^(-sigma-1). The integral of x^(-sigma-2) over the block is the difference of endpoint powers divided by sigma+1. Thus each increment is bounded by G_N-G_(N+1).

Induction using the triangle inequality gives |B_(2,N+k)-B_(2,N)|<=G_N-G_(N+k)<=G_N. The earlier accepted first-order sieve error already proves convergence to (1-2^(-s))zeta(s) (E_(2N)->0). Taking limits in the finite bound gives the proposed global theorem
|(1-2^(-s))zeta(s)-B_(2,N)(s)|<=G_N.
No assumption of zeta nonvanishing, no conditional inverse series or infinite Euler product. A strict test G_N<|B_(2,N)| implies zeta(s)!=0 by contradiction at a zero.

### Early comparison and limitations
At equal largest index 2N, the paper algebra gives G_N/E_(2N)=sigma|s+1|/[8N(sigma+1)] (E>0). For the scaled ordinary disk divide further by |1-2^(-s)|>0. At fixed s, sufficiently large N therefore gives a strictly smaller radius than the scaled original disk; the coefficient grows with |Im(s)|, so the improvement is not a uniform fixed-cutoff statement. These ratio comparisons are a proposed next formal test, not declarations of this batch. Different centers still prevent inferring actual certificate superiority from radius alone. The old F-011 dominance proof used a translated disk and does not apply directly to this independently derived radius. No demonstrated extra certified point yet. Need compare to RP-010 (endpoint-corrected ordinary approximation) and seek a rigorous separating example or a structural dominance theorem. Do not infer RH or novelty from the second-order enclosure. No numerical algorithm or runtime advantage claimed.

### Formal declarations
IRHR/OddSieveError.lean: zeta_power_second_derivative, zeta_power_second_derivative_norm, zeta_midpoint_cell_error, odd_sieve_step_bound, odd_sieve_finite_budget, odd_sieve_budget_nonneg, odd_sieve_second_order_error, odd_sieve_second_order_certificate.
Named project sources: zeta_power_derivative, midpoint_cell_bound, odd_sieve_midpoint_step, sieve_approx_error, euler_budget_tendsto_zero, euler_budget_nonneg, limit_error_of_finite_budget. Pinned Mathlib derivative constant multiplication and real-power integration/norm identities (Deriv/Mul, Pow/Deriv, Pow/Real, SpecialFunctions/Integrals), standard norm and metric limit facts. No excluded source consulted; full proof-term extraction outstanding.

## Part E acceptance
Exact commit 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b; [run 46207775193](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207775193), job 141174320180. Raw log inspected: Lean 4.19.0, strict build and final explicit audit passed; 258 reports, 129 distinct expected names, no missing, unexpected or disallowed reports. All eight statements and named project/source dependencies reviewed. No nonvanishing assumption in the error theorem. Node.js checkout deprecation is infrastructure-only. Full proof-term extraction outstanding. Charter v0.4 commit acd8ee98bd322f268083f0b5c6f2bbbddd26041c also has a successful run 46208277975 (status checked, not used in place of the exact mathematical audit).

## Part F — Creative transfer to a stronger endpoint baseline (FV-011-10)
Status: PAPER-PROVED; strict CI pending. Part E accepted (FV-011-09). First active PS-005 test under charter v0.4; RP-010 EXPLORING.

Define T_N=A_N-(1/2)N^(-s) and J_N=|s||s+1|/[8(sigma+1)]N^(-sigma-1). The subtraction of half the endpoint converts a right-endpoint difference into a trapezoid difference, not a new assumption about zeta:
T_(N+1)-T_N = (f(N)+f(N+1))/2 - integral_N^(N+1) f.

Transfer PC-009's weighted integration-by-parts capability rather than assume that sieving is essential. On [a,a+1] use u=x-a-1/2 and q=2(x-a)(a+1-x). The first integration gives integral u f' = (f(a)+f(a+1))/2 - integral f; the second gives integral q f'' = 4 integral u f', since q vanishes at both ends and q'=-4u. The exact trapezoid error is therefore (1/4) integral q f''. As 0<=q<=1/2, its norm is at most (1/8) integral |f''|. Specialize PC-010's second derivative norm, integrate and telescope as in Part E. T_N tends to zeta by PC-002 and |N^(-s)|=N^(-sigma)->0; thus |zeta-T_N|<=J_N. Strict J_N<|T_N| implies nonvanishing. No dependence on nonvanishing, no external excluded source.

### Comparative identity and limit of the claimed gain
Complete multiplicativity makes the endpoint corrections cancel exactly: B_(2,N)=T_(2N)-2^(-s)T_N. The two budgets satisfy G_N=2 J_(2N). Therefore the odd sieve and endpoint-corrected approximation share the same second-order decay at equal maximum index. The scaled ordinary enclosure has radius |1-2^(-s)|J_(2N), which is strictly less than G_N for sigma>0 since |2^(-s)|<1 and J_(2N)>0. This last strict inequality is paper algebra, not a separate formal declaration. Different centers still prevent concluding certificate dominance. In particular, the order improvement alone cannot establish an arithmetic advantage of the sieve. Test actual coverage against this stronger baseline; a rigorous separating example or a scoped dominance theorem is still required (MT-003).

### Capability and synthesis audit
PS-005 transfers weighted integration by parts from PC-009 and second derivative specialization/telescoping from PC-010 to PC-002's ordinary approximation. Candidate PC-011 is a second-order ordinary enclosure. Candidate PC-012 is exact comparison of sieve and corrected endpoint centers and budgets. New information is the baseline and algebraic interface, not a proof of RH or a novelty claim. Reuse these interfaces in future combinations; stop developing mere higher-order enclosures if no independent magnitude/direction control emerges. All statements retain sigma>0,s!=1,N>=1 where needed.

Formal declarations: IRHR/EndpointCorrection.lean: trapezoid_kernel_identity, trapezoid_cell_bound, zeta_trapezoid_cell_error, endpoint_step_identity, endpoint_step_bound, endpoint_finite_budget, endpoint_budget_nonneg, endpoint_second_order_error, endpoint_second_order_certificate, odd_sieve_endpoint_identity, odd_sieve_endpoint_budget_ratio.
Named sources: weighted_cell_parts, bounded_weight_integral, zeta_power_derivative, zeta_power_second_derivative and norm, corrected_step_identity, euler_limit_spec, euler_limit_eq_zeta, dirichlet_weight_norm, dirichlet_weight_mul, limit_error_of_finite_budget; pinned Mathlib FTC, derivative product rules, integral_rpow, rpow limit, real/complex norms. No new library version or axiom. Full proof-term extraction outstanding.

### Part F — formal verification incident and correction (2026-11-29)
FV-011-10 failed at e7ab4828cb81dff515d14375af61795a23b71a79, [run 46233661254](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46233661254), job 141254822776. Raw log inspected: EndpointCorrection.lean:38:6 failed rewriting an unapplied lambda expression; line 63:62 parser rejected nested closing brackets (the bound goal remained); line 121:2 ring failed to identify integral endpoints with different Nat-to-real cast syntax; line 214:57 budget ratio left inverse denominators unnormalized. Of eleven new reports, endpoint_budget_nonneg and odd_sieve_endpoint_identity had only allowed axioms; nine contained sorryAx through error recovery. Strict build failed before final explicit audit. All eleven remain PAPER-PROVED, 129 accepted unchanged. No mathematical counterexample found.

FV-011-11 corrective submission: use simp for beta reduction and boundary evaluations in weighted integration by parts; name the scalar norm equality separately; normalize the natural-to-real successor cast in both the identity and target; factor the budget denominator and rewrite nested division without imposing any nonzero hypothesis. Proof scripts only; all eleven statements, hypotheses, named dependencies, environment pins, warning policy and 140-name audit retained. No dependent comparative proof submitted before acceptance.

FV-011-12 preemptive refinement of FV-011-11: the latter is commit f2e9d6c926c161c9d1f4f4e7c65a225ca8f51c47, [run 46235050215](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46235050215), in progress when inspected. Diff review identified that the unrestricted reverse nested-division rewrite could match the left-hand denominator rather than the intended right-hand one. Instantiate all three arguments to target the factored right-hand denominator only. This is not an observed CI failure or new mathematical obstruction. All statements and gate unchanged; 129 accepted, 11 pending.

### Part F — verification follow-up
FV-011-11 (commit f2e9d6c926c161c9d1f4f4e7c65a225ca8f51c47, [run 46235050215](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46235050215), job 141259116592) and FV-011-12 (commit 405f22ef0a952e80ccd81c476ddbf80691138215, [run 46235110430](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46235110430), job 141259305491) both failed on the unknown identifier div_div_eq_div_mul at EndpointCorrection.lean:220:8. Raw logs inspected: the previous four-site failure was reduced to the budget ratio proof; the other ten new declarations printed clean axiom reports in FV-011-12. The final strict gate was not reached. No mathematical rejection and no separate acceptance.

FV-011-13 replaces the unknown identifier with div_mul_eq_div_div, checked in the pinned Mathlib [Algebra/Group/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Algebra/Group/Basic.lean). This lemma has the required direction a/(b*c)=a/b/c; no nonzero premise is added. All mathematical statements and dependency pins are unchanged. The existing gate is strengthened to check every explicit axiom report, unexpected names and duplicates, while retaining all 140 names and the identical axiom allowlist. A separate dependency-audit workflow is submitted; it does not substitute for the mathematical gate. All eleven remain PAPER-PROVED until exact CI acceptance.

### Part F — formal acceptance
FV-011-13 FORMAL-VERIFIED under the charter v0.4 mathematical acceptance gate: exact commit 9b8d6be1aa32e81ba325c9597d8129a50ee77744, [run 46236424934](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46236424934), job 141263353089. Run metadata and raw logs independently inspected: successful strict build; 280 reports, exactly 140 distinct expected names, two reports per name, no missing/unexpected names or disallowed axioms; strengthened explicit gate printed 140 expected names with no duplicates, missing or unexpected reports. All eleven statements and named source dependencies reviewed in EndpointCorrection.lean: unchanged hypotheses and conclusions, no RH or nonvanishing premise in the global error bound; certificate is conditional, exact algebraic comparison does not establish coverage dominance. Lean 4.19.0 and Mathlib pin retained. Separate complete dependency extraction remains unresolved (_obj reference in audit tool); no independent local build claimed.
No Part G submitted in the independent audit phase.

## Part G — Phase-conditioned dominance and a scalar-information obstruction (FV-011-14)

Status: PAPER-PROVED; strict CI pending. Prerequisites FV-011-13, PC-008/011/012. HA-002 separately reproduced the earlier 140-root closure. Local Lean reproduction remains deferred at the owner's request while awaiting a new computer.

### Question and early discriminating test

At equal maximum cutoff M=2N, can the midpoint-derived odd sieve certify nonvanishing where the endpoint-corrected baseline cannot? A deterministic exploratory NumPy scan (scripts/compare-endpoint-sieve.py) used sigma in {0.501,0.55,0.70,0.90,0.99}, t=0,0.025,...,249.975 and M=2,4,...,400 (10,000,000 comparisons). Results: no sieve-only successes; endpoint-only successes respectively 244429,230628,161306,83221,64885 (784469 total). Complex floating-point arithmetic, not interval bounds or certified witnesses; no universal inference. The scan motivates a dominance investigation, not a decision to reject RP-009 globally.

### Paper argument

Write w=2^(-s), a=T_N, b=T_(2N), e=J_(2N), G=2e. Assume sigma>0, s!=1, N>=1. Accepted identity B=b-wa=(1-w)b+w(b-a). The accepted finite endpoint bound yields |b-a|<=J_N-e. Exact dilation gives |w| J_N=2e by positive-real power multiplication and 2^(-sigma)=2*2^(-sigma-1). Hence
|w| |b-a| <= (2-|w|)e.
If the computable increment satisfies |1-w|e+|w||b-a|<=G, then a strict sieve certificate G<|B| forces e<|b| by the already verified shifted_disk_certificate_dominated. This comparison needs no nonvanishing assumption. In particular, if Re(w)>=1/2, then |1-w|<=|w| (square both sides using residual_square_identity). The finite increment budget implies the computable condition, so odd-sieve success entails endpoint success throughout this phase sector. At t=0 and 1/2<sigma<1 the sector condition holds; outside that sector no theorem of dominance follows from this argument alone. More generally the realized increment test can be applied outside the sector.

### Information obstruction

The finite scalar budget alone cannot establish universal dominance for arbitrary abstract centers and multipliers. Take a=3,b=1,w=-2/3,e=1. Then 0<|w|<1, |b|=e, |w||b-a|=4/3=(2-|w|)e, yet |b-wa|=3>2e. This countermodel does not claim these numbers arise as zeta approximations. It rejects only an inference from the listed scalar constraints, not actual universal dominance for zeta. The phase sector and realized increment expose where more directional/oscillatory information is necessary. No new approximation order, universal nonvanishing or RH claim.

### Formal interface

IRHR/EndpointComparison.lean: endpoint_dilation_budget, halfplane_norm_comparison, odd_sieve_endpoint_dominated_of_increment, odd_sieve_endpoint_dominated_in_sector, second_order_scalar_budget_countermodel. Named accepted inputs: dirichlet_weight_norm, residual_square_identity, shifted_disk_certificate_dominated, endpoint_finite_budget, endpoint_budget_nonneg, odd_sieve_endpoint_identity, odd_sieve_endpoint_budget_ratio. Pinned Mathlib Real.rpow_add_one and Real.mul_rpow, basic ordered-real and complex norm algebra; no excluded source or new pin. Candidate PC-013; PS-005 scoped comparative test; F-012 scalar-information obstruction (pending). MT-003 remains OPEN outside proven scope; MT-001/002/004 unchanged. Do not advance through this milestone before strict gate and dependency audit.

### FV-011-14 — FORMAL-VERIFIED (2026-11-29)
Exact commit e0d3752134b63ae5752b30277ee8d328617b53b2, [mathematical run 46280498757](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46280498757), job 141401341137. Raw log and exact workflow inspected: strict build, 290 reports, 145 expected distinct declarations, exactly two reports per name, no missing/unexpected/disallowed names; explicit audit passed. All five statements reviewed, with phase hypothesis and increment bound retained; scalar witness is abstract, not an actual zeta witness. Separate [dependency run 46280498768](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46280498768), validation job 141402602080: exact commit, 145 audited roots, 220 project roots, 53,188 reachable kernel declarations, 1,973,694 edge occurrences, zero unresolved in audited closure; only the three permitted axioms. RH OPEN; 145 accepted. Local Lean reproduction deferred.

## Part H — Signed directional information at equal cutoff (FV-011-15)
Status: PAPER-PROVED, strict CI and new dependency audit pending. Part G accepted above. This is a scoped comparison diagnostic, not an independent tail estimate or a proof of RH.

### Discriminating experiment
Repeat the original 10-million-point scan, now counting failure of the endpoint test (|b|<=e) and of the actual increment dominance test (|1-w|+|w||b-a|/e>2). The script scripts/compare-directional-sieve.py was executed locally using NumPy floating point. Exact endpoint-only and sieve-only counts reproduce Part G. Among 2,000,441 endpoint failures, the actual increment criterion does not explain 28 cases, all sigma=0.501 and maximum cutoff M=4. No actual sieve-only success observed. The signed test below explains all 28: its normalized squared bound is <=4 in each (maximum about 2.876105). For example, sigma=0.501,t=13.3,M=4 gives |b|/e=0.416225, triangle bound/e=2.00004545, signed squared bound/e^2=2.65256338, |B|/(2e)=0.25946343. The numbers are exploratory, not certified inequalities or universal evidence.

| sigma | endpoint fails | triangle test inconclusive among failures | signed test also inconclusive |
|---|---:|---:|---:|
| .501 | 685012 | 28 | 0 |
| .55 | 603399 | 0 | 0 |
| .70 | 354320 | 0 | 0 |
| .90 | 197889 | 0 | 0 |
| .99 | 159821 | 0 | 0 |

### Mathematical mechanism
Let c=1-w, v=w(b-a), so B=cb+v. Use the real Euclidean inner product on complex coordinates P(u,v)=Re(u)Re(v)+Im(u)Im(v). Exact identity |cb+v|^2=|c|^2|b|^2+|v|^2+2P(cb,v). Define C=|c|^2 e^2+|v|^2+2P(cb,v). Under |b|<=e, e>=0, |B|^2<=C. If C<=g^2 with g>=0, then |B|<=g. Thus g<|B| implies e<|b|. For g=G=2e this gives a directional dominance criterion. Unlike replacing the cross term with its absolute upper bound, it preserves the actual relative direction. Moreover, under |b|<=e, P(cb,v)<=|c||b||v|<=|c|e|v|, hence C<=(|c|e+|v|)^2. This proves noninferiority to the actual increment test on the relevant endpoint-failure domain. Equality is not asserted. Abstract strict example c=5/3,b=1,v=-2/3,e=1,g=2: triangle bound 7/3>2 while C=1<=4. Compatible with w=-2/3,a=0, but not claimed to be actual zeta data.

### Limits and next test
The cross term uses known finite centers only. The exact identity C=|B|^2+|c|^2(e^2-|b|^2) shows that this is a diagnostic for dominance, not an independent estimate of the unknown zeta tail. In particular it cannot supply a new nonvanishing certificate at a point where neither existing certificate succeeds. The scan provides no universal theorem outside the sector. Do not escalate higher-order approximation or claim actual comparative gain from this diagnostic. Candidate next mechanism (OPEN): exploit projection of the exact second-derivative Peano kernel along a chosen unit complex direction, before replacing the integrand by its norm. Seek an independently computable signed projection enclosure for the tail; compare to the endpoint disk and test strict additional coverage. This requires new analytic control, not just algebraic rearrangement of finite centers. No excluded proof consulted, no novelty claim.

Formal module IRHR/DirectionalComparison.lean: directional_square_identity, directional_disk_bound, directional_budget_le_triangle_of_failure, odd_sieve_endpoint_dominated_of_direction, directional_budget_strict_gain. Named inputs: endpoint_budget_nonneg, odd_sieve_budget_nonneg, odd_sieve_endpoint_identity, and pinned Mathlib complex normSq coordinate/multiplicative identities, norm triangle, ordered real arithmetic. No extra hypotheses on zeta or new axioms. PC-014 candidate. PS-005 comparative diagnostic; MT-003 universal comparison OPEN; MT-001/002/004 OPEN.


### FV-011-15 — FORMAL-VERIFIED (2026-11-29)
Exact commit e80d81d05e572ae9744618688f732b2183808639; [strict run 46298203719](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46298203719), job 141456906853. Independently parsed raw logs against exact workflow: 300 genuine reports, 150 distinct names, twice each (build and explicit audit), no missing, extra or disallowed reports. Strict build and final explicit 150-name gate passed. Five statements and dependencies reviewed; finite-center diagnostic only. [Dependency audit 46298203629](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46298203629), extract 141456906675, validate 141458309537: 150 audited roots, 228 project roots, 53,201 reachable kernel declarations, 1,974,933 global edge occurrences, zero unresolved within audited closure, only the three allowed logical axioms. Three unresolved references remain outside closure. Artifacts 15325425897 (graph, 11,367,362 bytes) and 15324708862 (validation, 5,838 bytes). Lean 4.19.0 and Mathlib pin unchanged. Local Lean reproduction deferred. RH OPEN; 150 accepted.

## Part I — Recentered second-derivative kernel (FV-011-16)
PAPER-PROVED; new strict 158-name gate and dependency audit pending. RP-011 / PS-006 / PC-015. No excluded literature consulted; novelty unassessed.

Let sigma>0, s!=1, N>=1. For f(x)=x^(-s), K_a(x)=(x-a)(a+1-x)/2 on [a,a+1], the accepted trapezoid identity gives R_a=integral K_a f''. Instead of replacing K_a by its maximum 1/8, split K_a=1/16+(K_a-1/16). The centered kernel has absolute value <=1/16 (complete the square). The constant component integrates exactly to (f'(a+1)-f'(a))/16. Therefore |R_a-(f'(a+1)-f'(a))/16| <= (1/16) integral |f''|. This retains an actual complex component before applying norms. Sum from N to M-1: derivative terms telescope, and the budget is (J_N-J_M)/2. Since f'(M)=-s M^(-s-1)->0, T_M->zeta(s), the resulting enclosure is |zeta(s)-U_N(s)|<=J_N/2 where U_N=T_N+D_N and D_N=s N^(-s-1)/16. No nonvanishing premise. Same second-order decay, not a higher-order remainder. The integral of f'' is evaluated exactly, including phase across cells. A strict certificate |U_N|>J_N/2 implies zeta(s)!=0. For any unit direction u the projection of zeta-T_N onto u is in [Re(conj(u)D_N)-J_N/2,Re(conj(u)D_N)+J_N/2]; this is independent of the unknown zeta and uses only N,s. The new disk is inside the old: |D_N|/(J_N/2)=(sigma+1)/|s+1|<=1. Thus old endpoint success implies new success, at equal index. The new center is explicit, no extra partial sum. This is a genuine improvement of enclosure, not merely finite-center manipulation. Not a runtime claim or proof of RH. At t=0 the disks touch; for t!=0 containment is strict. A stronger directional or oscillatory residual estimate remains open; recentering is an Euler–Maclaurin-type mechanism and no novelty is asserted.

### Discriminating scan, actual execution
NumPy float64/complex128: sigma=.501,.55,.70,.90,.99; t=0 to 249.975 step .025; N=1..400. At all cutoffs, new success and both original A and endpoint T fail: 409893,388404,240142,123067,96454 respectively. At equal even cutoff M=2N, count additionally failing odd-sieve: 205167,194478,120156,61376,48092. Total 629269 extra successes relative to all three at equal even cutoff (10 million comparisons); no assertion of rigorous extra coverage from floats alone. Robust example sigma=.55, t=13.45, M=8: |A|/E=.0573666671, |T|/J=.7740115477, |B|/(2J)=.7640204129, |U|/(J/2)=1.6590827983. This is an actual sampled zeta approximation, not an abstract countermodel. Seek rigorous rational/interval witness, then quantify structural scope. All counts concern (s,cutoff) pairs, not distinct points and not points unattainable at every other cutoff. See scripts/compare-centered-endpoint.py. The global RH bridge remains OPEN: at a zero the new disk must still contain zero; no bound guaranteeing exclusion across the strip.

Formal module IRHR/CenteredEndpoint.lean: centered_trapezoid_cell_bound, zeta_centered_trapezoid_cell_error, centered_endpoint_step_bound, centered_endpoint_finite_budget, centered_endpoint_error, centered_endpoint_certificate, centered_endpoint_displacement_bound, centered_endpoint_dominates. Sources: trapezoid_kernel_identity, zeta_power_derivative, zeta_power_second_derivative and norm identities, endpoint_step_identity, endpoint_budget_nonneg, euler_limit_spec/euler_limit_eq_zeta, limit_error_of_finite_budget; pinned Mathlib FTC, integration monotonicity and complex norm bounds. All eight pending CI; no downstream proof uses them as verified. Projection statement is a direct geometric consequence of proposed disk (not a separate accepted declaration).


## FV-011-16 failure / FV-011-17 corrective submission
Exact failed commit b0e0faed65411209353062c57996ad677396d5ae; [strict run 46300440969](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46300440969), job 141463863066; [dependency run 46300440921](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46300440921), extract job 141463862936, validation skipped. Raw logs show three primary sites: line 37 integral_sub rewrite cannot match pointwise scalar multiplication; lines 201 and 224 unexpected token closing brackets in inline norm proofs. Secondary unclosed goals and all eight reports contain error-recovery sorryAx; no new declaration accepted. FV-011-17 gives explicit IntervalIntegrable types for the two scaled integrands and separates the scalar norm equalities into named facts. Mathematical statements, hypotheses, imports, pins and 158-name gate unchanged. No dependent mathematical work until acceptance; 150 accepted, RH OPEN.

Independent numerical reproduction in the corrective cycle: actual NumPy execution reproduces all ten per-sigma counts. mpmath.iv (45 decimal digits) for s=11/20+(269/20)i,M=8 gives ratios enclosed respectively in (0.05736,0.05737), (0.77401,0.77402), (0.76402,0.76403), (1.65908,1.65909). Numerical library interval check, not Lean verification. Reproducible script added.


## FV-011-17 failure / FV-011-18 corrective submission
Exact failed commit 3a7f7d219e1d6163fa2d17ae8fec0c5693b6ac8c; [strict run 46302120068](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46302120068), job 141469166449; [dependency run 46302120065](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46302120065), extract job 141469166211, validation skipped. Both raw logs inspected: previous three primary sites eliminated. Single remaining error at CenteredEndpoint.lean:210:4, linarith cannot close convergence goal because unfolding endpointDerivative at hu changes the norm atom on its left side while the goal retains the definition. Six new declarations report only allowed axioms; centered_endpoint_error and centered_endpoint_certificate contain error-recovery sorryAx. FV-011-18 proves the exact derivative norm as a separate local equality and rewrites only that norm in hu; restricts linear arithmetic to the six relevant inequalities. No change to statements, hypotheses, pins, imports, 158-name gate or allowlist. 150 accepted; eight remain PAPER-PROVED pending complete gate; RH OPEN.


## FV-011-18 — FORMAL-VERIFIED (2026-11-29)
Exact commit 930d787c2ed069e1c5207a7bd6fa430ad9be88ef; [strict run 46302773847](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46302773847), job 141471214311. Independently parsed raw logs against exact workflow: 316 reports, 158 distinct names twice each, no missing, extra or disallowed names, strict build and explicit audit PASS. [Dependency run 46302773922](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46302773922), extract 141471214708, validate 141472690785 both PASS. 158 audited roots, 244 project roots, 53,217 audited reachable kernel declarations, 1,977,917 global edge occurrences, zero unresolved in audited closure; only propext, Classical.choice, Quot.sound. Three previously identified non-kernel references outside closure retained. Both artifacts downloaded and local SHA256 matched GitHub: graph 15327016560 (11,384,313 bytes; 9691ec3025386189f3f6dd396bc05cd904739a241132c6731e0d6410c0bd09fe), validation 15326666811 (6,139 bytes; 9d881ef7a25f1da62cbbfe0bf513d968d1579299e91b6c2831140b1940bc1242). Independent Python traversal from the 158 summary roots reproduced closure, edge count, zero missing and three axioms. Local Lean rebuild deferred. RH OPEN; 158 accepted.


## Part J — FV-011-19: zero-mean kernel cancellation (PAPER-PROVED)
The prior 1/16 is the midpoint of the range of K(y)=y(1-y)/2 on [0,1], not its mean. The actual mean is 1/12. Set P(y)=y²/4-y³/6-y/12=y(1-y)(2y-1)/12. P'=K-1/12 and P(0)=P(1)=0. Since y(1-y)≤1/4 and |2y-1|≤1, |P|≤1/48 (conservative, not sharp). Integration by parts gives the corrected cell residual exactly -∫P(x-a) f'''(x) dx. No boundary term. For f=x^(-s), third derivative = -s(s+1)(s+2)x^(-s-3). Telescoping finite increments and convergence prove, for σ=Re s>0, s≠1, N≥1:
V_N=T_N+s N^(-s-1)/12, R_N=|s||s+1||s+2| N^(-σ-2)/(48(σ+2)), |ζ(s)-V_N|≤R_N. Thus |V_N|>R_N implies ζ(s)≠0.
R_N/(J_N/2)=|s+2|(σ+1)/(3N(σ+2)). Radius improves when N exceeds this threshold; not unconditional disk containment or score dominance (centers differ). Fixed s: one extra power of N in the tail. At large |t| and fixed N this estimate worsens; does not prove RH or uniform high-height nonvanishing. This recovers a classical Euler–Maclaurin correction by direct independent kernel manipulation; no novelty claim. Further P also has zero mean by antisymmetry; potential second primitive and fourth derivative are deferred until gate.
Numerical witness (actual NumPy search and mpmath.iv 45-digit interval execution): s=11/20+(123/10)i, N=3. Old centered score in (0.94258,0.94259), new score in (1.12171,1.12172), radius ratio in (0.84838,0.84839). Strict same-cutoff gain over centered certificate, not a claim that all other certificates fail, not Lean interval proof. Script scripts/check-mean-witness.py. No excluded literature consulted.
Formal submission IRHR/MeanZeroEndpoint.lean, eight declarations: mean_zero_trapezoid_cell_bound, zeta_power_third_derivative, zeta_power_third_derivative_norm, zeta_mean_trapezoid_cell_error, mean_endpoint_step_bound, mean_endpoint_finite_budget, mean_endpoint_error, mean_endpoint_certificate. Strict 166-name and dependency gates pending; 158 accepted.


## FV-011-19 failure / FV-011-20 corrective submission
Exact failed commit 7381001be60448d3dc29e89a7d9f00469c0c1f87; [strict run 46304107214](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46304107214), job 141475426726; [dependency run 46304107138](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46304107138), extract 141475426415; validate 141476780312 skipped. Both raw logs inspected. Two primary errors: line 57 unnecessarySeqFocus linter under warningAsError; line 180 type mismatch after an unqualified reverse mul_sub rewrite factored the complex derivative difference rather than the intended real budget difference. Four declarations report only allowed axioms; remaining four report error-recovery sorryAx from mean_endpoint_step_bound. FV-011-20 replaces unnecessary sequencing with separate ring tactic, removes ambiguous reverse rewrite and normalizes multiplication over subtraction in both statement and source via simpa only. No statement, definition, hypotheses, workflow, pin or linter changes. 158 accepted, 8 pending full 166-name gate; RH OPEN.


## FV-011-20 — FORMAL-VERIFIED (2026-11-29)
Exact commit 78a5973277a540a59a61ce035df910103f5100a2; [strict run 46304699342](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46304699342), job 141477263291. Parsed raw logs against exact workflow: 332 reports, 166 distinct names twice each, no missing, extra or disallowed names. Strict build and explicit gate PASS. [Dependency run 46304699343](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46304699343), extract 141477263223 and validate 141478994255 PASS. 166 audited roots, 262 project roots, 53,240 audited reachable kernel declarations, 1,980,886 module-wide edge occurrences, zero unresolved in audited closure; only propext, Classical.choice, Quot.sound. Three previously identified non-kernel references outside closure retained. Both artifacts downloaded and SHA256 matched GitHub: graph 15327935212 (11,402,953 bytes; 98b91594892fbd22a0ec51f99a6683cc08898da205ba83902b393161d9776497), validation 15327717309 (6,445 bytes; dcf50b6f3ef7f42f39864f6c4541689009977faefa5d177f652ca9d52add69e5). Independent local Python traversal from the 166 summary roots reproduced counts, zero missing and three axioms. Local Lean rebuild deferred. Re-executed Part J numerical interval witness at 45 digits and reproduced all three published ratios. RH OPEN; 166 accepted.


## Part K — FV-011-21: second primitive, unchanged center (PAPER-PROVED)
From Part J, P(y)=y(1-y)(2y-1)/12 is antisymmetric: P(1-y)=-P(y). Its primitive Q(y)=-y²(1-y)²/24 has Q'=P, Q(0)=Q(1)=0. Since 0≤y(1-y)≤1/4, |Q|≤1/384 (sharp at y=1/2). Integrate the Part J residual -∫P f''' by parts again: it equals ∫Q f'''' with no boundary term. Unlike changing 1/16 to 1/12, this improvement leaves the center V_N exactly unchanged. With σ=Re s>0, s≠1, N≥1, f''''=s(s+1)(s+2)(s+3)x^(-s-4), the telescoping and convergence argument yields
W_N=|s||s+1||s+2||s+3| N^(-σ-3)/(384(σ+3)), |ζ(s)-V_N|≤W_N.
Hence both R_N and W_N bound the same error and the hybrid radius min(R_N,W_N) is unconditionally no worse than either radius for this center. W_N/R_N=|s+3|(σ+2)/(8N(σ+3)); improvement iff N exceeds |s+3|(σ+2)/(8(σ+3)). Fixed s, a further power of N; high |t| at fixed N not controlled. No claim of dominance against different centers or RH proof. Classical Euler–Maclaurin structure, no priority claim. Deliberate stop after this batch: higher orders alone cannot establish a uniform lower bound on |V_N|; next investigate lower-bound/height bottleneck and correlated combinations, not automatic indefinite higher derivatives.
Numerical witness: actual NumPy scan, then mpmath.iv at 45 decimal digits, s=11/20+(281/20)i, N=8. Old score |V|/R in (0.66831,0.66832); new |V|/W in (4.10901,4.10902); W/R in (0.16264,0.16265). Same center, same N, strict improvement, no claim that all other certificates fail. Numerical library interval checks, not Lean verified. Reproduction scripts/check-fourth-witness.py.
Formal submission IRHR/FourthEndpoint.lean: fourth_trapezoid_cell_bound, zeta_power_fourth_derivative, zeta_power_fourth_derivative_norm, zeta_fourth_trapezoid_cell_error, fourth_endpoint_step_bound, fourth_endpoint_finite_budget, fourth_endpoint_error, fourth_endpoint_certificate, hybrid_endpoint_error, hybrid_endpoint_certificate. 176-name strict and dependency gates pending. 166 accepted; RH OPEN.
