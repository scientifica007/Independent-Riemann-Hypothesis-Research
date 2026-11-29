import IRHR.MidpointKernel

set_option warningAsError true

open scoped Interval Topology
open Filter Set

namespace IRHR

theorem zeta_power_second_derivative {s : ℂ} (hs : 0 < s.re) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun y : ℝ => (-s) * (y : ℂ) ^ (-s - 1))
      (s * (s + 1) * (x : ℂ) ^ (-s - 2)) x := by
  have hr : -s - 1 ≠ 0 := by
    intro he
    have hre := congrArg Complex.re he
    simp [Complex.sub_re] at hre
    linarith
  have h := (hasDerivAt_ofReal_cpow_const hx.ne' hr).const_mul (-s)
  rw [show -s - 1 - 1 = -s - 2 by ring] at h
  convert h using 1
  ring

theorem zeta_power_second_derivative_norm {s : ℂ} {x : ℝ} (hx : 0 < x) :
    ‖s * (s + 1) * (x : ℂ) ^ (-s - 2)‖ =
      ‖s‖ * ‖s + 1‖ * x ^ (-s.re - 2) := by
  rw [norm_mul, norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos hx]
  simp [Complex.sub_re]

noncomputable def oddSieveBudget (N : ℕ) (s : ℂ) : ℝ :=
  ‖s‖ * ‖s + 1‖ / (4 * (s.re + 1)) * (2 * (N : ℝ)) ^ (-s.re - 1)

theorem zeta_midpoint_cell_error {s : ℂ} (hs : 0 < s.re) {a : ℝ} (ha : 0 < a) :
    ‖((a + 1 : ℝ) : ℂ) ^ (-s) -
      (1 / 2 : ℝ) • (∫ x in a..(a + 2), (x : ℂ) ^ (-s))‖ ≤
      ‖s‖ * ‖s + 1‖ / (4 * (s.re + 1)) *
        (a ^ (-s.re - 1) - (a + 2) ^ (-s.re - 1)) := by
  have hab : a ≤ a + 2 := by linarith
  have hh : ContinuousOn (fun x : ℝ => s * (s + 1) * (x : ℂ) ^ (-s - 2))
      (Icc a (a + 2)) := by
    apply continuousOn_const.mul
    intro x hx
    exact (Complex.continuousAt_ofReal_cpow_const x (-s - 2)
      (Or.inr (ha.trans_le hx.1).ne')).continuousWithinAt
  have h := midpoint_cell_bound
    (fun x hx => zeta_power_derivative hs (ha.trans_le hx.1))
    (fun x hx => zeta_power_second_derivative hs (ha.trans_le hx.1)) hh
  have heq : (∫ x in a..(a + 2), ‖s * (s + 1) * (x : ℂ) ^ (-s - 2)‖) =
      ∫ x in a..(a + 2), (‖s‖ * ‖s + 1‖) * x ^ (-s.re - 2) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [uIcc_of_le hab] at hx
    exact zeta_power_second_derivative_norm (ha.trans_le hx.1)
  rw [heq, intervalIntegral.integral_const_mul] at h
  have hzero : (0 : ℝ) ∉ uIcc a (a + 2) := by
    rw [uIcc_of_le hab]
    intro hz
    exact (not_le_of_gt ha) hz.1
  have hr : -s.re - 2 ≠ -1 := by linarith
  have hi := integral_rpow (a := a) (b := a + 2) (r := -s.re - 2)
    (Or.inr ⟨hr, hzero⟩)
  rw [show -s.re - 2 + 1 = -s.re - 1 by ring] at hi
  rw [hi] at h
  have hpos : 0 < s.re + 1 := by linarith
  have halg : (1 / 4 : ℝ) * (‖s‖ * ‖s + 1‖ *
      (((a + 2) ^ (-s.re - 1) - a ^ (-s.re - 1)) / (-s.re - 1))) =
      ‖s‖ * ‖s + 1‖ / (4 * (s.re + 1)) *
        (a ^ (-s.re - 1) - (a + 2) ^ (-s.re - 1)) := by
    have hd : -s.re - 1 ≠ 0 := by linarith
    field_simp [hpos.ne', hd]
    ring
  rw [halg] at h
  exact h

theorem odd_sieve_step_bound {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖sieveApprox 2 (N + 1) s - sieveApprox 2 N s‖ ≤
      oddSieveBudget N s - oddSieveBudget (N + 1) s := by
  have hn : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have h := zeta_midpoint_cell_error hs (a := 2 * (N : ℝ)) (by positivity)
  rw [odd_sieve_midpoint_step hN h1]
  unfold oddSieveBudget
  have he : (2 : ℝ) * ((N + 1 : ℕ) : ℝ) = 2 * (N : ℝ) + 2 := by
    push_cast
    ring
  rw [he, ← mul_sub]
  exact h

theorem odd_sieve_finite_budget {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) (k : ℕ) :
    ‖sieveApprox 2 (N + k) s - sieveApprox 2 N s‖ ≤
      oddSieveBudget N s - oddSieveBudget (N + k) s := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hstep := odd_sieve_step_bound (by omega : 0 < N + k) hs h1
    have htri := norm_add_le
      (sieveApprox 2 (N + k + 1) s - sieveApprox 2 (N + k) s)
      (sieveApprox 2 (N + k) s - sieveApprox 2 N s)
    have he : sieveApprox 2 (N + k + 1) s - sieveApprox 2 (N + k) s +
        (sieveApprox 2 (N + k) s - sieveApprox 2 N s) =
        sieveApprox 2 (N + k + 1) s - sieveApprox 2 N s := by ring
    rw [he] at htri
    rw [Nat.add_succ]
    linarith

theorem odd_sieve_budget_nonneg (N : ℕ) {s : ℂ} (hs : 0 < s.re) :
    0 ≤ oddSieveBudget N s := by
  unfold oddSieveBudget
  positivity

theorem odd_sieve_second_order_error {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1) :
    ‖(1 - dirichletWeight s 2) * riemannZeta s - sieveApprox 2 N s‖ ≤
      oddSieveBudget N s := by
  apply limit_error_of_finite_budget (a := fun n => sieveApprox 2 n s) N
  · rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨L, hL⟩ := Metric.tendsto_atTop.mp (euler_budget_tendsto_zero hs)
      (ε / 2) (by linarith)
    refine ⟨L, fun k hk => ?_⟩
    have hb := hL (2 * (N + k)) (by omega)
    have hb' : eulerErrorBound (2 * (N + k)) s < ε / 2 := by
      simpa only [Real.dist_eq, sub_zero,
        abs_of_nonneg (euler_budget_nonneg (2 * (N + k)) hs)] using hb
    have h := sieve_approx_error (p := 2) (by decide) (by omega : 0 < N + k) hs h1
    rw [dist_eq_norm, norm_sub_rev]
    linarith
  · intro k
    have h := odd_sieve_finite_budget hN hs h1 k
    have hn := odd_sieve_budget_nonneg (N + k) hs
    linarith

theorem odd_sieve_second_order_certificate {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1)
    (hc : oddSieveBudget N s < ‖sieveApprox 2 N s‖) :
    riemannZeta s ≠ 0 := by
  intro hz
  have h := odd_sieve_second_order_error hN hs h1
  rw [hz, mul_zero, zero_sub, norm_neg] at h
  exact (not_lt_of_ge h) hc

#print axioms zeta_power_second_derivative
#print axioms zeta_power_second_derivative_norm
#print axioms zeta_midpoint_cell_error
#print axioms odd_sieve_step_bound
#print axioms odd_sieve_finite_budget
#print axioms odd_sieve_budget_nonneg
#print axioms odd_sieve_second_order_error
#print axioms odd_sieve_second_order_certificate

end IRHR
