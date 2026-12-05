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
