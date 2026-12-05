# Study 018 — Left-shifted analytic localization and primitive arithmetic correlations

2026-12-05. RP-016 continuation after D-198. The specific short-weight/phase-insensitive signed-operator route remains suspended. This study combines a fixed horizontal analytic margin, the actual approximation of 017I, and an arithmetic elimination of nonprimitive ratio pairs and short additive gaps. The aim is a discriminating arithmetic target at constant scale, not another assertion that the old same-line uniform energy bound should hold. No pointwise zero exclusion is claimed.

## 018A — Constant-scale zero-conditioned signed strip witness (PAPER-PROVED; D-199)

### 1. Actual approximation on a fixed left-shifted line
Let L=log T, ell=log L, a=47/64=3/4-1/64, d0=3/5, kappa=139/896 (D-178), z=L^(5/2) ell^2, X=T^(31/32), Q_z=prod_(p<=z)p. Freeze these parameters. Write F_z(s)=zeta(s)E_z(s), G_z=F_z-1, and A_(sigma,x)(v)=sum_(1<n<=x,gcd(n,Q_z)=1)n^-sigma-iv.
Uniformly a<=sigma<=1, T/2<=v<=3T, X<=x<=2T,
 F_z(s)=1+A_(sigma,x)(v)+O(T^-1/512), s=sigma+iv.
Indeed the proof of 017I A extends verbatim to a<=sigma<=1: the comparison of large dyadic second-derivative/Euler error T^(1-3sigma/2) with T^(kappa+1/2-sigma) uses kappa-1/2+sigma/2>=kappa-1/2+a/2>0; all other prefix/tail steps need only sigma>1/2 with fixed positive margin. Apply the interpolated divisor estimate of 017I B with d0< a and d0>1/2. Its proof is the same in this sigma range. Chebyshev gives z^(1-d0)/log z=O(L ell^-1/5)=o(L), so the weighted divisor product is T^o(1). The worst power at x=X,sigma=a is
 2 kappa(1-d0)-(31/32)(a-d0)=-87/14336<-1/512.
This proves the stated uniform error with strict margin. No new exponent-pair assumption. In particular at any actual hypothetical zero rho=beta+it, 3/4<=beta<=1, T<=t<=2T, we have A_(beta,X)(t)=-1+O(T^-1/512).

### 2. Signed analytic transfer using the strip rather than same-line reconstruction
Let b=2, H=b-a=81/64, delta=beta-a in [1/64,17/64]. Define the strip Poisson kernels
 P_delta(u)=sin(pi delta/H)/(2H[cosh(pi u/H)-cos(pi delta/H)]),
 P_(H-delta)(u)=sin(pi delta/H)/(2H[cosh(pi u/H)+cos(pi delta/H)]).
These are the two nonnegative harmonic-measure densities on the vertical boundary lines of the strip a<Re s<b; their masses are 1-delta/H and delta/H respectively. For clarity, their Fourier multipliers at nonzero real angular frequency lambda are sinh((H-delta)|lambda|)/sinh(H|lambda|) and sinh(delta |lambda|)/sinh(H|lambda|), with the mass limits at zero. These follow from solving the Fourier-transformed Laplace equation in the strip with boundary values (1,0) and (0,1) (equivalently the classical conformal map to the upper half-plane). For each exponential n^-s the multiplier identity is
 e^(-delta lambda)=[sinh((H-delta)lambda)+e^(-H lambda)sinh(delta lambda)]/sinh(H lambda), lambda=log n>0.
Thus, with no unbounded analytic continuation issue, the following is exact for the finite polynomial:
 A_(beta,X)(t)=int_R P_delta(u) A_(a,X)(t+u)du + int_R P_(H-delta)(u) A_(b,X)(t+u)du.
The right boundary residual is uniformly O(1/z), since all n>1 in the rough sum exceed z and sum_(n>z)n^-2=O(1/z). The left kernel satisfies P_delta(u)<< exp(-pi |u|/H) for |u|>=1, with uniform constants in the fixed delta interval. The absolute polynomial bound |A_(a,X)(v)|<<X^(1-a) gives a negligible outer tail for |u|>L, both for the linear and squared integrals: for the squared tail X^(2(1-a)) exp(-pi L/H)=o(1) by the fixed powers. At a hypothetical zero the exact identity, and the uniform approximation on |u|<=L, now yield the ACTUAL signed necessary condition
 int_(-L)^L P_delta(u) G_z(a+i(t+u))du=-1+O(1/z+T^-1/512)+o(1).
In particular, by weighted Cauchy-Schwarz and the kernel mass at most 1-delta/H,
 int_(-L)^L P_delta(u)|G_z(a+i(t+u))|^2 du >= (1-o(1))/(1-delta/H) >= 1-o(1).
Errors uniform in beta,t. This is a constant-scale, zero-conditioned signed/energy constraint at a FIXED left margin, not the disproved same-line o(1/log T) criterion. The integration has exponential weight of fixed decay scale, truncated at log T; it is NOT asserted that a fixed unweighted interval captures this bound. No claim of a uniform upper bound for this integral.

### 3. Narrow ratio bandwidth with nonvanishing weight
To expose the arithmetic of the squared constraint, take fixed h=1/8, q=pi/(2h), sinc y=sin(y)/y with continuous value 1 at zero, and the even nonnegative probability weight
 W(u)=h/(4pi) [2 sinc^2(hu)+sinc^2(h(u-q))+sinc^2(h(u+q))].
The standard elementary Fourier transform of sinc^2 (convolution of two box functions) gives, in the angular convention hat W(xi)=int W(u)e^(-i xi u)du,
 hat W(xi)=(1+cos(q xi))/2 * max(1-|xi|/(2h),0).
In particular 0<=hat W<=1, supported on [-1/4,1/4], and hat W(0)=1. Moreover W(u) asymp_h (1+u^2)^-1: the upper bound follows directly, and the lower follows from sin^2(hu)+cos^2(hu)=1 and bounding the two squared denominators by (|hu|+pi/2+1)^2, using continuity at their removable zeros. Hence there is a fixed K>=1 with P_delta<=K W for all real u and every allowed delta. Define the nonnegative real energy
 E_x(t)=int_R W(u)|A_(a,x)(t+u)|^2 du, 1<=x<=X.
At any hypothetical zero the preceding strip identity and Cauchy-Schwarz, applied directly to the finite polynomial, show E_X(t)>=c0 for some fixed c0>0 for sufficiently large T. For example K^-1/2 as a bound for |A| is not needed: the left signed mean has magnitude 1-o(1), so E_X>=(1-o(1))/K. If desired the integral at x=X transfers to actual G_z on |u|<=T/4 with o(1) loss: polynomial squared tail is O(X^(2(1-a))/T)=o(1) since 2(31/32)(1-a)<1, and the uniform approximation transfers the weighted L2 norm on that interval. This second weight is an arithmetic ratio filter; do not confuse its algebraic tails with the exponential strip weight of section 2.

## 018B — Independent elimination of common divisors and short gaps (PAPER-PROVED; D-200)

### 1. Exact primitive-ratio inversion at a maximal cutoff
With the same fixed parameters, put B=sum_(n>1,rough)n^-2a. The absolutely convergent Euler product and Chebyshev dyadic bounds give
 B=prod_(p>z)(1-p^-2a)^-1-1 << z^(1-2a)/log z=o(1).
This uses 2a>1 and the prime tail bound; no zero hypothesis. For 1<=x<=X let D_x=sum_(1<n<=x,rough)n^-2a<=B, O_x(t)=E_x(t)-D_x. Finite expansion and the explicit Fourier multiplier give
 O_x(t)=sum_(1<m,n<=x,rough,m!=n) (mn)^-a exp(-it log(n/m)) hat W(log(n/m)).
The sum is real by pairing. Define C_x(t) by the same sum with the additional restriction gcd(m,n)=1; put E,D,O,C=0 for x<1. Since hat W is supported on [-1/4,1/4] and z>exp(1/4), a nonzero offdiagonal term after dividing out gcd cannot have one reduced index equal to 1: the other reduced index would be rough and exceed z. Grouping by the exact common divisor d (necessarily rough) therefore gives
 O_x=sum_(d<=x,rough) d^-2a C_(x/d).
Finite Mobius inversion on the divisor convolution, using the multiplicatively closed rough set including 1, yields
 C_x=sum_(d<=x,rough) mu(d)d^-2a O_(x/d).
All equalities hold at each individual actual height, not in a statistical average.
Choose x_* an integer cutoff in [1,floor X] maximizing E_x(t), and put E_*=E_(x_*)(t). Since x=floor X gives the same polynomial as X, at a hypothetical zero E_*>=c0. For every y<=X, |O_y|<=E_*+B. Therefore the exact inverse gives
 |C_(x_*)-O_(x_*)|<=B(E_*+B),
 C_(x_*) >= (1-B)E_*-B(1+B).
Thus all common-divisor interactions together cannot supply the main positive offdiagonal requirement at this maximizing cutoff; the primitive sum itself is bounded below by c0/2 for large T. This is relative control at a maximal cutoff, NOT absolute smallness of each gcd class or uniform o(1) of their total at arbitrary cutoffs.

### 2. Absolute removal of small additive gaps
Let theta=7/16<2a-1=15/32. In the primitive sum restrict m<n and write n=m+j. Terms with 1<=j<=m^theta have combined absolute mass (including their conjugates) at most
 2 sum_(m>z) m^-2a floor(m^theta) << z^(1+theta-2a)=z^-1/32=o(1).
We used only roughness m>z, n>=m and |hat W|<=1, so the estimate is uniform in all x,t, independent of zeros. The ratio cutoff also excludes j>(exp(1/4)-1)m. At a hypothetical zero we therefore obtain, for some integer x_*<=X,
 2 Re sum_(z<m<n<=x_*, rough m,n, gcd(m,n)=1, m^(7/16)<n-m<=(exp(1/4)-1)m)
 (mn)^-a exp(-it log(n/m)) hat W(log(n/m)) >= c1,
 for a fixed c1>0 (e.g. c0/4 for large T).
This eliminates the diagonal, every nonprimitive ratio at an energy-maximizing cutoff in the specified relative sense, and all short additive gaps. The remaining sum involves actual coprime integers, not only primes; it is signed and supported on comparable indices with moderately large gaps. The independently proved eliminations above do not estimate this remaining part. A uniform upper bound o(1), or any bound strictly below c1 eventually, for this real sum for all x<=X,t in [T,2T] would exclude the targeted actual zeros. No such estimate is claimed.

### 3. Discriminating test against actual resonance at the shifted line
The old D-191 same-line energy obstruction stays in force. Before investing in the new constant-scale condition, check the actual two-layer mechanism at a=47/64,z=L^(5/2)ell^2. Extend 017F's weighted log-divisor argument to this fixed a>1/2: sum_(p>z,j>=1)p^(-2ja)/(j^2 log p)<<z^(1-2a)/(log z)^2 by the same Chebyshev dyadic summation. Thus the compressed rough-residual operator on length K has norm <= exp(C sqrt(log K) z^(1/2-a)/log z)-1. For K<=T this is O(L^(-11/128)ell^(-47/32)), as follows from 1+(5/2)(1-2a)=-11/64.
For the compact scaled-height probability weight psi_T of 017H, choose any nonzero ordinary R with integer length M<=T^(1/32). Since MX<=T, the FULL product R A_(a,X) has length <=T; its coefficient l2 norm is at most the preceding operator bound times ||c|| by padding to floor(MX) and positive-entry majorization. The 017H Gram upper bound on length <=T and Gram lower bound for R (M/T tends to zero) prove
 <|R|^2 |A_(a,X)|^2>/<|R|^2> << L^(-11/64)ell^(-47/16).
The actual approximation transfers this via weighted L2 triangle inequality to G_z(a+iv). This is an independent uniform energy bound over all such short polynomial weights, not pointwise or strip-local control. For matching lower order within that test class use the 017D two-layer resonator with k=floor(L/(64 log(2z))), length <=T^(1/64). Exact diagonal at u=0 and beta=a is unchanged except the weights p^-a; its negative mean has magnitude >>sqrt(L) z^(1/2-a)/log z by PNT. Smooth Fourier decay of psi_T suppresses all unequal products since MX<=T^(63/64) (any fixed sufficiently high integration order suffices); the approximation error is power-small. Cauchy-Schwarz against the normalized weight gives the matching energy lower order. Thus the constant-scale target of 018A/B is not contradicted by this particular sharp short-resonator test; this does NOT prove the target for actual heights or rule out other resonances. Do not launch another sequence of weighted moment improvements as the main route; the pointwise primitive correlation in section 2 is the discriminating missing estimate.

## Research disposition and provenance
This is a new fixed-left-margin composition of actual sharp approximation (017I/D-178), elementary strip harmonic transfer, narrow ratio filtering, finite gcd/Mobius inversion and independent absolute short-gap elimination. The new arithmetic elimination uses the nonnegativity of the energy before inversion; replacing the maximal-cutoff selection by an arbitrary cutoff is not justified. The remaining coprime moderate-gap sum can still carry the necessary compensation. The specific next research test is a quantitative pointwise signed upper estimate for that remaining sum using actual arithmetic, rather than more analytic witness constants, free phases or short-resonator weights. If that estimate only reproduces the old Type II/correlation barrier of 015, reassess and suspend this route rather than accumulating decompositions. No new high-height zero-free region, no claim of historical novelty. Inputs: pre-cutoff classical Fourier/Poisson strip theory, Chebyshev/PNT and finite Mobius algebra, earlier D-178 and 017D/F/H/I. No new external source consulted, no numerical experiment, independent expert review or Lean verification. PAPER-PROVED research only; M2, 718 accepted formal declarations, FV-014-42 archive COMPLETE, RP-016 EXPLORING, RH OPEN. Concurrent VA-002 closure commit 56ccaa2dcf9b1d4166054b953f461354f61f49f4 reviewed for changed paths and retained as parent; no modifications to its files, verification policies, toolchain or project priorities.


## 018C — Actual-phase cancellation on a moderate-gap sector by truncated double sieve (PAPER-PROVED; D-201)

2026-12-05. Test the explicit primitive correlation left open by 018B, not a new zero detector. Keep a=47/64, d0=3/5, z=L^(5/2)ell^2, X=T^(31/32) and W of 018A. Write r(n)=1_(gcd(n,Q_z)=1), gamma=11/20, d=7/32. For every real T<=t<=2T, 1<=x<=X, the following sector of the primitive correlation has power-small complex sum:
 sum_(T^(3/4)<=m<n<=x, rough m,n, gcd(m,n)=1, m^(7/16)<n-m<=m^gamma, log(n/m)<=1/4)
 (mn)^-a exp(-it log(n/m)) hat W(log(n/m)) = O(T^-1/512).
In particular its real part and its conjugate-paired contribution are negligible independently of any zero. The same proof works with the lower gap restriction omitted. This is an additional sector beyond the absolute short-gap elimination of 018B; not a claim about all moderate gaps.

### A. Control the error from replacing two exact rough indicators
Partition the lower index into dyadic intervals N<=m<2N starting at N=T^(3/4), clipping the last interval and x as required. Write j=n-m, H=(2N)^gamma, D=N^d; here n<=3N eventually. For integer k define the finite truncated Mobius divisor sum r_D(k)=sum_(b|k,b|Q_z,b<=D) mu(b). The exact identity for r(k) gives
 |r(k)-r_D(k)|<=sum_(b|k,b|Q_z,b>D)1, |r_D(k)|<=tau(k).
Consequently |r(m)r(n)-r_D(m)r_D(n)| is at most the first error for m plus tau(m) times the second error for n, by telescoping the product and 0<=r<=1. Keep the exact coprimality indicator and all other restrictions; bound it by one ONLY for estimating this error.
Each index in [N,3N] participates in O(H) ordered pairs in the sector. For every fixed epsilon>0, tau(k)<<_epsilon N^epsilon here. The total weighted absolute error in the dyadic sum is thus
 <<_epsilon N^(1-2a+epsilon) H sum_(b|Q_z,b>D) b^-1
 <= N^(1-2a+epsilon) H D^(-(1-d0)) sum_(b|Q_z)b^-d0
 <= N^(-1/160+epsilon) T^o(1).
Counting multiples uses at most 3N/b when b<=3N, and zero otherwise; no accumulated endpoint term over arbitrarily many divisors. The final budget is the Chebyshev/Rankin estimate from 018A/017I, since z^(1-d0)/log z=o(L). The exponent is 1-2a+gamma-(1-d0)d=-1/160. This controls the actual truncation error without supposing a finite sieve approximation is a pointwise majorant or a uniformly accurate indicator.

### B. Exact coprimality and actual phase on a single progression
Expand r_D(m)r_D(m+j) using d1,d2<=D dividing Q_z. For the remaining exact primitive constraint use
 1_(gcd(m,m+j)=1)=sum_(g|j,g|m) mu(g).
For fixed j,d1,d2,g the conditions d1|m,d2|m+j,g|m are either inconsistent or specify one residue class modulo q=lcm(d1,d2,g) by the CRT. For this fixed j the remaining constraints on m give an interval (possibly empty), including m in [N,2N), m+j<=x, the gap cutoffs, and log(1+j/m)<=1/4. The weight (m(m+j))^-a hat W(log(1+j/m)) has supremum and total variation O(N^-2a) on any such interval: hat W is fixed Lipschitz and the logarithm is monotone with bounded variation. Partial summation therefore permits an unweighted prefix estimate uniformly on that progression.
In the e(y)=exp(2pi i y) convention use f_j(y)=-(t/(2pi))log(1+j/y). For y in [N,2N], 1<=j<=H=o(N), we have
 |f_j''(y)|=(t/(2pi)) j(2y+j)/(y^2(y+j)^2) asymp T j/N^3,
with absolute comparison constants. Along the progression m=m0+qk the second derivative with respect to k is of order T j q^2/N^3. The classical van der Corput second derivative estimate on arbitrary subintervals gives, for q<=N,
 |sum_(m in interval,m=m0 mod q) exp(-it log(1+j/m))|
 << sqrt(T j/N)+ N^(3/2)/(q sqrt(T j)).
Allow a harmless endpoint term; the first summand is >=1 since N<T and j>=1. For q>N at most one integer in the dyadic interval, so the same upper bound remains valid. This is a second-derivative test on actual integer phases with congruences; no exponent-pair assertion for prime or rough-number sums.

Source verification: S. W. Graham and G. Kolesnik, Van der Corput's Method of Exponential Sums (Cambridge University Press, 1991), publicly available publisher excerpt, printed pp. 7-8, Theorems 2.1-2.2 (especially the latter's hypotheses and proof). The original excerpt pages were inspected visually for this application: https://assets.cambridge.org/97805213/39278/excerpt/9780521339278_excerpt.pdf . The book's full text and Chapter 3 condition (3.3.3) are still NOT reviewed; D-178's earlier limitation remains. No purchase needed for this elementary theorem. Source predates cutoff.

### C. Summation and strict power margins
For each j the number of g|j is O_epsilon(N^epsilon). Also q>=lcm(d1,d2), and
 sum_(d1,d2<=D) 1/lcm(d1,d2) <= sum_(b<=D) b^-1 (sum_(v<=D/b)1/v)^2 << (log(2D))^3,
using the gcd decomposition and dropping the reduced coprimality condition in this positive upper bound.
Sum the progression estimates over j<=H, d1,d2<=D and g|j, use |mu|<=1 and the weight variation. The truncated-sieve dyadic sum is bounded by
 <<_epsilon N^(-2a+epsilon) [D^2 sqrt(T/N) H^(3/2) + N^(3/2) T^-1/2 H^(1/2)(log(2D))^3].
The powers are respectively T^(1/2) N^(-113/160+epsilon) and T^(-1/2) N^(49/160+epsilon), with logarithmic factors suppressed in the second. For N>=T^(3/4) the first has power <= -19/640 before epsilon; for N<=X<T the second has power <=-31/160 before epsilon. The truncation error in A has power <=-3/640+o(1)+epsilon. Fix epsilon sufficiently small (e.g. 1/2048), absorb logs and T^o(1), and sum the O(log T) dyadic blocks. The total is O(T^-1/512) with strict margins, uniformly in t and x. This completes the claimed independent sector cancellation.

### D. Quantified limit of this particular method
For general fixed m~N>=T^c, N<=T, 15/32<gamma<1 and divisor exponent d>0, the displayed estimates would require, for a strict power saving from them alone,
 (2/5)d>gamma-15/32,
 1/2+c(2d+3gamma/2-1/2-2a)<0,
 3/2-2a+gamma/2<1/2.
The first two imply gamma<(69/16-1/(2c))/(13/2). For c=3/4 this is 175/312, and even at c=1 it is 61/104. This is a limitation of the stated absolute sieve error and progression bound, not a lower bound on the true sum. In particular they cannot handle gaps comparable with m. Improving constants or repeating the same estimates cannot close 018B. In the remaining sector a different input would be needed to cancel the long-sieve contributions or exploit simultaneous phase cancellation across the two indices. No such input is supplied here.

## 018D — Uniform primitive target requires independent short-prime pointwise cancellation (PAPER-PROVED diagnostic; D-202)

### A. Exact logical scope of the proposed uniform vanishing bound
Write C_x for the full real primitive offdiagonal sum of 018B. Denote by C_x^rem the portion left after removing the absolute short-gap sector of 018B and the actual moderate-gap sector of 018C (including conjugates). By these unconditional estimates, C_x-C_x^rem=o(1) uniformly in t in [T,2T], x<=X. Recall E_x>=0, diagonal D_x<=B=o(1), and the exact identities
 O_x=E_x-D_x=sum_(d<=x,rough)d^-2a C_(x/d),
 C_x=sum_(d<=x,rough)mu(d)d^-2a O_(x/d).
The following two uniform statements are EQUIVALENT:
 (i) C_x^rem(t)<=o(1) for every t in [T,2T], x<=X (upper bound, not an absolute bound assumed);
 (ii) E_x(t)=o(1) uniformly on the same domain.
Indeed (i) gives a uniform upper o(1) for C_x; the positive coefficients in the first identity have total <=1+B, so O_x<=o(1), and E_x>=0 proves (ii). Conversely (ii) and D_x<=B imply |O_x|=o(1); the inverse coefficient absolute mass <=1+B proves |C_x|=o(1). The removed sectors are uniformly negligible. This equivalence is for the uniform VANISHING target, not an equivalence of RH with any of these statements or of the weaker fixed-constant exclusion target with (ii). The maximizing-cutoff necessary condition of 018B remains valid.

### B. An independently significant lower-scale obligation of (i)
Let z<N<Y<=min(exp(1/4)N,z^2); eventually z^2<X. Every rough integer in (N,Y] is necessarily prime, since a composite rough integer has at least two prime factors >z and is >z^2. For any subinterval (N,y] in this range, the residual block
 A_I(v)=sum_(N<p<=y)p^-a-iv=A_(a,y)(v)-A_(a,N)(v)
has weighted L2 norm at t at most E_y(t)^(1/2)+E_N(t)^(1/2).
Choose a fixed smooth compactly supported angular Fourier function equal to 1 on [-1/4,1/4]; its inverse K is Schwartz, and int |K|^2/W is finite by W asymp (1+u^2)^-1. Fourier inversion for the finite polynomial, after modulating by exp(iu log N), gives exactly
 A_I(t)=int_R K(u) exp(iu log N) A_I(t+u)du.
Cauchy-Schwarz implies
 |A_I(t)| <= (int |K|^2/W)^(1/2) (E_y(t)^(1/2)+E_N(t)^(1/2)).
Thus the proposed uniform vanishing primitive target (i) requires
 sup_(T<=t<=2T,z<N<y<=min(exp(1/4)N,z^2)) |sum_(N<p<=y)p^-a-it|=o(1).
Uniform partial summation further gives |sum_(N<p<=y)p^-it|=o(N^a) uniformly over these parameters. For example N=2z and y=exp(1/4)N give prime count asymp N/log N by PNT, so this is a genuine power-scale cancellation obligation (a=47/64), not a consequence of prime count or coprimality; the unweighted Bourgain bound T^kappa sqrt N at this polylogarithmic N is larger even than the trivial integer bound. No independent pointwise estimate of the required strength at these short prime scales has been obtained here. Conversely an actual sequence with block weighted magnitude bounded below would refute the uniform VANISHING target via the reproduced block inequality and equivalence A, but no such sequence is asserted. This is a diagnostic about the true arithmetic, not a free-phase construction.

### C. Disposition
018C removed a nontrivial actual moderate-gap sector, and A-B sharpen the scope of the remaining task. The long-gap portion still requires cancellation of actual joint sieve/phase contributions (related to the 015M/N bottleneck); even the prime-only polylogarithmic portion cannot be treated by gcd elimination or the existing unweighted exponent-pair bound. This does not prove the remaining target false or equivalent to RH, and a zero-conditioned estimate may be weaker than uniform vanishing. Under the stop gate in 018B, pragmatically SUSPEND the specific uniform primitive-correlation upper-bound strategy as the primary route, retaining 018A-D as auxiliary results. Reopen with an independently demonstrated estimate on the remaining signed sector or a genuinely zero-conditioned constraint not requiring uniform smallness of all prime blocks. Next compare a horizontal evolution/differential identity for the actual Euler-removed function with analytic local zero data, requiring an independently estimated error and a strict nonvanishing budget before claiming progress (candidate only; no such ODE estimate proved in this batch). No further generic decompositions or same-class moments as primary work. Earlier D-193 and D-198 suspensions unchanged. RP-016 EXPLORING, M2, 718 accepted, FV-014-42 archive COMPLETE, RH OPEN. Paper-level proofs only, no Lean submission, numerical zeta experiment, independent expert review, policy/priority change, or VA/LV modifications. Exact exponent arithmetic was checked with rational arithmetic; not an interval or formal certificate. Source verification restricted to the pre-cutoff public Graham-Kolesnik excerpt described in 018C; no historical novelty claim.
