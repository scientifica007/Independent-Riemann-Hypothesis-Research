import IRHR.FiniteConvolution

set_option warningAsError true

open scoped BigOperators

namespace IRHR

theorem weighted_variance_center_shift {ι : Type*} (S : Finset ι)
    (w v : ι → ℝ) (c : ℝ) (hw : (∑ i ∈ S, w i) = 1) :
    (∑ i ∈ S, w i * (v i - c)^2) =
      (∑ i ∈ S, w i * (v i)^2) - (∑ i ∈ S, w i * v i)^2 +
        ((∑ i ∈ S, w i * v i) - c)^2 := by
  calc
    (∑ i ∈ S, w i * (v i - c)^2) =
        ∑ i ∈ S, (w i * (v i)^2 - (2*c) * (w i * v i) + c^2 * w i) := by
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ = _ := by
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
        ← Finset.mul_sum, hw]
      ring

theorem weighted_variance_le_center {ι : Type*} (S : Finset ι)
    (w v : ι → ℝ) (c : ℝ) (hw : (∑ i ∈ S, w i) = 1) :
    (∑ i ∈ S, w i * (v i)^2) - (∑ i ∈ S, w i * v i)^2 ≤
      ∑ i ∈ S, w i * (v i - c)^2 := by
  have h := weighted_variance_center_shift S w v c hw
  linarith only [h, sq_nonneg ((∑ i ∈ S, w i * v i) - c)]

#print axioms weighted_variance_center_shift
#print axioms weighted_variance_le_center

theorem real_two_channel_cancellation (a b c d r t : ℝ)
    (hd : a * d - b * c ≠ 0) :
    r + a * ((b * t - d * r) / (a * d - b * c)) +
        b * ((c * r - a * t) / (a * d - b * c)) = 0 ∧
      t + c * ((b * t - d * r) / (a * d - b * c)) +
        d * ((c * r - a * t) / (a * d - b * c)) = 0 := by
  constructor
  · field_simp [hd]
    ring
  · field_simp [hd]
    ring

#print axioms real_two_channel_cancellation

theorem theta_tail_log_slope_lt_neg (t : ℝ) (ht : 12 ≤ t) :
    (5 : ℝ) / 2 + 4 * t / (2 * t - 3) - 2 * t < -t := by
  have hd : 0 < 2 * t - 3 := by linarith
  have hf : 4 * t / (2 * t - 3) < 4 := by
    apply (div_lt_iff₀ hd).2
    linarith
  linarith

theorem inverse_square_gap_strict (x y c : ℝ)
    (hx : x ≠ 0) (hy : y ≠ 0) (hc : c ≠ 0) :
    c^2 / (x^2 + y^2)^2 < c^2 / (x^2)^2 := by
  have hx2 : 0 < x^2 := sq_pos_of_ne_zero hx
  have hy2 : 0 < y^2 := sq_pos_of_ne_zero hy
  have hs : (x^2)^2 < (x^2 + y^2)^2 := by
    nlinarith only [mul_pos hx2 hy2, sq_nonneg (y^2)]
  exact div_lt_div_of_pos_left (sq_pos_of_ne_zero hc) (by positivity) hs

#print axioms theta_tail_log_slope_lt_neg
#print axioms inverse_square_gap_strict

theorem symmetric_dyadic_factor_identity (a b : ℂ) (hab : a * b = 2) :
    (1 - a) * (1 - b) = 3 - a - b := by
  calc
    (1 - a) * (1 - b) = 1 - a - b + a * b := by ring
    _ = 3 - a - b := by
      rw [hab]
      ring

theorem two_factor_norm_separation (a b : ℂ)
    (ha : 1 < ‖a‖) (hb : 1 < ‖b‖) :
    (‖a‖ - 1) * (‖b‖ - 1) ≤ ‖(1 - a) * (1 - b)‖ := by
  have h₁ : ‖a‖ - 1 ≤ ‖1 - a‖ := by
    have h := norm_add_le (a - 1) (1 : ℂ)
    rw [sub_add_cancel, norm_one, norm_sub_rev] at h
    linarith
  have h₂ : ‖b‖ - 1 ≤ ‖1 - b‖ := by
    have h := norm_add_le (b - 1) (1 : ℂ)
    rw [sub_add_cancel, norm_one, norm_sub_rev] at h
    linarith
  rw [norm_mul]
  exact mul_le_mul h₁ h₂ (sub_nonneg.mpr hb.le) (le_trans (sub_nonneg.mpr ha.le) h₁)

#print axioms symmetric_dyadic_factor_identity
#print axioms two_factor_norm_separation

theorem pair_phase_norm_sq (a b x y : ℝ) (hunit : x^2 + y^2 = 1) :
    (a - b*x)^2 + (b*y)^2 = (a-b)^2 + 2*a*b*(1-x) := by
  calc
    (a - b*x)^2 + (b*y)^2 =
        (a-b)^2 + 2*a*b*(1-x) + b^2*(x^2+y^2-1) := by ring
    _ = _ := by simp [hunit]

theorem pair_phase_norm_sq_lower (a b x y d : ℝ)
    (hunit : x^2 + y^2 = 1) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hgap : d ≤ 1-x) :
    2*a*b*d ≤ (a - b*x)^2 + (b*y)^2 := by
  rw [pair_phase_norm_sq a b x y hunit]
  have hp : 0 ≤ 2*a*b := mul_nonneg (mul_nonneg (by norm_num) ha) hb
  have h := mul_le_mul_of_nonneg_left hgap hp
  linarith only [h, sq_nonneg (a-b)]

#print axioms pair_phase_norm_sq
#print axioms pair_phase_norm_sq_lower

theorem weighted_phase_projection_lower {ι : Type*} (S : Finset ι)
    (w r : ι → ℝ) (c : ℝ)
    (hw : ∀ i ∈ S, 0 ≤ w i) (hr : ∀ i ∈ S, c ≤ r i) :
    c * (∑ i ∈ S, w i) ≤ ∑ i ∈ S, w i * r i := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  calc
    c * w i = w i * c := mul_comm _ _
    _ ≤ w i * r i := mul_le_mul_of_nonneg_left (hr i hi) (hw i hi)

#print axioms weighted_phase_projection_lower

theorem dyadic_optimal_residual_identity (r z : ℂ) (h : 1 - r*z ≠ 0) :
    1 - r*(r-z)/(1-r*z) = (1-r^2)/(1-r*z) := by
  field_simp [h]
  ring

theorem residual_budget_lower (e g c : ℝ) (hg : 0 < g)
    (hc : c*g ≤ 1) (hb : 1 ≤ e*g) :
    c ≤ e := by
  by_contra hn
  have hlt : e < c := lt_of_not_ge hn
  have hmul := mul_lt_mul_of_pos_right hlt hg
  linarith only [hc, hb, hmul]

#print axioms dyadic_optimal_residual_identity
#print axioms residual_budget_lower

end IRHR
