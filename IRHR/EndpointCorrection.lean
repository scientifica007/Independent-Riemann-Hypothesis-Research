import IRHR.OddSieveError

set_option warningAsError true

open scoped Interval Topology
open Filter Set MeasureTheory

namespace IRHR

theorem trapezoid_kernel_identity {a : ℝ} {f g h : ℝ → ℂ}
    (hf : ∀ x ∈ Icc a (a + 1), HasDerivAt f (g x) x)
    (hg : ∀ x ∈ Icc a (a + 1), HasDerivAt g (h x) x)
    (hh : ContinuousOn h (Icc a (a + 1))) :
    (1 / 2 : ℝ) • (f a + f (a + 1)) - (∫ x in a..(a + 1), f x) =
      (1 / 4 : ℝ) • (∫ x in a..(a + 1), (2 * (x - a) * (a + 1 - x)) • h x) := by
  have hab : a ≤ a + 1 := by linarith
  have hgc : ContinuousOn g (Icc a (a + 1)) :=
    fun x hx => (hg x hx).continuousAt.continuousWithinAt
  have hfirst := weighted_cell_parts hab
    (u := fun x => x - a - 1 / 2) (du := fun _ => 1)
    (fun x _ => ((hasDerivAt_id' x).sub_const a).sub_const (1 / 2))
    hf continuous_const.continuousOn hgc
  have hq : ∀ x ∈ Icc a (a + 1),
      HasDerivAt (fun y : ℝ => 2 * (y - a) * (a + 1 - y))
        (-4 * (x - a - 1 / 2)) x := by
    intro x _
    convert (((hasDerivAt_id' x).sub_const a).const_mul 2).mul
      ((hasDerivAt_id' x).const_sub (a + 1)) using 1
    ring
  have hqc : ContinuousOn (fun x : ℝ => -4 * (x - a - 1 / 2))
      (Icc a (a + 1)) := by fun_prop
  have hsecond := weighted_cell_parts hab hq hg hqc hh
  have hscale : (∫ x in a..(a + 1), (-4 * (x - a - 1 / 2)) • g x) =
      (-4 : ℝ) • (∫ x in a..(a + 1), (x - a - 1 / 2) • g x) := by
    simp_rw [mul_smul, intervalIntegral.integral_smul]
  have h1 : a + 1 - a - 1 / 2 = 1 / 2 := by ring
  have h2 : a - a - 1 / 2 = -(1 / 2) := by ring
  simp only [h1, h2, one_smul, neg_smul, sub_neg_eq_add] at hfirst
  have hq0 : 2 * (a - a) * (a + 1 - a) = 0 := by ring
  have hq1 : 2 * (a + 1 - a) * (a + 1 - (a + 1)) = 0 := by ring
  rw [hscale] at hsecond
  simp only [hq0, hq1, zero_smul, sub_self] at hsecond
  norm_num [Complex.real_smul] at hfirst hsecond ⊢
  linear_combination -hfirst - (1 / 4 : ℂ) * hsecond

theorem trapezoid_cell_bound {a : ℝ} {f g h : ℝ → ℂ}
    (hf : ∀ x ∈ Icc a (a + 1), HasDerivAt f (g x) x)
    (hg : ∀ x ∈ Icc a (a + 1), HasDerivAt g (h x) x)
    (hh : ContinuousOn h (Icc a (a + 1))) :
    ‖(1 / 2 : ℝ) • (f a + f (a + 1)) - (∫ x in a..(a + 1), f x)‖ ≤
      (1 / 8 : ℝ) * ∫ x in a..(a + 1), ‖h x‖ := by
  have hab : a ≤ a + 1 := by linarith
  have hu : ContinuousOn (fun x : ℝ => 2 * (x - a) * (a + 1 - x))
      (Icc a (a + 1)) := by fun_prop
  have hb := bounded_weight_integral hab hu hh (by
    intro x hx
    have h0 : 0 ≤ x - a := sub_nonneg.mpr hx.1
    have h1 : 0 ≤ a + 1 - x := sub_nonneg.mpr hx.2
    constructor
    · positivity
    · nlinarith [sq_nonneg (x - a - 1 / 2)])
  rw [trapezoid_kernel_identity hf hg hh, norm_smul]
  have hc : ‖(1 / 4 : ℝ)‖ = 1 / 4 := by norm_num [Real.norm_eq_abs]
  rw [hc]
  linarith

noncomputable def endpointApprox (N : ℕ) (s : ℂ) : ℂ :=
  correctedApprox N s - (1 / 2 : ℝ) • dirichletWeight s N

noncomputable def endpointBudget (N : ℕ) (s : ℂ) : ℝ :=
  ‖s‖ * ‖s + 1‖ / (8 * (s.re + 1)) * (N : ℝ) ^ (-s.re - 1)

theorem zeta_trapezoid_cell_error {s : ℂ} (hs : 0 < s.re) {a : ℝ} (ha : 0 < a) :
    ‖(1 / 2 : ℝ) • ((a : ℂ) ^ (-s) + ((a + 1 : ℝ) : ℂ) ^ (-s)) -
        (∫ x in a..(a + 1), (x : ℂ) ^ (-s))‖ ≤
      ‖s‖ * ‖s + 1‖ / (8 * (s.re + 1)) *
        (a ^ (-s.re - 1) - (a + 1) ^ (-s.re - 1)) := by
  have hab : a ≤ a + 1 := by linarith
  have hh : ContinuousOn (fun x : ℝ => s * (s + 1) * (x : ℂ) ^ (-s - 2))
      (Icc a (a + 1)) := by
    apply continuousOn_const.mul
    intro x hx
    exact (Complex.continuousAt_ofReal_cpow_const x (-s - 2)
      (Or.inr (ha.trans_le hx.1).ne')).continuousWithinAt
  have h := trapezoid_cell_bound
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
  have halg : (1 / 8 : ℝ) * (‖s‖ * ‖s + 1‖ *
      (((a + 1) ^ (-s.re - 1) - a ^ (-s.re - 1)) / (-s.re - 1))) =
      ‖s‖ * ‖s + 1‖ / (8 * (s.re + 1)) *
        (a ^ (-s.re - 1) - (a + 1) ^ (-s.re - 1)) := by
    have hd : -s.re - 1 ≠ 0 := by linarith
    field_simp [hpos.ne', hd]
    ring
  rw [halg] at h
  exact h

theorem endpoint_step_identity {N : ℕ} (hN : 0 < N) {s : ℂ} (h1 : s ≠ 1) :
    endpointApprox (N + 1) s - endpointApprox N s =
      (1 / 2 : ℝ) • (dirichletWeight s N + dirichletWeight s (N + 1)) -
        (∫ x : ℝ in (N : ℝ)..((N + 1 : ℕ) : ℝ), (x : ℂ) ^ (-s)) := by
  have h := corrected_step_identity hN h1
  unfold endpointApprox
  simp only [Nat.cast_add, Nat.cast_one] at h ⊢
  norm_num [Complex.real_smul]
  linear_combination h

theorem endpoint_step_bound {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖endpointApprox (N + 1) s - endpointApprox N s‖ ≤
      endpointBudget N s - endpointBudget (N + 1) s := by
  have ha : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have h := zeta_trapezoid_cell_error hs ha
  rw [endpoint_step_identity hN h1]
  unfold endpointBudget dirichletWeight
  rw [← mul_sub]
  have hc : ((N + 1 : ℕ) : ℝ) = (N : ℝ) + 1 := by
    simp
  rw [hc]
  simpa only [Complex.ofReal_add, Complex.ofReal_natCast, Complex.ofReal_one,
    Nat.cast_add, Nat.cast_one] using h

theorem endpoint_finite_budget {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) (k : ℕ) :
    ‖endpointApprox (N + k) s - endpointApprox N s‖ ≤
      endpointBudget N s - endpointBudget (N + k) s := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hstep := endpoint_step_bound (by omega : 0 < N + k) hs h1
    have htri := norm_add_le
      (endpointApprox (N + k + 1) s - endpointApprox (N + k) s)
      (endpointApprox (N + k) s - endpointApprox N s)
    have he : endpointApprox (N + k + 1) s - endpointApprox (N + k) s +
        (endpointApprox (N + k) s - endpointApprox N s) =
        endpointApprox (N + k + 1) s - endpointApprox N s := by ring
    rw [he] at htri
    rw [Nat.add_succ]
    linarith

theorem endpoint_budget_nonneg (N : ℕ) {s : ℂ} (hs : 0 < s.re) :
    0 ≤ endpointBudget N s := by
  unfold endpointBudget
  positivity

theorem endpoint_second_order_error {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖riemannZeta s - endpointApprox N s‖ ≤ endpointBudget N s := by
  apply limit_error_of_finite_budget (a := fun n => endpointApprox n s) N
  · have hA := (euler_limit_spec hs h1).1
    rw [euler_limit_eq_zeta hs h1] at hA
    have hp := (_root_.tendsto_rpow_neg_atTop hs).comp
      (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
    have hp' : Tendsto (fun n : ℕ => (n : ℝ) ^ (-s.re)) atTop (𝓝 0) := hp
    rw [Metric.tendsto_atTop] at hA ⊢
    intro ε hε
    obtain ⟨L, hL⟩ := hA (ε / 2) (by linarith)
    obtain ⟨M, hM⟩ := Metric.tendsto_atTop.mp hp' ε hε
    refine ⟨max L M, fun k hk => ?_⟩
    have hLA := hL (N + k) (by omega : L ≤ N + k)
    have hMp := hM (N + k) (by omega : M ≤ N + k)
    have hpa : ((N + k : ℕ) : ℝ) ^ (-s.re) < ε := by
      simpa only [Real.dist_eq, sub_zero, abs_of_nonneg
        (Real.rpow_nonneg (Nat.cast_nonneg (N + k)) _)] using hMp
    rw [dist_eq_norm] at hLA ⊢
    unfold endpointApprox
    have he : correctedApprox (N + k) s - (1 / 2 : ℝ) • dirichletWeight s (N + k) -
        riemannZeta s = (correctedApprox (N + k) s - riemannZeta s) -
          (1 / 2 : ℝ) • dirichletWeight s (N + k) := by abel
    rw [he]
    have ht := norm_sub_le (correctedApprox (N + k) s - riemannZeta s)
      ((1 / 2 : ℝ) • dirichletWeight s (N + k))
    rw [norm_smul, show ‖(1 / 2 : ℝ)‖ = 1 / 2 by norm_num [Real.norm_eq_abs],
      dirichlet_weight_norm (by omega : 0 < N + k)] at ht
    linarith
  · intro k
    have h := endpoint_finite_budget hN hs h1 k
    have hn := endpoint_budget_nonneg (N + k) hs
    linarith

theorem endpoint_second_order_certificate {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1)
    (hc : endpointBudget N s < ‖endpointApprox N s‖) :
    riemannZeta s ≠ 0 := by
  intro hz
  have h := endpoint_second_order_error hN hs h1
  rw [hz, zero_sub, norm_neg] at h
  exact (not_lt_of_ge h) hc

theorem odd_sieve_endpoint_identity (N : ℕ) (s : ℂ) :
    sieveApprox 2 N s = endpointApprox (2 * N) s -
      dirichletWeight s 2 * endpointApprox N s := by
  unfold sieveApprox endpointApprox
  rw [dirichlet_weight_mul s 2 N]
  simp only [Complex.real_smul]
  ring

theorem odd_sieve_endpoint_budget_ratio (N : ℕ) (s : ℂ) :
    oddSieveBudget N s = 2 * endpointBudget (2 * N) s := by
  unfold oddSieveBudget endpointBudget
  push_cast
  rw [show (8 : ℝ) * (s.re + 1) = (4 * (s.re + 1)) * 2 by ring]
  rw [← div_div_eq_div_mul (‖s‖ * ‖s + 1‖) (4 * (s.re + 1)) 2]
  ring

#print axioms trapezoid_kernel_identity
#print axioms trapezoid_cell_bound
#print axioms zeta_trapezoid_cell_error
#print axioms endpoint_step_identity
#print axioms endpoint_step_bound
#print axioms endpoint_finite_budget
#print axioms endpoint_budget_nonneg
#print axioms endpoint_second_order_error
#print axioms endpoint_second_order_certificate
#print axioms odd_sieve_endpoint_identity
#print axioms odd_sieve_endpoint_budget_ratio

end IRHR
