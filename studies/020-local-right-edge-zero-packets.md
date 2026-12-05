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


## 020C — Quantitative movement of actual cutoff zero packets (PAPER-PROVED; D-209)

2026-12-05. Test the arithmetic persistence idea in 020B by using a single actual coefficient insertion and the full local root multiset, rather than treating cutoffs as independent polynomials. All assumptions and notation of 020A/B remain fixed, including a hypothetical locally rightmost actual zero rho=beta+it, 3/4<=beta<=1, r=32 log(ell)/ell, the common contour |s-rho|=q_T with r/2<=q_T<=r, and the positive common zero count N<=C_0 r L. Take T sufficiently large. This is a zero-conditioned stability/movement result, not a proof of existence of such rho.

### A. Root-polynomial comparison without assuming simple zeros

Use the local coordinate w=(s-rho)/r and Q=q_T/r in [1/2,1]. For each holomorphic f in the normalized approximation family, let P_f(w)=prod_(j=1)^N(w-w_j) where w_j=(lambda_j-rho)/r are the normalized zeros inside the common contour counted with multiplicity. Define the coefficient norm ||P||_1=sum_k |[w^k]P|. All |w_j|<Q<=1. This monic polynomial does not depend on ordering the zeros.

Here is a general finite comparison lemma for this geometry. Let f,g be holomorphic on a neighborhood of the closed contour disk in w, nonzero on |w|=Q and having the same count N there. Suppose sup_(|w|=Q)|g/f-1|<=epsilon<=1/4. Then
 ||P_g-P_f||_1 <= C 3^N epsilon
 with an absolute C. No lower bound on distances between distinct roots is required.
Proof: On a neighborhood of the contour there is the small single-valued branch H=log(g/f) given by the convergent log(1+h) series, |H|<=2 epsilon on the circle (shrink the neighborhood if necessary). For each integer k>=1 the argument principle and integration by parts on the closed contour give
 S_k(g)-S_k(f)=(1/(2 pi i)) int_(|w|=Q) w^k H'(w) dw
               =-k/(2 pi i) int_(|w|=Q) w^(k-1) H(w) dw,
 where S_k is the sum of the kth powers of normalized roots. Thus |S_k(g)-S_k(f)|<=2k epsilon Q^k. Define the reverse root polynomial A_f(u)=u^N P_f(1/u)=prod_j(1-u w_j). Its logarithm on |u|<1 is the convergent series -sum_(k>=1) S_k(f) u^k/k, with value zero at u=0, and similarly for g. On |u|=1/2 the difference of the logarithms has absolute value <=2 epsilon, whereas |A_f(u)|<=(3/2)^N. Therefore |A_g-A_f|<=C epsilon (3/2)^N on that circle. Cauchy coefficient estimates, followed by sum_(j=0)^N 2^j<=2^(N+1), prove the asserted norm bound. Reversal preserves the coefficient norm. This comparison concerns the packet polynomial coefficients, not an individual root matching. The functions may have other zeros outside the contour.

For the actual normalized approximants G_(z,x)=B_(z,x)/E_z, D and zeta in 020A/B, the common modulus lower bound and power-small approximation yield on the contour
 |g/f-1|=O(T^-eta exp(C r L)), eta=1/2048.
The constant is uniform in all admissible parameters; the denominator is bounded below by the zeta bound minus the error. Since N=O(rL)=o(L), 3^N=exp(O(rL)). Thus
 ||P_g-P_f||_1 <= T^(-eta+o(1))
 for all members of this normalized family. Multiplication by E_z does not change its local roots, so the same diameter bound holds for the root polynomials P_(z,x) of the unnormalized B_(z,x). Here and below the o(1) in the powers can be taken uniformly over selected rho and the parameter family. The bound follows from actual approximation, not a new independent exclusion estimate.

### B. Sharp exponent scale of a single actual insertion

Fix any real 2<=z<=Z=L^(5/2)ell^2 and let the integer n satisfy floor(T)+1<=n<=floor(2T) and gcd(n,Q_z)=1. Both cutoffs n-1,n are admissible (>=Y=T^(27/32)) eventually. Exactly,
 B_(z,n)(s)-B_(z,n-1)(s)=n^-s.
On the common contour, |n^-s|<=T^(-beta) exp(O(r L)); also |B_(z,n-1)(s)|>=exp(-C r L) by 020A/B, since |E_z| and its inverse are exp(o(rL)). Apply A with f=B_(z,n-1)(rho+rw), g=B_(z,n)(rho+rw). This gives the upper bound
 ||P_(z,n)-P_(z,n-1)||_1 <= T^(-beta) exp(C_6 r L).

For the lower bound choose any zero w0 of P_(z,n-1) (N>=1). Define h(w)=B_(z,n)(rho+rw)/P_(z,n)(w). The quotient is holomorphic on |w|<=2, with removable singularities at every packet zero, regardless of multiplicity. It may have further zeros. On |w|=2 every factor |w-w_j|>=1, so |h|<=exp(C_2 r L) there by 020A's growth bound. The maximum principle gives the same bound at w0. At s0=rho+rw0 the exact insertion yields B_(z,n)(s0)=n^-s0!=0; hence h(w0)!=0 and
 |P_(z,n)(w0)|=|n^-s0|/|h(w0)|>=T^(-beta) exp(-C_7 r L).
Here n is comparable to T, Re s0 in [beta-r,beta+r], and fixed multiplicative constants are absorbed because rL tends to infinity. Since |w0|<=1 and P_(z,n-1)(w0)=0, evaluation of the difference is bounded by its coefficient norm. Combining,
 T^(-beta-o(1)) <= ||P_(z,n)-P_(z,n-1)||_1 <= T^(-beta+o(1)).
This lower estimate is actual arithmetic input (the monomial is never zero) plus the analytic growth bound. It holds at every rough insertion, including when old or new roots are multiple. If gcd(n,Q_z)>1 the change is exactly zero. In particular successive rough cutoff polynomials cannot share an exact root at any complex s, but near-coincidence is entirely compatible with the estimate.

### C. Total variation of the packet along the cutoff path

Let the path consist of P_(z,k) for integers floor(T)<=k<=floor(2T), with z held fixed. Define its length V_z=sum_(floor(T)<n<=floor(2T)) ||P_(z,n)-P_(z,n-1)||_1 and diameter D_z=max_(k,l on path)||P_(z,k)-P_(z,l)||_1. Since every prime in (T,2T] exceeds Z, there are >>T/log T actual rough insertions by the classical PNT, while there are O(T) insertions in total. Apply B and absorb log T into exp(o(L)):
 V_z=T^(1-beta+o(1)), D_z<=T^(-eta+o(1)).
In particular the ratio V_z/D_z>=T^(1-beta+eta-o(1)) tends to infinity uniformly for beta in [3/4,1]; the diameter is positive by B. For beta bounded away from 1 the length itself diverges. For beta allowed to approach 1 the length assertion is only the displayed exponent-scale estimate, not necessarily divergence. Also sum of squared coefficient-norm increments <=T^(1-2 beta+o(1))=o(1). These are simultaneous actual constraints on motion, not probabilistic estimates of independent roots. The large total variation alone does not contradict the small diameter: a vector-valued path may repeatedly turn and cancel.

## 020D — Actual cancellation of cutoff motion at z=2 and the persistence stop gate (PAPER-PROVED; D-210)

### A. Independent phase estimate for a member of the actual family

To test the possible inference from long total variation to loss of a packet, use the admissible fixed cutoff z=2. The rough integers are exactly the odd positive integers. For all integers floor(T)<=k<=l<=floor(2T) and all s in |s-rho|<=r, independently of any zero hypothesis except the location of the center, we have the actual bound
 |B_(2,l)(s)-B_(2,k)(s)| <= C T^(-beta) exp(O(r L)).
Proof: the difference is sum_(k<n<=l,n odd)n^-s. Write v=Im s, and n=2j+1, theta_j=-v log(2j+1). Along this interval, including the immediately following odd integer for the endpoint identity, consecutive phase increments are
 Delta_j=theta_(j+1)-theta_j=-v log(1+2/(2j+1)).
For v in [T-r,2T+r] and n comparable to T within the specified endpoints, these increments are monotone and belong to the fixed compact interval [-5,-1/2] for sufficiently large T. This interval avoids 2 pi Z. Therefore b_j=(exp(i Delta_j)-1)^-1 has bounded supremum and bounded total variation, uniformly: it is a smooth function of the monotone Delta_j on that fixed interval. The exact identity exp(i theta_j)=b_j(exp(i theta_(j+1))-exp(i theta_j)) and summation by parts give O(1) for every unweighted odd-integer prefix (including empty or one-term cases). A second partial summation with (2j+1)^(-Re s), a positive decreasing weight since Re s>=beta-r>0, gives the asserted O(T^(-Re s)) bound. Since Re s>=beta-r, this is T^(-beta+O(r)). No prime exponential sum, sieve cancellation estimate, density hypothesis or zeta nonvanishing is used in this block estimate. It is an elementary first-derivative-type estimate proved directly here.

### B. Actual sharp diameter, and why the variation test does not exclude the packet

For z=2 apply 020C A to any two cutoffs k,l on the path, using the independent block estimate A rather than the general power-small approximation difference. On the contour, the actual denominator is bounded below by exp(-C r L) from 020A/B. Therefore
 D_2<=T^(-beta+o(1)).
The lower bound from any odd insertion in 020C B shows D_2>=T^(-beta-o(1)). In conjunction with 020C C we obtain the sharp logarithmic scales
 D_2=T^(-beta+o(1)), V_2=T^(1-beta+o(1)), V_2/D_2=T^(1+o(1)).
Thus, at a hypothetical selected actual zero, the packet in this actual arithmetic subfamily would make O(T) nonzero coefficient steps of the same exponent scale as its entire path diameter. The cancellation mechanism for the function increments has been independently demonstrated using the genuine log phases; the root polynomial comparison transfers it even without simple-root assumptions. There is no contradiction between local persistence and accumulated motion. This does not prove that the actual packet exists, that all other z have the same sharp diameter, that its trajectory is a particular geometric curve, or that any uniform nonvanishing claim is false.

### C. Scope and research disposition

020C proves a two-sided, exponent-scale bound for actual packet coefficient movement under single insertion, and 020D proves an actual independent small-block estimate that prevents movement accumulation from serving as a contradiction in a concrete subfamily. Common zero counts and the global diameter bound in 020C A follow from the same uniform approximation and analytic contour, so counting different cutoffs is not counting independent constraints. Nor does exclusion of EXACT shared roots between consecutive polynomials exclude the small root displacements of 020B. The growing-order derivative constraint of 020A has not received an independent arithmetic exclusion estimate either. The z=2 result is a scoped negative diagnostic of this particular movement/variation strategy, not a refutation of all possible packet-based methods or of the still-open derivative constraint.

Under the stop gate of 020B, do NOT promote cutoff-packet persistence or movement to a primary exclusion route; suspend further expansion of this specific detector/variation subroute, retaining 020A-D as useful auxiliary analytic and arithmetic results. Reopen only if an independent quantitative bound on actual local coefficients/derivatives or packet geometry supplies a genuine contradiction, rather than another consequence of uniform approximation. D-193/D-198/D-202/D-206 unchanged. At this stage prioritize a retrospective audit of substantive mathematical dependencies and independent literature on a genuinely different mechanism before committing further detector studies. No new primary mechanism selected, no modification to approved research priorities. RP-016 EXPLORING, M2, 718 accepted formal declarations, FV-014-42 archive COMPLETE, RH OPEN. No new high-height zero-free region. Paper-level proofs only; no external mathematical source consulted (classical PNT already used and the elementary summation estimate proved directly), no historical novelty claim, prohibited material, numerical zeta experiment, Lean submission, independent expert review, policy/toolchain or LV/VA change.
