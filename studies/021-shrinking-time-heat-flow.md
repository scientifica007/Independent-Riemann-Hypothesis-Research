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


## 021C — Conditional moving right-edge clearing and localization of the exit (PAPER-PROVED; D-215)

2026-12-05. Test the boundary-exit obligation of 021B using the actual selected-zero geometry, not a hypothetical uniform prime bound. Let rho=beta+it be an actual locally rightmost zero in the sense of 014K (no zero farther right within ordinate distance t^(1/10)), 3/4<=beta<=1. Write L=log(t/(2pi)), ell=log L, c=tau L. For every fixed epsilon>0 and sufficiently large t, uniformly over such selected zeros,
 Xi_tau(s)!=0 if 0<=c<=4, |Im s-t|<=2, 2/3<=sigma=Re s<=4, sigma>=beta-c/8+epsilon.
The conclusion concerns evolved functions at a hypothetical selected zero's height, not global zero-freeness of zeta. We prove it without simplicity of rho.

### A. Local right-edge growth profile on a fixed strip

Use 020A B with r=32 log(ell)/ell=o(1) (the harmless constant change from log t to L does not affect its estimates; equivalently use its original r defined with log t). On beta+r<=B<=2, |v-t|<=log t+2, its logarithm argument gives |log zeta(B+iv)|=o(L) in the branch agreeing with the absolutely convergent Euler logarithm. For B>=2 use absolute convergence. On the reflected line B=1-beta-r the functional equation and fixed-strip Stirling give log|zeta(B+iv)|<=(beta+r-1/2)L+o(L) for the same heights. In the rectangle between 1-beta-r and beta+r and |v-t|<=log t, majorize log|zeta| by the harmonic function
 (beta+r-B)L/2 + o(L) + C L cos(B-1/2) cosh(v-t)/cosh(log t).
Choose a uniform nonnegative o(L) covering both vertical-edge errors, and C large enough to dominate the classical polynomial bound on the horizontal edges; the cosine has a uniform positive lower bound on the rectangle. The subharmonic maximum principle yields for |v-t|<=3 and every B in any fixed bounded interval the uniform profile
 log|zeta(B+iv)| <= L g_beta,r(B)+o(L),
 g_beta,r(B)=0 for B>=beta+r; (beta+r-B)/2 for 1-beta-r<=B<=beta+r; 1/2-B for B<=1-beta-r.
The last sector follows directly by reflection, since 1-B>=beta+r, and the gamma modulus. The estimate is upper only at zeros. All errors are uniform in selected rho and bounded B, not a global zero-density assertion.

In addition, in any fixed positive-margin neighborhood to the right of beta (bounded real parts, |v-t|<=3), a holomorphic branch of log zeta with |log zeta|=o(L) exists on a slightly larger neighborhood, with first and second derivatives o(L) by Cauchy's estimates. To see compatibility of branches, use the locally zero-free right rectangle and normalize its logarithm by the Euler logarithm on Re s>=2. The disks of 020A B have the same branch by their common right-hand anchor. Absolute convergence covers the bounded portion farther to the right. This is conditional local logarithmic control only; it does not extend through the initial zero.

### B. Independent Gaussian tail bound in the moving sector

For s=sigma+iv with |v-t|<=2 put L_v=log(v/(2pi)), c_v=tau L_v=c+o(1), d=c_v/4, b=pi/4. Use the exact normalized Gaussian approximation of 021A at v instead of t. For clarity its part A.2 is valid also for 0<tau<=5/L_v: choose K larger in its far-tail proof, using 1/tau>=L_v/5 instead of L_v/4, and the same completion-of-square bound for absolute integrated zeta mass <=O(v^(1/6+epsilon')) with any fixed epsilon'>0. Its error O(v^-3/4) is unchanged. Thus no endpoint loss at c=4 when v differs slightly from t. We use only that approximation, not the late clearing assertion of 021A.

Write B=sigma+u in the integral and x=u-d. Since sigma>=beta-c/8+epsilon, the center sigma+d>=beta+epsilon+o(1). Choose a fixed h=min(epsilon/16,1/16)>0. For B in the middle sector of A,
 (beta+r-B)/2 -(u-d)^2/c_v
 = (beta+r-sigma)/2-c_v/16-u^2/c_v
 <= -epsilon/2+o(1)-u^2/c_v.
For B in the far-left sector,
 1/2-B -(u-d)^2/c_v
 = 1/2-sigma-(u+d)^2/c_v
 <= -1/6-(u+d)^2/c_v.
For B>=beta+r and |x|>h, the profile is o(L), and the centered Gaussian tail is <=O(exp(-h^2/(2tau)+o(L))). The normalized integrals of the other completed Gaussians are bounded by one. The small change L_v-L=O(1/t) is harmless uniformly for 0<c<=4; the formulae use c_v>0 without a lower bound on it. The fixed bounded phase and prefactor in 021A do not alter these bounds. Therefore after restricting to |x|<=h the omitted normalized integral plus the independent gamma approximation error is O(exp(-k_epsilon L)) for some fixed k_epsilon>0, uniformly in this moving sector and every positive tau under consideration. The bounded K is chosen to contain the central interval. This is an actual heat-tail estimate, not a claim of small absolute error relative to zeta at an initial zero.

### C. Central complex saddle with sublinear logarithmic budget

On the complex disk |x|<=4h, the point s+d+x is a fixed distance to the right of beta for large t, and its height differs from t by at most 3. Use A and Cauchy on a slightly larger disk (the fixed margin permits this) for
 phi(x)=log zeta(s+d+x)+i b x.
Uniformly |phi|, |phi'|, |phi''|<=a_t L there with a_t->0 (enlarge a_t if needed). The contraction x_*=(tau/2)phi'(x_*) has a solution |x_*|<=tau a_t L/2=o(1) within |x|<=h/4 for large t: on that closed disk the map sends it to itself and has Lipschitz constant <=tau a_t L/2=o(1). With E(x)=-x^2/tau+phi(x) we have E'(x_*)=0 and |exp(E(x_*))|>=exp(-o(L)), since |x_*|^2/tau<=tau a_t^2 L^2/4=o(L).
As in the directly proved contour deformation of 021B, deform [-h,h] to x_*+[-h,h] within the analytic disk. On the displaced segment E(x_*+y)=E(x_*)-y^2/tau+R(y) for real y, |R(y)|<=a_t L y^2/2. Normalized integration gives exp(E(x_*))(1+O(tau a_t L)+O(exp(-h^2/(2tau))))=exp(E(x_*))(1+o(1)). The connectors have Re(x^2)>=h^2/2 and log amplitude o(L); their contribution O(tau^-1/2 exp(-h^2/(2tau)+o(L))) is exponentially small in L after absorption of tau^-1/2. By B the omitted real tails and gamma error are likewise negligible relative to exp(E(x_*)). The positive nonzero prefactor exp(tau b^2/4) does not affect nonvanishing. Thus G_tau and Xi_tau are nonzero. At tau=0 the assertion follows directly from local rightmost selection, since sigma>=beta+epsilon. This proves the stated moving right-edge clearing theorem. The coefficient 1/8 is a sufficient boundary slope obtained by the profile, not an asserted optimal rate for the actual flow.

### D. Necessary exit localized to a left cap, at an earlier time

Keep the disk of 021B, delta0=1/16, R=2-beta+delta0, D centered at 2+it. Its closure lies in the strip and height window of the theorem, with leftmost real part beta-delta0. For any fixed 0<epsilon<=1/64, it is cleared at c_late=8 delta0+16 epsilon<=3/4 because beta-c_late/8+epsilon=beta-delta0-epsilon. Retain early persistence of 021B after reducing c_* to at most 1/8. The argument principle ensures a boundary zero event between c_* and c_late. Moreover ANY boundary zero for c in [0,4] must have
 sigma<beta-c/8+epsilon.
Put h_s=sigma-(beta-delta0)>=0. Then necessarily
 0<=h_s<delta0-c/8+epsilon,
 (v-t)^2=2R h_s-h_s^2<=2R(delta0-c/8+epsilon).
In particular c<8(delta0+epsilon). For every fixed epsilon the bounds hold uniformly for sufficiently large selected t. Thus along any arbitrarily high sequence of selected hypothetical zeros there is an exit event with
 c_*<=c_cross<=1/2+o(1)
 (choose the earliest boundary event after c_* up to 3/4, which exists by the fixed-epsilon clearing; apply the cap inequality for each smaller fixed epsilon). All boundary events with 0<=c<=4 satisfy the same asymptotic upper limit and the stated left-cap constraint with every fixed epsilon. The cap need not be attained at its tip. These are improved actual necessary restrictions on boundary events, not an exclusion of the cap, not tracking a particular zero, and not an inference that the original zero collides with another zero. The time variable tau_cross=c_cross/L still has inverse-log scale.

## 021D — Symmetric local-profile heat model saturating the boundary slope (PAPER-PROVED diagnostic; D-216)

### A. Exact family with real symmetry and a locally rightmost root

Test whether the local growth profile, right-edge selection, reflection, heat equation and local zero-reference scale by themselves prohibit the exit. This is a deliberately non-zeta family. Fix beta in [3/4,1), delta=beta-1/2>0. For each sufficiently large positive integer k choose t tending to infinity solving t log(t/(2pi))/2=2 pi k, possible by continuity and strict eventual monotonicity; put L=log(t/(2pi)) and
 M_tau(s)=exp(tau L^2/16) cosh((L/2)(s-1/2))-cosh(L delta/2).
The family depends on t. It is entire, satisfies partial_tau M=(1/4)partial_s^2 M, M_tau(1-s)=M_tau(s), and M_tau(conj(s))=conj(M_tau(s)) for real tau. Initially its zeros are exactly the two lines s=1/2+-delta+4 pi i j/L, j integer, all simple. In particular rho=beta+it is a root and is locally rightmost.

For comparison with A, normalize the initial model by the local exponential gamma-growth proxy (1/2)exp((L/2)(s-1/2)). The normalized function is
 m_0(s)=1+exp(-L(s-1/2))-2 cosh(L delta/2) exp(-(L/2)(s-1/2)).
It has |m_0|<=3 exp(L g_beta,0(sigma)) with an immaterial larger absolute constant if desired: each of its terms is bounded by a constant times the specified piecewise exponential, since sigma between 1-beta and beta gives 1/2-sigma<=(beta-sigma)/2, and below 1-beta the inequality reverses. For sigma>=beta+epsilon, m_0=1+O(exp(-epsilon L/2)) uniformly, and its logarithm and fixed derivatives there are o(L) on slightly smaller margins. Thus the initial normalized growth/anchor profile in 021C holds in this model, with an even stronger right anchor. This exponential is a proxy for the local leading horizontal gamma growth, not the actual gamma factor or the arithmetic zeta function.

The Poisson reference scale used in D-212 is also compatible with this model. At the reference a=beta+delta the two lines have widths delta and 3delta, with spacing h=4 pi/L in ordinates, and t is on their lattice. For P_b(u)=b/(b^2+u^2), the sum h sum_(j in Z) P_b(jh)=pi+O(h) by the integrable first derivative bound for this fixed b>0 (compare each cell with its integral). Thus the two-line reference is L/2+O(1). This does not import any arithmetic logarithmic derivative identity for the model. Its initial root motion also follows directly from the equation below, giving horizontal derivative -(L/8)coth(L delta/2), hence in H-coordinate upper imaginary velocity -(L/4)coth(L delta/2), compatible with D-212.

### B. Actual model exit at the limiting cap time

For c=tau L and as long as q(c)=exp(-cL/16) cosh(L delta/2)>1, the right-hand roots of M_tau are exactly
 s=beta_c+4 pi i j/L,
 beta_c=1/2+(2/L) arcosh(q(c)).
For fixed c<8delta bounded away from 8delta, the elementary arcosh large-argument expansion gives beta_c=beta-c/8+o(1), uniformly on compact such c intervals. When q(c)<=1 all roots have real part 1/2 (solve cosh(w)=q with 0<q<=1). This shows the slope of 021C is attained, up to vanishing error, by a symmetric heat solution consistent with the stated local profile.

Keep exactly the disk of 021B, whose leftmost real coordinate is beta-delta0. The root on the right line at ordinate t reaches its leftmost point when
 c_exit=(16/L) log[cosh(L delta/2)/cosh(L(delta-delta0)/2)]
       =8delta0+o(1)=1/2+o(1).
Before that event the root at t lies in D, and after it no root in the model lies in D (both vertical root lines are left of its leftmost point, or on the central line). Here delta>delta0 and the crossing is before q(c)=1 for large L. The model therefore permits early persistence and late clearing, including an exact boundary crossing at the limiting cap time. It is an explicit compatibility example, not a probability argument and not a counterexample to RH.

### C. Scope, missing global constraint, and disposition

The model has no zeta arithmetic, does not reproduce the actual gamma/xi growth at all complex heights, is a family depending on L, and violates the global Ingham density bound in the targeted substrip at tau=0: it places a right-hand line of zeros throughout a dyadic height interval, with order t log t zeros there for fixed beta>=3/4 rather than O(t^(3/5) log^5 t). It is not claimed to satisfy all previous witnesses or be a candidate alternative Riemann function. It does show that the specific local profile, symmetries, local reference scale and heat dynamics allow precisely the exit constrained in 021C, so these ingredients alone cannot prohibit it. A future genuinely different input might exploit the actual global scarcity of off-line zeros together with evolution, rather than local right-edge data alone; no quantitative contradiction of that kind is proved here.

Under the 021B gate, suspend the specific local-boundary-exit exclusion strategy as a primary route. Retain 021A-D and HA-002 as auxiliary results. Do not infer that all heat-flow methods fail, that the actual exit occurs absent an initial zero, or that the density bound alone supplies a contradiction. Reopen the route only with a demonstrated independent constraint beyond the local profile/model, for example a global-to-local heat-flow estimate using actual sparsity and appropriate time uniformity. No new high-height zero-free region for zeta, no new Lambda bound, no historical novelty claim. Inputs: existing 014K/020A/021A-B, classical functional equation, Stirling, subharmonic maximum principle, Cauchy, Gaussian deformation and elementary cosh/Riemann sum algebra. No new external mathematical source, numerical zeta experiment, Lean submission, independent expert review or VA/LV work. Paper-level proofs only, no new acceptance, policy, priority or archive change. M2, 718 accepted, FV-014-42 archive COMPLETE, RP-016 EXPLORING, RH OPEN.


## 021E — Sparse-defect compatibility under heat evolution (PAPER-PROVED diagnostic; D-217)

### A. Initial sparse model and local normalization

Fix beta in [3/4,1), delta=beta-1/2, t->infinity, L=log(t/(2pi)), z=s-1/2. Define
 P_t(z)=(((z-it)^2-delta^2)((z+it)^2-delta^2))/(-4t^2),
 F_0(s)=P_t(z) cosh(Lz/2).
This is a t-dependent entire family with reflection and conjugation symmetry. Its only off-critical-line zeros are the simple quartet z=+-delta+-it; the other zeros are z=(2j+1)pi i/L. Counting multiplicities and positive ordinates, N_F0(3/4,T)<=1 for every T>0, uniformly in t. Thus the model respects the initial Ingham bound, with considerable margin.

Write w=z-it. Exactly
 P_t(it+w)=(w^2-delta^2)(1-iw/t-(w^2-delta^2)/(4t^2)).
On bounded w this is w^2-delta^2+O(1/t), also in fixed derivatives. The normalized f_0=2 exp(-Lz/2)F_0=P_t(z)(1+exp(-Lz)) obeys log|f_0|<=L max(0,1/2-sigma)+O(1)<=L g_beta,0(sigma)+O(1) for fixed local windows and bounded sigma. On |Im s-t|<=log t+O(1), the polynomial factor is O((1+log t)^2), giving an O(log log t) addition instead. To the right of beta+r with r=32 log(log L)/log L, use the logarithms of w-delta and w+delta with positive real parts and the near-one remaining factors. Their logarithms have absolute value O(log log t+|log r|+1)=o(L) in the growing window (bounded real parts). Fixed positive right margins on bounded windows give O(1) logarithm and first/second derivatives by this factorization and Cauchy. This is a local exponential gamma proxy, not the actual Euler anchor on the full right half-plane.

At a=beta+delta the critical-line lattice has spacing h=2pi/L, horizontal distance 2delta. Uniform shifted Riemann sum for the Poisson kernel (integrable derivative) gives sum L/2+O(1). The four off-line roots contribute O(1) because their horizontal distances are delta and 3delta. Thus the reference scale of 015I/D-212 is respected. The root at beta+it is locally rightmost, simple, and F_0''/F_0'=P_t''/P_t'+L tanh(Lz/2) there = L+O(1); its heat velocity is -L/4+O(1) in s-coordinate, compatible with the one-sided D-212 bound.

### B. Exact flow, motion and exit

Let H_tau=exp((tau/4)partial_z^2), c=tau L, d=c/4,
 Q=P_t+(tau/4)P_t''+(tau^2/32)P_t^(4).
The polynomial heat series terminates. Conjugating the derivative by exp(az) gives H_tau(exp(az)P)=exp(az+tau a^2/4)(H_tau P)(z+tau a/2). Hence
 F_tau(s)=(1/2)exp(tau L^2/16)[exp(Lz/2)Q(z+d)+exp(-Lz/2)Q(z-d)].
This exact entire heat solution preserves both symmetries. For 0<=c<=4, on bounded w, Q(it+w)=w^2-delta^2+O(1/L), uniformly by the polynomial expansion. The same holds at -it by conjugation. Four disjoint circles about the initial polynomial roots, with radii K/L for a sufficiently large fixed K, give via Rouche exactly one root in each and exhaust the quartic. Thus its roots are r_j=+-delta+-it+O(1/L).

Normalize f_tau=2 exp(-tau L^2/16-Lz/2)F_tau=Q(z+d)+exp(-Lz)Q(z-d). On fixed local windows Re z>=eta>0 this is (w+d)^2-delta^2+O(1/L). For 0<=c<=1/2 the positive root w=delta-d stays at least 1/8 to the right of the critical line. Rouche on a K/L circle yields a unique simple root rho_c=beta-c/4+it+O(1/L), uniformly. In the disk D of 021B, leftmost real part beta-delta0, delta0=1/16, Re z>=3/16, so the same polynomial approximation holds on its closure. The negative root remains uniformly outside D. For sufficiently large K, on the boundary and at times 0<=c<=1/4-K/L or 1/4+K/L<=c<=1/2, the modulus of the comparison polynomial dominates the O(1/L) error (distance from positive root to boundary at least K/(4L), negative root separated by a fixed margin). Rouche gives counts one and zero respectively. Continuity and argument principle give a boundary event c_exit=1/4+O(1/L), tau_exit=1/(4L)+O(1/L^2); no claim of monotonicity or unique event within the narrow transition. All events in this time interval lie in that transition.

### C. Uniform sparsity during exit and moving-front compatibility

For 0<=c<=1/2 use four disks of radius r=1/32 about roots r_j-d. Outside all disks the exact quotient bound
 |Q(z-d)/Q(z+d)| <= (1+2d/r)^4
 follows by factoring the quartic. On Re z>=1/4 the exp(-Lz) factor dominates this bounded quotient, excluding zeros there outside the disks. Left disks are outside the sector; right disks (including their boundaries) stay in Re z>=1/16 for large t. On each right disk boundary the same quotient bound applies (other roots separated), so Rouche gives exactly one zero inside each disk. They have opposite large ordinates. Thus N_Ftau(3/4,T)<=1 for every T>0 and 0<=tau<=1/(2L), uniformly in sufficiently large t. No assertion about later times or all critical-line roots.

For the full moving-front interval 0<=c<=4, if sigma>=beta-c/8+epsilon and sigma>=2/3, the real separation of z from every root r_j-d of Q(z+d) is at least epsilon+c/8-O(1/L)>=epsilon/2. The same quotient bound with r=epsilon/2 and exp(-L/6) proves f_tau nonzero there, in particular in the entire 021C tested sector. This is compatibility with that conclusion, not sharpness of its slope for sparse models.

### D. Disposition

The model satisfies the specified local profile/log control, reflection, reference scale, moving clearing, initial Ingham-type bound and uniform sparsity through the exit interval, while exit occurs. It has no actual Euler product or global gamma decay, no Riemann-von Mangoldt count as height goes to infinity for fixed t, and is a t-dependent family. Therefore even adding a bare count bound to the tested local data (including at the evolved times through exit) does not suffice to prohibit the exit. This does not exclude uses of stronger arithmetic-conditioned density/geometry, global growth, a fixed actual function or other independent constraints. For actual zeta, a union of windows of radius T^alpha around sector zeros in [T,2T] has length O(T^(3/5+alpha) log^5 T) by Ingham; relative measure tends to zero for alpha<2/5 (alpha=1/10 gives O(T^(-3/10) log^5 T)). It need not be empty, and cannot rule out the very zeros conditioning the windows. Retain 021E as an auxiliary diagnostic, suspend the bare-count augmentation of local exit as primary. No new actual exclusion.

## 021F — Arithmetic rigidity versus finite zero surgery (PAPER-PROVED diagnostic; D-218)

### A. A globally normalized comparison that preserves nearly all zeros

Let xi(s) be the actual completed Riemann function and z=s-1/2. Choose two distinct positive ordinates gamma_1<gamma_2 of its critical-line zeros (or read the following as conditional on such a choice); conjugation supplies their negatives. Put t=(gamma_1+gamma_2)/2, h=(gamma_2-gamma_1)/2>0 and fix delta in [1/4,1/2). Define the rational multiplier
 R(z)=(( (z-it)^2-delta^2 )((z+it)^2-delta^2))/((z^2+gamma_1^2)(z^2+gamma_2^2)).
The entire function X(s)=xi(s)R(z) is well defined after removable singularities: the simple poles cancel at existing critical-line zeros, even when those zeros have higher multiplicity. It removes one copy of each of the four selected zeros and adds one copy of each reflected off-line quartet (including multiplicities if a new root already exists). Both symmetries remain, and the multiplier is 1+O(|z|^-2) outside a fixed disk. Hence X has order one and preserves the leading global growth of xi there in the relative multiplicative sense, not the exact integral kernel or Euler product. Its total positive-ordinate count differs by at most two at every T and agrees beyond the selected heights; the sector count differs by at most one for every T (zero or one added to the actual count for sigma=3/4). Consequently the actual Riemann-von Mangoldt count and Ingham upper bound persist with O(1) count changes. No RH assumption about the unmodified xi is made; this is a fixed-function comparison, not a claim that all its other roots are on line. No claim about the heat flow of this modified function.

### B. Exact arithmetic obstruction

Write A=2(delta^2+h^2)>0. The coefficients of z^2 in the monic numerator and denominator are respectively 2(t^2-delta^2) and 2(t^2+h^2). Therefore as real x=z->+infinity,
 R(x)=1-A/x^2+O(x^-4),
 R'(x)/R(x)=2A/x^3+O(x^-5).
Normalize X by exactly the same completion factor as xi, giving D(s)=zeta(s)R(s-1/2) in Re s>1. For any ordinary Dirichlet series D(s)=sum_(n>=1) a_n n^-s, a_1=1, absolutely convergent at some real sigma_0, one has
 |D(sigma+iv)-1| <= 2^(-(sigma-sigma_0)) sum_(n>=2)|a_n| n^-sigma_0
 uniformly in v when sigma>=sigma_0. This follows termwise from n>=2. The same estimate holds for zeta on the right. But along the real axis D(sigma)-1=-A/(sigma-1/2)^2+O((sigma-1/2)^-4)+O(2^-sigma), so the modified D cannot admit such a series, even without requiring multiplicativity or the specific zeta prime coefficients. The obstruction is nonzero before taking any high-height limit and is not a zero-free region for zeta.

For large sigma, absolute convergence slightly to the right of sigma_0 also gives D'/D=O(2^-sigma) (absorb log n by increasing the reference abscissa); the extra logarithmic derivative R'/R instead has a nonzero algebraic tail. This exhibits the direction of the defect, not an independent estimate of an actual zeta zero's contribution.

### C. General finite-divisor rigidity

Suppose X_1,X_2 are nonzero entire functions of order at most one, whose common completion factor C(s) gives X_i(s)=C(s)D_i(s) in a right half-plane, where D_i are ordinary Dirichlet series absolutely convergent at some abscissa and normalized by a_1=1. Suppose their zero multisets differ only by finitely many elements with multiplicity. Hadamard factorization (genus at most one, with possible origin factors) implies X_1/X_2=e^(as+b) R(s), R a rational function: cancel the common canonical factors and absorb the finitely many residual exponential factors. Along the positive real axis D_1/D_2=1+O(2^-sigma). A nonzero rational function is asymptotic to K sigma^m there with integer m. The modulus of this relation first forces Re a=0 and m=0. Convergence to 1 then forces Im a=0 (otherwise the phase keeps oscillating) and the constant leading ratio after multiplication by exp(b) equals 1. Any nonconstant normalized rational function has a first nonzero inverse-power Laurent coefficient at infinity, which contradicts exponential decay. Thus X_1=X_2 and D_1=D_2. This is an elementary consequence of classical factorization and Dirichlet normalization; no historical novelty claim.

Equivalently for a balanced finite divisor quotient with monic polynomials, expand log R(s) near infinity: the coefficient of s^-k is minus the signed difference of kth power sums of the two finite zero multisets divided by k. The exponential normalization forces every such difference to vanish, and equality through the common cardinality already forces equal multisets by Newton identities. This is a rigidity of two complete normalized functions under a finite change, not a pointwise sign for the infinite actual zero sum. A nontrivial finite zero modification with an admissible ordinary Dirichlet series would require additional, infinitely many zero changes (or violation of another hypothesis). The theorem does not exclude an actual isolated off-line zero, since there is no known admissible comparison function identical to zeta except for that quartet.

### D. Research gate

021F identifies a genuinely different arithmetic input unavailable in 021D/E and in the finite rational surgery. The obstruction acts only on a comparison of complete functions and does not establish a uniform lower bound for a local residual after arbitrary infinite compensation. Even the exact normalization at infinity cannot be used by assuming an all-on-line comparison with the same other zeros. Do not promote the finite-surgery rigidity into a primary exclusion route. Next test whether actual arithmetic plus zero-conditioned localization yields a quantitative independent residual (or a rigorous obstruction to obtaining one), controlling the contribution of the rest of the actual infinite divisor. Prior suspensions remain. All of 021E/F are paper-level derivations/diagnostics, no new external source or historical novelty claim, no numerical zeta experiment, no independent expert review, no Lean/VA/LV operation, no new formal acceptance or archive. M2, 718 accepted, FV-014-42 archive COMPLETE, RP-016 EXPLORING, RH OPEN.


## 021G — Quantitative arithmetic rigidity for sparse infinite divisor differences (PAPER-PROVED; D-219)

### A. Setup and sublinear-discrepancy rigidity

Let X_i (i=1,2) be nonzero entire functions of order at most one with zeros in a common bounded real strip [A_0,B], with N_i(T)=O(T log(2+T)) counting |Im rho|<=T with multiplicity. In a right half-plane assume X_i=C D_i with a common nonzero completion factor C and ordinary Dirichlet series D_i=sum a_(i,n)n^-s, a_(i,1)=1, absolutely convergent at some abscissa. Cancel common zeros including multiplicities; denote the remaining signed multiset Delta with signs epsilon_rho=+1 for X_1 and -1 for X_2, and let N_Delta(T) count both signs and both ordinate directions with multiplicity. No functional symmetry is needed.

For sufficiently large fixed sigma>B, put G=D_1'/D_1-D_2'/D_2. Absolute convergence, the bound sum_(n>=2)|a_(i,n)|n^-sigma<1 at sufficiently large sigma, geometric expansion of the reciprocal in the absolutely convergent Dirichlet algebra, and differentiation on a slightly smaller right half-plane yield G(s)=sum_(n>=2)b_n n^-s absolutely on Re s=sigma. No constant coefficient occurs. Hadamard factorization of X_i gives, after cancellation,
 Re G(sigma+iv)=K+sum_(rho in Delta) epsilon_rho P_(sigma-beta_rho)(v-gamma_rho),
 P_b(u)=b/(b^2+u^2).
Indeed real parts of the canonical correction 1/rho are absolutely summable at large |gamma| since beta is bounded and N_i=O(T log T); absorb them and the real parts of the exponential factors into K, and include any origin zeros as ordinary 1/s terms. The Poisson sum converges absolutely and uniformly on compact v-intervals. All widths are bounded between positive constants for fixed sigma.

Integrate absolute values over [-T,T] and divide by 2T. Each root with |gamma|<=2T contributes at most pi/(2T); each farther root contributes O_sigma(1/gamma^2). Thus
 (1/(2T)) int_(-T)^T |Re G(sigma+iv)-K| dv
 <= pi N_Delta(2T)/(2T)+O_sigma(sum_(|gamma|>2T) gamma^-2).
If N_Delta(T)=o(T), this tends to zero. The Dirichlet expansion has mean zero on the line (termwise average justified by absolute convergence), hence K=0. Multiplication by exp(iv log m) and averaging for any integer m>=2 extracts b_m m^-sigma/2 from Re G, while its absolute mean tends to zero. All b_m vanish. Therefore D_1/D_2 is constant on the right, tends to 1 there, and X_1=X_2 by the identity theorem. This extends 021F to sublinear, possibly infinite divisor discrepancy under the stated zero strip/count hypotheses.

### B. Smoothed signed Fourier identity and quantitative density lower bound

Fix m>=2, lambda=log m>0, and any real nonnegative compactly supported Lipschitz weight W on R. For convenience choose W=1 on [-1,1], 0<=W<=1, supported on [-1-e,1+e] with arbitrary fixed e>0. From the absolute Dirichlet series and the vanishing of the Fourier transform of an integrable weight at nonzero frequency (also directly by integration by parts for piecewise linear W), one obtains
 lim_(T->infty) (1/T) int_R W(v/T) exp(i lambda v) Re G(sigma+iv) dv
 = (1/2) b_m m^-sigma int_R W(u) du.
The constant K has zero limit. For each root with |gamma|<=2(1+e)T, replace W(v/T) in its Poisson integral by W(gamma/T). The absolute replacement error in the UNNORMALIZED integral is bounded uniformly by
 int_R P_b(u) min(Lip(W)|u|/T,2||W||_infty) du = O_(sigma,W)(log(2+T)/T).
This follows by splitting at |u|=T and using the bounded positive widths. There are O(T log T) such roots, so the accumulated normalized error is O(log^2 T/T). For |gamma|>2(1+e)T, W(gamma/T)=0 and on the support of W(v/T) the Poisson kernel is O_sigma(gamma^-2); the normalized total is O(sum_(|gamma|>2(1+e)T) gamma^-2)=O(log T/T) by dyadic summation. Thus all replacements have o(1) normalized error, independently of signs and multiplicities. The Fourier transform int_R P_b(u)exp(i lambda u)du=pi exp(-b lambda) follows by the elementary contour integral (or direct Poisson Fourier transform). Consequently
 lim_(T->infty) (1/T) sum_(rho in Delta) epsilon_rho W(gamma_rho/T) m^(beta_rho) exp(i gamma_rho log m)
 = (b_m/(2pi)) int_R W(u)du.
This is a fixed-frequency comparison identity, a classical explicit-formula type consequence, not a claim of historical novelty. It uses an independently small smoothing error, not an assumed cancellation of the actual zeros.

Taking absolute values and using beta<=B gives
 |b_m| int W/(2pi) <= m^B (1+e) liminf_(U->infty) N_Delta(U)/U.
Since int W>=2 and e can be arbitrarily small,
 liminf_(T->infty) N_Delta(T)/T >= |b_m|/(pi m^B).
For the first integer m with a_(1,m)!=a_(2,m), b_m=-(a_(1,m)-a_(2,m))log m by the quotient/geometric expansion and minimality. This yields an explicit strictly positive density lower bound for any distinct pair in the class. The comparison is of two complete functions, with all ordinates counted, not a lower bound on off-line zeros of one function. It does not provide the missing actual anti-compensation residual.

## 021H — Simultaneous projection of the rare sector and its arithmetic obstruction (PAPER-PROVED diagnostic; D-220)

### A. Fixed-function projection of all targeted off-line quartets

Use the actual xi, z=s-1/2. Consider all actual zeros beta+i gamma with beta>=3/4 and gamma>0, counted with multiplicity, and their reflected quartets z=+-delta+-i gamma, delta=beta-1/2 in [1/4,1/2]. Any finite low-ordinate issues can be left unchanged by restricting gamma>=1; we use that restriction here and do not make a claim about real zeros. Ingham gives O(T^(3/5)log^5 T) such positive-right zeros up to T. For each quartet replace it by a double zero at z=i gamma and a double zero at z=-i gamma (with the same multiplicity factor), via
 S_(delta,gamma)(z)=(z^2+gamma^2)^2 / [((z-i gamma)^2-delta^2)((z+i gamma)^2-delta^2)].
Define X_flat(s)=xi(s) prod S_(delta,gamma)(z), product over the selected positive-right multiset only. For compact z, each large-gamma factor is 1+O_K(gamma^-2), since the denominator differs from the numerator by 2delta^2(gamma^2-z^2)+delta^4. The sum of gamma^-2 converges; product converges locally normally away from its prescribed poles, with nonzero limiting tail, and all poles cancel against xi with multiplicity. It defines a single entire symmetric function (real conjugation and reflection), not a family at a moving height. Its zero set is precisely the projected multiset; it retains all unselected zeros, makes no assertion that they are on the line, and removes every selected quartet. Counts with multiplicity and absolute ordinates are unchanged at each height.

For clarity on the order condition: in the centered coordinate xi is an even entire function of order one. Pair nonzero roots a,-a in its Hadamard product, so paired factors are 1-z^2/a^2, with convergent sum |a|^-2; evenness eliminates the linear exponential (a possible origin factor has even degree). Multiplying each paired quartet by S replaces just those quadratic factors, up to nonzero normalization constants whose ratios are 1+O(gamma^-2). Thus X_flat has a convergent paired product with the same N(T)=O(T log T) count and bounded real strip. The sum log(1+r^2/|a|^2) is O(r log(2+r)) by integrating the counting bound or splitting dyadically inside/outside r. The resulting maximum modulus bound, plus any finite origin factor, gives order at most one. These arguments use actual xi's established order/count/symmetries and existing Ingham input, not an assumed RH.

### B. Quantitative comparison and the obstruction

If a selected quartet exists, then X_flat differs from xi (it has removed those off-line roots, adding only critical-line roots). Their unsigned signed-divisor discrepancy count is at most eight times the selected positive-right count, hence
 N_Delta(T)=O(T^(3/5)log^5 T)=o(T).
If the quotient D_flat=X_flat/C_xi with the actual common completion factor C_xi admitted an ordinary absolutely convergent Dirichlet series with first coefficient 1, 021G would force X_flat=xi, contradiction. Therefore if the selected multiset is nonempty, D_flat is not such a series even after simultaneous projection of all these possibly infinitely many sparse off-line quartets. Conversely if there are none, D_flat=zeta. This equivalence is diagnostic, not a proof of the existence or arithmetic admissibility of an all-on-line function. It concerns only the selected sector beta>=3/4, gamma>=1.

On a fixed line sigma>1, the real log derivative difference between the two completed functions has Poisson representation as in 021G (regardless of a Dirichlet representation for X_flat). For this specific product its real constant can be taken zero: the logarithmic derivative of each S is exactly the finite signed sum of reciprocals with no constant, and the locally normally converging product permits differentiation away from zeros/poles; the real Poisson sums converge absolutely. Consequently
 (1/(2T)) int_(-T)^T |Re (X_flat'/X_flat-xi'/xi)(sigma+iv)| dv
 = O_sigma(T^(-2/5)log^5 T).
Indeed the near contribution is at most pi N_Delta(2T)/(2T) and the far tail O(sum_(|gamma|>2T) gamma^-2)=O(T^(-7/5)log^5 T). The discrepancy is therefore invisible in this averaged absolute norm asymptotically, yet would be exactly forbidden by arithmetic recurrence if both functions admitted normalized ordinary Dirichlet series. This demonstrates why an averaged small residual is insufficient for the actual pointwise exclusion.

### C. Scope and disposition

The genuinely new ingredient relative to 021F is sparse-infinite comparative rigidity and a quantitative Fourier-density lower bound for complete Dirichlet functions, followed by fixed-function sector projection and a proved average budget. Neither the spectral identity nor the density lower bound constructs an admissible comparison independent of the assumed zero, or bounds the signed contribution of all remaining actual zeros at that zero. Do not infer RH, a new zero-free region, or a lower bound on the count of actual off-line zeros from comparison rigidity. Keep 021G/H as auxiliary; no new primary exclusion route. The next gate requires an independently arithmetic-admissible comparison or a localized actual residual not based on assuming the admissibility of the projected function. Prior suspensions and priorities unchanged. No new external mathematical source, historical novelty claim, numerical zeta experiment, Lean/CI/VA/LV operation, expert review or new formal acceptance/archive. M2, 718 accepted, FV-014-42 archive COMPLETE, RP-016 EXPLORING, RH OPEN.


## 021I — Arithmetic lower bound on precision of vertical recurrence (PAPER-PROVED; D-221)

### A. Full right-line recurrence cannot have polynomial precision

Fix sigma>1 and define E_sigma(tau)=sup_(v in R)|zeta(sigma+i(v+tau))-zeta(sigma+iv)|, tau>0. Absolute convergence gives the difference Dirichlet series with coefficients c_n=n^-sigma(n^-i tau-1). Averaging against exp(iv log n) over expanding symmetric intervals extracts c_n (termwise dominated convergence), hence |n^-i tau-1|<=n^sigma E_sigma(tau). This uses actual zeta coefficients, not a comparison function.

For any fixed integer k>=1, the forward finite difference satisfies
 Delta^k log n=sum_(j=0)^k (-1)^(k-j) binom(k,j)log(n+j)
 =(-1)^(k-1)(k-1)! int_([0,1]^k)(n+x_1+...+x_k)^-k dx
 =(-1)^(k-1)(k-1)! n^-k(1+O_k(1/n)).
Choose n=floor(((k-1)! tau/pi)^(1/k)), so tau Delta^k log n->(-1)^(k-1)pi and |exp(-i tau Delta^k log n)-1|->2. For unit complex numbers u_j=(n+j)^-i tau, the left side is the distance to 1 of their product with integer exponents (-1)^(k-j)binom(k,j). Telescoping the product and using |u^m-1|<=|m||u-1| for any integer m gives
 |exp(-i tau Delta^k log n)-1| <= 2^k (n+k)^sigma E_sigma(tau).
Consequently for every fixed k, E_sigma(tau)>=c_(sigma,k) tau^(-sigma/k) for all sufficiently large tau. For every a>0 choose k>sigma/a; then tau^a E_sigma(tau)->infinity. This does not contradict uniform almost periodicity, which gives relatively dense shifts for each FIXED positive tolerance, not polynomially decreasing tolerance at large shifts.

### B. Polynomial-length windows have the same obstruction

For H>0 and any real v_0 define E_(sigma,H)(tau;v_0) as the supremum of the same absolute difference over |v-v_0|<=H. Integrating the absolutely convergent series times exp(iv log n) on this interval and dividing by 2H gives c_n plus an error bounded by
 sum_(m!=n) |c_m| min(1,1/(H|log(m/n)|)) <= C_sigma n/H.
Indeed for integers m!=n the logarithmic gap is at least log(1+1/n)>=1/(2n), and sum |c_m|<=2 zeta(sigma). The bound is uniform in v_0 and tau. Thus |n^-i tau-1|<=n^sigma(E_(sigma,H)+C_sigma n/H). Apply the same finite-difference product at the chosen n: for all sufficiently large tau,
 E_(sigma,H)(tau;v_0)>=c_(sigma,k) tau^(-sigma/k)-C_(sigma,k)tau^(1/k)/H.
Given a,b>0 and H>=tau^b, take k>max(sigma/a,(sigma+1)/b). Then tau^a inf_(v_0) E_(sigma,H)(tau;v_0)->infinity, uniformly also over H>=tau^b. This is a quantitative actual arithmetic obstruction to a whole-line or polynomial-window polynomial-accuracy recurrence premise. It says nothing about a fixed or polylogarithmic-length window or about recurrence at fixed tolerance. No historical novelty claim.

## 021J — Short-window analytic transfer and rare recurrence gate (PAPER-PROVED; D-222)

### A. Sufficient short-window accuracy for a fixed hypothetical zero

Fix an actual hypothetical zero rho=beta+i gamma, beta>=3/4, gamma>0. Take r>0 sufficiently small that the closed disk K=|s-rho|<=r has no zero on its boundary, no pole, and beta-r>1/2; also take r<gamma/2. For a strict sector zero beta>3/4 one can and will choose beta-r>=3/4; at the exact boundary beta=3/4 the conclusion below uses a lower sector beta-r and does not assert recurrence in beta>=3/4. Choose fixed 0<l<beta-r and R>1 with R>beta+r. Let theta_0=(beta-r-l)/(R-l)>0. Fix a>(1-theta_0)/theta_0. For T large and tau in [T,2T], put H=sqrt((a+2)log T). Suppose
 sup_(|v-gamma|<=H)|zeta(R+i(v+tau))-zeta(R+iv)|<=T^-a.
Then uniformly on K, |zeta(s+i tau)-zeta(s)|=O(T^(1-theta_0-a theta_0))=o(1).

Proof: F_tau(s)=(s-1)/(s+2) * (s+i tau-1)/(s+i tau+2) * [zeta(s+i tau)-zeta(s)] exp((s-i gamma)^2) is holomorphic on the closed strip l<=Re s<=R after removing the canceled simple poles. The rational factors are bounded uniformly on the strip. Euler summation in Re s>0 gives zeta(s)=s/(s-1)-s int_1^infty {x}x^(-s-1)dx, so (s-1)/(s+2) zeta(s)=O_l(1+|s|) there (uniform on this fixed strip). Using the rational factors and Gaussian, F_tau is bounded on the strip and on its left line by O(T), including ordinates near either pole. On the right line the assumed bound gives O(T^-a) in the window, and outside it absolute convergence gives O(exp(-H^2))=O(T^(-a-2)). Hadamard three-lines gives |F_tau(s)|<=C T^(1-theta-a theta), theta=(Re s-l)/(R-l). On K the first rational factor is bounded away from zero and the shifted one tends uniformly to 1, and the Gaussian is bounded away from zero. This proves the stated transfer. Rouche on the fixed boundary (minimum modulus positive) now gives at least one actual zeta zero in K+i tau, with the same local count including multiplicities. No effective threshold for the hypothetical seed, no uniformity as the seed varies with T. The window length is O(sqrt(log T)), substantially shorter than the polynomial windows in 021I. The obstruction of 021I therefore does NOT rule out this premise.

### B. Density restriction and fixed phase cylinders

For any fixed seed and K above, let A_T be the set of shifts in [T,2T] meeting the short-window premise. Each shift in A_T has an actual zero in K+i tau, so A_T is contained in a union of intervals of length 2r centered at the ordinate of each such zero minus gamma. Hence
 |A_T|<=2r N(beta-r,3T)
 for large T, counting positive ordinates. The same reasoning bounds a maximal 2r-separated set of such shifts by O(N(beta-r,3T)), with a harmless factor for touching endpoints. For beta>3/4 and r as chosen, existing Ingham input gives |A_T|=O_r(T^(3/5)log^5 T), relative measure O_r(T^(-2/5)log^5 T). No assertion of this same exponent at beta=3/4; at that boundary the lower-sector count is the unconditional conclusion. More generally the covering bound applies to the set of any shifts for which zeta(s+i tau) is closer than min_boundary |zeta| uniformly on the contour, irrespective of the way this approximation was obtained.

For any fixed finite set of distinct primes p_1,...,p_d and fixed positive phase tolerances, the shifts satisfying |p_j^-i tau-1|<eta_j for all j have positive asymptotic relative measure in [T,2T]. To prove this, for every nonzero integer vector h, sum h_j log p_j !=0 by unique factorization; the averaged character exp(-i tau sum h_j log p_j) tends to zero by direct integration. Trigonometric polynomial approximation of continuous torus functions (or the elementary Fejer approximation) then gives uniform torus equidistribution, and the open phase cylinder has positive volume with boundary measure zero. For any FIXED tolerance epsilon>0 on the right line R>1, truncate zeta at a fixed N with 2 sum_(n>N)n^-R<epsilon/2; the finite phase constraints on primes up to N can be made tight enough by factorization and telescoping that the initial n<=N difference is <epsilon/2 uniformly in v. Thus fixed right-line recurrence has positive-density sufficient phase cylinders, but for a strict-sector hypothetical seed the subset also reproducing its boundary to Rouche accuracy is at most O(T^(3/5)log^5 T) in measure. In every fixed positive-volume cylinder its relative fraction tends to zero. This follows conditionally from Ingham and the seed, not from an independent estimate of actual short-window shifts. It is consistent with no such seed existing.

### C. Research gate and scope

021I gives an independent coefficient-level obstruction to polynomial-accuracy recurrence over polynomial windows and larger; 021J supplies a rigorously sufficient much shorter right-side window for transfer to a fixed hypothetical zero and identifies the necessary rarity of shifts meeting that premise if beta>3/4. Neither implies that sufficiently accurate short-window shifts exist in large enough numbers, nor rules out the seed; the density bound on successful shifts already uses Ingham. Fixed tolerance Bohr phase recurrence does not supply the shrinking tolerance, and the two window scales must not be conflated. Exact boundary beta=3/4 requires separate treatment or a lower-sector density estimate; no silent promotion of strict-sector result. Suspend the specific full-line/polynomial-window polynomial-accuracy transfer as a primary strategy; retain the short-window gate only as auxiliary pending independent arithmetic proof of sufficiently many successful shifts or another actual discriminator. No new primary exclusion route. Inputs: existing Ingham (014K), absolute Dirichlet series, Euler summation, finite differences, elementary Fourier/torus approximation, three-lines and Rouche. No new external mathematical source, historical novelty claim, numerical zeta experiment, independent expert review, Lean/CI/VA/LV operation or formal acceptance/archive. Prior priorities and suspensions unchanged. M2, 718 accepted, FV-014-42 archive COMPLETE, RP-016 EXPLORING, RH OPEN.


## 021K — Pole obstruction to the sufficient short-window transfer (PAPER-PROVED; D-223)

### A. Elementary pole test

Rather than improve the ill-conditioned spectral extraction in 021I, exploit an actual global analytic feature: the simple pole of zeta at 1 with residue one. Fix R>1 and a fixed real center gamma (in particular the fixed seed ordinate of 021J). For tau in [T,2T] define the same pole-canceled function as 021J,
 F_tau(s)=(s-1)/(s+2) * (s+i tau-1)/(s+i tau+2) * [zeta(s+i tau)-zeta(s)] exp((s-i gamma)^2).
It is holomorphic in any closed strip l<=Re s<=R with 0<l<1, with the two removable singularities filled in. In particular
 F_tau(1)=-(1/3) (i tau)/(3+i tau) exp((1-i gamma)^2),
so its modulus has a fixed strictly positive lower bound for tau>=3 (depending on gamma).

Fix 0<eta<1/2 and choose the LEFT boundary anew at l'=1-eta, not the left boundary l of 021J. Elementary truncated Euler summation at x comparable to 1+|v| gives |zeta(l'+iv)|=O_eta((1+|v|)^eta): indeed the sum through x is O_eta(x^eta), the tail main term x^(1-s)/(s-1) is O_eta(x^eta), and the remainder O_eta((1+|s|)x^(-l')) is O_eta(x^eta). This holds also for bounded v on the fixed pole-free line. The rational factors on l' are bounded and the Gaussian controls the ordinates, so sup_v |F_tau(l'+iv)|=O_(eta,gamma)(T^eta). On R the difference zeta(s+i tau)-zeta(s) is uniformly bounded by absolute convergence. If the 021J right-window premise holds with H=sqrt((a+2)log T) and error <=T^-a, then the Gaussian bounds the exterior and sup_v |F_tau(R+iv)|=O_(R,gamma)(T^-a). Three-lines at s=1 gives
 |F_tau(1)| <= C T^[eta(R-1-a)/(R-1+eta)].
Hence for ANY fixed a>R-1 this premise is impossible at all sufficiently large T, independently of a seed zero and of Ingham.

For 021J let b=beta-r<1 and theta_0=(b-l)/(R-l), with 0<l<b. Its sufficient transfer asks a>(1-theta_0)/theta_0=(R-b)/(b-l)>R-1, because R-b-(R-1)(b-l)=R(1-b)+(R-1)l>0. Thus the specific sufficient premise of 021J is eventually empty, not merely rare, even at beta=3/4. The conditional analytic implication of 021J remains valid, but cannot serve as a large-shift recurrence mechanism under its stated premises. This is independent of RH, zero density and arithmetic phase assumptions. Does not rule out fixed contour recurrence in the critical strip by other means, or the case of a moving seed/window center.

## 021L — Fixed-window recurrence obstruction from near-one growth and harmonic measure (PAPER-PROVED; D-224)

### A. Source and pole-canceled uniform strip bounds

Use only the classical pre-cutoff growth bound from Kevin Ford, "Vinogradov's integral and bounds for the Riemann zeta function", Proc. London Math. Soc. 85 (2002), 565-633, DOI 10.1112/S0024611502013655 (published online 14 October 2002; journal abstract directly checked). Its stated bound is |zeta(sigma+it)|<=76.2 |t|^[4.45(1-sigma)^(3/2)] (log|t|)^(2/3) for 1/2<=sigma<=1, |t|>=3. Only this established estimate (the shape with a finite constant B is sufficient) is imported, not any claimed RH proof or post-cutoff source. Reference: https://doi.org/10.1112/S0024611502013655 .

Fix R>1, H>0 and v_0 real, all independent of tau. Define E=E_(R,H)(tau;v_0)=sup_(|v-v_0|<=H)|zeta(R+i(v+tau))-zeta(R+iv)|. For tau>=3 write L=log tau. Use
 F_tau(s)=(s-1)/(s+2) * (s+i tau-1)/(s+i tau+2) * [zeta(s+i tau)-zeta(s)] exp(s^2).
As before |F_tau(1)|= (e/3) tau/sqrt(9+tau^2)>=e/(3 sqrt 2). Take 0<eta<=eta_0 with eta_0=min(1/4,(R-1)/2), l=1-eta and d=R-l. The rational factors are uniformly bounded for Re s>=l; in fact each has modulus <=1 there. On the left line l, the Ford estimate and pole cancellation give
 sup_v |F_tau(l+iv)| <= M=C_R tau^(B eta^(3/2)) (log tau)^(2/3), B=4.45,
uniformly in eta. To verify uniformity, for |u|>=3 apply Ford at u=v or v+tau, bound 2+|u|<=(2+tau)(2+|v|) and log(2+|u|)<=log(2+tau)+log(2+|v|); the remaining bounded-power/log factors in v are absorbed by exp(-v^2). For |u|<=3 the product (s-1)/(s+2) zeta(s) is bounded on the compact set 1-eta_0<=Re s<=1, |Im s|<=3 after removal of the pole; use the corresponding shifted factor when u=v+tau. Constants are independent of eta. On the right line R absolute convergence bounds |F_tau| by C_R, and on the fixed segment |v-v_0|<=H it is bounded by C_R E. Increase C_R so M>=1 and dominates the whole right boundary too. F_tau is bounded on the strip for each tau, by Euler summation and the Gaussian, so strip maximum principles apply. E>0, since otherwise identity theorem on the right would force equality of the two meromorphic functions with distinct poles.

### B. Quantitative harmonic-measure propagation

Choose a fixed continuous weight w(v), 0<=w<=1, supported in [v_0-H,v_0+H], with positive integral, e.g. the triangular tent. In the strip l<x<R take the harmonic function h(x+iy) with left boundary 0 and right boundary w. Explicitly the strip Poisson kernel gives
 h(x+iy)=int_R w(u) sin(pi(x-l)/d) / [2d(cosh(pi(y-u)/d)+cos(pi(x-l)/d))] du.
This formula follows by mapping the strip to a half-plane (or by the elementary strip Poisson formula); it gives 0<=h<=1 and the stated continuous boundary data. At the test point s=1, x-l=eta, y=0. As d is between R-1 and R-1+eta_0, eta/d<=1/3, sin(pi eta/d)>=2 eta/d, and cosh(pi u/d)+cos(pi eta/d) is bounded above uniformly for u in the fixed compact support. Thus
 h(1)>=c_(R,H,v_0) eta>0,
with c independent of eta.

When E<1, use boundary log|F_tau|<=log M on the left and log|F_tau|<=log M+w(v)log E on the right. The latter holds outside the segment by w=0, and within it by C_R E<=M E^w. Bounded-above subharmonic strip comparison yields log|F_tau(s)|<=log M+h(s)log E. For example subtract the harmonic majorant and apply the strip maximum principle; equivalently use a harmonic conjugate of h and three-lines for a bounded analytic product, so the comparison does not require a lower bound on |F_tau|. At the pole test point:
 h(1) log(1/E) <= log M-log|F_tau(1)|
 <= B eta^(3/2)L+(2/3)log L+C_R'.
Consequently
 log(1/E) <= C_(R,H,v_0) [sqrt(eta)L+(log L+1)/eta].
The inequality is automatic for E>=1. Choose eta=(log L/L)^(2/3) for sufficiently large L (then eta<=eta_0). This gives
 E_(R,H)(tau;v_0) >= exp[-C_(R,H,v_0) L^(2/3)(log L)^(1/3)].
In particular for EVERY a>0, tau^a E_(R,H)(tau;v_0)->infinity, even for arbitrarily short but fixed positive H. The constants and onset depend on R,H,v_0; not a uniform result for moving centers or shrinking windows. This is an independent actual analytic obstruction, not a claim about historical novelty or an effective optimized constant.

### C. Disposition

For the fixed seed ordinate gamma of 021J, H(T)=sqrt((a+2)log T) eventually contains a fixed window around gamma. For tau in [T,2T], the lower bound of B is T^(-o(1)) uniformly there and exceeds T^-a for every fixed a>0 at large T. Thus 021L gives a stronger independent obstruction to the very premise of 021J than its conditional density ceiling. Its transfer implication and 021I finite-difference bounds remain valid within scope. No need to seek a positive-density set satisfying the impossible premise. Neither 021K nor 021L rules out fixed-tolerance recurrence in the absolute half-plane, approximation directly on critical-strip zero contours, recurrence with other target functions, or moving-window estimates. Suspend the specific polynomial-precision right-to-fixed-seed recurrence strategy as a primary route, including its 021J short-window version. Retain auxiliary results and require a genuinely different independently controlled actual arithmetic constraint before reopening. No new primary exclusion route; no new actual zero-free region or RH claim. Classical Ford 2002 input checked by journal abstract only, not a new proof of Ford; other ingredients Euler summation, pole cancellation, strip Poisson and three-lines. No prohibited source, numerical zeta experiment, Lean/CI/VA/LV operation, expert review, historical novelty claim or formal acceptance/archive. M2, 718 accepted, FV-014-42 archive COMPLETE, RP-016 EXPLORING, RH OPEN. Next: scoped audit of 021's accumulated comparative and recurrence obstructions before choosing a genuinely different actual zero-conditioned arithmetic discriminator; do not spend the next batch on variants of the impossible recurrence premise.
