# Proof capability inventory — IRHR
Adopted 2026-11-29 under [charter v0.4](charter.md). Initial entries are a retrospective synthesis at parent 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b, not claims of novel mathematics. The [formal register](register.md) governs acceptance; the [path atlas](research-paths.md) governs research dispositions. Capability IDs describe reusable mathematical interfaces, not automatically composable theorems.

| ID / source path | Input and capability | Output and proven scope | Limitation / potential reuse |
|---|---|---|---|
| PC-001 / RP-001, RP-002 | Actual zeta functional equation and classical zero-location facts; Studies 001–003, FV-003-01 | Exact right-half-strip nonvanishing target equivalent to RH | Reflection alone fails; reuse reduction, not a symmetry-only proof |
| PC-002 / RP-003 | Re(s)>0, s≠1, N≥1; corrected finite Euler sum; FV-009-07 | Certified enclosure of ζ(s), with explicit vanishing pointwise error E_N=|s|N^(-Re(s))/Re(s) | No global separation from zero; reusable enclosure and limit |
| PC-003 / RP-004 | Finite zeta and Möbius sums; Study 005, FV-005-02 | Exact finite convolution and cancellation below the shared cutoff | Truncation boundary remains; candidate for independent arithmetic control |
| PC-004 / RP-004 | Approximate inverse and rigorous error; Studies 004 and 010 A–B, FV-010-01/02 | Strict residual gives nonvanishing; positive scaling succeeds iff positive real direction | Existence of a universal successful multiplier is open; separate phase and magnitude |
| PC-005 / RP-005 | Nonnegative decreasing damping and shift into Re(s)>1; Study 010 C–D, FV-010-04/09 | Conditional positive prefix implication; explicit counterexample to universal shifted-ratio coverage | Local test retained; cannot assume original critical-strip inverse convergence |
| PC-006 / RP-006 | Fixed complex center a, error e≥0 and unrestricted multiplier; FV-011-01 | Optimal norm-triangle certificate; strict feasibility iff e<|a| | No change of multiplier alone can rescue a disk containing zero; benchmark for independent information |
| PC-007 / RP-007 | Finite multiplicative weights and dilation p≥2; FV-011-02 | Exact sieved sum and explicit error; nonzero finite factor | No infinite Euler product in strip; no superiority established by identity alone |
| PC-008 / RP-008 | Coarse/fine Euler approximations and finite increment budget; FV-011-04 | Translated-disk correlated certificates dominated at equal maximum index | Scoped obstruction; does not reject new derivative information or imply runtime dominance |
| PC-009 / RP-009 | Midpoint kernel for p=2, local second derivative control; FV-011-08 | Exact local cancellation and second-order cell bound | Global enclosure and coverage must be assessed separately; usable with PC-007 |
| PC-010 / RP-009 | Global odd-sieve second-order estimate; FV-011-09 FORMAL-VERIFIED | Explicit global error and strict certificate | Smaller radius alone not proof of superiority or RH |

## Maintenance
For each additional capability: ID; precise Lean declaration(s) or study; verification status; inputs/domain/hypotheses; output; proof mechanism; exact evidence; information lost or limitations; potential interfaces and compatibility conditions. Keep candidate abilities visibly distinct from accepted ones. Link any new synthesis to the relevant missing-tool and path IDs. Do not conflate capability with scientific novelty.

PC-010 acceptance: Exact commit 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b; [run 46207775193](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207775193), job 141174320180. Raw log inspected: Lean 4.19.0, strict build and final explicit audit passed; 258 reports, 129 distinct expected names, no missing, unexpected or disallowed reports. All eight statements and named project/source dependencies reviewed. No nonvanishing assumption in the error theorem. Node.js checkout deprecation is infrastructure-only. Full proof-term extraction outstanding. Charter v0.4 commit acd8ee98bd322f268083f0b5c6f2bbbddd26041c also has a successful run 46208277975 (status checked, not used in place of the exact mathematical audit).

## PC-011 — ordinary endpoint second-order enclosure (candidate, 2026-11-29)
Source RP-010, PS-005, FV-011-10 PAPER-PROVED. Input sigma>0,s!=1,N>=1; output |zeta-T_N|<=J_N and strict certificate. T_N=A_N-f(N)/2, J_N=|s||s+1|N^(-sigma-1)/[8(sigma+1)]. Interface: reuses PC-009 integration by parts, PC-010 second derivative and PC-002 limit. Does not supply unconditional magnitude separation. Declarations trapezoid_kernel_identity through endpoint_second_order_certificate. Pending gate.

## PC-012 — exact center and radius interface (candidate, 2026-11-29)
Source RP-009/010, PS-005, FV-011-10 PAPER-PROVED. For N,s, B_(2,N)=T_(2N)-wT_N, G_N=2J_(2N). Outputs exact relationship for comparative tests, not certificate dominance. Declarations odd_sieve_endpoint_identity and odd_sieve_endpoint_budget_ratio. Pending gate.
