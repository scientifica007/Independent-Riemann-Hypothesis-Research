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

end IRHR
