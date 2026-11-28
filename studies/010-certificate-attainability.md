# Study 010 — Attainability of the corrected Möbius certificate (Part A)
Date: 2026-11-28. Status: PAPER-PROVED; FV-010-01 submitted, pending formal verification.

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
