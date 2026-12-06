# Missing mathematical tools — IRHR
Adopted 2026-11-29 under [charter v0.4](charter.md). Initial design specifications, not established existence claims, at parent 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b. The proposed tools are neither mandatory research directions nor axioms; revise them when evidence warrants. A sufficient condition equivalent to the target does not by itself reduce its difficulty.

| ID | Unresolved obligation / desired capability | Available inputs and constraints | Discriminating test |
|---|---|---|---|
| MT-001 | Noncircular magnitude separation for all s with 1/2<Re(s)<1, e.g. existence of N with |A_N(s)|>E_N(s) | PC-001/002/006; no assumption ζ(s)≠0, no unjustified inverse convergence; N may depend on s | Derive an unconditional structural estimate on a meaningful domain or prove a scoped obstruction; pointwise completeness alone is equivalent to the target |
| MT-002 | Convert finite arithmetic cancellation into a provable positive complex direction or other nonvanishing criterion | PC-003/004/005; universal shifted ratio under original conditions is refuted | Exhibit independent control of residual/projection beyond a restatement of ζ(s)≠0; check real-axis and complex counterexamples |
| MT-003 | Independent enclosure information that can improve actual certificate coverage at equal maximum cutoff | PC-002/006/007/008/009; compare ordinary and endpoint-corrected baselines; distinguish index from runtime | Prove an explicit certified point or a mathematically quantified improvement with rigorous hypotheses, or prove dominance; radius comparison alone insufficient |
| MT-004 | A nontrivial bridge from arithmetic, analytic, geometric, algebraic or spectral structure to the exact zero-free target | Candidate only; choose a concrete representation and lawful interface; no imported excluded proof or assumptions equivalent to RH used as facts | Prove a meaningful intermediate implication with precise hypotheses; test against examples that satisfy only the proposed weaker structure |

For each new specification identify exact target obligation, minimal useful output, admissible inputs, interfaces, obstructions, baseline, proposed test, evidence and status. Mark solved only when the scoped mathematical obligation has passed the existing acceptance gate. Avoid claiming the invention of a tool merely by describing what it would need to prove.

MT-003 review (2026-11-29): PC-010 now accepted (FV-011-09). It provides an independent enclosure but comparative coverage remains OPEN. Proceed with stronger ordinary endpoint baseline.

MT-003 update: FV-011-10 candidate PC-011/012 constructs a stronger baseline and exact comparison interface. Missing tool remains actual extra coverage or a scoped dominance theorem at equal maximum cutoff. MT-001/002 remain open; smaller error does not supply global magnitude/direction.

MT-003 update: PC-011 and PC-012 accepted under the mathematical gate at 9b8d6be1 (FV-011-13); actual additional coverage or scoped dominance remains OPEN. MT-001/002/004 remain OPEN. Additional independent audit unresolved, not a mathematical obstruction.

MT-003: FV-011-14 proposes a scoped dominance theorem in the phase sector Re(2^(-s))>=1/2 and a realized-increment sufficient test. Global coverage remains OPEN; scalar countermodel shows budget-only inference insufficient. No numerical result used as a proof.

MT-003: FV-011-14 sector dominance accepted; global comparison OPEN. FV-011-15 proposes signed finite-center diagnostic. The missing independent information is a directional enclosure of the unknown analytic error; not supplied by the diagnostic. No change to MT-001/002/004.

MT-003: FV-011-15 accepted diagnostic only. FV-011-16 candidate independent analytic centered disk; numerical fixed-cutoff witness, rigorous witness and gate pending. MT-002 directional projection candidate from new disk; no global positive direction. MT-001/004 OPEN.

MT-003: PC-015/016/017 accepted enclosure and same-center hybrid; numerical strict comparisons not Lean-verified arithmetic witnesses. MT-001/002: FV-011-22 identifies a scoped paper obstruction for sublinear-in-height cutoffs at fixed σ; formal envelope/scalar components pending. Need genuinely independent arithmetic or directional lower bound and/or cancellation-sensitive tail. MT-004 OPEN.

MT-001/002: FV-011-22 accepted envelope and scalar comparison; FV-011-23 actual height and fixed-strip link pending. Need independent cancellation-sensitive mechanism. MT-004 OPEN.

MT-001/002: height obstruction fully accepted FV-011-24; FV-011-25 candidate finite phase preservation, not independent global lower bound. MT-003 comparison is against omission/triangle baseline only; exact full V_N certificate dominates this modeled-block certificate at equal N. MT-004 OPEN.

MT-001/002: FV-011-25 generic block model accepted; FV-011-26 actual analytic block bounds pending. Still no independent global lower bound. MT-004 OPEN.

MT-001/002: actual block error accepted FV-011-27; FV-011-28 partition candidate provides computational representation compression, not independent global lower bound. MT-003 exact-center dominance submitted; MT-004 OPEN.

MT-001/004 OPEN; MT-003 FV-011-29 same-cutoff, same-center comparative gain witnessed by 45-digit interval arithmetic, not yet Lean numeric proof. No global nonvanishing estimate.

D-030 priority: MT-001/002/004 central. MT-003 only supporting unless qualitative improvement or demonstrated bridge; seek independent arithmetic cancellation at all sufficiently large heights, not unbounded samples. RP-014 candidate hyperbolic convolution.

MT-002/004 RP-014: seek independent bound on |λ E_M−E_2M| and joint direction with λ−1+Δ_M, across all sufficiently large heights in fixed right substrip. Identity alone does not supply bound. Paper absolute-budget lower bound; quantitative arithmetic proof and formal analytical linkage pending.

MT-002/004: Study 012E identifies centered parity sum Q_M, endpoint plus weighted integral. Need independent bound at all large heights and joint control of Δ. Do not assume an uncentered uniform bound that already entails Mertens estimates. Centered estimate not established.

MT-002/004: global centered uniform B=o(M^σ) impossible on full tail by Study 012F paper result; seek local/weighted kernel cancellation independently, not global supremum. No change to RH target.

MT-002/004: Study 012G anchored primitive J_M and weighted split; first-window exact paired Mertens increments, but far term needs U larger than fixed multiple of M or independent tail cancellation. No bound beyond first window yet.

MT-002/004: Study 012H proves universal first-window power control as strong as same-exponent Mertens growth. Do not assume it as weak input. Weighted signed primitive/control of Δ remains missing. Next discriminating test before further escalation.


MT-002/004 OPEN; RP-014 suspended following 012I strength diagnostics. Need independent large-height adaptive complex estimate to reopen. RP-015: theta-specific control of complex Fourier cancellation not supplied by positivity/evenness/decay alone; investigate structural correlation.


RP-015 013A: quantitative theta log curvature obtained on paper. MT-001/004 OPEN: convert specific theta structure to strict signed Fourier correlation bound at all sufficiently large real frequencies and positive imaginary strip, not mere spatial positivity or constant strong log concavity. Finite variance core pending.


RP-015 013B: geometric curvature profile and smooth closeness insufficient for universal strict spectral gap. MT-001/004 remain OPEN. Need additional theta-specific arithmetic/modular or frequency-sensitive analytic mechanism, not just stronger spatial curvature bounds. No such mechanism established.


RP-015b 013C: fixed reflected theta truncation has forced algebraic spectral tail and wrong eventual gap sign; need modularity-preserving representation or adaptive analytic control of signed spectral correlations. MT-001/004 still OPEN.


RP-015b2 013D: specific boundary defect removed by exact whole-line pairing and evenization. MT-001/004 still OPEN: independent signed correlation or frequency-relative lower bound for actual transform, not absolute approximation or eta equivalence.


RP-015b2 013E: uniform positive cone / absolute pair mass lower comparison fails for actual complete eta. MT-001/004 remain OPEN: need frequency-sensitive cancellation-aware arithmetic correlations, not uniform phase alignment or absolute approximation. No independent nonvanishing result.


RP-015b2 013F: a necessary cap exponent for uniform consecutive-block cone estimates is (1-sigma)/sigma on moderate-height sets. No construction at or beyond that exponent. MT-001/004 remain OPEN: independent frequency-relative signed arithmetic mechanism, not uniform absolute block mass comparison.


RP-015c 013G: exact mean-square eta residual floor for fixed ordinary multipliers, artificial local 2-factor obstruction. MT-001/004 remain OPEN: independent pointwise signed multiplicative structure, not optimization of a mean-square-only residual. No pointwise nonvanishing proof.


RP-016 014A: MT-001/004 remain OPEN. At fixed beta0>1/2 target reflected pair has explicit positive bounded contribution at a>1; total zero sum grows logarithmically with height. Need local signed zero detector with independent control of remaining contributions, arithmetic or contour estimates and actual known-region calibration. No generic average alone suffices. Prioritize analytic Lean bridge for real zero sum and prime-power positivity.


RP-016 014B: MT-001/004 still OPEN. Positive quartic vertical localization and independent far-tail control now available on paper; at fixed anchor the local background itself grows logarithmically. Need independently controlled horizontal displacement-sensitive signed detector or inside-strip contour term, not mere improvement of distant tails. Analytic formalization remains OPEN.


RP-016 014C: finite Jensen disk eliminates critical-line population, and independent arithmetic enclosure works at one bounded height. MT-001/004 remain OPEN: height-uniform upper bound below the fixed beta0 zero imprint (or new signed local arithmetic estimate). Numerical enclosure correctness and analytic Jensen/EM formalization OPEN. No new uniform region.


RP-016 014D: MT-001/004 remain OPEN. Need independent bound for actual signed reciprocal Möbius moments up to K~log T at each fixed disk geometry, strong enough to violate the zero-imprint necessary bound. Absolute estimates and bounded calibration do not furnish it; compare Turán/zero-density literature before further work.

014E: independent pointwise signed arithmetic control still OPEN. Uniform asymptotic slope zero across all radii equivalent to Theta=1/2 (not bounded-height RH). Seek an independently controlled zero detector, not a mere germ reparametrization.

014F MT-001/004 still OPEN: local or approximate critical-background suppression with pointwise independently bounded prime sum and signed remainder. Cumulative exact annihilation is costly and not a substitute for that input.

014G MT-001/004 OPEN: independent signed remainder bound or higher-frequency discriminator. Total prime-gap cancellation already rapid. Negative-part mean is not signed bound.

014H MT-001/004 OPEN: independent discrimination of negative pair against positive background; localized class positive without RH. Need nontrivial signed prime estimates or different spectral resolution, not positivity of more matrices in the same class.


014J MT-001/004 OPEN: pointwise bound on signed localized prime polynomial at hypothetical zero ordinates and independent exclusion of compensating off-line clusters, or a joint constraint. Mean-square and zero density alone insufficient. 014D integrated certificate needs removable Taylor quotient, max modulus specialization, EM uniform remainder, coefficient enclosure and verified numerical evaluation; source-level feasibility only.


014K OPEN: independent exclusion of near-maximal clusters or pointwise arithmetic anomalies at locally rightmost zeros; fixed m counts insufficient. 014D FV-014-09 candidate first analytic propagation interface; construct actual holomorphic factor from Taylor/EM, bound remainder and certify arithmetic still OPEN.


014L: independent arithmetic information discriminating actual grid-like clusters at low bands, or signed pointwise control at resolving scales, remains OPEN. 014D: analytic order/factor interface candidate FV-014-10; still must derive analytic vanishing order from concrete Taylor convolution and certify EM/interval bounds.


014M OPEN: independent horizontal-sensitive constraint that cannot be met by spacing-scale deformation, beyond breaking ideal lattice. 014D FV-014-11 candidates connect Taylor cancellation/order and approximate residual budget; prove actual EM holomorphy, series coefficient convolution, remainder and concrete numerical bounds next.


014N OPEN: independent information at larger bandwidth or horizontal-sensitive invariant not absorbed by arithmetic density modulation; no claim at c>=4. 014D: FV-014-12 concrete EM/polynomial candidate; next derive actual Taylor correction/cancellation and EM remainder, certify concrete bounds.


014O remaining after FV-014-13 submission: exact pole-term geometric/quotient Taylor series, assemble complete EM Taylor series with finite sums and Bernoulli factors, formal sixth-derivative remainder, geometry and numerical bounds. No new horizontal-sensitive discriminator proved; D-063 remains in force.


014P remaining after FV-014-14 submission: formal actual EM sixth-derivative error, disk geometry, outer modulus budget and certified numerical inequalities. Full EM Taylor series and automatic cancellation now integrated candidates, awaiting verification. No independent horizontal-sensitive bound proved.


014Q remaining: confirm FV-014-15, then uniform disk geometry and actual numerical coefficient enclosures for 014D. Independent high-height discriminator OPEN.


014R next: rigorous numerical enclosures for concrete Taylor coefficients and correction, verify finite inequality inside Lean, rectangle embedding. No uniform high-height bound proved.


014S: exact integer interval script and coefficient data available; need Lean proof of log and exp enclosures, coefficient recurrence bridge, finite rational budget and residual check, rectangle embedding. FV-014-17 pending.

017G/H OPEN: independent pointwise control of actual smoothed rough terms n>2T at the enlarged cutoff, or zero-conditioned signed information resolving shrinking-scale structure. Macroscopic localization alone no longer the bottleneck for the explicit 017H weight; all n>2T invisible to its full near-full-length bilinear class. D-193 old uniform unsigned-energy strategy remains suspended.

017I/J OPEN: actual smoothed high-tail elimination achieved at intermediate cutoff z=L^(8/3)ell^2, not at original larger 017G cutoff. Removing all above-T frequencies still does not give exclusion from 017H/I-D phase-insensitive bilinear inequalities, even with exact multiplicative phases and genuine prime phases through L^4 ell^2 (D-198 scoped model). Need independent quantitative actual-height phase coherence restriction or actual-zero-conditioned analytic input. Specific signed compressed-operator exclusion suspended as primary.

018A/B OPEN: actual uniform pointwise signed upper bound for the primitive moderate-gap correlation of Study 018B (a=47/64,z=L^(5/2)ell^2,X=T^(31/32), bandwidth 1/4; gaps m^(7/16)<n-m<=(exp(1/4)-1)m). Constant-scale necessary condition at hypothetical zero and independent relative common-divisor/absolute small-gap elimination established. Do not replace by global or short-resonator averages; compare with 015's Type II bottleneck before further investment.

018C/D OPEN: actual long-gap remainder after power-small moderate-gap cancellation, including short-prime polylogarithmic coherence. Uniform vanishing primitive target implies o(N^(47/64)) pointwise prime sums on z<N<y<=min(exp(1/4)N,z^2); no independent estimate or refutation. Specific uniform primitive route suspended as primary. Test a genuinely zero-conditioned analytic evolution/error budget instead; no such estimate yet.

019A/B OPEN: independently rule out the large negative prefix S(y)<=-L log w/1024 on w=L^4 ell^2<y<=T^(1/64), and bound the stable signed forcing Re int_beta^b J_(U0) C_(U0)>-1+eta for fixed eta>0 (or an independent incompatible zero-conditioned constraint). C_U is actual large-first-prime convolution; proper powers and small primes absorbed with independent power-small error. Stable adaptive witness proved, no independent bound on remaining prime sums.

019C/D OPEN: negative actual prime prefix and signed lower-prime plus actual Type-II forcing after independent high-product-tail/Type-I/large-first-factor elimination. At stable U<=T^(1/32), signed forcing margin equals corrected F_U real-part margin up to uniform o(1), not an independent upper/lower estimate. Specific scalar differential strategy suspended as primary under 019B stop gate; reopen only with an independently demonstrated actual signed/zero-conditioned discriminator.

020A/B OPEN: independent arithmetic obstruction to persistence of the actual local zero packet across the entire cutoff family and/or its growing-order Taylor constraints. Common contour, count with multiplicity, and proximity are proved conditional on a locally rightmost actual zero; not evidence of independence among approximants. No bound showing one member zero-free, no explicit finite threshold. Reassess before opening a primary route; do not generate more equivalent detectors without an independent discriminator.

020C/D OPEN: independent actual arithmetic obstruction to packet persistence or growing-order derivatives. Coefficient movement lower bound does not accumulate into displacement: independently controlled actual odd-integer blocks at z=2 give sharp small diameter despite large variation. Specific cutoff-packet/variation expansion suspended; no general impossibility claim. Audit substantive dependencies and pre-cutoff alternative literature before more detector studies.

HA-002 OPEN: independent arithmetic/analytic contradiction remains absent. Exploratory heat-flow test requires uniform shrinking-time actual packet/trajectory estimate or other independent relation between tau=0 and tau>0; initial velocity alone is not a displacement bound. 020 asymptotic radius has impractical onset; no numerical threshold. No new primary route established.

021A/B OPEN: independent obstruction to the actual boundary exit or intermediate regional geometry between early inverse-Gaussian persistence and late regularization (both at inverse-log time). No contradiction from the proved estimates, no backward zero-free implication, no individual trajectory or count control. Exploratory only; require a new independent discriminator before promotion.

021C/D OPEN: independent actual constraint beyond local right-edge profile, reflection and heat dynamics, possibly global sparsity-to-local evolution. Exact symmetric local heat model permits left-cap exit at limiting c=1/2, but violates Ingham global density and actual arithmetic/gamma decay. Specific local-boundary-exit route suspended as primary; no general heat-flow impossibility claim. No proof of global-to-local discriminator.


021E/F OPEN: bare global sparsity cannot exclude local heat exit even uniformly through the exit interval, as sparse quartic-times-cosh example shows. Finite symmetric zero surgery preserving actual global count and growth violates ordinary normalized Dirichlet-series structure; general finite-divisor rigidity does not control actual infinite compensation. Independent actual quantitative zero-conditioned residual or other discriminator OPEN. Do not assume admissible all-on-line comparison. Narrow bare-count exit augmentation suspended as primary; earlier gates unchanged.


021G/H OPEN: sublinear divisor-discrepancy rigidity and quantitative arithmetic Fourier-density bound for two complete normalized Dirichlet functions. Fixed-function projection of all rare selected quartets preserves total counts, but cannot itself admit a normalized Dirichlet series if any projected root exists. Mean absolute log-derivative difference vanishes despite that obstruction. No independent admissible comparison or actual local anti-compensation residual; do not use projected arithmetic admissibility as an assumption. Auxiliary only, prior gates unchanged.


021I/J OPEN: actual finite-difference phase obstruction excludes polynomial-accuracy recurrence on right lines or polynomial-length windows, but not H=O(sqrt(log T)) windows sufficient for fixed-seed three-lines transfer. Need independent lower bound on shifts satisfying shrinking short-window tolerance (or different actual discriminator); fixed finite phase recurrence only gives fixed tolerance, and successful shifts already constrained by Ingham for strict-sector seed. Boundary beta=3/4 lower-sector issue retained. Narrow long-window route suspended as primary; auxiliaries retained.


021K/L: 021J's sufficient polynomial-precision short-window premise is independently impossible at large shifts (elementary pole test), and Ford 2002 plus strip harmonic measure excludes polynomial precision on every fixed positive-length right-line segment. Specific right-to-fixed-seed recurrence route suspended; no need to seek abundance of impossible shifts. Direct contour recurrence, moving-center estimates and independent actual arithmetic discriminator remain OPEN; audit 021 before a genuinely different primary candidate.


HA-003 / D-226: independent conditional sharp-prefix and local finite Euler-product approximation beyond beta+2r, with r=32 log ell/ell. Right-region forcing power in rL is small for fixed polynomial U; instability maximizers lie below beta+2r, and globally stable polynomial cutoffs retain integral -1+o(1) entirely in that shrinking layer. Need independent control IN the boundary layer and of subpower adaptive cutoffs; do not infer stability at U1 or continue the logarithm through the actual zero. No reopening of suspended scalar route without a new independent strict contradiction.


HA-003 / D-227: smooth first-prime absorption yields W_B(rho)=int_(1/B)^r N_rho(u)du/u and log|J_B|<=W_B+O(rL). At full B=L/32 either stable smooth boundary-layer forcing or W_B>=(1/256-o(1))L, requiring N_rho(r exp(-a0/r))>=(3/1024-o(1))L/ell. Need independent exclusion of the cluster alternative and of stable actual weighted forcing; neither follows from 014K density or 020A/B count. No inference about sharp stability, no primary reopening.


HA-003 / D-228: W_B=-Re P_B(rho)=-log|zeta(rho+1/B)|=max log|J_B|+O(rL) in the sense of pairwise O(rL) errors. Geometry-only bounds do not exclude large W, even for simple-zero nonnegative-coefficient local polynomial models. Actual sufficient lower bound |D_(T^3/4)(rho+32/L)|>=T^(-1/256+eta) remains OPEN; independent error O(T^-1/32). Need genuinely zeta-specific arithmetic input; stop geometry-only/taper refinements. Stable weighted forcing also OPEN. No RH inference from model.


HA-003 / D-229: high cluster forces actual microscopic D_X norm <=T^(-1/256+o(1)). Actual integer-frequency interpolation shows large absolute coefficient budget for normalized polynomial-norm linear filters (>=T^(1/256-o(1)) on beta in [3/4,7/8], already in T^1/4..T^9/32). Suspend this narrow phase-insensitive extraction; signed actual phases or new exact constraints required. Both branches OPEN.


HA-003 / D-230: signed medium rough band transforms to actual dual integer blocks of length ~t d/N with 1-sigma weight and exact reduced rational coefficient mu(b)R_b(D)/b; error T^(-1/80+o(1)). Individual audited pair reproduces direct scale, no saving. Need independently controlled signed aggregate or new arithmetic mechanism; hypothetical dual prefix bound T^(nu+o(1)) sqrt(M), nu<7/160, sufficient to remove this band only, OPEN. Suspend bare Poisson/individual-pair refinements, both actual exclusion branches OPEN.


HA-003 / D-231: Ford growth plus adapted rightmost disks at h=128(1-beta)log ell/ell excludes smooth instability for selected zeros with 1-beta<=c_*(log ell)^(-2/3) (some absolute c_*>0, nonexplicit). Stable signed boundary-layer forcing necessarily holds there and remains OPEN. Need independent forcing exclusion and extension/discriminator for fixed beta>=3/4. Not a zero-free region, no sharp stability inference. Literature access limits recorded; no new primary promotion.


HA-003 / D-232: actual selected beta, delta=1-beta in [ell^-1,1/4], satisfies max_|v|<=4delta |zeta(rho+iv)|>=exp(-C[delta^(3/2)rL+ell]) by signed finite Mobius convolution, normalized Gaussian, local growth and independent approximation. Need independent bridge from microscopic high-cluster disk to this larger vertical segment or new signed forcing estimate; no such bridge supplied. Andersson fixed-H and Karatsuba critical-line results cannot be silently transferred. No primary promotion.


HA-003 / D-233: actual smooth Mobius mollifier Mellin shift at h=O(delta r) gives exp(O(delta^(3/2)rL)) bound, permitting exact bandlimited mean and vertical lower bound on H=K delta r, smaller than D-232 by O(r). Still much larger than 1/L; need independent finer right-margin or microscopic bridge/actual signed forcing input. No pointwise or zero-free inference, no sharp mollifier claim.


HA-003 / D-234: actual exponential mollifier N_M approximates inverse for sigma>=beta+2h at polynomial-or-larger permitted cutoff, but high W forces relative inverse error tending to one at rho+32/L throughout log M<=(1/256-eta)L/h, superpolynomial cutoff range. Direct multiplication of D-227 forcing introduces uncontrolled derivative term, no signed discriminator. Stop this narrow candidate; cumulative audit and genuinely different arithmetic needed. No actual zero exclusion.


HA-003-R1 / D-235: first cumulative review confirms the remaining missing independent discriminator. D-228 model is compatible with numerical D-233 vertical bound; D-234 approximation and failure domains disjoint. D-226 proper-power tail explicitly controlled, no new exclusion. Retain all narrow-route suspensions; prioritize actual arithmetic and load-bearing source/application audit, not new FV counts.


HA-003 / D-236: independent signed sharp product H_Y approximates mixed zeta product at Y>=T^5/4 with error T^(-1/448+o(1)); primitive product at Y=T^15/8 approximates zeta(s1)zeta(s2)/zeta(s1+s2) with error T^(-1/896+o(1)). At actual zero oriented coprime rational real sum=-1/2+power-small; independent incompatible lower bound OPEN. Do not promote another equivalent product witness or higher-power expansion; auxiliary sharp product-tail tool retained.


HA-003 / D-237: actual medium primitive rectangles have weighted harmonics O((UV)^(1-beta)T^-1/128) and normalized arc discrepancy O(T^-1/256). Balanced square contribution in D-236 independently power-small for beta>=79/80. At beta=3/4 normalized saving is insufficient for absolute constant scale; other scales/unbalanced and stable forcing OPEN. Stop normalized discrepancy alone, no new primary route.


HA-003 / D-238: for each fixed a in (0,1/2], e=a^2/(100*2^ceil(2/a)), independent primitive tail max(m,n)>T^a is O_a(T^-e/2) for 1-beta<=e/4. Remaining short-square compensation at actual zeros =-1/2+power-small. For beta->1 qualitative subpower localization by diagonal choice, no uniform shrinking exponent or polylog cutoff. Need actual short-scale discriminator, not further fixed-power sector optimization. Stable forcing and fixed-substrip exclusion OPEN.


HA-003 / D-239: actual-orbit positive weight yields short primitive C_X<=-1/2+O((log log X)^-2) and ordinary |D_X|<<1/log log X at actual (possibly different) heights in every dyadic interval for growing X<=sqrt T, beta in [3/4,1]. Uniform fixed margins are false at paper level; quantitative decaying margin above approximation errors or selected-zero-specific discriminator remains OPEN. Do not optimize resonance or treat small values as zeros.


HA-003 / D-240: at actual witness heights, simultaneous Euler-normalized complex packet sup_|w|<=e/8 |E_z zeta-1|<<z^-1/4 and modulus asymp 1/log log T on |w|<=1/log z. This is an existential local nonvanishing certificate, not a uniform zero-free region. D-239 log-scale smallness may persist without zeros. Pointwise relative-profile control at selected zeros or independent signed D-227 contradiction remains OPEN; no weight-to-pointwise inference.


HA-003 / D-241: independent long rough-cofactor sector deletion in D-227 for fixed a, delta<=epsilon_a/8. C^sm=F_z K+U+power-small, U genuine primes p>Y/T^a with short rough cofactors. At zero F_z'=-U+power-small; with stricter stability H'+KH=-JU+power-small. Need independent signed control of upper-prime sector and/or pointwise discriminator; lower-prime rectangle vanishes only at zero, not along integration segment. No new uniform exclusion.


HA-003 / D-242: signed-kernel plateau stability |log|J_2||<=C_chi(W_B1+rL) and independent smooth right anchor resolve D-241's absorption gap along D-231 little-o near-one sequences. Entire residual signed integral contains only p>T^13/16,m<=T^1/16; actual weighted 019D Type-II control remains OPEN. Stop further scalar absorption/sector refinements as primary; no new exclusion.


HA-003-R2 / D-243: retain D-236–242 scoped auxiliaries. Actual integer cancellation, weighted existence and conditional local geometry are complementary, not independent exclusion votes for each witness. Stable Type-II forcing and fixed beta>=3/4 anti-compensation OPEN. Recommend fixed-substrip independent-input screening. Reproducible finite evidence in R2.


HA-003 / D-244: 2023 actual multiplicative-twist prime log savings fail fixed-substrip absolute gate. Rational additive Fourier and Hurwitz functional equations preserve actual unit-invariant zeta sector and complementary sector across moduli. Total actual Fourier energy is uniformly large but does not bound the zeta projection below. Need independent nonlinear cross-sector arithmetic constraint or different input; no mere larger modulus or generic energy.


HA-003 / D-245: actual nonlinear sum-product discriminant trace=zeta(2s)+O(T^-1), nonzero on fixed substrip, but total signed joint sum=zeta(s)^2. Explicit exact-zero-sector G with true prefix b^-s through half large prime modulus and O(T^-1) 2-norm distance shares signed trace and energy. Need independent unnormalized cross-modulus/analytic constraint or different arithmetic input; no bounded-norm joint detector alone. No new exclusion.


HA-003 / D-246: exact global coherence, divisibility restriction and vector functional equation plus fixed-coefficient recovery fail to distinguish the coherent zero-sector comparison H. All-scale minimum correction zeta(s)C_q does not give an independent absolute lower bound. Actual Dirichlet normalization not preserved. Need truly independent arithmetic-analytic information beyond these compatibilities. Suspend residue-transform primary refinements; recommend owner review for tool-development phase. Fixed-substrip exclusion OPEN.


HA-003 / D-247: new auxiliary additive log-phase Fourier transfer handles true prime weights with separate coefficients and bounded-variation Fourier masks. On N>=T^5/8 the extra sum damping gives power-small absolute mixed correlation, but undamped pair scale and original separable product/shift phase remain uncontrolled. Generic arbitrary phase class cannot beat N^3/2 absolute unweighted scale. Need actual coefficient-sensitive arithmetic or a genuine new coupling; no inference of zero exclusion.


HA-003 / D-248: proper powers removed pointwise and actual prime-pair rational frequency uniqueness established; elementary near-collision estimate gives a power-small exceptional fraction on fixed sublinear dyadic lengths. Exact prime support/magnitudes alone with arbitrary phases still face Rademacher barrier. Need pointwise actual coefficient-sensitive input, not an average-density or generic norm argument. Undamped candidate pragmatically suspended as primary; fixed-substrip exclusion OPEN.


HA-003 / D-249: pointwise angular anti-concentration for true shifted Lambda pairs on upper D-173 lengths from first log differences, CRT, exact quadratic sieve and Fejer majorant. Positive upper mass on arcs does not control the signed first harmonic at sqrt(N) scale. Need actual sign-sensitive input; no inference of exclusion. Suspend positive sieve/arc refinements as primary, retain tools.


HA-003 / D-250: scoped normalization review. Actual upper-band prime sum reduces to centered-prime local degree-five log-Taylor residuals with power-small replacement, ordinary baseline and proper-power error. Need actual-family signed aggregate sum|R_j|<<N^3/4 T^-1/4096 or sufficient alternative; stronger local L^(5/8-1/64) OPEN. Arbitrary polynomial family refuted by parity phase. Smaller lengths remain. D-251 proposed only.


HA-003 / D-251: natural simultaneous local log-Taylor coefficient approximations exclude small denominator q<=L^2, but no arithmetic inverse implication. Actual prime class-mean projection retains all residue masses; elementary signed periodic bound insufficient, class-centered remainder uncontrolled. Relaxed exact mass comparison shows insufficiency of these marginals. Local candidate suspended as primary; D-252 proof-frontier consolidation proposed.


HA-003 / D-252: minimal sufficient one-sided frontier in [proof-frontier-d252.md](proof-frontier-d252.md). Actual fixed-line P and signed microscopic B(t)=(1/(2eps)) int_(-eps)^eps P(t+y/log t)dy, eps=1/6. Independent liminf B/log t>=-1/840 OPEN, sufficient with exact detector margin 173/102060; no requirement of uniform complex block cancellation or Type II in this chain. No implication from averages over macroscopic heights. D-253 source/actual arithmetic compatibility screen proposed only.


HA-003 / D-253: [source compatibility review](proof-frontier-d253-source-review.md) confirms actual log-twist and polynomial-family logarithmic savings from screened pre-cutoff theorems, including spatial-center averaging at each fixed height. Required signed microscopic D-252 liminf >=-1/840 at 3/4 OPEN. Pointwise near-one calibration not fixed-strip control. No new candidate promoted; owner review recommended.


HA-003 / D-254: critical packet prepared, H remains OPEN; same H has conditional moving-boundary consequence, not an independent arithmetic input. Need independent sign-sensitive bound at actual all-height log scale. No new candidate promoted.
