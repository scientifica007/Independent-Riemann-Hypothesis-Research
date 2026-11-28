# Study 003 — Exact target equivalence
Date: 2026-11-28. Status: FORMAL-VERIFIED at 699c040c15fc0cade88086bf114a9c6b877b960a. Classical reduction, no novelty claim.

## Dependencies
Study 002 verified at ebcefd24f7498d742c6ea0e9d8b3b6068b9d7a69, run 46184893963. Pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b:
- [RiemannZeta.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/NumberTheory/LSeries/RiemannZeta.lean), including riemannZeta_zero and riemannZeta_def_of_ne_zero.
- [Gamma/Deligne.lean](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Analysis/SpecialFunctions/Gamma/Deligne.lean), Gammaℝ_eq_zero_iff.
No Alpöge–Claude proof or derivatives consulted.

## IRHR-003A: Gamma factor
For s ≠ 0 not a strictly negative even integer, Γ_R(s) ≠ 0 in Mathlib's totalized convention: its zeros are precisely s = -2n for n ∈ ℕ. This is the factor π^(-s/2)Γ(s/2); its totalized zeros represent poles of the ordinary meromorphic gamma factor, not analytic zeros.

## IRHR-003B: Nontrivial zeros in the open strip
Suppose ζ(s)=0 and s is not a strictly negative even integer. Since ζ(0)=-1/2, s≠0. The already verified right-half-plane exclusion implies Re(s)<1. If Re(s)≤0, then Re(1-s)≥1 and 1-s≠0. The identity ζ(s)=Λ(s)/Γ_R(s), with nonzero Γ_R(s), implies Λ(s)=0. Reflection Λ(1-s)=Λ(s) implies ζ(1-s)=0 by the same quotient formula (only its numerator must vanish). This contradicts the right-half-plane exclusion. Hence 0<Re(s)<1. The special value at the pole s=1 is treated by the pinned library's nonzero junk value convention; it does not assert a finite analytic value there.

## IRHR-003C: Exact equivalence
By 003B, StripRH implies Target. The reverse implication and StripRH ↔ RightStripZeroFree are verified in Study 002. Thus Target ↔ RightStripZeroFree. This is a classical equivalence, not a proof that either side holds.

## Research gate
IRHR/ExactTarget.lean contains five declarations and the axiom report. CI and audit passed at https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46185175400. Once accepted, investigate specific nonvanishing mechanisms within 1/2<Re(s)<1, with explicit counterexamples to insufficient conditions. Avoid indefinite reformulations with no route to a new estimate.
