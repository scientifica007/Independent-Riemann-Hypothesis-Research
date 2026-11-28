# Independent Riemann Hypothesis Research (IRHR)

Started 2026-11-28. Objective: independently investigate the Riemann hypothesis, without consulting the Alpöge–Claude proof or its derivatives.

**Current status: RH not proved by this project.** Study 001's six formal declarations passed CI and axiom audit at b02592ef. Study 002 passed CI and axiom audit at ebcefd24. Study 003 passed CI and axiom audit at 699c040c. Study 004 passed CI and axiom audit at b4387593. Study 005 (finite Möbius convolution) is submitted; verification pending.

- [Research charter](research/charter.md)
- [Research register](research/register.md)
- [Study 001](studies/001-symmetry-obstruction.md)
- [Study 002](studies/002-half-strip-reduction.md)
- [Study 003](studies/003-exact-target.md)
- [Study 004](studies/004-nonvanishing-certificates.md)
- [Study 005](studies/005-finite-convolution.md)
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
