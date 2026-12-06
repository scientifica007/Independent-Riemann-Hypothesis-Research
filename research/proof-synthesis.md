# Creative synthesis register — IRHR
Adopted 2026-11-29 under [charter v0.4](charter.md). Initial entries are retrospective examples and candidate designs at parent 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b. No novelty or RH proof is claimed. See [capabilities](proof-capabilities.md), [missing tools](missing-tools.md), [path atlas](research-paths.md), and [formal register](register.md).

| ID | Components and interface | Intended gain | Evidence / disposition / next test |
|---|---|---|---|
| PS-001 (retrospective) | PC-002 + PC-003 + PC-004: Euler error and exact finite Möbius boundary product feed strict residual | Finite nonvanishing certificate without assuming critical-strip inverse convergence | Retain conditional mechanism (Studies 005–010); global feasibility MT-001/002 open |
| PS-002 (retrospective) | PC-004 + PC-005: positive scaling, decreasing damping and shifted reciprocal | Positive prefix direction via shifted ratio | Scoped universal mechanism obstructed, F-009 / FV-010-09; retain local conditional test |
| PS-003 (retrospective) | PC-002 + PC-007 + PC-008: coarse/fine correlated error using finite budget | Improve certificate coverage at fixed largest cutoff | LIMITED, F-011 / FV-011-04: dominated by ordinary disk; not evidence against all sieves |
| PS-004 (ongoing) | PC-007 + PC-009 + PC-010: multiplicative sieve, midpoint quadrature and second-derivative control | Independent second-order odd-sieve enclosure | Local kernel accepted FV-011-08; global enclosure accepted FV-011-09; test actual coverage against PC-002 and endpoint corrections (MT-003) |
| PS-005 (candidate) | PC-002 + PC-006 + PC-009, compare direct endpoint-corrected ordinary sum with midpoint-derived sieved enclosure | Identify whether extra derivative information is genuinely complementary or obtainable by ordinary correction | No result claimed; design exact comparison after relevant prerequisites accepted; may be redundant with RP-010 |

## New synthesis template
- PS ID/date; related RP, PC, MT IDs; proposed mathematical mechanism (invention, transfer, composition, or reformulation).
- State each component's input, output and assumptions; show domain compatibility and exact interface or identify the unproved bridge.
- Specify the expected new capability, how it differs from the strongest relevant baseline, and the smallest discriminating test.
- Search for circularity, counterexamples, information loss and cases where the claimed advantage disappears.
- Label conjecture, experiment, paper proof and formal acceptance distinctly. Record exact declaration names, source provenance, commit and CI/audit evidence when available.
- Give disposition, scoped limitations, reusable components, and next test or reopening condition. Do not promote a candidate to accepted by documentation alone.

Discovery is free to propose new mechanisms; proof remains rigorous. This registry is not a substitute for research, not a demand to pursue every candidate, and not a complete mathematical dependency graph.

PS-004 review: Exact commit 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b; [run 46207775193](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207775193), job 141174320180. Raw log inspected: Lean 4.19.0, strict build and final explicit audit passed; 258 reports, 129 distinct expected names, no missing, unexpected or disallowed reports. All eight statements and named project/source dependencies reviewed. No nonvanishing assumption in the error theorem. Node.js checkout deprecation is infrastructure-only. Full proof-term extraction outstanding. Charter v0.4 commit acd8ee98bd322f268083f0b5c6f2bbbddd26041c also has a successful run 46208277975 (status checked, not used in place of the exact mathematical audit).
Local and global gain in error order established; comparative gain remains OPEN.

## PS-005 — first constructive test (2026-11-29)
EXPLORING, FV-011-10 PAPER-PROVED. Transfer PC-009's weighted integration by parts and PC-010's second derivative and telescoping to PC-002's ordinary approximation, producing candidate PC-011. Complete multiplicativity (PC-007) cancels the two endpoint corrections and links exact centers and radii (candidate PC-012). Domain sigma>0,s!=1,N>=1. This constructs a stronger baseline rather than asserting novelty. The scaled ordinary radius is smaller by paper algebra but centers differ; actual comparative gain MT-003 remains OPEN. Next discriminating test: rigorous separating point or scoped dominance. No use as verified dependency until gate passes.

PS-005 acceptance of component results: FV-011-13 FORMAL-VERIFIED under the charter v0.4 mathematical acceptance gate: exact commit 9b8d6be1aa32e81ba325c9597d8129a50ee77744, [run 46236424934](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46236424934), job 141263353089. Run metadata and raw logs independently inspected: successful strict build; 280 reports, exactly 140 distinct expected names, two reports per name, no missing/unexpected names or disallowed axioms; strengthened explicit gate printed 140 expected names with no duplicates, missing or unexpected reports. All eleven statements and named source dependencies reviewed in EndpointCorrection.lean: unchanged hypotheses and conclusions, no RH or nonvanishing premise in the global error bound; certificate is conditional, exact algebraic comparison does not establish coverage dominance. Lean 4.19.0 and Mathlib pin retained. Separate complete dependency extraction remains unresolved (_obj reference in audit tool); no independent local build claimed.
PS-005 remains EXPLORING; the intended comparative gain has not been established. No new synthesis claimed.

PS-005 second test (FV-011-14 PAPER-PROVED): PC-008/011/012 yield candidate PC-013; phase-sector redundancy and realized-increment dominance. No sieve-only success in exploratory scan; scalar countermodel prevents global inference from scalar constraints. Next discriminating test after gate: independent oscillatory control outside sector, or rigorous actual separating witness. No mere higher-order escalation.

PS-005: FV-011-14 accepted; phase sector dominance, actual increment criterion, scalar countermodel. FV-011-15 candidate PC-014 preserves signed cross term; exact abstract strict improvement in comparison diagnostic and exploratory scan explains remaining 28 cases. Not new nonvanishing coverage. Next independent kernel-projection test after gate.

PS-005 Part H accepted; finite-center diagnostic only. PS-006 EXPLORING (RP-011, PC-015 candidate): combine PC-009 weighted kernel, PC-010 derivative, PC-011 endpoint telescope; integrate constant kernel component exactly instead of discarding its phase. Same order; nested half-radius disk and candidate actual extra coverage at equal cutoff. Pending strict gate and rigorous witness. MT-001/002/003/004 remain open at global level.

PS-007 (pending): replace pointwise-minimax recentering by mean cancellation and weighted integration by parts; reuse finite telescoping and limit gate. See Study 011 J.

PS-008 pending: antisymmetry + weighted integration by parts + finite telescoping + same-center min radius. See Study 011 K. No RH claim.

PS-009 pending: reverse magnitude comparison (finite sum integral envelope + two analytic radii + normalized scalar threshold); MT-001/002 remain open. See Part L.

PS-009 component gate accepted FV-011-22; full linkage pending FV-011-23, Study 011 M.

PS-009 full linkage FORMAL-VERIFIED FV-011-24. PS-010 pending: local log linearization + finite geometric model + explicit quadratic pointwise budget + hybrid tail recentering. See Study 011 N. Analytic linkage pending.

PS-010 generic interface accepted FV-011-25. FV-011-26 actual analytic linkage pending; Study 011 O. Full-center block decomposition separate.

PS-010 analytic block linkage FORMAL-VERIFIED FV-011-27. PS-011 pending: exact partition + phase-preserving closed forms + additive residual budget + hybrid tail, Study 011 P. No RH bridge.

PS-011 partition interface accepted. PS-012 pending: fourth kernel + midpoint constant split + exact derivative telescoping + same-center triangle displacement. Part Q.

D-030: prioritize a genuine arithmetic/analytic interface (MT-001/002/004) over further constant-factor radius refinement. Study 012 probes hyperbolic convolution, dyadic pole cancellation and correlated Möbius residual.

PS-012 candidate: accepted finite Möbius divisor cancellation + hyperbolic cutoff + dyadic elimination of common analytic pole + independent correlation estimate (missing). Study 012; exact finite core and algebra pending, analytic linkage paper-only. No global separation established.

PS-012 update: finite hyperbolic core accepted. FV-012-04 actual analytic algebra pending; paper bridge to centered arithmetic parity kernel with Mellin functional killing constants. This identifies independent object but provides no global lower bound.

PS-012 update: FV-012-04 actual algebra accepted. Global uniform centered sup interface fails by paper CRT obstruction and PNT. Need localized weighted information; do not use global sup as sufficient research target. FV-012-05 pending formal finite core.

PS-012 update: CRT obstruction accepted. Local arithmetic identity plus anchored Mellin functional replaces global pointwise bound; required independent control of weighted primitives still absent. FV-012-06 pending.

PS-012: local pointwise bound equivalent to Mertens growth via two scale recursions (paper), formal discrete transfer pending FV-012-07. Need independently justified weighted signed bound or retire route; no weaker sufficient assumption yet.


PS-012 suspended D-036: overlap recovers H differences; full residual recurrence plus eta and Abel summation diagnoses Mertens strength. Preserve useful exact identities. PS-013 candidate: theta-kernel Fourier correlation plus theta-specific differential/arithmetic structure; positivity alone fails explicit Gaussian mixture test. No actual separation bound.


PS-013 013A: classical theta modularity + Mellin differentiation + log-mixture curvature/variance + first-term dominance -> quantitative actual theta curvature on paper. General strong-log-concavity countermodel blocks shortcut. Need theta-specific signed Fourier correlation estimate; no nonvanishing result.


PS-013 updated 013B: curvature slack + rapid Fourier decay + two independent frequency-shifted channels + determinant cancellation + log-curvature stability -> scoped countermodel preserving actual advertised profile. Geometry-only criterion obstructed; retain exact theta arithmetic/modular structure for new tests. No nonvanishing proof.


PS-013 013C: exact modular identity + arithmetic tail slope sign + integration by parts -> obstruction to fixed reflected theta truncation. Preserve modularity before taking high-frequency limit. No actual Xi nonvanishing mechanism.


PS-013 013D: arithmetic dilation cancellation + weighted derivative convergence + symmetric dyadic correction -> smooth approximation of B and nonvanishing multiplier relative to Xi. Classical eta interpretation; does not supply independent RH criterion. Need frequency-relative arithmetic mechanism.


PS-013 013E: phase geometry of actual adjacent eta pairs gives growing absolute mass; bounded primitive of alternating tail phases plus finite time mean square gives bounded signed mean square. Positive-density ratio obstruction shows a uniform all-pair cone cannot work. Search for cancellation-aware relative arithmetic mechanisms instead; no separation proof.


PS-013 013F: exact pair integral enables tail blocks of bounded length to be individually coherent but their global sum still cancels. Quantitative block mass lower bound plus mean square excludes uniform positive ratio at subcritical cap. Need independent signed correlation instead of larger cone budgets. RH OPEN.


PS-013 013G: exact multiplicative coefficient decomposition detects sharp dyadic mean-square inversion floor. Separate known eta factor from actual zeta obstruction; avoid mistaking mean-square success for pointwise nonvanishing. No independent RH bridge.


PS-014: shift from eliminating candidate sufficient conditions to directly constraining a hypothetical zero. Calibrate actual zeta via classical positive zero-imprint budget. Localized signed arithmetic detector with independently bounded background is next missing interface. Published zero-free bounds are comparator, no new region claimed.


PS-014 014B: combine reflected-zero pairing with normalized two-anchor subtraction, independent arithmetic evaluation, and positive-kernel tail comparison. Exact quartic pair tail and actual conservative region improvement over project baseline, not published baseline. Local population remains logarithmic, requiring horizontal sensitivity.


PS-014 014C: combine classical finite-radius Jensen, exact disk geometry excluding critical-line zeros, finite EM arithmetic and interval arc upper bound. Demonstrated actual finite exclusion without zero data. Distinguish from global BSY equivalence and from uniform high-height proof. No new zero-free region in literature.


PS-014 014D: combine safe-center inverse Euler arithmetic, local Taylor convolution, high-order maximum-modulus bound and independent EM coefficient enclosure. Actual zero implies explicit large finite moment norm at logarithmic order. Bounded local certificate passes; high-height arithmetic input missing. No new asymptotic region.

PS-015 014E: combine actual zero-imprint inequality with classical zero-free disk logarithm and Cauchy estimates to recover exact asymptotic slope. Diagnostic of circularity, not a new independent input. Reciprocal/log derivative germs triangularly equivalent.

PS-016 014F: combine analytic identity/reflection, Fourier support, Jensen and unconditional distinct simple-zero density; exact suppression yields quantitative normalization/bandwidth tradeoff. Finite interpolation demonstrates scope; no independent prime-side contradiction.

PS-017 014G: combine gap test, cosh response and exact gamma spectral representation; independent total cancellation but no isolated signed background. Negative-part mass and periodic ambiguity clarify limits.

PS-018 014H: quadratic reflection yields negative target direction; frequency differences activate actual primes, but Plancherel localization gives unconditional dominant archimedean term in slowly growing bands. Next test genuine competing signed prime information or independent remainder.


PS-019 014I-J: combine reflection parity, separated frequency packets, zero counting, exact explicit formula and elementary arithmetic mean-square. Real-zero background bounded independently even with large separation, target grows exponentially; remaining actual compensation is signed prime anomaly or off-line cluster. No general exclusion; gate on independent pointwise control.


PS-020 014K: combine local rightmost ascent via classical density, normalized multiple packet separations, phase averaging, prime high moments with discrete sampling. Joint annulus constraint beyond single detector; exceptional ordinates and near-maximal clusters remain.


PS-021 014L: cross-Parseval + finite grid truncation + packet reciprocal-spacing sample gives scoped countermodel to phase-only compensation exclusion and identifies a model-specific resolving scale. Reopen with arithmetic discrimination, not more low-band tests.


PS-022 014M: complex cross-packet prime isolation + exact lattice cross-Parseval + derivative-weighted comparison gives genuine arithmetic discrimination of ideal models. Same trace constraint on both real/off-line grids, so no off-line-specific contradiction. D-060.


PS-023 014N: inverse-cosh arithmetic modulation + contour shift + unit-mass centroid sampling gives simultaneous approximate full-band actual-arithmetic compatibility with displaced pairs below c loglog T, c<4. No actual-zero inference. D-063.

PS-024 017G/H (D-195/196): Mellin smoothing enlarges actual Euler removal; compose finite multiplicative operator bound with a short-index Gram estimate and a high-decay compact height weight to control near and far signed interactions even with superpolynomial residual length. Explicit macroscopic localization succeeds, but high frequencies and shrinking-scale zero structure remain unresolved. No pointwise exclusion or formal acceptance.

PS-025 017I/J (D-197/198): combine two unweighted prefix/tail regimes BEFORE exact divisor summation to optimize d^-a budget; obtain sub-T approximation at larger intermediate cutoff and actual high-tail elimination. Compose with signed compressed test class and discriminate via fixed-low-prime-phase Haar selection plus independent high-prime polygon closure; exact in-band zero in relaxed model rules out sufficiency of this composition without new actual-orbit information. Retain auxiliaries, suspend primary signed compressed route. No pointwise exclusion or formal acceptance.

PS-026 018A/B (D-199/200): combine 017I interpolated divisor approximation on a fixed left margin with strip harmonic-measure signed transfer, exact compact ratio bandwidth and positive-energy maximal cutoff; Mobius inversion removes nonprimitive aggregate and elementary summation removes short gaps. Actual coprime moderate-gap remainder is the concrete signed pointwise obligation. Short-resonator energy check decays but not local. No pointwise exclusion or formal acceptance.

PS-027 018C/D (D-201/202): compose truncated exact Mobius sieve with weighted divisor tail, exact primitive CRT and classical second derivative estimate to remove actual moderate gaps; diagnose uniform target by gcd convolution equivalence and Fourier reproduction of prime-only blocks. Concrete cancellation but remaining long-gap and short-prime barriers; primary route suspended, auxiliaries retained.

PS-028 019A/B (D-203/204): compose variable-cutoff interpolated divisor approximation, Cauchy differentiation, finite log-divisor identity and absolute proper-power absorption; actual horizontal ODE with independent power error and large-first-prime forcing. First-crossing adaptive cutoff preserves integrating-factor stability and yields a quantified negative-prefix alternative plus signed forcing. Neither alternative excluded; no pointwise exclusion or formal acceptance.

PS-029 019C/D (D-205/206): compose variable-length ODE errors at two cutoffs to cancel actual high-product tail with strict integrating-factor margin, extend absorbed primes and apply actual Vaughan/second derivative Type-I and large-first-factor estimates to upper-prime forcing. Exact finite Euler-factor identity diagnoses stable signed-margin equivalence; lower-prime and actual Type-II/prefix obstacles persist. Suspend primary scalar differential route; no pointwise exclusion or formal acceptance.

PS-030 020A/B (D-207/208): compose 014K rightmost selection, shrinking local log-zeta/three-circles anchor, subharmonic rectangle, Cauchy and variable-cutoff 019A/C approximation; derive growing-order nonflatness. Jensen/Harnack finite disk factors plus averaged logarithmic radial distances avoid N log N loss, yield one subpower contour for all actual approximants and individual proximity without matching. Reflection is dependent. Independent arithmetic exclusion OPEN; auxiliary diagnostic, no new zero-free region or formal acceptance.

PS-031 020C/D (D-209/210): compose common contour with argument-principle power sums, reverse root polynomial and exact monomial insertion to control packet coefficient movement without individual root matching. Actual odd-integer first-derivative summation proves sharp small-diameter cancellation despite large total variation. This diagnoses the specific persistence/variation idea, not all local analytic methods. No independent exclusion or formal acceptance.

PS-032 HA-002 D-211/212: retrospective scoped dependency review and pre-cutoff heat-flow source screen; compose 014K/015I actual selected rightmost zero reference with Polymath 2019 simple-root velocity formula and elementary Poisson comparison. Initial upper root velocity <=-(1/12+o(1))log t, toward real axis. No finite-time estimate, no independent contradiction or formal acceptance; no new primary route.

PS-033 021A/B D-213/214: compose actual theta kernel forward/inverse Gaussian, Stirling and piecewise convexity completion of square to prove uniform shrinking-time clearing; use forward growth/anchor, hypothetical evolved disk logarithm, contraction saddle and independently controlled connectors/tails to prove early regional persistence at ANY initial zero in beta>=3/4. Argument principle forces an intervening boundary event, not an exclusion. No formal acceptance or new zero-free region for zeta.

PS-034 021C/D (D-215/216): compose locally rightmost log control with reflection/subharmonic growth profile and complex Gaussian saddle to obtain actual moving front and earlier left-cap boundary event. Exact symmetric cosh model attains front and exit with compatible local reference, not actual zeta or global sparsity. Diagnose local-boundary-exit sufficiency, retain auxiliaries and suspend specific primary strategy pending independent global/actual input. No formal acceptance or original-zeta exclusion.


PS-035 021E/F (D-217/218): compose polynomial heat conjugation, local expansion, Rouche and factored quotient bounds to diagnose bare density plus heat profile insufficiency. Compare actual xi with symmetric rational finite-divisor surgery; combine asymptotic Dirichlet normalization and Hadamard to rule out finite changes within the normalized class. This is a comparative rigidity, not actual zero-conditioned sign or lower bound; infinite compensation OPEN. No formal acceptance or original-zeta exclusion.


PS-036 021G/H (D-219/220): compose signed divisor cancellation, Poisson mean bound, absolutely convergent Dirichlet Fourier extraction and smoothed explicit-formula identity for quantitative comparative rigidity. Combine with actual Ingham and paired Hadamard product to project the entire selected sparse sector; show arithmetic inadmissibility if nonempty and vanishing average residual. Independent actual local discriminator OPEN; no formal acceptance.


PS-037 021I/J (D-221/222): compose actual Dirichlet Fourier extraction and finite differences of log n for quantitative recurrence obstruction, then Euler summation/pole cancellation/Gaussian three-lines/Rouche for shorter sufficient transfer window. Ingham conditional rarity and finite phase torus recurrence diagnose the fixed-vs-shrinking tolerance gap. No independent short-window recurrence abundance or original-zeta exclusion.


PS-038 021K/L (D-223/224): compose actual simple pole with truncated Euler summation and Gaussian three-lines to rule out 021J's premise independently; use pre-cutoff Ford near-one growth and strip Poisson lower harmonic measure to strengthen to every fixed right segment. Distinguish impossible specific recurrence premise from general zero-contour recurrence. No actual zero exclusion or formal acceptance.


HA-003 / D-226: compose 014K local selection and extended 020A logarithm budget with averaged Perron (nearly sharp cutoff, small rectangle contour errors) to estimate actual prime prefixes pointwise at beta+2r and approximate further finite Euler-removed value for polynomial cutoff. Cauchy plus 019C then removes right-region forcing; instability/remaining signed integral localized. Conditional actual-zeta paper-level estimate, not a new exclusion. Boundary-layer and subpower cases OPEN; prior suspensions remain.


HA-003 / D-227: local Euler-anchored finite contour and positive Fourier kernel turn smoothed actual prime-log polynomial into local mean of log|zeta| even on sigma=beta (integrable singularities). Sliding 020A/B factorization bounds negative mean via actual logarithmic cluster potential; weighted 019C absorbed-error budget unchanged and D-226 partial summation gives smooth endpoint anchor. Necessary disjunction stable smooth boundary-layer forcing versus large local zero concentration. No exclusion, no sharp-cutoff equivalence or new primary route.


HA-003 / D-228: two-sided disk-factor bounds and positive convolution yield actual cluster cost equal to negative smoothed prime log and negative log modulus at microscopic right point up to O(rL). Sup smooth integrating factor attained at rho up to same log error. Explicit T-dependent simple-zero polynomial with nonnegative coefficients fits specified local geometry but exceeds cluster threshold, proving scope limitation; actual coefficients and global zeta structure not preserved. Retain finite arithmetic interface, suspend geometry-only refinements; no new exclusion.


HA-003 / D-229: high W transfers to actual microscopic D_X disk norm; average Lagrange interpolation at disjoint actual log n nodes gives dual lower bound for absolute coefficient budget of polynomial-norm normalized extraction. Scoped obstruction, not a signed estimate or RH exclusion. Retain auxiliary results; no primary promotion.


HA-003 / D-230: exact actual Mobius truncation plus proved smooth Poisson stationary phase yields signed dual medium rough-block identity with power-small error, then exact rational-frequency regrouping. Dual weight changes to 1-sigma; audited separate estimates give the same direct scale and do not exclude compensation. Auxiliary transform, no independent signed aggregate estimate, no new zero exclusion or primary promotion.


HA-003 / D-231: actual Ford near-one growth and Euler inverse anchor bound local Jensen counts, then rightmost-scaled log disks and subharmonic barrier give sharper small-scale counts; integration excludes D-227 smooth instability on a triple-logarithmic near-one subrange. This is a partial branch elimination, not exclusion of actual zeros or the fixed substrip. Stable weighted forcing, actual signed aggregate, and global discriminator OPEN.


HA-003 / D-232: exact signed finite mollifier cancels first coefficients, Gaussian multiplier suppresses remaining absolute tail, sliding rightmost growth controls exterior to |v|<=4delta, actual approximation preserves mean 1+o(1). Vertical T^(-o(1)) lower bound at selected beta, not at microscopic point or across entire layer. Literature access and statement limits recorded; both actual exclusion branches remain unresolved outside D-231's partial result.


HA-003 / D-233: signed Mellin shift bounds long smooth finite Mobius mollifier on actual selected boundary; exact coefficient gap and positive sinc-power bandlimited kernel remove every nonconstant frequency, with tail controlled by selected local growth. Vertical lower bound exp(-O(delta^(3/2)rL)) on half-length K delta r. Retain auxiliary capability; not a microscopic lower bound or exclusion of stable forcing/actual zeros.


HA-003 / D-234: Gamma Mellin decay extends signed smooth Mobius bound to very long exponential cutoff; residue at w=0 gives right-region inverse approximation, while D-228 high cluster forces its failure at microscopic point throughout stated superpolynomial cutoff range. Direct multiplication of scalar forcing adds uncontrolled term, not independent exclusion. Auxiliary limitation only; prior gates unchanged.


HA-003-R1 / D-235: review maps independent 017I/019A/C approximation and conditional 014K/020A/B geometry as shared dependencies, not independent evidence from all derived witnesses. D-226 proper-power tail completed; combined existing vertical/microscopic conclusions do not exclude high W. Checked-paper disposition unchanged, full source/expert proof audit incomplete. RH OPEN.


HA-003 / D-236: actual two-variable signed log-phase Fourier separation controls sharp hyperbolic tails, and finite coprimality inversion transfers the power-small error to primitive rational products. Unconditional arithmetic truncation (given audited inputs), derived zero-conditioned correlation not independent exclusion. R1 source limitations and all prior gates retained.


HA-003 / D-237: repeated exact differences of actual log phase followed by second derivative test and gcd inversion give pointwise harmonic cancellation and elementary Fejer discrepancy, not height averages. Independently remove balanced medium primitive sector near one; no global signed margin or zero exclusion. Auxiliary only, prior gates retained.


HA-003 / D-238: fixed-order log-phase differencing selected by block exponent and exact gcd inversion with a clipped long inner variable eliminate all fixed polynomially long primitive sectors near one. Ordinary short approximation shares the same cancellation input; derived short-square witness is not independent exclusion. Retain auxiliary estimates and stop parameter-only refinement.


HA-003 / D-239: combine positive finite prime weights with exact reduced rational diagonal factorization, Poisson kernel positivity and elementary integer-frequency separation; an actual signed constant-scale small-value witness refutes the uniform fixed-margin proposal, including variable growing X<=sqrt T. Ordinary diagonal shares the same weight, not independent exclusion. No zero-conditioned discriminator yet.


HA-003 / D-240: compose D-239 finite prime weight, 017C disjoint support, sharp cutoff-tail coefficient control, holomorphic submean, actual low-prime mismatch constraint, and D-238 fixed-a ordinary approximation. Obtain simultaneous actual small-value packet and local nonvanishing at the SAME height. New local comparison, no independent selected-zero exclusion. Stop generic weighted-profile extension.


HA-003 / D-241: compose D-238 log-phase cancellation and 019A weighted Mobius divisor budget to delete actual long rough cofactors independently, then exact rectangular factorization and D-227/D-231 stricter stability. Scope distinction between zero-conditioned derivative and integrated forcing; no new independent strict margin. Evidence timing corrections recorded in HA-003 section 21.


HA-003 / D-242: combine D-241 rough cofactor approximation, fixed smooth plateau, signed-kernel absolute local log control, D-231 and D-226 complex right convolution/Cauchy. Stable largest-prime integrated localization, not merely at the zero. Remaining weighted Type-II gate unchanged. Pragmatic suspension of further primary scalar refinements; cumulative review recommended.


HA-003-R2 / D-243: cumulative dependency and inference audit: no incompatible joint constraint found; exact gcd family relation links primitive and ordinary squares, D-239/240 witnesses not selected zeros, D-242 stability not signed exclusion. Retain scopes and suspensions; actual offline script/log evidence.


HA-003 / D-244: pre-cutoff actual prime twist source screen (log saving insufficient), then finite unit-orbit projection + actual Hurwitz residue coefficients + classical functional equation + compatible modulus maps + large-modulus Euler tail. Exact separation and total-energy limitation, not independent zero exclusion. No promotion; reproducible finite checks retained.


HA-003 / D-245: finite sum/product fiber geometry + D-244 actual Hurwitz recurrence + absolutely convergent zeta(2s) gives independent signed nonlinear trace. Explicit zero-sector upper-half correction preserves exact prefix and robust joint invariants. Scoped comparison, not an actual zeta model or coherent all-modulus counterexample. Stop primary bounded-norm quadratic refinements; reproducible exact finite evidence retained.


HA-003 / D-246: compose D-244 sector intertwiners with divisibility restriction, coefficient recovery, all-modulus norm estimate and symmetric polynomial multiplier. Coherent zero-sector comparison H, exact minimum l1/l2 correction and pole-preserving comparison W. Neither satisfies full actual Dirichlet normalization; no new exclusion. Stop residue-transform primary refinement; retain scoped limitations and independent arithmetic inputs.


HA-003 / D-247: compose exact additive convolution, Plancherel and D-178 exponent pair/elementary second derivative with actual Lambda square mass. New mixed-phase standalone bound and sum/difference mask stability; extra damping enables absolute saving. Rademacher pairing yields critical-scale generic coefficient limitation. No transfer to separable phase; retain auxiliary, seek actual arithmetic-specific gain.


HA-003 / D-248: D-247 transfer plus proper-power support gives uniform pointwise deletion; unique factorization and reciprocal-level inversion with Fejer/second derivative yield exact prime frequency structure and actual height mean-square estimate. Weighted Rademacher lower bound limits support-only approaches. No actual selected-height exclusion, retain auxiliary and stop undamped primary candidate.


HA-003 / D-249: logarithmic difference second derivative + simultaneous prime divisibility + explicitly derived Selberg quadratic minimizer + Fejer arc majorant gives pointwise upper-bound angular measure for actual Lambda pairs. Positive density comparison shows insufficiency for D-173 signed gate. Retain auxiliary, recommend tool-phase strategic review.


HA-003 / D-250: retain D-247–249 scoped tools and suspensions; elementary local polynomial-phase reduction at L=N^2/3 with global ordinary baseline and actual centered-prime coefficients yields new standalone proof gate, not a cancellation estimate. Explicit curvature baseline and parity obstruction. No zero exclusion or FV promotion; D-251 subject to approval.


HA-003 / D-251: actual coefficient separation and signed local periodic sums give exact local residue-mean interface, not actual centered-prime cancellation. Finite nonnegative comparison retains true local prime masses on each class yet has order-N aggregate signed correlation. No exclusion; maintain scoped suspensions, recommend reviewable minimal one-sided frontier.


HA-003 / D-252: [minimal one-sided proof frontier](proof-frontier-d252.md) composes 014K selection, 015I actual right reference and pair comparison, 015A explicit formula, 015D fixed-line transfer. New fixed sinc taper yields signed microscopic height average with retained strict margin; arithmetic lower bound OPEN. Stronger D-173 gates optional; D-247–251 auxiliary not prerequisites. No formal promotion.


HA-003 / D-253: exact screened 2023 prime lemma controls the D-252 tapered statistic on shrinking near-one width for fixed K, not at 3/4. 2019/2026 inverse results compatible with actual local log-Taylor families under explicit length/exception qualifications; global signed log saving inadequate. D-252 implication retained, no additional exclusionary dependency.


HA-003 / D-254: [critical review packet](proof-frontier-d254-review-packet.md). D252 chain retained after scoped internal review; capped damping d=max(delta,1/4) and fixed-threshold ascent give conditional shrinking left buffer with strict margin, same arithmetic H. No unconditional exclusion or external review.
