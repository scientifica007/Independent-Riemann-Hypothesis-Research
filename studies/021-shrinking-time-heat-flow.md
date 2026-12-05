# Study 021 — Shrinking-time heat flow: regional persistence and independent late-time clearing

2026-12-05. Exploratory continuation of HA-002/D-212 after owner approval. Use the actual Riemann kernel, not an arbitrary heat polynomial. Test the natural scale tau~1/log t. The results are a regional existence implication for early times (including multiple initial zeros) and an independently proved clearing estimate for a larger constant on that scale. They do not exclude the initial zero or control its individual trajectory. Do not promote this to a primary exclusion route without an independent obstruction to the intervening exit.

## 021A — Uniform Gaussian normalization and positive-time clearing (PAPER-PROVED; D-213)

### 1. Exact two-direction integral representations

Use the Polymath 2019 normalization H_tau(z)=int_0^infinity exp(tau v^2) Phi(v) cos(zv) dv, H_0(z)=xi(1/2+iz/2)/8. Define Xi_tau(s)=8 H_tau(-2i(s-1/2)); Xi_0=xi and partial_tau Xi_tau=(1/4)partial_s^2 Xi_tau. For tau>0,
 Xi_tau(s)=(pi tau)^(-1/2) int_R exp(-u^2/tau) xi(s+u) du,
 xi(s)=(pi tau)^(-1/2) int_R exp(-u^2/tau) Xi_tau(s+i u) du.
For the first identity integrate the two exponentials in the cosine representation after the imaginary shift -2iu in the H coordinate; the Gaussian multiplier is exp(tau v^2). For the second use the real shift 2u in that coordinate, whose Gaussian multiplier is exp(-tau v^2). Fubini in the first identity follows from the Gaussian exponential moment and superexponential decay of Phi, and in the second directly from the bounded cosine modulus at fixed imaginary part of its argument and the same kernel decay. Both hold at every complex s and fixed positive tau; the second is not a reverse zero-free implication.

### 2. Normalize the actual gamma factor

Write s=sigma+it, t positive and large, 2/3<=sigma<=4, L=log(t/(2pi)), A(s)=s(s-1) pi^(-s/2) Gamma(s/2)/2, xi=A zeta. Set alpha=L/2+i b, b=pi/4. Take 0<tau<=4/L, c=tau L, d=c/4. Define
 G_tau(s)=Xi_tau(s)/(A(s) exp(tau alpha^2/4)).
For each fixed K, Stirling (or its logarithmic derivative uniformly in bounded horizontal intervals at high positive height) gives
 A(s+u)/A(s)=exp(alpha u)(1+O_K(t^-1)), |u|<=K.
Indeed A'/A=1/s+1/(s-1)-(log pi)/2+(1/2) Gamma'/Gamma(s/2)=L/2+i pi/4+O_K(t^-1) throughout the segment. No logarithm of zeta is used.

For sufficiently large absolute fixed K, the tails |u|>K of the first exact Gaussian integral, after division by A(s)exp(tau alpha^2/4), are O(t^-10) uniformly in 0<tau<=4/L and 2/3<=sigma<=4. Here is an independent tail justification rather than an extension of the bounded-segment gamma approximation. By xi(s)=xi(1-s) and conjugation, for |u|>K we may evaluate the numerator xi at real part B>=2 and height of absolute value t, with |B|=O(1+|u|). The zeta series there is absolutely bounded. For A(B+it) use |A'/A|<<log(t+B) on B>=2 (uniform sector Stirling), integrate from B=2, and use fixed-strip Stirling for the ratio A(2+it)/A(s). Thus
 |xi(s+u)/A(s)|<=exp(C(1+|u|)log(t+|u|)).
For t large, log(t+|u|)<=log t+|u|. Choose K sufficiently large and then t large, so the exponent is <=u^2/(4tau) for all |u|>K, since 1/tau>=L/4. The normalization exp(tau Re(alpha^2)/4) has modulus at least one eventually. The normalized remaining Gaussian tail is <<exp(-K^2/(2tau)), and K can be enlarged to give the stated power saving. This estimate is uniform even as tau tends to zero faster than any power.

Complete the square in the bounded-segment integral. The exact normalized exponential kernel after the gamma linearization is
 exp(tau b^2/4)(pi tau)^(-1/2) exp(-(u-d)^2/tau) exp(i b(u-d)).
The standard convexity estimate, obtained by interpolation on 0<=B<=1, absolute convergence and the functional equation, gives for any fixed epsilon>0 and B in the compact interval [2/3-K,4+K]
 |zeta(B+it)|<<_(K,epsilon) t^epsilon exp(L g(B)),
 g(B)=0 (B>=1), (1-B)/2 (0<=B<=1), 1/2-B (B<=0).
Logarithmic endpoint losses are included in t^epsilon. To control the gamma-linearization error absolutely, on B=sigma+u in [0,1] complete the square:
 g(sigma+u)-(u-d)^2/c=(1-sigma)/2-c/16-u^2/c.
For B<=0 the corresponding identity is
 g(sigma+u)-(u-d)^2/c=1/2-sigma-(u+d)^2/c.
For B>=1 use the original centered Gaussian. In each case the normalized integral of the remaining real Gaussian is at most one, so the integrated absolute zeta mass is O(t^(1/6+epsilon)), uniformly even for arbitrarily small positive c. The relative O_K(1/t) gamma error and the tail estimate therefore yield
 G_tau(s)= exp(tau b^2/4)(pi tau)^(-1/2)
 int_(-K)^K exp(-(u-d)^2/tau) exp(i b(u-d)) zeta(s+u) du + O(t^-3/4).
In particular |G_tau(s)|<<t^(1/6+epsilon) uniformly in the stated domain. This is an actual shrinking-time approximation; it is not a relative approximation to zeta at an initial zero.

### 3. Independent clearing on the natural time scale

For 3<=c<=4 and 2/3<=sigma<=4, the preceding complete-square identities bound the contributions of B<=1 by O(t^-1/48+epsilon): the middle exponent is <=1/6-3/16=-1/48 and the left exponent <=-1/6. On B>=1 but |u-d|>h0=1/8, the Gaussian tail is O(t^epsilon exp(-h0^2/(2tau)))=O(t^(-1/512+epsilon)), including at B=1. Fix epsilon=1/2048. On |u-d|<=h0, we have Re(s+u)>=2/3+3/4-1/8>1, separated from 1 by an absolute margin. The function exp(i b x) zeta(s+d+x) for real |x|<=h0 has uniformly bounded first and second derivatives by the absolutely convergent Dirichlet series. Taylor at x=0, integrate against the symmetric centered Gaussian (the linear term integrates to zero), and use exp(tau b^2/4)=1+O(tau). The result is
 G_tau(s)=zeta(s+c/4)+O(1/L), 3<=c<=4, 2/3<=sigma<=4.
All constants uniform. The identical proof at sigma=2 works for EVERY 0<c<=4, since the middle and left exponents are <=-1/2 and -3/2 respectively and the central interval stays to the right of 1; it yields the same O(1/L) error. At tau=0 the anchor equality is exact.

On the first domain Re(s+c/4)>=17/12, hence |zeta(s+c/4)|>=1/zeta(17/12)>0 by the absolutely convergent reciprocal series. Thus Xi_tau(s)!=0 throughout this sector when t is sufficiently large and 3<=tau L<=4. This is a statement about the evolved function at a positive time varying with the height, not about zeta at time zero. The entire proof uses classical convexity and gamma growth, not RH, zero selection, or a fixed-positive-time asymptotic extrapolated toward zero.

## 021B — Natural-scale regional persistence via inverse Gaussian saddle (PAPER-PROVED; D-214)

### 1. Statement and uniform local analytic budget

Fix delta0=1/16 and suppose xi(rho)=0 for rho=beta+it, 3/4<=beta<=1, t sufficiently large. No simplicity, local rightmost selection or separation from neighboring zeros is assumed. Let s_c=2+it, R=2-beta+delta0, and D={s:|s-s_c|<R}. Then D contains rho with fixed interior margin delta0, is wholly in Re s>=(beta-delta0)>=11/16>2/3, and is contained in Re s<4. There exists an absolute c_*>0 such that for EVERY 0<=tau<=c_*/L, Xi_tau has at least one zero in D. Here L=log(t/(2pi)); c_* is not numerically optimized or certified explicitly. In the H coordinate this implies existence at positive real coordinate 2t+O(1) and absolute imaginary displacement at least 3/8. It is regional existence, not a continuous branch from rho or equality of a packet's individual roots.

Proof by contradiction at a fixed 0<tau<=c_*/L. Take c_*<=1; we may reduce this absolute constant during the proof, with all analytic budgets first fixed for the larger range 0<tau<=1/L. Normalize instead by the single constant A(s_c), writing F(s)=Xi_tau(s)/A(s_c), holomorphic on the whole disk. For any s in its closure, the height v=t+O(1), L_v=L+O(1/t), tau L_v<=2 eventually. Apply 021A at v in place of t. Fixed-strip Stirling gives
 |A(sigma+iv)| asymp v^(sigma/2+3/2) exp(-pi v/4)
 uniformly for bounded sigma; the ratio to A(s_c) is at most exp(C L). The factor exp(tau alpha(v)^2/4) has modulus at most exp(C L). Consequently |F(s)|<=exp(C L) on the disk. At s_c, the sigma=2 anchor estimate of 021A gives |F(s_c)|>=exp(-C L) (indeed the normalized zeta anchor is bounded below by a fixed positive constant and the heat prefactor has modulus >=1). Constants uniform in beta,t,tau, independently of a zero hypothesis.

If F has no zero in D, define a holomorphic logarithm g there, with imaginary part at s_c chosen in [-pi,pi]. The bounds just proved give Re g<=C L and |g(s_c)|<=C' L. Borel-Caratheodory on two concentric interior disks of radii R-delta0/8 and R-delta0/4 yields |g|<=C_delta L on the smaller disk. Cauchy there gives for phi(u)=g(rho+i u)
 |phi(u)|, |phi'(u)|, |phi''(u)| <= M L on |u|<=delta0/2
 with one fixed absolute M>=1; for the derivative circles take radius delta0/8, which stays inside the smaller disk. This uniform estimate is conditional only on absence of evolved zeros in D. It is not an assumption of zero-freeness at time zero.

### 2. Independent tails for the inverse Gaussian

The exact inverse identity of 021A gives
 xi(rho)/A(s_c)=(pi tau)^(-1/2) int_R exp(-u^2/tau) F(rho+i u) du.
For real |u|<=t/2, the height v=t+u is comparable with t. The uniform bound of 021A, applied with v and tau L_v<=2, and the fixed-strip gamma ratio at differing heights imply
 |F(rho+i u)|<=exp(C_7 L+C_7 |u|)
 for an absolute C_7. Explicitly the exponential part of the gamma ratio is exp(-pi u/4), dominated by exp(pi |u|/4), and its polynomial factors and the positive heat prefactor are bounded by exp(C_7 L). For |u|>t/2 use the exact kernel representation of Xi_tau: at fixed real part beta the modulus of cos(-2i(s-1/2)v_kernel) is at most exp(2|beta-1/2|v_kernel), independently of Im s. Superexponential Phi decay gives a uniform O(1) bound for Xi_tau for tau<=1/2, and |A(s_c)|^-1<=exp(C_8 t) by Stirling. Thus |F(rho+i u)|<=exp(C_8 t) there. These are bounds on the actual evolved entire function, not an assumption on tails of its logarithm.

Set h=delta0/8. For sufficiently large t uniformly in tau<=1/L, the exp(C_7 |u|) term for |u|>=h is absorbed into exp(u^2/(4tau)). Elementary Gaussian tails then bound the normalized integral on h<|u|<=t/2 by O(exp(C_7 L-h^2/(4tau))), and the far part by O(exp(C_8 t-t^2/(8tau))). Constants may be enlarged harmlessly. No zero-free hypothesis is used for these real-line tails.

### 3. Complex saddle and a noncancellation budget

On the local analytic u disk consider the exponent E(u)=-u^2/tau+phi(u). Solve
 u_*=(tau/2) phi'(u_*).
If c_* is small enough that c_* M/2<=min(h/4,1/2), the right-hand side maps the closed disk |u|<=h/4 into itself and has Lipschitz constant <=1/2 by the second derivative bound and convexity of that disk. The contraction theorem gives a unique saddle u_*, E'(u_*)=0, with |u_*|<=tau M L/2. The saddle may be complex; no reality or stationary phase approximation is assumed. Its amplitude satisfies
 |exp(E(u_*))|>=exp(-(M+M^2/4)L),
 since |phi(u_*)|<=M L and |u_*|^2/tau<=tau M^2 L^2/4<=M^2 L/4.

Deform the real segment [-h,h] to u_*+[-h,h], connecting the endpoints by straight segments. All parts lie in |u|<delta0/2, so the integrand is holomorphic there and the deformation is exact. On the displaced horizontal segment with real x in [-h,h],
 E(u_*+x)=E(u_*)-x^2/tau+R(x),
 |R(x)|<=M L x^2/2
 by the saddle identity and Taylor with integral remainder. Hence
 (pi tau)^(-1/2) int_(u_*-h)^(u_*+h) exp(E(u)) du
 = exp(E(u_*))(1+O(M tau L)+O(exp(-h^2/(2tau)))).
For the first relative error use |exp(R)-1|<=|R|exp(|R|) and integrate x^2 against the Gaussian with decay at least exp(-x^2/(2tau)), requiring M tau L<=1; the remaining Gaussian mass loss is the second error. The constants in these O bounds are absolute. Shrink c_* so that the first error is at most 1/4 and the second is eventually at most 1/8.

On either endpoint connector Re(u^2)>=h^2/2 since |u_*|<=h/4. The logarithm estimate bounds the normalized connector errors by O(t^M tau^-1/2 exp(-h^2/(2tau))) with fixed constants (replacing t by exp L changes only constants). Absorb tau^-1/2 into exp(h^2/(4tau)). In comparison with |exp(E(u_*))|, these errors and the independent real-line tails from section 2 are o(1) uniformly if, additionally,
 h^2/(4c_*) > max(M,C_7)+M+M^2/4+10.
The far term exp(C_8 t-t^2/(8tau)) is negligible on this relative scale as well. Such a fixed c_*>0 exists because all constants were obtained before reducing it. This establishes a strict noncancellation budget for the entire inverse integral. In particular its modulus is at least |exp(E(u_*))|/2 for sufficiently large t. But xi(rho)=0 by hypothesis. Contradiction. Therefore F cannot be zero-free in D at any such tau. At tau=0 existence is the original zero. This establishes the claimed natural-scale regional persistence for the actual flow, with multiple zeros allowed.

### 4. A necessary exit event, not an exclusion

Keep exactly the disk D and set tau_late=7/(2L). At every s in its closure the height v=t+O(1), so tau_late log(v/(2pi)) is in [3,4] for large t. The whole closure is in the strip of 021A; hence it contains NO evolved zero at tau_late. At tau_early=c_*/L it contains at least one interior evolved zero by section 3. Joint continuity in tau,s follows from the kernel integral on compact parameter sets. If there were no boundary zero at any tau between these times, the argument principle would keep the interior zero count constant (each function is nontrivial by the right-side anchor). This is impossible. Consequently some tau_cross in [c_*/L,7/(2L)] has Xi_tau_cross(s)=0 on |s-s_c|=R. This is a necessary crossing/event for the regional zero count. No uniqueness or monotonicity of the count is asserted; it need not be the original zero branch, and it is not asserted to be a collision or an arrival on the critical line. Both early persistence and late clearing have independent analytic proofs; their coexistence is perfectly consistent. An exclusion would still require a separate restriction ruling out the exit or otherwise contradicting the intermediate geometry. No such restriction was obtained.

## Research disposition and provenance

This advances D-212 from instantaneous simple-root motion to an actual finite-time regional existence implication, including multiplicities, on the natural inverse-log height scale. The inverse-integral saddle method uses no assertion that zero-free regions propagate backward without an analytic budget. The larger-time estimate is an independent regularization result, not a high-height zero-free region for the original zeta function. There is no contradiction between the two constants or the two domains. The time scale is proved only with unoptimized absolute constants and asymptotic onset; no numerical certificate, exact count persistence, trajectory tracking, or new bound on Newman Lambda is claimed.

The next gate is a genuinely independent constraint on the boundary exit or regional zero geometry on this shrinking-time interval. Do not assume the direction from D-212 prevents exit, extrapolate positive-time clearing back to zero time, or multiply detector counts. Since the intervening exit remains possible, keep Study 021 exploratory and RP-016 EXPLORING. Prior suspensions and priorities unchanged.

Source: D. H. J. Polymath, arXiv:1904.12438v2 (4 Aug 2019), https://arxiv.org/html/1904.12438v2, introduction, normalization and fundamental-solution framework (Sections 1, 4; read selected passages, not all proof or code). The Gaussian identities are derived directly from the stated kernel. The asymptotic proof and inverse saddle budget here use classical Stirling/digamma, convexity and the functional equation, Borel-Caratheodory, Cauchy, contraction, Gaussian integration and the argument principle. No new external post-cutoff mathematical source, prohibited material, novelty claim, numerical zeta experiment, independent expert review, Lean submission, new acceptance, archive or VA/LV operation. PAPER-PROVED only, not formal verification; M2, 718 accepted declarations, FV-014-42 archive COMPLETE, RH OPEN.
