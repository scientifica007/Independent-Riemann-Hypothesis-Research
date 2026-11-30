# Study 012 — Hyperbolic Möbius convolution and dyadic pole cancellation
Date: 2026-11-30. RP-014. FV-012-01. PAPER-PROVED, analytic linkage pending. Independent of the pending FV-011-30 correction; imports only the previously accepted EulerIdentification module and its dependencies. No novelty claim or excluded literature consulted.

## Question and motivation
D-030 prioritizes structural nonvanishing, not more approximation radius refinements. Study 005 used rectangular convolution; here change the domain to a*d≤X. The exact divisor cancellation survives at every scale. Search for arithmetic correlation between different scales, particularly at high heights, without assuming RH.

## 012A — exact triangular identity and dyadic boundary
For integers X,M≥1 put Z_n(s)=Σ_{a≤n} a^(-s), M_M(s)=Σ_{d≤M} μ(d)d^(-s),
T(X,M;s)=Σ_{d≤M} μ(d)d^(-s) Z_floor(X/d)(s).
Regroup by n=ad. Then T(X,M;s)=Σ_{n≤X} c_{X,M}(n)n^(-s), using accepted cutCoefficient. For M=X all divisors occur and the Möbius identity gives T(X,X;s)=1, for every complex s. For M≤X≤2M, omitted rows d>M have floor(X/d)=1. Therefore T(X,M;s)=1−(M_X(s)−M_M(s)). In particular at X=2M:
T(M,M;s)=1, T(2M,M;s)=1−Δ_M(s), Δ_M=M_{2M}−M_M.
This exact arithmetic identity is independent of analytic continuation. The general intermediate X identity is paper-only; dyadic specialization submitted in Lean.

## 012B — common pole elimination
For real y≥1 define A_y(s)=Z_floor(y)(s)+y^(1−s)/(s−1) and ε_s(y)=A_y(s)−ζ(s), for σ=Re s>0 and s≠1. This is a paper definition; real-cutoff linkage not yet formalized. For m=floor(y)≥1, the accepted Euler bound and the integral of x^(-s) between m and y give |ε_s(y)|≤(|s|/σ+1)m^(-σ), because y−m<1. For X≥M, define
C_X=X^(1−s)/(s−1) Σ_{d≤M} μ(d)/d,
E_X=Σ_{d≤M} μ(d)d^(-s) ε_s(X/d).
By positive-real power laws T(X,M;s)=ζ(s) M_M(s)−C_X+E_X.
Choose λ=2^(1−s). Since C_{2M}=λ C_M, eliminate the pole correction exactly:
(λ−1) ζ(s) M_M(s)=λ−1+Δ_M(s)−(λ E_M−E_{2M}).
No premise ζ(s)≠0. In the right critical half-strip λ≠1 because |λ|=2^(1−σ)>1. If ζ(s)=0 then the correlated residual must satisfy λ E_M−E_{2M}=λ−1+Δ_M. Consequently a strict bound on |λ E_M−E_{2M}| smaller than |λ−1+Δ_M| is sufficient. It is NOT a proof that such a bound holds. Crucial issue: after regrouping, the unknown residual is an exact restatement of the product, so a bound must come from independent arithmetic/analytic information, not from rearranging this identity or assuming nonvanishing. Generic elimination, zero obstruction and correlated criterion submitted; actual real-cutoff identification remains paper-only.

## 012C — early obstruction to independent absolute radii
For a natural M, consider the simpler aggregate of integer-cutoff Euler radii
B_M(s)=Σ_{d≤M} |μ(d)| d^(-σ) E_floor(M/d)(s),
E_n(s)=|s| n^(-σ)/σ.
Since d floor(M/d)≤M, every squarefree d contributes at least |s| M^(-σ)/σ. There are at least M/4 squarefree d≤M: every non-squarefree d is divisible by some k² with k≥2; their count is at most Σ_{k≥2} floor(M/k²) ≤ M(1/4+∫_2^∞ u^(-2)du)=3M/4. Hence B_M(s)≥ |s| M^(1−σ)/(4σ). For fixed 0<σ<1, this lower bound diverges as M→∞; at high t the bound also grows linearly in |s|. The real-cutoff bound above is no smaller. Thus simply summing positive independent row radii cannot yield a residual budget tending to zero. This is a limitation of the stated absolute-budget mechanism, not a lower bound on the actual correlated residual and not an impossibility theorem for the dyadic criterion. The density argument and quantitative bound are PAPER-PROVED, Lean linkage pending, not accepted dependencies.

## 012D — executed exploratory checks
At s=.75+1000i, Python double precision tested both exact triangular identities. For M=10,100,1000,10000, squarefree counts 7,61,608,6083; B_M respectively 1862.6370092,3052.9545225,5389.7364407,9595.7922668; theoretical lower bounds 592.7599701,1054.0928499,1874.4716112,3333.3342708. Absolute numerical identity errors were less than 4e-13 in all eight comparisons. These are exploratory checks, not interval proofs; the exact identities are proved independently on paper. Reproduction script scripts/test-hyperbolic-convolution.py.

## Decision and discriminating next test
RP-014 EXPLORING: do not extend the row-absolute-budget mechanism as the main path. Investigate λ ε_s(M/d)−ε_s(2M/d) as a single kernel and apply summation by parts to the Möbius-weighted correlated sum. Seek a nontrivial bound for complete height ranges using explicit arithmetic inputs weaker than RH; if a proposed input merely implies or restates RH, label the gap. First compare with scalar absolute bounds and identify near-resonance obstruction. Independently bound Δ_M or control its direction jointly with the residual; a large residual budget alone is not a proof of failure of all certificates. No claim of high-height coverage yet.
Formal submission: hyperbolic_product_grouped, hyperbolic_product_rows, hyperbolic_full_identity, hyperbolic_full_rows, hyperbolic_dyadic_boundary, dyadic_pole_elimination, dyadic_zero_obstruction, dyadic_correlated_certificate. All eight new declarations depend only on already accepted modules, not OscillatoryFourth. Combined main gate includes ten pending FV-011-30 corrected statements plus these eight: 227 names expected, 209 accepted as of submission. Do not accept or use pending declarations as verified until exact gates and audit. RH OPEN.


## FV-012-01 failure / FV-012-02 corrective submission (2026-11-30)
Failed commit 229a53cfca3247be5fce701b9c3b83f7157c63bf; strict run 46362383629 job 141660222840, dependency run 46362383691 extract 141660223050 failed in pinned Lean build, validate 141661990133 skipped. Both raw logs inspected: HyperbolicConvolution.lean lines 77/79 rcases failed on product membership not decomposed by simp, line 82 generic sum_product rewrite did not match, lines 146/152/167 reserved token lambda (λ), causing three missing declarations at 183–185. Grouped and full identity reports only allowed axioms; row grouping and two dependents had error-recovery sorryAx. FV-012-02 replaces fragile simp/rcases with explicit Finset.mem_filter, mem_product, mem_Icc, mem_singleton, and explicit Finset.sum_product arguments; alpha-renames λ to lam. Exact comparison of all eight theorem headers after normalizing binder name confirms unchanged statements. Definitions, imports, allowlist, strict workflow and pins unchanged. No new mathematical result submitted. 219 accepted; 8 PAPER-PROVED pending 227-name gate. No use of pending statements as verified dependencies. RH OPEN.


## FV-012-02 failure / FV-012-03 corrective submission (2026-11-30)
Exact failed commit cc560f83d7c63fd3782568dd0856f6f5423cba3c; strict run 46363489138 job 141663705021 and dependency run 46363489145 extract 141663704986 failed in Lean build; validation 141665617114 skipped. Both raw logs inspected. Sole primary error site HyperbolicConvolution.lean:98:10, Finset.sum_product rewrite pattern uses scoped SProd notation ×ˢ whereas the goal uses explicit Finset.product. Previous membership and reserved binder repairs succeeded. Five of eight reports have only permitted axioms; row grouping and its two dependent declarations have error-recovery sorryAx. At pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, Mathlib/Data/Finset/Prod.lean explicitly proves product_eq_sprod : Finset.product s t = s ×ˢ t := rfl. Insert this normalization before sum_product. All eight theorem headers checked unchanged; no changes to definitions, pins, imports, workflows, or allowed axioms. 219 accepted, eight pending, 227-name gate. No new dependent mathematical work; local Lean rebuild deferred. Owner FV-011-30 archive https://drive.google.com/drive/folders/1WKt9Rmkkgg3Oahn-K9TByemeaCzpA3en verified listing: graph 15350997295 ZIP 11,507,239 bytes, validation 15350658896 ZIP 8,466 bytes. Both names and sizes match original metadata; Drive-copy hashes not independently checked. RH OPEN.
