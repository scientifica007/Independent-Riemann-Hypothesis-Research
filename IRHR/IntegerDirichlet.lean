import IRHR.ExponentialTable

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

/-- Exact cancellation of the grid scale, with signed Euclidean division. -/
theorem grid_coeff_scalar_floor (u p : ℤ) (q j : ℕ) (hq : q ≠ 0) :
    ⌊(-((p : ℚ)/(q : ℚ))/((j : ℚ)+1) *
      ((u : ℚ)/((10^18 : ℤ) : ℚ)))*10^18⌋ =
      (-p*u) / ((q*(j+1) : ℕ) : ℤ) := by
  have hq' : (q : ℚ) ≠ 0 := by exact_mod_cast hq
  have hj : (j : ℚ)+1 ≠ 0 := by positivity
  have h : (-((p : ℚ)/(q : ℚ))/((j : ℚ)+1) *
      ((u : ℚ)/((10^18 : ℤ) : ℚ)))*10^18 =
      ((-p*u : ℤ) : ℚ)/((q*(j+1) : ℕ) : ℚ) := by
    push_cast
    field_simp [hq', hj] <;> ring
  rw [h, Rat.floor_intCast_div_natCast]

def gridCoeffStep (a : GridComplex) (p : ℤ) (q j : ℕ) : GridComplex :=
  ((-p*a.1) / ((q*(j+1) : ℕ) : ℤ),
   (-p*a.2) / ((q*(j+1) : ℕ) : ℤ))

theorem grid_coeff_step_encode (a : GridComplex) (p : ℤ) (q j : ℕ) (hq : q ≠ 0) :
    gridEncode (rcScale (-((p : ℚ)/(q : ℚ))/((j : ℚ)+1))
      (intPairRat a (10^18))) = gridCoeffStep a p q j := by
  apply Prod.ext
  · exact grid_coeff_scalar_floor a.1 p q j hq
  · exact grid_coeff_scalar_floor a.2 p q j hq

theorem grid_coeff_step_round (a : GridComplex) (p : ℤ) (q j : ℕ) (hq : q ≠ 0) :
    rcRound (rcScale (-((p : ℚ)/(q : ℚ))/((j : ℚ)+1))
      (intPairRat a (10^18))) = intPairRat (gridCoeffStep a p q j) (10^18) := by
  rw [grid_round_decode, grid_coeff_step_encode a p q j hq]

def gridCoefficient (a : GridComplex) (p : ℤ) (q : ℕ) : ℕ → GridComplex
  | 0 => a
  | j+1 => gridCoeffStep (gridCoefficient a p q j) p q j

theorem grid_coefficient_decode (a : GridComplex) (p : ℤ) (q : ℕ)
    (hq : q ≠ 0) (j : ℕ) :
    rcCoefficient (intPairRat a (10^18)) ((p : ℚ)/(q : ℚ)) j =
      intPairRat (gridCoefficient a p q j) (10^18) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [rcCoefficient, gridCoefficient, ih, grid_coeff_step_round _ p q j hq]

theorem log_table_full_denominator_pos (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    0 < logTableFullDenominator n := by
  have h := log_table_denominator_pos n hl hu
  unfold logTableFullDenominator
  positivity

theorem log_table_full_ratio (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    (logTableFullNumerator n : ℚ)/(logTableFullDenominator n : ℚ) =
      calibrationLogRat n := by
  have hq : ((logTablePair n).2 : ℚ) ≠ 0 := by
    exact_mod_cast (log_table_denominator_pos n hl hu).ne'
  rw [← calibration_log_table_eq n hl hu]
  unfold logTableFullNumerator logTableFullDenominator calibrationLogTable
  push_cast
  field_simp [hq]
  ring

def calibrationCoeffNumerator (n : ℕ) : ℤ :=
  37 * logTableFullNumerator n

def calibrationCoeffDenominator (n : ℕ) : ℕ :=
  (50 * logTableFullDenominator n).toNat

theorem calibration_coeff_denominator_cast (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    (calibrationCoeffDenominator n : ℤ) = 50 * logTableFullDenominator n := by
  have h := log_table_full_denominator_pos n hl hu
  unfold calibrationCoeffDenominator
  exact Int.toNat_of_nonneg (by positivity)

theorem calibration_coeff_denominator_pos (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    0 < calibrationCoeffDenominator n := by
  have h := log_table_full_denominator_pos n hl hu
  have hc : (0 : ℤ) < (calibrationCoeffDenominator n : ℤ) := by
    rw [calibration_coeff_denominator_cast n hl hu]
    positivity
  exact_mod_cast hc

theorem calibration_coeff_ratio (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    (calibrationCoeffNumerator n : ℚ)/(calibrationCoeffDenominator n : ℚ) =
      (37 / 50 : ℚ)*calibrationLogRat n := by
  have hc := congrArg (fun x : ℤ => (x : ℚ))
    (calibration_coeff_denominator_cast n hl hu)
  push_cast at hc
  have hd : (logTableFullDenominator n : ℚ) ≠ 0 := by
    exact_mod_cast (log_table_full_denominator_pos n hl hu).ne'
  rw [hc, ← log_table_full_ratio n hl hu]
  unfold calibrationCoeffNumerator
  push_cast
  field_simp [hd] <;> ring

def calibrationCoeffGrid (n j : ℕ) : GridComplex :=
  gridCoefficient (expTablePair n) (calibrationCoeffNumerator n)
    (calibrationCoeffDenominator n) j

theorem calibration_coeff_grid_eq (n j : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    calibrationDirichletCoeffRat n j =
      intPairRat (calibrationCoeffGrid n j) (10^18) := by
  unfold calibrationDirichletCoeffRat calibrationCoeffGrid
  rw [calibration_exp_table_eq n hl hu, ← calibration_coeff_ratio n hl hu]
  exact grid_coefficient_decode (expTablePair n) (calibrationCoeffNumerator n)
    (calibrationCoeffDenominator n) (calibration_coeff_denominator_pos n hl hu).ne' j

theorem calibration_coeff_grid_enclosure (n j : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    ‖calibrationDirichletCoeff n j -
      rcEmbed (intPairRat (calibrationCoeffGrid n j) (10^18))‖ ≤ 2500 / 10^15 := by
  rw [← calibration_coeff_grid_eq n j hl hu]
  exact calibration_dirichlet_coeff_enclosure n j hl hu

theorem int_pair_rat_add (a b : GridComplex) (d : ℤ) :
    intPairRat (gridAdd a b) d = rcAdd (intPairRat a d) (intPairRat b d) := by
  apply Prod.ext <;> simp only [intPairRat, gridAdd, rcAdd, Int.cast_add, add_div]

def gridDirichletSum (j : ℕ) : ℕ → GridComplex
  | 0 => (0,0)
  | m+1 => gridAdd (gridDirichletSum j m) (calibrationCoeffGrid (m+1) j)

theorem grid_dirichlet_sum_eq (j m : ℕ) (hm : m ≤ 128) :
    rcDirichletSum j m = intPairRat (gridDirichletSum j m) (10^18) := by
  induction m with
  | zero => norm_num [rcDirichletSum, gridDirichletSum, intPairRat]
  | succ m ih =>
    rw [rcDirichletSum, gridDirichletSum, ih (by omega),
      calibration_coeff_grid_eq (m+1) j (by omega) hm, int_pair_rat_add]

theorem grid_dirichlet_sum_enclosure (j : ℕ) :
    ‖(∑ i ∈ range 127, calibrationDirichletCoeff (i+1) j) -
      rcEmbed (intPairRat (gridDirichletSum j 127) (10^18))‖ ≤ 317500 / 10^15 := by
  rw [← grid_dirichlet_sum_eq j 127 (by norm_num)]
  exact calibration_dirichlet_sum_enclosure j

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_coeff_grid_pilot_1_220 :
    calibrationCoeffGrid 1 220 = (0,0) := by
  have hk : Nat.log 2 1 = 0 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 1 = (0,9690758392253408870400) := by rfl
  have he : expTablePair 1 = (1000000000000000000,0) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_coeff_grid_pilot_2_1 :
    calibrationCoeffGrid 2 1 = (207303961394381689,-59450159502390319) := by
  have hk : Nat.log 2 2 = 1 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 2 = (0,20810745184082965421442151219200) := by rfl
  have he : expTablePair 2 = (-404157293324745390,115903311208319458) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_coeff_grid_pilot_127_3 :
    calibrationCoeffGrid 127 3 = (-4879069917115498,-17333856411677975) := by
  have hk : Nat.log 2 127 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 127 = (159347609903371655272866029891402133197622897157062975584047061962350600763693650432,232521055156262979188372277784808565523669290939188858232183170519881845749686893675) := by rfl
  have he : expTablePair 127 = (635521737725229,2257816086952463) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem calibration_coeff_grid_pilot_128_220 :
    calibrationCoeffGrid 128 220 = (0,0) := by
  have hk : Nat.log 2 128 = 7 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 128 = (0,2041111948589018616791448607165077753567431037400645519994818275114788708119435070668800) := by rfl
  have he : expTablePair 128 = (870538068826510,2153360183554587) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he] <;> decide

#print axioms grid_coeff_scalar_floor
#print axioms grid_coeff_step_encode
#print axioms grid_coeff_step_round
#print axioms grid_coefficient_decode
#print axioms log_table_full_denominator_pos
#print axioms log_table_full_ratio
#print axioms calibration_coeff_denominator_cast
#print axioms calibration_coeff_denominator_pos
#print axioms calibration_coeff_ratio
#print axioms calibration_coeff_grid_eq
#print axioms calibration_coeff_grid_enclosure
#print axioms int_pair_rat_add
#print axioms grid_dirichlet_sum_eq
#print axioms grid_dirichlet_sum_enclosure
#print axioms calibration_coeff_grid_pilot_1_220
#print axioms calibration_coeff_grid_pilot_2_1
#print axioms calibration_coeff_grid_pilot_127_3
#print axioms calibration_coeff_grid_pilot_128_220

end IRHR
