import IRHR.EulerApproximation

set_option warningAsError true

open scoped BigOperators Interval Topology
open Set MeasureTheory

namespace IRHR

/-- A unit-cell endpoint quadrature bound, with no assumption on zeta. -/
theorem unit_cell_quadrature_bound {a b : ℝ} {f g : ℝ → ℂ}
    (hab : a ≤ b) (hlen : b - a = 1)
    (hd : ∀ x ∈ Icc a b, HasDerivAt f (g x) x)
    (hg : ContinuousOn g (Icc a b)) :
    ‖f b - ∫ x in a..b, f x‖ ≤ ∫ x in a..b, ‖g x‖ := by
  have hf : ContinuousOn f (Icc a b) := by
    intro x hx
    exact (hd x hx).continuousAt.continuousWithinAt
  have hint (u v : ℝ) (hu : a ≤ u) (hv : v ≤ b) (huv : u ≤ v) :
      IntervalIntegrable g volume u v :=
    (hg.mono (fun x hx => ⟨hu.trans hx.1, hx.2.trans hv⟩)).intervalIntegrable_of_Icc huv
  have hnormInt (u v : ℝ) (hu : a ≤ u) (hv : v ≤ b) (huv : u ≤ v) :
      IntervalIntegrable (fun x => ‖g x‖) volume u v :=
    (hg.norm.mono (fun x hx => ⟨hu.trans hx.1, hx.2.trans hv⟩)).intervalIntegrable_of_Icc huv
  have hpoint (x : ℝ) (hx : x ∈ Icc a b) :
      ‖f b - f x‖ ≤ ∫ t in a..b, ‖g t‖ := by
    have hFTC : (∫ t in x..b, g t) = f b - f x := by
      apply intervalIntegral.integral_eq_sub_of_hasDerivAt
      · intro y hy
        rw [uIcc_of_le hx.2] at hy
        exact hd y ⟨hx.1.trans hy.1, hy.2⟩
      · exact hint x b hx.1 le_rfl hx.2
    rw [← hFTC]
    have htri : ‖∫ t in x..b, g t‖ ≤ ∫ t in x..b, ‖g t‖ :=
      intervalIntegral.norm_integral_le_integral_norm hx.2
    have hadd := intervalIntegral.integral_add_adjacent_intervals
      (hnormInt a x le_rfl hx.2 hx.1) (hnormInt x b hx.1 le_rfl hx.2)
    have hnon : 0 ≤ ∫ t in a..x, ‖g t‖ :=
      intervalIntegral.integral_nonneg_of_forall hx.1 (fun t => norm_nonneg (g t))
    linarith
  have hsub : (∫ x in a..b, f b - f x) = f b - ∫ x in a..b, f x := by
    rw [intervalIntegral.integral_sub
      (continuous_const.intervalIntegrable a b) (hf.intervalIntegrable_of_Icc hab),
      intervalIntegral.integral_const, hlen, one_smul]
  rw [← hsub]
  have h := intervalIntegral.norm_integral_le_of_norm_le_const
    (a := a) (b := b) (C := ∫ x in a..b, ‖g x‖)
    (f := fun x => f b - f x) (fun x hx => by
      rw [uIoc_of_le hab] at hx
      exact hpoint x (Ioc_subset_Icc_self hx))
  simpa only [hlen, abs_one, mul_one] using h

theorem zeta_power_derivative {s : ℂ} (hs : 0 < s.re) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun y : ℝ => (y : ℂ) ^ (-s))
      ((-s) * (x : ℂ) ^ (-s - 1)) x := by
  have hs0 : s ≠ 0 := by
    intro he
    subst s
    norm_num at hs
  exact hasDerivAt_ofReal_cpow_const hx.ne' (neg_ne_zero.mpr hs0)

theorem zeta_power_derivative_norm {s : ℂ} {x : ℝ} (hx : 0 < x) :
    ‖(-s) * (x : ℂ) ^ (-s - 1)‖ = ‖s‖ * x ^ (-s.re - 1) := by
  rw [norm_mul, norm_neg, Complex.norm_cpow_eq_rpow_re_of_pos hx]
  simp [Complex.sub_re]

theorem zeta_cell_error {s : ℂ} (hs : 0 < s.re) {a b : ℝ}
    (ha : 0 < a) (hab : a ≤ b) (hlen : b - a = 1) :
    ‖(b : ℂ) ^ (-s) - ∫ x : ℝ in a..b, (x : ℂ) ^ (-s)‖ ≤
      ‖s‖ / s.re * (a ^ (-s.re) - b ^ (-s.re)) := by
  have hg : ContinuousOn (fun x : ℝ => (-s) * (x : ℂ) ^ (-s - 1)) (Icc a b) := by
    apply continuousOn_const.mul
    intro x hx
    exact (Complex.continuousAt_ofReal_cpow_const x (-s - 1)
      (Or.inr (ha.trans_le hx.1).ne')).continuousWithinAt
  have h := unit_cell_quadrature_bound hab hlen
    (fun x hx => zeta_power_derivative hs (ha.trans_le hx.1)) hg
  have heq : (∫ x in a..b, ‖(-s) * (x : ℂ) ^ (-s - 1)‖) =
      ∫ x in a..b, ‖s‖ * x ^ (-s.re - 1) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [uIcc_of_le hab] at hx
    exact zeta_power_derivative_norm (ha.trans_le hx.1)
  rw [heq, intervalIntegral.integral_const_mul] at h
  have hzero : (0 : ℝ) ∉ uIcc a b := by
    rw [uIcc_of_le hab]
    intro hz
    exact (not_le_of_gt ha) hz.1
  have hr : -s.re - 1 ≠ -1 := by linarith
  have hi := integral_rpow (a := a) (b := b) (r := -s.re - 1)
    (Or.inr ⟨hr, hzero⟩)
  rw [show -s.re - 1 + 1 = -s.re by ring] at hi
  rw [hi] at h
  have halg : ‖s‖ * ((b ^ (-s.re) - a ^ (-s.re)) / (-s.re)) =
      ‖s‖ / s.re * (a ^ (-s.re) - b ^ (-s.re)) := by
    field_simp [hs.ne']
    <;> ring
  rw [halg] at h
  exact h

#print axioms unit_cell_quadrature_bound
#print axioms zeta_power_derivative
#print axioms zeta_power_derivative_norm
#print axioms zeta_cell_error

end IRHR
