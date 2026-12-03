import IRHR.FiniteConvolution
import IRHR.EulerIdentification
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Analytic.Order
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

set_option warningAsError true

open Set Filter
open scoped Topology BigOperators

namespace IRHR

/-- Scalar calibration of the classical positive zero-imprint budget. -/
theorem calibrated_zero_imprint_budget (h d L : ℝ)
    (hh : 0 < h) (hd : 0 ≤ d) (hscale : h * L = 1 / 5)
    (hbudget : 4 / (h + d) < (35 / 2) * L) :
    (1 : ℝ) / 35 < d * L := by
  have hp : 0 < h + d := add_pos_of_pos_of_nonneg hh hd
  have hb := (div_lt_iff₀ hp).mp hbudget
  nlinarith only [hb, hscale]

#print axioms calibrated_zero_imprint_budget

theorem normalized_pair_kernel_comparison (n m c : ℝ)
    (hn : 0 < n) (hm : n ≤ m) (hc : 0 ≤ c) (hprod : c ≤ n*m) :
    m / (m^2+c) ≤ n / (n^2+c) := by
  have hmpos : 0 < m := lt_of_lt_of_le hn hm
  have hd₁ : 0 < m^2+c :=
    add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (ne_of_gt hmpos)) hc
  have hd₂ : 0 < n^2+c :=
    add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (ne_of_gt hn)) hc
  apply (div_le_div_iff₀ hd₁ hd₂).2
  have hp := mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hprod)
  nlinarith only [hp]

theorem reflected_kernel_normalized_comparison (A v u : ℝ)
    (hA : 1/2 < A) (hA' : A ≤ 3/2) (hv : v^2 ≤ 1/4) :
    ((3/2 : ℝ)^2-v^2+u^2) /
        (((3/2 : ℝ)^2-v^2+u^2)^2+4*v^2*u^2) ≤
      (A^2-v^2+u^2) / ((A^2-v^2+u^2)^2+4*v^2*u^2) := by
  have hApos : 0 < A + 1/2 := by linarith
  have hBpos : 0 ≤ 3/2 + A := by linarith
  have hA2 : (1 : ℝ)/4 < A^2 := by
    nlinarith only [mul_pos (sub_pos.mpr hA) hApos]
  have hAB : A^2 ≤ (3/2 : ℝ)^2 := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr hA') hBpos]
  have hN : 0 < A^2-v^2+u^2 := by
    linarith only [hA2, hv, sq_nonneg u]
  have hNM : A^2-v^2+u^2 ≤ (3/2 : ℝ)^2-v^2+u^2 := by
    linarith only [hAB]
  have hU : u^2 ≤ A^2-v^2+u^2 := by linarith only [hA2, hv]
  have hM : 4*v^2 ≤ (3/2 : ℝ)^2-v^2+u^2 := by
    linarith only [hv, sq_nonneg u]
  have hprod : 4*v^2*u^2 ≤
      (A^2-v^2+u^2)*((3/2 : ℝ)^2-v^2+u^2) := by
    calc
      4*v^2*u^2 = u^2*(4*v^2) := by ring
      _ ≤ _ := mul_le_mul hU hM (by positivity) hN.le
  exact normalized_pair_kernel_comparison _ _ _ hN hNM (by positivity) hprod

theorem two_anchor_calibration_budget (h d L : ℝ)
    (hh : 0 < h) (hd : 0 ≤ d) (hscale : h * L = 1/3)
    (hbudget : 4 / (h+d) < (32/3)*L) :
    (1 : ℝ)/24 < d*L := by
  have hp : 0 < h+d := add_pos_of_pos_of_nonneg hh hd
  have hb := (div_lt_iff₀ hp).mp hbudget
  nlinarith only [hb, hscale]

#print axioms normalized_pair_kernel_comparison
#print axioms reflected_kernel_normalized_comparison
#print axioms two_anchor_calibration_budget

theorem jensen_rectangle_radius_sq_bound (beta u : ℝ)
    (hlo : (3 : ℝ)/5 ≤ beta) (hhi : beta ≤ 1) (hu : u^2 ≤ 1/100) :
    ((5/4-beta)^2+u^2)/((beta+1/4)^2+u^2) ≤ ((77 : ℝ)/100)^2 := by
  have hn₁ : 0 ≤ (13 : ℝ)/20-(5/4-beta) := by linarith
  have hn₂ : 0 ≤ (13 : ℝ)/20+(5/4-beta) := by linarith
  have hn : (5/4-beta)^2 ≤ ((13 : ℝ)/20)^2 := by
    nlinarith only [mul_nonneg hn₁ hn₂]
  have hd₁ : 0 ≤ beta+1/4-(17 : ℝ)/20 := by linarith
  have hd₂ : 0 ≤ beta+1/4+(17 : ℝ)/20 := by linarith
  have hd : ((17 : ℝ)/20)^2 ≤ (beta+1/4)^2 := by
    nlinarith only [mul_nonneg hd₁ hd₂]
  have hp : 0 < (beta+1/4)^2+u^2 := by
    linarith only [hd, sq_nonneg u]
  apply (div_le_iff₀ hp).2
  nlinarith only [hn, hd, hu]

#print axioms jensen_rectangle_radius_sq_bound

theorem inverse_moment_zero_budget (q B U : ℝ)
    (hq : 0 < q) (hB : 0 < B) (h : 1 ≤ q * (1+B*U)) :
    (1/q-1)/B ≤ U := by
  have h' : (1 : ℝ)/q ≤ 1+B*U := (div_le_iff₀ hq).2 (by nlinarith only [h])
  apply (div_le_iff₀ hB).2
  nlinarith only [h']

theorem inverse_disk_rectangle_sq_bound (beta u : ℝ)
    (hlo : (14 : ℝ)/25 ≤ beta) (hhi : beta ≤ 1) (hu : u^2 ≤ 1/100) :
    ((5/4-beta)^2+u^2) < ((7 : ℝ)/10)^2 := by
  have h₁ : 0 ≤ (69 : ℝ)/100-(5/4-beta) := by linarith
  have h₂ : 0 ≤ (69 : ℝ)/100+(5/4-beta) := by linarith
  have hn : (5/4-beta)^2 ≤ ((69 : ℝ)/100)^2 := by
    nlinarith only [mul_nonneg h₁ h₂]
  nlinarith only [hn, hu]

#print axioms inverse_moment_zero_budget
#print axioms inverse_disk_rectangle_sq_bound


open scoped BigOperators

/-- Finite coefficient budget from a geometric norm majorant. -/
theorem inverse_moment_geometric_sum_bound (b : ℕ → ℂ) (K : ℕ) (A g : ℝ)
    (hA : 0 ≤ A) (hg : 1 ≤ g)
    (hb : ∀ k : ℕ, k ≤ K → ‖b k‖ ≤ A * g^k) :
    (∑ k ∈ Finset.range (K+1), ‖b k‖) ≤
      ((K : ℝ)+1) * (A * g^K) := by
  calc
    (∑ k ∈ Finset.range (K+1), ‖b k‖) ≤
        ∑ _k ∈ Finset.range (K+1), A * g^K := by
      apply Finset.sum_le_sum
      intro k hk
      have hkle : k ≤ K := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
      exact (hb k hkle).trans
        (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hg hkle) hA)
    _ = ((K : ℝ)+1) * (A * g^K) := by
      simp [nsmul_eq_mul]

#print axioms inverse_moment_geometric_sum_bound


/-- The cumulative real ordinates lie in the inner Jensen disk. -/
theorem critical_line_annihilation_distance_bound (t gamma d : ℝ)
    (ht : 1 ≤ t) (hg : 0 ≤ gamma) (hgt : gamma ≤ t)
    (hd : d^2 ≤ 1/4) :
    (t-gamma)^2+d^2 ≤ (3*t/2)^2 := by
  have hp : 0 ≤ gamma*(2*t-gamma) :=
    mul_nonneg hg (by linarith)
  have ht2 : 1 ≤ t^2 := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr ht)
      (show 0 ≤ t+1 by linarith)]
  nlinarith only [hp, ht2, hd]

/-- Logarithmic form of the finite Jensen suppression budget. -/
theorem critical_line_annihilation_log_budget (M eta X : ℝ) (m : ℕ)
    (hM : 0 < M) (heta : 0 < eta)
    (h : eta ≤ M * Real.exp X * ((3 : ℝ)/4)^m) :
    (m : ℝ)*Real.log (4/3) ≤ Real.log M - Real.log eta + X := by
  have hlog := Real.log_le_log heta h
  have hq : ((3 : ℝ)/4)^m ≠ 0 := pow_ne_zero m (by norm_num)
  rw [Real.log_mul (mul_ne_zero (ne_of_gt hM) (Real.exp_ne_zero X)) hq,
    Real.log_mul (ne_of_gt hM) (Real.exp_ne_zero X),
    Real.log_exp, Real.log_pow] at hlog
  have hr : ((4 : ℝ)/3)⁻¹ = 3/4 := by norm_num
  have hrec : Real.log ((3 : ℝ)/4) = - Real.log (4/3) := by
    rw [← hr, Real.log_inv]
  rw [hrec] at hlog
  nlinarith only [hlog]

#print axioms critical_line_annihilation_distance_bound
#print axioms critical_line_annihilation_log_budget


/-- Polynomial lower bound for the signed two-frequency imaginary-axis response. -/
theorem prime_gap_quadratic_response_bound (w c d : ℝ)
    (hw : 1 ≤ w) (hc : 1+d^2/32 ≤ c) :
    3*d^2/32 ≤ w*(2*c^2-1-c) := by
  have hg : 3*d^2/32 ≤ 2*c^2-1-c := by
    nlinarith only [hc, sq_nonneg (c-1)]
  have hg0 : 0 ≤ 2*c^2-1-c :=
    le_trans (by positivity) hg
  calc
    3*d^2/32 ≤ 2*c^2-1-c := hg
    _ ≤ w*(2*c^2-1-c) := by
      nlinarith only [mul_nonneg (sub_nonneg.mpr hw) hg0]

#print axioms prime_gap_quadratic_response_bound


/-- The real response of a reflected pair splits into symmetric and antisymmetric squares. -/
theorem weil_reflected_pair_decomposition (a b : ℂ) :
    2 * (a * star b).re =
      (Complex.normSq (a+b) - Complex.normSq (a-b))/2 := by
  simp only [Complex.star_def, Complex.mul_re, Complex.conj_re, Complex.conj_im,
    Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im]
  ring

#print axioms weil_reflected_pair_decomposition


/-- Analytic disk certificate for the actual zeta function, with a supplied
    holomorphic factored remainder and a separately bounded error. -/
theorem zeta_disk_factored_residual_certificate
    (a : ℂ) (R : ℝ) (P E G : ℂ → ℂ) (k : ℕ) (q A B : ℝ)
    (hq : 0 ≤ q) (hq1 : q < 1)
    (hG : DiffContOnCl ℂ G (Metric.ball (0 : ℂ) 1))
    (hboundary : ∀ w ∈ frontier (Metric.ball (0 : ℂ) 1), ‖G w‖ ≤ B)
    (hfactor : ∀ w ∈ Metric.ball (0 : ℂ) 1,
      1 - riemannZeta (a + (R : ℂ) * w) * P w = E w + w ^ k * G w)
    (hE : ∀ w : ℂ, ‖w‖ ≤ q → ‖E w‖ ≤ A)
    (hsmall : A + q ^ k * B < 1) (z : ℂ) (hz : ‖z‖ ≤ q) :
    riemannZeta (a + (R : ℂ) * z) ≠ 0 := by
  have hzball : z ∈ Metric.ball (0 : ℂ) 1 := by
    rw [Metric.mem_ball, dist_zero_right]
    exact lt_of_le_of_lt hz hq1
  have hGz : ‖G z‖ ≤ B :=
    Complex.norm_le_of_forall_mem_frontier_norm_le
      Metric.isBounded_ball hG hboundary (subset_closure hzball)
  have hp : ‖z‖ ^ k ≤ q ^ k := pow_le_pow_left₀ (norm_nonneg _) hz k
  apply inverse_residual_nonzero (m := P z)
  rw [hfactor z hzball]
  calc
    ‖E z + z ^ k * G z‖ ≤ ‖E z‖ + ‖z ^ k * G z‖ := norm_add_le _ _
    _ ≤ A + q ^ k * B := by
      rw [norm_mul, norm_pow]
      exact add_le_add (hE z hz) (mul_le_mul hp hGz (norm_nonneg _) (pow_nonneg hq _))
    _ < 1 := hsmall

#print axioms zeta_disk_factored_residual_certificate



/-- A residual of sufficient analytic vanishing order has a factor on the
    entire analytic domain, obtained by extending the quotient at zero. -/
theorem analytic_residual_factor_of_order
    (f : ℂ → ℂ) (U : Set ℂ) (k : ℕ)
    (hf0 : AnalyticAt ℂ f 0) (hf : AnalyticOnNhd ℂ f U)
    (hk : (k : ENat) ≤ hf0.order) :
    ∃ G : ℂ → ℂ, AnalyticOnNhd ℂ G U ∧
      (∀ z ∈ U, f z = z ^ k * G z) := by
  obtain ⟨g, hg, hfg⟩ := (hf0.natCast_le_order_iff).mp hk
  let G : ℂ → ℂ := fun z => if z = 0 then g 0 else f z / z ^ k
  have hnear : G =ᶠ[𝓝 (0 : ℂ)] g := by
    filter_upwards [hfg] with w hw
    by_cases hw0 : w = 0
    · subst w
      simp [G]
    · simp only [G, if_neg hw0]
      apply (div_eq_iff (pow_ne_zero k hw0)).2
      simpa [sub_zero, smul_eq_mul, mul_comm] using hw
  refine ⟨G, ?_, ?_⟩
  · intro z hz
    by_cases hz0 : z = 0
    · subst z
      exact hg.congr hnear.symm
    · have hpow : AnalyticAt ℂ (fun w : ℂ => w ^ k) z :=
        (analyticAt_id : AnalyticAt ℂ (fun w : ℂ => w) z).fun_pow k
      have hquot := (hf z hz).fun_div hpow (pow_ne_zero k hz0)
      have hn : ∀ᶠ w : ℂ in 𝓝 z, w ≠ 0 :=
        (isOpen_compl_singleton : IsOpen ({(0 : ℂ)}ᶜ)).mem_nhds (by simpa using hz0)
      apply hquot.congr
      filter_upwards [hn] with w hw
      simp [G, hw]
  · intro z hz
    by_cases hz0 : z = 0
    · subst z
      simpa [G, smul_eq_mul] using hfg.self_of_nhds
    · simp only [G, if_neg hz0]
      rw [mul_comm (z ^ k), div_mul_cancel₀ _ (pow_ne_zero k hz0)]

/-- The actual zeta disk certificate with the analytic factor constructed
    from the order of the residual and a boundary bound on the residual. -/
theorem zeta_disk_order_residual_certificate
    (a : ℂ) (R : ℝ) (P E f : ℂ → ℂ) (k : ℕ) (q A B : ℝ)
    (hq : 0 ≤ q) (hq1 : q < 1)
    (hf0 : AnalyticAt ℂ f 0)
    (hf : AnalyticOnNhd ℂ f (closure (Metric.ball (0 : ℂ) 1)))
    (hk : (k : ENat) ≤ hf0.order)
    (hboundary : ∀ w ∈ frontier (Metric.ball (0 : ℂ) 1), ‖f w‖ ≤ B)
    (hres : ∀ w ∈ Metric.ball (0 : ℂ) 1,
      1 - riemannZeta (a + (R : ℂ) * w) * P w = E w + f w)
    (hE : ∀ w : ℂ, ‖w‖ ≤ q → ‖E w‖ ≤ A)
    (hsmall : A + q ^ k * B < 1) (z : ℂ) (hz : ‖z‖ ≤ q) :
    riemannZeta (a + (R : ℂ) * z) ≠ 0 := by
  obtain ⟨G, hG, hfactor⟩ := analytic_residual_factor_of_order f _ k hf0 hf hk
  have hd : DifferentiableOn ℂ G (closure (Metric.ball (0 : ℂ) 1)) :=
    fun w hw => (hG w hw).differentiableAt.differentiableWithinAt
  have hb : ∀ w ∈ frontier (Metric.ball (0 : ℂ) 1), ‖G w‖ ≤ B := by
    intro w hw
    have hw' : w ∈ closure (Metric.ball (0 : ℂ) 1) \ Metric.ball (0 : ℂ) 1 := by
      simpa only [frontier, Metric.isOpen_ball.interior_eq] using hw
    have hcl := Metric.closure_ball_subset_closedBall hw'.1
    have hle : ‖w‖ ≤ 1 := by
      simpa only [Metric.mem_closedBall, dist_zero_right] using hcl
    have hn : ¬ ‖w‖ < 1 := by
      simpa only [Metric.mem_ball, dist_zero_right] using hw'.2
    have hw1 : ‖w‖ = 1 := le_antisymm hle (le_of_not_gt hn)
    have hh := hboundary w hw
    rw [hfactor w hw'.1, norm_mul, norm_pow, hw1, one_pow, one_mul] at hh
    exact hh
  apply zeta_disk_factored_residual_certificate a R P E G k q A B hq hq1
    hd.diffContOnCl hb _ hE hsmall z hz
  intro w hw
  rw [hres w hw, hfactor w (subset_closure hw)]

#print axioms analytic_residual_factor_of_order
#print axioms zeta_disk_order_residual_certificate



/-- Vanishing of the first k power-series coefficients gives analytic order at least k. -/
theorem power_series_order_of_zero_coefficients
    (f : ℂ → ℂ) (p : FormalMultilinearSeries ℂ ℂ ℂ) (k : ℕ)
    (hp : HasFPowerSeriesAt f p 0)
    (hzero : ∀ j < k, p.coeff j = 0) :
    (k : ENat) ≤ hp.analyticAt.order := by
  apply (hp.analyticAt.natCast_le_order_iff).2
  have hq := HasFPowerSeriesAt.has_fpower_series_iterate_dslope_fslope k hp
  refine ⟨_, hq.analyticAt, ?_⟩
  filter_upwards [hasFPowerSeriesAt_iff'.mp hq, hasFPowerSeriesAt_iff'.mp hp] with z hz1 hz2
  obtain ⟨s, hs1, hs2⟩ := HasSum.exists_hasSum_smul_of_apply_eq_zero hz2 hzero
  convert hs1.symm
  simp only [FormalMultilinearSeries.coeff_iterate_fslope] at hz1
  exact hz1.unique hs2

/-- Integrated approximate Taylor residual certificate for actual zeta.
    The approximant, multiplier and Taylor correction are separately analytic;
    cancellation of the initial coefficients supplies the order condition. -/
theorem zeta_disk_approx_taylor_residual_certificate
    (a : ℂ) (R : ℝ) (Z P C : ℂ → ℂ)
    (p : FormalMultilinearSeries ℂ ℂ ℂ) (k : ℕ)
    (q err Bz U Uq L Lq : ℝ)
    (hq : 0 ≤ q) (hq1 : q < 1) (herr : 0 ≤ err) (hBz : 0 ≤ Bz)
    (hZ : AnalyticOnNhd ℂ Z (closure (Metric.ball (0 : ℂ) 1)))
    (hP : AnalyticOnNhd ℂ P (closure (Metric.ball (0 : ℂ) 1)))
    (hC : AnalyticOnNhd ℂ C (closure (Metric.ball (0 : ℂ) 1)))
    (hp : HasFPowerSeriesAt (fun w => 1 - Z w * P w - C w) p 0)
    (hzero : ∀ j < k, p.coeff j = 0)
    (hZb : ∀ w ∈ frontier (Metric.ball (0 : ℂ) 1), ‖Z w‖ ≤ Bz)
    (hPb : ∀ w ∈ frontier (Metric.ball (0 : ℂ) 1), ‖P w‖ ≤ U)
    (hCb : ∀ w ∈ frontier (Metric.ball (0 : ℂ) 1), ‖C w‖ ≤ L)
    (hPq : ∀ w : ℂ, ‖w‖ ≤ q → ‖P w‖ ≤ Uq)
    (hCq : ∀ w : ℂ, ‖w‖ ≤ q → ‖C w‖ ≤ Lq)
    (herror : ∀ w : ℂ, ‖w‖ ≤ q →
      ‖Z w - riemannZeta (a + (R : ℂ) * w)‖ ≤ err)
    (hsmall : (err * Uq + Lq) + q ^ k * (1 + Bz * U + L) < 1)
    (z : ℂ) (hz : ‖z‖ ≤ q) :
    riemannZeta (a + (R : ℂ) * z) ≠ 0 := by
  let f : ℂ → ℂ := fun w => 1 - Z w * P w - C w
  let E : ℂ → ℂ := fun w => (Z w - riemannZeta (a + (R : ℂ) * w)) * P w + C w
  have hf : AnalyticOnNhd ℂ f (closure (Metric.ball (0 : ℂ) 1)) := by
    intro w hw
    exact ((analyticAt_const : AnalyticAt ℂ (fun _ : ℂ => (1 : ℂ)) w).fun_sub
      ((hZ w hw).fun_mul (hP w hw))).fun_sub (hC w hw)
  have hk : (k : ENat) ≤ hp.analyticAt.order :=
    power_series_order_of_zero_coefficients _ p k hp hzero
  refine zeta_disk_order_residual_certificate a R P E f k q
    (err * Uq + Lq) (1 + Bz * U + L) hq hq1 hp.analyticAt hf hk ?_ ?_ ?_ hsmall z hz
  · intro w hw
    change ‖1 - Z w * P w - C w‖ ≤ _
    calc
      ‖1 - Z w * P w - C w‖ ≤ ‖1 - Z w * P w‖ + ‖C w‖ := norm_sub_le _ _
      _ ≤ (‖(1 : ℂ)‖ + ‖Z w * P w‖) + ‖C w‖ :=
        add_le_add_right (norm_sub_le _ _) _
      _ ≤ 1 + Bz * U + L := by
        rw [norm_one, norm_mul]
        exact add_le_add (add_le_add_left
          (mul_le_mul (hZb w hw) (hPb w hw) (norm_nonneg _) hBz) _) (hCb w hw)
  · intro w _
    dsimp [E, f]
    ring
  · intro w hw
    change ‖(Z w - riemannZeta (a + (R : ℂ) * w)) * P w + C w‖ ≤ _
    calc
      _ ≤ ‖(Z w - riemannZeta (a + (R : ℂ) * w)) * P w‖ + ‖C w‖ :=
        norm_add_le _ _
      _ ≤ err * Uq + Lq := by
        rw [norm_mul]
        exact add_le_add
          (mul_le_mul (herror w hw) (hPq w hw) (norm_nonneg _) herr) (hCq w hw)

#print axioms power_series_order_of_zero_coefficients
#print axioms zeta_disk_approx_taylor_residual_certificate



/-- The finite Dirichlet summand, with a real logarithm of the integer base. -/
noncomputable def emDirichletTerm (n : ℕ) (s : ℂ) : ℂ :=
  Complex.exp (-s * (Real.log (n : ℝ) : ℂ))

/-- Three-correction Euler--Maclaurin approximant, for positive N.
    This definition does not yet assert the approximation error. -/
noncomputable def emThree (N : ℕ) (s : ℂ) : ℂ :=
  (∑ n ∈ Finset.range (N - 1), emDirichletTerm (n + 1) s) +
  (N : ℂ) * emDirichletTerm N s / (s - 1) +
  emDirichletTerm N s *
    ((1 / 2 : ℂ) + (1 / (12 * (N : ℂ))) * s -
      (1 / (720 * (N : ℂ)^3)) * (s * (s + 1) * (s + 2)) +
      (1 / (30240 * (N : ℂ)^5)) * (s * (s + 1) * (s + 2) * (s + 3) * (s + 4)))

/-- Holomorphy of the concrete three-correction approximation away from its pole. -/
theorem em_three_analyticAt (N : ℕ) (s : ℂ) (hs : s ≠ 1) :
    AnalyticAt ℂ (emThree N) s := by
  have ht (n : ℕ) : AnalyticAt ℂ (emDirichletTerm n) s := by
    unfold emDirichletTerm
    have hl : AnalyticAt ℂ (fun z : ℂ => -z * (Real.log (n : ℝ) : ℂ)) s := by
      fun_prop
    exact hl.cexp
  have hsum : AnalyticAt ℂ
      (fun z : ℂ => ∑ n ∈ Finset.range (N - 1), emDirichletTerm (n + 1) z) s :=
    (Finset.range (N - 1)).analyticAt_sum (fun n _ => ht (n + 1))
  have hn : AnalyticAt ℂ (fun z : ℂ => (N : ℂ) * emDirichletTerm N z) s :=
    (analyticAt_const : AnalyticAt ℂ (fun _ : ℂ => (N : ℂ)) s).fun_mul (ht N)
  have hd : AnalyticAt ℂ (fun z : ℂ => z - 1) s := by fun_prop
  have hquot := hn.fun_div hd (sub_ne_zero.mpr hs)
  have hpoly : AnalyticAt ℂ (fun z : ℂ =>
      (1 / 2 : ℂ) + (1 / (12 * (N : ℂ))) * z -
      (1 / (720 * (N : ℂ)^3)) * (z * (z + 1) * (z + 2)) +
      (1 / (30240 * (N : ℂ)^5)) * (z * (z + 1) * (z + 2) * (z + 3) * (z + 4))) s := by
    fun_prop
  unfold emThree
  exact (hsum.fun_add hquot).fun_add ((ht N).fun_mul hpoly)

/-- A finite polynomial of k coefficients. -/
noncomputable def diskPolynomial (k : ℕ) (b : ℕ → ℂ) (z : ℂ) : ℂ :=
  ∑ j ∈ Finset.range k, b j * z ^ j

/-- Absolute coefficient budget for the polynomial on a disk of radius r. -/
noncomputable def diskCoeffBudget (k : ℕ) (b : ℕ → ℂ) (r : ℝ) : ℝ :=
  ∑ j ∈ Finset.range k, ‖b j‖ * r ^ j

theorem disk_polynomial_analyticAt (k : ℕ) (b : ℕ → ℂ) (z : ℂ) :
    AnalyticAt ℂ (diskPolynomial k b) z := by
  unfold diskPolynomial
  apply Finset.analyticAt_sum
  intro j _
  fun_prop

theorem disk_polynomial_norm_le (k : ℕ) (b : ℕ → ℂ) (r : ℝ)
    (z : ℂ) (hz : ‖z‖ ≤ r) :
    ‖diskPolynomial k b z‖ ≤ diskCoeffBudget k b r := by
  unfold diskPolynomial diskCoeffBudget
  calc
    ‖∑ j ∈ Finset.range k, b j * z ^ j‖ ≤
        ∑ j ∈ Finset.range k, ‖b j * z ^ j‖ := norm_sum_le _ _
    _ ≤ ∑ j ∈ Finset.range k, ‖b j‖ * r ^ j := by
      apply Finset.sum_le_sum
      intro j _
      rw [norm_mul, norm_pow]
      exact mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (norm_nonneg _) hz j) (norm_nonneg _)

/-- 014D specialized to the concrete finite EM approximant and explicit
    polynomials. Analyticity and polynomial norm budgets are derived,
    not supplied as hypotheses. Series cancellation and EM error remain inputs. -/
theorem zeta_disk_em_three_taylor_certificate
    (N k : ℕ) (a : ℂ) (R : ℝ) (b c : ℕ → ℂ)
    (p : FormalMultilinearSeries ℂ ℂ ℂ)
    (q err Bz : ℝ)
    (hq : 0 ≤ q) (hq1 : q < 1) (herr : 0 ≤ err) (hBz : 0 ≤ Bz)
    (hpole : ∀ w ∈ closure (Metric.ball (0 : ℂ) 1), a + (R : ℂ) * w ≠ 1)
    (hp : HasFPowerSeriesAt
      (fun w => 1 - emThree N (a + (R : ℂ) * w) * diskPolynomial k b w -
        diskPolynomial k c w) p 0)
    (hzero : ∀ j < k, p.coeff j = 0)
    (hZb : ∀ w ∈ frontier (Metric.ball (0 : ℂ) 1),
      ‖emThree N (a + (R : ℂ) * w)‖ ≤ Bz)
    (herror : ∀ w : ℂ, ‖w‖ ≤ q →
      ‖emThree N (a + (R : ℂ) * w) - riemannZeta (a + (R : ℂ) * w)‖ ≤ err)
    (hsmall : (err * diskCoeffBudget k b q + diskCoeffBudget k c q) +
      q ^ k * (1 + Bz * diskCoeffBudget k b 1 + diskCoeffBudget k c 1) < 1)
    (z : ℂ) (hz : ‖z‖ ≤ q) :
    riemannZeta (a + (R : ℂ) * z) ≠ 0 := by
  have hZ : AnalyticOnNhd ℂ (fun w : ℂ => emThree N (a + (R : ℂ) * w))
      (closure (Metric.ball (0 : ℂ) 1)) := by
    intro w hw
    have ha : AnalyticAt ℂ (fun v : ℂ => a + (R : ℂ) * v) w := by fun_prop
    exact AnalyticAt.comp' (f := fun v : ℂ => a + (R : ℂ) * v)
      (g := emThree N) (x := w) (em_three_analyticAt N _ (hpole w hw)) ha
  have hP : AnalyticOnNhd ℂ (diskPolynomial k b)
      (closure (Metric.ball (0 : ℂ) 1)) :=
    fun w _ => disk_polynomial_analyticAt k b w
  have hC : AnalyticOnNhd ℂ (diskPolynomial k c)
      (closure (Metric.ball (0 : ℂ) 1)) :=
    fun w _ => disk_polynomial_analyticAt k c w
  have hbd : ∀ w ∈ frontier (Metric.ball (0 : ℂ) 1), ‖w‖ ≤ 1 := by
    intro w hw
    have hw' : w ∈ closure (Metric.ball (0 : ℂ) 1) \ Metric.ball (0 : ℂ) 1 := by
      simpa only [frontier, Metric.isOpen_ball.interior_eq] using hw
    have hc := Metric.closure_ball_subset_closedBall hw'.1
    simpa only [Metric.mem_closedBall, dist_zero_right] using hc
  exact zeta_disk_approx_taylor_residual_certificate a R
    (fun w => emThree N (a + (R : ℂ) * w)) (diskPolynomial k b) (diskPolynomial k c)
    p k q err Bz (diskCoeffBudget k b 1) (diskCoeffBudget k b q)
    (diskCoeffBudget k c 1) (diskCoeffBudget k c q)
    hq hq1 herr hBz hZ hP hC hp hzero hZb
    (fun w hw => disk_polynomial_norm_le k b 1 w (hbd w hw))
    (fun w hw => disk_polynomial_norm_le k c 1 w (hbd w hw))
    (fun w hw => disk_polynomial_norm_le k b q w hw)
    (fun w hw => disk_polynomial_norm_le k c q w hw)
    herror hsmall z hz

#print axioms em_three_analyticAt
#print axioms disk_polynomial_analyticAt
#print axioms disk_polynomial_norm_le
#print axioms zeta_disk_em_three_taylor_certificate



/-- The exact Taylor series of a finite coefficient polynomial. -/
theorem disk_polynomial_hasFPowerSeriesAt (k : ℕ) (b : ℕ → ℂ) :
    HasFPowerSeriesAt (diskPolynomial k b)
      (FormalMultilinearSeries.ofScalars ℂ (fun j => if j < k then b j else 0)) 0 := by
  apply hasFPowerSeriesAt_iff.mpr
  refine Eventually.of_forall fun z => ?_
  simp only [zero_add, FormalMultilinearSeries.coeff_ofScalars]
  apply (hasSum_nat_add_iff' k).1
  have hsum : (∑ j ∈ Finset.range k, z ^ j • (if j < k then b j else 0)) =
      diskPolynomial k b z := by
    unfold diskPolynomial
    apply Finset.sum_congr rfl
    intro j hj
    rw [if_pos (Finset.mem_range.mp hj), smul_eq_mul, mul_comm]
  rw [hsum, sub_self]
  have htail : (fun n : ℕ => z ^ (n + k) • (if n + k < k then b (n + k) else 0)) =
      fun _ => (0 : ℂ) := by
    funext n
    simp [show ¬ n + k < k by omega]
  rw [htail]
  exact hasSum_zero

/-- Cauchy product of two genuine complex Taylor series, with explicit
    scalar coefficients. Absolute convergence is supplied by their radii. -/
theorem scalar_power_series_product_at_zero
    (f g : ℂ → ℂ) (p q : FormalMultilinearSeries ℂ ℂ ℂ)
    (hp : HasFPowerSeriesAt f p 0) (hq : HasFPowerSeriesAt g q 0) :
    HasFPowerSeriesAt (fun z => f z * g z)
      (FormalMultilinearSeries.ofScalars ℂ
        (fun n => ∑ j ∈ Finset.range (n + 1), p.coeff j * q.coeff (n - j))) 0 := by
  obtain ⟨r, hr⟩ := hp
  obtain ⟨s, hs⟩ := hq
  apply hasFPowerSeriesAt_iff.mpr
  filter_upwards [EMetric.ball_mem_nhds (0 : ℂ) hr.r_pos,
    EMetric.ball_mem_nhds (0 : ℂ) hs.r_pos] with z hz hw
  have hpn := p.summable_norm_apply (EMetric.ball_subset_ball hr.r_le hz)
  have hqn := q.summable_norm_apply (EMetric.ball_subset_ball hs.r_le hw)
  have h := hasSum_sum_range_mul_of_summable_norm hpn hqn
  rw [(hr.hasSum hz).tsum_eq, (hs.hasSum hw).tsum_eq] at h
  have he : (fun n : ℕ => z ^ n •
      (FormalMultilinearSeries.ofScalars ℂ
        (fun m => ∑ j ∈ Finset.range (m + 1), p.coeff j * q.coeff (m - j))).coeff n) =
      (fun n : ℕ => ∑ j ∈ Finset.range (n + 1),
        (p j fun _ => z) * (q (n - j) fun _ => z)) := by
    funext n
    simp only [FormalMultilinearSeries.coeff_ofScalars, smul_eq_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    have hj' : j ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
    rw [FormalMultilinearSeries.apply_eq_pow_smul_coeff,
      FormalMultilinearSeries.apply_eq_pow_smul_coeff]
    simp only [smul_eq_mul]
    calc
      z ^ n * (p.coeff j * q.coeff (n - j)) =
          z ^ (j + (n - j)) * (p.coeff j * q.coeff (n - j)) := by
            rw [Nat.add_sub_of_le hj']
      _ = (z ^ j * p.coeff j) * (z ^ (n - j) * q.coeff (n - j)) := by
        rw [pow_add]
        ring
  rw [he]
  exact h

/-- Exact exponential Taylor coefficients for an affine argument. -/
theorem affine_exponential_hasFPowerSeriesAt (u v : ℂ) :
    HasFPowerSeriesAt (fun z : ℂ => Complex.exp (u + v * z))
      (FormalMultilinearSeries.ofScalars ℂ
        (fun n => Complex.exp u * v ^ n / (n.factorial : ℂ))) 0 := by
  apply hasFPowerSeriesAt_iff.mpr
  refine Eventually.of_forall fun z => ?_
  simp only [zero_add]
  have h := (NormedSpace.expSeries_div_hasSum_exp ℂ (v * z)).mul_left (Complex.exp u)
  rw [← Complex.exp_eq_exp_ℂ, ← Complex.exp_add] at h
  have he : (fun n : ℕ => z ^ n •
      (FormalMultilinearSeries.ofScalars ℂ
        (fun j => Complex.exp u * v ^ j / (j.factorial : ℂ))).coeff n) =
      fun n : ℕ => Complex.exp u * ((v * z) ^ n / (n.factorial : ℂ)) := by
    funext n
    rw [FormalMultilinearSeries.coeff_ofScalars, smul_eq_mul, mul_pow]
    ring
  rw [he]
  exact h

/-- The elementary exponential series used for each actual EM Dirichlet term. -/
theorem em_dirichlet_hasFPowerSeriesAt (n : ℕ) (a : ℂ) (R : ℝ) :
    HasFPowerSeriesAt (fun z : ℂ => emDirichletTerm n (a + (R : ℂ) * z))
      (FormalMultilinearSeries.ofScalars ℂ
        (fun j => emDirichletTerm n a *
          (-(R : ℂ) * (Real.log (n : ℝ) : ℂ)) ^ j / (j.factorial : ℂ))) 0 := by
  have he : (fun z : ℂ => emDirichletTerm n (a + (R : ℂ) * z)) =
      fun z : ℂ => Complex.exp
        (-a * (Real.log (n : ℝ) : ℂ) +
          (-(R : ℂ) * (Real.log (n : ℝ) : ℂ)) * z) := by
    funext z
    unfold emDirichletTerm
    congr 1
    ring
  rw [he]
  exact affine_exponential_hasFPowerSeriesAt
    (-a * (Real.log (n : ℝ) : ℂ)) (-(R : ℂ) * (Real.log (n : ℝ) : ℂ))

/-- Computable finite convolution for the Taylor correction of 1 - Z P.
    p is the true Taylor series of Z; b is the chosen polynomial. -/
noncomputable def diskTaylorCorrection (k : ℕ)
    (p : FormalMultilinearSeries ℂ ℂ ℂ) (b : ℕ → ℂ) (j : ℕ) : ℂ :=
  (if j < 1 then 1 else 0) -
    ∑ i ∈ Finset.range (j + 1), p.coeff i * (if j - i < k then b (j - i) else 0)

/-- Automatic cancellation of the first k residual coefficients for the
    concrete EM certificate. Only a true EM Taylor series and bounds remain
    to be supplied; the residual series and its zero coefficients are derived. -/
theorem zeta_disk_em_three_convolution_certificate
    (N k : ℕ) (a : ℂ) (R : ℝ) (b : ℕ → ℂ)
    (p : FormalMultilinearSeries ℂ ℂ ℂ)
    (q err Bz : ℝ)
    (hq : 0 ≤ q) (hq1 : q < 1) (herr : 0 ≤ err) (hBz : 0 ≤ Bz)
    (hpole : ∀ w ∈ closure (Metric.ball (0 : ℂ) 1), a + (R : ℂ) * w ≠ 1)
    (hp : HasFPowerSeriesAt (fun w => emThree N (a + (R : ℂ) * w)) p 0)
    (hZb : ∀ w ∈ frontier (Metric.ball (0 : ℂ) 1),
      ‖emThree N (a + (R : ℂ) * w)‖ ≤ Bz)
    (herror : ∀ w : ℂ, ‖w‖ ≤ q →
      ‖emThree N (a + (R : ℂ) * w) - riemannZeta (a + (R : ℂ) * w)‖ ≤ err)
    (hsmall : (err * diskCoeffBudget k b q +
      diskCoeffBudget k (diskTaylorCorrection k p b) q) +
      q ^ k * (1 + Bz * diskCoeffBudget k b 1 +
        diskCoeffBudget k (diskTaylorCorrection k p b) 1) < 1)
    (z : ℂ) (hz : ‖z‖ ≤ q) :
    riemannZeta (a + (R : ℂ) * z) ≠ 0 := by
  let pb := FormalMultilinearSeries.ofScalars ℂ (fun j => if j < k then b j else 0)
  let pp := FormalMultilinearSeries.ofScalars ℂ
    (fun n => ∑ j ∈ Finset.range (n + 1), p.coeff j * pb.coeff (n - j))
  let p1 := FormalMultilinearSeries.ofScalars ℂ (fun j => if j < 1 then (1 : ℂ) else 0)
  let pc := FormalMultilinearSeries.ofScalars ℂ
    (fun j => if j < k then diskTaylorCorrection k p b j else 0)
  have hb : HasFPowerSeriesAt (diskPolynomial k b) pb 0 :=
    disk_polynomial_hasFPowerSeriesAt k b
  have hprod : HasFPowerSeriesAt
      (fun w => emThree N (a + (R : ℂ) * w) * diskPolynomial k b w) pp 0 :=
    scalar_power_series_product_at_zero _ _ p pb hp hb
  have h1 : HasFPowerSeriesAt (fun _ : ℂ => (1 : ℂ)) p1 0 := by
    have he : diskPolynomial 1 (fun _ => (1 : ℂ)) = (fun _ : ℂ => (1 : ℂ)) := by
      funext w
      simp [diskPolynomial]
    simpa only [he] using disk_polynomial_hasFPowerSeriesAt 1 (fun _ => (1 : ℂ))
  have hc : HasFPowerSeriesAt (diskPolynomial k (diskTaylorCorrection k p b)) pc 0 :=
    disk_polynomial_hasFPowerSeriesAt k (diskTaylorCorrection k p b)
  have hr : HasFPowerSeriesAt
      (fun w => 1 - emThree N (a + (R : ℂ) * w) * diskPolynomial k b w -
        diskPolynomial k (diskTaylorCorrection k p b) w) (p1 - pp - pc) 0 :=
    (h1.sub hprod).sub hc
  have hzero : ∀ j < k, (p1 - pp - pc).coeff j = 0 := by
    intro j hj
    change p1.coeff j - pp.coeff j - pc.coeff j = 0
    simp [p1, pp, pc, pb, diskTaylorCorrection, hj]
  exact zeta_disk_em_three_taylor_certificate N k a R b (diskTaylorCorrection k p b)
    (p1 - pp - pc) q err Bz hq hq1 herr hBz hpole hr hzero hZb herror hsmall z hz

/-- A concrete zeta modulus bound from the previously verified Euler
    approximation at N=1, rather than a new assumed analytic estimate. -/
theorem riemann_zeta_norm_bound_from_euler {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖riemannZeta s‖ ≤ ‖s‖ / s.re + ‖s‖ / ‖s - 1‖ := by
  have he : correctedApprox 1 s = s / (s - 1) := by
    simp [correctedApprox, finiteZeta, dirichletWeight, eulerCorrection]
    field_simp [sub_ne_zero.mpr h1]
  have h := riemann_zeta_euler_error_bound hs h1 (N := 1) (by decide)
  rw [he] at h
  have hb : ‖riemannZeta s - s / (s - 1)‖ ≤ ‖s‖ / s.re := by
    simpa [eulerErrorBound] using h
  calc
    ‖riemannZeta s‖ =
        ‖(riemannZeta s - s / (s - 1)) + s / (s - 1)‖ := by rw [sub_add_cancel]
    _ ≤ ‖riemannZeta s - s / (s - 1)‖ + ‖s / (s - 1)‖ := norm_add_le _ _
    _ ≤ ‖s‖ / s.re + ‖s‖ / ‖s - 1‖ := by
      rw [norm_div]
      exact add_le_add_right hb _

#print axioms disk_polynomial_hasFPowerSeriesAt
#print axioms scalar_power_series_product_at_zero
#print axioms affine_exponential_hasFPowerSeriesAt
#print axioms em_dirichlet_hasFPowerSeriesAt
#print axioms zeta_disk_em_three_convolution_certificate
#print axioms riemann_zeta_norm_bound_from_euler



/-- Explicit coefficient convolution, in the representation already verified above. -/
noncomputable def scalarSeriesMul
    (p q : FormalMultilinearSeries ℂ ℂ ℂ) : FormalMultilinearSeries ℂ ℂ ℂ :=
  FormalMultilinearSeries.ofScalars ℂ
    (fun n => ∑ j ∈ Finset.range (n + 1), p.coeff j * q.coeff (n - j))

theorem scalar_series_mul_at_zero
    {f g : ℂ → ℂ} {p q : FormalMultilinearSeries ℂ ℂ ℂ}
    (hp : HasFPowerSeriesAt f p 0) (hq : HasFPowerSeriesAt g q 0) :
    HasFPowerSeriesAt (fun z => f z * g z) (scalarSeriesMul p q) 0 :=
  scalar_power_series_product_at_zero f g p q hp hq

/-- Constant coefficient series, with all higher terms zero. -/
theorem scalar_const_series_at_zero (c : ℂ) :
    HasFPowerSeriesAt (fun _ : ℂ => c) (constFormalMultilinearSeries ℂ ℂ c) 0 :=
  hasFPowerSeriesAt_const

/-- A finite sum of actual Taylor expansions. -/
theorem scalar_series_finset_sum_at_zero {ι : Type*} (I : Finset ι)
    (f : ι → ℂ → ℂ) (p : ι → FormalMultilinearSeries ℂ ℂ ℂ)
    (h : ∀ i, HasFPowerSeriesAt (f i) (p i) 0) :
    HasFPowerSeriesAt (fun z => ∑ i ∈ I, f i z) (∑ i ∈ I, p i) 0 := by
  classical
  induction I using Finset.induction_on with
  | empty =>
    simpa only [Finset.sum_empty, constFormalMultilinearSeries_zero]
      using scalar_const_series_at_zero 0
  | insert i I hi ih =>
    simp only [Finset.sum_insert hi]
    exact (h i).add ih

/-- Explicit affine Taylor series. -/
noncomputable def scalarAffineSeries (u v : ℂ) : FormalMultilinearSeries ℂ ℂ ℂ :=
  FormalMultilinearSeries.ofScalars ℂ
    (fun j => if j < 2 then (if j = 0 then u else v) else 0)

theorem scalar_affine_series_at_zero (u v : ℂ) :
    HasFPowerSeriesAt (fun z : ℂ => u + v * z) (scalarAffineSeries u v) 0 := by
  have he : diskPolynomial 2 (fun j => if j = 0 then u else v) =
      (fun z : ℂ => u + v * z) := by
    funext z
    simp [diskPolynomial, Finset.sum_range_succ]
  simpa only [scalarAffineSeries, he] using
    disk_polynomial_hasFPowerSeriesAt 2 (fun j => if j = 0 then u else v)

theorem scalar_shifted_affine_series_at_zero (u v j : ℂ) :
    HasFPowerSeriesAt (fun z : ℂ => u + v * z + j)
      (scalarAffineSeries (u + j) v) 0 := by
  have he : (fun z : ℂ => u + v * z + j) = (fun z : ℂ => u + j + v * z) := by
    funext z
    ring
  rw [he]
  exact scalar_affine_series_at_zero (u + j) v

/-- Exact Taylor series of the reciprocal of a nonzero-centered affine map.
    The geometric series converges on a neighborhood of zero. -/
noncomputable def scalarReciprocalSeries (A B : ℂ) : FormalMultilinearSeries ℂ ℂ ℂ :=
  FormalMultilinearSeries.ofScalars ℂ (fun n => A⁻¹ * (-B / A) ^ n)

theorem scalar_reciprocal_series_at_zero (A B : ℂ) (hA : A ≠ 0) :
    HasFPowerSeriesAt (fun z : ℂ => (A + B * z)⁻¹) (scalarReciprocalSeries A B) 0 := by
  let v : ℂ := -B / A
  have hopen : IsOpen {z : ℂ | ‖v * z‖ < 1} :=
    isOpen_lt (continuous_const.mul continuous_id).norm continuous_const
  have hnear : ∀ᶠ z : ℂ in 𝓝 0, ‖v * z‖ < 1 :=
    hopen.mem_nhds (by simp)
  apply hasFPowerSeriesAt_iff.mpr
  filter_upwards [hnear] with z hz
  have h := (hasSum_geometric_of_norm_lt_one hz).mul_left A⁻¹
  have hvA : v * A = -B := div_mul_cancel₀ _ hA
  have he : (1 - v * z) * A = A + B * z := by
    calc
      (1 - v * z) * A = A - (v * A) * z := by ring
      _ = A + B * z := by rw [hvA]; ring
  have hval : A⁻¹ * (1 - v * z)⁻¹ = (A + B * z)⁻¹ := by
    rw [← he, mul_inv_rev]
  rw [hval] at h
  have hterms : (fun n : ℕ => z ^ n • (scalarReciprocalSeries A B).coeff n) =
      (fun n : ℕ => A⁻¹ * (v * z) ^ n) := by
    funext n
    simp only [scalarReciprocalSeries, FormalMultilinearSeries.coeff_ofScalars,
      smul_eq_mul, mul_pow, v]
    ring
  simpa only [zero_add, hterms] using h

/-- Explicit Dirichlet-term Taylor series. -/
noncomputable def emDirichletSeries (n : ℕ) (a : ℂ) (R : ℝ) :
    FormalMultilinearSeries ℂ ℂ ℂ :=
  FormalMultilinearSeries.ofScalars ℂ
    (fun j => emDirichletTerm n a *
      (-(R : ℂ) * (Real.log (n : ℝ) : ℂ)) ^ j / (j.factorial : ℂ))

/-- Coefficients of the Bernoulli correction polynomial, obtained by
    finite convolutions of affine factors. -/
noncomputable def emBernoulliSeries (N : ℕ) (a : ℂ) (R : ℝ) :
    FormalMultilinearSeries ℂ ℂ ℂ :=
  let p0 := scalarAffineSeries a (R : ℂ)
  let p1 := scalarAffineSeries (a + 1) (R : ℂ)
  let p2 := scalarAffineSeries (a + 2) (R : ℂ)
  let p3 := scalarAffineSeries (a + 3) (R : ℂ)
  let p4 := scalarAffineSeries (a + 4) (R : ℂ)
  let p03 := scalarSeriesMul (scalarSeriesMul p0 p1) p2
  let p05 := scalarSeriesMul (scalarSeriesMul p03 p3) p4
  constFormalMultilinearSeries ℂ ℂ (1 / 2 : ℂ) +
    scalarSeriesMul (constFormalMultilinearSeries ℂ ℂ (1 / (12 * (N : ℂ)))) p0 -
    scalarSeriesMul (constFormalMultilinearSeries ℂ ℂ (1 / (720 * (N : ℂ)^3))) p03 +
    scalarSeriesMul (constFormalMultilinearSeries ℂ ℂ (1 / (30240 * (N : ℂ)^5))) p05

theorem em_bernoulli_series_at_zero (N : ℕ) (a : ℂ) (R : ℝ) :
    HasFPowerSeriesAt (fun z : ℂ =>
      (1 / 2 : ℂ) + (1 / (12 * (N : ℂ))) * (a + (R : ℂ) * z) -
      (1 / (720 * (N : ℂ)^3)) *
        ((a + (R : ℂ) * z) * (a + (R : ℂ) * z + 1) * (a + (R : ℂ) * z + 2)) +
      (1 / (30240 * (N : ℂ)^5)) *
        ((a + (R : ℂ) * z) * (a + (R : ℂ) * z + 1) * (a + (R : ℂ) * z + 2) *
          (a + (R : ℂ) * z + 3) * (a + (R : ℂ) * z + 4)))
      (emBernoulliSeries N a R) 0 := by
  have h0 := scalar_affine_series_at_zero a (R : ℂ)
  have h1 := scalar_shifted_affine_series_at_zero a (R : ℂ) 1
  have h2 := scalar_shifted_affine_series_at_zero a (R : ℂ) 2
  have h3 := scalar_shifted_affine_series_at_zero a (R : ℂ) 3
  have h4 := scalar_shifted_affine_series_at_zero a (R : ℂ) 4
  have h03 := scalar_series_mul_at_zero (scalar_series_mul_at_zero h0 h1) h2
  have h05 := scalar_series_mul_at_zero (scalar_series_mul_at_zero h03 h3) h4
  have hlin := scalar_series_mul_at_zero
    (scalar_const_series_at_zero (1 / (12 * (N : ℂ)))) h0
  have hcub := scalar_series_mul_at_zero
    (scalar_const_series_at_zero (1 / (720 * (N : ℂ)^3))) h03
  have hfifth := scalar_series_mul_at_zero
    (scalar_const_series_at_zero (1 / (30240 * (N : ℂ)^5))) h05
  exact (((scalar_const_series_at_zero (1 / 2)).add hlin).sub hcub).add hfifth

/-- The complete, explicit Taylor series of emThree at the scaled center.
    No choice of an abstract series is used. -/
noncomputable def emThreeSeries (N : ℕ) (a : ℂ) (R : ℝ) :
    FormalMultilinearSeries ℂ ℂ ℂ :=
  (∑ n ∈ Finset.range (N - 1), emDirichletSeries (n + 1) a R) +
  scalarSeriesMul
    (scalarSeriesMul (constFormalMultilinearSeries ℂ ℂ (N : ℂ)) (emDirichletSeries N a R))
    (scalarReciprocalSeries (a - 1) (R : ℂ)) +
  scalarSeriesMul (emDirichletSeries N a R) (emBernoulliSeries N a R)

theorem em_three_hasFPowerSeriesAt (N : ℕ) (a : ℂ) (R : ℝ) (ha : a ≠ 1) :
    HasFPowerSeriesAt (fun z : ℂ => emThree N (a + (R : ℂ) * z))
      (emThreeSeries N a R) 0 := by
  have hd (n : ℕ) : HasFPowerSeriesAt
      (fun z : ℂ => emDirichletTerm n (a + (R : ℂ) * z))
      (emDirichletSeries n a R) 0 :=
    em_dirichlet_hasFPowerSeriesAt n a R
  have hsum := scalar_series_finset_sum_at_zero (Finset.range (N - 1))
    (fun n z => emDirichletTerm (n + 1) (a + (R : ℂ) * z))
    (fun n => emDirichletSeries (n + 1) a R) (fun n => hd (n + 1))
  have hrec : HasFPowerSeriesAt (fun z : ℂ => (a + (R : ℂ) * z - 1)⁻¹)
      (scalarReciprocalSeries (a - 1) (R : ℂ)) 0 := by
    have he : (fun z : ℂ => (a + (R : ℂ) * z - 1)⁻¹) =
        (fun z : ℂ => ((a - 1) + (R : ℂ) * z)⁻¹) := by
      funext z
      congr 1
      ring
    rw [he]
    exact scalar_reciprocal_series_at_zero (a - 1) (R : ℂ) (sub_ne_zero.mpr ha)
  have hpole := scalar_series_mul_at_zero
    (scalar_series_mul_at_zero (scalar_const_series_at_zero (N : ℂ)) (hd N)) hrec
  have hcorr := scalar_series_mul_at_zero (hd N) (em_bernoulli_series_at_zero N a R)
  unfold emThreeSeries emThree
  simpa only [div_eq_mul_inv] using (hsum.add hpole).add hcorr

/-- Fully instantiated Taylor coefficient certificate, with no supplied
    power series or cancellation hypothesis. The remaining hypotheses are
    geometric, approximation and numerical norm budgets. -/
theorem zeta_disk_em_three_explicit_series_certificate
    (N k : ℕ) (a : ℂ) (R : ℝ) (b : ℕ → ℂ) (q err Bz : ℝ)
    (hq : 0 ≤ q) (hq1 : q < 1) (herr : 0 ≤ err) (hBz : 0 ≤ Bz)
    (hpole : ∀ w ∈ closure (Metric.ball (0 : ℂ) 1), a + (R : ℂ) * w ≠ 1)
    (hZb : ∀ w ∈ frontier (Metric.ball (0 : ℂ) 1),
      ‖emThree N (a + (R : ℂ) * w)‖ ≤ Bz)
    (herror : ∀ w : ℂ, ‖w‖ ≤ q →
      ‖emThree N (a + (R : ℂ) * w) - riemannZeta (a + (R : ℂ) * w)‖ ≤ err)
    (hsmall : (err * diskCoeffBudget k b q +
      diskCoeffBudget k (diskTaylorCorrection k (emThreeSeries N a R) b) q) +
      q ^ k * (1 + Bz * diskCoeffBudget k b 1 +
        diskCoeffBudget k (diskTaylorCorrection k (emThreeSeries N a R) b) 1) < 1)
    (z : ℂ) (hz : ‖z‖ ≤ q) :
    riemannZeta (a + (R : ℂ) * z) ≠ 0 := by
  have hcenter : (0 : ℂ) ∈ closure (Metric.ball (0 : ℂ) 1) :=
    subset_closure (by simp)
  have ha : a ≠ 1 := by
    simpa using hpole 0 hcenter
  exact zeta_disk_em_three_convolution_certificate N k a R b (emThreeSeries N a R)
    q err Bz hq hq1 herr hBz hpole (em_three_hasFPowerSeriesAt N a R ha)
    hZb herror hsmall z hz

#print axioms scalar_series_mul_at_zero
#print axioms scalar_const_series_at_zero
#print axioms scalar_series_finset_sum_at_zero
#print axioms scalar_affine_series_at_zero
#print axioms scalar_shifted_affine_series_at_zero
#print axioms scalar_reciprocal_series_at_zero
#print axioms em_bernoulli_series_at_zero
#print axioms em_three_hasFPowerSeriesAt
#print axioms zeta_disk_em_three_explicit_series_certificate

end IRHR
