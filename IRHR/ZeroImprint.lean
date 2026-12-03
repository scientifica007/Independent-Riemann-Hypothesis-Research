import IRHR.FiniteConvolution
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Analytic.Order

set_option warningAsError true

open Set Filter
open scoped Topology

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

end IRHR
