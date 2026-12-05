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
