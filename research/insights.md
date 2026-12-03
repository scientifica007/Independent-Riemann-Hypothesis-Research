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

## I-009 — separate approximation from inverse quality (2026-11-28)
PAPER-PROVED; FV-010-01 pending. For fixed m, C_N=|1-A_N m|+E_N|m| bounds the true residual from above for N≥1 and tends to that residual. Thus some C_N<1 iff the true residual is <1. This shows why shrinking E_N alone cannot rescue an unsuitable fixed Möbius sum. The insight follows from accepted classical estimates, not a claim of novelty. No universal existence of M, and no convergence assertion for m varying with N. [Study 010](../studies/010-certificate-attainability.md).

## I-010 — direction versus magnitude (2026-11-28)
PAPER-PROVED; FV-010-02 pending. The disk |1-w|<1 corresponds to |w|²<2 Re(w), whereas its union under inverse positive rescalings is precisely Re(w)>0. Positive scaling removes magnitude obstruction but cannot alter the sign of the real projection. Generic witness w=3 distinguishes the two regions. The resulting directional Möbius target is sufficient for RH but not known equivalent or universally true. Elementary geometry, novelty unassessed. [Study 010](../studies/010-certificate-attainability.md).

## I-011 — a sign-preserving transform of the partial sums
PAPER-PROVED; FV-010-03 pending. Nonnegative decreasing weights preserve nonpositivity of every prefix (Abel summation). For Möbius projections the power weight n^(-d) corresponds to a real argument shift. Positivity of Re(ζ(s)/ζ(s+d)) when Re(s+d)>1 forces a positive unshifted prefix. This gives an analytic test of the directional obstruction without assuming unshifted inverse convergence. It is one-way and conditional; positivity of the ratio already implies nonvanishing. Classical tools, novelty unassessed. [Study 010](../studies/010-certificate-attainability.md).

## I-012 — a rigorous real-axis test of a proposed universal mechanism
FORMAL-VERIFIED, FV-010-09. The Euler bound at N=1 gives Re ζ(x)≤2-1/(1-x)<0 on (1/2,1), whereas ζ(x+d)≥1 is real when x+d>1. Thus all admissible shifted ratios have negative real part. At x=2/3, M=3, the Möbius sum is negative by rational cube comparisons, so the directional criterion succeeds. The shifted-ratio test is genuinely insufficient as a universal mechanism. The result follows from classical estimates; novelty unassessed. [Study 010 Part D](../studies/010-certificate-attainability.md).

I-012 acceptance: [FV-010-09](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46200177488), exact commit 9fff1f5b1c98103ae5a1abf566b0bd43e0ab5f7e. The real-axis obstruction and the explicit witness are formally accepted; novelty unassessed.

## I-013 — exact unrestricted inverse-score optimization
FORMAL-VERIFIED (bounds and explicit reciprocal witness), FV-011-01. For e>=0 the best possible score at a!=0 is min(1,e/|a|), with m=0 or m=1/a attaining the two regimes. At a=0 the minimum is 1. Hence strict feasibility is exactly exclusion of zero from the known error disk. This is a diagnostic consequence of elementary inequalities, not a novelty or RH claim.

I-013 acceptance: Exact commit cece0818f68f6c88464e3445ecda74661113efa8; [run 46201393402](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46201393402), job 141154155832. Raw log inspected: strict build and explicit audit passed; 200 reports, 100 distinct expected declarations, no missing, unexpected or disallowed axiom reports. All five statements and named source dependencies reviewed. Nonvanishing is used only in the reverse direction of adaptive_euler_disk_iff, not as an unconditional premise for RH. The Node.js checkout deprecation notice is infrastructure-only. Complete proof-term dependency extraction remains outstanding.

## I-014 — finite multiplicative sieving with density correction
FORMAL-VERIFIED, FV-011-02. A_(pN)-p^(-s) A_N exactly deletes multiples of p from the sum and retains density (1-1/p) in the Euler correction. Its error relative to (1-p^(-s)) zeta is at most 2 E_(pN), since |p^(-s)| E_N=E_(pN). This supplies an arithmetic representation, not yet a stronger enclosure. Novelty unassessed.

I-014 acceptance: Exact commit 832c635b8f956e05784556e38fa3c1714ea5f864; [run 46202420881](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46202420881), job 141157396570. Strict build and explicit audit passed. Raw log parsed against expected names: 216 reports, 108 unique expected names, no missing, unexpected or disallowed reports. Eight new statements and named source references reviewed against Part B. No RH or critical-strip Euler-product convergence premise. Node.js checkout deprecation notice is infrastructure-only. Full proof-term dependency extraction not performed.

## I-015 — radius improvement versus certificate strength
FORMAL-VERIFIED, FV-011-04. Correlation R_N=R_(pN)+A_(pN)-A_N gives H<= (|1-w|+1-|w|) E_(pN)<=2E_(pN), but the resulting disk contains the scaled original disk, so its strict exclusion implies ordinary exclusion. A smaller radius alone is not evidence of a stronger test. Novelty unassessed.

I-015 verification update: FV-011-03 and the charter-update run failed on Nat simplification in dilation_increment_budget. FV-011-04 corrective submission; PAPER-PROVED status remains unchanged. See register.

I-015 acceptance: Exact commit 7e17747881879bf555dca8b5bdbe6c3dda5dda4c; [run 46204725794](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204725794), job 141164649840. Raw log inspected: Lean 4.19.0, strict build and final explicit axiom audit passed; 232 reports, 116 distinct expected declarations, no missing, unexpected or disallowed reports. All eight statements and named source dependencies reviewed; proof-only Nat correction preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction remains outstanding.

## I-016 — midpoint cancellation for the odd sieve
FORMAL-VERIFIED, FV-011-08. Exact block increment is midpoint quadrature error of x^(-s). First derivative terms cancel across the two halves, yielding a second-derivative kernel with nonnegative quadratic weights (before the overall minus sign). Local norm bound 1/4 times integral of |f''|. Potential tail order (2N)^(-sigma-1) requires formal specialization and telescoping. No certificate superiority yet.

I-016 verification update: FV-011-05 failed for technical measure/cast inference; FV-011-06 corrective submission pending. Local kernel PAPER-PROVED, global tail bound OPEN. See register.

I-016 verification update: midpoint_kernel_identity and odd_sieve_midpoint_step report only allowed axioms in FV-011-06, but entire batch failed strict build. FV-011-07 pending; PAPER-PROVED unchanged.

I-016 verification update: all five local midpoint results produced clean axiom reports in FV-011-07, but strict lint prevented acceptance. FV-011-08 pending. Global tail remains OPEN.

I-016 acceptance: Exact commit 351f67428e6fb647383fbd5ee3e1e641b1fd1e41; [run 46207049371](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207049371), job 141172042744. Raw log inspected: Lean 4.19.0, strict build and explicit audit passed; 242 reports, 121 distinct expected names, no missing, unexpected or disallowed reports. All five statements and named source dependencies reviewed. Proof-only corrections preserved statements and gate. Node.js checkout deprecation notice is infrastructure-only. Full proof-term extraction outstanding.

## I-017 — second-order tail from local midpoint cancellation
FORMAL-VERIFIED, FV-011-09. G_N=|s||s+1|/[4(sigma+1)](2N)^(-sigma-1) is a proposed global error bound for the odd sieve on sigma>0,s!=1. Local bound telescopes exactly; earlier sieve convergence identifies the target. Fixed-s rate improvement does not imply larger certified region or RH. Comparison with stronger endpoint baseline remains open.

I-017 acceptance: Exact commit 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b; [run 46207775193](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207775193), job 141174320180. Raw log inspected: Lean 4.19.0, strict build and final explicit audit passed; 258 reports, 129 distinct expected names, no missing, unexpected or disallowed reports. All eight statements and named project/source dependencies reviewed. No nonvanishing assumption in the error theorem. Node.js checkout deprecation is infrastructure-only. Full proof-term extraction outstanding. Charter v0.4 commit acd8ee98bd322f268083f0b5c6f2bbbddd26041c also has a successful run 46208277975 (status checked, not used in place of the exact mathematical audit).

## I-018 — transfer cancellation to ordinary endpoint correction
PAPER-PROVED, FV-011-10 pending. The subtraction of half the last Dirichlet term makes each unit increment a trapezoid error. The weighted second-derivative kernel yields J_N with coefficient 1/8; B_(2,N)=T_(2N)-2^(-s)T_N and G_N=2J_(2N). This isolates the analytic source of the order improvement; actual coverage comparison remains OPEN. Novelty unassessed.

I-018 acceptance: FV-011-13 FORMAL-VERIFIED under the charter v0.4 mathematical acceptance gate: exact commit 9b8d6be1aa32e81ba325c9597d8129a50ee77744, [run 46236424934](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46236424934), job 141263353089. Run metadata and raw logs independently inspected: successful strict build; 280 reports, exactly 140 distinct expected names, two reports per name, no missing/unexpected names or disallowed axioms; strengthened explicit gate printed 140 expected names with no duplicates, missing or unexpected reports. All eleven statements and named source dependencies reviewed in EndpointCorrection.lean: unchanged hypotheses and conclusions, no RH or nonvanishing premise in the global error bound; certificate is conditional, exact algebraic comparison does not establish coverage dominance. Lean 4.19.0 and Mathlib pin retained. Separate complete dependency extraction remains unresolved (_obj reference in audit tool); no independent local build claimed.
The endpoint correction achieves the same second-order decay without sieving; this does not establish either certificate's actual superiority.

I-019 (candidate, FV-011-14): phase Re(2^(-s))>=1/2 makes the midpoint odd-sieve certificate dominated by the endpoint baseline at equal cutoff. Realized increment condition may give larger scope. Scalar countermodel identifies information missing from budget-only comparison. Floating-point scan is exploratory only.

I-019 accepted FV-011-14. I-020 candidate FV-011-15: signed Euclidean cross term restores relative finite-center orientation in dominance comparison. Under endpoint failure the squared bound is at most the triangle bound squared; abstract strict gain. Numerical scan explains 28 previously inconclusive cases, not a universal proof or independent tail estimate.

I-020 FORMAL-VERIFIED (FV-011-15). I-021 candidate FV-011-16: split nonnegative kernel into midpoint of range plus signed residual; integrate constant component exactly, telescope derivative, get nested disk centered at T_N+sN^(-s-1)/16 with half radius. See Part I, pending gate; no novelty or RH claim.

I-022 (PAPER-PROVED): kernel range midpoint 1/16 and mean 1/12 optimize different objectives; mean removal permits a primitive vanishing at both endpoints, changing the asymptotic exponent. See Study 011 J.

I-023 (PAPER-PROVED): antisymmetric primitive permits second integration by parts with unchanged center; min of two same-center radii is unconditional dominance for the prior mean certificate. Fixed-s asymptotics do not imply uniform high-height nonvanishing.

I-024 (PAPER-PROVED): for 0<σ<1, t≥16N/(1−σ) forces failure of the same-center hybrid certificate by an unconditional upper bound on |V_N| and lower bounds on the radii. Scoped method obstruction, not an actual zero. Lean submission covers envelope and scalar comparison; analytic linkage remains pending.

I-025 (PAPER-PROVED): explicit normalization by N^(-σ) connects accepted scalar comparison to actual radii. Strip variant 16N≤δ|Im s| gives a uniform failure domain away from σ=1. Gate pending.

I-026 (PAPER-PROVED): approximate log(1+j/m) by j/m, retaining the rotating exponential rather than replacing every term by its magnitude. A geometric model gives quadratic pointwise and cubic block error. Concrete interval witness beats omission/triangle baseline, not exact full-center certificate.

I-027 pending: real monotonicity of x²/2−x+log(1+x) plus complex segment mean-value estimate supplies analytic phase-preserving pointwise error for actual Dirichlet terms.

I-028 (PAPER-PROVED): a recursive list of block lengths exactly partitions the suffix and composes analytic block error with hybrid tail. A conservative growing exact prefix and growing block size give o(t) representation units and o(1) finite modeling error for N≈2t at fixed σ>0. No actual global nonvanishing or speedup claim; see Part P.

I-029 PAPER-PROVED: split Q=(Q+1/768)−1/768, telescope constant-mode integral exactly. Same-center radius J=W/2+C, strictly smaller than W off real axis. Interval witness at s=.51+11.95i,N=2 passes where R and W fail. Part Q.

D-030: for the scoped disk method, |V_N|-H_N>0 is the actual gap; decrease of H_N alone is not evidence of a global gap. A positive height-dependent margin suffices; an unbounded set of sampled heights does not.

I-030 PAPER-PROVED: hyperbolic cutoff preserves all divisor pairs for n≤X when M=X, hence exact 1. At dyadic X=2M, omitted rows are singletons, giving exact 1−Δ_M. Common real-cutoff pole term cancels by λ=2^(1−s). Correlated residual needs independent control. Naive row absolute radius grows at least |s|M^(1−σ)/(4σ) in 0<σ<1.

I-031 PAPER-PROVED: correlated real-cutoff residual is 2^(-s) times endpoint-plus-Mellin integral of P_M(x)=Σ μ(d)(floor(2x/d)−2floor(x/d)). Mean A(M)/2 over common period, exactly annihilated by the functional; centered Q_M is the true target. Uniform uncentered bound implies Mertens bound; centered sup estimate candidate only. Study 012E.

I-032 PAPER-PROVED: centering still controls Mertens at common multiples. Stronger CRT isolates all primes M/2<p≤M, gives parity values 0 and −k beyond any R, so any centered uniform sup ≥k/2∼M/(4log M). Impossible o(M^σ) for σ<1. Local weighted residual not refuted. Study 012F.

I-033 PAPER-PROVED: P_M(x)=−1−A(2x)+A(x) on [M,3M/2]. Anchored difference is paired Mertens increments; integral functional annihilates constants. Local/far split makes need for quantitative longer-range cancellation explicit. Study 012G.

I-034 PAPER-PROVED: local anchored parity power bound on all M≤x≤1.5M iff Mertens growth of same positive exponent. First chain m=ceil(2n/3) bounds dyadic increments, second chain floor(n/2) bounds A. No impossibility or unconditional RH result. Study 012H.


I-035 PAPER-PROVED: overlapping anchored Mellin prefixes cancel H(x) and recover H(M)-H(N) with denominator bounded below independently of Im(s). Uniform prefix power bound equivalent to Mertens exponent.
I-036 PAPER-PROVED: exact dyadic residual recurrence at real sigma is contractive (a=1-eta(sigma) in (0,1)); bounded residual implies A(n)=O(n^sigma). Family sigma>1/2 has RH strength. Scope excludes high-height-only adaptive certificates.


I-037 PAPER-PROVED: actual theta Phi normalization via Mellin differentiation and modularity; mixture log curvature = weighted curvature + slope variance. First-term reference bound gives (log Phi)''<=-2 pi exp(2|u|). General constant strong log concavity insufficient by shifted Gaussian mixture; prescribed zeros x+iy for x>pi sqrt(2), y>0. Scope explicitly excludes special profile. 013A.


I-038 PAPER-PROVED: 013A variance budget <7q/4 gives curvature slack pi exp(2|u|)/4 beyond advertised profile. Two bounded even oscillatory perturbation channels with asymptotically independent complex Fourier values cancel any fixed-height high-frequency value exactly with superalgebraically small coefficients. Retains positivity, evenness, curvature profile and relative smooth closeness to actual Phi, but changes theta arithmetic. Geometry-only class not sufficient; 013B.


I-040 PAPER-PROVED: exact theta modularity cancels first derivative at 0; all omitted n>=2 summands have negative slope there. Every fixed reflected cutoff has d_N>0, creating an algebraic Fourier tail and asymptotically wrong signed gap even though locally uniform convergence holds as N->infty. Quantifier order matters. 013C.


I-041 PAPER-PROVED: continuous dilation parameter derivative makes adjacent theta pair differences summable in weighted L1 for every fixed derivative order in critical strip. Corrected evenized pair sums approximate 3Phi-sqrt(2)(Phi(u+log2)+Phi(u-log2)), with nonzero Fourier factor; no cusp. Exact arithmetic meaning classical eta regularization. No spectral gap invariance, only zero-set invariance.


I-043 PAPER-PROVED: actual adjacent eta pair phase decomposition yields absolute mass comparable to t^(1-sigma). For n>ceil(2T), alternating phase increments on [pi-1,pi] give a bounded telescoping primitive and uniform tail O(T^-sigma) on [T,2T]; finite Dirichlet polynomial orthogonality then gives mean square -> zeta(2sigma). Positive-density signed/absolute ratio ->0. 013E; scope fixed sigma>1/2 and <1, no novelty claim.


I-044 PAPER-PROVED: exact pair integral P_m=s integral_[2m-1,2m] v^(-s-1)dv gives positive rotated projection of every block starting n>=4tH with <=H pairs. The far-tail sum of their norms is >=c_sigma t^(1-sigma)H^(-sigma). Independent of phase-adaptive consecutive partitions. Mean-square controls the exceptional set for fixed positive ratio; necessary block size exponent (1-sigma)/sigma. 013F.


I-045 PAPER-PROVED: finite multiplier mean-square equals weighted coefficient residual norm; pure 2-power residual takes value 1 at r=2^(sigma-1) in auxiliary disk, forcing norm^2>=1-r^2. Optimal residual (1-r^2)/(1-rz) is approached by geometric Taylor truncations of P_*=r^2(1-qz)/(1-rz) and odd-prime product cancellation. Exact infimum, with fixed multiplier during height limit. 013G.


I-046: classical universality rules out fixed positive residual margin for fixed multipliers on fixed right-half-strip lines and translated disks. Local disk mean <1 valid, but optimal constant multiplier existence equivalent to center nonvanishing. 014A uses actual prime-power positivity and real Hadamard zero sum, yielding a conservative classical zero-free region and explicit isolated reflected-zero footprint. Background log-height scale is next precise obligation, not a new zero-free discovery.


I-047 PAPER-PROVED: reflected two-anchor kernel J=2A(M-N)(NM-C)/[(N^2+C)(M^2+C)] is nonnegative and O(u^-4) for 1<a<2 and second anchor 2. Actual tail <=(10/R^2)S(2,t), which is bounded via prime-power and gamma data. Yet actual local contribution for a=5/4,R=10 grows >=0.2 log|t|-O(1). Distinguish vertical localization from horizontal-displacement detection. 014B calibration 24(log|t|+8), weaker than known results.


I-048 PAPER-PROVED analytic criterion + executed interval calibration: mapped disk entirely in Re>1/2, Jensen sum nonnegative only for zeros within it. Upper bound log norms of finite EM approximants on entire arcs with explicit remainder, subtract certified center lower log. N=64,M=4096 at center 5/4+14i yields J upper <0.037 <log(80/77), excluding stated rectangle subject to numerical implementation correctness. No critical-line contribution. 014C. Uniform height bound OPEN.


I-049 PAPER-PROVED: exact reciprocal Taylor coefficients at safe center are weighted signed Möbius moments. Max modulus of the residual after its first K coefficients cancel yields a finite necessary lower bound on their sum of magnitudes if a zero is present. K proportional to log T converts the zero imprint to explicit polynomial growth. The finite approximate EM inverse certificate verifies the residual without assuming correctness of the approximate inverse recurrence. Bounded IV test passed, no analytic formalization.

I-050 PAPER-PROVED: finite triangular reciprocal/logarithmic-derivative coefficient equivalence, and exact limit lim_(C->infty) L(C)/C=max(0,log(R/(a-Theta))) via 014D detector lower bound and zero-free-disk logarithm/Cauchy upper bound. Precise distinction between high-height boundary and bounded-height obligation.

I-051 PAPER-PROVED: combine real symmetrization, Jensen and distinct simple critical-zero density to quantify the bandwidth/normalization cost of exact suppression: m log(4/3)<=log(M/eta)+A(2t+1/2). Finite real-even polynomial times a Fourier bump construction shows the distinction between existence and normalization cost.

I-052 PAPER-PROVED: H=W(cos(z/2)-cos(z/4)) has prime-free support, H(0)=0, H(i delta)>=3 delta^2/32. Exact gamma/pole transform gives O_N(t^-N) total. Necessary compensating remainder, actual negative-part mean and equal-band abstract ambiguity clarify missing signed information.

I-053 PAPER-PROVED: exact reflected-pair norm decomposition and negative sine-bump response; explicit formula plus Plancherel localization, Cauchy–Schwarz autocorrelation and pole integration by parts yields uniform independent Q/M lower bound and eventual positivity on growing support L<=(2-epsilon)log log t under D<=t^(1-alpha).


I-054 PAPER-PROVED: normalized odd sinh is sharp single-pair negative direction; derivative constraint strictly reduces attainable magnitude for fixed finite D. Separated compact packets maintain constant derivative norm and O(log T) real-zero remainder despite exp(d delta) target; explicit formula forces signed prime or off-line compensation. Independent prime mean-square small outside exceptional set; not pointwise exclusion.


I-055 PAPER-PROVED: Ingham density ensures arbitrarily high locally rightmost targets if goal fails; smooth exponential-normalized averaging gives uniform decay for eta<=delta, near-center pairs reinforce negative target, weak/distant pairs negligible; prime high moments with separated sampling and unique factorization count exceptions. Different scales force distinct near-maximal neighbors outside exception. No zero exclusion.


I-056 PAPER-PROVED: cross-Parseval for g exp(+-eta u) gives identical complete quadratic sampling on real and displaced grids below reciprocal spacing; finite tail estimate makes ambiguity quantitative in height. A packet at reciprocal spacing resolves this model, requiring prime scale sqrt(T), where absolute prime budget exceeds target. No actual zeta exclusion.


I-057 PAPER-PROVED: cross-Parseval zero trace versus complex Guinand-Weil trace at d=log 2, with prime coefficient magnitude fixed at every height; derivative envelope turns constant trace gap into a weighted displacement lower bound and max c/log T. Both ideal grids affected. No horizontal-only estimate.


I-058 PAPER-PROVED: contour shift gives cosh(delta log n) multiplier; reciprocal cosh in vertical density matches actual prime coefficients. Density positive and centroid quadrature uniform o(1) below c loglog T, c<4 at delta=1/4. This is a scoped model, not actual zeta zeros.
