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

Part B accepted: Exact commit 832c635b8f956e05784556e38fa3c1714ea5f864; [run 46202420881](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46202420881), job 141157396570. Strict build and explicit audit passed. Raw log parsed against expected names: 216 reports, 108 unique expected names, no missing, unexpected or disallowed reports. Eight new statements and named source references reviewed against Part B. No RH or critical-strip Euler-product convergence premise. Node.js checkout deprecation notice is infrastructure-only. Full proof-term dependency extraction not performed.

## Study 011 Part C — why correlation alone is insufficient
The earlier cell-budget theorem bounds the deterministic difference of the two approximants. Rewrite the two true errors using this shared difference; it yields a smaller sieve radius. However, the new disk is precisely bounded by translating the scaled old disk with a triangle-inequality allowance for the displacement. If the original disk could contain zero, the translated estimate cannot exclude it. This explains the dominance theorem. Next obtain new information directly from the fine/coarse quadrature kernel, rather than repeat disk algebra. FV-011-03 pending.

## Part C — FV-011-04 technical correction under charter v0.3
The mathematical inequality N<=p*N for p>0 is immediate from 1<=p, but the restricted simp call did not normalize Nat.succ 0 * N. State 1<=p explicitly and use Nat.one_mul followed by Nat.mul_le_mul_right. This repairs the implementation, not the mathematical result. F-011 and RP-008 await the full gate; no dependent Part D result submitted.

Part C acceptance: Exact commit 7e17747881879bf555dca8b5bdbe6c3dda5dda4c; [run 46204725794](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204725794), job 141164649840. Raw log inspected: Lean 4.19.0, strict build and final explicit axiom audit passed; 232 reports, 116 distinct expected declarations, no missing, unexpected or disallowed reports. All eight statements and named source dependencies reviewed; proof-only Nat correction preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction remains outstanding.
The accepted dominance result motivates an independent midpoint/block error estimate, not further disk translation.

## Study 011 Part D — cancellation before absolute value
For p=2 delete the even endpoint of each block and keep its odd midpoint. The correction equals half the integral subtraction. Apply integration by parts twice on each half; equal and opposite first derivative terms cancel, leaving a quadratic kernel times the second derivative. Unlike Part C this introduces actual derivative information. The local bound is submitted first; global tail and comparison are open. FV-011-05 pending.

Part D technical correction: FV-011-06 specifies μ := volume at all 8 local intervalIntegrable_of_Icc calls (parameter inspected in pinned Mathlib MeasureTheory/Integral/IntervalIntegral/Basic.lean), explicitly rewrites the real endpoints of the two-unit integral, completes the cast equality by normalization/reflexivity, and uses a goal-safe final algebraic tactic sequence. All five statements and hypotheses, pins, 121-name gate and warning policy unchanged. No new mathematical results asserted.
The integral is with respect to ordinary Lebesgue measure, already implicit in the statement. Explicit measure arguments only resolve Lean's metavariables. The cast corrections align integer and real block endpoints; they do not alter the midpoint mechanism.

Part D verification follow-up: FV-011-07: use sequential convert/ring instead of unnecessary sequence focus; give hJ its exact IntervalIntegrable type with explicit constant 1/2 and volume; remove the unreachable trailing rfl in the cast proof. All theorem statements, hypotheses, dependencies, pins, strict warning policy and 121-name gate unchanged. No dependent global tail work submitted.
The constant 1/2 is explicit in the intended norm estimate; this repair makes the integrability argument match that estimate rather than asking Lean to guess the constant.

Part D verification follow-up: FV-011-08 replaces the four flagged <;> tactic sequences with ordinary sequential tactics. The log explicitly identifies each sequence as unnecessary. No theorem statement, hypothesis, import, dependency pin, audit name, axiom allowlist or linter setting changes. No dependent tail proof submitted.
The latest failure concerns redundant tactic focus, not the analytic identity or bound. Clean individual reports do not replace the full acceptance gate.

Part D acceptance: Exact commit 351f67428e6fb647383fbd5ee3e1e641b1fd1e41; [run 46207049371](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207049371), job 141172042744. Raw log inspected: Lean 4.19.0, strict build and explicit audit passed; 242 reports, 121 distinct expected names, no missing, unexpected or disallowed reports. All five statements and named source dependencies reviewed. Proof-only corrections preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction outstanding.
Local kernel and norm bound now available as verified dependencies.

## Study 011 Part E — telescoping the second-order budget
The local bound integrates the second derivative rather than the first. Its integral is a difference of endpoint powers with exponent -sigma-1. Summing block increments cancels intermediate powers and leaves a finite tail bounded by the starting budget. The already verified first-order convergence identifies the target; passing to the limit transports the sharper bound without assuming nonvanishing. FV-011-09 pending. Next test actual comparative strength, not just rate.

Part E acceptance: Exact commit 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b; [run 46207775193](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207775193), job 141174320180. Raw log inspected: Lean 4.19.0, strict build and final explicit audit passed; 258 reports, 129 distinct expected names, no missing, unexpected or disallowed reports. All eight statements and named project/source dependencies reviewed. No nonvanishing assumption in the error theorem. Node.js checkout deprecation is infrastructure-only. Full proof-term extraction outstanding. Charter v0.4 commit acd8ee98bd322f268083f0b5c6f2bbbddd26041c also has a successful run 46208277975 (status checked, not used in place of the exact mathematical audit).

## Study 011 Part F — transfer, not repetition
Rather than assume the arithmetic sieve caused the improvement, remove half the endpoint from the ordinary approximation. The new unit rule is the trapezoid rule; two integration-by-parts identities expose its smaller quadratic weight. The same tail mechanism now applies without sieving. Complete multiplicativity then cancels the endpoint corrections in the sieve center exactly. The resulting comparison tests the actual additional information supplied by the sieve; do not confuse radius with coverage. FV-011-10 pending.

Part F acceptance: FV-011-13 FORMAL-VERIFIED under the charter v0.4 mathematical acceptance gate: exact commit 9b8d6be1aa32e81ba325c9597d8129a50ee77744, [run 46236424934](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46236424934), job 141263353089. Run metadata and raw logs independently inspected: successful strict build; 280 reports, exactly 140 distinct expected names, two reports per name, no missing/unexpected names or disallowed axioms; strengthened explicit gate printed 140 expected names with no duplicates, missing or unexpected reports. All eleven statements and named source dependencies reviewed in EndpointCorrection.lean: unchanged hypotheses and conclusions, no RH or nonvanishing premise in the global error bound; certificate is conditional, exact algebraic comparison does not establish coverage dominance. Lean 4.19.0 and Mathlib pin retained. Separate complete dependency extraction remains unresolved (_obj reference in audit tool); no independent local build claimed.
The stronger ordinary baseline and exact center/budget interface are available under the mathematical gate. No new comparative test submitted in this audit phase.

Part G (PAPER-PROVED): combine exact center identity with endpoint finite increment and exact budget dilation. Sieve advantage requires failure of the realized-increment comparison; in particular it requires Re(2^(-s))<1/2. This is a necessary condition for sieve-only success, not a sufficient one. Scalar countermodel clarifies why more information is needed. Gate pending.

Part G FORMAL-VERIFIED, 145 accepted, exact run 46280498757; dependency run 46280498768 passed. Part H candidate: preserve signed inner product in squared sieve center norm. Derive dominance under signed budget; compare with triangle under endpoint failure. The next genuinely different information source is signed projection of the analytic tail kernel, not this finite-center rearrangement. RH OPEN.

Part H FORMAL-VERIFIED, 150 accepted. Part I candidate: retain constant component of second-derivative kernel before taking norms; its integral encodes actual complex phase and telescopes. New nested enclosure with same decay order. Exploratory scan shows potential fixed-cutoff additional successes, not a universal separation. RH OPEN.

FV-011-19 discovery: the constant 1/16 minimized pointwise absolute residual; asking instead for exact mean cancellation produced 1/12, a cubic primitive with zero boundary values and a third-derivative tail. See Part J. This is classical quadrature structure, not a novel RH proof.

FV-011-21 discovery: P(1-y)=-P(y) suggested another primitive. Q=-y²(1-y)²/24 vanishes at endpoints, yields fourth derivative residual and sharp sup bound 1/384. No new endpoint correction needed; hybrid radius safely keeps old certificate. See Part K.

FV-011-22 discovery: after the fourth-order radius, reverse the question: upper-bound the center and lower-bound both radii. Normalization by N^(-σ) exposes t/N as the parameter. Crude but rigorous threshold t≥16N/(1−σ) is enough for failure. Avoid equating failure with a zero; see Part L.

FV-011-23: isolate three analytic normalization steps, then apply accepted scalar lemma and positive-scale cancellation; add fixed-strip corollary. No hidden nonvanishing premise. Part M.

FV-011-25: shift question from shrinking the infinite tail to preserving cancellation inside finite blocks. Local logarithm linearization gives model w=exp(-s/m); the log error and exponential Lipschitz bound give explicit E. Retain complex G in the center, add E to existing H. Study 011 N; actual zeta-specific interface still requires formal linkage.

FV-011-26: replace abstract quadratic premise with actual positive-real logarithm and negative exponential inequalities, exact product/power identities and accepted finite aggregation. Study 011 O.

FV-011-28: move from one block to contiguous list, exact finite prefix, preserve endpoint corrections. Sum the residual budgets, prove exact-center dominance, and distinguish compression from separation. Derive a paper asymptotic and test adaptive blocks numerically. Part P.

FV-011-29: retain fourth derivative, exploit exact telescoping integral of constant kernel component. Recenter with c f''' then return to original center with smaller radius. Distinguish from finite compression (which cannot strengthen same-cutoff full-center certificate). Part Q.

D-030 reorientation: retain all accepted approximations and partition tools, shift from error-only improvement to independent arithmetic structure of exact cancellation. Complete FV-011-30 syntax repair separately; start Study 012 from accepted finite convolution without dependency on FV-011-29.

Study 012: alter truncation geometry, not approximation order. Exact hyperbola sum and dyadic boundary expose arithmetic increment Δ_M; subtract scales to remove shared pole. A positive gap requires a genuinely independent bound on the correlated residual, not another restatement of ζM. Paper lower bound blocks naive shrinking absolute row budget. Formal core pending.

FV-012-04: accepted hyperbolic identities + real positive quotient power identity → actual dyadic equation. On paper, use fractional-part partial summation and dilation to produce parity kernel; remove exact constant mean. A global bound still missing; full-period averaging does not imply local cancellation. Study 012E.

Study 012F: test proposed uniform centered bound rather than blindly pursuing it. Two congruences (multiples of nonlarge moduli and −1 modulo large prime product) give exact spread, leading to unconditional obstruction via PNT. Preserve arithmetic core, shift to weighted/local kernel control.

Study 012G: after global obstruction acceptance, derive exact local floor-row decomposition, Mertens increment identity, anchor at M and integrate primitive on finite interval. Tail bound explains why first-window control alone is insufficient. Exact discrete tests; formal finite core pending.

Study 012H: test strength of local bound using two scale recursions; derive explicit geometric-budget constants and converse triangle bound. This turns candidate into an equivalent Mertens-growth formulation, not an independent estimate. Formal recursive core pending; analytic corollary paper-only.


012I: test signed integrals by overlapping anchors, then exploit joint Delta/residual algebra before any triangle bound: real eta contraction recovers bounded weighted Moebius sums and Abel transfer. No independent full residual estimate; suspend RP-014 and probe theta-kernel-specific structure next. FV-012-08 isolates contractive induction core, no analytic formalization yet.


Study 013A: change object from reciprocal/Moebius to completed xi Fourier kernel. Establish exact normalization and evenness, calculate slope variance against first term, exploit exponential-in-n^2 dominance to prove explicit curvature estimate. Test whether strength suffices: Gaussian mixture retains strong log-concavity but has nonreal zeros. Next investigate signed bilinear Fourier correlation specific to theta; no independent RH bridge yet.


013B: test stronger curvature profile, not just constant log-concavity. Reuse quantitative slack, shift Fourier frequencies to zero via cos(xu) and odd p(u)sin(xu), obtain independent real/imag channels from positivity and signed odd integral, solve determinant system; smallness in derivative norms preserves exact profile. Scoped countermodel to geometry-only proof, not RH. Next retain exact arithmetic/modular information in theta correlation rather than smoothing it away.


013C: retained actual theta arithmetic, tested fixed truncation rather than generic geometry. Modularity gives Phi'(0)=0; omitted slopes negative -> f_N'(0)>0 -> reflection cusp -> repeated half-line integrations by parts -> negative high-frequency gap. Shows why modular cancellation must precede truncation or grouping. Not a result about actual Xi gap. Next preserve cancellation explicitly.


013D: address 013C boundary defect via whole-line adjacent arithmetic pair cancellation before evenization. Derivative in scale parameter yields explicit weighted norm summability; shifts and reflection preserve smoothness; product factor gives zero equivalence in open strip. Gamma substitution identifies classical eta pairing, revealing no independent zero separation yet. Next target frequency-relative signed arithmetic relation, not more absolute bounds.


013E: tested actual arithmetic pair directions after 013D. Exact phase difference formula plus pairs n~t gives growing absolute mass, while alternating phase telescoping yields uniform tail and diagonal/off-diagonal integration gives bounded signed mean square. Markov translates to quantitative obstruction to uniform cone; retain exact cancellation structure rather than absolute domination. No claim eta approaches zero.


013F: extend singleton cone obstruction to consecutive adaptive blocks. Rotate each block integral relative to its start; at n>=4tH, phase oscillation within the block <=1/2. The alternating unit intervals carry at least half of the tail's decreasing integral. Combine universal absolute block mass bound with actual eta mean square to get density-one obstruction for subcritical caps. No statement on larger/nonconsecutive/signed schemes. Next prioritize multiplicative arithmetic correlation.


013G: switch from additive consecutive-block cones to multiplicative inversion. Isolate pure powers of 2 in actual eta residual coefficients, use evaluation at the dyadic factor's interior auxiliary zero and Cauchy-Schwarz; construct extremizer using Taylor polynomials and finite odd prime products. Distinguish artificial eta dyadic barrier from true zeta problem; mean square is not pointwise separation. Next seek independent signed pointwise arithmetic information.


014A: research reset following owner-provided review. Start with a hypothetical zero, not a candidate sufficient condition. Classical real log-derivative represents nonnegative sum of zero contributions; Euler prime-power cosine polynomial independently constrains that sum. One zero forces 4/(a-beta) into budget; explicit gamma bound calibrates known near-1 zero-free region. Pair reflection strengthens target contribution; background grows logarithmically. Next localize detector and obtain independent arithmetic control, benchmark against published results. No new analytic formal verification or novelty claim.


014B: apply reflected pair symmetry to a two-anchor rational subtraction in Stechkin's classical family. Pairwise sign allows exact positive local budget and removes leading far tail; arithmetic series provides an independent evaluator. Recover a wider internal near-1 region by a fixed 1/3 subtraction. Quantify the local background remaining after far-tail removal; this is the next analytic issue, not a new general impossibility. Compare with pre-cutoff Ford/MTY contour approach.


014C: replace 014B vertical localization with finite disk Jensen, cutting out the critical line geometrically. One hypothetical zero contributes positive log(r/r0), while finite integer sums plus EM error bound boundary mean from above and center from below. Executed interval computation verifies the comparison at bounded height 14 without zero data. This calibrates real exclusion only, not novelty or asymptotic improvement. Need independent height-uniform local estimate next.


014D: remove circle integration by using a local inverse Taylor polynomial; a hypothetical zero forces residual 1, while a high-order zero at the measurement center forces a maximum-modulus decay factor. Exact arithmetic moments determine the required lower norm if a zero exists. Actual bounded calibration via finite EM Taylor convolution and outward residual enclosures; new target is uniform growing-order signed cancellation, not a finite zero survey.

014E: compare inverse moments with classical log derivatives via G'=HG. Use hypothetical zeros for lower slope and the converse zero-free disk for upper slope using Borel–Caratheodory then Cauchy. The resulting exact asymptotic slope recovers the zero boundary, rather than supplying a separate mechanism. No new exclusion.

014F: change coordinates to real critical ordinates; symmetrize the test to preserve real pair signal. Identity theorem blocks continuum annihilation. Jensen centered at target bounds the number of suppressed actual simple critical zeros using Fourier L1 norm and bandwidth, giving a cumulative high-height tradeoff. Finite interpolation is possible but requires the ordinates and may cost superpolynomial norm. No zero exclusion.

014G: signed prime-gap test has positive horizontal response while explicit formula/digamma transform yields rapid total cancellation. Other zeros may compensate; negative-part mean and periodic models distinguish total and background cancellation.

014H: move from signed linear test to Weil quadratic test. Pair decomposes into even positive and odd negative directions, but actual archimedean mass grows log t; prime and pole budgets are smaller for the stated localized growing bands. Positivity then cannot act as a negative witness of the hypothetical pair.


014I-J: recognize modulation removes abstract prime spectral dependence; solve reflected pair extremal problem via parity. Replace full-band extremizer with two narrow separated packets, keeping real-axis envelope and derivative cost fixed while increasing imaginary response. Autocorrelation isolates prime frequencies near separation. Classical counting and explicit formula then give a signed alternative; elementary Dirichlet polynomial mean-square controls only ordinary-height exceptions. Weakly displaced and distant pairs can be bounded, leaving nearby off-line clusters or exceptional arithmetic. No zero exclusion.


014K: select local horizontal maxima via independent density and strict ascent; average normalized packet identities to remove vertical phase at distances large relative to 1/D while near-centered pairs have negative sign. Use elementary prime polynomial high moments and separated sampling rather than ordinary-height measure; choose disjoint shrinking annuli for joint constraints. Remaining exceptions/clusters not ruled out. 014D first analytic bridge submitted using actual zeta and max modulus; factor construction and numerical verification open.


014L: replace attempt to exclude joint phases by testing model feasibility. Fourier basis cross-Parseval realizes all low-band forms on displaced and real lattices identically; truncate at T^1/5 using uniform derivative-based tail estimate. At reciprocal spacing, sin samples on displaced line become imaginary hyperbolic values and reveal the pair-grid signal. This diagnoses missing arithmetic information rather than proving RH. 014D analytic factor construction from vanishing order submitted.


014M: use complex polarized explicit formula and disjoint packets to isolate a single nonzero prime coefficient rather than signed cosine with exceptional heights. Compare with exact cross-Parseval lattice identity; control tails and segment derivative to quantify minimum deformation. This is actual arithmetic information but not yet an off-line-specific constraint. 014D: extract order from zero coefficients and assemble analytic residual from approximant, multiplier, Taylor correction and approximation error.


014N: after 014M breaks the perfect grid, allow arithmetic modulation of density using inverse cosh. Contour shifting matches every retained prime frequency, then centroid discretization turns unit masses into a local paired model. Error and positivity thresholds both locate the c<4 range. This is a stronger insufficiency result, not a RH proof. FV-014-12 concretizes EM/polynomial parts of integrated disk certificate.


014O: replace separate assumptions on residual Taylor cancellation by explicit Cauchy product and finite truncation. Reuse N=1 corrected approximation error to recover the 014D outer modulus bound. This closes meaningful analytic obligations if formal candidates pass, without claiming a new zero-free region.


014P: isolate the geometric series of the reciprocal pole factor and finite affine products for Bernoulli polynomial, combine them with accepted Dirichlet exponential series and convolution. The complete series is explicitly specified, not selected by existence. D-069 retains remainder and concrete numeric obligations.


014Q: factor the sixth-order endpoint kernel in y=u(1-u), bound by 1/30240, use previous integration by parts and telescoping machinery, then identify actual emThree with endpoint derivative approximation. D-072. Formal pending.
