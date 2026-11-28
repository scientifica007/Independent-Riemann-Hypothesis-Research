# Decision log — IRHR
Adopted 2026-11-28. Initial entries below are retrospective reconstructions from the charter, study documents and verification register, not verbatim contemporaneous records.

Status vocabulary: ACTIVE, REVISED, ABANDONED, PROVISIONAL. Verification status is separate and is governed by [register.md](register.md). Do not rewrite historical rationale silently.

| ID | Decision | Rationale and alternatives | Evidence / reconsideration condition |
|---|---|---|---|
| D-001 | ACTIVE — independent, formal-first investigation | Use pre-cutoff classical mathematics and pinned Lean/Mathlib; avoid the claimed modern proof and derivatives. A paper-only approach would leave gaps harder to audit. | [Charter](charter.md); any new source requires provenance review. |
| D-002 | ACTIVE — reduce RH to nonvanishing in the right critical half-strip | Reflection alone is insufficient; exact equivalence is a useful target, not a solution. | [001](../studies/001-symmetry-obstruction.md), [003](../studies/003-exact-target.md); revisit if a better constructive target emerges. |
| D-003 | PROVISIONAL — explore approximate inverse certificates | A strict residual bound supplies a sufficient nonvanishing condition with an explicit error budget. Exact inversion would be circular if assumed in the target domain. | [004](../studies/004-nonvanishing-certificates.md); reconsider if bounds are unachievable or equivalent to unproved RH estimates. |
| D-004 | PROVISIONAL — use a truncated Möbius inverse | Finite convolution gives exact low-index cancellation and isolates the arithmetic boundary. Other mollifiers remain possible. | [005](../studies/005-finite-convolution.md); evaluate corrected residual before committing to this route. |
| D-005 | ACTIVE — Euler-corrected zeta approximation | Ordinary Dirichlet partial sums do not converge throughout the target strip. A correction plus a quantified remainder avoids an invalid use of absolute convergence. | [006](../studies/006-euler-approximation.md); stronger approximations may later be useful. |
| D-006 | ACTIVE — split analytic proof into auditable stages | Unit-cell estimates, telescoping budgets, convergence, holomorphicity and identification are distinct obligations. A pointwise limit alone does not identify zeta. | [007](../studies/007-euler-cell-error.md), [008](../studies/008-euler-convergence.md), [009](../studies/009-euler-limit-identification.md). |
| D-007 | ACTIVE — make understandability and discovery provenance explicit | Owner approved the three levels of understanding (logical, methodological, exploratory) and the five complementary records. Keep four prospective outputs separate. | [Charter v0.2](charter.md). Revisit documentation overhead if it obstructs substantive work, without weakening scientific integrity. |

## Future entry template
- ID, date, relevant study/batch, status, author/decision source.
- Question and decision; alternative(s) considered and why.
- Mathematical rationale, evidence, assumptions and unresolved risk.
- Consequences, dependencies, conditions to reconsider.
- Exact commit/run or document link; verification status; supersedes (if any).

Record only defensible reasons and evidence. Unknown historical motives remain unknown.

## D-008 — ACTIVE — use a convex cover for the punctured half-plane (2026-11-28, FV-009-06)
Question: how to justify connectedness for the identity theorem without assuming a domain is connected simply because it is open? Direct convexity fails because deleting 1 removes points from line segments. Considered using a general theorem about complements of a singleton in a real vector space of dimension greater than one, but the theorem inspected concerns the entire space, not its intersection with the right half-plane. Chose the explicit four-piece cover, whose intersections and union are directly checkable. This supplies a pedagogical geometric argument and avoids dimension/rank obligations. Evidence: Part D of [Study 009](../studies/009-euler-limit-identification.md), formal candidate pending. Reconsider implementation if CI reveals a simpler applicable pinned lemma; no change to the mathematical goal.

## D-009 — ACTIVE — isolate inverse feasibility before strengthening approximation (2026-11-28)
Study 009 accepted at c252af2831af8af8f2437565ff2f7ac4ffc13315, [run 46195589543](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195589543); D-008 implemented and accepted. Question: does increasing N at fixed M suffice? Rather than immediately sharpen E_N or assume convergence of the Möbius series, examine the exact limit of the entire certificate score. The existing inequality gives necessity; the vanishing budget and pointwise convergence give sufficiency with a strict margin. The resulting fixed-M equivalence directs attention to the actual inverse residual rather than indefinitely refining N. [Study 010](../studies/010-certificate-attainability.md), FV-010-01 pending. Revisit if inverse construction fails or a better certificate class is justified; improving E_N remains useful for finite cost, but cannot overcome a fixed exact residual ≥1.

## D-010 — PROVISIONAL — permit positive real scaling of the Möbius multiplier (2026-11-28)
Question: is the unscaled residual disk unnecessarily restrictive? Its algebraic description shows a magnitude restriction as well as positive real direction. A positive real scalar preserves direction and can reduce magnitude, whereas an unrestricted complex choice based on the reciprocal presupposes the desired nonvanishing. Adopt positive scaling as a supplementary certificate class, preserving the original theorem. Part B derives an exact directional criterion and generic example w=3. This is not evidence that all actual Möbius products have suitable direction. Reconsider if sign coverage fails or a constructive independent multiplier is found. [Study 010](../studies/010-certificate-attainability.md); FV-010-02 pending.

## D-011 — PROVISIONAL — test directional obstruction by positive decreasing damping (2026-11-28)
Question: how to test whether every P_M(s) is nonpositive without assuming convergence of the original Möbius series? Rather than assuming an inverse in the critical strip, use finite partial summation and shift the argument into the verified absolute-convergence half-plane. Nonpositive prefixes force nonpositive damped sums. A positive shifted ratio then suffices to find a positive prefix. This is an exploratory sufficient test, not a universal nonvanishing mechanism; the exact ratio already contains ζ(s). Do not continue it to d=0 as a convergent series without justification. Consider analytic continuation of sign-preserving transforms only with a rigorous theorem and pole/zero analysis, or abandon if no useful unconditional control results. [Study 010 Part C](../studies/010-certificate-attainability.md); FV-010-03 pending.
