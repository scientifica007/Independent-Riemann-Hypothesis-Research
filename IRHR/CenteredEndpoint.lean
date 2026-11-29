import IRHR.DirectionalComparison

set_option warningAsError true

open scoped Interval Topology
open Filter Set MeasureTheory

namespace IRHR

theorem centered_trapezoid_cell_bound {a : ℝ} {f g h : ℝ → ℂ}
    (hf : ∀ x ∈ Icc a (a + 1), HasDerivAt f (g x) x)
    (hg : ∀ x ∈ Icc a (a + 1), HasDerivAt g (h x) x)
    (hh : ContinuousOn h (Icc a (a + 1))) :
    ‖(1 / 2 : ℝ) • (f a + f (a + 1)) - (∫ x in a..(a + 1), f x) -
      (1 / 16 : ℝ) • (g (a + 1) - g a)‖ ≤
      (1 / 16 : ℝ) * ∫ x in a..(a + 1), ‖h x‖ := by
  have hab : a ≤ a + 1 := by linarith
  let q : ℝ → ℝ := fun x => 2 * (x - a) * (a + 1 - x)
  let u : ℝ → ℝ := fun x => (1 / 4 : ℝ) * q x - 1 / 16
  have hqc : ContinuousOn q (Icc a (a + 1)) := by dsimp [q]; fun_prop
  have huc : ContinuousOn u (Icc a (a + 1)) := by dsimp [u, q]; fun_prop
  have hH := hh.intervalIntegrable_of_Icc (μ := volume) hab
  have hQ : (∫ x in a..(a + 1), (1 / 4 : ℝ) • (q x • h x)) =
      (1 / 4 : ℝ) • (∫ x in a..(a + 1), q x • h x) := by
    rw [intervalIntegral.integral_smul]
  have hFTC : (∫ x in a..(a + 1), h x) = g (a + 1) - g a := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt
    · intro x hx
      rw [uIcc_of_le hab] at hx
      exact hg x hx
    · exact hH
  have he : (∫ x in a..(a + 1), u x • h x) =
      (1 / 4 : ℝ) • (∫ x in a..(a + 1), q x • h x) -
        (1 / 16 : ℝ) • (g (a + 1) - g a) := by
    simp only [u, sub_smul, mul_smul]
    have hI' : IntervalIntegrable (fun x => (1 / 4 : ℝ) • (q x • h x))
        volume a (a + 1) :=
      (continuous_const.continuousOn.smul (hqc.smul hh)).intervalIntegrable_of_Icc hab
    have hH' : IntervalIntegrable (fun x => (1 / 16 : ℝ) • h x)
        volume a (a + 1) :=
      (continuous_const.continuousOn.smul hh).intervalIntegrable_of_Icc hab
    rw [intervalIntegral.integral_sub hI' hH', hQ,
      intervalIntegral.integral_smul, hFTC]
  have hk := trapezoid_kernel_identity hf hg hh
  change (1 / 2 : ℝ) • (f a + f (a + 1)) - (∫ x in a..(a + 1), f x) =
      (1 / 4 : ℝ) • (∫ x in a..(a + 1), q x • h x) at hk
  rw [hk, ← he, ← intervalIntegral.integral_const_mul]
  apply (intervalIntegral.norm_integral_le_integral_norm hab).trans
  apply intervalIntegral.integral_mono_on hab
    ((huc.smul hh).norm.intervalIntegrable_of_Icc hab)
    ((continuous_const.continuousOn.mul hh.norm).intervalIntegrable_of_Icc hab)
  intro x hx
  rw [norm_smul, Real.norm_eq_abs]
  apply mul_le_mul_of_nonneg_right _ (norm_nonneg (h x))
  have hl : 0 ≤ (x - a) * (a + 1 - x) :=
    mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hx.2)
  apply abs_le.mpr
  dsimp [u, q]
  constructor
  · linarith
  · nlinarith [sq_nonneg (x - a - 1 / 2)]

noncomputable def endpointDerivative (N : ℕ) (s : ℂ) : ℂ :=
  (-s) * ((N : ℝ) : ℂ) ^ (-s - 1)

noncomputable def centeredEndpoint (N : ℕ) (s : ℂ) : ℂ :=
  endpointApprox N s - (1 / 16 : ℝ) • endpointDerivative N s

theorem zeta_centered_trapezoid_cell_error {s : ℂ} (hs : 0 < s.re) {a : ℝ} (ha : 0 < a) :
    ‖(1 / 2 : ℝ) • ((a : ℂ) ^ (-s) + ((a + 1 : ℝ) : ℂ) ^ (-s)) -
        (∫ x in a..(a + 1), (x : ℂ) ^ (-s)) -
      (1 / 16 : ℝ) • ((-s) * ((a + 1 : ℝ) : ℂ) ^ (-s - 1) -
        (-s) * (a : ℂ) ^ (-s - 1))‖ ≤
      ‖s‖ * ‖s + 1‖ / (16 * (s.re + 1)) *
        (a ^ (-s.re - 1) - (a + 1) ^ (-s.re - 1)) := by
  have hab : a ≤ a + 1 := by linarith
  have hh : ContinuousOn (fun x : ℝ => s * (s + 1) * (x : ℂ) ^ (-s - 2))
      (Icc a (a + 1)) := by
    apply continuousOn_const.mul
    intro x hx
    exact (Complex.continuousAt_ofReal_cpow_const x (-s - 2)
      (Or.inr (ha.trans_le hx.1).ne')).continuousWithinAt
  have h := centered_trapezoid_cell_bound
    (fun x hx => zeta_power_derivative hs (ha.trans_le hx.1))
    (fun x hx => zeta_power_second_derivative hs (ha.trans_le hx.1)) hh
  have heq : (∫ x in a..(a + 1), ‖s * (s + 1) * (x : ℂ) ^ (-s - 2)‖) =
      ∫ x in a..(a + 1), (‖s‖ * ‖s + 1‖) * x ^ (-s.re - 2) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [uIcc_of_le hab] at hx
    exact zeta_power_second_derivative_norm (ha.trans_le hx.1)
  rw [heq, intervalIntegral.integral_const_mul] at h
  have hzero : (0 : ℝ) ∉ uIcc a (a + 1) := by
    rw [uIcc_of_le hab]
    intro hz
    exact (not_le_of_gt ha) hz.1
  have hr : -s.re - 2 ≠ -1 := by linarith
  have hi := integral_rpow (a := a) (b := a + 1) (r := -s.re - 2)
    (Or.inr ⟨hr, hzero⟩)
  rw [show -s.re - 2 + 1 = -s.re - 1 by ring] at hi
  rw [hi] at h
  have hpos : 0 < s.re + 1 := by linarith
  have halg : (1 / 16 : ℝ) * (‖s‖ * ‖s + 1‖ *
      (((a + 1) ^ (-s.re - 1) - a ^ (-s.re - 1)) / (-s.re - 1))) =
      ‖s‖ * ‖s + 1‖ / (16 * (s.re + 1)) *
        (a ^ (-s.re - 1) - (a + 1) ^ (-s.re - 1)) := by
    have hd : -s.re - 1 ≠ 0 := by linarith
    field_simp [hpos.ne', hd]
    ring
  rw [halg] at h
  exact h

theorem centered_endpoint_step_bound {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖centeredEndpoint (N + 1) s - centeredEndpoint N s‖ ≤
      endpointBudget N s / 2 - endpointBudget (N + 1) s / 2 := by
  have ha : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have h := zeta_centered_trapezoid_cell_error hs ha
  unfold centeredEndpoint
  have he : endpointApprox (N + 1) s - (1 / 16 : ℝ) • endpointDerivative (N + 1) s -
      (endpointApprox N s - (1 / 16 : ℝ) • endpointDerivative N s) =
      (endpointApprox (N + 1) s - endpointApprox N s) -
        (1 / 16 : ℝ) • (endpointDerivative (N + 1) s - endpointDerivative N s) := by
    rw [smul_sub]
    abel
  rw [he, endpoint_step_identity hN h1]
  unfold endpointDerivative endpointBudget dirichletWeight
  have hc : ((N + 1 : ℕ) : ℝ) = (N : ℝ) + 1 := by simp
  rw [hc]
  have halg : ‖s‖ * ‖s + 1‖ / (8 * (s.re + 1)) * (N : ℝ) ^ (-s.re - 1) / 2 -
      ‖s‖ * ‖s + 1‖ / (8 * (s.re + 1)) * ((N : ℝ) + 1) ^ (-s.re - 1) / 2 =
      ‖s‖ * ‖s + 1‖ / (16 * (s.re + 1)) *
        ((N : ℝ) ^ (-s.re - 1) - ((N : ℝ) + 1) ^ (-s.re - 1)) := by
    have hp : s.re + 1 ≠ 0 := by linarith
    field_simp [hp]
    ring
  rw [halg]
  simpa only [Complex.ofReal_add, Complex.ofReal_natCast, Complex.ofReal_one,
    Nat.cast_add, Nat.cast_one] using h

theorem centered_endpoint_finite_budget {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) (k : ℕ) :
    ‖centeredEndpoint (N + k) s - centeredEndpoint N s‖ ≤
      endpointBudget N s / 2 - endpointBudget (N + k) s / 2 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hstep := centered_endpoint_step_bound (by omega : 0 < N + k) hs h1
    have htri := norm_add_le
      (centeredEndpoint (N + k + 1) s - centeredEndpoint (N + k) s)
      (centeredEndpoint (N + k) s - centeredEndpoint N s)
    have he : centeredEndpoint (N + k + 1) s - centeredEndpoint (N + k) s +
        (centeredEndpoint (N + k) s - centeredEndpoint N s) =
        centeredEndpoint (N + k + 1) s - centeredEndpoint N s := by ring
    rw [he] at htri
    rw [Nat.add_succ]
    linarith

theorem centered_endpoint_error {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖riemannZeta s - centeredEndpoint N s‖ ≤ endpointBudget N s / 2 := by
  apply limit_error_of_finite_budget (a := fun n => centeredEndpoint n s) N
  · have hA := (euler_limit_spec hs h1).1
    rw [euler_limit_eq_zeta hs h1] at hA
    have hp : Tendsto (fun n : ℕ => (n : ℝ) ^ (-s.re)) atTop (𝓝 0) :=
      (_root_.tendsto_rpow_neg_atTop hs).comp
        (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
    have hpos : 0 < s.re + 1 := by linarith
    have hq0 : Tendsto (fun n : ℕ => (n : ℝ) ^ (-(s.re + 1))) atTop (𝓝 0) :=
      (_root_.tendsto_rpow_neg_atTop hpos).comp
        (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
    have hq : Tendsto (fun n : ℕ => ‖s‖ * (n : ℝ) ^ (-s.re - 1)) atTop (𝓝 0) := by
      simpa only [show -(s.re + 1) = -s.re - 1 by ring, mul_zero] using
        (tendsto_const_nhds (x := ‖s‖)).mul hq0
    rw [Metric.tendsto_atTop] at hA ⊢
    intro ε hε
    obtain ⟨L, hL⟩ := hA (ε / 3) (by linarith)
    obtain ⟨M, hM⟩ := Metric.tendsto_atTop.mp hp (ε / 3) (by linarith)
    obtain ⟨Q, hQ⟩ := Metric.tendsto_atTop.mp hq (ε / 3) (by linarith)
    refine ⟨max (max L M) Q, fun k hk => ?_⟩
    have hLA := hL (N + k) (by omega : L ≤ N + k)
    have hMp := hM (N + k) (by omega : M ≤ N + k)
    have hQp := hQ (N + k) (by omega : Q ≤ N + k)
    have hpa : ((N + k : ℕ) : ℝ) ^ (-s.re) < ε / 3 := by
      simpa only [Real.dist_eq, sub_zero, abs_of_nonneg
        (Real.rpow_nonneg (Nat.cast_nonneg (N + k)) _)] using hMp
    have hqa : ‖s‖ * ((N + k : ℕ) : ℝ) ^ (-s.re - 1) < ε / 3 := by
      simpa only [Real.dist_eq, sub_zero, abs_of_nonneg
        (mul_nonneg (norm_nonneg s) (Real.rpow_nonneg (Nat.cast_nonneg (N + k)) _))] using hQp
    rw [dist_eq_norm] at hLA ⊢
    unfold centeredEndpoint endpointApprox
    have he : correctedApprox (N + k) s - (1 / 2 : ℝ) • dirichletWeight s (N + k) -
        (1 / 16 : ℝ) • endpointDerivative (N + k) s - riemannZeta s =
        ((correctedApprox (N + k) s - riemannZeta s) -
          (1 / 2 : ℝ) • dirichletWeight s (N + k)) -
          (1 / 16 : ℝ) • endpointDerivative (N + k) s := by abel
    rw [he]
    have ht := norm_sub_le (correctedApprox (N + k) s - riemannZeta s)
      ((1 / 2 : ℝ) • dirichletWeight s (N + k))
    have hu := norm_sub_le
      ((correctedApprox (N + k) s - riemannZeta s) -
        (1 / 2 : ℝ) • dirichletWeight s (N + k))
      ((1 / 16 : ℝ) • endpointDerivative (N + k) s)
    rw [norm_smul, show ‖(1 / 2 : ℝ)‖ = 1 / 2 by norm_num [Real.norm_eq_abs],
      dirichlet_weight_norm (by omega : 0 < N + k)] at ht
    have h16 : ‖(1 / 16 : ℝ)‖ = 1 / 16 := by norm_num [Real.norm_eq_abs]
    rw [norm_smul, h16] at hu
    have hd : ‖endpointDerivative (N + k) s‖ =
        ‖s‖ * ((N + k : ℕ) : ℝ) ^ (-s.re - 1) := by
      unfold endpointDerivative
      exact zeta_power_derivative_norm (by exact_mod_cast (by omega : 0 < N + k))
    rw [hd] at hu
    linarith only [ht, hu, hLA, hpa, hqa, hε]
  · intro k
    have h := centered_endpoint_finite_budget hN hs h1 k
    have hn := endpoint_budget_nonneg (N + k) hs
    linarith

theorem centered_endpoint_certificate {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1)
    (hc : endpointBudget N s / 2 < ‖centeredEndpoint N s‖) :
    riemannZeta s ≠ 0 := by
  intro hz
  have h := centered_endpoint_error hN hs h1
  rw [hz, zero_sub, norm_neg] at h
  exact (not_lt_of_ge h) hc

theorem centered_endpoint_displacement_bound {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) :
    ‖centeredEndpoint N s - endpointApprox N s‖ ≤ endpointBudget N s / 2 := by
  unfold centeredEndpoint
  have h16 : ‖(1 / 16 : ℝ)‖ = 1 / 16 := by norm_num [Real.norm_eq_abs]
  rw [sub_sub_cancel_left, norm_neg, norm_smul, h16]
  unfold endpointDerivative endpointBudget
  rw [zeta_power_derivative_norm (by exact_mod_cast hN)]
  have hp : 0 < s.re + 1 := by linarith
  have hr := Complex.re_le_norm (s + 1)
  simp only [Complex.add_re, Complex.one_re] at hr
  have hd : 1 ≤ ‖s + 1‖ / (s.re + 1) := (le_div_iff₀ hp).2 (by simpa using hr)
  have hm := mul_le_mul_of_nonneg_right hd
    (mul_nonneg (norm_nonneg s) (Real.rpow_nonneg (Nat.cast_nonneg N) (-s.re - 1)))
  have he : ‖s‖ * ‖s + 1‖ / (8 * (s.re + 1)) * (N : ℝ) ^ (-s.re - 1) / 2 =
      (‖s + 1‖ / (s.re + 1) * (‖s‖ * (N : ℝ) ^ (-s.re - 1))) / 16 := by
    field_simp [hp.ne']
    ring
  rw [he]
  linarith

theorem centered_endpoint_dominates {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (hc : endpointBudget N s < ‖endpointApprox N s‖) :
    endpointBudget N s / 2 < ‖centeredEndpoint N s‖ := by
  have h := centered_endpoint_displacement_bound hN hs
  have ht := norm_sub_le (centeredEndpoint N s)
    (centeredEndpoint N s - endpointApprox N s)
  rw [sub_sub_cancel] at ht
  linarith

#print axioms centered_trapezoid_cell_bound
#print axioms zeta_centered_trapezoid_cell_error
#print axioms centered_endpoint_step_bound
#print axioms centered_endpoint_finite_budget
#print axioms centered_endpoint_error
#print axioms centered_endpoint_certificate
#print axioms centered_endpoint_displacement_bound
#print axioms centered_endpoint_dominates

end IRHR
