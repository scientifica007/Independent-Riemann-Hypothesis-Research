# Study 020 — Local right-edge zero packets and robust arithmetic approximation

2026-12-05. RP-016 continuation after D-206 and owner approval of the research redirection. Retain the earlier specific suspensions. Rather than reopen an unsigned-energy, uniform prime-trace or scalar differential exclusion route, test an actual-zero-conditioned analytic property: local rightmost selection supplies a genuine zero-free region to the right, permitting independent bounds on a shrinking neighborhood crossing the hypothetical zero. Combine this with the previously established actual arithmetic approximations. This is an exploratory diagnostic, not a new zero exclusion.

## 020A — Shrinking right-edge growth and nonflatness (PAPER-PROVED; D-207)

### A. Selection and parameters
Let rho=beta+it be an actual nontrivial zero of zeta, 3/4<=beta<=1, T<=t<=2T. Assume rho is locally rightmost in the precise sense of 014K: there is no zero beta'+i gamma with beta'>beta and |gamma-t|<=t^(1/10). The 014K density/selection argument ensures that arbitrarily high zeros in the targeted substrip imply arbitrarily high such selected zeros. We use that existing result, not an assumed global zero-free half-plane. Write L=log T, ell=log L, r=32 log(ell)/ell. Take T sufficiently large throughout, so r>0 and r tends to zero; no explicit numerical threshold is claimed. In particular r L tends to infinity, r L=o(L), and log L=o(r L).

### B. Independent control just to the right
For every v with |v-t|<=L+2, center a disk at 2+iv. Put R3=2-beta-r/4, R2=2-beta-r/2, R1=2-beta-r. For large T these have 1/2<R1<R2<R3<=5/4. The closed outer disk is zero-free by local rightmost selection, and pole-free since its heights are large. The holomorphic logarithm f of zeta on this disk is chosen to agree at the center with the absolutely convergent Euler logarithm. On radius 1/2 it is bounded by an absolute constant (Re s>=3/2); on the outer disk Re f=log|zeta|<=C L by elementary fixed-strip polynomial growth (Euler summation suffices). Borel-Caratheodory on R2 gives max |f|<<L/r, since R3-R2=r/4. Three circles between radii 1/2 and R2 gives
 max_(|s-(2+iv)|<=R1)|f(s)| << (L/r)^q,
 q=log(2R1)/log(2R2).
Uniformly in beta, 1-q=log(R2/R1)/log(2R2)>= r/(2 R2 log(2R2))>=r/3. Hence this bound is O((L/r)exp(-r ell/3))=o(r L). In particular,
 |log|zeta(sigma+iv)||=o(r L) for beta+r<=sigma<=2, |v-t|<=L+2.
Both upper and lower logarithmic bounds hold here. This is a consequence of the selected hypothetical zero and the classical right-hand anchor, not an arithmetic conjecture or a claim of a zero-free strip extending across beta.

### C. Transport an upper bound across the zero
Use the closed rectangle 1/2<=sigma<=beta+r, |v-t|<=L. On the left and horizontal edges log|zeta|<=C L by the same elementary growth bound; on the right edge log|zeta|<=epsilon_T r L with epsilon_T->0 from B. Let sigma_c=(1/2+beta+r)/2, d=beta+r-1/2. For sufficiently large T, d is bounded above and bounded below by 1/4. The harmonic majorant
 H(sigma,v)=epsilon_T r L+C' L[(beta+r-sigma)/d + 2 cos(sigma-sigma_c) cosh(v-t)/cosh L]
 dominates the subharmonic function log|zeta| on the entire boundary for an absolute sufficiently large C'. Indeed the cosine is uniformly positive (and >=1/2) throughout this rectangle. On the right, its contribution is nonnegative; on the left and top/bottom it covers the C L bound. The subharmonic maximum principle also applies at zeros (where log modulus is minus infinity). On the part of |s-rho|<=8r lying in the rectangle, the linear term is O(r), while the horizontal-edge barrier is O(exp(-L)); on the remaining right part use B. This proves the uniform bound
 max_(|s-rho|<=8r) |zeta(s)| <= exp(C_1 r L).
At c=rho+2r, B gives
 |zeta(c)| >= exp(-o(r L)).
The constants and small-o terms are uniform over all selected zeros in the given dyadic height range. This local growth estimate does not bound the values at rho away from zero.

### D. Uniform arithmetic family and growing-order derivative condition
Put Z=L^(5/2)ell^2, Y=T^(27/32). For real 2<=z<=Z and Y<=x<=2T, define Q_z=prod_(p<=z)p, E_z(s)=prod_(p<=z)(1-p^-s), F_z=zeta E_z, B_(z,x)(s)=sum_(n<=x,gcd(n,Q_z)=1)n^-s. On the shrinking closed disk |s-rho|<=8r, all Euler factors are holomorphic and nonzero (Re s>0). Their modulus and its reciprocal are uniformly <=exp(o(r L)). Indeed for sigma>=3/4-8r>=2/3 eventually, the individual logarithm power series gives |log|E_z(s)||<<sum_(p<=Z)p^(-3/4+8r)<<Z^(1/4+8r)=L^(5/8+o(1))=o(r L), using the integer sum bound (no phase cancellation).
Use 019A/019C's variable-cutoff estimate with d0=3/5, kappa=139/896 and b0=767/1024. For T sufficiently large, this disk lies in b0<=sigma<=3,T/2<=v<=3T; the divisor budget is uniformly T^o(1) for all z<=Z since it is bounded by the budget at Z. For every x>=Y the worst exponent is
 2 kappa(1-d0)-(27/32)(b0-d0)=-1871/1146880<-1/1024.
Hence uniformly on the entire disk and over this family,
 |B_(z,x)(s)-F_z(s)|=O(T^-1/1024).
Dividing by the nonvanishing E_z gives the normalized holomorphic approximants G_(z,x)=B_(z,x)/E_z with
 |G_(z,x)-zeta|=O(T^-1/2048).
Also the actual unweighted polynomial D(s)=sum_(n<=t^(5/8)) n^-s of 016E satisfies |D-zeta|=O(T^-1/2048) throughout this disk eventually: 8r<1/4096, 8r<1, so its stated uniform approximation applies at the selected height t. There is no need to use new exponent-pair input.

All functions f in the family zeta, F_z, B_(z,x), G_(z,x), D satisfy
 max_(|s-rho|<=8r)|f(s)|<=exp(C_2 r L), |f(c)|>=exp(-o(r L))
 with one uniform C_2 and uniform small-o terms. This follows from C, the Euler modulus budget and the power-small approximation errors, which are negligible against exp(-o(r L)).
Let m>=1 be the actual multiplicity of rho. For F_z and zeta the first m Taylor coefficients (orders 0,...,m-1) at rho vanish exactly. Cauchy's estimate for the approximation errors on radius 8r implies that, for B_(z,x), G_(z,x) and D, these orders obey
 (2r)^j |f^(j)(rho)|/j! = O(T^-1/2048 4^-j), 0<=j<m.
The same inequality is trivial for the exact functions. Choose K=ceil((C_2+2)r L/log 4). Cauchy on radius 8r shows that at c=rho+2r, for EVERY function in the family, the Taylor tail beyond K has absolute size at most (4/3) exp(C_2 r L) 4^(-(K+1))<=exp(-2r L). The anchor lower bound first proves m<=K (apply to zeta). For each function the sum of its terms of order <m is O(T^-1/2048), and the tail is negligible against its anchor. Thus
 max_(m<=j<=K) (2r)^j |f^(j)(rho)|/j! >= exp(-o(r L)),
 where the small-o is uniform (division by K+1 costs log(K+1)=O(ell)=o(r L)). This is an existence assertion about an order in the indicated range, potentially different for different functions. No positive lower bound on the first derivative alone or on a specified Taylor order is obtained.
In particular m=O(L log ell/ell)=o(L), and for each rough polynomial some integer m<=j<=K=O(L log ell/ell) satisfies
 (2r)^j/j! * |sum_(n<=x,rough) (log n)^j n^-rho| >= exp(-o(r L)).
All lower orders j<m satisfy the preceding power-small estimate. This is a growing-order joint arithmetic constraint at an actual zero, independently anchored by local analytic geometry, not merely the order-zero small-value constraint. It is not a claim of a new general multiplicity theorem or of uniform control at arbitrary heights. The numerical onset of the asymptotic inequalities is not practical from this argument.

## 020B — Common zero-packet contour, multiplicities and proximity (PAPER-PROVED; D-208)

### A. Local factorization lemma with an independent subpower lower bound
Use c=rho+2r as in 020A. Consider any one of the normalized holomorphic functions f=zeta, G_(z,x), D. On |s-c|<=6r, which is contained in |s-rho|<=8r, the preceding uniform bounds hold, and f(c) is nonzero. Jensen's formula gives
 N_f(5r)<=C_0 r L
 for an absolute uniform constant C_0, counting zeros with multiplicity in |s-c|<=5r. For example use a radius in (11r/2,6r) avoiding zeros and the fixed logarithmic gap log(11/10), with the upper and central modulus bounds. This also gives O(r L) zeros in |s-rho|<=r. Choose R in [4r,5r] avoiding zeros of f on its boundary; the radius may depend on f. Let lambda range over its zeros inside this circle, repeated according to multiplicity, and define the disk factors
 b_lambda(s)=R(s-lambda)/(R^2-conj(lambda-c)(s-c)).
They are holomorphic on the closed disk, have modulus one on its boundary and at most one in the disk. The quotient h=f/prod b_lambda is holomorphic and nonvanishing in the disk, with removable singularities at its zeros. By the maximum principle |h|<=exp(C_2 r L); at c its modulus is >=|f(c)|>=exp(-o(r L)). Apply Harnack to the nonnegative harmonic function C_2 r L-log|h| on this disk; for |s-c|<=3r the Harnack ratio is at most (R+3r)/(R-3r)<=7. Therefore
 log|h(s)|>=-C_3 r L,
 |b_lambda(s)|>=|s-lambda|/(8r)
 throughout |s-c|<=3r. Here C_3 is absolute uniform. For all such s, the distance in the latter ratio is <=8r. This is a genuine zero-factor estimate without using a logarithm of zeta on a disk containing its zeros. No assumptions about their simplicity or spacing.

### B. One common shrinking contour for the entire arithmetic family
Apply A only to f=zeta, fixing its R and its N<=C_0 r L zeros lambda. Write d_lambda=|lambda-rho|<=7r. For every real q in [r/2,r] and every s on |s-rho|=q, the reverse triangle inequality gives |s-lambda|>=|q-d_lambda|. Instead of crudely insisting on a distance of order r/N from EACH zero (which would introduce an unaffordable N log N loss), average the logarithms of the distances over q. Uniformly for d in [0,7r],
 (2/r) int_(r/2)^r log(8r/|q-d|) dq <= C_4.
This follows by scaling q/r and d/r; the logarithmic singularity is integrable, and the scaled interval and d/r range are compact. For instance split at distance one from d/r, bounding the remaining logarithm by log 8 and using int_0^1 -log u du=1 for the singular part. The integrands are nonnegative on the specified domain. Summing over zeros and averaging gives a radius q_T in [r/2,r], avoiding their radial distances, with sum_lambda log(8r/|q_T-d_lambda|)<=C_4' N (enlarge the constant if needed). The same q_T works at EVERY point of that circle. Since the circle is inside |s-c|<=3r, A now yields
 min_(|s-rho|=q_T)|zeta(s)| >= exp(-C_5 r L)=T^(-o(1)).
Constants independent of the selected zero; q_T depends on the actual local zero geometry and is not an explicitly computed radius or a zero-free neighborhood. There is at least one zero inside it, namely rho.

Because eta=1/2048 is fixed and r tends to zero, all normalized approximants in 020A have strictly smaller error O(T^-eta) on this SAME circle, for sufficiently large T uniformly over the entire continuum of z,x parameters. Rouche therefore gives
 N_(|s-rho|<q_T)(zeta)=N_(|s-rho|<q_T)(D)=N_(|s-rho|<q_T)(G_(z,x))=N_(|s-rho|<q_T)(B_(z,x))
 for every 2<=z<=Z and Y<=x<=2T, counting zeros with multiplicity. The last equality uses nonvanishing of E_z; F_z likewise has the identical count. All functions are nonzero on the common contour. This is a positive integer <=C_0 r L. It is equality of COUNTS including multiplicity, not equality of individual zero locations, not a matching of individual multiplicities, and not absence of additional zeros elsewhere. In particular, varying the sharp cutoff through all allowed lengths and the Euler removal through all allowed primes cannot eliminate this local packet, assuming the selected zero exists. No arithmetic proof that one of these polynomial families actually has zero-free contours of this type is supplied.

### C. Uniform mutual proximity, without a one-to-one matching claim
A also gives a finer individual necessary condition for the same family. Put eta=1/2048 and choose a fixed k0>0 with C_0 k0<eta/4, for instance k0=eta/(4(C_0+1)). Let d_T=r exp(-k0/r). For any f=zeta,G_(z,x),D, any point s with |s-rho|<=r and distance >=d_T from all the zeros of f in its disk |lambda-c|<R, the factor estimate implies
 log|f(s)| >= -C_3 r L - C_0 r L(log 8+k0/r) >= -eta L/2
 for large T. If there are no zeros in the disk, the same bound holds by the empty product. The constants are uniform. Hence any such point with |f(s)|=O(T^-eta) must lie within d_T of a zero of f in that disk. This applies at every zero of zeta in |s-rho|<=r using each approximant's independent factorization and the uniform approximation; conversely at every zero of an approximant there using the factorization of zeta. Since E_z is nonzero, the same statement is true for the zeros of B_(z,x). In particular the actual selected rho has, for EVERY allowed pair z,x and for D, a polynomial zero within d_T=o(r). The nearby zero need not be inside the original radius r if the starting point is at its edge; no global Hausdorff assertion, injective matching, or correspondence of individual multiplicities follows. The scale is asymptotic and no explicit numerical threshold or constants are certified.

### D. Reflection and scientific scope
The exact functional equation and reality symmetry of the completed xi function send the true packet in the q_T disk to the horizontally reflected disk about 1-conj(rho), preserving multiplicities and count. For the normalized right-side approximants one may also reflect by analytic substitution using the usual zeta functional equation zeta(s)=chi(s)zeta(1-s) and conjugation (all the polynomial/Euler-factor coefficients are real). On the reflected disk chi is holomorphic and nonvanishing at these heights, and 1-s lies in the negative-height conjugate of the original disk. Thus the reflected approximants chi(s)G_(z,x)(1-s), chi(s)D(1-s) preserve the count by the exact substitution; this is not an independent second approximation constraint on the same coefficients. It is invalid to treat the two reflected witnesses as statistically or arithmetically independent without a new input.

The independent analytic information in 020A-B is the local growth/nonflatness and contour modulus obtained from rightmost selection and a right-hand anchor, including logarithmic-distance averaging rather than an N log N separation cost. It makes the arithmetic witness robust under simultaneous cutoff choices and controls a whole local cluster rather than a single small value. This is distinct from the suspended uniform unsigned-energy/phase-insensitive/primitive-correlation/scalar-ODE exclusion mechanisms; it does not show any of those missing estimates. It still does not provide an independent ARITHMETIC contradiction: the actual polynomials may satisfy the joint packet/derivative conditions. Do not assume their zeros are independent as z,x vary, since all approximate the same analytic function. Do not promote agreement of counts to equality of roots or to RH. Reassess before opening a full new primary route. Candidate discriminating test: an actual arithmetic obstruction to persistence of a local zero packet or to the growing-order normalized derivative constraints, proved independently of zeta zero-freeness. If no such input is found, retain 020A-B as auxiliary analytic results without expanding the detector program. No new high-height zero-free region; RP-016 EXPLORING.

Provenance: existing 014K local-rightmost selection (classical Ingham density input), 016E, 019A/C and classical Euler summation, Borel-Caratheodory, three circles, subharmonic maximum principle, Cauchy, Jensen, Harnack, finite Blaschke factors and Rouche. No new external source consulted, no historical novelty claim, no prohibited material, no numerical zeta experiment or independent expert review. Paper-level proofs only, no Lean submission or new formal acceptance; no change to priorities, charter, toolchain, trust, archive or LV/VA work. M2, 718 accepted, FV-014-42 archive COMPLETE, RH OPEN.
