# Independent Riemann Hypothesis Research (IRHR)

Started 2026-11-28. Objective: independently investigate the Riemann hypothesis, without consulting the Alpöge–Claude proof or its derivatives.

**Current status: RH not proved by this project.** Study 001 contains a classical elementary obstruction to a symmetry-only argument. Lean source is submitted; CI and axiom audit must be checked before calling it formally verified.

- [Research charter](research/charter.md)
- [Research register](research/register.md)
- [Study 001](studies/001-symmetry-obstruction.md)
- [Lean sources](IRHR/Foundations.lean)
- [CI](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions)

## Reproduce

Install elan, then use the pinned Lean/mathlib v4.19.0 environment:
```sh
lake update
lake exe cache get
lake build
lake env lean -DwarningAsError=true IRHR/Foundations.lean
```

Do not use a newer mathematical dependency without documenting its provenance and checking the independence policy.
