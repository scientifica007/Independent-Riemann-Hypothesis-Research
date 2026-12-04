import IRHR.DirichletSumTable

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

/-- Exact rounded Dirichlet input for n=128, before the pole convolution. -/
def poleInputData : List GridComplex :=
  [(870538068826510,2153360183554587), (-3125669021321871,-7731644896997505), (5611361053986399,13880244761141278), (-6715868435078066,-16612350687411736), (6028335425667732,14911671233681005), (-4328950557106991,-10708078256493092), (2590517890738359,6407896771500637), (-1328751527394989,-3286795529558784), (596360692733866,1475155902717980), (-237914943969336,-588505644683401), (85423417619968,211303092688362), (-27882998689023,-68971296402907), (8342831131758,20636800411801), (-2304227320167,-5699729331532), (590952408026,1461777986959), (-141454402436,-349901157572), (31743273173,78520059023), (-6704370492,-16583909412), (1337336572,3308031470), (-252721588,-625131312), (45369873,112226773), (-7757174,-19188119), (1266006,3131590), (-197635,-488869), (29567,73136), (-4247,-10504), (586,1450), (-78,-193), (10,24), (-2,-3), (0,0)]

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_input_data_eq : calibrationGridRow 128 = poleInputData := by
  have hk : Nat.log 2 128 = 7 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 128 = (0,2041111948589018616791448607165077753567431037400645519994818275114788708119435070668800) := by rfl
  have he : expTablePair 128 = (870538068826510,2153360183554587) := by rfl
  simp only [calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he, poleInputData]
  decide

def poleInputGrid (j : ℕ) : GridComplex :=
  if j < 31 then gridRowAt poleInputData j else (0,0)

theorem pole_input_grid_eq (j : ℕ) :
    calibrationCoeffGrid 128 j = poleInputGrid j := by
  by_cases hj : j < 31
  · rw [poleInputGrid, if_pos hj, ← pole_input_data_eq,
      calibration_grid_row_at 128 j hj]
  · rw [poleInputGrid, if_neg hj,
      calibration_coeff_grid_zero_tail 128 j (by norm_num) (by norm_num) (by omega)]

def poleInputRat (j : ℕ) : RatComplex :=
  intPairRat (poleInputGrid j) (10^18)

theorem pole_input_rat_eq (j : ℕ) :
    calibrationDirichletCoeffRat 128 j = poleInputRat j := by
  simpa only [poleInputRat, pole_input_grid_eq] using
    calibration_coeff_grid_eq 128 j (by norm_num) (by norm_num)

theorem pole_input_rat_tail (j : ℕ) (hj : 31 ≤ j) :
    poleInputRat j = (0,0) := by
  norm_num [poleInputRat, poleInputGrid, if_neg (show ¬ j < 31 by omega), intPairRat]

/-- For a finitely supported first factor the partial convolution stabilizes. -/
theorem rc_convolution_cutoff (a b : ℕ → RatComplex) (j L m : ℕ)
    (ha : ∀ i, L ≤ i → a i = (0,0)) :
    rcConvolutionPartial a b j m = rcConvolutionPartial a b j (min m L) := by
  induction m with
  | zero => rw [min_eq_left (Nat.zero_le L)]
  | succ m ih =>
    by_cases h : m < L
    · rw [min_eq_left (show m+1 ≤ L by omega)]
    · rw [rcConvolutionPartial, ha m (by omega), ih,
        min_eq_right (show L ≤ m by omega),
        min_eq_right (show L ≤ m+1 by omega)]
      apply Prod.ext <;> simp [rcAdd, rcMul]

theorem calibration_pole_bounded_eq (j : ℕ) :
    calibrationPoleCorrectionRat j =
      rcScale 128 (rcConvolutionPartial poleInputRat calibrationReciprocalRat j
        (min (j+1) 31)) := by
  have he : calibrationDirichletCoeffRat 128 = poleInputRat :=
    funext pole_input_rat_eq
  rw [calibrationPoleCorrectionRat, he,
    rc_convolution_cutoff poleInputRat calibrationReciprocalRat j 31 (j+1)
      pole_input_rat_tail]

/-- Geometric progression factor for the reciprocal of the affine pole. -/
def poleRatioRat : RatComplex :=
  rcScale (-(37 / 50 : ℚ)) calibrationPoleInverseRat

theorem pole_ratio_exact :
    poleRatioRat = intPairRat (-148,8288) 156850 := by
  apply Prod.ext <;> norm_num [poleRatioRat, rcScale, calibrationPoleInverseRat, intPairRat]

theorem calibration_reciprocal_zero :
    calibrationReciprocalRat 0 = calibrationPoleInverseRat := by
  apply Prod.ext <;> simp [calibrationReciprocalRat, rcPow, rcMul]

theorem calibration_reciprocal_succ (j : ℕ) :
    calibrationReciprocalRat (j+1) =
      rcMul (calibrationReciprocalRat j) poleRatioRat := by
  simp only [calibrationReciprocalRat, poleRatioRat, rcPow]
  apply Prod.ext <;> simp only [rcMul] <;> ring

/-- Shifting the second index of a geometric convolution multiplies the
    partial sum by its common ratio, provided no truncated subtraction occurs. -/
theorem rc_convolution_geometric_shift (a b : ℕ → RatComplex) (r : RatComplex)
    (hb : ∀ k, b (k+1) = rcMul (b k) r) (j m : ℕ) (hm : m ≤ j+1) :
    rcConvolutionPartial a b (j+1) m =
      rcMul (rcConvolutionPartial a b j m) r := by
  induction m with
  | zero => simp [rcConvolutionPartial, rcMul]
  | succ m ih =>
    have hs : j+1-m = (j-m)+1 := by omega
    simp only [rcConvolutionPartial]
    rw [ih (by omega), hs, hb]
    apply Prod.ext <;> simp only [rcAdd, rcMul] <;> ring

theorem rc_convolution_geometric_succ (a b : ℕ → RatComplex) (r : RatComplex)
    (hb : ∀ k, b (k+1) = rcMul (b k) r) (j : ℕ) :
    rcConvolutionPartial a b (j+1) (j+2) =
      rcAdd (rcMul (rcConvolutionPartial a b j (j+1)) r)
        (rcMul (a (j+1)) (b 0)) := by
  change rcAdd (rcConvolutionPartial a b (j+1) (j+1))
    (rcMul (a (j+1)) (b ((j+1)-(j+1)))) = _
  rw [rc_convolution_geometric_shift a b r hb j (j+1) (by omega), Nat.sub_self]

/-- One exact rational recurrence step per degree, without flooring
    intermediate pole coefficients. The factor 128 is applied only at the end. -/
def poleConvolutionFast : ℕ → RatComplex
  | 0 => rcMul (poleInputRat 0) calibrationPoleInverseRat
  | j+1 => rcAdd (rcMul (poleConvolutionFast j) poleRatioRat)
      (rcMul (poleInputRat (j+1)) calibrationPoleInverseRat)

theorem pole_convolution_fast_eq (j : ℕ) :
    rcConvolutionPartial (calibrationDirichletCoeffRat 128)
      calibrationReciprocalRat j (j+1) = poleConvolutionFast j := by
  induction j with
  | zero =>
    simp [rcConvolutionPartial, calibration_reciprocal_zero,
      pole_input_rat_eq, poleConvolutionFast, rcAdd]
  | succ j ih =>
    rw [rc_convolution_geometric_succ _ _ poleRatioRat calibration_reciprocal_succ j,
      ih, pole_input_rat_eq, calibration_reciprocal_zero, poleConvolutionFast]

def calibrationPoleFastRat (j : ℕ) : RatComplex :=
  rcScale 128 (poleConvolutionFast j)

theorem calibration_pole_fast_eq (j : ℕ) :
    calibrationPoleCorrectionRat j = calibrationPoleFastRat j := by
  rw [calibrationPoleCorrectionRat, pole_convolution_fast_eq, calibrationPoleFastRat]

theorem calibration_pole_fast_enclosure (j : ℕ) :
    ‖(scalarSeriesMul
        (scalarSeriesMul (constFormalMultilinearSeries ℂ ℂ (128 : ℂ))
          (emDirichletSeries 128 (calibrationCenter 14) calibrationRadius))
        (scalarReciprocalSeries (calibrationCenter 14 - 1) (calibrationRadius : ℂ))).coeff j -
      rcEmbed (calibrationPoleFastRat j)‖ ≤ 4 / 10^11 := by
  rw [← calibration_pole_fast_eq j]
  exact calibration_pole_correction_enclosure j

/-- Exact Gaussian-integer recurrence, with no rational normalization. -/
def poleIntNumerator : ℕ → GridComplex
  | 0 => gridMul (poleInputGrid 0) (4,-224)
  | j+1 => gridAdd (gridMul (poleIntNumerator j) (-148,8288))
      (intPairScale ((156850 : ℤ)^(j+1)) (gridMul (poleInputGrid (j+1)) (4,-224)))

def poleIntDenom (j : ℕ) : ℤ :=
  (10^18 * 3137 : ℤ) * 156850^j

theorem pole_int_denom_pos (j : ℕ) : 0 < poleIntDenom j := by
  unfold poleIntDenom
  positivity

theorem pole_int_denom_succ (j : ℕ) :
    poleIntDenom (j+1) = poleIntDenom j * 156850 := by
  simp only [poleIntDenom, pow_succ, mul_assoc]

theorem pole_inverse_exact :
    calibrationPoleInverseRat = intPairRat (4,-224) 3137 := by
  apply Prod.ext <;> norm_num [calibrationPoleInverseRat, intPairRat]

/-- Multiplying both numerator and denominator by a nonzero integer
    preserves the exact rational pair. -/
theorem pole_int_pair_rescale (a : GridComplex) (d k : ℤ)
    (hd : d ≠ 0) (hk : k ≠ 0) :
    intPairRat (intPairScale k a) (d*k) = intPairRat a d := by
  have hd' : (d : ℚ) ≠ 0 := by exact_mod_cast hd
  have hk' : (k : ℚ) ≠ 0 := by exact_mod_cast hk
  apply Prod.ext <;> simp only [intPairRat, intPairScale, Int.cast_mul] <;>
    field_simp [hd', hk'] <;> ring

theorem pole_int_decode (j : ℕ) :
    poleConvolutionFast j = intPairRat (poleIntNumerator j) (poleIntDenom j) := by
  induction j with
  | zero =>
    rw [poleConvolutionFast, poleInputRat, pole_inverse_exact]
    simpa only [poleIntNumerator, poleIntDenom, pow_zero, mul_one] using
      (int_pair_rat_mul (poleInputGrid 0) (4,-224) (10^18) 3137
        (by norm_num) (by norm_num)).symm
  | succ j ih =>
    rw [poleConvolutionFast, ih, pole_ratio_exact, poleInputRat, pole_inverse_exact]
    rw [← int_pair_rat_mul (poleIntNumerator j) (-148,8288)
      (poleIntDenom j) 156850 (pole_int_denom_pos j).ne' (by norm_num),
      ← int_pair_rat_mul (poleInputGrid (j+1)) (4,-224) (10^18) 3137
        (by norm_num) (by norm_num), ← pole_int_denom_succ j]
    have hs := pole_int_pair_rescale (gridMul (poleInputGrid (j+1)) (4,-224))
      (10^18 * 3137) (156850^(j+1)) (by norm_num) (by positivity)
    change intPairRat
      (intPairScale (156850^(j+1)) (gridMul (poleInputGrid (j+1)) (4,-224)))
      (poleIntDenom (j+1)) =
      intPairRat (gridMul (poleInputGrid (j+1)) (4,-224)) (10^18 * 3137) at hs
    rw [← hs, ← int_pair_rat_add]
    rfl

theorem pole_int_scaled_eq (j : ℕ) :
    calibrationPoleFastRat j =
      intPairRat (intPairScale 128 (poleIntNumerator j)) (poleIntDenom j) := by
  rw [calibrationPoleFastRat, pole_int_decode]
  apply Prod.ext <;> simp only [rcScale, intPairRat, intPairScale, Int.cast_mul,
    Int.cast_ofNat] <;> ring

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_pole_fast_pilot_0 :
    gridEncode (calibrationPoleFastRat 0) = (19823671875714469,-7605211060061762) := by
  rw [pole_int_scaled_eq]
  apply grid_encode_integer_certificate <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_pole_fast_pilot_1 :
    gridEncode (calibrationPoleFastRat 1) = (-70793784924789780,28361193263287910) := by
  rw [pole_int_scaled_eq]
  apply grid_encode_integer_certificate <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_pole_fast_pilot_30 :
    gridEncode (calibrationPoleFastRat 30) = (-2,-2) := by
  rw [pole_int_scaled_eq]
  apply grid_encode_integer_certificate <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_pole_fast_pilot_31 :
    gridEncode (calibrationPoleFastRat 31) = (0,-1) := by
  rw [pole_int_scaled_eq]
  apply grid_encode_integer_certificate <;> decide

#print axioms pole_input_data_eq
#print axioms pole_input_grid_eq
#print axioms pole_input_rat_eq
#print axioms pole_input_rat_tail
#print axioms rc_convolution_cutoff
#print axioms calibration_pole_bounded_eq
#print axioms pole_ratio_exact
#print axioms calibration_reciprocal_zero
#print axioms calibration_reciprocal_succ
#print axioms rc_convolution_geometric_shift
#print axioms rc_convolution_geometric_succ
#print axioms pole_convolution_fast_eq
#print axioms calibration_pole_fast_eq
#print axioms calibration_pole_fast_enclosure
#print axioms pole_int_denom_pos
#print axioms pole_int_denom_succ
#print axioms pole_inverse_exact
#print axioms pole_int_pair_rescale
#print axioms pole_int_decode
#print axioms pole_int_scaled_eq
#print axioms calibration_pole_fast_pilot_0
#print axioms calibration_pole_fast_pilot_1
#print axioms calibration_pole_fast_pilot_30
#print axioms calibration_pole_fast_pilot_31

end IRHR
