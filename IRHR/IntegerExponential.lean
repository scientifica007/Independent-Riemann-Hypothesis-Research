import IRHR.IntegerTaylor

set_option warningAsError true

namespace IRHR

theorem grid_round_decode (a : RatComplex) :
    rcRound a = intPairRat (gridEncode a) (10^18) := by
  apply Prod.ext <;> norm_num [rcRound, rcRoundScalar, gridEncode, intPairRat]

/-- Floor of a scaled rational product, including negative numerators. -/
theorem grid_square_floor (p : ℤ) :
    ⌊((p : ℚ) / (((10^18 : ℤ)*(10^18 : ℤ)) : ℚ))*10^18⌋ =
      p / (10^18 : ℤ) := by
  have h : ((p : ℚ) / (((10^18 : ℤ)*(10^18 : ℤ)) : ℚ))*10^18 =
      (p : ℚ) / ((10^18 : ℕ) : ℚ) := by
    push_cast
    ring
  calc
    _ = ⌊(p : ℚ) / ((10^18 : ℕ) : ℚ)⌋ := congrArg (fun x : ℚ => ⌊x⌋) h
    _ = _ := by
      simpa using Rat.floor_intCast_div_natCast p (10^18 : ℕ)

/-- Exact integer evaluation of one rounded complex square. -/
def gridSquare (a : GridComplex) : GridComplex :=
  let p := gridMul a a
  (p.1 / (10^18 : ℤ), p.2 / (10^18 : ℤ))

theorem grid_square_encode (a : GridComplex) :
    gridEncode (rcMul (intPairRat a (10^18)) (intPairRat a (10^18))) =
      gridSquare a := by
  rw [← int_pair_rat_mul a a (10^18) (10^18) (by norm_num) (by norm_num)]
  apply Prod.ext
  · simpa only [gridEncode, intPairRat, gridSquare, Int.cast_mul] using
      (grid_square_floor (gridMul a a).1)
  · simpa only [gridEncode, intPairRat, gridSquare, Int.cast_mul] using
      (grid_square_floor (gridMul a a).2)

theorem grid_square_round (a : GridComplex) :
    rcRound (rcMul (intPairRat a (10^18)) (intPairRat a (10^18))) =
      intPairRat (gridSquare a) (10^18) := by
  rw [grid_round_decode, grid_square_encode]

def gridSquares (a : GridComplex) : ℕ → GridComplex
  | 0 => a
  | k+1 => gridSquare (gridSquares a k)

theorem grid_squares_decode (a : GridComplex) (k : ℕ) :
    rcRoundedSquares (intPairRat a (10^18)) k =
      intPairRat (gridSquares a k) (10^18) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [rcRoundedSquares, gridSquares, ih, grid_square_round]

/-- Exact transfer from a certified initial Taylor pair through seven squares. -/
theorem calibration_exp_grid_eq (n : ℕ) (g : GridComplex)
    (h : gridEncode (rcTaylor (calibrationRatArgument n) 24) = g) :
    calibrationDirichletRat n = intPairRat (gridSquares g 7) (10^18) := by
  unfold calibrationDirichletRat rcRoundedExp
  rw [grid_round_decode, h, grid_squares_decode]

theorem calibration_exp_grid_enclosure (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128)
    (g : GridComplex)
    (h : gridEncode (rcTaylor (calibrationRatArgument n) 24) = g) :
    ‖emDirichletTerm n (calibrationCenter 14) -
      rcEmbed (intPairRat (gridSquares g 7) (10^18))‖ ≤ 2 / 10^13 := by
  rw [← calibration_exp_grid_eq n g h]
  exact calibration_dirichlet_computable_sharp n hl hu

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
/-- Actual calibration row 1: certify the initial Taylor floor and all seven squares. -/
theorem calibration_exp_grid_pilot_1 :
    calibrationDirichletRat 1 = intPairRat (1000000000000000000,0) (10^18) := by
  have hk : Nat.log 2 1 = 0 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 1 = (0,9690758392253408870400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 1) 24) =
      (1000000000000000000,0) := by
    apply calibration_initial_grid_certificate 1 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (1000000000000000000,0) 7 = (1000000000000000000,0) := by decide
  exact (calibration_exp_grid_eq 1 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
/-- Actual calibration row 2: certify the initial Taylor floor and all seven squares. -/
theorem calibration_exp_grid_pilot_2 :
    calibrationDirichletRat 2 = intPairRat (-404157293324745390,115903311208319458) (10^18) := by
  have hk : Nat.log 2 2 = 1 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 2 = (0,20810745184082965421442151219200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 2) 24) =
      (990400793356806447,-75229413435341431) := by
    apply calibration_initial_grid_certificate 2 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (990400793356806447,-75229413435341431) 7 = (-404157293324745390,115903311208319458) := by decide
  exact (calibration_exp_grid_eq 2 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
/-- Actual calibration row 127: certify the initial Taylor floor and all seven squares. -/
theorem calibration_exp_grid_pilot_127 :
    calibrationDirichletRat 127 = intPairRat (635521737725229,2257816086952463) (10^18) := by
  have hk : Nat.log 2 127 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 127 = (159347609903371655272866029891402133197622897157062975584047061962350600763693650432,232521055156262979188372277784808565523669290939188858232183170519881845749686893675) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 127) 24) =
      (823021600299124058,-482037704884348190) := by
    apply calibration_initial_grid_certificate 127 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (823021600299124058,-482037704884348190) 7 = (635521737725229,2257816086952463) := by decide
  exact (calibration_exp_grid_eq 127 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
/-- Actual calibration row 128: certify the initial Taylor floor and all seven squares. -/
theorem calibration_exp_grid_pilot_128 :
    calibrationDirichletRat 128 = intPairRat (870538068826510,2153360183554587) (10^18) := by
  have hk : Nat.log 2 128 = 7 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 128 = (0,2041111948589018616791448607165077753567431037400645519994818275114788708119435070668800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 128) 24) =
      (822544778640351924,-482706580865435000) := by
    apply calibration_initial_grid_certificate 128 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (822544778640351924,-482706580865435000) 7 = (870538068826510,2153360183554587) := by decide
  exact (calibration_exp_grid_eq 128 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

#print axioms grid_round_decode
#print axioms grid_square_floor
#print axioms grid_square_encode
#print axioms grid_square_round
#print axioms grid_squares_decode
#print axioms calibration_exp_grid_eq
#print axioms calibration_exp_grid_enclosure
#print axioms calibration_exp_grid_pilot_1
#print axioms calibration_exp_grid_pilot_2
#print axioms calibration_exp_grid_pilot_127
#print axioms calibration_exp_grid_pilot_128

end IRHR
