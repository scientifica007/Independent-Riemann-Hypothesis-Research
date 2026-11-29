import IRHR.MeanZeroEndpoint

set_option warningAsError true

open scoped Interval Topology
open Filter Set MeasureTheory

namespace IRHR

theorem fourth_trapezoid_cell_bound {a : ℝ} {f g h j l : ℝ → ℂ}
    (hf : ∀ x ∈ Icc a (a + 1), HasDerivAt f (g x) x)
    (hg : ∀ x ∈ Icc a (a + 1), HasDerivAt g (h x) x)
    (hh : ∀ x ∈ Icc a (a + 1), HasDerivAt h (j x) x)
    (hj : ∀ x ∈ Icc a (a + 1), HasDerivAt j (l x) x)
    (hl : ContinuousOn l (Icc a (a + 1))) :
    ‖(1 / 2 : ℝ) • (f a + f (a + 1)) - (∫ x in a..(a + 1), f x) -
      (1 / 12 : ℝ) • (g (a + 1) - g a)‖ ≤
      (1 / 384 : ℝ) * ∫ x in a..(a + 1), ‖l x‖ := by
  have hab : a ≤ a + 1 := by linarith
  let q : ℝ → ℝ := fun x => 2 * (x - a) * (a + 1 - x)
  let u : ℝ → ℝ := fun x => (1 / 4 : ℝ) * q x - 1 / 12
  have hhc : ContinuousOn h (Icc a (a + 1)) :=
    fun x hx => (hh x hx).continuousAt.continuousWithinAt
  have hqc : ContinuousOn q (Icc a (a + 1)) := by dsimp [q]; fun_prop
  have huc : ContinuousOn u (Icc a (a + 1)) := by dsimp [u, q]; fun_prop
  have hH := hhc.intervalIntegrable_of_Icc (μ := volume) hab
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
        (1 / 12 : ℝ) • (g (a + 1) - g a) := by
    simp only [u, sub_smul, mul_smul]
    have hI' : IntervalIntegrable (fun x => (1 / 4 : ℝ) • (q x • h x))
        volume a (a + 1) :=
      (continuous_const.continuousOn.smul (hqc.smul hhc)).intervalIntegrable_of_Icc hab
    have hH' : IntervalIntegrable (fun x => (1 / 12 : ℝ) • h x)
        volume a (a + 1) :=
      (continuous_const.continuousOn.smul hhc).intervalIntegrable_of_Icc hab
    rw [intervalIntegral.integral_sub hI' hH', hQ,
      intervalIntegral.integral_smul, hFTC]
  have hk := trapezoid_kernel_identity hf hg hhc
  change (1 / 2 : ℝ) • (f a + f (a + 1)) - (∫ x in a..(a + 1), f x) =
      (1 / 4 : ℝ) • (∫ x in a..(a + 1), q x • h x) at hk
  let p : ℝ → ℝ := fun x => (x - a)^2 / 4 - (x - a)^3 / 6 - (x - a) / 12
  have hp : ∀ x ∈ Icc a (a + 1), HasDerivAt p (u x) x := by
    intro x _
    dsimp [p, u, q]
    have h2 := (((hasDerivAt_id' x).sub_const a).pow 2).div_const 4
    have h3 := (((hasDerivAt_id' x).sub_const a).pow 3).div_const 6
    have h1 := ((hasDerivAt_id' x).sub_const a).div_const 12
    convert (h2.sub h3).sub h1 using 1
    ring
  have hjc : ContinuousOn j (Icc a (a + 1)) :=
    fun x hx => (hj x hx).continuousAt.continuousWithinAt
  have hpc : ContinuousOn p (Icc a (a + 1)) := by dsimp [p]; fun_prop
  have hparts := weighted_cell_parts hab hp hh huc hjc
  have hp0 : p a = 0 := by dsimp [p]; ring
  have hp1 : p (a + 1) = 0 := by dsimp [p]; ring
  simp only [hp0, hp1, zero_smul, sub_self] at hparts
  have he' : (∫ x in a..(a + 1), u x • h x) =
      -(∫ x in a..(a + 1), p x • j x) := by
    linear_combination hparts
  let v : ℝ → ℝ := fun x => (x - a)^3 / 12 - (x - a)^4 / 24 - (x - a)^2 / 24
  have hv : ∀ x ∈ Icc a (a + 1), HasDerivAt v (p x) x := by
    intro x _
    dsimp [v, p]
    have h3 := (((hasDerivAt_id' x).sub_const a).pow 3).div_const 12
    have h4 := (((hasDerivAt_id' x).sub_const a).pow 4).div_const 24
    have h2 := (((hasDerivAt_id' x).sub_const a).pow 2).div_const 24
    convert (h3.sub h4).sub h2 using 1
    ring
  have hvc : ContinuousOn v (Icc a (a + 1)) := by dsimp [v]; fun_prop
  have hparts2 := weighted_cell_parts hab hv hj hpc hl
  have hv0 : v a = 0 := by dsimp [v]; ring
  have hv1 : v (a + 1) = 0 := by dsimp [v]; ring
  simp only [hv0, hv1, zero_smul, sub_self] at hparts2
  have he'' : -(∫ x in a..(a + 1), p x • j x) =
      (∫ x in a..(a + 1), v x • l x) := by
    linear_combination -hparts2
  rw [hk, ← he, he', he'', ← intervalIntegral.integral_const_mul]
  apply (intervalIntegral.norm_integral_le_integral_norm hab).trans
  apply intervalIntegral.integral_mono_on hab
    ((hvc.smul hl).norm.intervalIntegrable_of_Icc hab)
    ((continuous_const.continuousOn.mul hl.norm).intervalIntegrable_of_Icc hab)
  intro x hx
  rw [norm_smul, Real.norm_eq_abs]
  apply mul_le_mul_of_nonneg_right _ (norm_nonneg (l x))
  have h0 : 0 ≤ x - a := sub_nonneg.mpr hx.1
  have h1 : 0 ≤ 1 - (x - a) := by linarith [hx.2]
  have hn : 0 ≤ (x - a) * (1 - (x - a)) := mul_nonneg h0 h1
  have hb : (x - a) * (1 - (x - a)) ≤ 1 / 4 := by
    nlinarith [sq_nonneg (x - a - 1 / 2)]
  have hsquare : ((x - a) * (1 - (x - a)))^2 ≤ (1 / 4 : ℝ)^2 := by
    simpa only [pow_two] using mul_le_mul hb hb hn (by norm_num : (0 : ℝ) ≤ 1 / 4)
  have hfac : v x = -((x - a) * (1 - (x - a)))^2 / 24 := by
    dsimp [v]
    ring
  rw [hfac, abs_div, abs_neg, abs_of_nonneg (sq_nonneg _),
    abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 24)]
  calc
    _ ≤ (1 / 4 : ℝ)^2 / 24 := div_le_div_of_nonneg_right hsquare (by norm_num)
    _ = 1 / 384 := by norm_num

theorem zeta_power_fourth_derivative {s : ℂ} (hs : 0 < s.re) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun y : ℝ => -(s * (s + 1) * (s + 2)) * (y : ℂ) ^ (-s - 3))
      (s * (s + 1) * (s + 2) * (s + 3) * (x : ℂ) ^ (-s - 4)) x := by
  have hr : -s - 3 ≠ 0 := by
    intro he
    have hre := congrArg Complex.re he
    simp [Complex.sub_re] at hre
    linarith
  have h := (hasDerivAt_ofReal_cpow_const hx.ne' hr).const_mul (-(s * (s + 1) * (s + 2)))
  rw [show -s - 3 - 1 = -s - 4 by ring] at h
  convert h using 1
  ring

theorem zeta_power_fourth_derivative_norm {s : ℂ} {x : ℝ} (hx : 0 < x) :
    ‖s * (s + 1) * (s + 2) * (s + 3) * (x : ℂ) ^ (-s - 4)‖ =
      ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ * x ^ (-s.re - 4) := by
  rw [norm_mul, norm_mul, norm_mul, norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos hx]
  simp [Complex.sub_re]

noncomputable def fourthEndpointBudget (N : ℕ) (s : ℂ) : ℝ :=
  ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ / (384 * (s.re + 3)) * (N : ℝ) ^ (-s.re - 3)

theorem zeta_fourth_trapezoid_cell_error {s : ℂ} (hs : 0 < s.re) {a : ℝ} (ha : 0 < a) :
    ‖(1 / 2 : ℝ) • ((a : ℂ) ^ (-s) + ((a + 1 : ℝ) : ℂ) ^ (-s)) -
        (∫ x in a..(a + 1), (x : ℂ) ^ (-s)) -
      (1 / 12 : ℝ) • ((-s) * ((a + 1 : ℝ) : ℂ) ^ (-s - 1) -
        (-s) * (a : ℂ) ^ (-s - 1))‖ ≤
      ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ / (384 * (s.re + 3)) *
        (a ^ (-s.re - 3) - (a + 1) ^ (-s.re - 3)) := by
  have hab : a ≤ a + 1 := by linarith
  have hh : ContinuousOn (fun x : ℝ => s * (s + 1) * (s + 2) * (s + 3) * (x : ℂ) ^ (-s - 4))
      (Icc a (a + 1)) := by
    apply continuousOn_const.mul
    intro x hx
    exact (Complex.continuousAt_ofReal_cpow_const x (-s - 4)
      (Or.inr (ha.trans_le hx.1).ne')).continuousWithinAt
  have h := fourth_trapezoid_cell_bound
    (fun x hx => zeta_power_derivative hs (ha.trans_le hx.1))
    (fun x hx => zeta_power_second_derivative hs (ha.trans_le hx.1))
    (fun x hx => zeta_power_third_derivative hs (ha.trans_le hx.1))
    (fun x hx => zeta_power_fourth_derivative hs (ha.trans_le hx.1)) hh
  have heq : (∫ x in a..(a + 1), ‖s * (s + 1) * (s + 2) * (s + 3) * (x : ℂ) ^ (-s - 4)‖) =
      ∫ x in a..(a + 1), (‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖) * x ^ (-s.re - 4) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [uIcc_of_le hab] at hx
    exact zeta_power_fourth_derivative_norm (ha.trans_le hx.1)
  rw [heq, intervalIntegral.integral_const_mul] at h
  have hzero : (0 : ℝ) ∉ uIcc a (a + 1) := by
    rw [uIcc_of_le hab]
    intro hz
    exact (not_le_of_gt ha) hz.1
  have hr : -s.re - 4 ≠ -1 := by linarith
  have hi := integral_rpow (a := a) (b := a + 1) (r := -s.re - 4)
    (Or.inr ⟨hr, hzero⟩)
  rw [show -s.re - 4 + 1 = -s.re - 3 by ring] at hi
  rw [hi] at h
  have hpos : 0 < s.re + 3 := by linarith
  have halg : (1 / 384 : ℝ) * (‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ *
      (((a + 1) ^ (-s.re - 3) - a ^ (-s.re - 3)) / (-s.re - 3))) =
      ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ / (384 * (s.re + 3)) *
        (a ^ (-s.re - 3) - (a + 1) ^ (-s.re - 3)) := by
    have hd : -s.re - 3 ≠ 0 := by linarith
    field_simp [hpos.ne', hd]
    ring
  rw [halg] at h
  exact h

theorem fourth_endpoint_step_bound {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖meanEndpoint (N + 1) s - meanEndpoint N s‖ ≤
      fourthEndpointBudget N s - fourthEndpointBudget (N + 1) s := by
  have ha : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have h := zeta_fourth_trapezoid_cell_error hs ha
  unfold meanEndpoint
  have he : endpointApprox (N + 1) s - (1 / 12 : ℝ) • endpointDerivative (N + 1) s -
      (endpointApprox N s - (1 / 12 : ℝ) • endpointDerivative N s) =
      (endpointApprox (N + 1) s - endpointApprox N s) -
        (1 / 12 : ℝ) • (endpointDerivative (N + 1) s - endpointDerivative N s) := by
    rw [smul_sub]
    abel
  rw [he, endpoint_step_identity hN h1]
  unfold endpointDerivative fourthEndpointBudget dirichletWeight
  have hc : ((N + 1 : ℕ) : ℝ) = (N : ℝ) + 1 := by simp
  rw [hc]
  simpa only [Complex.ofReal_add, Complex.ofReal_natCast, Complex.ofReal_one,
    Nat.cast_add, Nat.cast_one, mul_sub] using h

theorem fourth_endpoint_finite_budget {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) (k : ℕ) :
    ‖meanEndpoint (N + k) s - meanEndpoint N s‖ ≤
      fourthEndpointBudget N s - fourthEndpointBudget (N + k) s := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hstep := fourth_endpoint_step_bound (by omega : 0 < N + k) hs h1
    have htri := norm_add_le
      (meanEndpoint (N + k + 1) s - meanEndpoint (N + k) s)
      (meanEndpoint (N + k) s - meanEndpoint N s)
    have he : meanEndpoint (N + k + 1) s - meanEndpoint (N + k) s +
        (meanEndpoint (N + k) s - meanEndpoint N s) =
        meanEndpoint (N + k + 1) s - meanEndpoint N s := by ring
    rw [he] at htri
    rw [Nat.add_succ]
    linarith

theorem fourth_endpoint_error {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖riemannZeta s - meanEndpoint N s‖ ≤ fourthEndpointBudget N s := by
  apply limit_error_of_finite_budget (a := fun n => meanEndpoint n s) N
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
    unfold meanEndpoint endpointApprox
    have he : correctedApprox (N + k) s - (1 / 2 : ℝ) • dirichletWeight s (N + k) -
        (1 / 12 : ℝ) • endpointDerivative (N + k) s - riemannZeta s =
        ((correctedApprox (N + k) s - riemannZeta s) -
          (1 / 2 : ℝ) • dirichletWeight s (N + k)) -
          (1 / 12 : ℝ) • endpointDerivative (N + k) s := by abel
    rw [he]
    have ht := norm_sub_le (correctedApprox (N + k) s - riemannZeta s)
      ((1 / 2 : ℝ) • dirichletWeight s (N + k))
    have hu := norm_sub_le
      ((correctedApprox (N + k) s - riemannZeta s) -
        (1 / 2 : ℝ) • dirichletWeight s (N + k))
      ((1 / 12 : ℝ) • endpointDerivative (N + k) s)
    rw [norm_smul, show ‖(1 / 2 : ℝ)‖ = 1 / 2 by norm_num [Real.norm_eq_abs],
      dirichlet_weight_norm (by omega : 0 < N + k)] at ht
    have h12 : ‖(1 / 12 : ℝ)‖ = 1 / 12 := by norm_num [Real.norm_eq_abs]
    rw [norm_smul, h12] at hu
    have hd : ‖endpointDerivative (N + k) s‖ =
        ‖s‖ * ((N + k : ℕ) : ℝ) ^ (-s.re - 1) := by
      unfold endpointDerivative
      exact zeta_power_derivative_norm (by exact_mod_cast (by omega : 0 < N + k))
    rw [hd] at hu
    linarith only [ht, hu, hLA, hpa, hqa, hε]
  · intro k
    have h := fourth_endpoint_finite_budget hN hs h1 k
    have hn : 0 ≤ fourthEndpointBudget (N + k) s := by
      unfold fourthEndpointBudget
      positivity
    linarith

theorem fourth_endpoint_certificate {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1)
    (hc : fourthEndpointBudget N s < ‖meanEndpoint N s‖) :
    riemannZeta s ≠ 0 := by
  intro hz
  have h := fourth_endpoint_error hN hs h1
  rw [hz, zero_sub, norm_neg] at h
  exact (not_lt_of_ge h) hc

theorem hybrid_endpoint_error {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖riemannZeta s - meanEndpoint N s‖ ≤
      min (meanEndpointBudget N s) (fourthEndpointBudget N s) := by
  exact le_min (mean_endpoint_error hN hs h1) (fourth_endpoint_error hN hs h1)

theorem hybrid_endpoint_certificate {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1)
    (hc : min (meanEndpointBudget N s) (fourthEndpointBudget N s) < ‖meanEndpoint N s‖) :
    riemannZeta s ≠ 0 := by
  intro hz
  have h := hybrid_endpoint_error hN hs h1
  rw [hz, zero_sub, norm_neg] at h
  exact (not_lt_of_ge h) hc

#print axioms fourth_trapezoid_cell_bound
#print axioms zeta_power_fourth_derivative
#print axioms zeta_power_fourth_derivative_norm
#print axioms zeta_fourth_trapezoid_cell_error
#print axioms fourth_endpoint_step_bound
#print axioms fourth_endpoint_finite_budget
#print axioms fourth_endpoint_error
#print axioms fourth_endpoint_certificate
#print axioms hybrid_endpoint_error
#print axioms hybrid_endpoint_certificate

end IRHR
