# Study 019 — Horizontal differential evolution and prime-only forcing

2026-12-05. RP-016 continuation after D-202. Retain the suspensions D-193, D-198, D-202. The question is whether actual horizontal differential evolution, without division by the function under investigation, supplies a useful independently controlled forcing term at a hypothetical zero. This study proves an actual prime-power absorption estimate and a stable adaptive integration identity. The remaining large-prime convolution is not estimated at the exclusion scale. No new zero-free region.

## 019A — Prime-only differential defect with a power-small independent error (PAPER-PROVED; D-203)

### A. Uniform approximation with a variable truncation length and a derivative margin

Freeze L=log T, ell=log L, d0=3/5, kappa=139/896 from D-178, z=L^(5/2) ell^2, X=T^(31/32), U0=T^(1/64). Let Q_z=prod_(p<=z)p, r(n)=1_(gcd(n,Q_z)=1), F_z(s)=zeta(s)E_z(s), B_x(s)=sum_(n<=x,rough)n^-s, with B_x=0 when 0<x<1.

We need a version of 017I/018A uniform for x as small as X/p^k, not just x>=X, and for sigma extending to the absolutely convergent right boundary. For either fixed b0=3/4 or b0=95/128 and all b0<=sigma<=3, T/2<=v<=3T, 0<x<=2T, we have
 |F_z(s)-B_x(s)| << x^(d0-b0) T^(2 kappa(1-d0)+o(1)).
The o(1) is uniform in x,s; the constants may depend on the two fixed choices of b0.

Proof: for D_H(s)=sum_(n<=H)n^-s and 1<=H<=2T, the dyadic tail argument of 017I A/018A yields
 |zeta(s)-D_H(s)| << L T^kappa H^(1/2-b0).
Indeed all weighted block estimates at exponent sigma>=b0 are bounded by the same estimates with exponent b0 (partial summation constants uniform for sigma<=3). Euler summation at T^(3/2) and the ordinary second derivative bound for blocks comparable to T or longer are dominated by this bound, since kappa-1/2+b0/2>0. The bound applies also to clipped prefixes. At H0=T^(2kappa), the absolute prefix estimate and this tail estimate give |zeta(s)|<<L T^(2kappa(1-b0)); the same error estimate applies to D_H for 0<H<=H0, including H<1. Multiply the appropriate bound by H^(b0-d0): the two expressions meet at H0 and are bounded by L T^(2kappa(1-d0)), since b0>d0>1/2. Exact finite divisor algebra gives
 F_z(s)-B_x(s)=sum_(d|Q_z) mu(d)d^-s (zeta(s)-D_(x/d)(s)).
Use d^-sigma<=d^-b0, H=x/d, and sum with weight d^-d0. Chebyshev bounds give sum_(d|Q_z)d^-d0<=exp(O(z^(1-d0)/log z))=T^o(1) since z^(1-d0)/log z=O(L ell^-1/5). This proves the approximation for all x in the specified range, even x<1. There is no claimed relative approximation if the right side is large.

For b0=3/4, x=X/d for any real d>=1, this gives
 |F_z(s)-B_(X/d)(s)| << T^(-19/896+o(1)) d^(3/4-d0),
 uniformly for 3/4<=sigma<=3, T/2<=v<=3T. Here 2 kappa(1-d0)-(31/32)(3/4-d0)=-19/896.
For b0=95/128,x=X the exponent is -391/28672. By the Cauchy derivative estimate on a fixed radius 1/256 circle about each s with 3/4<=sigma<=2,T<=v<=2T (holomorphy there and uniform approximation on the whole circle), we obtain
 F_z'(s)=B_X'(s)+O(T^-1/128).
The same margin also bounds F_z-B_X on that range. No logarithmic derivative of zeta in the critical strip and no nonvanishing assumption is used.

### B. Absorption of all proper prime powers and first powers through polynomial scale

For any real z<=U<=U0 define holomorphic functions on Re s>1/2 (finite first-prime sum and absolutely locally uniformly convergent proper-power series):
 V_U(s)=sum_(z<p<=U)p^-s + sum_(p>z,k>=2) p^-ks/k,
 P_U(s)=-V_U'(s)=sum_(z<p<=U)(log p)p^-s + sum_(p>z,k>=2)(log p)p^-ks.
The finite polynomial has the exact derivative identity
 -B_X'(s)=sum_(p>z,k>=1,p^k<=X)(log p)p^-ks B_(X/p^k)(s).
Indeed log n=sum_(p^k|n,k>=1) log p, with all prime divisors rough. Define the remaining first-prime forcing
 C_U(s)=sum_(U<p<=X)(log p)p^-s B_(X/p)(s).
The derivative identity holds with the proper-power sum extended to p^k>X by our convention B_(X/p^k)=0.

Replace B_(X/d) by F_z only in the absorbed prime-power terms (first powers p<=U and all proper powers p^k,k>=2). Using A at b0=3/4 and sigma>=3/4, the absolute weighted error is bounded by
 << T^(-19/896+o(1)) [sum_(p<=U)(log p)p^-d0 + sum_(p,k>=2)(log p)p^(-k d0)].
The second sum is an absolute finite constant for fixed d0>1/2 by comparison with the integer sum of (log n)n^-2d0 and the geometric series. The first is O(U^(1-d0) log(2U)) by comparison with integers. Since U<=U0, the worst combined exponent is
 -19/896+(1/64)(1-d0)=-67/4480<-1/128.
Together with the derivative estimate, this proves the actual uniform ODE
 F_z'(s)+P_U(s)F_z(s)=-C_U(s)+O(T^-1/128),
 for 3/4<=sigma<=2,T<=v<=2T and every z<=U<=U0. All errors are independently power-small without a zero hypothesis. Proper powers have not been discarded from the equation: they are included in P_U, not the forcing C_U. This distinction is essential.

At a hypothetical zero rho=beta+it with beta>=3/4 and beta<=1, T<=t<=2T, F_z(rho)=0. More specifically, A shows that the proper-power part of the finite derivative convolution has absolute complex magnitude O(T^(-19/896+o(1))) and the first-power part p<=U0 has magnitude O(T^(-67/4480+o(1))). Here these are bounds for the indicated sums, not absolute bounds on each term individually before the displayed estimate or on the full unabsorbed derivative. At the zero
 F_z'(rho)=-C_(U0)(rho)+O(T^-1/128).
This gives genuine zero-conditioned elimination of small factors from the derivative convolution, even for p up to polynomial size. It does not supply any lower bound for F_z'(rho); a multiple zero is allowed. No proof that C_(U0) is small is inferred.

## 019B — Stable adaptive integrating factor and signed forcing alternative (PAPER-PROVED; D-204)

### A. Right boundary and exact error transport

Put J_U(s)=exp(-V_U(s)), so J_U is nonvanishing and J_U'=P_U J_U. Multiply the ODE by J_U:
 (J_U F_z)'=-J_U C_U+O(T^-1/128 |J_U|).
Let w=L^4 ell^2 and b=1+ell^(-1/2); for all sufficiently large T, z<w<U0 and 1<b<2. At sigma>=b, the absolutely convergent rough Euler product and the absolute bound sum_(n>z)n^-b << z^(1-b)/(b-1)=o(1) imply F_z(s)=1+o(1), V_U(s)=o(1) uniformly for z<=U<=U0. For V_U one may dominate its absolute coefficients by sum_(p>z,k>=1)p^-kb, which is <=sum_(n>z)n^-b by unique prime powers. Thus J_U(b+it)F_z(b+it)=1+o(1) independently of zeros and heights. At U>=w, the forcing for sigma>=b is also independently o(1): |B_(X/p)(s)|<=1+o(1) by the positive rough series at b, and Chebyshev/partial summation gives sum_(p>U)(log p)p^-b<<U^(1-b)(1+(b-1)^-1)=o(1). No information about F_z on sigma<=1 is used for this endpoint estimate.

Suppose rho=beta+it is an actual hypothetical zero with 3/4<=beta<=1,T<=t<=2T. Integrating on the horizontal segment beta<=sigma<=b, with U fixed on that segment, yields
 -int_beta^b J_U(s) C_U(s) d sigma = 1+o(1)+O(T^-1/128 int_beta^b |J_U(s)| d sigma), s=sigma+it.
The orientation and signs follow from J_U F_z being zero at the left endpoint and 1+o(1) at the right endpoint. In particular a stable integrating factor with sup_(beta<=sigma<=b)|J_U(s)|<=T^(1/256) times a bounded factor gives the actual signed necessary condition
 Re int_beta^b J_U(s) C_U(s) d sigma = -1+o(1).
This is valid for the entire range of beta, including multiple zeros. The error is uniform whenever the stated stability holds. Since b-beta<=1/4+o(1), there is some sigma in [beta,b] with Re(J_U(s)C_U(s))<=-4+o(1), by the mean-value inequality for a continuous real integrand. No pointwise exclusion yet; both J_U and C_U depend on actual prime phases.

### B. Unconditional stability at polylog cutoff

At U=w, for 3/4<=sigma<=b,
 |V_w(s)|<=sum_(p<=w)p^-3/4 + sum_(p>z,k>=2)p^(-3k/4)/k
 << w^(1/4)/log w + 1 << L/sqrt(ell)=o(L).
This is the Chebyshev prime budget also used in 017G/J (proper powers absolutely bounded).
Hence sup |J_w|<=T^o(1), and the signed integral condition in A holds unconditionally at ANY hypothetical zero with U=w. This gives an actual, prime-only forcing witness, not an assumption that the logarithm of F_z exists in the strip.

### C. Adaptive cutoff: preserve stability and sharpen the necessary alternative

The absolute prime budget at U0=T^(1/64) is not T^o(1) by the preceding method. It would be invalid to transfer the power-small ODE error through J_(U0) without further control. Fix the hypothetical zero as above and define for w<=u<=U0
 M(u)=max_(beta<=sigma<=b) (-Re V_u(sigma+it)).
Then exp(M(u)) is the maximum modulus of J_u along the segment. The maximum exists by continuity and the segment is compact. M(w)=o(L). As u passes a single prime p>w, the change in the continuous function being maximized has absolute value at most p^-beta<=w^-3/4; therefore the change in its maximum has that bound. M(u) is a finite step function; no monotonicity is asserted or needed.

If M(U0)<=L/256, choose U*=U0. Otherwise choose U* to be the first prime after w at which M crosses or reaches L/256. It exists in this case, and
 L/256 <= M(U*) <= L/256+w^-3/4.
Consequently in BOTH cases U* in [w,U0] is stable, sup |J_(U*)|<=T^(1/256) exp(w^-3/4), and the signed integral and pointwise necessary conditions of A hold with U*. This avoids losing the independent error through an exponentially large factor. The cutoff is permitted to depend on the hypothetical zero, not on an unproved uniform estimate.

In the second case (a cutoff chosen because the endpoint was unstable), some sigma* in [beta,b] has Re V_(U*)(sigma*+it)<=-L/256. The portion p<=w and all proper powers is o(L) uniformly, by B. Therefore for large T
 Re sum_(w<p<=U*) p^(-sigma*-it) <= -L/512.
Convert this to an actual stronger negative logarithmically weighted prime-prefix trace at the fixed exponent 3/4. Put
 S(y)=sum_(w<p<=y)(log p)p^-3/4 cos(t log p), w<=y<=U*.
The positive function h(y)=y^(-(sigma*-3/4))/log y is decreasing on that interval. Exact partial summation gives the preceding real sum as h(U*)S(U*)-int_w^(U*) h'(y)S(y)dy. The total positive multiplier mass is h(w)<=1/log w. If S(y)>-L log w/1024 throughout, this real sum is >=-L/1024, a contradiction. Hence in the instability case necessarily
 S(y)<=-L log w/1024
 for some w<y<=U*. This scale is of order -L ell, stronger than order -L for this particular prefix trace, but it is not claimed to contradict any known pointwise bound. The support and weights differ from 015; no implication of its target without a separate argument.

We obtain a necessary alternative at an actual hypothetical zero:
 (i) stable endpoint U*=T^(1/64), with signed integral of the forcing from primes ABOVE T^(1/64) equal to -1+o(1);
 (ii) an actual prefix y<=U*<=T^(1/64), y>w, with S(y)<=-L log w/1024, AND a stable adaptive cutoff U* with signed integral of the forcing from primes above U* equal to -1+o(1).
This is stronger than treating instability as an unquantified failure of the approximation. Neither alternative has been excluded. It does not show that the extremely negative prefix alone suffices for a zero, or that the remaining integral must be small without further arithmetic input.

### D. Research gate

For C_U the prime-weighted convolution can equivalently be written exactly as
 C_U(s)=sum_(m<=X/U,rough) m^-s sum_(U<p<=X/m)(log p)p^-s.
Every contribution is through first powers of genuine primes, but the weight counts a large prime divisor of an integer with its appropriate logarithm; composites are not removed from the convolution. The unweighted integer exponent-pair estimate of D-178 does not control the inner prime-weighted sum. A sufficient new input would rule out the large negative prefix in C and, at the stable polynomial endpoint, prove Re int_beta^b J_(U0) C_(U0) > -1+eta for some fixed eta>0 uniformly for targeted beta,t (or an independent zero-conditioned bound incompatible with A). Neither has been proved. The signed integral identity is an exact variation-of-constants consequence plus a nontrivial independent arithmetic error estimate; its necessary condition alone cannot prove nonvanishing. Avoid estimating P_U as F_z'/F_z or using analytic continuation of log F_z without an independently justified zero-free region. Do not iterate generic signed moments or force an absolute bound on J_(U0) from a polylog prime budget.

Next test whether the actual large-prime convolution in D admits a new one-sided or zero-conditioned estimate, in particular after reversing its order of summation. If this reproduces the earlier prime-weighted Type II/coherence bottleneck with no new discriminating input, suspend this particular differential exclusion strategy rather than treat the ODE representation itself as a solution. The specific D-193/D-198/D-202 suspensions stay in force; RP-016 remains EXPLORING.

Paper-level proofs only, no historical novelty claim. Inputs: previously audited D-178/017I/018A, classical Cauchy derivative estimate, finite divisor identities, Chebyshev bounds and variation of constants. No new external source, numerical zeta experiment, independent expert review or Lean submission. Rational power exponents were checked exactly; not a formal certificate. No change to policy, priorities, toolchain, FV acceptance, archive or LV/VA files. M2, 718 accepted, FV-014-42 archive COMPLETE, RH OPEN.


## 019C — Larger absorbed cutoff and signed removal of the high-product forcing tail (PAPER-PROVED; D-205)

2026-12-05. Continue the actual arithmetic test of 019B. All parameters of 019A are frozen; write C_(U,x)(s)=sum_(U<p<=x)(log p)p^-s B_(x/p)(s) for 0<x<=X, so the old C_U is C_(U,X). No extra hypotheses about zeros. Two separate improvements are possible, but they must be distinguished from a bound on the whole forcing.

### A. Extend the absorbed first-prime cutoff
Take U1=T^(1/32) instead of U0=T^(1/64). The variable-cutoff bound of 019A and the same absolutely convergent proper-power budget apply unchanged. The first-prime replacement error now has exponent
 -19/896+(1/32)(1-d0)=-39/4480<-1/128.
Thus the entire 019A ODE holds for every z<=U<=U1, with the SAME error O(T^-1/128). In particular at an actual hypothetical zero rho=beta+it, beta in [3/4,1], t in [T,2T], the first-prime contribution through U1 is O(T^(-39/4480+o(1))), the proper-power contribution is O(T^(-19/896+o(1))), and F_z'(rho)=-C_(U1,X)(rho)+O(T^-1/128). A multiple zero remains allowed. The adaptive first-crossing proof of 019B applies verbatim with U1 as the endpoint (w unchanged). All chosen cutoffs have sup|J_U|<=T^(1/256) exp(w^-3/4); the instability alternative now has a negative prefix at w<y<=U1, with the same threshold -L log w/1024. No independent estimate of that prefix.

### B. Remove the entire high-product tail, even after stable integration
Choose Y=T^(15/16). The proof of 019A's variable-cutoff estimate works at x=Y/d. At b0=3/4 the error is
 |F_z(s)-B_(Y/d)(s)| << T^(-37/2240+o(1)) d^(3/4-d0), d>=1.
At b0=95/128,x=Y the power is -659/71680; the same Cauchy radius 1/256 gives F_z'=B_Y'+O(T^-1/128) on 3/4<=sigma<=2,T<=v<=2T.
For z<=U<=U1 the absorbed first-prime error at Y has worst exponent
 -37/2240+(1/32)(1-d0)=-9/2240.
The proper-power error is no larger. Apply the exact log-divisor identity with cutoff Y, extending the proper-power sum with B_(Y/p^k)=0 for p^k>Y. Consequently
 F_z'(s)+P_U(s)F_z(s)=-C_(U,Y)(s)+O(T^(-9/2240+o(1))).
All estimates are uniform in U,s. Subtract from the stronger ODE at X in A:
 C_(U,X)(s)-C_(U,Y)(s)=O(T^(-9/2240+o(1))).
This is a genuinely independent, actual-height signed bound on the whole part of the prime/cofactor convolution with Y<mp<=X (p>U, m rough); it does not depend on the function being zero. It is not an absolute sum bound, a bound on arbitrary subintervals of that product range, or a separate bound on the large-prime and composite-cofactor parts of the tail.
For any stable cutoff of 019B with the extended endpoint U1, the error after horizontal integration is
 |int_beta^b J_U(s)[C_(U,X)(s)-C_(U,Y)(s)] d sigma|
 << T^(-9/2240+1/256+o(1))=T^(-1/8960+o(1))=O(T^-1/17920),
 with b=1+ell^-1/2 and s=sigma+it. The strict rational margin is essential: merely rounding the unintegrated exponent to -1/256 would not justify this transfer. Hence at a hypothetical zero the signed witness becomes Re int_beta^b J_U C_(U,Y)=-1+o(1). The same cutoff stability is preserved and the entire required forcing can be confined below T^(15/16).

### C. Additional shortening at the unconditional polylog cutoff
At U=w=L^4 ell^2, the factor is T^o(1) uniformly by 019B. Choose Y0=T^(27/32) and b0=767/1024=3/4-1/1024. The 019A proof works for this fixed b0 as well, since b0>d0 and kappa-1/2+b0/2>0; all dyadic, partial summation and divisor estimates remain uniform. At x=Y0 the power with this b0 is
 139/1120-(27/32)(767/1024-3/5)=-1871/1146880.
Use Cauchy's estimate on radius 1/2048. At b0=3/4 the variable-cutoff power is even more negative, and the absorbed first-prime mass through w is T^o(1) (indeed w is polylogarithmic); the proper-power mass remains bounded. As in B, subtract the two ODEs. Thus for U=w,
 C_(w,X)-C_(w,Y0)=O(T^(-1871/1146880+o(1))),
 and the integrated difference with J_w is O(T^-1/1024) uniformly. The unconditional-at-a-zero witness at U=w therefore already holds with total product cutoff Y0. This is a separate regime, not a claim that the same length works for polynomial U1. These shortenings follow from independent tail/derivative approximation and absorbed-factor estimates, not from assuming a logarithm of F_z or bounding the unabsorbed forcing.

## 019D — Actual upper-prime Type-I elimination and the differential strategy's remaining obligation (PAPER-PROVED; D-206)

### A. Test the shortened polynomial by genuine Vaughan coefficients
Keep Y=T^(15/16), U<=U1, sigma in [3/4,2], t in [T,2T]. Let P=T^(4/5), A=floor(T^(1/64)), M0=T^(25/32), and r(m)=1_(m rough) including r(1)=1. Since U1<P<Y eventually, split C_(U,Y) into primes U<p<=P and P<p<=Y. The upper part has the following unconditional uniform reduction:
 sum_(P<p<=Y)(log p)p^-s B_(Y/p)(s)
 = D_II(s)+O(T^-1/64),
 where
 D_II(s)=sum_(m>=1 rough, A<j<=M0, n>A, P<jn, mjn<=Y)
       m^-s a_A(j) Lambda(n)(jn)^-s,
 a_A(j)=-sum_(d|j,d<=A)mu(d) (j>A).
No restriction of n to primes is made within this exact Vaughan remainder. The coefficients are actual, not relaxed signed coefficients. Proof follows with all power margins.

First replace the prime sum above P by sum_(P<k<=Y)Lambda(k)k^-s B_(Y/k)(s). The added proper powers have total absolute mass
 << Y^(1/4) sum_(k>P, k=p^h,h>=2) (log p)/k
 << Y^(1/4) P^-1/2 (log(2P))^2.
Here |B_(Y/k)|<=sum_(m<=Y/k)m^-3/4<< (Y/k)^(1/4) for k<=Y, and the count of proper powers in a dyadic block H<k<=2H is O(sqrt H log(2H)) by counting integer bases and exponents. Dyadic summation proves the last tail bound. Its power is -53/320.

Use the exact Vaughan identity of 015E, now both cutoffs A:
 Lambda=Lambda_<=A + mu_<=A*log - mu_<=A*Lambda_<=A*1 + (mu_>A*1)*Lambda_>A.
The first term vanishes on k>P. Fix the outer cofactor m and a dyadic block H<k<=2H with H>=P, clipped by k<=Y/m. For each divisor d in the two Type-I terms, the unweighted inner log-phase sum along k=d l has second derivative estimate O(sqrt T + (H/d)/sqrt T) on every prefix of the inner interval (phase -t log l/(2pi)). The bound includes length less than one by a trivial endpoint estimate. Partial summation with k^-sigma and log l where needed gives weight/variation O(H^-3/4 L) uniformly for 3/4<=sigma<=2. The second Type-I coefficient at d is sum_(uv=d,u<=A,v<=A)mu(u)Lambda(v). Its absolute total is O(A^2 L) and its d^-1 weighted total is O(L^3), by the same positive divisor estimates of 015E. The first Type-I coefficients have smaller budgets. Thus the two terms on the block, before summing m, are O(L^C[ sqrt T A^2 H^-3/4 + H^(1/4)/sqrt T]) for a fixed C. Summing m<=Y/H uses at most O((Y/H)^(1/4)) absolute cofactor mass. Summing dyadic blocks gives
 << L^(C+1) [sqrt T A^2 Y^(1/4)/P+Y^(1/4)/sqrt T].
The first exponent is -11/320, and the second is -17/64. The total is power-small.

For the last Vaughan term a_A(j)=(mu_>A*1)(j), which is zero for j<=A, and equals the displayed negative small-divisor sum for j>A by mu*1=epsilon. Remove the portion j>M0. On a dyadic block M<j<=2M with M>=M0, fix n,m; the two product restrictions clip j to an interval. Expand a_A(j) into d<=A and use the same unweighted second derivative estimate on j=d l. Partial summation gives an inner bound
 << M^-3/4 [A sqrt T+(M/sqrt T)(1+log A)]
 uniformly in the fixed n,m. The remaining absolute weighted outer sum is bounded by
 sum_(mn<=Y/M) m^-3/4 Lambda(n)n^-3/4 << (Y/M)^(1/4)L^2,
 by summing over m first and using sum_(n<=Y/M)Lambda(n)/n<=sum_(n<=Y/M)(log n)/n=O(L^2). Drop all roughness restrictions for this positive upper bound only. Therefore the large-j contribution, summed over dyadic blocks, is
 << L^C Y^(1/4)[A sqrt T/M0+1/sqrt T].
Its first exponent is -1/32, the second -17/64. Absorb all fixed logarithmic factors in the strict margins, including the prime-power replacement error; the total discarded is O(T^-1/64). This proves the reduction. It uses unweighted second derivative estimates already applied in 015E, not any new prime exponential-sum theorem.

For the stable U of 019C the integrated error from this upper-prime reduction is O(T^-3/256) using the J_U bound. At any hypothetical zero we obtain the actual shortened signed condition
 Re int_beta^b J_U(s)[ sum_(U<p<=P)(log p)p^-s B_(Y/p)(s) + D_II(s)] d sigma=-1+o(1).
Thus the high-product tail, upper-prime Type I, large-first-factor Type II, and upper proper powers are eliminated independently. The remaining lower/medium prime portion and actual Type II are NOT bounded. In particular the second derivative estimate for an unweighted progression cannot be applied to Lambda(n) as if it were constant, and the separated phase exp(-it log(jn)) does not give a mixed-derivative gain. The outer cofactor m is retained in the actual Type II, not dropped from a signed estimate. The exact phase factorization and arithmetic coefficients are the same underlying obstruction as 015E, now in a larger product convolution. No assertion of equivalence of the entire two studies or of the remaining estimates being impossible.

### B. Exact integrating-factor interpretation: the limit of an identity
A further diagnostic is possible without any conjecture. For each U>=z put
 H_U(s)=sum_(p>U,k>=2) p^-ks/k,
 F_U(s)=zeta(s) prod_(p<=U)(1-p^-s).
The power series for -log(1-p^-s) converges absolutely for each individual prime on Re s>0. Applying it only to the finitely many primes z<p<=U and using absolute convergence of proper powers on Re s>1/2 gives the exact identity there away from the pole:
 J_U(s) F_z(s)=exp(-H_U(s)) F_U(s).
This is not an analytic continuation of the full Euler product or a choice of logarithm of zeta. H_U is holomorphic and |H_U|<< U^-1/2/log U on sigma>=3/4 by Chebyshev's dyadic prime tail estimate. It is a small multiplicative correction; we do NOT replace exp(-H_U) F_U by F_U+o(1) without a bound on F_U.

Now do NOT assume a zero. For any beta in [3/4,1], t in [T,2T], U in [w,U1] satisfying the same stability condition on [beta,b], integrate the 019C ODE. The independently controlled error after integration gives
 Re int_beta^b J_U C_(U,Y) d sigma
 = Re[exp(-H_U(beta+it)) F_U(beta+it)]-1+o(1).
The o(1) is uniform over these stable choices. The boundary value at b is 1+o(1) as in 019B. By A the same statement holds with the retained lower-prime plus Type-II polynomial replacing C_(U,Y). Hence a uniform strictly positive margin above -1 for the signed forcing integral is, up to the uniform o(1), precisely a strictly positive real-part margin for the further Euler-removed function with its proper-power correction. More explicitly, a fixed margin eta>0 in either inequality supplies a margin eta/2 in the other for sufficiently large T. This is a scope/equivalence diagnostic for these margin statements on stable segments, not an equivalence with RH, not a claim that pointwise real-part positivity is necessary for zero-freeness, and not a proof that all differential approaches are redundant. At an actual zero the signed witness follows from this exact relation, but there is no independent upper/lower estimate of its retained polynomial from the relation itself.

### C. Research disposition
The new estimates in 019C-D are genuine arithmetic exclusions of specific contributions, not just a new representation: larger absorbed cutoff, shorter total-product cutoff with stable error transport, and actual upper-prime Type-I/large-first-factor elimination. Nevertheless the specific strategy of using the horizontal scalar integrating factor and bounding the remaining prime forcing by the available estimates has reached the 019B stop gate: negative prime prefix and retained Type-II/coherence estimates remain OPEN, and the signed margin is exactly tied to the further Euler-removed function. No independent zero-conditioned estimate of the remaining part, and no contradiction to a hypothetical zero, have been obtained. Pragmatically SUSPEND this particular differential exclusion route as primary (not all differential or analytic methods). Retain 019A-D as auxiliary results. Reopen only with an independently demonstrated signed estimate for the actual remainder/prefix or another genuine zero-conditioned constraint not obtained by integrating the same scalar identity. Do not continue merely shortening cutoffs, adding equivalent identities or increasing the number of formal declarations. RP-016 remains EXPLORING; the D-193/D-198/D-202 suspensions stand. Next prioritize a new discriminating analytic/arithmetic input at an actual zero rather than another uniform bound on the same prime/Type-II traces; no specific new successful mechanism claimed in this batch.

Paper-level proofs only; no historical novelty claim. Inputs: 019A/B, 015E actual Vaughan identity and unweighted second derivative estimate, earlier D-178/017I, classical Cauchy estimates, Chebyshev bounds and finite divisor algebra. No new external mathematical source or prohibited material consulted. Rational exponent checks executed (not an independent formal proof). No numerical zeta experiment, independent expert review or Lean submission; no change to toolchain, formal acceptance, policy, project priorities, archive or VA/LV files. M2, 718 accepted, FV-014-42 archive COMPLETE, RP-016 EXPLORING, RH OPEN. No new high-height zero-free region.
