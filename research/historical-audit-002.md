# HA-002 — Scoped mathematical dependency review and alternative-mechanism screening

2026-12-05. Read-only review reference e0d7c8cc382b6509ef2c95ed9e9c68d9118f46d9, after D-210 and owner approval. This audit complements HA-001: it is NOT a repeat of formal acceptance audits, not a new VA/LV operation, and not an exhaustive line-by-line review of Studies 001–020. The goal is to identify load-bearing paper-level inputs, test the independence of the remaining obligations, and screen a genuinely different mechanism before opening another detector study. No new high-height zero-free region, no claim of novelty.

## 1. Evidence levels and main conclusion

M2 and 718 accepted formal declarations, FV-014-42 archive COMPLETE, are retained as recorded by the prior acceptance process. This audit did not re-run Lean, reparse historical CI logs, rehash archives, or replay the proof closure. The accepted finite calibration disk centered 5/4+14i of radius 7/10 is a bounded-height certificate. It is not a high-height exclusion result, and it is not new knowledge about RH relative to established numerical verification. Subsequent Studies 015–020 have PAPER-PROVED arguments and OPEN arithmetic obligations, not new FORMAL-VERIFIED dependencies. The charter's formal-first gate remains binding for accepted dependencies and for any claimed completed proof. No paper-only assertion is promoted through that gate here.

The intermediate goal (eventual exclusion of Re rho>=3/4) is OPEN. Even that goal would not be full RH. The most consequential unresolved issue is an independently controlled signed quantity or other arithmetic/analytic constraint that contradicts a selected actual hypothetical zero, not the absence of further necessary conditions. No numerical progress percentage or probability of eventual success is scientifically warranted.

## 2. Load-bearing dependency map (scoped paper review)

| Input | Downstream use | Scope and audit disposition |
|---|---|---|
| 014K rightmost selection | 015I, 016A, 020A/B, possible heat-flow test | Ingham density, local ascent; checked selection argument and cited pre-cutoff statement, not a reproof of Ingham |
| D-178 / 015J unweighted log-phase exponent pair | 016E, 017A/I, 018A, 019A/C, 020A | Prior source-level audit retained; reviewed use in 017I; Graham–Kolesnik Ch.3 condition (3.3.3) still not directly fully reviewed |
| 017I weighted exact divisor interpolation | 018A, 019A/C, 020A | Reviewed exact algebra, uniform interpolation and strict exponent margins |
| 017D/F actual resonance and multiplicative operator | 017E/H/I, 018B | Checked diagonal multiplicity, phase rotation, and distinction between average and local supremum; old unsigned target REFUTED in stated families only |
| 018B/C finite gcd inversion and actual progression cancellation | 018D | Reviewed maximal cutoff dependence and exponent budgets; no estimate of long-gap/short-prime remainder |
| 019A/C cutoff differential errors | 019B/D | Reviewed strict error margin under stable integration; no independent bound on forcing |
| 020A/B local log-zeta and zero-factor comparison | 020C/D | Reviewed local zero-free geometry, nonflatness and common-contour reasoning; serious practical scale limitation below; no arithmetic contradiction |

014K detail: the cited Chourasiya–Simonic preprint arXiv:2507.15184v2 (30 Sep 2025), abstract checked, states the classical 1940 Ingham estimate N(sigma,T)<<T^(3(1-sigma)/(2-sigma))log^5 T. At sigma=3/4 the exponent is 3/5. Starting at a zero of height t0, if a strictly farther-right zero lies within the current height^(1/10), move to it. To leave [t0/2,2t0] requires Omega(t0^(9/10)) distinct steps before exit, contradicting O(t0^(3/5)log^5 t0) zeros in the containing range up to 3t0 for large t0. Strict increase then terminates in the finite window. This justifies selection of arbitrarily high locally rightmost zeros if the intermediate goal fails. It does not give a global rightmost zero or exclude finitely many counterexamples.

017I detail: with kappa=139/896, H0=T^(2kappa), the two unweighted tail estimates are L T^(2kappa(1-beta)) for H<=H0 and L T^kappa H^(1/2-beta) for H>=H0. For the d^-a weight, multiply by H^(beta-a); the small-H expression increases and the large-H expression decreases (1/2<a<beta), so both bounded by L T^(2kappa(1-a)). Exact finite inclusion-exclusion then gives x^(a-beta) T^(2kappa(1-a)+o(1)) with the stated divisor budget. The argument requires the actual unweighted exponent-pair estimate and handles near-/above-height blocks with the second derivative test; it is not a bound on an arbitrary prime-weighted sum. The lower boundary version of 019A uses b0 instead of beta throughout, and monotonic d^-sigma<=d^-b0. No new source-level full audit of Bourgain/Graham–Kolesnik is claimed; the direct versioned Bourgain arXiv abstract reopening was unavailable in this turn. Retain D-178 and the publicly accessible Graham–Kolesnik pp.7–8 audit of 018C.

Exact rational exponent recomputation (BigInt fractions, not interval computation or Lean):

| Check | Recomputed exponent before stated small/log losses |
|---|---|
| 016E tail at 3/4-1/4096 | -221/229376 |
| 017I intermediate sharp approximation | -17/3584 |
| 018A left-shifted approximation | -87/14336 |
| 018C sieve (power of N) | -1/160 |
| 018C two progression bounds (worst powers of T) | -19/640, -31/160 |
| 019A at X, derivative margin | -19/896, -391/28672 |
| 019C absorbed cutoff at X | -39/4480 |
| 019C at Y, derivative margin | -37/2240, -659/71680 |
| 019C absorbed cutoff at Y | -9/2240 |
| 019C stable integrated tail | -1/8960 |
| 019C at Y0 with left derivative margin | -1871/1146880 |
| 019D Type I / large first factor Type II | -11/320, -1/32 |

These reproduce the recorded strict margins in the selected checks, including the particularly narrow stable tail margin -1/8960. They verify exponent arithmetic only, not the underlying estimates. No new mathematical defect requiring retraction was found in the specific checked chains; no blanket certification of the remaining proofs or registers.

### A concrete practical limitation of Study 020

The explicit choice r=32 log(ell)/ell, ell=log log T, is asymptotically valid. But 020A invokes 016E on the full radius-8r disk with 8r<1/4096. This particular condition requires ell/log(ell)>2^20 (in the large-ell regime). For ell>e it implies ell>2^20, then ell>2^20*20 log 2>14,000,000. A numerical bisection of the elementary threshold gives ell approximately 17,487,073.1. Thus even this ONE necessary condition for the stated application requires T on a scale beyond exp(exp(17 million)). This is NOT a sufficient numerical threshold for the theorem (other constants are ineffective as recorded) and not a numerical verification of any zero. Do not present 020 as a practical certificate or plan a scan using this radius. A different local proof or choice of scales would be needed for effective applications. No asymptotic invalidation.

## 3. What the suspended strategies establish

- D-188 phase compression: exact finite moment preservation and lack of ordinate localization; not a universal impossibility theorem.
- D-193 unsigned energy: actual resonance refutes the specified uniform O(1/log T) target at the cutoffs explicitly treated in 017D/E and 017I. Does not refute a zero-conditioned upper bound, or every cutoff family.
- D-198 signed compressed operator: relaxed phase model with actual support/magnitudes and fixed low-prime phases meets the inequalities but has a zero. Does not establish an actual zero or actual-orbit counterexample.
- D-202 primitive correlations: partial sector cancellation and equivalence of the particular uniform vanishing target with filtered energy vanishing; residual includes short-prime cancellation. OPEN, not disproved.
- D-206 scalar ODE: useful independently power-small defects and tail removal; retained signed-margin requirement is tied to corrected Euler-removed value. Actual forcing and negative prefix remain OPEN, not disproved.
- D-210 packet variation: exact individual insertion movement and actual odd-integer phase cancellation; large variation is compatible with tiny diameter. Does not disprove every local packet/derivative strategy.

These are logically different dispositions. Common arithmetic difficulties are a useful diagnosis but not a proof that all possible RH arguments reduce to Type II. In particular, 015I's shorter trace criterion is still a useful sufficient target, while the 014K/015I local right-edge reference is a reusable independent analytic input at selected hypothetical zeros. 017I and 020A/B are reusable technical auxiliaries. Do not count each derived witness as an independent line of evidence.

## 4. Pre-cutoff alternative literature: de Bruijn–Newman heat flow

Screened only identified classical papers:
- B. Rodgers and T. Tao, The de Bruijn-Newman constant is non-negative, arXiv:1801.05914v5 (3 Jul 2021), Forum of Mathematics, Pi 8 (2020), e6, DOI 10.1017/fmp.2020.6. Abstract, introduction and main theorem checked in HTML, not the whole proof. The corrected version explicitly records Section 8 corrections; do not import an unchecked earlier boundary-energy argument.
- D. H. J. Polymath, Effective approximation of heat flow evolution of the Riemann xi function, and a new upper bound for the de Bruijn-Newman constant, arXiv:1904.12438 (2019), Research in the Mathematical Sciences 6 (2019), article 31. Introduction, Theorem 1.2, Proposition 3.1, Theorem 3.2, Proposition 3.3 and the opening of Section 9 checked in rendered mathematical text. Not a full-paper proof or numerical code audit. Some displayed expressions were not reproduced by the text extraction; no use of those missing formulae. Use only the explicitly visible theorem statements and equation (28)/(31).
- Chourasiya–Simonic, An explicit form of Ingham's zero density estimate, arXiv:2507.15184v2 (2025), abstract/statement check as above.

The search engine returned other contemporary and later-indexed results, not used as mathematical inputs; this is a bounded historical source screen, not a survey of the current state of the art. No access to or use of the excluded proof or its explanatory derivatives; no source from after 2026-11-20 is relied upon. No claim of comprehensive independence of model training.

In the Polymath normalization, H_tau(z)=integral_0^infinity exp(tau u^2)Phi(u)cos(zu)du, H_0(z)=xi(1/2+iz/2)/8, and partial_tau H=-partial_z^2 H. The real-axis threshold Lambda satisfies RH iff Lambda<=0, and Rodgers–Tao prove Lambda>=0. Thus proving Lambda=0 would be RH, not a weaker achieved goal. The historical 2019 Polymath result Lambda<=0.22 is a useful benchmark of the barrier approach; no assertion that this is the latest bound. Their Theorem 1.2 combines initial finite verification, a final-time asymptotic zero-free region and an intermediate-time barrier. It provides a different mechanism from static prime-sum tests, but all three obligations matter. Theorem 3.2 only propagates a strip bound FORWARD in tau: width y0 at tau0 gives sqrt(max(y0^2-2(tau-tau0),0)) later. Real zeros at a positive time do not imply real zeros at zero time. Even the real even polynomial solution p_tau(z)=z^2+d^2-2tau, d>0, has nonreal zeros at tau=0 and real zeros at tau>=d^2/2. This is an elementary scoped illustration of non-reversibility of the zero-location implication, not a model preserving the Riemann kernel or all its properties.

## 5. First discriminating synthesis: actual instantaneous heat velocity at a selected simple zero (PAPER-PROVED; D-212)

This is a narrow initial-time result, not a new primary study or claim of historical novelty. It reuses the underexploited 015I reference rather than a new prime exponential sum. Assume a simple actual locally rightmost zero rho=beta+it of zeta with beta>=3/4 and beta<=1, t high. Write delta=beta-1/2, W=t^(1/10), L_t=log t. In the above H normalization, the reflected zero 1-beta+it corresponds to z_j(0)=2t+i y, y=2delta in [1/2,1]. It is simple by reflection. Index all H_0 zeros by z_k=2 gamma_k+2i(beta_k-1/2), using reflection symmetry of the full zeta zero multiset to make this a correct enumeration (with multiplicity). For the designated root, beta_j=beta and gamma_j=t.

Polymath 2019 Proposition 3.1(i), equation (28), gives the differentiable local root branch and z_j'(0)=2 sum'_(k!=j)1/(z_j-z_k), pairing opposite roots for convergence. Imaginary parts converge absolutely: outside |gamma_k-t|<=W each term is O((gamma_k-t)^-2), since all beta_k in [0,1]; the classical unit-interval zero count gives total O(log t/W)=o(1) (sum the unit intervals, including arbitrarily distant ordinates). Taking imaginary parts yields exactly
 y_j'(0)=-sum_(k!=j) (beta-beta_k)/((beta-beta_k)^2+(t-gamma_k)^2).
The denominators of all retained terms are nonzero by simplicity. This is a pointwise actual-zero velocity, not an average or a finite-polynomial model.

The local rightmost property makes every local numerator nonnegative. Let a=beta+delta=1/2+2delta. From 015I A, or directly from its zero-free disk logarithm estimate and the real Hadamard partial fractions, the reference sum is
 S_ref=sum_k (a-beta_k)/((a-beta_k)^2+(t-gamma_k)^2)=(1/2+o(1)) log t.
The same far-tail bound gives the same asymptotic for the sum over |gamma_k-t|<=W. For completeness the log derivative at a+it is o(log t) by the 015I fixed positive margin to the right of beta, not by absolute convergence on Re s=1. That is the actual reference information used here.

For a local reflected pair beta_k=1/2+-eta, 0<eta<=delta, write P_b(u)=b/(b^2+u^2) for b>0. The target sum at beta includes the far term P_(delta+eta)(t-gamma), and the near term is nonnegative when present. The reference pair has widths 2delta-eta and 2delta+eta. For positive b,r, P_b/P_r <=max(b/r,r/b), by direct fractions. Here r=delta+eta is in [delta,2delta], the reference widths are in [delta,3delta], so each reference term is <=3 times the target far term. Thus the target pair contribution is at least one sixth of the reference contribution. This applies even to the designated pair, where the near term is OMITTED (simple zero itself); its far partner is still present. A critical-line singleton satisfies P_delta>=P_(2delta)/2. Count all other multiplicities individually and use the far-tail bound for both sums. We conclude
 y_j'(0) <= -(1/12+o(1)) log t.
Equivalently the initial velocity of the absolute imaginary displacement in the H coordinate is negative of at least logarithmic order at each such selected SIMPLE zero; for example y_j'(0)<=-(log t)/13 for sufficiently large t. The conjugate branch has opposite imaginary velocity. This is not an upper bound on the magnitude of the velocity, not a statement about multiple roots, not an assertion that arbitrarily high selected simple off-line zeros exist, and not a new zero-free result. It is a first synthesis of the prior reference and published heat dynamics within this project.

In particular, the sign is toward the real axis, not away from it. This cautions against assuming that a positive-time regularization must preserve an initial off-axis zero at high heights. The instantaneous inequality does NOT bound displacement over any specified interval; the simple-root branch may collide and the local outermost property can change. A genuine next discriminating test would require a uniform local packet/trajectory estimate at shrinking positive times tau=O(1/log t), or another independently controlled quantitative relation connecting the actual tau=0 and tau>0 geometry. In the Polymath Section 9 asymptotic regime x>=exp(C/tau), approaching tau=0 at high x needs careful attention to uniformity, so fixed-time real-rootedness cannot be extrapolated to zero time. Neither a useful lifetime lower bound nor a contradictory positive-time estimate has been established here. Do not open a full primary heat-flow route or claim it is independent of every previous obstruction until such a test succeeds. In particular do not change the objective to merely improving a bound for Lambda.

## 6. Disposition

D-211 records this scoped audit; D-212 records the initial heat-velocity synthesis. Preserve previous suspensions and current priorities, including integrated formalization only of consequential statements when appropriate, never count-only FV. The next research priority is the proposed shrinking-time test with actual H_tau or a different independent discriminator; stop if it only re-encodes a known static zero-free assumption. No new Study 021 committed. No new formal submission, new acceptance, independent expert review, archive operation, numerical zeta experiment, or VA/LV operation. No explicit effective height for the high-height asymptotics. M2, 718 accepted, FV-014-42 archive COMPLETE, RP-016 EXPLORING, RH OPEN.
