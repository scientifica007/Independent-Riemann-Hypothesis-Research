# Study 017 — Small Euler-factor removal and local rough-residual energy
2026-12-05. RP-016 continuation after D-188. Compare remaining avenues: 014 inverse/logarithmic-order moments remain blocked on independent signed arithmetic, Weil packet tests on compensation, 015 actual signed prime trace on pointwise cancellation, 016 phase compression on separation. Retain all scoped results and suspensions. Test an actual-zeta mechanism, not an additional free-phase model or detector optimization. No change to research priorities, toolchain or trust boundary.

## 017A — Uniform rough-polynomial approximation with a larger small-prime cutoff (PAPER-PROVED)
Let T tend to infinity, X=T^(5/8), L=log T, z=L^2 log L, Q=prod_(p<=z)p. Define E_z(s)=prod_(p<=z)(1-p^-s)=sum_(d|Q)mu(d)d^-s. The factors are nonzero in Re s>0. Put sigma0=3/4-1/4096. We prove uniformly in sigma0<=sigma=Re s<=2 and T/2<=v=Im s<=3T:
 zeta(s) E_z(s) = sum_(n<=X,gcd(n,Q)=1)n^-s + O(T^-1/4096).
This is independent of all zero assumptions, using the audited classical Bourgain exponent pair D-178 and exact divisor algebra.

Let D_u(s)=sum_(1<=n<=u)n^-s for real u>=0 (zero if u<1). The proof of 016E works with the fixed cutoff X and v in [T/2,3T]: its Euler truncation Z=T^(3/2), exponent pair and ordinary second derivative estimates are uniform when v is comparable to T. Thus zeta(s)=D_X(s)+O(T^-1/2048). The exact expansion of the desired rough polynomial is
 B_X(s)=sum_(d|Q) mu(d)d^-s D_(X/d)(s).
For each d<=X, split (X/d,X] into clipped dyadic blocks. With kappa=13/84+1/2688, the audited exponent pair on log phase gives prefix O(T^kappa sqrt H) at block H (all scales <=X<<T); Abel summation gives O(T^kappa H^(1/2-sigma)). Summing geometrically, uniformly as sigma>=sigma0>1/2, yields
 |D_X-D_(X/d)| << T^kappa (X/d)^(1/2-sigma).
If d>X, D_(X/d)=0 and |D_X|<<T^kappa by the same geometric sum from scale 1 (plus n=1); the displayed bound still holds because (X/d)^(1/2-sigma)>=1. Thus absolute summation over every divisor, no cancellation of Mobius signs assumed, gives
 |E_z D_X-B_X| << T^kappa X^(1/2-sigma) sum_(d|Q)d^-1/2.
Crucially Q need not be small: only its weighted divisor mass enters. By Chebyshev pi(x)<<x/log x and partial summation,
 log(sum_(d|Q)d^-1/2)=sum_(p<=z)log(1+p^-1/2)<=sum_(p<=z)p^-1/2<<sqrt z/log z=o(log T),
 because z=(log T)^2 log log T. Therefore sum_(d|Q)d^-1/2=T^o(1). Also |E_z(s)|<=prod_(p<=z)(1+p^-sigma)<=sum_(d|Q)d^-1/2=T^o(1). At sigma0 the exponent of T^kappa X^(1/2-sigma) is -1/672+1/2688+5/(8*4096)<-1/2048. Both losses can be absorbed in the strict margins, yielding the claimed O(T^-1/4096). Constants uniform in the specified ranges; no claim of an effective useful finite threshold.

Define actual analytic residual G_z(s)=zeta(s)E_z(s)-1 and polynomial residual A_sigma(v)=sum_(1<n<=X,gcd(n,Q)=1)n^-sigma-iv. Then G_z(s)=A_sigma(v)+O(T^-1/4096). At every hypothetical zero beta+it with beta>=3/4,t in [T,2T], G_z=-1 exactly, hence A_beta(t)=-1+O(T^-1/4096). No local-rightmost selection is necessary. This eliminates the low prime factors at a cutoff slightly larger than log^2 T; does not eliminate the remaining rough terms, which include both primes and composites. No new zero-free region.

## 017B — Necessary local energy of the rough residual (PAPER-PROVED)
Fix beta in [3/4,1], X,z as in 017A and A(v)=A_beta(v). Its angular frequencies are log n in [0,log X] subset [0,L]. To make a local estimate without assuming a pointwise derivative bound, let N=ceil L and let g be the convolution on the frequency line of 1_[-2L,2L] with N probability box densities (N/(2L))1_[-L/N,L/N]. It is between 0 and 1, equal to 1 on [-L,L], supported in [-3L,3L]. With k(u)=(1/(2pi)) integral g(xi)e^(iu xi) dxi, convolution gives
 k(u)=sin(2Lu)/(pi u) * [sin(Lu/N)/(Lu/N)]^N
 (continuous value at 0). Fourier inversion gives A(t)=integral_R k(u) A(t+u)du. Plancherel yields integral |k|^2=(1/(2pi)) integral |g|^2<=3L/pi. For |u|>=16 and L>=1, N/L<=2, so |k(u)|<=1/(pi |u|)*(2/|u|)^N; its outer L1 norm is <=2*8^-N/(pi N). Uniform absolute polynomial bound |A(v)|<=sum_(n<=X)n^-3/4<<X^1/4 implies tail reproduction error o(1) for every t, since 8^-N<=T^-log 8. In particular at a zero as above, |A(t)|=1+o(1), so |integral_(-16)^16 k(u)A(t+u)du|>=1/2 eventually. Cauchy-Schwarz proves
 integral_(t-16)^(t+16)|A(v)|^2 dv >= pi/(12 L).
The uniform 017A error on this interval is O(T^-1/4096), hence its L2 norm is o(L^-1/2). Triangle inequality transfers the lower bound to G_z, e.g. for large T,
 integral_(t-16)^(t+16)|G_z(beta+iv)|^2 dv >= pi/(48 log T).
The constant 16 is a convenient fixed width, not optimized. This is a pointwise necessary energy constraint at an actual zero, not a bound on the count of zeros or a new nonvanishing criterion claimed proved.

## 017C — Independent exact-factorization averaged energy and the local gap (PAPER-PROVED)
For beta in [3/4,1] the diagonal energy of the rough residual is
 B=sum_(1<n<=X,gcd(n,Q)=1)n^-2beta
 <=prod_(p>z)(1-p^-2beta)^-1-1
 <<sum_(p>z)p^-3/2 << z^-1/2/log z
 <<1/[log T (log log T)^(3/2)].
For the product bound use -log(1-u)<<u for u<=1/2 and exp(x)-1<<x for x small; the tail prime sum follows from Chebyshev and partial summation. This is smaller than the scale 1/log T in 017B, but is a coefficient energy, not yet a bound on any specified local interval.

Test a weight that can depend on all removed small-prime phases through a short smooth-number polynomial. Let R(v)=sum_(a<=M,a z-smooth)c_a a^-iv be arbitrary nonzero, M<=T^1/4 (z-smooth means every prime divisor <=z; includes 1). Let psi>=0 be fixed C_c^infty((1,2)), integral 1, and <F>_T=(1/T) integral psi(v/T)F(v)dv. For any ordinary Dirichlet polynomial P length <=T^7/8, smooth height integration gives
 <|P|^2>_T=(1+O_psi(T^-1)) sum |coefficients|^2.
Indeed off-diagonal log frequency spacing >=1/T^7/8, repeated integration by parts (J=32) gives per-pair O_psi(T^-4); Cauchy-Schwarz on coefficient sum costs at most T^7/8, more than sufficient. Uniform over all coefficients.
Each index m in R A has a unique decomposition m=a n with a z-smooth and n z-rough; the maximal z-smooth factor is exactly a. Hence there are no product coefficient collisions between different (a,n), and its exact coefficient square sum is (sum|c_a|^2)B. Product length <=M X<=T^7/8. Consequently
 <|RA|^2>_T <= (1+O(T^-1)) B <|R|^2>_T
 (constant in O may change). The normalized weighted L2 norm of G_z differs from that of A by at most O(T^-1/4096) by 017A. Squaring yields
 <|R|^2 |G_z(beta+iv)|^2>_T / <|R|^2>_T
 << 1/[log T (log log T)^(3/2)].
In particular unweighted global mean is bounded at this scale (R=1). The arithmetic factorization argument gives uniformity even for coefficients chosen after a hypothetical zero is specified; unlike 016H's general resonator bound, it uses exactly disjoint small/large prime supports and a vanishing coefficient energy. No claim that arbitrary functions of all small-prime phases have this property; the polynomial length restriction is essential to the proof.

The 017B local integral has width 32, while 017C is a normalized global weighted average over [T,2T]. Comparing the scales does NOT exclude an individual zero. Pointwise |R|^2<=M sum|c_a|^2, so normalized weight on any fixed-width window inside [T,2T] is <=O_psi(M/T)=O(T^-3/4). This upper bound is much smaller than the proved average bound; it does not force substantial weight on the required local energy. No lower bound on weight at a selected zero is obtained. In particular an actual independent local upper estimate
 sup_(t in [T,2T], beta in [3/4,1]) integral_(t-16)^(t+16)|G_z(beta+iv)|^2 dv=o(1/log T)
 would suffice for exclusion by 017B, but is OPEN. This is not asserted necessary. Do not turn this result into another generic density or moment program. Next test whether the exact rough factorization enables an independent local estimate; stop if the method only gives weighted rarity or reproduces the prior convolution barrier.

## Disposition and provenance
All statements paper-proved with classical Euler summation, audited Bourgain 015J/D-178, elementary sieve algebra, Chebyshev prime bounds, Fourier inversion/Plancherel and Cauchy-Schwarz. No new external source required; no historical novelty claim. No numerical experiment, formal verification or independent expert review in this checkpoint. The Graham-Kolesnik source remains important but nonblocking. No new zero exclusion, RP-016 EXPLORING, M2, 718 accepted, FV-014-42 archive COMPLETE, RH OPEN. No changes to Lean, workflows, local verification or verification assurance.


D-189 (2026-12-05): Open study 017 within unchanged RP-016. Compare 014 inverse/Weil, 015 trace/correlation and 016 compression routes; retain their scoped suspensions and capabilities. 017A PAPER-PROVED uniform actual rough-polynomial approximation after removing small Euler factors. Fix T large, X=T^(5/8), z=(log T)^2 log log T, Q=prod_(p<=z)p, E_z(s)=prod_(p<=z)(1-p^-s), sigma0=3/4-1/4096. Uniformly sigma0<=Re s<=2 and T/2<=Im s<=3T, zeta(s)E_z(s)=sum_(n<=X,gcd(n,Q)=1)n^-s+O(T^-1/4096). Use 016E/D-178 (same proof uniform v comparable to T), finite exact divisor expansion and prefix exponent pair with kappa=13/84+1/2688. For d<=X, bound D_X-D_(X/d) by O(T^kappa (X/d)^(1/2-sigma)), for d>X use D_(X/d)=0, D_X=O(T^kappa), also bounded by same expression. Thus total truncation discrepancy O(T^kappa X^(1/2-sigma) sum_(d|Q)d^-1/2). Chebyshev/partial summation give log sum_(d|Q)d^-1/2<=sum_(p<=z)p^-1/2=O(sqrt z/log z)=o(log T). Likewise |E_z|<=T^o(1). Power margins absorb these losses. Q itself is huge and not bounded by a small power of T; only the weighted divisor mass is used. No unproved cancellation of Mobius signs. Actual zero forces rough residual =-1+O(T^-1/4096). No zero exclusion.

D-190 (2026-12-05): 017B PAPER-PROVED local energy requirement for actual rough residual G_z(s)=zeta(s)E_z(s)-1, and 017C PAPER-PROVED independent averaged arithmetic control. At a zero beta+it, beta in [3/4,1], t in [T,2T], freeze X,z and apply exact band-limited reproduction to A(v)=sum_(1<n<=X,gcd(n,Q)=1)n^-beta-iv. For L=log T,N=ceil L, frequency cutoff 1_[-2L,2L] convolved with N normalized boxes [-L/N,L/N] equals 1 on [-L,L] and is supported [-3L,3L]. Inverse k(u)=sin(2Lu)/(pi u)*(sin(Lu/N)/(Lu/N))^N has squared L2 norm <=3L/pi and tail L1 beyond |u|=16 O(8^-N/N). Absolute polynomial size O(X^(1/4)) and A(t)=-1+o(1) imply integral_(t-16)^(t+16)|A(v)|^2 dv>>1/log T by reproduction and Cauchy-Schwarz; 017A transfers it to actual G_z. Separately the coefficient energy B=sum_(1<n<=X,gcd(n,Q)=1)n^-2beta<=prod_(p>z)(1-p^-2beta)^-1-1<<1/(sqrt z log z)<<1/[log T (log log T)^(3/2)] by Chebyshev and partial summation. For every arbitrary nonzero polynomial R(v)=sum_(a<=T^1/4, all prime factors <=z)c_a a^-iv, unique smooth/rough factorization makes exact product coefficient energy (sum|c_a|^2)B. Smooth height average of |RA|^2 has this diagonal up to relative O(T^-1), since product length <=T^7/8 and Fourier decay (e.g. J=32) controls off-diagonals uniformly. Same for R. Hence normalized weighted mean of |G_z(beta+iv)|^2<<1/[log T (log log T)^(3/2)] after uniform error transfer. This is a strong exact factorization-based averaged bound, not a local bound at an individual zero. Short resonators still have mass on any fixed-length window <=O(T^-3/4), so global average cannot contradict the local energy requirement. No assumption of locally rightmost needed.

D-191 (2026-12-05): 017 discriminating disposition. The weighted divisor estimate in 017A is a new use of the existing exponent-pair input and exact small-prime Euler factors, not another detector constant or phase model. Its local energy requirement and averaged estimate are both paper-level. Actual uniform local upper bound integral_(t-16)^(t+16)|G_z(beta+iv)|^2 dv=o(1/log T) remains OPEN; the proved global weighted average cannot replace it. Do not infer exclusion by comparing integrals with different normalization/domains. Keep 017 as an auxiliary candidate; next test an independent local arithmetic estimate of the rough residual, with a strict stop gate if it only reproduces mean-square rarity or prior convolution obstacles. No new numerical work or formal batch, no independent expert review, no historical priority claim; no LV/VA/CI operation, no change to charter/priority/trust boundary. M2, RP-016 EXPLORING, 718 accepted, FV-014-42 archive COMPLETE, RH OPEN.

## 017D — Actual-height resonance refutes the proposed uniform local energy upper bound (PAPER-PROVED)
2026-12-05. The discriminating test of D-191 is negative in a rigorous sense: the proposed uniform local upper estimate is false for the actual zeta function. This is not a relaxed phase model and does not assume a zero outside the critical line. Context: K. Soundararajan, Extreme values of zeta and L-functions, Math. Ann. 342 (2008), 467–486, DOI https://doi.org/10.1007/s00208-008-0243-2, pre-cutoff bibliographic/abstract material inspected; the following two-layer resonance calculation is derived explicitly, with no novelty claim.

### A. Parameters and normalized two-layer polynomial
Write L=log T and ell=log L, X=T^(5/8), beta=3/4. First use the original z=L^2 ell. In fact the proof works for any z=z(T)>=L^2 satisfying sqrt(z)/log(z)=o(L). In this family the proof of 017A applies verbatim: the weighted divisor mass is T^o(1) and the fixed exponent-pair margin still gives G_z(3/4+iv)=A(v)+O(T^-1/4096) uniformly on T/2<=v<=3T, where
 A(v)=sum_(1<n<=X,gcd(n,Q_z)=1) n^(-3/4-iv).
Here and below 017A's previously audited analytic input is used, not an assumption on zero-free regions.

Let P={p prime:z<p<=2z}, m=#P~z/log z by the prime number theorem. Put k=floor(L/(8 log(2z))). In the indicated family z<=L^2 ell^2 eventually (see 017E), so k tends to infinity, k~L/(8 log(2z)), and k/m=O(L/z)=o(1). In particular 1<=k<=m/2 eventually.
For j=k-1,k let S_j be the squarefree integers formed by multiplying j distinct primes of P; S_0={1}. Define c_a=1/sqrt(2 binom(m,k-1)) for a in S_(k-1), c_a=-1/sqrt(2 binom(m,k)) for a in S_k, and 0 otherwise. Set
 R(v)=sum_a c_a a^-iv.
Exactly sum_a |c_a|^2=1, and every a<=M=(2z)^k<=T^1/8. Use a fixed nonnegative psi in C_c^infty((1,2)) with integral 1, and <F>_T=(1/T) integral psi(v/T) F(v)dv. Normalize to the probability measure
 dnu(v)=psi(v/T)|R(v)|^2 dv/[T <|R|^2>_T].
As in 017C, smooth height orthogonality gives <|R|^2>_T=1+O(T^-1). No statistical independence assumption about actual prime phases.

### B. Exact diagonal evaluation
For each real |u|<=1, evaluate
 < A(v+u)|R(v)|^2 >_T.
Expansion gives terms c_a conj(c_b) n^(-3/4-iu) times <(an/b)^-iv>_T, with n>1 rough and <=X. The indices an,b are positive integers <=MX<=T^3/4. If an!=b, the log ratio has modulus >=T^-3/4; smooth Fourier decay of fixed order 8 makes each integral O_psi(T^-2). The sum of absolute unintegrated coefficients is at most
 (sum|c_a|)^2 sum_(n<=X)n^-3/4 <= O(M X^1/4)=O(T^(9/32)).
Thus the entire off-diagonal contribution is O_psi(T^-1), uniformly in u; the denominator of nu also differs from 1 by O(T^-1).

If an=b and n>1, then a and b both lie in the two adjacent squarefree layers, and a divides b. Necessarily a in S_(k-1), b in S_k and n=p in P. Conversely each such pair contributes (2z<=X eventually). For fixed p the multiplicity of a is binom(m-1,k-1). The exact diagonal is
 - binom(m-1,k-1)/(2 sqrt(binom(m,k-1)binom(m,k))) * sum_(p in P)p^(-3/4-iu)
 = -sqrt(k(m-k+1))/(2m) * sum_(p in P)p^(-3/4-iu).
The identity follows from binom(m-1,k-1)=k binom(m,k)/m=(m-k+1)binom(m,k-1)/m. Dividing by the denominator of nu changes the formula by O(T^-1) (the diagonal is bounded here, by the same parameter estimates). Therefore
 integral A(v+u)dnu(v)=-sqrt(k(m-k+1))/(2m) sum_(p in P)p^(-3/4-iu)+O(T^-1).
This exactly removes all composite terms on the diagonal, without pretending they are absent from the actual polynomial.

### C. Actual lower bound for the local energy
For |u|<=1,
 Re[ exp(iu log z) sum_(p in P)p^(-3/4-iu) ]
 >=cos(log 2) sum_(p in P)p^-3/4
 >=cos(log 2) m (2z)^-3/4.
Hence the modulus of the diagonal is >> sqrt(km) z^-3/4 >> sqrt(L)/(z^1/4 log z). By 017A the expectation of actual G_z differs from that of A by O(T^-1/4096), negligible relative to this logarithmic lower bound. Thus uniformly in |u|<=1,
 |integral G_z(3/4+i(v+u))dnu(v)| >> sqrt(L)/(z^1/4 log z).
At u=0 the real part of the expectation is <=-c sqrt(L)/(z^1/4 log z); there is at least one actual height v in [T,2T] where the same upper bound on Re G_z holds.
Jensen (Cauchy-Schwarz against probability nu) and Fubini give
 integral dnu(v) integral_(-1)^1 |G_z(3/4+i(v+u))|^2 du
 >= integral_(-1)^1 |integral G_z(3/4+i(v+u)) dnu(v)|^2 du
 >> L/(sqrt z (log z)^2).
Taking a supremum over the support of nu proves the actual-zeta lower bound
 sup_(T<=t<=2T) integral_(t-1)^(t+1)|G_z(3/4+iv)|^2 dv >> L/(sqrt z (log z)^2).
For original z=L^2 ell, log z~2ell, so the lower bound is >> ell^(-5/2); the negative-real witness above is <=-c ell^(-5/4). In particular L ell^(-5/2) tends to infinity. The lower bound for radius 1 also holds for radius 16 by nonnegativity. For any other fixed half-width w>0 integrate over |u|<=min(w,1) to obtain the same scale with constant depending on w.
Consequently the proposed uniform upper bound o(1/log T) in D-191 is FALSE even with beta fixed at 3/4; indeed even O(1/log T) is false. This is an unconditional statement about the actual zeta function (using 017A), compatible with RH. The witness heights need not be zeros. The negative-real witness is not a value -1, and its guaranteed magnitude tends to zero. No zero exclusion or zero existence follows.

## 017E — Robustness across the admissible cutoff family and decision (PAPER-PROVED)
For the generalized family z>=L^2 and sqrt(z)/log(z)=o(L), the function sqrt(x)/log x is increasing for x>e^2. At x=L^2 ell^2 its value divided by L tends to 1/2. Thus z<=L^2 ell^2 eventually. In particular log z=O(ell), and the general 017D lower bound is at least of scale ell^-3. It still exceeds every fixed multiple of 1/L eventually. Merely increasing the cutoff within this family cannot rescue the proposed uniform local-energy upper bound. No claim about cutoffs outside the proved approximation regime.

There is no conflict with 017C: its exact weighted factorization used R supported on integers whose prime factors are <=z. The two-layer polynomial of 017D deliberately uses only primes >z, where product coefficients do have diagonal interactions. The actual unweighted or smooth-factor-weighted mean can remain small despite large localized energy. Here the earlier limitation of comparing different domains is sharpened into an actual refutation of the proposed upper estimate, not only a warning about proof technique.

Correct D-191's OPEN status for this specific uniform unsigned energy target to REFUTED. Retain 017A/B/C and 017D/E as auxiliary results. Suspend this uniform-energy exclusion strategy; no more attempts to establish the disproved bound by tweaking the admissible cutoff or local fixed width. A bound restricted to actual zero-conditioned neighborhoods, or a signed condition that distinguishes G_z=-1 from large but harmless energy, is not refuted. Any future continuation must demonstrate an independent discriminating constraint, not another estimate on total unsigned energy. No new high-height zero-free result, no independent expert review, no numerical validation or Lean submission in this checkpoint. No change in the existing policy, priorities or local/verification assurance work.

D-192 (2026-12-05): 017D PAPER-PROVED actual-zeta obstruction: the uniform local-energy target of D-191 is FALSE, not merely OPEN. Keep X=T^(5/8), z=(log T)^2 log log T, beta=3/4. More generally allow z=z(T)>=(log T)^2 with sqrt(z)/log(z)=o(log T), so the proof of 017A still gives power-small error. Let P be the actual primes in (z,2z], m=#P~z/log z, k=floor(log T/(8 log(2z)))~log T/log z, k=o(m). Choose R(v)=sum c_a a^-iv with support on squarefree products of k-1 or k distinct primes of P; on degree k-1 use c_a=1/sqrt(2 binom(m,k-1)), on degree k use c_a=-1/sqrt(2 binom(m,k)). Then sum|c_a|^2=1, length <=T^1/8. For fixed nonnegative smooth psi supported in (1,2), integral 1, normalize psi(v/T)|R(v)|^2 dv to probability nu. By smooth height orthogonality between R and R*A(v+u) (A the actual rough polynomial residual), uniformly for |u|<=1,
 integral A(v+u)dnu(v)=-[sqrt(k(m-k+1))/(2m)] sum_(p in P) p^(-3/4-iu)+O(T^-1).
Indeed the only diagonal relations an=b across the two layers with n>1 are n=p in P, a a (k-1)-subset excluding p, b=a p; the incidence multiplicity is binom(m-1,k-1). Off-diagonal frequencies involve integer indices <=T^3/4; smooth Fourier decay of order 8 and l1 coefficient bound O(T^(9/32)) give power-small error. Use 017A to transfer to actual G_z. Rotating by exp(iu log z), all prime terms have positive real part >=cos(log 2) times their weights for |u|<=1. Hence |integral G_z(3/4+i(v+u)) dnu(v)|>> sqrt(km) z^-3/4, uniformly; at u=0 its real part is negative with the same lower magnitude. Jensen and integration in u show
 sup_(T<=t<=2T) integral_(t-1)^(t+1)|G_z(3/4+iv)|^2 dv >> log T/[sqrt z (log z)^2].
For original z this is >> (log log T)^(-5/2), asymptotically much larger than 1/log T. Also some height has Re G_z<=-c (log log T)^(-5/4). The witnesses are actual heights, not assumed zeros; negative magnitude tends to zero and does not establish G_z=-1. No contradiction with 017C: R here uses primes ABOVE z, outside the disjoint smooth-factor support of 017C. Classical resonance-method context: Soundararajan, Extreme values of zeta and L-functions, Math. Ann. 342 (2008), DOI 10.1007/s00208-008-0243-2, pre-cutoff bibliographic/abstract result inspected, no full source reproof or novelty claim. The specific two-layer calculation is explicit.

D-193 (2026-12-05): 017E PAPER-PROVED robustness and research disposition. For z>=(log T)^2 and sqrt z/log z=o(log T), eventually z<= (log T)^2 (log log T)^2 and log z=O(log log T) (monotonicity of sqrt z/log z at large z). Thus 017D gives local-energy supremum >> (log log T)^(-3) throughout this cutoff family, ruling out even O(1/log T). The lower bound also applies to any fixed positive local half-width, with its own constant by restricting |u|<=min(1,width). D-191 uniform local target status corrected from OPEN to REFUTED. Retain 017A/B/C and 017D/E; suspend this specific uniform unsigned local-energy exclusion strategy. No assertion that zero-conditioned local estimates, a different statistic or signed directional exclusion are false; no zero-free region and no RH counterexample. Next require a discriminator sensitive to G_z=-1 or actual zero-conditioned structure, not another unsigned energy estimate for all heights. No changes to charter/priorities/trust/toolchain/archive architecture, no Lean/CI/LV/VA operations or new numerical experiment; no external expert review. M2, 718 accepted, FV-014-42 archive COMPLETE, RP-016 EXPLORING, RH OPEN.


## 017F — Multiplicative operator accretivity and the signed short-resonance barrier (PAPER-PROVED)
2026-12-05. D-194. Discriminating test after D-193: can exact multiplicative structure give a signed exclusion rather than an unsigned local-energy bound? The following gives a sharp signed operator estimate for ALL short ordinary Dirichlet polynomial weights, not just smooth-supported weights or the two-layer construction. It does not establish pointwise exclusion. Do not infer a pointwise half-plane from accretivity of a compressed operator.

### A. Review of the 017D/E dependency
Re-read 017A-E and D-192/193 at parent 367427b58ea1fe3a5b03e4fd492f67176803fb57. The only nontrivial diagonal an=b has a in layer k-1, b in layer k, n=p in P, with binom(m-1,k-1) choices for a for each p; the stated normalized coefficient follows. The non-diagonal log spacing is at least T^(-3/4); order-8 smooth Fourier decay gives O(T^-2) per term, and the coefficient l1 budget O(T^(9/32)) makes the total O(T^(-55/32)) before normalization. The normalized error O(T^-1) is valid. The uniform approximation error in 017A is power-small relative to the logarithmic lower witness. Jensen/Fubini and the cutoff-family monotonicity check in 017E are sound under the existing 017A/D-178 analytic inputs. No new independent reproof of Bourgain or formal review claimed. Keep D-193 suspension.

### B. Exact truncated multiplicative exponential
Fix z>=2, beta>=3/4, u real, and integer M>=1. On H_M=C^M with ordinary coefficient l2 norm define S_n by (S_n c)_b=c_(b/n) if n divides b and zero otherwise, 1<=b<=M. Then S_1=I, S_n S_m=S_(nm), S_n=0 for n>M. For n>=2 the shifts are commuting nilpotent, and every product of more than log_2 M nontrivial shifts vanishes. Define
 H= sum_(p>z,j>=1,p^j<=M) p^(-j(beta+iu)) S_(p^j)/j.
All sums and exponential/logarithm identities in the nontrivial shift algebra are finite: use exp(sum_(j>=1) U^j/j)=(I-U)^(-1) for a nilpotent U, then multiply over p. Unique factorization gives exactly
 exp(H)=sum_(n<=M,gcd(n,Q_z)=1) n^(-beta-iu) S_n.
This is an identity of finite compressed operators, not a statement of convergence of an Euler product for zeta in the critical strip.

### C. Independent operator norm bound, including every composite
For each b, weighted Cauchy-Schwarz gives
 |(Hc)_b|^2 <= [sum_(p>z,j>=1,p^j|b) log p] *
 [sum_(p>z,j>=1,p^j|b) p^(-2j beta)|c_(b/p^j)|^2/(j^2 log p)].
The first factor is the log of the z-rough part of b, at most log M (zero when b=1). Sum over b and interchange the finite sums; each shifted coefficient square sum is <=||c||^2. Thus
 ||H||^2 <= log M * sum_(p>z,j>=1) p^(-2j beta)/(j^2 log p)
 <= C_0 log M/[sqrt(z)(log z)^2].
For the last bound sum the j-geometric series using beta>=3/4, then use Chebyshev pi(x)<<x/log x on dyadic intervals: the block (2^r z,2^(r+1)z] contributes <<(2^r z)^(-1/2)/(log(2^r z))^2; the geometric r sum gives the bound. Constants absolute. Put b_M=sqrt(C_0 log M/[sqrt(z)(log z)^2]). From the exponential series and submultiplicative norm,
 ||exp(H)-I|| <= exp(b_M)-1.
In fact for any X>=1, define K_X=sum_(1<n<=X,gcd(n,Q_z)=1) n^(-beta-iu) S_n. If X>=M it equals exp(H)-I. If X<M, for every c the coordinatewise absolute vector |K_X c| is bounded by (exp(H_(beta,0))-I)|c|, because the latter has nonnegative entries and includes all the terms. Hence for all M,X, beta>=3/4, all real u,
 ||K_X|| <= exp(b_M)-1.
This controls the numerical range in every complex direction. In particular Re<c,(I+K_X)c> >= (2-exp(b_M))||c||^2 (either inner-product convention gives the same real part). The inequality follows without any zero assumption, actual-height phase hypothesis, cancellation conjecture, or averaging.

### D. Actual-height signed transfer and sharpness
Return to 017A parameters L=log T, ell=log L, z=L^2 ell, X=T^(5/8), or the admissible family z>=L^2, sqrt(z)/log z=o(L). Fix 0<delta<3/8 and arbitrary nonzero R(v)=sum_(a<=M)c_a a^-iv, integer 1<=M<=T^(3/8-delta). Normalize sum|c_a|^2=1. For fixed nonnegative psi in C_c^infty((1,2)) with integral 1 let nu_R be the normalized probability of psi(v/T)|R(v)|^2 dv/T, as in 017D. Uniformly for beta in [3/4,1] and |u|<=1,
 integral A_beta(v+u)dnu_R(v)=sum_(a n=b,1<n<=X,rough n) c_a conj(c_b)n^(-beta-iu) + O_(psi,delta)(T^-1).
Indeed an,b<=MX<=T^(1-delta); nonzero log ratios have magnitude >=T^(-1+delta). Fourier decay of fixed order J with J delta>=3 bounds each off-diagonal by O(T^-3). The total absolute coefficient mass is <=M sum_(n<=X)n^-3/4 << T^(17/32); the error is o(T^-1). The denominator is 1+O(T^-1) by the same reasoning for R alone. The diagonal is bounded by ||K_X||, which is o(1) in the stated parameter family, so normalization preserves the error. This argument allows arbitrary coefficients, including coefficients chosen using a specified hypothetical zero.
By 017A, with v+u in [T/2,3T], uniformly
 |integral G_z(beta+i(v+u)) dnu_R(v)| <= exp(b_M)-1+O_(psi,delta)(T^-1/4096)
 << sqrt(L)/(z^(1/4) log z) + O(T^-1/4096).
For the original cutoff this is O(ell^(-5/4)); in the entire admissible family it is o(1). In particular the normalized real expectation of 1+G_z is 1+o(1), uniformly over these weights, not just for smooth-prime-supported R. The two-layer negative witness of 017D at beta=3/4,u=0,M=floor(T^1/8) proves sharpness of the order ell^(-5/4) for the supremum of the negative real weighted mean over arbitrary weights of this length (and over any larger allowed length). For the generalized cutoff it matches the order sqrt(L)/(z^(1/4)log z). No contradiction with the 017D local unsigned energy lower bound: these are signed normalized first moments.
For any finite M even outside the actual-height orthogonality regime, an absolute diagonal quadratic form of K_X divided by ||c||^2 >= fixed c0>0 requires b_M>=log(1+c0), hence log M >= (log(1+c0))^2 sqrt(z)(log z)^2/C_0. At original z this is >> L ell^(5/2), i.e. a superpolynomial length. This is strictly a necessary condition for a large DIAGONAL contribution in this specific test class; off-diagonal terms of such long polynomials are NOT controlled here.

### E. Disposition: rigorous signed bound, but no pointwise certificate
The independent inequality is stronger than the earlier smooth-support factorization as a signed first-moment statement: it uses all ordinary coefficient vectors, includes all rough composite terms through a finite multiplicative logarithm, and the previous resonance matches its order. The signed result is not a second-moment density program. However even a zero with 1+G_z(beta+it)=0 is compatible with positivity of these averages. For any interval J in [T,2T] and all such R, nu_R(J)<=O_psi(M |J|/T) by |R|^2<=M||c||^2 and the denominator estimate. Thus no bounded-width neighborhood of a chosen t can carry a nonvanishing fraction of such a weight. No bound on the complement that would convert the average to a pointwise lower bound has been proved. More precisely, positivity of this family of averages alone is not a pointwise certificate: e.g. the illustrative function 1-exp(-i(v-t0)log n0), with a prime X/2<n0<=X and fixed t0 in [T,2T], vanishes at t0, yet all these weighted means are 1+O(T^-1) by the same off-diagonal bound because n0>M and no diagonal a n0=b is possible. This is only a logical test of the averaging implication; it has different coefficients from actual zeta and is NOT a zeta model or RH counterexample.
Do not upgrade the sharp signed estimate to Re G_z>-1 at every height. The pointwise signed/structural target and RP-016 remain OPEN. Retain the operator estimate as an auxiliary capability, but do not iterate short-resonator weights or additional moments as the main mechanism without a genuinely new localization or off-diagonal input. Next prioritize a zero-conditioned analytic constraint that can be controlled pointwise independently of zero-freeness. No new high-height zero-free region. Paper-level result using elementary finite operator algebra, Chebyshev bounds, and prior 017A/D-178, 017D. No new external mathematical source, numerical experiment, independent expert review or Lean submission. No change to FV acceptance, trust, charter, priorities, archive or concurrent LV/VA work. M2, 718 accepted, FV-014-42 archive COMPLETE, RH OPEN.


## 017G — Mellin smoothing permits a substantially larger prime removal cutoff (PAPER-PROVED)
2026-12-05, D-195. Retain the original 017A-D parameter regime and its refuted target as historical results; the new z is OUTSIDE the 017E family. This is a different analytic approximation, not a correction of 017D or a revival of the disproved energy claim. The aim is to test whether a stronger actual Euler removal and a genuinely more localized signed test can discriminate the critical value. The larger cutoff has a real price in polynomial length.

Write L=log T, ell=log L, take T sufficiently large that log ell>0, and set
 z=L^4 ell^2, Delta=(log ell)/(16 ell), a=3/4-Delta, X=exp(4L/Delta), Y=ceil(X L^2).
All parameters are frozen for v in [T/2,3T]. As usual Q_z=prod_(p<=z)p, E_z(s)=prod_(p<=z)(1-p^-s), F_z=zeta E_z, G_z=F_z-1. We prove uniformly for 3/4<=beta<=1, T/2<=v<=3T, s=beta+iv,
 F_z(s)=sum_(n>=1,gcd(n,Q_z)=1) n^-s exp(-n/X)+O(T^-3)
       =sum_(n<=Y,gcd(n,Q_z)=1) n^-s exp(-n/X)+O(T^-3).
In particular, at any hypothetical zero rho in this region the finite rough residual over n>1 is -1+O(T^-3). No locally-rightmost assumption or zero-free region is used.

Proof. For large T, 2/3<=a<3/4. Chebyshev and partial summation, uniformly over a in this interval, give
 |E_z(a+iw)|<=exp(sum_(p<=z)p^-a)<=exp(O(z^(1-a)/log z)).
Here log z=4ell+2log ell and
 z^(1-a)/log z << L ell^(1/2+1/4-1) exp((log ell)^2/(8ell)) << L ell^(-1/4).
Thus |E_z|<=T^o(1) on the new line. The same estimate holds throughout Re(s)>=a. In contrast, the old absolute d^-1/2 divisor budget is not T^o(1) at this z.
Mellin inversion of exp(-x), initially on Re w=2, identifies the infinite smoothed sum with (1/(2pi i)) integral Gamma(w) X^w F_z(s+w) dw. Shift to Re w=a-beta, which lies in [-1/3,-Delta]. The only poles crossed are w=0 (Gamma, residue F_z(s)) and w=1-s (zeta, residue Gamma(1-s) X^(1-s) E_z(1)). They are distinct because v>=T/2. The shift is justified by Stirling's exponential vertical decay, polynomial zeta growth on fixed strips in Re(s+w)>=a, and the finite Euler bound; for each fixed T use horizontal segments tending to infinity beyond the pole height. Classical Euler summation at N=ceil(2+|q|) gives uniformly |zeta(a+iq)|<< (1+|q|)^(1-a) for 2/3<=a<=3/4: the finite sum is O(N^(1-a)), the pole term is O(N^(1-a)/|a-1+iq|), and the integral remainder is O((1+|q|)N^-a). For |Im w|<=1, |Gamma(w)|<<Delta^-1 by the simple pole at zero; for larger |Im w| Stirling gives uniform polynomial times exp(-pi |Im w|/2) on the shifted strip. The new vertical integral is consequently
 << X^(-Delta) T^(1-a+o(1)) Delta^-1 = T^(-4+1-a+o(1))=O(T^-3).
The pole term is exponentially small: 0<E_z(1)<=1, log X=O(L ell/log ell)=o(T), and Gamma(1-s) has exp(-pi v/2) decay. This gives the infinite approximation. The absolute omitted tail n>Y is at most
 exp(-L^2/2) sum_(n>=1)n^-3/4 exp(-n/(2X)) << exp(-L^2/2) X^(1/4)=O(T^-3),
 since log X=o(L^2). Finally the n=1 term exp(-1/X)=1+O(X^-1)=1+O(T^-3).
This proof uses classical Mellin inversion, Euler summation and Stirling, not a new exponent-pair claim. It does not claim that this length is necessary or optimal. Unlike 017A the length is superpolynomial, log Y=O(L ell/log ell), so a full-polynomial mean-square diagonal argument is NOT justified. The improvement in z alone gives no pointwise control of the residual.

## 017H — Near-full-length signed tests with actual fixed-width localization (PAPER-PROVED)
2026-12-05, D-196. The 017F short-weight limitation was a failure of localization. Test it with a new off-diagonal argument instead of merely increasing the short-polynomial moment order. Use the new z,X,Y of 017G. All bounds below are uniform in beta in [3/4,1], |u|<=1. We show that all signed cross tests of length M<=T have a small numerator, even though the approximant of G_z has superpolynomial length. Moreover some weights of length floor(T) genuinely localize about ANY chosen interior height. Nevertheless the pointwise critical value is not excluded.

### A. Two-scale time weight and frequency compression
Fix nonnegative psi in C_c^infty((5/4,7/4)), integral 1, with psi bounded below by a positive constant on [4/3-1/16,5/3+1/16]. Let N=ceil L. Convolve psi on the scaled-height line with N probability boxes 8N*1_[-1/(16N),1/(16N)] to obtain psi_T. It is nonnegative of integral 1, supported in [19/16,29/16], with sup bounded by ||psi||_infty. In the angular Fourier convention
 hat(psi_T)(xi)=hat(psi)(xi) [sin(xi/(16N))/(xi/(16N))]^N.
Write <f>=(1/T) int psi_T(v/T)f(v)dv. For any coefficient vector d_j supported on 1<=j<=2T, the associated polynomial P(v)=sum d_j j^-iv satisfies
 <|P|^2> <= C_psi sum |d_j|^2.
Indeed for unequal j,k<=2T, |T log(j/k)|>=|j-k|/2; fixed psi Fourier decay of order 2 bounds the row sums of the Gram matrix by an absolute multiple of 1+sum_(h>=1) h^-2. Schur's bound (or 2|d_j d_k|<=|d_j|^2+|d_k|^2) gives the upper estimate; the additional sinc factor has modulus <=1. For length M<=c_psi T with a sufficiently small fixed c_psi>0, the off-diagonal row sum is O_psi((M/T)^2) and <=1/2, giving <|P|^2> >= (1/2) sum |d_j|^2. No lower bound is asserted for arbitrary length T.

Take arbitrary R(v)=sum_(a<=M)c_a a^-iv, Q(v)=sum_(b<=M)q_b b^-iv, integer M<=T. In the 017G residual polynomial A(v+u), split the product R(v)A(v+u) by integer product d=an<=2M or d>2M. The first part has coefficients C_d=sum_(an=d,1<n<=Y,rough) c_a n^(-beta-iu) exp(-n/X). Pad c to length 2M. Coordinatewise |C| is dominated by the positive-entry rough shift operator of 017F on |c|, since the smoothing coefficients are in [0,1]. Therefore
 ||C||_2 <= (exp(b_(2M))-1)||c||_2, b_K=C sqrt(log K)/(z^(1/4)log z).
Apply the just-proved Gram upper bound to this short product polynomial and Q and use Cauchy-Schwarz. Its entire contribution, INCLUDING its near off-diagonal terms, is O_psi((exp(b_(2M))-1)||c||_2||q||_2).
For the second part d>2M,b<=M implies log(d/b)>log 2. The sinc factor bounds each integrated frequency by (16N/(T log 2))^N=exp(-L^2+O(L ell)). The sum of absolute product coefficients times Q coefficients is <= M||c||_2||q||_2 sum_(n>=1)n^-3/4 exp(-n/X) << M X^(1/4)||c||_2||q||_2. This mass is exp(o(L^2)) times ||c||_2||q||_2, hence the entire far part is O(T^-3)||c||_2||q||_2. No assumption of diagonal dominance for all indices up to M Y. Finally the 017G uniform error transfers via <|R Q|><<||c||_2||q||_2. Thus for all M<=T,
 |<G_z(beta+i(v+u)) R(v) conj(Q(v))>| <<_psi [sqrt(L)/(z^(1/4)log z)+T^-3]||c||_2||q||_2
 <<_psi 1/[sqrt(L) ell^(3/2)] ||c||_2||q||_2.
This is a genuinely larger actual-orbit signed test class than 017F. For M<=c_psi T and Q=R, normalization gives |int G_z dnu_R|<<1/[sqrt(L)ell^(3/2)], where dnu_R=psi_T(v/T)|R|^2dv/(T<|R|^2>). For M<=T^(1-delta), fixed delta>0, all unequal short indices d,b<=2M satisfy |T log(d/b)|>=T^delta/2; the additional sinc factor then gives exp(-delta L^2+O(L ell)), enough even against the full absolute coefficient mass above. In particular the 017D two-layer negative mean construction works at new z, M<=T^1/8, using the actual smoothed coefficients exp(-p/X)=1+o(1) and the same exact diagonal count. Its negative mean at beta=3/4,u=0 is >>sqrt(L)/(z^(1/4)log z)=1/[sqrt(L)ell^(3/2)] in magnitude. Hence the signed scale is sharp for the normalized class M<=c_psi T (and for M<=T^1/8). This is not an energy upper bound or a new zero-free region.

### B. Actual localization at a prescribed interior height
Let M=floor T, t0 any point in [4T/3,5T/3]. Choose R(v)=sum_(ceil(M/2)<=n<=M) n^(-i(v-t0)), coefficient c_n=n^(it0). For |v-t0|<=1, after factoring out M^(-i(v-t0)), all phases lie within log 2 of zero, so |R|>=cos(log 2)*#support >> M. Also psi_T(v/T) is uniformly bounded below there for all sufficiently large T: the boxes shift at most 1/16; the scaled heights are within 1/T of the specified interior range, and positivity on the enlarged compact interval plus continuity gives a uniform lower bound. Therefore <|R|^2> >> M^2/T asymp M asymp ||c||_2^2; the upper Gram bound gives the reverse estimate. The signed normalized estimate of A consequently holds for this particular length-M weight too.
More strongly for 1<=|w|=|v-t0|<=T, |R(t0+w)|<<M/|w|. To see this directly, the successive phase increments -w log((n+1)/n) are monotone, their absolute magnitudes between |w|/(M+1) and 2|w|/M, the latter <=2+o(1)<pi. Write each exponential as its difference with the next exponential divided by 1-exp(i increment), then sum by parts; the reciprocals have constant real part 1/2 and monotone imaginary part (cotangent of half the increment), so their maximum and total variation are O(M/|w|). This proves the first derivative estimate including endpoints. The whole support of psi_T(v/T) has |v-t0|<T. Consequently for any W>=1,
 nu_R({v:|v-t0|>W}) << 1/W,
 and nu_R([t0-1,t0+1])>>1.
Thus the earlier polynomial-length barrier to putting nonvanishing mass in a specified fixed-width interval has been overcome for this explicit test. The weight also satisfies nu_R(J)<<|J| for every interval J, by its maximum M^2 and normalization. No assertion of concentration in shrinking windows follows.

### C. Critical limitation: frequency resolution, not just time concentration
Despite the positive localized signed mean of F_z=1+G_z, a zero need not produce a negative mean across a fixed window. Every actual residual component n>2T is invisible to the entire signed cross-test class above, by exactly the far-frequency argument in A. The pointwise size of that component is not controlled. Also the localized weight in B has a bounded density, so a shrinking interval about an individual zero can carry only o(1) mass. An explicit logical counterexample to the inference from signed cross means to nonvanishing is f(v)=1-exp(-i(v-t0)log n0) with integer n0>2T: f(t0)=0, yet for all M<=T its difference from 1 contributes to the signed bilinear form only O(T^-3)||c||_2||q||_2 (far-frequency estimate with a single unit coefficient). Even the genuinely localized test in B is compatible with this example. It does not have zeta coefficients and is not a zeta counterexample. It isolates a remaining gap in this test mechanism even after macroscopic localization succeeds.
The 017D signed/energy resonance calculation at this new cutoff has scale 1/[L ell^3] for the energy lower witness, not the old scale ell^(-5/2); no assertion about a uniform local energy upper bound at the new cutoff follows, and D-193 remains in force for its original family. Do not restart that energy strategy based on this comparison. Do not iterate additional moment or fixed-width test refinements unless a pointwise high-frequency discriminator is supplied. Next investigate independent control of the actual smoothed rough tail n>2T or an actual-zero-conditioned signed constraint resolving the shrinking scale. It is OPEN whether either can be controlled at the required level. The new results are paper-level; no Lean, numerical experiment, external expert review, historical novelty claim or new zero exclusion. No new external mathematical source (classical Mellin inversion, Stirling, Euler summation, Chebyshev/PNT, elementary Fourier and operator bounds, prior 017D/F). No change in priorities, charter, verification policy, toolchain or LV/VA/archival operations. M2; 718 accepted; FV-014-42 archive COMPLETE; RP-016 EXPLORING; RH OPEN.


## 017I — Interpolated divisor budget: larger sharp cutoff with sub-T length (PAPER-PROVED)
2026-12-05, D-197. After 017G/H, test whether the unseen high-frequency tail can actually be eliminated without giving up all the improvement in the prime cutoff. This is a different parameter regime, not a claim to shorten 017G at its largest cutoff.

### A. Uniform unweighted prefix and tail bounds
Put L=log T, ell=log L, kappa=13/84+1/2688=139/896, and D_H(s)=sum_(1<=n<=H)n^-s for real H>0 (zero when H<1). Freeze s=beta+iv with 3/4<=beta<=1 and T/2<=v<=3T. Uniformly for 1<=H<=2T,
 |zeta(s)-D_H(s)| << L T^kappa H^(1/2-beta).
Proof: use Euler summation at Z=T^(3/2); the endpoint/pole and remainder terms are O(T^(1-3beta/2)+T^((3/2)(1-beta)-1)), negligible on the stated scale. On clipped dyadic blocks of size N with 2N<=v/(2pi), use the audited 015J/D-178 exponent-pair bound O(T^kappa sqrt N) and partial summation, giving O(T^kappa N^(1/2-beta)). On the remaining scales cT<=N<=Z, for a suitable fixed c>0, the ordinary second derivative estimate gives O(N^-beta(sqrt T+N/sqrt T)); their maximum is O(T^(1/2-beta)+T^(1-3beta/2)). There are O(L) blocks. For H<=2T, T^kappa H^(1/2-beta)>>T^(kappa+1/2-beta), and kappa-1/2+beta/2>=kappa-1/8>0; both large-scale terms and the Euler error fit. For bounded starting H or clipped endpoints the same prefix bounds apply (a single term is harmless). No prime-weighted exponent-pair estimate is being assumed.
At H0=T^(2kappa), the tail bound is O(L T^(2kappa(1-beta))). The absolute bound on D_(H0) is O(L H0^(1-beta)), uniformly including beta=1. Hence
 |zeta(s)| << L T^(2kappa(1-beta)).
For all 0<H<=H0 the same bound holds for |zeta(s)-D_H(s)| by the absolute estimate on D_H. Consequently
 |zeta(s)-D_H(s)| << L min(T^(2kappa(1-beta)),T^kappa H^(1/2-beta))
 for 1<=H<=2T: when H>H0 the second term is smaller, and when H<=H0 the first is smaller. For H<1 use the first bound alone.

### B. Weighted exact divisor expansion and length/cutoff tradeoff
Let a be any fixed number in (1/2,3/4), and assume z=z(T)>=2 with z^(1-a)/log z=o(L). Then
 sum_(d|Q_z) d^-a=prod_(p<=z)(1+p^-a)
 <=exp(O_a(z^(1-a)/log z))=T^o(1)
 by Chebyshev and partial summation. This budget differs from the d^-1/2 budget of 017A.
For any 1<=x<=2T set B_x(s)=sum_(n<=x,gcd(n,Q_z)=1)n^-s. Exact finite divisor algebra gives
 F_z(s)-B_x(s)=sum_(d|Q_z) mu(d)d^-s [zeta(s)-D_(x/d)(s)].
For H=x/d and H<=H0, multiply the first estimate of A by H^(beta-a) to obtain O(L T^(2kappa(1-a))); this includes H<1. For H>=H0, multiply the second by H^(beta-a); T^kappa H^(1/2-a) is decreasing in H and at H0 equals T^(2kappa(1-a)). Since d^(a-beta)=x^(a-beta)H^(beta-a), absolute summation proves
 |F_z(s)-B_x(s)| <<_a L x^(a-beta) T^(2kappa(1-a)) sum_(d|Q_z)d^-a
 = x^(a-beta) T^(2kappa(1-a)+o(1)).
Uniformity holds in beta,v and 1<=x<=2T, with the cutoff family fixed. This balances the two unweighted bounds before divisor summation, instead of using the single d^-1/2 estimate. In particular for z=L^alpha times a fixed log-log power and 2<alpha<4, a>1-1/alpha makes the budget T^o(1), and x=T^C with C<1 gives power decay whenever C(3/4-a)>2kappa(1-a). The infimum of the sufficient C as a decreases to 1-1/alpha is 2kappa/(1-alpha/4); thus alpha<4(1-2kappa) permits C<1 by this argument (strict inequalities, no optimality claim). At the endpoint one may instead check the specific log-log factor directly. This is a sufficient tradeoff, not a lower bound on possible approximation length by other methods.

### C. Explicit intermediate cutoff and actual tail elimination
Choose a=5/8, z=L^(8/3) ell^2, X=T^(31/32). Then z^(1-a)/log z<<L ell^(-1/4)=o(L). For every X<=x<=2T the exponent of the preceding bound is at most
 2kappa(3/8)-(31/32)(1/8)+o(1)=-17/3584+o(1)<-1/512.
Therefore uniformly in the stated s and x,
 F_z(s)=B_x(s)+O(T^-1/512).
In particular every hypothetical zero in beta>=3/4 satisfies sum_(1<n<=X,rough)n^-beta-it=-1+O(T^-1/512). This improves the cutoff of 017A while keeping X<T. For comparison with 017G, retain its large smoothing length X_big=exp(4L/Delta), Delta=log ell/(16ell), Y_big=ceil(X_big L^2), but use the smaller z of this part. The entire 017G proof applies since its upper bound for |E_z| is monotone in z. For x<=2T, replacing exp(-n/X_big) by 1 on n<=x costs O(x^(5/4)/X_big)=O(T^-3), by |1-exp(-n/X_big)|<=n/X_big. Subtract the two proven approximations. Uniformly for X<=x<=2T,
 sum_(x<n<=Y_big,gcd(n,Q_z)=1) n^-s exp(-n/X_big)=O(T^-1/512).
This is an actual pointwise signed high-tail estimate, including x=2T, at the intermediate cutoff. It is not a bound on the sum of absolute terms, a bound on arbitrary subintervals of the long tail, or an estimate at the larger z=L^4 ell^2 of 017G. It is unconditional relative to existing D-178 and standard Euler summation/second derivative inputs.

### D. Consequences for existing tests and the unsigned-energy obstruction
Use the 017H compact height weight and all test polynomials R,Q of length M<=T. Apply exactly its compressed product proof to B_X-1 (absolute coefficient mass of the far part is now O(M X^(1/4))||c||||q||, much smaller than before). Transfer using C and the Gram upper bound. Uniformly for beta in [3/4,1], |u|<=1,
 |<G_z(beta+i(v+u)) R conj(Q)>| << [sqrt(L)/(z^(1/4)log z)+T^-1/512]||c||||q||
 << L^(-1/6) ell^(-3/2)||c||||q||.
The explicit localized weight of 017H B still applies, and the full approximating polynomial now has no frequency log n>log T. Nevertheless, the previously refuted unsigned uniform local-energy target also fails at this intermediate z, which is outside the original 017E family: repeat the exact two-layer diagonal of 017D with M<=T^1/8, using the 017H sinc decay for all unequal an,b (near pairs d=an<=2M have |T log(d/b)|>=T^(7/8)/2, far pairs log(d/b)>log 2). The absolute coefficient mass is polynomial in T, so the off-diagonal and normalization errors are O(T^-3). The approximation C has power error; the diagonal uses only z<p<=2z and unchanged weights. Rotation and Jensen yield
 sup_(T<=t<=2T) int_(t-1)^(t+1)|G_z(3/4+iv)|^2 dv >> L/(sqrt(z)(log z)^2)
 >> L^(-1/3) ell^(-3).
This exceeds 1/L by an unbounded factor. Thus even the intermediate cutoff does not rescue D-191, and the signed mean bound has matching negative mean scale L^(-1/6)ell^(-3/2) in this short resonator class. No inference about the larger cutoff's uniform-energy target.
The next discriminating test is whether eliminating all out-of-band components plus retaining exact coefficient magnitudes, multiplicativity and the signed tests now suffices to exclude the critical value. See 017J.

## 017J — In-band multiplicative phase compatibility with fixed genuine low-prime phases (PAPER-PROVED)
2026-12-05, D-198. The 017H one-frequency counterexample used a frequency above the entire test bandwidth and had incorrect coefficient magnitudes. After 017I, test a much more restrictive class. The following result is a scoped obstruction to the logical sufficiency of the signed operator estimates, not an assertion about the actual one-parameter orbit.

### A. Exact compatibility construction on the ordinary integers
Keep 017I z=L^(8/3)ell^2 and X=T^(31/32). Fix any t0 in [4T/3,5T/3], beta0=3/4, and put w=L^4 ell^2 (the larger 017G cutoff), so z<w<X/2 eventually. There exists a unit-modulus completely multiplicative f on the positive integers with f(p)=1 for every prime p<=w such that the finite entire Dirichlet polynomial
 P_f(s)=sum_(n<=X,gcd(n,Q_z)=1) f(n)n^-s
 satisfies P_f(beta0+it0)=0 EXACTLY. Thus it has precisely the original coefficient magnitudes, original rough support, actual phases at t0 on every integer all of whose prime factors are <=w, and all multiplicative phase identities for integers in the support. It has no terms n>X, so no hidden above-T frequency.
Proof: put g(n)=f(n)n^-it0, a completely multiplicative unit phase. Fix g(p)=p^-it0 for p<=w. Let U denote the contribution of all rough n<=X except the primes in the top block P={p:X/2<p<=X}. No composite n<=X has a prime factor in P, since any other factor is at least 2. Factor every integer in U uniquely as n=ab, with a supported on primes z<p<=w and b supported on primes w<p<=X/2 (including 1). In U the fixed phases of a and the free phases of b separate:
 U=sum_b b^-beta0 g(b) [sum_(a<=X/b, a supported on z<p<=w) a^-beta0 g(a)],
 with b<=X and the stated support restriction. Independently choose g(p) for w<p<=X/2 by uniform unit-circle Haar measure. Exact unique factorization implies orthogonality of distinct b monomials. The inner sum in brackets is at most
 D=prod_(z<p<=w)(1-p^-beta0)^(-1)<=exp(O(w^(1-beta0)/log w))=exp(O(L/sqrt(ell)))=T^o(1).
Consequently E|U|^2<=D^2 sum_(b>=1)b^-2beta0<=D^2 zeta(3/2)=T^o(1). Choose one deterministic assignment with |U|<=D sqrt(zeta(3/2)).
By PNT, S=sum_(p in P)p^-beta0 asymp X^(1/4)/log X, which dominates this bound. The largest of these positive weights is <S/2 for large T. The possible vector sums sum_(p in P)p^-beta0 g(p) as each phase ranges over the unit circle fill the closed disk |v|<=S: the polygon inequality permits a closed polygon when max weight<=S/2, the all-aligned choice realizes magnitude S, continuity along a path of phases yields every intermediate radius, and common rotation gives every argument. Choose the remaining top-block phases to make the sum exactly -U. Extend phases arbitrarily beyond X, and put f(p)=g(p)p^it0. Then f(p)=1 for p<=w and the claimed zero and all multiplicative relations hold. The construction may depend on T and t0; no fixed infinite Euler-function zero or actual-height phase fit above w is claimed.

### B. Compatibility with the complete signed bilinear class
For ANY unit-modulus completely multiplicative f (indeed any unit phases on the coefficients), the proof of 017I D before actual approximation transfer is unchanged: the positive-entry majorant for the near product coefficients uses their absolute magnitudes, not their arguments; the far part uses the absolute coefficient mass. For the constructed P_f, uniformly for beta in [3/4,1], |u|<=1, all M<=T and all R,Q with coefficient vectors c,q,
 |<(P_f(beta+i(v+u))-1) R(v) conj(Q(v))>| <<_psi L^(-1/6) ell^(-3/2)||c||||q||.
In particular all normalized tests in the Gram-lower-bound class and the explicit localized tests of 017H B have positive real mean 1+o(1), yet P_f(beta0+it0)=0. These tests can access individual in-band coefficients (e.g. R=1,Q supported at that index); the incompatibility is not due to hiding a unit coefficient outside the frequency range. Rather the collective coherent phase choice is not prohibited by the uniform estimates, which hold for arbitrary coefficient phases. No claim of equality of the exact bilinear data of P_f and actual F_z, equality of distributions, or insufficiency of all possible tests or of all arithmetic methods.

### C. Research disposition
017I really eliminates the high tail at the intermediate cutoff; 017J establishes that the proposed composition (eliminate the high tail + use all 017H signed bilinear bounds + exact multiplicative phase algebra + all genuine prime phases through w) still does NOT logically imply nonvanishing in the relaxed phase class. The top-prime assignments are free and need not equal p^-it0; P_f lacks the actual analytic continuation/functional equation of zeta, and is NOT a counterexample to RH or to a possible pointwise estimate for actual F_z. No claim that the 015/016 joint signatures are simultaneously preserved. The remaining necessary new information must constrain actual-height coherence of larger prime phases or actual zero-conditioned analytic structure beyond these phase-insensitive bounds. The specific signed compressed-operator exclusion strategy (017F-H/I-D), even when furnished with the in-band approximation, is pragmatically SUSPENDED as a primary route; retain the approximation, operator estimates and localization as auxiliary capabilities. Reopen only with an actual-orbit discriminating bound not implied by absolute coefficient majorization, or a genuinely independent analytic constraint at a hypothetical zero. Keep RP-016 exploratory and D-193 unchanged (its obstruction now also verified at the intermediate cutoff); do not return to more tests of the same class, generic moments, or relaxed phase models absent a new mathematical bridge. Next compare an actual-height additive phase constraint or a zero-conditioned analytic estimate with the retained tools, requiring independent quantitative information. No new high-height zero-free region. Paper-level arguments using D-178, 017D/F/G/H, classical Euler summation and second derivative bounds, Chebyshev/PNT, finite Haar orthogonality and elementary polygon geometry. No new external source, numerical experiment, independent expert review or Lean submission; no policy, priority, toolchain, verification or archive change. M2, 718 accepted, FV-014-42 archive COMPLETE, RP-016 EXPLORING, RH OPEN.
