import IRHR.BernoulliCorrectionTable
import IRHR.PoleGridTable

set_option warningAsError true

namespace IRHR

/-- Combine three exact Gaussian-rational contributions with denominators
    d, d*q, d*k. No component is individually rounded. -/
theorem em_common_denominator (a b c : GridComplex) (d k q : ℤ)
    (hd : d ≠ 0) (hk : k ≠ 0) (hq : q ≠ 0) :
    rcAdd (rcAdd (intPairRat a d) (intPairRat b (d*q)))
      (intPairRat c (d*k)) =
    intPairRat (gridAdd (gridAdd (intPairScale (k*q) a)
      (intPairScale k b)) (intPairScale q c)) (d*(k*q)) := by
  have hd' : (d : ℚ) ≠ 0 := by exact_mod_cast hd
  have hk' : (k : ℚ) ≠ 0 := by exact_mod_cast hk
  have hq' : (q : ℚ) ≠ 0 := by exact_mod_cast hq
  apply Prod.ext <;> simp only [rcAdd, intPairRat, gridAdd, intPairScale,
    Int.cast_add, Int.cast_mul] <;> field_simp [hd', hk', hq'] <;> ring

def emPoleQ (j : ℕ) : ℤ := 3137 * 156850^j

theorem em_pole_q_pos (j : ℕ) : 0 < emPoleQ j := by
  unfold emPoleQ
  positivity

def emReducedDenom (j : ℕ) : ℤ := bernoulliDenom * emPoleQ j

theorem em_reduced_denom_pos (j : ℕ) : 0 < emReducedDenom j := by
  exact mul_pos bernoulli_denom_pos (em_pole_q_pos j)

def emIntDenom (j : ℕ) : ℤ := (10^18 : ℤ) * emReducedDenom j

/-- Exact common numerator; pole is scaled by 128 before final floor. -/
def emIntNumerator (j : ℕ) : GridComplex :=
  gridAdd (gridAdd (intPairScale (emReducedDenom j) (dirichletSumTable j))
    (intPairScale bernoulliDenom (intPairScale 128 (poleIntNumerator j))))
    (intPairScale (emPoleQ j) (bernoulliCorrectionTable j))

theorem calibration_em_integer_decode (j : ℕ) :
    calibrationEMCoeffRat j = intPairRat (emIntNumerator j) (emIntDenom j) := by
  rw [calibrationEMCoeffRat, calibrationDirichletPoleRat,
    grid_dirichlet_sum_eq j 127 (by norm_num), grid_dirichlet_sum_table_eq,
    calibration_pole_fast_eq, pole_int_scaled_eq, bernoulli_correction_table_decode]
  have hp : poleIntDenom j = (10^18 : ℤ) * emPoleQ j := by
    simp only [poleIntDenom, emPoleQ, mul_assoc]
  rw [hp, bernoulliCorrectionDenom]
  unfold emIntNumerator emIntDenom emReducedDenom
  exact em_common_denominator _ _ _ _ _ _ (by norm_num)
    bernoulli_denom_pos.ne' (em_pole_q_pos j).ne'

/-- Cancel the grid scale in the rational expression before taking signed floor. -/
theorem em_floor_cancel (p q : ℤ) (hq : 0 < q) :
    ⌊((p : ℚ) / (((10^18 : ℤ)*q : ℤ) : ℚ))*10^18⌋ = p/q := by
  have hqN : (q.toNat : ℤ) = q := Int.toNat_of_nonneg hq.le
  have hqQ : (q.toNat : ℚ) = (q : ℚ) := by exact_mod_cast hqN
  have hq' : (q : ℚ) ≠ 0 := by exact_mod_cast hq.ne'
  have h : ((p : ℚ) / (((10^18 : ℤ)*q : ℤ) : ℚ))*10^18 =
      (p : ℚ)/(q.toNat : ℚ) := by
    rw [hqQ]
    push_cast
    field_simp [hq'] <;> ring
  rw [h, Rat.floor_intCast_div_natCast, hqN]

def emIntegerGrid (j : ℕ) : GridComplex :=
  ((emIntNumerator j).1 / emReducedDenom j,
   (emIntNumerator j).2 / emReducedDenom j)

theorem calibration_em_grid_integer_eq (j : ℕ) :
    calibrationEMGrid j = emIntegerGrid j := by
  rw [calibrationEMGrid, calibration_em_integer_decode]
  apply Prod.ext
  · exact em_floor_cancel (emIntNumerator j).1 (emReducedDenom j)
      (em_reduced_denom_pos j)
  · exact em_floor_cancel (emIntNumerator j).2 (emReducedDenom j)
      (em_reduced_denom_pos j)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_em_grid_pilot_0 :
    calibrationEMGrid 0 = (449427301045248112,-10664464898982484) := by
  rw [calibration_em_grid_integer_eq]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_em_grid_pilot_1 :
    calibrationEMGrid 1 = (311766785803262816,47873160517891325) := by
  rw [calibration_em_grid_integer_eq]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_em_grid_pilot_30 :
    calibrationEMGrid 30 = (-18,-7) := by
  rw [calibration_em_grid_integer_eq]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_em_grid_pilot_31 :
    calibrationEMGrid 31 = (0,-1) := by
  rw [calibration_em_grid_integer_eq]
  decide

#print axioms em_common_denominator
#print axioms em_pole_q_pos
#print axioms em_reduced_denom_pos
#print axioms calibration_em_integer_decode
#print axioms em_floor_cancel
#print axioms calibration_em_grid_integer_eq
#print axioms calibration_em_grid_pilot_0
#print axioms calibration_em_grid_pilot_1
#print axioms calibration_em_grid_pilot_30
#print axioms calibration_em_grid_pilot_31

end IRHR
