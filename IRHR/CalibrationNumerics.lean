import IRHR.CalibrationDisk

set_option warningAsError true

open scoped BigOperators

namespace IRHR

/-- Uniform coefficient enclosures control the exact truncated convolution. -/
theorem disk_correction_uniform_bound (k : ℕ)
    (p : FormalMultilinearSeries ℂ ℂ ℂ) (a b : ℕ → ℂ)
    (δ ε M : ℝ) (hδ : 0 ≤ δ) (hM : 0 ≤ M)
    (hc : ∀ i < k, ‖p.coeff i - a i‖ ≤ δ)
    (hb : ∀ i < k, ‖b i‖ ≤ M)
    (hr : ∀ j < k,
      ‖(if j < 1 then 1 else 0) -
        ∑ i ∈ Finset.range (j + 1), a i * b (j - i)‖ ≤ ε)
    (j : ℕ) (hj : j < k) :
    ‖diskTaylorCorrection k p b j‖ ≤ ε + (k : ℝ) * δ * M := by
  have hs : (∑ i ∈ Finset.range (j + 1),
      p.coeff i * (if j - i < k then b (j - i) else 0)) =
      ∑ i ∈ Finset.range (j + 1), p.coeff i * b (j - i) := by
    apply Finset.sum_congr rfl
    intro i _
    rw [if_pos (by omega : j - i < k)]
  have he : diskTaylorCorrection k p b j =
      ((if j < 1 then 1 else 0) -
        ∑ i ∈ Finset.range (j + 1), a i * b (j - i)) +
      ∑ i ∈ Finset.range (j + 1), (a i - p.coeff i) * b (j - i) := by
    unfold diskTaylorCorrection
    rw [hs]
    simp_rw [sub_mul]
    rw [Finset.sum_sub_distrib]
    ring
  have hsum : ‖∑ i ∈ Finset.range (j + 1), (a i - p.coeff i) * b (j - i)‖ ≤
      (k : ℝ) * δ * M := by
    calc
      _ ≤ ∑ i ∈ Finset.range (j + 1), ‖(a i - p.coeff i) * b (j - i)‖ :=
        norm_sum_le _ _
      _ ≤ ∑ _i ∈ Finset.range (j + 1), δ * M := by
        apply Finset.sum_le_sum
        intro i hi
        have hi' := Finset.mem_range.mp hi
        rw [norm_mul, norm_sub_rev]
        exact mul_le_mul (hc i (by omega)) (hb (j - i) (by omega))
          (norm_nonneg _) hδ
      _ = ((j + 1 : ℕ) : ℝ) * (δ * M) := by
        simp [nsmul_eq_mul]
      _ ≤ (k : ℝ) * δ * M := by
        have hj' : ((j + 1 : ℕ) : ℝ) ≤ (k : ℝ) := by
          exact_mod_cast (by omega : j + 1 ≤ k)
        calc
          _ ≤ (k : ℝ) * (δ * M) := mul_le_mul_of_nonneg_right hj' (mul_nonneg hδ hM)
          _ = _ := by ring
  rw [he]
  exact (norm_add_le _ _).trans (add_le_add (hr j hj) hsum)

/-- Unit-radius coefficient budget from pointwise bounds. -/
theorem disk_coeff_budget_uniform (k : ℕ) (b : ℕ → ℂ) (M : ℝ)
    (hb : ∀ i < k, ‖b i‖ ≤ M) :
    diskCoeffBudget k b 1 ≤ (k : ℝ) * M := by
  unfold diskCoeffBudget
  simp only [one_pow, mul_one]
  calc
    _ ≤ ∑ _i ∈ Finset.range k, M := by
      apply Finset.sum_le_sum
      intro i hi
      exact hb i (Finset.mem_range.mp hi)
    _ = _ := by simp [nsmul_eq_mul]

theorem disk_coeff_budget_le_unit (k : ℕ) (b : ℕ → ℂ) (q : ℝ)
    (hq : 0 ≤ q) (hq1 : q ≤ 1) :
    diskCoeffBudget k b q ≤ diskCoeffBudget k b 1 := by
  unfold diskCoeffBudget
  apply Finset.sum_le_sum
  intro j _
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hq hq1 j) (norm_nonneg _)

theorem disk_coeff_budget_nonneg (k : ℕ) (b : ℕ → ℂ) (q : ℝ) (hq : 0 ≤ q) :
    0 ≤ diskCoeffBudget k b q := by
  unfold diskCoeffBudget
  exact Finset.sum_nonneg fun j _ => mul_nonneg (norm_nonneg _) (pow_nonneg hq j)

/-- Unit-radius budget for the exact correction, not its numerical surrogate. -/
theorem disk_correction_unit_budget (k : ℕ)
    (p : FormalMultilinearSeries ℂ ℂ ℂ) (a b : ℕ → ℂ)
    (δ ε M : ℝ) (hδ : 0 ≤ δ) (hM : 0 ≤ M)
    (hc : ∀ i < k, ‖p.coeff i - a i‖ ≤ δ)
    (hb : ∀ i < k, ‖b i‖ ≤ M)
    (hr : ∀ j < k,
      ‖(if j < 1 then 1 else 0) -
        ∑ i ∈ Finset.range (j + 1), a i * b (j - i)‖ ≤ ε) :
    diskCoeffBudget k (diskTaylorCorrection k p b) 1 ≤
      (k : ℝ) * (ε + (k : ℝ) * δ * M) :=
  disk_coeff_budget_uniform k (diskTaylorCorrection k p b) _
    (fun j hj => disk_correction_uniform_bound k p a b δ ε M hδ hM hc hb hr j hj)

/-- A deliberately loose purely rational majorant of the actual EM error. -/
theorem calibration_error_128_14_bound :
    calibrationError 128 14 ≤ 1 / 1000000 := by
  have hp : (128 : ℝ) ^ (-(11 / 2 : ℝ)) ≤ (128 : ℝ) ^ (-(5 : ℝ)) :=
    Real.rpow_le_rpow_of_exponent_le (by norm_num) (by norm_num)
  have hp' : (128 : ℝ) ^ (-(5 : ℝ)) = ((128 : ℝ)^5)⁻¹ := by
    rw [Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 128)]
    exact congrArg (fun x : ℝ => x⁻¹) (Real.rpow_natCast 128 5)
  unfold calibrationError
  rw [abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 14)]
  calc
    _ ≤ (14 + 7 : ℝ)^6 / 151200 * (128 : ℝ) ^ (-(5 : ℝ)) :=
      mul_le_mul_of_nonneg_left hp (by positivity)
    _ ≤ _ := by rw [hp']; norm_num

/-- Concrete rational arithmetic bridge at height 14.  The only remaining
    hypotheses are the true coefficient enclosure and finite rational
    polynomial/residual budgets. No numerical input is asserted here. -/
theorem calibration_height14_certificate (a b : ℕ → ℂ)
    (hc : ∀ i < 221,
      ‖(emThreeSeries 128 (calibrationCenter 14) calibrationRadius).coeff i - a i‖ ≤
        1 / 1000000000)
    (hU : diskCoeffBudget 221 b 1 ≤ 100)
    (hr : ∀ j < 221,
      ‖(if j < 1 then 1 else 0) -
        ∑ i ∈ Finset.range (j + 1), a i * b (j - i)‖ ≤ 1 / 100000000)
    (z : ℂ) (hz : ‖z‖ ≤ 35 / 37) :
    riemannZeta (calibrationPoint 14 z) ≠ 0 := by
  let p := emThreeSeries 128 (calibrationCenter 14) calibrationRadius
  let c := diskTaylorCorrection 221 p b
  have hM : ∀ j < 221, ‖b j‖ ≤ 100 := by
    intro j hj
    apply le_trans _ hU
    unfold diskCoeffBudget
    simp only [one_pow, mul_one]
    exact Finset.single_le_sum (fun i _ => norm_nonneg (b i)) (Finset.mem_range.mpr hj)
  have hL : diskCoeffBudget 221 c 1 ≤ (488631 / 100000000 : ℝ) := by
    exact (disk_correction_unit_budget 221 p a b (1 / 1000000000)
      (1 / 100000000) 100 (by norm_num) (by norm_num) hc hM hr).trans (by norm_num)
  have hq : (0 : ℝ) ≤ 35 / 37 := by norm_num
  have hq1 : (35 / 37 : ℝ) < 1 := by norm_num
  have hUq := (disk_coeff_budget_le_unit 221 b _ hq hq1.le).trans hU
  have hLq := (disk_coeff_budget_le_unit 221 c _ hq hq1.le).trans hL
  have hE := calibration_error_128_14_bound
  have hB : calibrationBoundary 128 14 ≤ 49 := by
    unfold calibrationBoundary
    rw [abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 14)]
    linarith
  have hterm1 : calibrationError 128 14 * diskCoeffBudget 221 b (35 / 37) ≤
      (1 / 1000000 : ℝ) * 100 :=
    mul_le_mul hE hUq (disk_coeff_budget_nonneg 221 b _ hq) (by norm_num)
  have hterm2 : calibrationBoundary 128 14 * diskCoeffBudget 221 b 1 ≤
      (49 : ℝ) * 100 :=
    mul_le_mul hB hU (disk_coeff_budget_nonneg 221 b 1 (by norm_num)) (by norm_num)
  have hinner : 1 + calibrationBoundary 128 14 * diskCoeffBudget 221 b 1 +
      diskCoeffBudget 221 c 1 ≤ 1 + (49 : ℝ) * 100 + 488631 / 100000000 := by
    linarith
  have hB0 : 0 ≤ calibrationBoundary 128 14 := by
    unfold calibrationBoundary calibrationError
    positivity
  have hinner0 : 0 ≤ 1 + calibrationBoundary 128 14 * diskCoeffBudget 221 b 1 +
      diskCoeffBudget 221 c 1 := by
    have hu := disk_coeff_budget_nonneg 221 b 1 (by norm_num)
    have hl := disk_coeff_budget_nonneg 221 c 1 (by norm_num)
    exact add_nonneg (add_nonneg (by norm_num) (mul_nonneg hB0 hu)) hl
  have htail : (35 / 37 : ℝ)^221 *
      (1 + calibrationBoundary 128 14 * diskCoeffBudget 221 b 1 +
        diskCoeffBudget 221 c 1) ≤
      (1 / 100000 : ℝ) * (1 + 49 * 100 + 488631 / 100000000) :=
    mul_le_mul (by norm_num) hinner hinner0 (by norm_num)
  have hsmall : (calibrationError 128 14 * diskCoeffBudget 221 b (35 / 37) +
      diskCoeffBudget 221 c (35 / 37)) +
      (35 / 37 : ℝ)^221 * (1 + calibrationBoundary 128 14 * diskCoeffBudget 221 b 1 +
        diskCoeffBudget 221 c 1) < 1 := by
    linarith only [hterm1, hLq, htail]
  exact calibration_disk_certificate (N := 128) (by norm_num) 221 14
    (by norm_num) b (35 / 37) hq hq1 hsmall z hz

#print axioms disk_correction_uniform_bound
#print axioms disk_coeff_budget_uniform
#print axioms disk_coeff_budget_le_unit
#print axioms disk_coeff_budget_nonneg
#print axioms disk_correction_unit_budget
#print axioms calibration_error_128_14_bound
#print axioms calibration_height14_certificate

end IRHR
