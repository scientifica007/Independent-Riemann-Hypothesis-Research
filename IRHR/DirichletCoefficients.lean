import IRHR.RationalComplex

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

theorem calibration_dirichlet_computable_sharp (n : ℕ) (hn : 1 ≤ n)
    (hn128 : n ≤ 128) :
    ‖emDirichletTerm n (calibrationCenter 14) -
      rcEmbed (calibrationDirichletRat n)‖ ≤ 2 / 10^13 := by
  let t : ℝ := (calibrationLogRat n : ℝ)
  let l : ℝ := Real.log (n : ℝ)
  obtain ⟨ht, hd0, hd⟩ := calibration_log_rat_enclosure n hn hn128
  change 0 ≤ t at ht
  change 0 ≤ l - t at hd0
  change l - t ≤ 8 / 10^15 at hd
  have hl0 : 0 ≤ l := by linarith
  have hl5 : l ≤ 5 := by
    have hn1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    have hn2 : (n : ℝ) ≤ 128 := by exact_mod_cast hn128
    have h := Real.log_le_log (by linarith : 0 < (n : ℝ)) hn2
    have h128 := Real.log_pow (2 : ℝ) 7
    norm_num at h128
    rw [h128] at h
    change l ≤ 5
    linarith [log_two_rational_enclosure.2]
  have ht5 : t ≤ 5 := by linarith
  let z : ℂ := -calibrationCenter 14 * (l : ℂ)
  let v : ℂ := -calibrationCenter 14 * (t : ℂ)
  have hc : (calibrationCenter 14).re = 5 / 4 := by
    simp [calibrationCenter, Complex.mul_re]
  have hz : z.re ≤ 0 := by
    simp only [z, Complex.mul_re, Complex.neg_re, Complex.neg_im,
      Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]
    rw [hc]
    nlinarith
  have hv : v.re ≤ 0 := by
    simp only [v, Complex.mul_re, Complex.neg_re, Complex.neg_im,
      Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]
    rw [hc]
    nlinarith
  have hcenter : ‖calibrationCenter 14‖ ≤ 16 := by
    have h := (calibration_disk_geometry 14 0 (by simp)).2.1
    simp [calibrationPoint] at h
    linarith only [h]
  have hdist : ‖z - v‖ ≤ 16 * (8 / 10^15) := by
    have he : z - v = -calibrationCenter 14 * ((l - t : ℝ) : ℂ) := by
      simp only [z, v, Complex.ofReal_sub]
      ring
    rw [he, norm_mul, norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hd0]
    exact mul_le_mul hcenter hd hd0 (by norm_num)
  have hE := (complex_exp_left_nonexpansive z v hz hv).trans hdist
  have hvnorm : ‖v‖ ≤ 80 := by
    dsimp [v]
    rw [norm_mul, norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ht]
    calc
      _ ≤ (16 : ℝ) * 5 := mul_le_mul hcenter ht5 ht (by norm_num)
      _ = 80 := by norm_num
  have hwEq : rcEmbed (calibrationRatArgument n) = ((1 / 128 : ℝ) : ℂ) * v :=
    calibration_rat_argument_cast n
  have hw : ‖rcEmbed (calibrationRatArgument n)‖ ≤ 1 := by
    rw [hwEq, norm_mul, Complex.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 128)]
    linarith
  have hwr : (rcEmbed (calibrationRatArgument n)).re ≤ 0 := by
    rw [hwEq]
    simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
    linarith
  have hT := rc_rounded_exp_enclosure (calibrationRatArgument n) hw hwr
  have he : (128 : ℂ) * rcEmbed (calibrationRatArgument n) = v := by
    rw [hwEq, ← mul_assoc]
    norm_num [Complex.ofReal_div]
  rw [he] at hT
  change ‖Complex.exp v - rcEmbed (calibrationDirichletRat n)‖ ≤ _ at hT
  have htri := norm_add_le (Complex.exp z - Complex.exp v)
    (Complex.exp v - rcEmbed (calibrationDirichletRat n))
  rw [sub_add_sub_cancel] at htri
  change ‖Complex.exp z - rcEmbed (calibrationDirichletRat n)‖ ≤ _
  linarith only [hE, hT, htri]


/-- The exact coefficient is the coefficient of the existing analytic series. -/
noncomputable def calibrationDirichletCoeff (n j : ℕ) : ℂ :=
  (emDirichletSeries n (calibrationCenter 14) calibrationRadius).coeff j

theorem calibration_dirichlet_coeff_zero (n : ℕ) :
    calibrationDirichletCoeff n 0 = emDirichletTerm n (calibrationCenter 14) := by
  simp [calibrationDirichletCoeff, emDirichletSeries,
    FormalMultilinearSeries.coeff_ofScalars]

theorem calibration_dirichlet_coeff_succ (n j : ℕ) :
    calibrationDirichletCoeff n (j+1) =
      ((-(calibrationRadius * Real.log (n : ℝ)) / ((j : ℝ)+1) : ℝ) : ℂ) *
        calibrationDirichletCoeff n j := by
  simp only [calibrationDirichletCoeff, emDirichletSeries,
    FormalMultilinearSeries.coeff_ofScalars, pow_succ, Nat.factorial_succ,
    Nat.cast_mul, Nat.cast_succ]
  push_cast
  have hj : (j : ℂ) + 1 ≠ 0 := by
    exact_mod_cast (Nat.succ_ne_zero j)
  have hf : (j.factorial : ℂ) ≠ 0 := by
    exact_mod_cast (Nat.factorial_ne_zero j)
  field_simp
  ring

def rcCoefficient (b : RatComplex) (y : ℚ) : ℕ → RatComplex
  | 0 => b
  | j+1 => rcRound (rcScale (-y / ((j : ℚ)+1)) (rcCoefficient b y j))

/-- The denominator is separated explicitly to preserve the factorial contraction. -/
theorem rc_coefficient_step_bound (c : ℂ) (b : RatComplex) (x : ℝ) (y : ℚ)
    (J : ℝ) (hJ : 0 < J) (hy : 0 ≤ (y : ℝ)) (hyx : (y : ℝ) ≤ x)
    (hx : x ≤ 4) (hxy : x - (y : ℝ) ≤ 8 / 10^15) (j : ℕ)
    (hJj : J = (j : ℝ)+1) :
    ‖((-x / J : ℝ) : ℂ) * c -
      rcEmbed (rcRound (rcScale (-y / ((j : ℚ)+1)) b))‖ ≤
      (4 * ‖c - rcEmbed b‖ + (8 / 10^15) * ‖c‖) / J + 2 / 10^18 := by
  let v : RatComplex := rcScale (-y / ((j : ℚ)+1)) b
  have hV : rcEmbed v = ((-(y : ℝ) / J : ℝ) : ℂ) * rcEmbed b := by
    dsimp [v]
    rw [rc_embed_scale, hJj]
    push_cast
    rfl
  have he : ((-x / J : ℝ) : ℂ) * c - rcEmbed v =
      ((-(y : ℝ) / J : ℝ) : ℂ) * (c - rcEmbed b) +
      ((((y : ℝ) - x) / J : ℝ) : ℂ) * c := by
    rw [hV]
    push_cast
    ring
  have h1 : ‖((-(y : ℝ) / J : ℝ) : ℂ) * (c - rcEmbed b)‖ ≤
      4 / J * ‖c - rcEmbed b‖ := by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_div, abs_neg,
      abs_of_nonneg hy, abs_of_pos hJ]
    exact mul_le_mul_of_nonneg_right
      (div_le_div_of_nonneg_right (hyx.trans hx) hJ.le) (norm_nonneg _)
  have h2 : ‖((((y : ℝ) - x) / J : ℝ) : ℂ) * c‖ ≤
      (8 / 10^15) / J * ‖c‖ := by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_div,
      abs_of_nonpos (sub_nonpos.mpr hyx), abs_of_pos hJ, neg_sub]
    exact mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right hxy hJ.le)
      (norm_nonneg _)
  have h3 : ‖((-x / J : ℝ) : ℂ) * c - rcEmbed v‖ ≤
      (4 * ‖c - rcEmbed b‖ + (8 / 10^15) * ‖c‖) / J := by
    rw [he]
    calc
      _ ≤ _ := norm_add_le _ _
      _ ≤ _ := add_le_add h1 h2
      _ = _ := by ring
  have hr := rc_round_error v
  have htri := norm_add_le (((-x / J : ℝ) : ℂ) * c - rcEmbed v)
    (rcEmbed v - rcEmbed (rcRound v))
  rw [sub_add_sub_cancel] at htri
  exact htri.trans (add_le_add h3 hr)

def coeffNormBudget : ℕ → ℝ
  | 0 => 1
  | 1 => 4
  | 2 => 8
  | _ => 16

noncomputable def coeffErrorBudget : ℕ → ℝ
  | 0 => 200 / 10^15
  | 1 => 820 / 10^15
  | 2 => 1700 / 10^15
  | 3 => 2400 / 10^15
  | _ => 2500 / 10^15

theorem coefficient_budget_step (j : ℕ) :
    4 * coeffNormBudget j ≤ ((j : ℝ)+1) * coeffNormBudget (j+1) ∧
    4 * coeffErrorBudget j + (8 / 10^15) * coeffNormBudget j ≤
      ((j : ℝ)+1) * (coeffErrorBudget (j+1) - 2 / 10^18) ∧
    coeffErrorBudget j ≤ 2500 / 10^15 := by
  by_cases h : j < 4
  · interval_cases j <;> norm_num [coeffNormBudget, coeffErrorBudget]
  · have hj : j = (j-4)+4 := by omega
    have hJ : (5 : ℝ) ≤ (j : ℝ)+1 := by
      have hj4 : 4 ≤ j := by omega
      exact_mod_cast (show 5 ≤ j+1 by omega)
    have hn : coeffNormBudget j = 16 := by
      rw [hj]
      rfl
    have hn' : coeffNormBudget (j+1) = 16 := by
      rw [hj]
      rfl
    have he : coeffErrorBudget j = 2500 / 10^15 := by
      rw [hj]
      rfl
    have he' : coeffErrorBudget (j+1) = 2500 / 10^15 := by
      rw [hj]
      rfl
    rw [hn, hn', he, he']
    constructor
    · linarith only [hJ]
    · constructor
      · linarith only [hJ]
      · exact le_rfl

theorem rc_coefficient_recurrence_bound (c : ℕ → ℂ) (b : RatComplex) (x : ℝ) (y : ℚ)
    (hy : 0 ≤ (y : ℝ)) (hyx : (y : ℝ) ≤ x) (hx : x ≤ 4)
    (hxy : x - (y : ℝ) ≤ 8 / 10^15)
    (hc : ∀ j, c (j+1) = ((-x / ((j : ℝ)+1) : ℝ) : ℂ) * c j)
    (hc0 : ‖c 0‖ ≤ 1) (hb0 : ‖c 0 - rcEmbed b‖ ≤ 2 / 10^13)
    (j : ℕ) :
    ‖c j‖ ≤ coeffNormBudget j ∧
      ‖c j - rcEmbed (rcCoefficient b y j)‖ ≤ coeffErrorBudget j := by
  induction j with
  | zero =>
    constructor
    · exact hc0
    · exact hb0.trans (by norm_num [coeffErrorBudget])
  | succ j ih =>
    have hJ : 0 < (j : ℝ)+1 := by positivity
    have hx0 : 0 ≤ x := hy.trans hyx
    obtain ⟨hN, hE, _⟩ := coefficient_budget_step j
    constructor
    · rw [hc, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_div, abs_neg,
        abs_of_nonneg hx0, abs_of_pos hJ]
      calc
        _ ≤ 4 / ((j : ℝ)+1) * coeffNormBudget j :=
          mul_le_mul (div_le_div_of_nonneg_right hx hJ.le) ih.1
            (norm_nonneg _) (by positivity)
        _ = (4 * coeffNormBudget j) / ((j : ℝ)+1) := by ring
        _ ≤ _ := (div_le_iff₀ hJ).2 (by
          simpa only [mul_comm] using hN)
    · rw [hc]
      change ‖((-x / ((j : ℝ)+1) : ℝ) : ℂ) * c j -
        rcEmbed (rcRound (rcScale (-y / ((j : ℚ)+1)) (rcCoefficient b y j)))‖ ≤ _
      have hs := rc_coefficient_step_bound (c j) (rcCoefficient b y j) x y
        ((j : ℝ)+1) hJ hy hyx hx hxy j rfl
      calc
        _ ≤ _ := hs
        _ ≤ (4 * coeffErrorBudget j + (8 / 10^15) * coeffNormBudget j) /
            ((j : ℝ)+1) + 2 / 10^18 := by
          apply add_le_add_right
          apply div_le_div_of_nonneg_right _ hJ.le
          exact add_le_add (mul_le_mul_of_nonneg_left ih.2 (by norm_num))
            (mul_le_mul_of_nonneg_left ih.1 (by norm_num))
        _ ≤ _ := by
          have h := (div_le_iff₀ hJ).2
            (show 4 * coeffErrorBudget j + (8 / 10^15) * coeffNormBudget j ≤
              (coeffErrorBudget (j+1) - 2 / 10^18) * ((j : ℝ)+1) by
              simpa only [mul_comm] using hE)
          linarith only [h]

def calibrationDirichletCoeffRat (n j : ℕ) : RatComplex :=
  rcCoefficient (calibrationDirichletRat n) ((37 / 50 : ℚ) * calibrationLogRat n) j

theorem calibration_dirichlet_coeff_enclosure (n j : ℕ) (hn : 1 ≤ n)
    (hn128 : n ≤ 128) :
    ‖calibrationDirichletCoeff n j - rcEmbed (calibrationDirichletCoeffRat n j)‖ ≤
      2500 / 10^15 := by
  let l : ℝ := Real.log (n : ℝ)
  let t : ℝ := (calibrationLogRat n : ℝ)
  obtain ⟨ht, hd0, hd⟩ := calibration_log_rat_enclosure n hn hn128
  change 0 ≤ t at ht
  change 0 ≤ l - t at hd0
  change l - t ≤ 8 / 10^15 at hd
  have hl0 : 0 ≤ l := by linarith
  have hl5 : l ≤ 5 := by
    have hn1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    have hn2 : (n : ℝ) ≤ 128 := by exact_mod_cast hn128
    have h := Real.log_le_log (by linarith : 0 < (n : ℝ)) hn2
    have h128 := Real.log_pow (2 : ℝ) 7
    norm_num at h128
    rw [h128] at h
    change l ≤ 5
    linarith [log_two_rational_enclosure.2]
  let x : ℝ := calibrationRadius * l
  let y : ℚ := (37 / 50 : ℚ) * calibrationLogRat n
  have hY : (y : ℝ) = (37 / 50 : ℝ) * t := by
    simp [y, t]
  have hX : x = (37 / 50 : ℝ) * l := rfl
  have hy : 0 ≤ (y : ℝ) := by rw [hY]; positivity
  have hyx : (y : ℝ) ≤ x := by rw [hY, hX]; linarith
  have hx : x ≤ 4 := by rw [hX]; linarith
  have hxy : x - (y : ℝ) ≤ 8 / 10^15 := by
    rw [hY, hX]
    linarith
  have hc0 : ‖calibrationDirichletCoeff n 0‖ ≤ 1 := by
    rw [calibration_dirichlet_coeff_zero]
    unfold emDirichletTerm
    rw [Complex.norm_exp]
    apply Real.exp_le_one_iff.mpr
    simp only [Complex.mul_re, Complex.neg_re, Complex.neg_im,
      Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]
    have hc : (calibrationCenter 14).re = 5 / 4 := by
      simp [calibrationCenter, Complex.mul_re]
    rw [hc]
    change -(5 / 4 : ℝ) * l ≤ 0
    linarith
  have hb0 : ‖calibrationDirichletCoeff n 0 - rcEmbed (calibrationDirichletRat n)‖ ≤
      2 / 10^13 := by
    rw [calibration_dirichlet_coeff_zero]
    exact calibration_dirichlet_computable_sharp n hn hn128
  have h := rc_coefficient_recurrence_bound (calibrationDirichletCoeff n)
    (calibrationDirichletRat n) x y hy hyx hx hxy
    (calibration_dirichlet_coeff_succ n) hc0 hb0 j
  exact h.2.trans (coefficient_budget_step j).2.2

def rcDirichletSum (j : ℕ) : ℕ → RatComplex
  | 0 => (0, 0)
  | m+1 => rcAdd (rcDirichletSum j m) (calibrationDirichletCoeffRat (m+1) j)

theorem rc_dirichlet_sum_cast (j m : ℕ) :
    rcEmbed (rcDirichletSum j m) =
      ∑ i ∈ range m, rcEmbed (calibrationDirichletCoeffRat (i+1) j) := by
  induction m with
  | zero => apply Complex.ext <;> norm_num [rcDirichletSum, rcEmbed]
  | succ m ih =>
    rw [rcDirichletSum, rc_embed_add, ih, Finset.sum_range_succ]

theorem calibration_dirichlet_sum_enclosure (j : ℕ) :
    ‖(∑ i ∈ range 127, calibrationDirichletCoeff (i+1) j) -
      rcEmbed (rcDirichletSum j 127)‖ ≤ 317500 / 10^15 := by
  rw [rc_dirichlet_sum_cast, ← Finset.sum_sub_distrib]
  calc
    _ ≤ ∑ i ∈ range 127,
        ‖calibrationDirichletCoeff (i+1) j -
          rcEmbed (calibrationDirichletCoeffRat (i+1) j)‖ := norm_sum_le _ _
    _ ≤ ∑ _i ∈ range 127, (2500 / 10^15 : ℝ) := by
      apply Finset.sum_le_sum
      intro i hi
      have h := Finset.mem_range.mp hi
      exact calibration_dirichlet_coeff_enclosure (i+1) j (by omega) (by omega)
    _ = _ := by norm_num [Finset.sum_const, nsmul_eq_mul]

#print axioms calibration_dirichlet_computable_sharp
#print axioms calibration_dirichlet_coeff_zero
#print axioms calibration_dirichlet_coeff_succ
#print axioms rc_coefficient_step_bound
#print axioms coefficient_budget_step
#print axioms rc_coefficient_recurrence_bound
#print axioms calibration_dirichlet_coeff_enclosure
#print axioms rc_dirichlet_sum_cast
#print axioms calibration_dirichlet_sum_enclosure

end IRHR
