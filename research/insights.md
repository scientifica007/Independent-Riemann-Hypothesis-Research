# Mathematical insights — IRHR
Initial retrospective selection, 2026-11-28. An insight is a useful organizing observation, not necessarily a novel result. Verification and novelty are independent questions.

| ID | Insight | Evidence and status | Limitation / use |
|---|---|---|---|
| I-001 | Reflection symmetry is a reduction tool, not a zero-location mechanism. | [001–003](../studies/003-exact-target.md); accepted exact equivalence and symmetry counterexample. | Seek an actual nonvanishing mechanism. |
| I-002 | Residual inside the open unit disk centered at 1 certifies nonzero product. | [004](../studies/004-nonvanishing-certificates.md); accepted norm lemmas. | Does not construct a successful inverse. |
| I-003 | Inverse norm amplifies approximation error. | [004](../studies/004-nonvanishing-certificates.md); sharp boundary identity verified. | Control residual and error together. |
| I-004 | Truncation preserves complete Möbius cancellation through min(N,M), and the remaining coefficients are supported no later than NM. | [005](../studies/005-finite-convolution.md); accepted finite identities. | No bound for the remaining weighted sum. |
| I-005 | The difference-of-powers cell bound telescopes exactly rather than accumulating an uncontrolled count of errors. | [007](../studies/007-euler-cell-error.md), [008](../studies/008-euler-convergence.md); accepted. | Controls approximation to the chosen limit. |
| I-006 | Uniform majorant on bounded subsets separated from Re(s)=0 supplies local uniform convergence and holomorphicity. | [009](../studies/009-euler-limit-identification.md), Parts A/B accepted. | Full identification with zeta still OPEN at snapshot. |
| I-007 | Boundary and Euler correction should be examined as a complex sum, not necessarily bounded separately. | [005](../studies/005-finite-convolution.md); research suggestion. | Cancellation strength is unknown; no uniform nonvanishing result. |

## Future entry template
ID/date/study; insight expressed precisely; motivating question; derivation/evidence; verification status; provenance (classical, independent derivation, heuristic, numerical, unknown); limitations and possible next use. Review novelty separately and never present a conjecture as a theorem.

## I-008 — identifying a limit through a known open anchor (2026-11-28)
Status: Part C formally verified at f0c53a6873456da87c67ed80ddcdecde940e30fd, [run 46194560378](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46194560378); extension by identity theorem pending FV-009-06. The correction need not vanish in the critical strip to identify the limit there. It vanishes in Re(s)>1, so equality in that open region is sufficient when both functions are holomorphic on the connected common domain. This is a classical analytic continuation mechanism, not an original claim. It separates identification from arithmetic nonvanishing.
