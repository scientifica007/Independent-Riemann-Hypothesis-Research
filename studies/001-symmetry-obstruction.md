# Study 001 — Reflection symmetry is insufficient
Date: 2026-11-28. Classification: elementary baseline, no novelty claimed.

## Target
Use Mathlib v4.19.0's RiemannHypothesis as the exact target: every zero of riemannZeta other than negative even integers (and the pole convention at 1) has real part 1/2. The project alias Target does not assert its truth. Source: https://github.com/leanprover-community/mathlib4/blob/v4.19.0/Mathlib/NumberTheory/LSeries/RiemannZeta.lean

## Negative result IRHR-001
Let P(z)=(4z-1)(4z-3). Then P(1-z)=(3-4z)(1-4z)=P(z). P(0)=3, hence P is not identically zero. Its zeros include 1/4 and 3/4; both lie strictly inside the critical strip, neither on the critical line. It is entire and has real coefficients. Therefore reflection symmetry, even combined with these elementary properties, cannot alone exclude off-line zeros. The formal statement verifies reflection, nonzero at zero, and the two explicit off-line zeros; it does not formalize holomorphicity in this batch.

This is an obstruction to a general inference, not a counterexample to RH. The polynomial does not satisfy all the analytic and arithmetic constraints of the Riemann xi function.

## Formal evidence
IRHR/Foundations.lean: target_iff_mathlib, polynomial_reflection, polynomial_nonzero, polynomial_left_zero, polynomial_right_zero, symmetry_insufficient. CI and axiom audit passed at b02592ef546d62136dda6f89239e2a836ef2fab0: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46184637238. All six printed only propext, Classical.choice, Quot.sound.

## Next question
Audit the functional equation and completed zeta function in the pinned library. Seek additional analytic or arithmetic constraints that exclude the obstruction; do not assume that symmetry itself implies RH.
