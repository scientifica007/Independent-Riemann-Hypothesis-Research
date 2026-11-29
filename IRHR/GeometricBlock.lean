import IRHR.HeightNormalization

set_option warningAsError true

open scoped BigOperators

namespace IRHR

noncomputable def geometricBlock (a w : ℂ) (k : ℕ) : ℂ :=
  ∑ j ∈ Finset.range k, a * w ^ j

theorem geometric_sum_identity (w : ℂ) (k : ℕ) :
    (1 - w) * (∑ j ∈ Finset.range k, w ^ j) = 1 - w ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, mul_add, ih, pow_succ]
    ring

theorem geometric_block_closed_form (a : ℂ) {w : ℂ} (hw : w ≠ 1) (k : ℕ) :
    geometricBlock a w k = a * (1 - w ^ k) / (1 - w) := by
  unfold geometricBlock
  rw [← Finset.mul_sum]
  apply (eq_div_iff (sub_ne_zero.mpr hw.symm)).2
  calc
    (a * ∑ j ∈ Finset.range k, w ^ j) * (1 - w) =
        a * ((1 - w) * ∑ j ∈ Finset.range k, w ^ j) := by ring
    _ = a * (1 - w ^ k) := by rw [geometric_sum_identity]

theorem geometric_block_error (z : ℕ → ℂ) (a w : ℂ) (k : ℕ) (e : ℕ → ℝ)
    (he : ∀ j : ℕ, j < k → ‖z j - a * w ^ j‖ ≤ e j) :
    ‖(∑ j ∈ Finset.range k, z j) - geometricBlock a w k‖ ≤
      ∑ j ∈ Finset.range k, e j := by
  unfold geometricBlock
  rw [← Finset.sum_sub_distrib]
  exact (norm_sum_le _ _).trans
    (Finset.sum_le_sum (fun j hj => he j (Finset.mem_range.mp hj)))

theorem block_square_sum (k : ℕ) :
    (∑ j ∈ Finset.range k, (j : ℝ) ^ 2) =
      (k : ℝ) * ((k : ℝ) - 1) * (2 * (k : ℝ) - 1) / 6 := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    rw [Finset.sum_range_succ, ih]
    push_cast
    ring

theorem geometric_block_quadratic_error (z : ℕ → ℂ) (a w : ℂ) (k : ℕ) (c : ℝ)
    (he : ∀ j : ℕ, j < k → ‖z j - a * w ^ j‖ ≤ c * (j : ℝ) ^ 2) :
    ‖(∑ j ∈ Finset.range k, z j) - geometricBlock a w k‖ ≤
      c * ((k : ℝ) * ((k : ℝ) - 1) * (2 * (k : ℝ) - 1) / 6) := by
  have h := geometric_block_error z a w k (fun j => c * (j : ℝ) ^ 2) he
  rw [← Finset.mul_sum, block_square_sum] at h
  exact h

theorem geometric_block_norm_upper {b g : ℂ} {e : ℝ}
    (h : ‖b - g‖ ≤ e) : ‖b‖ ≤ ‖g‖ + e := by
  have ht := norm_add_le (b - g) g
  rw [sub_add_cancel] at ht
  linarith

theorem block_recenter_error {z a b g : ℂ} {h e : ℝ}
    (hz : ‖z - (a + b)‖ ≤ h) (hb : ‖b - g‖ ≤ e) :
    ‖z - (a + g)‖ ≤ h + e := by
  have ht := norm_add_le (z - (a + b)) (b - g)
  rw [show z - (a + b) + (b - g) = z - (a + g) by ring] at ht
  linarith

theorem hybrid_geometric_block_certificate {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (h1 : s ≠ 1)
    (z : ℕ → ℂ) (a w anchor : ℂ) (k : ℕ) (c : ℝ)
    (hcenter : meanEndpoint N s = anchor + ∑ j ∈ Finset.range k, z j)
    (hpoint : ∀ j : ℕ, j < k → ‖z j - a * w ^ j‖ ≤ c * (j : ℝ) ^ 2)
    (hc : min (meanEndpointBudget N s) (fourthEndpointBudget N s) +
        c * ((k : ℝ) * ((k : ℝ) - 1) * (2 * (k : ℝ) - 1) / 6) <
      ‖anchor + geometricBlock a w k‖) :
    riemannZeta s ≠ 0 := by
  have hz := hybrid_endpoint_error hN hs h1
  rw [hcenter] at hz
  have hb := geometric_block_quadratic_error z a w k c hpoint
  have h := block_recenter_error hz hb
  intro hzero
  rw [hzero, zero_sub, norm_neg] at h
  exact (not_lt_of_ge h) hc

#print axioms geometric_sum_identity
#print axioms geometric_block_closed_form
#print axioms geometric_block_error
#print axioms block_square_sum
#print axioms geometric_block_quadratic_error
#print axioms geometric_block_norm_upper
#print axioms block_recenter_error
#print axioms hybrid_geometric_block_certificate

end IRHR
