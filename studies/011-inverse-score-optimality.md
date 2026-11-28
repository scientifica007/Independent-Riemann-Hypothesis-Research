# Study 011 — Foundational limits of approximate-inverse certificates (Part A)
Date: 2026-11-29 (Algeria). Status: FORMAL-VERIFIED (FV-011-01).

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
