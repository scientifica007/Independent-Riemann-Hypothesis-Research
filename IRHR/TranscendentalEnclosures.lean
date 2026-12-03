import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Data.Complex.Exponential
import Mathlib.Tactic

open scoped BigOperators
open Finset

namespace IRHR

/-- A nonnegative logarithmic tail bounded by a geometric series. -/
theorem log_odd_series_enclosure (x : ℝ) (m : ℕ) (hx : 0 ≤ x) (hx1 : x < 1) :
    0 ≤ Real.log ((1 + x) / (1 - x)) -
      2 * ∑ j ∈ range m, x ^ (2 * j + 1) / (2 * (j : ℝ) + 1) ∧
    Real.log ((1 + x) / (1 - x)) -
      2 * ∑ j ∈ range m, x ^ (2 * j + 1) / (2 * (j : ℝ) + 1) ≤
      2 * x ^ (2 * m + 1) / ((2 * (m : ℝ) + 1) * (1 - x ^ 2)) := by
  let f : ℕ → ℝ := fun j => 2 * (1 / (2 * (j : ℝ) + 1)) * x ^ (2 * j + 1)
  let L : ℝ := Real.log (1 + x) - Real.log (1 - x)
  let C : ℝ := 2 * (1 / (2 * (m : ℝ) + 1)) * x ^ (2 * m + 1)
  have hs : HasSum f L :=
    Real.hasSum_log_sub_log_of_abs_lt_one (by rwa [abs_of_nonneg hx])
  have ht : HasSum (fun j : ℕ => f (j + m)) (L - ∑ j ∈ range m, f j) :=
    (hasSum_nat_add_iff' m).2 hs
  have hxx : x ^ 2 < 1 := by
    nlinarith [mul_nonneg hx (sub_nonneg.mpr hx1.le)]
  have hg : HasSum (fun j : ℕ => C * (x ^ 2) ^ j) (C * (1 - x ^ 2)⁻¹) :=
    (hasSum_geometric_of_lt_one (sq_nonneg x) hxx).mul_left C
  have hl : 0 ≤ L - ∑ j ∈ range m, f j := by
    exact hasSum_le (fun j => show (0 : ℝ) ≤ f (j + m) from by
      dsimp [f]
      positivity) hasSum_zero ht
  have hu : L - ∑ j ∈ range m, f j ≤ C * (1 - x ^ 2)⁻¹ := by
    apply hasSum_le _ ht hg
    intro j
    calc
      f (j + m) ≤ 2 * (1 / (2 * (m : ℝ) + 1)) * x ^ (2 * (j + m) + 1) := by
        dsimp [f]
        apply mul_le_mul_of_nonneg_right _ (pow_nonneg hx _)
        apply mul_le_mul_of_nonneg_left _ (by norm_num)
        apply one_div_le_one_div_of_le (by positivity)
        push_cast
        have hj : (0 : ℝ) ≤ (j : ℝ) := Nat.cast_nonneg j
        linarith
      _ = C * (x ^ 2) ^ j := by
        dsimp [C]
        rw [show 2 * (j + m) + 1 = (2 * m + 1) + 2 * j by omega,
          pow_add, pow_mul x 2 j]
        ring
  have hsum : (∑ j ∈ range m, f j) =
      2 * ∑ j ∈ range m, x ^ (2 * j + 1) / (2 * (j : ℝ) + 1) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    dsimp [f]
    ring
  have hC : C * (1 - x ^ 2)⁻¹ =
      2 * x ^ (2 * m + 1) / ((2 * (m : ℝ) + 1) * (1 - x ^ 2)) := by
    dsimp [C]
    field_simp [show (2 * (m : ℝ) + 1) ≠ 0 by positivity,
      show 1 - x ^ 2 ≠ 0 by linarith] <;> ring
  rw [← hsum, Real.log_div (by positivity : 1 + x ≠ 0)
    (by linarith : 1 - x ≠ 0)]
  exact ⟨hl, hu.trans_eq hC⟩

/-- Reuse the sharper pinned Mathlib exponential tail estimate. -/
theorem complex_exp_unit_enclosure (z : ℂ) (m : ℕ) (hz : ‖z‖ ≤ 1) (hm : 1 ≤ m) :
    ‖Complex.exp z - ∑ j ∈ range m, z ^ j / (j.factorial : ℂ)‖ ≤
      2 / (m.factorial : ℝ) := by
  have hms : (2 : ℝ) ≤ (m.succ : ℝ) := by
    exact_mod_cast (show 2 ≤ m.succ by omega)
  have hd : ‖z‖ / (m.succ : ℝ) ≤ 1 / 2 := by
    apply (div_le_iff₀ (by positivity)).2
    linarith
  have hp : ‖z‖ ^ m ≤ 1 := pow_le_one₀ (norm_nonneg _) hz
  calc
    ‖Complex.exp z - ∑ j ∈ range m, z ^ j / (j.factorial : ℂ)‖ ≤
        ‖z‖ ^ m / (m.factorial : ℝ) * 2 := Complex.exp_bound' hd
    _ ≤ 1 / (m.factorial : ℝ) * 2 :=
      mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right hp (by positivity)) (by norm_num)
    _ = 2 / (m.factorial : ℝ) := by ring

/-- Concrete rational enclosure, using the actual real logarithm. -/
theorem log_two_rational_enclosure :
    (693147180559 : ℝ) / 1000000000000 ≤ Real.log 2 ∧
      Real.log 2 ≤ (693147180560 : ℝ) / 1000000000000 := by
  have h := log_odd_series_enclosure (1 / 3) 16 (by norm_num) (by norm_num)
  have heq : (1 + (1 / 3 : ℝ)) / (1 - 1 / 3) = 2 := by norm_num
  rw [heq] at h
  norm_num [Finset.sum_range_succ] at h
  constructor <;> linarith only [h.1, h.2]

#print axioms log_odd_series_enclosure
#print axioms complex_exp_unit_enclosure
#print axioms log_two_rational_enclosure

end IRHR
