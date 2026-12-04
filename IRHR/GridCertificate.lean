import IRHR.BernoulliCorrection
import IRHR.CalibrationNumerics

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

/-- Integer coordinates; gridVal divides both coordinates by 10^18. -/
abbrev GridComplex := ℤ × ℤ

def gridAdd (a b : GridComplex) : GridComplex :=
  (a.1+b.1, a.2+b.2)

def gridSub (a b : GridComplex) : GridComplex :=
  (a.1-b.1, a.2-b.2)

def gridMul (a b : GridComplex) : GridComplex :=
  (a.1*b.1-a.2*b.2, a.1*b.2+a.2*b.1)

def gridL1 (a : GridComplex) : ℤ := |a.1| + |a.2|

noncomputable def gridRaw (a : GridComplex) : ℂ :=
  ⟨(a.1 : ℝ), (a.2 : ℝ)⟩

noncomputable def gridVal (a : GridComplex) : ℂ :=
  ((1 / (10^18 : ℝ)) : ℂ) * gridRaw a

def gridEncode (a : RatComplex) : GridComplex :=
  (⌊a.1 * (10^18 : ℚ)⌋, ⌊a.2 * (10^18 : ℚ)⌋)

theorem grid_raw_add (a b : GridComplex) :
    gridRaw (gridAdd a b) = gridRaw a + gridRaw b := by
  apply Complex.ext <;> simp [gridRaw, gridAdd, Complex.add_re, Complex.add_im]

theorem grid_raw_sub (a b : GridComplex) :
    gridRaw (gridSub a b) = gridRaw a - gridRaw b := by
  apply Complex.ext <;> simp [gridRaw, gridSub, Complex.sub_re, Complex.sub_im]

theorem grid_raw_mul (a b : GridComplex) :
    gridRaw (gridMul a b) = gridRaw a * gridRaw b := by
  apply Complex.ext <;> simp [gridRaw, gridMul, Complex.mul_re, Complex.mul_im]

def gridConvolution (a b : ℕ → GridComplex) (j : ℕ) : ℕ → GridComplex
  | 0 => (0,0)
  | m+1 => gridAdd (gridConvolution a b j m) (gridMul (a m) (b (j-m)))

theorem grid_raw_convolution (a b : ℕ → GridComplex) (j m : ℕ) :
    gridRaw (gridConvolution a b j m) =
      ∑ i ∈ range m, gridRaw (a i) * gridRaw (b (j-i)) := by
  induction m with
  | zero => apply Complex.ext <;> norm_num [gridConvolution, gridRaw]
  | succ m ih =>
    rw [gridConvolution, grid_raw_add, ih, grid_raw_mul, Finset.sum_range_succ]

/-- Keep the real scalar embedding explicit, avoiding elaborator cast insertion
    through division in subsequent coordinate and norm proofs. -/
private theorem grid_scale_ofReal (n : ℕ) :
    (1 / ((10^n : ℝ) : ℂ)) = Complex.ofReal (1 / (10^n : ℝ)) := by
  rw [Complex.ofReal_div, Complex.ofReal_one]

theorem grid_encode_cast (a : RatComplex) :
    gridVal (gridEncode a) = rcEmbed (rcRound a) := by
  unfold gridVal
  rw [grid_scale_ofReal 18]
  apply Complex.ext
  · rw [Complex.re_ofReal_mul]
    simp [gridRaw, gridEncode, rcEmbed, rcRound, rcRoundScalar,
      div_eq_mul_inv, mul_comm]
  · rw [Complex.im_ofReal_mul]
    simp [gridRaw, gridEncode, rcEmbed, rcRound, rcRoundScalar,
      div_eq_mul_inv, mul_comm]

theorem grid_raw_norm (a : GridComplex) :
    ‖gridRaw a‖ ≤ (gridL1 a : ℝ) := by
  have h := Complex.norm_le_abs_re_add_abs_im (gridRaw a)
  change ‖gridRaw a‖ ≤ |(a.1 : ℝ)| + |(a.2 : ℝ)| at h
  have hc : ((gridL1 a : ℤ) : ℝ) = |(a.1 : ℝ)| + |(a.2 : ℝ)| := by
    unfold gridL1
    exact_mod_cast (show |a.1| + |a.2| = |a.1| + |a.2| from rfl)
  rwa [hc]

theorem grid_val_norm (a : GridComplex) :
    ‖gridVal a‖ ≤ (gridL1 a : ℝ) / 10^18 := by
  rw [gridVal, norm_mul, grid_scale_ofReal 18,
    Complex.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 10^18)]
  calc
    _ ≤ (1 / (10^18 : ℝ)) * (gridL1 a : ℝ) :=
      mul_le_mul_of_nonneg_left (grid_raw_norm a) (by norm_num)
    _ = _ := by ring

theorem grid_val_mul (a b : GridComplex) :
    gridVal a * gridVal b =
      ((1 / (10^36 : ℝ)) : ℂ) * (gridRaw a * gridRaw b) := by
  have h : ((1 / (10^18 : ℝ)) : ℂ) * ((1 / (10^18 : ℝ)) : ℂ) =
      ((1 / (10^36 : ℝ)) : ℂ) := by
    rw [grid_scale_ofReal 18, grid_scale_ofReal 36, ← Complex.ofReal_mul]
    congr 1
    norm_num
  calc
    _ = (((1 / (10^18 : ℝ)) : ℂ) * ((1 / (10^18 : ℝ)) : ℂ)) *
        (gridRaw a * gridRaw b) := by unfold gridVal; ring
    _ = _ := by rw [h]

def gridUnit (j : ℕ) : GridComplex :=
  if j < 1 then (10^36,0) else (0,0)

theorem grid_unit_scaled (j : ℕ) :
    ((1 / (10^36 : ℝ)) : ℂ) * gridRaw (gridUnit j) =
      (if j < 1 then (1 : ℂ) else 0) := by
  by_cases h : j < 1
  · apply Complex.ext <;>
      norm_num [gridUnit, h, gridRaw, Complex.mul_re, Complex.mul_im]
  · apply Complex.ext <;>
      norm_num [gridUnit, h, gridRaw, Complex.mul_re, Complex.mul_im]

/-- All residual coordinates have denominator 10^36, so the numerator
    is computed with integer operations only. -/
def gridResidual (a b : ℕ → GridComplex) (j : ℕ) : GridComplex :=
  gridSub (gridUnit j) (gridConvolution a b j (j+1))

theorem grid_residual_cast (a b : ℕ → GridComplex) (j : ℕ) :
    ((1 / (10^36 : ℝ)) : ℂ) * gridRaw (gridResidual a b j) =
      (if j < 1 then (1 : ℂ) else 0) -
        ∑ i ∈ range (j+1), gridVal (a i) * gridVal (b (j-i)) := by
  rw [gridResidual, grid_raw_sub, grid_raw_convolution, mul_sub, grid_unit_scaled]
  simp only [grid_val_mul, ← Finset.mul_sum]

theorem grid_residual_bound (a b : ℕ → GridComplex) (j : ℕ)
    (h : gridL1 (gridResidual a b j) ≤ (10^28 : ℤ)) :
    ‖(if j < 1 then (1 : ℂ) else 0) -
        ∑ i ∈ range (j+1), gridVal (a i) * gridVal (b (j-i))‖ ≤ 1 / 10^8 := by
  rw [← grid_residual_cast, norm_mul, grid_scale_ofReal 36,
    Complex.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 10^36)]
  have hc : (gridL1 (gridResidual a b j) : ℝ) ≤ 10^28 := by exact_mod_cast h
  calc
    _ ≤ (1 / (10^36 : ℝ)) * (gridL1 (gridResidual a b j) : ℝ) :=
      mul_le_mul_of_nonneg_left (grid_raw_norm _) (by norm_num)
    _ ≤ (1 / (10^36 : ℝ)) * 10^28 := mul_le_mul_of_nonneg_left hc (by norm_num)
    _ = _ := by norm_num

def gridBudget (b : ℕ → GridComplex) (k : ℕ) : ℤ :=
  ∑ i ∈ range k, gridL1 (b i)

theorem grid_inverse_budget (b : ℕ → GridComplex)
    (h : gridBudget b 221 ≤ (100 * 10^18 : ℤ)) :
    diskCoeffBudget 221 (fun j => gridVal (b j)) 1 ≤ 100 := by
  have hc : (gridBudget b 221 : ℝ) ≤ 100 * 10^18 := by exact_mod_cast h
  unfold diskCoeffBudget
  simp only [one_pow, mul_one]
  calc
    _ ≤ ∑ i ∈ range 221, (gridL1 (b i) : ℝ) / 10^18 :=
      Finset.sum_le_sum fun i _ => grid_val_norm (b i)
    _ = (gridBudget b 221 : ℝ) / 10^18 := by
      unfold gridBudget
      rw [Int.cast_sum, Finset.sum_div]
    _ ≤ _ := by linarith only [hc]

def calibrationEMGrid (j : ℕ) : GridComplex :=
  gridEncode (calibrationEMCoeffRat j)

theorem calibration_grid_coeff_enclosure (j : ℕ) :
    ‖(emThreeSeries 128 (calibrationCenter 14) calibrationRadius).coeff j -
      gridVal (calibrationEMGrid j)‖ ≤ 372500002 / 10^18 := by
  rw [calibrationEMGrid, grid_encode_cast]
  have h := norm_add_le
    ((emThreeSeries 128 (calibrationCenter 14) calibrationRadius).coeff j -
      rcEmbed (calibrationEMCoeffRat j))
    (rcEmbed (calibrationEMCoeffRat j) - rcEmbed (rcRound (calibrationEMCoeffRat j)))
  rw [sub_add_sub_cancel] at h
  exact h.trans ((add_le_add (calibration_em_three_coeff_enclosure j)
    (rc_round_error (calibrationEMCoeffRat j))).trans (by norm_num))

/-- A finite integer table becomes a valid analytic certificate only after
    its coefficient data have been proved equal to the certified algorithm. -/
theorem calibration_grid_table_certificate (a b : ℕ → GridComplex)
    (ha : ∀ j < 221, a j = calibrationEMGrid j)
    (hU : gridBudget b 221 ≤ (100 * 10^18 : ℤ))
    (hr : ∀ j < 221, gridL1 (gridResidual a b j) ≤ (10^28 : ℤ))
    (z : ℂ) (hz : ‖z‖ ≤ 35 / 37) :
    riemannZeta (calibrationPoint 14 z) ≠ 0 := by
  apply calibration_height14_certificate
    (fun j => gridVal (a j)) (fun j => gridVal (b j)) _ _ _ z hz
  · intro j hj
    change ‖(emThreeSeries 128 (calibrationCenter 14) calibrationRadius).coeff j -
      gridVal (a j)‖ ≤ (1 / 1000000000 : ℝ)
    rw [ha j hj]
    exact (calibration_grid_coeff_enclosure j).trans (by norm_num)
  · exact grid_inverse_budget b hU
  · intro j hj
    have hb := grid_residual_bound a b j (hr j hj)
    have he : (10 : ℝ)^8 = 100000000 := by norm_num
    simpa only [he] using hb

#print axioms grid_raw_add
#print axioms grid_raw_sub
#print axioms grid_raw_mul
#print axioms grid_raw_convolution
#print axioms grid_encode_cast
#print axioms grid_raw_norm
#print axioms grid_val_norm
#print axioms grid_val_mul
#print axioms grid_unit_scaled
#print axioms grid_residual_cast
#print axioms grid_residual_bound
#print axioms grid_inverse_budget
#print axioms calibration_grid_coeff_enclosure
#print axioms calibration_grid_table_certificate

end IRHR
