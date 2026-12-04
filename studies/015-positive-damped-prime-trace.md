# 015A — Positive-definite exponentially damped prime trace at a locally rightmost zero
2026-12-04. PAPER-PROVED reduction; independent arithmetic bound OPEN. RP-016 active. No new source retrieved; uses the classical Guinand–Weil formula and local selection already screened in 014H, 014K. No claim of historical novelty or of a new high-height zero-free region. The completed FV-014-41 disk is a finite calibration, not evidence for the needed pointwise prime bound.

## 1. Change of mechanism
Instead of requiring a negative total Weil quadratic form or controlling the signs of separated-packet contributions, use a positive-definite taper multiplied by an exponential damping indexed by the horizontal coordinate of the hypothetical zero. This sacrifices a short prime range in exchange for removing the local off-line cluster compensation term entirely. This is a classical-explicit-formula reduction, not a solution to the arithmetic problem.

Let h be any fixed nonzero real even nonnegative C_c^infty((-1/2,1/2)) function with ||h||_2=1, and phi(v)=integral h(u+v)h(u)du. Then phi is smooth, even, supported in [-1,1], nonnegative, phi(0)=1, and its angular Fourier transform is |F_h|^2>=0. Define I=int_0^1 phi(v)dv=(int h)^2/2>0. For t large and a locally rightmost zero rho=beta+it, beta>=3/4, set delta=beta-1/2 in [1/4,1/2], L=C log t for any FIXED C>0. Local rightmost means no zero of greater beta in |gamma-t|<=t^(1/10); 014K justifies sufficiency of examining arbitrarily high locally rightmost zeros by the independent Ingham density bound. Define
 c(v)=phi(v/L) exp(-delta |v|),
 K(z)=int_{-L}^L c(v)exp(ivz)dv.
The test is entire, even and real on the real axis. The cusp of c at zero is allowed: K is O((1+|Re z|)^(-2)) in every fixed strip for each fixed t. Symmetrize K(z-t) for the usual even explicit formula as in 014H.

## 2. Pointwise sign for every local reflected pair
For r>=0 let J_r(x)=int_{-L}^L phi(v/L)exp(-r|v|)exp(ivx)dv. This is nonnegative for all real x: for r=0 it is L times the nonnegative Fourier transform of phi at Lx; for r>0 the transform of exp(-r|v|) is the nonnegative 2r/(r^2+x^2), and multiplication corresponds to convolution of nonnegative transforms. For a reflected pair z=x+-i eta, 0<=eta<=delta, direct expansion gives
 K(x+i eta)+K(x-i eta)=J_(delta-eta)(x)+J_(delta+eta)(x)>=0.
A critical-line zero contributes K(x)=J_delta(x)>=0 individually. This is independent of spacings, multiplicities, size of the local cluster, or the zero density in this window. In particular the target pair contributes
 K(i delta)+K(-i delta)=2 int_0^L phi(v/L)(1+exp(-2delta v))dv >=2 L I.
A multiplicity m gives at least 2mLI. All other local contributions have the same nonnegative sign, including near-maximal clusters from 014K. No assumption about their existence is needed.

## 3. Uniform distant tail and archimedean error
Write K on each half-line of the frequency integral. Integrate by parts N>=2 times on [-L,0] and [0,L]. The boundary terms at +-L vanish by smooth compact support. The order-zero endpoint terms at 0 cancel by continuity; all remaining boundary derivatives at 0 of orders 1..N-1 are bounded uniformly for L>=1, |eta|<=1/2 and delta in [1/4,1/2]. The integral of the N-th derivative on the two halves is O_(phi,N)(L exp(L/4)), since |eta|-delta<=1/4. Thus for |x|>=1,
 |K(x+i eta)| <= O_(phi,N)(|x|^(-2)+L exp(L/4)|x|^(-N)).
The x^(-2) term is not multiplied by exp(L/4). For real x, the stronger uniform envelope O_phi((1+|x|)^(-2)) follows using delta>=1/4 and the exponential decay in both half-line integrals. In particular Fourier inversion gives int_R K(x)dx=2pi c(0)=2pi.

Let W=t^(1/10). The unconditional unit-interval zero count O(log(2+|gamma|)) and the preceding strip bound give the sum of absolute values over |gamma-t|>W at most
 O_(phi,N)(log t/W + L exp(L/4) log t W^(1-N)).
For fixed C choose N>1+10(C/4+1), giving o(1), uniformly in delta. This also bounds pole values at x=-t, eta=+-1/2 by o(1). The classical digamma asymptotic in 014H/M and the uniform real envelope show
 (1/(2pi))int_R K(x-t)[Re psi(1/4+ix/2)-log pi]dx
 =log(t/(2pi))+O_phi(log t/t).
For |x-t|<=t/2 use the difference O((1+|x-t|)/t); integrate against (1+|x-t|)^(-2). On the complement use logarithmic growth and the same envelope. All sums absolutely converge. These estimates permit C to be any fixed constant, not C growing with t; constants and height threshold depend on C and phi.

## 4. Actual one-sided prime trace
Apply the explicit formula from 014H to K(z-t):
 sum_rho K(z_rho-t) = log(t/(2pi)) - 2 S(t,beta,C) + o(1),
 S(t,beta,C)=sum_(2<=n<=t^C) Lambda(n)n^(-beta) phi(log n/(C log t)) cos(t log n).
By local maximality, section 2, and section 3, the zero sum is >=2m C I log t-o(1). Consequently every sufficiently high locally rightmost zero of multiplicity m with beta>=3/4 necessarily satisfies
 S(t,beta,C) <= (1/2-m C I) log t + O(1).
In particular take C=2/I, fixed once h is chosen. Then S<=-(3/2)log t+O(1), even for m=1. Proper prime powers contribute O(1) uniformly, since |phi|<=1, beta>=3/4 and sum_p sum_(k>=2) log(p)p^(-3k/4) converges absolutely (bound by sum_(n>=2) log(n)n^(-3/2)/(1-2^(-3/4))). Therefore the same necessary inequality holds for the prime-only sum
 S_p=sum_(p<=t^C) log(p)p^(-beta) phi(log p/(C log t)) cos(t log p).
There is no positive compensating local zero contribution that can hide the target: additional local pairs only strengthen the necessary negative prime trace. This differs from the separated packet route whose positive off-line compensation term remains open.

## 5. New independent arithmetic target and limitations
For this fixed taper and C=2/I, an unconditional pointwise lower bound S_p(t,beta,C)>=-log t for all sufficiently large t and beta in [3/4,1] would contradict the necessary inequality, hence exclude all sufficiently high zeros beta>=3/4 by 014K. A bound at all locally rightmost hypothetical ordinates, obtained independently of the zero sum or a zero-free assertion, also suffices. More generally any lower bound with fixed coefficient strictly less than 3/2 suffices. This is a SUFFICIENT arithmetic target, not claimed necessary for exclusion. It has not been proved. Trivial absolute bounds on S_p are polynomial in t for beta<1; mean-square, sparse exceptions and mere positivity of the kernel are not pointwise arithmetic control. Do not obtain the lower bound by replacing the finite prime polynomial with an analytically continued log derivative near the same hypothetical zero, or by assuming a zero-free region. That would be circular. For longer C the required coefficient grows, but so does the prime length t^C; there is no free gain. The completed finite calibration does not establish this bound.

Research decision: RP-016 positive-damped trace candidate; retain 014K local maximum selection but no longer require excluding the compensating cluster for this test. Next seek an independent one-sided bound at the actual long prime polynomial, starting with a literature-strength/circularity audit (pre-cutoff sources only) and explicit scale comparison. If unavailable, record the actual obstacle and test a genuinely different arithmetic invariant. No further automatic disk scans. Formalization of the full explicit-formula reduction is not submitted in FV-014-42; the small FV batch only makes the already verified finite disk statement coordinate-free. No local rebuild, no new LV/VA operation, no RH claim.

## 015B — Recover unconditional background and shorten the prime polynomial below the height (PAPER-PROVED)
2026-12-04. Improvement of 015A using its own kernel, the classical Riemann–von Mangoldt count already used in 014K, and elementary Dirichlet-polynomial sampling. No new literature search, no claim of novelty, no new zero exclusion. The required pointwise arithmetic bound remains OPEN.

### 1. A uniform positive background independent of horizontal displacements
Use the notation of 015A. For r in [1/4,1], all real x, and L>=1, the Poisson-transform approximation is
 J_r(x)=2r/(r^2+x^2)+O_phi(L^(-2)).
Indeed extend phi by zero, and use |phi(v/L)-1|<=M_phi v^2/L^2 for every real v (phi even smooth, phi(0)=1; outside [-L,L] the same bound holds with enlarged constant). The difference of the defining integrals is bounded by (M_phi/L^2) int_R v^2 exp(-|v|/4)dv, uniformly in r and x. The full exponential transform is 2r/(r^2+x^2).

Choose a FIXED A>=1 sufficiently large that the unconditional Riemann–von Mangoldt formula gives, for all sufficiently large t,
 N(t+2A)-N(t+A) >= (A/(4 pi)) log t.
This follows from N(u)=u/(2 pi) log(u/(2 pi))-u/(2 pi)+O(log u), by taking A large enough to dominate the two absolute error constants, then taking t large. No assertion of this inequality for a prescribed small A; no explicit numerical value of A is obtained. The interval is contained in the local rightmost window for t sufficiently large.

For x in (A,2A], every reflected pair with 0<eta<=delta has contribution >=J_(delta+eta)(x), by positivity of J_(delta-eta). Here r=delta+eta is in [1/4,1], so for sufficiently large L this is >=1/[4(1+4A^2)] by the Poisson approximation. Each critical-line zero has the same bound with r=delta. Counting multiplicities, a pair corresponds to two zeros, so every zero in this annulus contributes on average at least 1/[8(1+4A^2)]. This argument counts the entire reflected pair at once; it does not assert individual complex kernel values are nonnegative. The target pair at x=0 is distinct from the annulus. Therefore the annulus contribution alone is >=kappa log t, where
 kappa=A/[32 pi (1+4A^2)]>0.
All other local contributions are nonnegative by 015A. The distant tail remains o(1) by 015A for any fixed positive C.

### 2. A prime polynomial of length strictly less than t
Choose C=1-kappa/4, so 0.9<C<1 (from A>=1). A smooth real even nonnegative h supported in (-1/2,1/2), L2 normalized, can approximate the indicator of that interval in L2; by Cauchy–Schwarz its integral tends to 1. Thus choose one such FIXED h with 2I=(int h)^2>=1-kappa/4. Constants and height thresholds may depend on this choice. With L=C log t, the target pair contributes >=2CI log t >= (1-kappa/2) log t. Together with the annulus,
 sum_rho K(z_rho-t) >= (1+kappa/2) log t-o(1).
Applying the exact explicit formula and proper-prime-power bound of 015A now yields
 S_p(t,beta,C) <= -(kappa/4) log t+O(1)
 at every sufficiently high locally rightmost zero beta>=3/4. All implied constants uniform in beta at these zeros. The required sufficient independent lower bound is, for example, S_p>=-(kappa/8) log t at all sufficiently large t and beta in [3/4,1], or on a provably adequate subset of locally rightmost zeros. This is not yet proved. The previous choice C=2/I>=4 (I<=1/2 by Cauchy–Schwarz) is no longer necessary. The gain is qualitative, not an explicit useful numerical constant or a zero-free theorem.

### 3. Independent control of the LONG part, with variable beta and taper
Fix a=9/10<C and let t in [T,2T]. Write S_p=S_short+S_long with cutoff p<=T^a for S_short. Both sums retain the original taper. Let Y=floor((2T)^C), b_p=log(p)p^(-3/4) for T^a<p<=Y, zero on other integer indices. For every beta in [3/4,1] and t in the interval, the additional weight
 w(p)=p^(-(beta-3/4)) phi(log p/(C log t))
 has sup norm <=1 and total variation <=1+int_0^1 |phi'(u)|du on this range (extend phi by zero beyond the cutoff; product variation inequality). Abel summation gives
 |S_long(t,beta,C)| <= V_phi M(t),
 M(t)=max_{u<=Y} |sum_{T^a<p<=u} b_p exp(-it log p)|,
 V_phi=2+int_0^1 |phi'|.
This bound handles varying beta and t without sampling a parameter grid.

For a finite Dirichlet polynomial D(t)=sum_{n<=Y} d_n exp(-it log n), expansion and |log(n/m)|>=|n-m|/Y imply integral over [T-1,2T+1] |D|^2 <= O(T+Y log(2Y)) sum|d_n|^2, by harmonic summation and 2|d_n d_m|<=|d_n|^2+|d_m|^2. The same bound for D' has the extra factor (log Y)^2. For 1-separated t_j in [T,2T], integrate the fundamental theorem of calculus for |D|^2 over disjoint unit intervals centered at t_j; Cauchy–Schwarz bounds sum_j |D(t_j)|^2 <= O((T+Y log(2Y))(1+log Y)) sum|d_n|^2. Since C<1 is fixed this is O(T log T) sum|d_n|^2 for large T. These are arithmetic estimates, not assumptions about zero positions.

Pad the index range to a power of two. Every prefix is a disjoint union of at most O(log Y) dyadic index blocks, at most one per level. Cauchy–Schwarz bounds M(t)^2 by O(log Y) times the sum of squared block polynomials over ALL dyadic blocks. At each level the coefficient supports partition the index set, so summing the sampling bound over all levels yields
 sum_j M(t_j)^2 <= O(T (log T)^3) sum_p |b_p|^2.
Elementary comparison with the integer sum gives sum_p |b_p|^2 <= O(T^(-a/2)(log T)^2). Therefore for any fixed tau>0, the number of separated ordinates where there exists beta in [3/4,1] with |S_long|>tau log T is
 O_(phi,tau)(T^(1-a/2)(log T)^3).
A maximal 1-separated subset of exceptional actual zero ordinates covers all exceptional ordinates by unit-radius intervals; the unconditional local zero count O(log T), including multiplicities, gives O_(phi,tau)(T^(1-a/2)(log T)^4) exceptional zeros in [T,2T]. In particular a=0.9 gives T^(11/20) log^4 T. This is NOT a bound on the number of all off-line zeros; only those exceptional for the long part.

### 4. Remaining short-prime obligation and scope
Choose tau=kappa/16. Outside that exceptional set, |S_long|<=kappa log T/16<=kappa log t/16. For sufficiently large T absorb the fixed O(1) in section 2 into kappa log t/16. At every nonexceptional locally rightmost zero beta>=3/4,
 S_short <= -(kappa/8) log t.
Thus either a long-prime exceptional ordinate, independently counted above, or a short-prime negative trace is necessary. The short part ranges up to T^0.9, still far beyond trivial absolute estimates. A sparse exceptional set can contain ALL hypothetical counterexamples; the known upper density bound O(T^(3/5) log^5 T) is not a lower bound and cannot rule this out. No independent pointwise bound on either part has been obtained. Do not infer high-height exclusion, an improved total density theorem, or a numerical value of kappa from this reduction.

Decision: retain RP-016 positive-damped candidate; 015B is a genuine shortening of the arithmetic obligation relative to 015A, retaining the absence of local opposite-sign compensation. Next seek arithmetic control of short-prime traces at actual locally rightmost ordinates, or a mechanism ruling out exceptional-ordinate containment. Avoid replacing the prime sum by a continued logarithmic derivative at a hypothetical zero. No new Lean declarations in this research-only checkpoint; prior finite certificate remains fixed. Pre-cutoff literature-strength audit of the new construction still pending. RH OPEN.

D-159 (2026-12-04): FV-014-41 archive COMPLETE. Drive folder 1SPoObzyo4zNBeMl0stA_kicgLxSkMAgD under active root 1dCVzg5jC4nV9TV9RRD8tatszqLsGlcsG, exact names, sizes, SHA-256 and parent IDs match D-157. Graph 15886460879 / Drive 1g5vEcccMlirHaLxba5HF95j3IS2SkbkV, 12602521 bytes SHA256 66c9a75597003671a9792d9670b07a3bfc49ff40ec1216cbe829c3650f1ba0a1; validation 15885571565 / Drive 1k7tVPBY1uXxK8f8UZ37atc5g1jygaNSL, 148252 bytes SHA256 c85ccc4fd2afb930382f12f991cf18eec21ef9f9ec9003788790f5211b316567. Service metadata match only; no local rehash or Drive writes.

D-160 (2026-12-04): FV-014-42 FORMAL-VERIFIED at 049feb7cc8aae109ab9f8fa68e73b1056a11ba09. Strict 47422977812/job 145356063791 PASS: 718 exact reports, no missing/duplicate/unexpected names, allowed axioms only. Dependency 47422977928/extract 145356064595/validate 145363858166 PASS: 718 audited roots, 7199 project roots, 65154 module records, 55220 audited kernel declarations, 2156314 edges, 60497 edge sources, zero missing roots/unresolved inside closure; 4614 outside unchanged, retained without individual reclassification. calibration_height14_closed_disk accepted. Archive PENDING: graph 15888429296, 12604102 bytes SHA256 a58a76543a00a63230a11cd108638b6c40eb8adac5db0d50b87bf49f0277fa1a; validation 15887754806, 148287 bytes SHA256 1182217e6b43ed4604d6cca07e41deedb28474a5825f1d87ae2883c7daf30b1f; expiry 2027-03-04. No independent local build, ZIP rehash or graph traversal in this turn.

D-161 (2026-12-04): 015B PAPER-PROVED reduction appended to study 015. Restore unconditional positive background from a fixed annulus (A,2A] using Riemann-von Mangoldt and uniform J_r(x)=2r/(r^2+x^2)+O_phi(L^-2) for 1/4<=r<=1. Annulus >=kappa log t, kappa=A/[32 pi (1+4A^2)]>0, with A sufficiently large but not explicit. Choose fixed C=1-kappa/4 in (0.9,1) and smooth h with 2I>=(1-kappa/4) by approximation to unit interval indicator. Target + annulus >=(1+kappa/2)log t; necessary S_p<=-kappa log t/4+O(1) at locally rightmost zeros beta>=3/4, now length t^C<t, no local opposite-sign compensation. Independent sufficient pointwise lower bound >=-kappa log t/8 remains OPEN. For T<=t<=2T split at T^0.9, variable beta/taper controlled by Abel summation, dyadic maximal prefix and separated sampling gives long-part exceptional zero count O(T^(11/20) log^4 T), not all off-line zeros; nonexceptional local rightmost zeros require short prime trace <=-kappa log t/8. Sparse exceptions may contain all targets; short trace and exceptional containment OPEN. No external new source used or novelty claim; pre-cutoff literature-strength audit pending. Research/documentation only, no new FV or proof/workflow change, 718 accepted, no LV/VA launched. M2, RH OPEN.
