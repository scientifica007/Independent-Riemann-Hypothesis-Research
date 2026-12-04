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
