# Proof narrative — IRHR
A living pedagogical and methodological account. Initial reconstruction: 2026-11-28. **No RH proof has been obtained by this project.** This is not a finished paper or a mechanically verified narrative. Formal acceptance is tracked in [register.md](register.md).

## The problem and the first distinction
The desired conclusion concerns all nontrivial zeros of zeta, not merely a sampled set of points. Study 001 exhibits a polynomial with reflection symmetry and off-line zeros: symmetry alone does not force zeros onto the critical line. Studies 002 and 003 exploit the actual zeta functional equation and known analytic facts to establish the exact right-half-strip nonvanishing target. This clarifies what must be proved without asserting it.

## A sufficient mechanism
For complex z and m, if |1-zm|<1 then z cannot vanish. A geometric interpretation is an open disk centered at 1 excluding the origin. This elementary mechanism supplies a quantitative research objective: construct an approximate inverse without presupposing nonvanishing. Study 004 also demonstrates that approximation error is amplified by the inverse norm. Explain the distinction between a certificate and the existence of a certificate at every point.

## Arithmetic cancellation
In the absolute-convergence half-plane, the classical Möbius inverse motivates a finite substitute. Study 005 keeps all manipulations finite. Grouping pairs (a,b) with ab=n gives coefficients C_{N,M}(n), which cancel for 1<n≤min(N,M). The remainder B_{N,M}(s) occupies the truncation boundary. For N=M=2 the product equals 1-4^{-s}; perfect finite cancellation is not automatic.

## An analytic difficulty and its repair
The ordinary zeta series cannot serve unchanged in the critical strip. Introduce A_N(s)=Σ_{n=1}^N n^{-s}+N^{1-s}/(s-1). Study 006 provides a classical paper estimate and a formally accepted conditional certificate. Study 007 proves the one-cell quadrature bound by controlling the integral of the derivative; Study 008 telescopes the error differences and proves existence of a pointwise limit L(s) with a quantified error. It is essential not to equate L and zeta prematurely.

## Why analytic continuation is necessary
Study 009 Parts A/B establish local uniform convergence and holomorphicity of L on the punctured right half-plane. Part C seeks agreement with the classical Dirichlet series on Re(s)>1. At the initial documentation snapshot its latest CI run failed, and the precise failure is left to the active formalization conversation. The connected-domain identity and full formal Euler estimate remain open. The classical paper argument is recorded, but a formal bridge cannot be replaced by an assumption.

## The unresolved mathematical question
Even after identifying L(s)=ζ(s), the route needs a rigorous proof that for every s with 1/2<Re(s)<1 there are positive N,M for which
```
|B_{N,M}(s) + (N^{1-s}/(s-1)) M_M(s)| + E_N(s)|M_M(s)| < 1.
```
This is a sufficient condition, not an established property. There is no evidence here that the simple truncated inverse achieves it throughout the domain. A serious next phase should test the route's limitations, seek genuinely new estimates or counterexamples, and compare alternatives without circularity. A finite numerical grid cannot certify the entire unbounded strip.

## Reading and synthesis protocol
For each major step give an accessible intuition, a precise statement with quantified hypotheses, a conventional argument, a link to its Lean declaration and exact acceptance evidence, and an explicit account of what it does not prove. Cross-link decisions and failures where they illuminate the route. Keep a readable main narrative and place technical details in studies. Mark any simplification that changes assumptions or omits a proof. If a final proof emerges, reorganize by logical dependency (not merely chronology) while preserving the historical account separately. If not, synthesize verified partial results, unresolved questions and lessons learned.

Prospective outputs: conventional paper; formal proof; history of discovery; pedagogical exposition. None is represented as completed by this document.

## Part C clarification — why identify the limit first where the series converges?
Update 2026-11-28, under charter v0.2. The corrected sums define L without invoking the value of zeta in the critical strip. On Re(s)>1 the ordinary series already identifies zeta, and the correction vanishes there. Equality of limits on this open half-plane provides the anchor for the eventual identity theorem; trying to use the ordinary series throughout D would be invalid (F-004), and merely sharing holomorphicity would not force equality.

The small formal bridge is reindexing: for any w with w(0)=0, the sum over 1,...,N equals the sum over 0,...,N. The successor proof appends exactly w(N+1) to both sides. The other bridge is n^(-s)=1/n^s in the totalized complex-power convention. Both are mathematical bookkeeping, not new estimates of zeta. FV-009-04 failed at the formal expression of these bridges; the correction explicitly chooses the successor index and exposes the summand lambda. See [Study 009](../studies/009-euler-limit-identification.md) and [register](register.md). The proof on paper is unchanged, the new batch is pending, and equality on D is not yet accepted.

## Part D — how a local equality can determine values throughout a region (2026-11-28)
Part C accepted at f0c53a6873456da87c67ed80ddcdecde940e30fd, [run 46194560378](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46194560378); the equality L=ζ is verified on Re(s)>1. We no longer need the ordinary Dirichlet series in the critical strip. Analytic continuation says that two holomorphic functions that agree on an open portion of a connected domain agree everywhere in that domain. Openness alone would be insufficient: a disconnected region could have an unrelated function on another component.

The missing point 1 is an obstacle to straight-line convexity, not to connectedness. Divide D into four regions: to the right of 1, above the real axis (with positive real part), below it, and the vertical band between real parts 0 and 1. Each is convex. The upper and lower regions overlap the right region, and the left band overlaps the upper region. Thus their successive unions remain connected. This is the reason for the explicit geometric cover in D-008.

The two functions are holomorphic on D. Agreement in a neighborhood of 2 allows application of the classical identity theorem. Substitution L=ζ in the earlier budget gives the full Euler estimate with all original hypotheses. These last four statements are submitted in [EulerIdentification.lean](../IRHR/EulerIdentification.lean), FV-009-06 pending; [Study 009](../studies/009-euler-limit-identification.md) supplies the traditional argument and pinned sources.

This removes a prospective analytic obstacle, if verified, but does not control the product with the truncated Möbius sum. The next mathematical problem is the strict weighted residual, not a further count of auxiliary lemmas.

## Part D technical clarification (FV-009-07)
The mathematical distinction is between a set belonging to a neighborhood filter and a proposition holding eventually in that filter. The open set Re(s)>1 supplies the latter at 2; equality is then a consequence of Part C. With the two analytic hypotheses and preconnectedness, the identity theorem produces equality on D. The previous run failed in the formal encoding of these steps, not in the convex-cover argument. The revised code names these intermediate facts explicitly. See [register](register.md) and [Study 009](../studies/009-euler-limit-identification.md). No new mathematical result is accepted yet.

## Study 009 complete; Study 010 — the inverse is now the obstacle
FV-009-07 accepted at c252af2831af8af8f2437565ff2f7ac4ffc13315, [run 46195589543](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195589543). The classical approximation estimate is available without an extra error assumption. But accurate approximation is not the same as nonvanishing. At a fixed point s and fixed multiplier m, the certificate score bounds the actual distance of ζ(s)m from 1 and converges to that distance. If the actual distance is less than 1, sufficiently large N eventually certifies it; if not, no N does. Thus we can remove N from the abstract existence question without pretending that the remaining Möbius cutoff M exists. The exact boundary identity translates the score back to the finite arithmetic formula. Study 010 Part A is pending verification; the strict residual criterion is only sufficient for RH. This explains the shift from analytic approximation to investigating the arithmetic inverse, rather than claiming a solution by counting lemmas.

## Study 010 Part B — separating direction from size
Part A accepted at f1a24167d6ef2bb58fecf1105ed55764d2b3d95b, [run 46196373236](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46196373236). Imagine w=ζ(s)m as a point in the complex plane. The certificate disk is centered at 1 with radius 1. A point w=3 misses it despite having the correct direction; scaling by a positive real factor brings it inside. A point whose real part is zero or negative cannot be moved inside by a positive real factor. Expanding the square of the distance proves this exactly: a positive scale works iff Re(w)>0. Thus we have broadened the certificate class without assuming an inverse. For Möbius partial sums the obstacle becomes whether some projection Re(ζ(s)M_M(s)) is positive at each point. This has not been established. Arbitrary complex scaling using the reciprocal would beg the question. See D-010, I-010 and [Study 010 Part B](../studies/010-certificate-attainability.md); FV-010-02 pending.

## Study 010 Part C — a weighted test of the sign obstruction
Part B accepted at ab0dc04d3fc58b07f46ebca23cea1ef0111ef70b, [run 46196936635](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46196936635). Suppose all original real projections are nonpositive. Decreasing nonnegative weights cannot make their weighted sum positive: partial summation expresses it as nonnegative multiples of those prefixes. The particular weights n^(-d) shift the Möbius series to s+d, where it is legitimate to use the reciprocal identity if Re(s+d)>1. If the real part of ζ(s)/ζ(s+d) is positive, a positive original prefix must exist. This mechanism uses the arithmetic series only where it is known to converge. It does not prove the required ratio sign across the critical strip, nor justify d→0 through an unproved convergence region. This is a conditional structural test, not a solution. See D-011 and I-011; FV-010-03 pending.

## Part C technical clarification (FV-010-04)
The real damping factor can be pulled out of a complex real projection only after the complex product is correctly grouped. The identity is Re(z t)=t Re(z) for real t, regardless of z. The failed script expanded coordinates too early, so the regrouping rewrite no longer matched. The revised proof keeps the complex expression until regrouping, then applies the real-scalar identity. This is a technical incident, recorded in the register, not a new mathematical obstruction. Full Part C remains pending.

## Study 010 Part D — reject a proposed universal mechanism by an exact witness
Part C accepted at c03b7926343e75d3cd9d5856554183b6d4a8d43c, [run 46198166647](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46198166647). Instead of searching blindly for a proof of universal shifted-ratio positivity, test the real interval. Our own verified Euler bound at N=1 forces negative real part for ζ(x), 1/2<x<1. In the absolute-convergence region on the real axis, ζ(x+d) is positive real. The ratio cannot pass the sign test. This is already a mathematical obstruction to universal coverage. At x=2/3, the three-term Möbius sum is real negative: cube comparisons give lower bounds 3/5 and 2/5 for the two powers, making their sum exceed 1. Multiplying by ζ(x) gives a positive projection, despite failure of every permitted shifted ratio. Hence the shifted-ratio sufficient test is not necessary even for the actual directional criterion. Keep the valid lemma as a local test, reject its universal use. This is a paper proof with formal verification pending, not a zero of ζ or an RH proof. See D-012, I-012 and F-009.

## Part D technical clarification (FV-010-06)
A lower bound on all sufficiently late real partial sums yields a lower bound on their limit; in the pinned library this is ge_of_tendsto. For the witness x=2/3, the real fraction cast and the complex fraction are propositionally equal by Complex.ofReal_div; the rewrite pattern requires an explicit bridge. The corrected proof uses the real-cast form of the three weights, leaving the rational cube comparison intact. See the register. No new mathematical result accepted yet.

FV-010-07 makes that bridge a proved equality, rather than assuming definitional equality. No mathematical statement changed.

## Part D technical clarification (FV-010-08)
A type ascription to ℂ is not the same as explicitly applying the embedding from ℝ to ℂ during elaboration of overloaded arithmetic. The former propagated a complex expected type into a real-power expression in FV-010-06/07. The revised proof uses Complex.ofReal with its real argument fixed by the function signature, then the previously clean real_dirichlet_weight lemma. This is a technical correction, not new mathematics.

## FV-010-09 technical clarification
The real-power coercion correction succeeded in FV-010-08: all eight new reports are free of sorryAx. The sole remaining error is an unnecessary tactic sequence-focus operator, rejected by the strict lint policy. Remove it rather than disabling the policy. Full formal acceptance remains pending.

## Study 010 completed (FV-010-09)
Exact verified commit 9fff1f5b1c98103ae5a1abf566b0bd43e0ab5f7e; [run 46200177488](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46200177488), job 141150374788. Strict build and explicit warningAsError audit passed. Independent log parsing matched 95 expected names to 95 unique names (190 reports including build and explicit audit), with zero missing, unexpected or disallowed reports. All eight new statements reviewed against Study 010 Part D; direct named project references inspected, with no RH or critical-strip inverse convergence premise. Pinned Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b unchanged. Runner emitted an actions/checkout Node.js 20 deprecation notice, not a Lean warning. Complete proof-term dependency extraction is not claimed.
The mathematical argument remained unchanged through the technical repairs. The verified obstruction distinguishes the original positive-direction condition from a narrower shifted-ratio test. The next question is whether inverse construction itself adds a genuine mechanism beyond accurate zeta approximation.

## Study 011 Part A — foundational review
Optimize over all multipliers instead of restricting immediately to Möbius sums. The triangle inequality supplies a lower bound, attained by zero when the disk includes zero and by the reciprocal of the approximation when the disk excludes zero. This clarifies that changing a multiplier alone cannot beat the existing enclosure. The open question is how to derive a stronger independent estimate that covers the whole right half-strip. FV-011-01 pending.

Study 011 Part A accepted: Exact commit cece0818f68f6c88464e3445ecda74661113efa8; [run 46201393402](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46201393402), job 141154155832. Raw log inspected: strict build and explicit audit passed; 200 reports, 100 distinct expected declarations, no missing, unexpected or disallowed axiom reports. All five statements and named source dependencies reviewed. Nonvanishing is used only in the reverse direction of adaptive_euler_disk_iff, not as an unconditional premise for RH. The Node.js checkout deprecation notice is infrastructure-only. Complete proof-term dependency extraction remains outstanding.
No proof of global nonvanishing follows from pointwise completeness.

## Study 011 Part B — finite sieve as an arithmetic mechanism
Delete multiples of p by matching each pk in the larger sum with k in the smaller one. The correction must also be transformed; its new coefficient is the retained density. The two error budgets match exactly after scaling, but adding their absolute values loses correlation. The next mathematical task is to exploit that correlation rather than assume the sieve makes zeta nonzero. FV-011-02 pending.
