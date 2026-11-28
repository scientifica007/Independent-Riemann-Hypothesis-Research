# Research register

| ID | Statement / task | Status | Evidence |
|---|---|---|---|
| IRHR-000 | Research charter and Lean baseline | DRAFT | Source committed; initial CI not yet observed |
| IRHR-001 | Reflection symmetry alone does not force critical-strip zeros to lie on the critical line, even for a nonzero polynomial | PAPER-PROVED; formal pending | Study 001; IRHR/Foundations.lean |
| IRHR-002 | Audit target equivalence, functional equation and analytic restrictions in pinned Mathlib | OPEN | Next independent batch after initial CI |
| RH | Mathlib RiemannHypothesis | OPEN in this project | No proof claimed |

Verification evidence: no CI pass or axiom audit recorded at initialization. Record exact commit, run URL, and conclusions on follow-up.

## CI incident FV-001-01 — 2026-11-28
- Commit: b8d0938ce30b04ac5d07fda48da31d1174a86f24
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46183985124
- Observed failure: lean-action configuration stopped with “No lake-manifest.json found. Run lake update to generate manifest”. Elan and Lean 4.19.0 installed successfully; proof build and axiom audit skipped.
- Classification: infrastructure failure, not proof rejection; all theorem statuses remain pending.
- Remediation: add lockfile derived from Mathlib v4.19.0's exact upstream manifest (c44e0c8ee63ca166450922a373c7409c5d26b00b), pin Mathlib by SHA, use Ubuntu 24.04 and the exact lean-action revision recorded in the failing log. Disable duplicate action build/test/lint; strict build and axiom gate remain mandatory. Lockfile constructed from upstream metadata; actual compatibility pending CI.

## CI incident FV-001-02 — 2026-11-28
- Commit: a97fdfc9c20c2dc5d96ecdaca21ffef75158f3b9
- Run: https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46184380969
- Environment and all nine pinned packages resolved; 6641 Mathlib cache files downloaded successfully. Strict build failed in polynomial_left_zero (unsolved goal after simp normalized 1/4 to 4⁻¹); dependent symmetry_insufficient consequently contained sorryAx. Four other declarations printed only allowlisted axioms, but batch acceptance remains pending. No explicit placeholder was added.
- FV-001-03 remediation: unfold counterexamplePolynomial and rewrite directly with the already-proved h and zero_mul. Statement, dependencies and verification gate unchanged. Await exact new CI result before advancing.
