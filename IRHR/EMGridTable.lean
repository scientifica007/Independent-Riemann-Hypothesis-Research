import IRHR.EMInteger

set_option warningAsError true

namespace IRHR

/-- Exact state evaluator: q is 156850^j, a is the unrounded pole numerator. -/
def emGridFromState (a : GridComplex) (q : ℤ) (j : ℕ) : GridComplex :=
  let Q := 3137*q
  let H := bernoulliDenom*Q
  let W := gridAdd (gridAdd (intPairScale H (dirichletSumTable j))
    (intPairScale bernoulliDenom (intPairScale 128 a)))
    (intPairScale Q (bernoulliCorrectionTable j))
  (W.1/H,W.2/H)

def emGridRun (a : GridComplex) (q : ℤ) (j : ℕ) : ℕ → List GridComplex
  | 0 => []
  | k+1 => emGridFromState a q j ::
      emGridRun (gridAdd (gridMul a (-148,8288))
        (intPairScale (q*156850) (gridMul (poleInputGrid (j+1)) (4,-224))))
        (q*156850) (j+1) k

theorem em_grid_run_at (j k i : ℕ) (hi : i < k) :
    gridRowAt (emGridRun (poleIntNumerator j) (156850^j) j k) i =
      emIntegerGrid (j+i) := by
  induction i generalizing j k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => rfl
  | succ i ih =>
    cases k with
    | zero => omega
    | succ k =>
      have hs : gridAdd (gridMul (poleIntNumerator j) (-148,8288))
          (intPairScale ((156850 : ℤ)^j*156850)
            (gridMul (poleInputGrid (j+1)) (4,-224))) =
          poleIntNumerator (j+1) := by
        rw [poleIntNumerator, pow_succ]
      simp only [emGridRun, gridRowAt, hs, ← pow_succ]
      rw [show j+(i+1) = j+1+i by omega]
      exact ih (j+1) k (by omega)

/-- Only the first 36 entries require new numerical certification.
    The higher entries are the already certified pole table. -/
def emGridPrefix : List GridComplex :=
  [(449427301045248112,-10664464898982484), (311766785803262816,47873160517891325), (-88839262384386988,-29998490535285746), (16673509915451399,9990762857725621), (-2234328583854470,-2259299514817618), (209153135710115,384151690775866), (-10152017477413,-51676878801446), (-729605887282,5631436472652), (250557270364,-497632946007), (-36674162348,34476087425), (3900900563,-1623957526), (-331864991,8597833), (23066528,8417517), (-1278280,-1148263), (49798,102718), (-488,-7268), (-209,364), (-36,-72), (-57,-45), (-59,-49), (-59,-54), (-55,-46), (-55,-45), (-59,-49), (-58,-54), (-54,-43), (-47,-46), (-46,-39), (-44,-32), (-25,-21), (-18,-7), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1)]

def emGridTable (j : ℕ) : GridComplex :=
  if j < 36 then gridRowAt emGridPrefix j else poleGridTable j

/-- The vanishing tails refer to the rational rounded-input model only. -/
theorem calibration_em_rat_tail (j : ℕ) (hj : 36 ≤ j) :
    calibrationEMCoeffRat j = calibrationPoleCorrectionRat j := by
  rw [calibrationEMCoeffRat, calibrationDirichletPoleRat,
    grid_dirichlet_sum_eq j 127 (by norm_num), grid_dirichlet_sum_table_eq,
    dirichletSumTable, if_neg (show ¬ j < 31 by omega),
    bernoulli_correction_rat_zero_tail j hj]
  apply Prod.ext <;> simp [rcAdd, intPairRat]

theorem calibration_em_grid_tail (j : ℕ) (hl : 36 ≤ j) (hu : j < 221) :
    calibrationEMGrid j = emGridTable j := by
  rw [calibrationEMGrid, calibration_em_rat_tail j hl, emGridTable,
    if_neg (show ¬ j < 36 by omega)]
  exact calibration_pole_grid_table_eq j hu

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_numerator_checkpoint_000 :
    poleIntNumerator 0 = (485834833391533528,-186387086682919892) := by
  decide


set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_grid_run_000 :
    emGridRun (poleIntNumerator 0) (156850^0) 0 8 =
      [(449427301045248112,-10664464898982484), (311766785803262816,47873160517891325), (-88839262384386988,-29998490535285746), (16673509915451399,9990762857725621), (-2234328583854470,-2259299514817618), (209153135710115,384151690775866), (-10152017477413,-51676878801446), (-729605887282,5631436472652)] := by
  rw [em_numerator_checkpoint_000]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_grid_block_000 (j : ℕ) (hu : j ≤ 7) :
    calibrationEMGrid j = emGridTable j := by
  have h := em_grid_run_at 0 8 (j-0) (by omega)
  have hj : 0+(j-0) = j := by omega
  rw [hj, em_grid_run_000] at h
  rw [calibration_em_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_numerator_checkpoint_008 :
    poleIntNumerator 8 = (115226650582981844603596130718264201527276772627115097079808,-60583832129425776944751627422480425803405411281833360965632) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 0) (-148,8288)) (intPairScale ((156850 : ℤ)^1) (gridMul (poleInputGrid 1) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^2) (gridMul (poleInputGrid 2) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^3) (gridMul (poleInputGrid 3) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^4) (gridMul (poleInputGrid 4) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^5) (gridMul (poleInputGrid 5) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^6) (gridMul (poleInputGrid 6) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^7) (gridMul (poleInputGrid 7) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^8) (gridMul (poleInputGrid 8) (4,-224))) = _
  rw [em_numerator_checkpoint_000]
  decide


set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_grid_run_008 :
    emGridRun (poleIntNumerator 8) (156850^8) 8 8 =
      [(250557270364,-497632946007), (-36674162348,34476087425), (3900900563,-1623957526), (-331864991,8597833), (23066528,8417517), (-1278280,-1148263), (49798,102718), (-488,-7268)] := by
  rw [em_numerator_checkpoint_008]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_grid_block_008 (j : ℕ) (hl : 8 ≤ j) (hu : j ≤ 15) :
    calibrationEMGrid j = emGridTable j := by
  have h := em_grid_run_at 8 8 (j-8) (by omega)
  have hj : 8+(j-8) = j := by omega
  rw [hj, em_grid_run_008] at h
  rw [calibration_em_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_numerator_checkpoint_016 :
    poleIntNumerator 16 = (2060417986475568494247047672283397501796751778633507886082211197865936599930835909220916127858688,-1409121186942606374976281694633556705152623890666792392180908962735450565686968828874687201411072) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 8) (-148,8288)) (intPairScale ((156850 : ℤ)^9) (gridMul (poleInputGrid 9) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^10) (gridMul (poleInputGrid 10) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^11) (gridMul (poleInputGrid 11) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^12) (gridMul (poleInputGrid 12) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^13) (gridMul (poleInputGrid 13) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^14) (gridMul (poleInputGrid 14) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^15) (gridMul (poleInputGrid 15) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^16) (gridMul (poleInputGrid 16) (4,-224))) = _
  rw [em_numerator_checkpoint_008]
  decide


set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_grid_run_016 :
    emGridRun (poleIntNumerator 16) (156850^16) 16 8 =
      [(-209,364), (-36,-72), (-57,-45), (-59,-49), (-59,-54), (-55,-46), (-55,-45), (-59,-49)] := by
  rw [em_numerator_checkpoint_016]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_grid_block_016 (j : ℕ) (hl : 16 ≤ j) (hu : j ≤ 23) :
    calibrationEMGrid j = emGridTable j := by
  have h := em_grid_run_at 16 8 (j-16) (by omega)
  have hj : 16+(j-16) = j := by omega
  rw [hj, em_grid_run_016] at h
  rw [calibration_em_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_numerator_checkpoint_024 :
    poleIntNumerator 24 = (626863785788888966312289898755951859465042453653232168848389690538117725595571478273341741497793805577837696682102284394625885011968,-539508810494340211796544624911158702586316876774022029010647716152271281688563279164954535183682195444269063354619722160988814835712) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 16) (-148,8288)) (intPairScale ((156850 : ℤ)^17) (gridMul (poleInputGrid 17) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^18) (gridMul (poleInputGrid 18) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^19) (gridMul (poleInputGrid 19) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^20) (gridMul (poleInputGrid 20) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^21) (gridMul (poleInputGrid 21) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^22) (gridMul (poleInputGrid 22) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^23) (gridMul (poleInputGrid 23) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^24) (gridMul (poleInputGrid 24) (4,-224))) = _
  rw [em_numerator_checkpoint_016]
  decide


set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_grid_run_024 :
    emGridRun (poleIntNumerator 24) (156850^24) 24 8 =
      [(-58,-54), (-54,-43), (-47,-46), (-46,-39), (-44,-32), (-25,-21), (-18,-7), (0,-1)] := by
  rw [em_numerator_checkpoint_024]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_grid_block_024 (j : ℕ) (hl : 24 ≤ j) (hu : j ≤ 31) :
    calibrationEMGrid j = emGridTable j := by
  have h := em_grid_run_at 24 8 (j-24) (by omega)
  have hj : 24+(j-24) = j := by omega
  rw [hj, em_grid_run_024] at h
  rw [calibration_em_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_numerator_checkpoint_032 :
    poleIntNumerator 32 = (1641587417294754266606306708142303824989952976001408757851460114725929490077806316499697062516359952086348781170940058827839195095914104190939033187254390583510171648,1364331154710944345409359382551456987556917484255449144648666595248556834585506680107505601720667494238089866458336993856084907688594069482187218437220288370151784448) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 24) (-148,8288)) (intPairScale ((156850 : ℤ)^25) (gridMul (poleInputGrid 25) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^26) (gridMul (poleInputGrid 26) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^27) (gridMul (poleInputGrid 27) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^28) (gridMul (poleInputGrid 28) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^29) (gridMul (poleInputGrid 29) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^30) (gridMul (poleInputGrid 30) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^31) (gridMul (poleInputGrid 31) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^32) (gridMul (poleInputGrid 32) (4,-224))) = _
  rw [em_numerator_checkpoint_024]
  decide


set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_grid_run_032 :
    emGridRun (poleIntNumerator 32) (156850^32) 32 4 =
      [(0,0), (-1,0), (-1,-1), (0,-1)] := by
  rw [em_numerator_checkpoint_032]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_grid_block_032 (j : ℕ) (hl : 32 ≤ j) (hu : j ≤ 35) :
    calibrationEMGrid j = emGridTable j := by
  have h := em_grid_run_at 32 4 (j-32) (by omega)
  have hj : 32+(j-32) = j := by omega
  rw [hj, em_grid_run_032] at h
  rw [calibration_em_grid_integer_eq, ← h]
  interval_cases j <;> decide

theorem calibration_em_grid_table_eq (j : ℕ) (hj : j < 221) :
    calibrationEMGrid j = emGridTable j := by
  by_cases h7 : j ≤ 7
  · exact em_grid_block_000 j h7
  by_cases h15 : j ≤ 15
  · exact em_grid_block_008 j (by omega) h15
  by_cases h23 : j ≤ 23
  · exact em_grid_block_016 j (by omega) h23
  by_cases h31 : j ≤ 31
  · exact em_grid_block_024 j (by omega) h31
  by_cases h35 : j ≤ 35
  · exact em_grid_block_032 j (by omega) h35
  exact calibration_em_grid_tail j (by omega) hj

theorem calibration_em_table_certificate (b : ℕ → GridComplex)
    (hU : gridBudget b 221 ≤ (100 * 10^18 : ℤ))
    (hr : ∀ j < 221, gridL1 (gridResidual emGridTable b j) ≤ (10^28 : ℤ))
    (z : ℂ) (hz : ‖z‖ ≤ 35 / 37) :
    riemannZeta (calibrationPoint 14 z) ≠ 0 := by
  exact calibration_grid_table_certificate emGridTable b
    (fun j hj => (calibration_em_grid_table_eq j hj).symm) hU hr z hz

#print axioms em_grid_run_at
#print axioms calibration_em_rat_tail
#print axioms calibration_em_grid_tail
#print axioms em_grid_block_000
#print axioms em_grid_block_008
#print axioms em_grid_block_016
#print axioms em_grid_block_024
#print axioms em_grid_block_032
#print axioms calibration_em_grid_table_eq
#print axioms calibration_em_table_certificate

end IRHR
