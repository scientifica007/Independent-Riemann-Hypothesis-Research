# Study 002 — Classical analytic constraints and a half-strip reduction
Date: 2026-11-28. Status: FORMAL-VERIFIED at ebcefd24f7498d742c6ea0e9d8b3b6068b9d7a69. No novelty claimed.

## Dependencies and provenance
Pinned Mathlib v4.19.0 commit c44e0c8ee63ca166450922a373c7409c5d26b00b, specifically:
- [RiemannZeta.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/NumberTheory/LSeries/RiemannZeta.lean): RiemannHypothesis, completedRiemannZeta_one_sub, riemannZeta_one_sub.
- [Nonvanishing.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/NumberTheory/LSeries/Nonvanishing.lean): riemannZeta_ne_zero_of_one_le_re.
- Study 001 verified at b02592ef546d62136dda6f89239e2a836ef2fab0.
These are classical facts; no modern claimed proof was consulted.

## IRHR-002A — Reflection of strip zeros
Let 0 < Re(s) < 1 and ζ(s)=0. Then s is neither 1 nor a nonpositive integer. The functional equation ζ(1-s)=2(2π)^(-s)Γ(s)cos(πs/2)ζ(s) gives ζ(1-s)=0. Also Re(1-s)=1-Re(s). No division by a possibly zero factor is required.

## IRHR-002B — Half-strip equivalence
Define S: every zero with 0<Re(s)<1 has Re(s)=1/2.
Define R: ζ(s)≠0 for 1/2<Re(s)<1.
S implies R immediately. Conversely, if an off-line strip zero has Re(s)>1/2, it contradicts R. If Re(s)<1/2, reflect it by 002A to obtain a zero with 1/2<Re(1-s)<1, also a contradiction.
Hence S ↔ R. This is a reduction, not a proof of R.

## IRHR-002C — Relation to exact target
Mathlib's exact RH implies S: a point in the open strip is neither a negative even integer nor 1. The converse is NOT asserted in this batch; it requires the classical exclusion of all nontrivial zeros outside the open strip. The pinned library already proves nonvanishing on Re(s)≥1; the left boundary and left half-plane must still be accounted for, including the special nonpositive integers and the pole convention. Do not confuse the pole-removed completed function completedRiemannZeta₀ with the usual xi function.

## Next milestone
Close the precise target equivalence by auditing the left half-plane. Then investigate independent sufficient conditions for R, with counterexamples and formal verification at each significant step.

## Formal status
IRHR/AnalyticBaseline.lean has five declarations; CI and axiom audit passed: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46184893963. All eleven reports contain only the standard allowed axioms. No proof of RH or original mathematical advance is claimed.
