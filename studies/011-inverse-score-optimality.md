# Study 011 — Foundational limits of approximate-inverse certificates (Parts A–B)
Date: 2026-11-29 (Algeria). Status: Parts A–B FORMAL-VERIFIED (FV-011-01/02).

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
