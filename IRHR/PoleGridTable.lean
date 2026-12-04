import IRHR.PoleFast

set_option warningAsError true

namespace IRHR

/-- Signed floor by integer division, for an arbitrary positive denominator. -/
theorem pole_integer_floor (p q : ℤ) (hq : 0 < q) :
    ⌊((p : ℚ)/(q : ℚ))*10^18⌋ = (p*10^18)/q := by
  have hqN : (q.toNat : ℤ) = q := Int.toNat_of_nonneg hq.le
  have hqQ : (q.toNat : ℚ) = (q : ℚ) := by exact_mod_cast hqN
  have h : ((p : ℚ)/(q : ℚ))*10^18 =
      ((p*10^18 : ℤ) : ℚ)/(q.toNat : ℚ) := by
    rw [hqQ, Int.cast_mul]
    norm_num <;> ring
  rw [h, Rat.floor_intCast_div_natCast, hqN]

/-- The power q represents 156850^j, not the full denominator. -/
def poleGridFromState (a : GridComplex) (q : ℤ) : GridComplex :=
  ((128*a.1*10^18)/((10^18*3137)*q),
   (128*a.2*10^18)/((10^18*3137)*q))

def poleIntegerGrid (j : ℕ) : GridComplex :=
  poleGridFromState (poleIntNumerator j) (156850^j)

theorem pole_grid_integer_eq (j : ℕ) :
    gridEncode (calibrationPoleFastRat j) = poleIntegerGrid j := by
  rw [pole_int_scaled_eq]
  apply Prod.ext
  · exact pole_integer_floor (128*(poleIntNumerator j).1) (poleIntDenom j)
      (pole_int_denom_pos j)
  · exact pole_integer_floor (128*(poleIntNumerator j).2) (poleIntDenom j)
      (pole_int_denom_pos j)

/-- Forward block evaluator: carry the exact numerator and denominator power. -/
def poleGridRun (a : GridComplex) (q : ℤ) (j : ℕ) : ℕ → List GridComplex
  | 0 => []
  | k+1 => poleGridFromState a q ::
      poleGridRun (gridAdd (gridMul a (-148,8288))
        (intPairScale (q*156850) (gridMul (poleInputGrid (j+1)) (4,-224))))
        (q*156850) (j+1) k

theorem pole_grid_run_at (j k i : ℕ) (hi : i < k) :
    gridRowAt (poleGridRun (poleIntNumerator j) (156850^j) j k) i =
      poleIntegerGrid (j+i) := by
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
      simp only [poleGridRun, gridRowAt, hs, ← pow_succ]
      rw [show j+(i+1) = j+1+i by omega]
      exact ih (j+1) k (by omega)

/-- Exact floor table for the pole contribution alone. It is not a
    substitute for flooring the combined Euler--Maclaurin coefficient. -/
def poleGridData : List GridComplex :=
  [(19823671875714469,-7605211060061762), (-70793784924789780,28361193263287910), (126348674803678206,-52789603360977426), (-150261852398002083,65397408281800985), (133961889077574245,-60666445213614120), (-95498533531549142,44954488274586607), (56705317524826972,-27719919674760684), (-28846769544188986,14630745577777378), (12834300531810036,-6748014499977300), (-5073281779321867,2763012484055997), (1804029017561941,-1016958479833115), (-582910422080898,339876978547896), (172571653755778,-104006655983282), (-47138371877890,29347109127941), (11950787008832,-7681186190340), (-2826564090082,1874507491130), (626467311491,-428441397496), (-130622373461,92077831436), (25711321491,-18672271944), (-4792524114,3584043581), (848291430,-652981338), (-142941083,113208475), (22982088,-18719975), (-3533008,2958626), (520283,-447781), (-73530,65017), (9982,-9066), (-1308,1217), (157,-158), (-20,26), (-2,-2), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1)]

def poleGridTable (j : ℕ) : GridComplex :=
  gridRowAt poleGridData j

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_000 :
    poleIntNumerator 0 = (485834833391533528,-186387086682919892) := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_000 :
    poleGridRun (poleIntNumerator 0) (156850^0) 0 8 =
      [(19823671875714469,-7605211060061762), (-70793784924789780,28361193263287910), (126348674803678206,-52789603360977426), (-150261852398002083,65397408281800985), (133961889077574245,-60666445213614120), (-95498533531549142,44954488274586607), (56705317524826972,-27719919674760684), (-28846769544188986,14630745577777378)] := by
  rw [pole_numerator_checkpoint_000] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_000 (j : ℕ) (hu : j ≤ 7) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 0 8 (j-0) (by omega)
  have hj : 0+(j-0) = j := by omega
  rw [hj, pole_grid_run_000] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_008 :
    poleIntNumerator 8 = (115226650582981844603596130718264201527276772627115097079808,-60583832129425776944751627422480425803405411281833360965632) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 0) (-148,8288)) (intPairScale ((156850 : ℤ)^1) (gridMul (poleInputGrid 1) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^2) (gridMul (poleInputGrid 2) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^3) (gridMul (poleInputGrid 3) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^4) (gridMul (poleInputGrid 4) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^5) (gridMul (poleInputGrid 5) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^6) (gridMul (poleInputGrid 6) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^7) (gridMul (poleInputGrid 7) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^8) (gridMul (poleInputGrid 8) (4,-224))) = _
  rw [pole_numerator_checkpoint_000] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_008 :
    poleGridRun (poleIntNumerator 8) (156850^8) 8 8 =
      [(12834300531810036,-6748014499977300), (-5073281779321867,2763012484055997), (1804029017561941,-1016958479833115), (-582910422080898,339876978547896), (172571653755778,-104006655983282), (-47138371877890,29347109127941), (11950787008832,-7681186190340), (-2826564090082,1874507491130)] := by
  rw [pole_numerator_checkpoint_008] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_008 (j : ℕ) (hl : 8 ≤ j) (hu : j ≤ 15) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 8 8 (j-8) (by omega)
  have hj : 8+(j-8) = j := by omega
  rw [hj, pole_grid_run_008] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_016 :
    poleIntNumerator 16 = (2060417986475568494247047672283397501796751778633507886082211197865936599930835909220916127858688,-1409121186942606374976281694633556705152623890666792392180908962735450565686968828874687201411072) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 8) (-148,8288)) (intPairScale ((156850 : ℤ)^9) (gridMul (poleInputGrid 9) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^10) (gridMul (poleInputGrid 10) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^11) (gridMul (poleInputGrid 11) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^12) (gridMul (poleInputGrid 12) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^13) (gridMul (poleInputGrid 13) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^14) (gridMul (poleInputGrid 14) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^15) (gridMul (poleInputGrid 15) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^16) (gridMul (poleInputGrid 16) (4,-224))) = _
  rw [pole_numerator_checkpoint_008] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_016 :
    poleGridRun (poleIntNumerator 16) (156850^16) 16 8 =
      [(626467311491,-428441397496), (-130622373461,92077831436), (25711321491,-18672271944), (-4792524114,3584043581), (848291430,-652981338), (-142941083,113208475), (22982088,-18719975), (-3533008,2958626)] := by
  rw [pole_numerator_checkpoint_016] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_016 (j : ℕ) (hl : 16 ≤ j) (hu : j ≤ 23) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 16 8 (j-16) (by omega)
  have hj : 16+(j-16) = j := by omega
  rw [hj, pole_grid_run_016] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_024 :
    poleIntNumerator 24 = (626863785788888966312289898755951859465042453653232168848389690538117725595571478273341741497793805577837696682102284394625885011968,-539508810494340211796544624911158702586316876774022029010647716152271281688563279164954535183682195444269063354619722160988814835712) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 16) (-148,8288)) (intPairScale ((156850 : ℤ)^17) (gridMul (poleInputGrid 17) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^18) (gridMul (poleInputGrid 18) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^19) (gridMul (poleInputGrid 19) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^20) (gridMul (poleInputGrid 20) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^21) (gridMul (poleInputGrid 21) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^22) (gridMul (poleInputGrid 22) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^23) (gridMul (poleInputGrid 23) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^24) (gridMul (poleInputGrid 24) (4,-224))) = _
  rw [pole_numerator_checkpoint_016] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_024 :
    poleGridRun (poleIntNumerator 24) (156850^24) 24 8 =
      [(520283,-447781), (-73530,65017), (9982,-9066), (-1308,1217), (157,-158), (-20,26), (-2,-2), (0,-1)] := by
  rw [pole_numerator_checkpoint_024] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_024 (j : ℕ) (hl : 24 ≤ j) (hu : j ≤ 31) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 24 8 (j-24) (by omega)
  have hj : 24+(j-24) = j := by omega
  rw [hj, pole_grid_run_024] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_032 :
    poleIntNumerator 32 = (1641587417294754266606306708142303824989952976001408757851460114725929490077806316499697062516359952086348781170940058827839195095914104190939033187254390583510171648,1364331154710944345409359382551456987556917484255449144648666595248556834585506680107505601720667494238089866458336993856084907688594069482187218437220288370151784448) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 24) (-148,8288)) (intPairScale ((156850 : ℤ)^25) (gridMul (poleInputGrid 25) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^26) (gridMul (poleInputGrid 26) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^27) (gridMul (poleInputGrid 27) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^28) (gridMul (poleInputGrid 28) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^29) (gridMul (poleInputGrid 29) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^30) (gridMul (poleInputGrid 30) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^31) (gridMul (poleInputGrid 31) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^32) (gridMul (poleInputGrid 32) (4,-224))) = _
  rw [pole_numerator_checkpoint_024] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_032 :
    poleGridRun (poleIntNumerator 32) (156850^32) 32 8 =
      [(0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1)] := by
  rw [pole_numerator_checkpoint_032] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_032 (j : ℕ) (hl : 32 ≤ j) (hu : j ≤ 39) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 32 8 (j-32) (by omega)
  have hj : 32+(j-32) = j := by omega
  rw [hj, pole_grid_run_032] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_040 :
    poleIntNumerator 40 = (31892182682977405305290744635293179238167436781573973121711670571466394034468877727732954574410833682724997630044594296909478321529773408596451994517930472328960038931969282863762884267409017929728,35313583556269185613749349067551501661904196746789702308050041626389173041304077714560496251453708229388428886514198303803149113417244045923921307189388148801046095086634842213213969551216930193408) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 32) (-148,8288)) (intPairScale ((156850 : ℤ)^33) (gridMul (poleInputGrid 33) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^34) (gridMul (poleInputGrid 34) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^35) (gridMul (poleInputGrid 35) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^36) (gridMul (poleInputGrid 36) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^37) (gridMul (poleInputGrid 37) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^38) (gridMul (poleInputGrid 38) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^39) (gridMul (poleInputGrid 39) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^40) (gridMul (poleInputGrid 40) (4,-224))) = _
  rw [pole_numerator_checkpoint_032] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_040 :
    poleGridRun (poleIntNumerator 40) (156850^40) 40 8 =
      [(0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1)] := by
  rw [pole_numerator_checkpoint_040] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_040 (j : ℕ) (hl : 40 ≤ j) (hu : j ≤ 47) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 40 8 (j-40) (by omega)
  have hj : 40+(j-40) = j := by omega
  rw [hj, pole_grid_run_040] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_048 :
    poleIntNumerator 48 = (591638994135656204020380007035588302470972569162724289016685961886818195944748109181091097887526414586247286398945584724585521279306652789086814736517793360693471192041933301225073679522203141186350479188999540418032754604638208,880405751571146908561150352068805259485288540948361168850600975387405235859125234126731332241570159308120516779699403945036943924254538836072341111150548436926222527533968224401706507901581742575644195224908012406289139832455168) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 40) (-148,8288)) (intPairScale ((156850 : ℤ)^41) (gridMul (poleInputGrid 41) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^42) (gridMul (poleInputGrid 42) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^43) (gridMul (poleInputGrid 43) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^44) (gridMul (poleInputGrid 44) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^45) (gridMul (poleInputGrid 45) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^46) (gridMul (poleInputGrid 46) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^47) (gridMul (poleInputGrid 47) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^48) (gridMul (poleInputGrid 48) (4,-224))) = _
  rw [pole_numerator_checkpoint_040] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_048 :
    poleGridRun (poleIntNumerator 48) (156850^48) 48 8 =
      [(0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1)] := by
  rw [pole_numerator_checkpoint_048] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_048 (j : ℕ) (hl : 48 ≤ j) (hu : j ≤ 55) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 48 8 (j-48) (by omega)
  have hj : 48+(j-48) = j := by omega
  rw [hj, pole_grid_run_048] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_056 :
    poleIntNumerator 56 = (10260665855719435471050013206999207112171001180869184126271004415844541261412147705321917283678347254375317987868027878486367117411081816452673856261214831931340863563311792468822857347301597632415001418110750122903346086972486002322547602815091287868821209088,21303774416962013893702471999276567536720567531696828021149818370859086574196974070791128193825224907560671870013745376970399124986477018891737471509957887192689395390314176006896579079009525047282008570445130528269891885053306328277285615107501022391700553728) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 48) (-148,8288)) (intPairScale ((156850 : ℤ)^49) (gridMul (poleInputGrid 49) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^50) (gridMul (poleInputGrid 50) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^51) (gridMul (poleInputGrid 51) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^52) (gridMul (poleInputGrid 52) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^53) (gridMul (poleInputGrid 53) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^54) (gridMul (poleInputGrid 54) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^55) (gridMul (poleInputGrid 55) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^56) (gridMul (poleInputGrid 56) (4,-224))) = _
  rw [pole_numerator_checkpoint_048] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_056 :
    poleGridRun (poleIntNumerator 56) (156850^56) 56 8 =
      [(0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1)] := by
  rw [pole_numerator_checkpoint_056] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_056 (j : ℕ) (hl : 56 ≤ j) (hu : j ≤ 63) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 56 8 (j-56) (by omega)
  have hj : 56+(j-56) = j := by omega
  rw [hj, pole_grid_run_056] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_064 :
    poleIntNumerator 64 = (158796516959697917253637590532761433556775770672863384933830274183558198113500678844383150254215209979492663774358666838723821629764604514930557637548269152674819415622527658695556624136424294250559591795920399934430353390589752507586994883490329495648322260464569457394974443711767529914368,502631600693943447636339373077502108357995756485902166803488461353886802894102039502525687251553209926009842210833878908736118487690821180103955195246156919967771253903776186830484622121091631591705360585722386573399811133951254145909224532163530072984305106436965128526791189800748043993088) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 56) (-148,8288)) (intPairScale ((156850 : ℤ)^57) (gridMul (poleInputGrid 57) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^58) (gridMul (poleInputGrid 58) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^59) (gridMul (poleInputGrid 59) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^60) (gridMul (poleInputGrid 60) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^61) (gridMul (poleInputGrid 61) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^62) (gridMul (poleInputGrid 62) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^63) (gridMul (poleInputGrid 63) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^64) (gridMul (poleInputGrid 64) (4,-224))) = _
  rw [pole_numerator_checkpoint_056] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_064 :
    poleGridRun (poleIntNumerator 64) (156850^64) 64 8 =
      [(0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1)] := by
  rw [pole_numerator_checkpoint_064] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_064 (j : ℕ) (hl : 64 ≤ j) (hu : j ≤ 71) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 64 8 (j-64) (by omega)
  have hj : 64+(j-64) = j := by omega
  rw [hj, pole_grid_run_064] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_072 :
    poleIntNumerator 72 = (1908792824938790938607793856764671844262123951010992616084920907009530436470281162678105882424885673063802852958768681817979464260363718885730675485298914257488665614594723517635529434432787968460029389396279559549892486825929316667245356013726879477252267423976995952996934370168472744322528782657396248425224863165186048,11594549996053702239515865885126877398676991533213579907310621515189514861290521384503624374521549871505777426647956221597349902201906903346014210247298030912153883894446303598580740522633957149319223061050052464500666114290494333244254644984065842244280117094239571284879659805831663138230169115011064727264148896505397248) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 64) (-148,8288)) (intPairScale ((156850 : ℤ)^65) (gridMul (poleInputGrid 65) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^66) (gridMul (poleInputGrid 66) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^67) (gridMul (poleInputGrid 67) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^68) (gridMul (poleInputGrid 68) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^69) (gridMul (poleInputGrid 69) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^70) (gridMul (poleInputGrid 70) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^71) (gridMul (poleInputGrid 71) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^72) (gridMul (poleInputGrid 72) (4,-224))) = _
  rw [pole_numerator_checkpoint_064] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_072 :
    poleGridRun (poleIntNumerator 72) (156850^72) 72 8 =
      [(0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1)] := by
  rw [pole_numerator_checkpoint_072] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_072 (j : ℕ) (hl : 72 ≤ j) (hu : j ≤ 79) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 72 8 (j-72) (by omega)
  have hj : 72+(j-72) = j := by omega
  rw [hj, pole_grid_run_072] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_080 :
    poleIntNumerator 80 = (5323155455829950933149247066760466079966013927846708044857869635168401339561855755501953564484741867066245042462104356252809708455791185110486567862704160316495336321074242038096088014197590554401368312696280304490329413320328219452966477555841203476063279443932327000423590889532595382957086757719245845900017219562749695883190088619884672889418416128,261892403753232762440470521072933324933405614885517756909120086156793450083682327648795533102577551549089890833917234461454703815341053943803289740984181291286527047404247042465690091974794336081361049749687380517388647316554337698836042915083279717640165192500216812552798100731880719555917647833135588154958803858950012168652746390326080312313494110208) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 72) (-148,8288)) (intPairScale ((156850 : ℤ)^73) (gridMul (poleInputGrid 73) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^74) (gridMul (poleInputGrid 74) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^75) (gridMul (poleInputGrid 75) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^76) (gridMul (poleInputGrid 76) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^77) (gridMul (poleInputGrid 77) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^78) (gridMul (poleInputGrid 78) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^79) (gridMul (poleInputGrid 79) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^80) (gridMul (poleInputGrid 80) (4,-224))) = _
  rw [pole_numerator_checkpoint_072] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_080 :
    poleGridRun (poleIntNumerator 80) (156850^80) 80 8 =
      [(0,0), (-1,0), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0)] := by
  rw [pole_numerator_checkpoint_080] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_080 (j : ℕ) (hl : 80 ≤ j) (hu : j ≤ 87) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 80 8 (j-80) (by omega)
  have hj : 80+(j-80) = j := by omega
  rw [hj, pole_grid_run_080] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_088 :
    poleIntNumerator 88 = (-713642744147801604687862869700749631072091071918352265988689101054369789566722944243017550170825750223499183781745621705252080716754446061482026006488098855585189768067436573210943268920564466625196167617410992601038389254451063232490452779536665871260657150058208884886287992642091425107729525913951598606205881421923275432226493868038741321101130604598492370984063087254287933243392,5795576286523536525574105534725939994411839644829496478145348691133811356808294507451535688543870343706432282260274966153245450882627427616578381054914353563113799899808393685177978401269186969456566359574701005398939766022967468424525935748315115906294534820942329338902529158702421139450222270903832410812081792997498543173454125525566703322509981812430866187971332746860739027795968) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 80) (-148,8288)) (intPairScale ((156850 : ℤ)^81) (gridMul (poleInputGrid 81) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^82) (gridMul (poleInputGrid 82) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^83) (gridMul (poleInputGrid 83) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^84) (gridMul (poleInputGrid 84) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^85) (gridMul (poleInputGrid 85) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^86) (gridMul (poleInputGrid 86) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^87) (gridMul (poleInputGrid 87) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^88) (gridMul (poleInputGrid 88) (4,-224))) = _
  rw [pole_numerator_checkpoint_080] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_088 :
    poleGridRun (poleIntNumerator 88) (156850^88) 88 8 =
      [(-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0)] := by
  rw [pole_numerator_checkpoint_088] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_088 (j : ℕ) (hl : 88 ≤ j) (hu : j ≤ 95) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 88 8 (j-88) (by omega)
  have hj : 88+(j-88) = j := by omega
  rw [hj, pole_grid_run_088] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_096 :
    poleIntNumerator 96 = (-34138491972572429308506872261221016990758273902555760161550477928436102258368142831311366201391497509515997207149644219155353063252210083955035947437110141735247741805637404117771265459674001308776661465194891966394108987359941636606385737799272773227463170179272677872846478678360393057793398851891888364740450600689253907920687110773798710285820481715258105898615114145823314763424024438525801459176528821734080512,125615304435631041363755018809382915571629415088816586978524907879498862884061562920949890200774655727467698056045547202848584714647004791086731266476529771008595596183674911682866924311327112354016602682000451359340770597296475000045958560241882579952114271882267576552829612198561476149336791560015713231557987190616655643194935942620972266995424400452434403802200197452120084316972252261252849010024806572022038528) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 88) (-148,8288)) (intPairScale ((156850 : ℤ)^89) (gridMul (poleInputGrid 89) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^90) (gridMul (poleInputGrid 90) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^91) (gridMul (poleInputGrid 91) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^92) (gridMul (poleInputGrid 92) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^93) (gridMul (poleInputGrid 93) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^94) (gridMul (poleInputGrid 94) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^95) (gridMul (poleInputGrid 95) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^96) (gridMul (poleInputGrid 96) (4,-224))) = _
  rw [pole_numerator_checkpoint_088] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_096 :
    poleGridRun (poleIntNumerator 96) (156850^96) 96 8 =
      [(-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0)] := by
  rw [pole_numerator_checkpoint_096] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_096 (j : ℕ) (hl : 96 ≤ j) (hu : j ≤ 103) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 96 8 (j-96) (by omega)
  have hj : 96+(j-96) = j := by omega
  rw [hj, pole_grid_run_096] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_104 :
    poleIntNumerator 104 = (-1151901542251482376373266390904566961408893273906687273693781131630542056522728226911129011448448413530695323370102950623924003773314693786626084324574920330447908653802758481386401094812060796212690967610341086779550951898250439990953735381354089352306711741982905349468862253326653326682392981103315081975142530643456280603369955094556522573106720239105957858669192131603702450817807289616113680440810665298026781399063643329120517868233773023232,2663378668276394435337718263395000505923696795689593426361644225430345577249170183385307956121635559195714808121173547128449847102772601802912894865669952610336706695266436980845615105001211642339114243616161188155897133007945365508300517258434097518196276863623608150589101739610069189228233871515370933402678085035253574884698443240824250494506883243603625801298747651500359538415135597682406024392636097375977294953459125282084903468455467941888) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 96) (-148,8288)) (intPairScale ((156850 : ℤ)^97) (gridMul (poleInputGrid 97) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^98) (gridMul (poleInputGrid 98) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^99) (gridMul (poleInputGrid 99) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^100) (gridMul (poleInputGrid 100) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^101) (gridMul (poleInputGrid 101) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^102) (gridMul (poleInputGrid 102) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^103) (gridMul (poleInputGrid 103) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^104) (gridMul (poleInputGrid 104) (4,-224))) = _
  rw [pole_numerator_checkpoint_096] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_104 :
    poleGridRun (poleIntNumerator 104) (156850^104) 104 8 =
      [(-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0)] := by
  rw [pole_numerator_checkpoint_104] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_104 (j : ℕ) (hl : 104 ≤ j) (hu : j ≤ 111) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 104 8 (j-104) (by omega)
  have hj : 104+(j-104) = j := by omega
  rw [hj, pole_grid_run_104] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_112 :
    poleIntNumerator 112 = (-33868890630578606272181462072372577221220535578269739732257113517301640135843407624418569366482576664812001448542800284939818637525514212117509950566799477625028315767804366110239151197184590975469454270631418834287871353264293022031851931125083511166545992842517567927275707930682271055511837632810605914229951827079111155552362531836057820835899210338338504215783479359361740017203151117042789361792310719597779586744594971104175482917557470174081527702029984233841105202839552,55112246470316488376599463172675562632255880380977751149243099331744695615933995764240041004754982773774814843789210348301706481594280397850602419658858587670682043873032881277451458012797626773198719258462405612022423342985697725005467330868086228054963443127047151059457346984851834412022204232239753762527635962027275776641540934392262402545129755768495292090467056615014473417150518784989192859259494175782273161932270318222269789561548925603354250649598683647330084137730048) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 104) (-148,8288)) (intPairScale ((156850 : ℤ)^105) (gridMul (poleInputGrid 105) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^106) (gridMul (poleInputGrid 106) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^107) (gridMul (poleInputGrid 107) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^108) (gridMul (poleInputGrid 108) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^109) (gridMul (poleInputGrid 109) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^110) (gridMul (poleInputGrid 110) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^111) (gridMul (poleInputGrid 111) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^112) (gridMul (poleInputGrid 112) (4,-224))) = _
  rw [pole_numerator_checkpoint_104] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_112 :
    poleGridRun (poleIntNumerator 112) (156850^112) 112 8 =
      [(-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0)] := by
  rw [pole_numerator_checkpoint_112] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_112 (j : ℕ) (hl : 112 ≤ j) (hu : j ≤ 119) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 112 8 (j-112) (by omega)
  have hj : 112+(j-112) = j := by omega
  rw [hj, pole_grid_run_112] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_120 :
    poleIntNumerator 120 = (-922215831263283516923845324407466860143819531722478800043222920785178177425084296744345150149892653443915190090259594698412671490287877634435923837694042713466622420234175492183634932524271466536960262041918805877031442834042929027872117655228575735247195051329920036395329465350212835912095705963934898100786557011722797557427757927972028831477240465816534631041586799074304052923713792387954803656001223789778517822592269348214433584255833220101706183489559638368294762521066466499557357796979013021935337472,1108576798315530246424251538025447303581485096424595622053730037089271370298311632493765597162372582554218306001334419414668819963272471198303606482013150887588747972869832689861277454027431820446213038364429467749073817015095269387531886510141134334303749997694729470924946541192900619419603319139027610981816030646385295759265274561629797865220636444298026477871674456895756157899232067620687606717741831545966877798487069948309772880733971778052828439238036552239330013721592600286935153476980067326658347008) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 112) (-148,8288)) (intPairScale ((156850 : ℤ)^113) (gridMul (poleInputGrid 113) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^114) (gridMul (poleInputGrid 114) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^115) (gridMul (poleInputGrid 115) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^116) (gridMul (poleInputGrid 116) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^117) (gridMul (poleInputGrid 117) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^118) (gridMul (poleInputGrid 118) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^119) (gridMul (poleInputGrid 119) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^120) (gridMul (poleInputGrid 120) (4,-224))) = _
  rw [pole_numerator_checkpoint_112] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_120 :
    poleGridRun (poleIntNumerator 120) (156850^120) 120 8 =
      [(-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0)] := by
  rw [pole_numerator_checkpoint_120] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_120 (j : ℕ) (hl : 120 ≤ j) (hu : j ≤ 127) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 120 8 (j-120) (by omega)
  have hj : 120+(j-120) = j := by omega
  rw [hj, pole_grid_run_120] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_128 :
    poleIntNumerator 128 = (-23866787187737842056505095126947399342573492411673893760848978800668114357353894595731571112436930855847716441258011714928593983504460591766821037160804665261206325153000078980229458174864808414720300617681397440634291142271625271409376717663375552031237752909973841511485821510655224939363202325077975485729344712402409661441612464625634366346142091686019008059440233051451182154771916298678728697136875609112755930604940614996217378986852708402079402762806097794021759222339517694419264574019897741452735132548111294600456509783496292564992,21534271587620427200326680733911247785301989805452223569423486932837692697846164452639835580944360979828599151607920725011646803655434461687972290856985391846214764713469099571119880866070187545135194514343553508378588175147741625776310969022916824104318363760756876601948667317458217768489859184008448507652301628369871685887361221095356364686153560740670671376524944216728264109386139166414417244445680656409010532911613850629116614984181999852701634897107588726953896584065713114193245370665934141874513410243693396958144766953988993056768) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 120) (-148,8288)) (intPairScale ((156850 : ℤ)^121) (gridMul (poleInputGrid 121) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^122) (gridMul (poleInputGrid 122) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^123) (gridMul (poleInputGrid 123) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^124) (gridMul (poleInputGrid 124) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^125) (gridMul (poleInputGrid 125) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^126) (gridMul (poleInputGrid 126) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^127) (gridMul (poleInputGrid 127) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^128) (gridMul (poleInputGrid 128) (4,-224))) = _
  rw [pole_numerator_checkpoint_120] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_128 :
    poleGridRun (poleIntNumerator 128) (156850^128) 128 8 =
      [(-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0)] := by
  rw [pole_numerator_checkpoint_128] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_128 (j : ℕ) (hl : 128 ≤ j) (hu : j ≤ 135) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 128 8 (j-128) (by omega)
  have hj : 128+(j-128) = j := by omega
  rw [hj, pole_grid_run_128] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_136 :
    poleIntNumerator 136 = (-594960812758435153501623958851878777179549672914349172238324936218243188736993687013532976794890788364312682118601249179426697800507706357681395206022742896525252337324437067165998642934725415376947093851507198057892357907159670563035853927631049934924453499938676786489266923078633656684559674865736169872059433263109147705593517180596476144873916186729611798642958590520476986081511136672020734505170760536146691329036728191264648973485297673685851108791774520749603814609445518064634357838392634362296900560395286825416470809266395978969183965571017005278962384594010112,399416263559306716680249452890501395621636044871971091912091566431752159432647664821498706259636215120732436830509768032148222430934103418200944794680993079528325130430450073571478917823898996379889239736067158919539513600369977301272870848843584233288672214631795745443527534959005623800643840424547701308391578491654569276895666154996921938157252170919256779528147450759467463817888213100269959136189150049353973684340019758185818410998566743335013067173886189720372554051843323833566913230748462827643740940849957418815340612736636979115538820057624011624905237571043328) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 128) (-148,8288)) (intPairScale ((156850 : ℤ)^129) (gridMul (poleInputGrid 129) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^130) (gridMul (poleInputGrid 130) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^131) (gridMul (poleInputGrid 131) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^132) (gridMul (poleInputGrid 132) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^133) (gridMul (poleInputGrid 133) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^134) (gridMul (poleInputGrid 134) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^135) (gridMul (poleInputGrid 135) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^136) (gridMul (poleInputGrid 136) (4,-224))) = _
  rw [pole_numerator_checkpoint_128] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_136 :
    poleGridRun (poleIntNumerator 136) (156850^136) 136 8 =
      [(-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0)] := by
  rw [pole_numerator_checkpoint_136] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_136 (j : ℕ) (hl : 136 ≤ j) (hu : j ≤ 143) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 136 8 (j-136) (by omega)
  have hj : 136+(j-136) = j := by omega
  rw [hj, pole_grid_run_136] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_144 :
    poleIntNumerator 144 = (-14395395148185126673158884163429247280439575416206478375391018516939164208997182663749888088537251261208382146318034695565767239405420773672727299471141902221739400216014817816290401030566834847565426491642065482682036944186316226235171167867607928239343143928275227151605738606981265435591594917917653595496705083523376532620402744359723072133246382359101944343245420772756968971107984175820320347825331319724487601609064654371345859855761654512988145761553031135020614178119522922195226461780467250768470557544845833035946947759628145164337051341884739650660711457468811434939734662484562270870759800832,6925092160923510901412094122139957751944389358093548475889458034366644968316482545278223058876873014008433070990629425925156272428208518228567799639059412728214377970880746862366056810269749167664423260164966380331341698260166545305329468127162260072739192698663670221873356204224253547061003096053513264135685743434424546615450530745272072433743395494978007440290621074604221047900190416051076343416533250173285672545076318427057437936184227310556500142937518154255926706197931739572330660058689457118086458757002235358445328326184179759649435166137044388595788458811959888083433220155694453527505010688) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 136) (-148,8288)) (intPairScale ((156850 : ℤ)^137) (gridMul (poleInputGrid 137) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^138) (gridMul (poleInputGrid 138) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^139) (gridMul (poleInputGrid 139) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^140) (gridMul (poleInputGrid 140) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^141) (gridMul (poleInputGrid 141) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^142) (gridMul (poleInputGrid 142) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^143) (gridMul (poleInputGrid 143) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^144) (gridMul (poleInputGrid 144) (4,-224))) = _
  rw [pole_numerator_checkpoint_136] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_144 :
    poleGridRun (poleIntNumerator 144) (156850^144) 144 8 =
      [(-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0)] := by
  rw [pole_numerator_checkpoint_144] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_144 (j : ℕ) (hl : 144 ≤ j) (hu : j ≤ 151) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 144 8 (j-144) (by omega)
  have hj : 144+(j-144) = j := by omega
  rw [hj, pole_grid_run_144] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_152 :
    poleIntNumerator 152 = (-339612252282148326788675035783910182675042142313676516287705162757683625224127541960274315845741316940673098979162888404157657743110549634583102956681198925444152036912419666259820553190084104472194006015458344209479035070006786611888092333885974351408980557456655851309154936232755115006953905427522234577963015730549613418888575574924482614990465069951533689283327622069829566794484555319040317188686782371734636484382021041958517853216120301238936039654250067763802466204807043324223487056838943130604741480924740644403869578332413089530694765846951070359685359381366216275442820047052489978096740977641366066003389873733948409905152,107120028674168225970867742775721197921644025771929765590222199847050286685542928255804388071588174333102489710171424712023633942872357924654457090555982794632830182154610697462249382743418743668351010668757441258917755901053444697380373047783293000934457827143877037283063655738311597117255299001310208438957488736981839349043891765257210459961958867290519894884196296752065386713417746217602910984959430952312462410156328181291594575792201024821772197075268115326312151213117628653891920370608726435934559220187312482284228751085216462119764792256151603824212484803222737678817402556504184344149419096487194495201287946180924536782848) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 144) (-148,8288)) (intPairScale ((156850 : ℤ)^145) (gridMul (poleInputGrid 145) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^146) (gridMul (poleInputGrid 146) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^147) (gridMul (poleInputGrid 147) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^148) (gridMul (poleInputGrid 148) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^149) (gridMul (poleInputGrid 149) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^150) (gridMul (poleInputGrid 150) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^151) (gridMul (poleInputGrid 151) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^152) (gridMul (poleInputGrid 152) (4,-224))) = _
  rw [pole_numerator_checkpoint_144] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_152 :
    poleGridRun (poleIntNumerator 152) (156850^152) 152 8 =
      [(-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0)] := by
  rw [pole_numerator_checkpoint_152] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_152 (j : ℕ) (hl : 152 ≤ j) (hu : j ≤ 159) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 152 8 (j-152) (by omega)
  have hj : 152+(j-152) = j := by omega
  rw [hj, pole_grid_run_152] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_160 :
    poleIntNumerator 160 = (-7833518809095662346926745866119675047311835217149215633461174506921015630527401741064996452565715375080102431484394643341374428041031751731013358707140973024297480369896570078111868201352634911190768100355555395706794602263293897093568672821896687554300839654147479965619688667811417397589328960407568511081549644335724759797811094638400010394704427695826595670781370175088508722751021095372375254910403663653133442692280990754054109444203185979348243610071056444527166180825568723343929156595051856547222719563305711113875917154100310012556686063077164416274495562578252188197551283438803131128053524073790224709231247700093682762203629990928563124347781868339331072,1285877082029500287945271391145088249458854061344289151240261537440525357500946109325507601303856132045422002990990389601757718908269843097458514615997661805841013059747864913336813632457975410482223592114511795847621720778144151915775346794815869544499404279729798055260392897460895113899311808584511148618378627285808595016065621492252510861379114884535087264781167936900009697297000295998834033793900323493396175690564347765262373485360301309441373037067921438039820639848487847318942728761516500949357795030324161399475829205632528716425306620852911766495563751494719867534355870110905326879941140707219239868532181496443566969841658431107161343169702448550903808) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 152) (-148,8288)) (intPairScale ((156850 : ℤ)^153) (gridMul (poleInputGrid 153) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^154) (gridMul (poleInputGrid 154) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^155) (gridMul (poleInputGrid 155) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^156) (gridMul (poleInputGrid 156) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^157) (gridMul (poleInputGrid 157) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^158) (gridMul (poleInputGrid 158) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^159) (gridMul (poleInputGrid 159) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^160) (gridMul (poleInputGrid 160) (4,-224))) = _
  rw [pole_numerator_checkpoint_152] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_160 :
    poleGridRun (poleIntNumerator 160) (156850^160) 160 8 =
      [(-1,0), (-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0)] := by
  rw [pole_numerator_checkpoint_160] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_160 (j : ℕ) (hl : 160 ≤ j) (hu : j ≤ 167) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 160 8 (j-160) (by omega)
  have hj : 160+(j-160) = j := by omega
  rw [hj, pole_grid_run_160] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_168 :
    poleIntNumerator 168 = (-176928069608894636353862347402341595996749184727273246912412953379456026099993968448875835174337866888657200681659497007962797053972403087045247126635698172770410633258833992622902081117799181054479214815836547160166272974808818551905373935912132338880758292372610312522391968409078692629498348387757618060621993533313181000863437973633350343645934982019147136137097413377435580930815529391821184974672039118933425714218132463824291735272793760475285799764628718865773513156024237226295179253212885482520153874090626655832608223225815427230187331620018411723346957875135837783175051891143083960383898125169621371038627360664316863481326363756893607741032821634372716968756932118231379841384649326592,3513844741281071666787291864933744874206500127416548892995798826682139979146015213998991646214822511350427645744377722703967258579472405181331718770504594435416268080517422259565221156441712221014311357393647903097035454007614679237967087687630809774218935017768946994598641244233248467821897912061618661965221589763843801310788413395536186414390625467118010095364178617131495587796970350800555706698548771886609926190938876662468980346444148579539935393073068140090242656083453601476378785414978455426736279533974828391513918747246745120293531424094076349516497198422506202557269187533910925654966623068261464037802620441324808232660960195423225550608389193903475485090621289689829370381696237568) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 160) (-148,8288)) (intPairScale ((156850 : ℤ)^161) (gridMul (poleInputGrid 161) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^162) (gridMul (poleInputGrid 162) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^163) (gridMul (poleInputGrid 163) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^164) (gridMul (poleInputGrid 164) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^165) (gridMul (poleInputGrid 165) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^166) (gridMul (poleInputGrid 166) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^167) (gridMul (poleInputGrid 167) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^168) (gridMul (poleInputGrid 168) (4,-224))) = _
  rw [pole_numerator_checkpoint_160] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_168 :
    poleGridRun (poleIntNumerator 168) (156850^168) 168 8 =
      [(-1,0), (-1,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0)] := by
  rw [pole_numerator_checkpoint_168] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_168 (j : ℕ) (hl : 168 ≤ j) (hu : j ≤ 175) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 168 8 (j-168) (by omega)
  have hj : 168+(j-168) = j := by omega
  rw [hj, pole_grid_run_168] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_176 :
    poleIntNumerator 176 = (-3915087533850093308763580449537672027371319371240048295570331718905954857286634885789951729313867573279455092533756211782007646023772179357590953775141279178611645751318078973153113193324205397282003335816941658990312405866159306712595722312760003173719111768263325817286403788571301346481748410049867889833767424181233083788350529955966111387660633729582447479889329522584333583347204455849681408201844077840002125877252340552919199618164933918859531252498739484103956720171682057826818998068207957449169259966013694644648539318250293739999459798001594909986564104340373018044279800171481845636281231779018155949681593280200184186337103457758963968901551807021608248190558979389242227593619342817516749402991345555162791214579712,-483936515931391605036675329122178880968907719603039834601810252724354594026744817741002674055268405402054299213884263756979624344463618743705406279700501516703615772154767827745178969096248575121071854232897030602195060818311011486073961159294937706586615329966419467315730953966610463152432401733126914747837503450757715946865032354252890566076944503383778738134709735248595128161287708556605782461229476739831328708044834550979341340653579867891921948194141376422547154417409215572576663667251221172087278586444208309716095843454302902611997636786906793734206659943055027122732058746702673712349929276074999709531791285718531258703193612891936389026240139955535375065026134603636616117803964265725268663597821063141344644431872) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 168) (-148,8288)) (intPairScale ((156850 : ℤ)^169) (gridMul (poleInputGrid 169) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^170) (gridMul (poleInputGrid 170) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^171) (gridMul (poleInputGrid 171) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^172) (gridMul (poleInputGrid 172) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^173) (gridMul (poleInputGrid 173) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^174) (gridMul (poleInputGrid 174) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^175) (gridMul (poleInputGrid 175) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^176) (gridMul (poleInputGrid 176) (4,-224))) = _
  rw [pole_numerator_checkpoint_168] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_176 :
    poleGridRun (poleIntNumerator 176) (156850^176) 176 8 =
      [(-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0)] := by
  rw [pole_numerator_checkpoint_176] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_176 (j : ℕ) (hl : 176 ≤ j) (hu : j ≤ 183) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 176 8 (j-176) (by omega)
  have hj : 176+(j-176) = j := by omega
  rw [hj, pole_grid_run_176] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_184 :
    poleIntNumerator 184 = (-84851079141615908730241930948438322154009209182891578330343902324957328619512634487736537971986431707460099432837468432118653939090927700757643768882743674230168780042536353696438093465144388799934287147324050998345219732240696929738800809451702352305496574299553484351068781695044225457120965994988491786427623183536128219627404426232106692998296885906385904455122348110724625609349724932432463243286530213601916955976227685853949905496697215259421629269502711930840239488311842334709648432283397769705877872413425042841264274525381967755602255508109926508543015315321205155518848251505427982168575489947995844843629170617969061121308623480515187488247516030183997354732766022639875794649871323685487750145311160196451517198472589600874028177728273450566418432,-23102389398499266943513423203632930401817430413350725125444774330194056640177644480257666690500222731347454335402561396703731245778997046352987504505045657969556797759964756857039445425544502009766841834951931774978512661497722190331166218098409785094561045696753541158731344481693840452355451160858052851471439153468540378534849234297165926702133712011421130025254031458571749719260979196838093574718055852876114682607111623589996396553313832670758922089505181234379546463520622785857728824204042425358988349114705620085888691138673435530439230640854191201938715449103480837717357333318385605463008235921202822673316453921902102542142509189026704709806183270058091330740042829148468228512698546544146750468075298621034357641255213579307277484449462862596800512) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 176) (-148,8288)) (intPairScale ((156850 : ℤ)^177) (gridMul (poleInputGrid 177) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^178) (gridMul (poleInputGrid 178) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^179) (gridMul (poleInputGrid 179) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^180) (gridMul (poleInputGrid 180) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^181) (gridMul (poleInputGrid 181) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^182) (gridMul (poleInputGrid 182) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^183) (gridMul (poleInputGrid 183) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^184) (gridMul (poleInputGrid 184) (4,-224))) = _
  rw [pole_numerator_checkpoint_176] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_184 :
    poleGridRun (poleIntNumerator 184) (156850^184) 184 8 =
      [(-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0)] := by
  rw [pole_numerator_checkpoint_184] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_184 (j : ℕ) (hl : 184 ≤ j) (hu : j ≤ 191) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 184 8 (j-184) (by omega)
  have hj : 184+(j-184) = j := by omega
  rw [hj, pole_grid_run_184] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_192 :
    poleIntNumerator 192 = (-1798934087832403486687233085540216792461586021178007904840063892837492608115586857490056735480187195325495628610651741263703346000107045607777383919392025318411449808130768732321744766155151551215097125291455763300295700277257497164006611631784391823720962984910092805834434375130858054947326894348857566262824016858989233381778118400606646728308692723535619609894598373117361196024957091555682004185127320637224869462237080148499406249619623395340129608829033318917348418600384629273657638373732064294862403299141051362754140883597488799270886869477851549094270052772551583004207998095413607490450396451331673681159568194107707199401483121396468773274624874823969066168156015763631984933328624660276033191639562826075915969570160505193887469934335050615125874491325040743718780503339672010752,-779026119135023960823823552064684999961652746819035934509790433531163696388806037056622701229103049729223540674004438832743094065012918799284900191320659901771349034217395982175691236185332541562117617342734661023388879789108478739917657219124820981937777834571804772600869455142430280262931132764891791848572195618590843398102094914996846525789307211013145942244212902831104876242268789025342307717728911893326447348677137680480731128956867515393706108276655052061184490031368193388156252384658339674948331790938498296714088014737312725809806634594183120599990685194735096920880907731893916196815059522674303690008126686845167412783335875180664111313311922058856984637285014860105729751460586730252071163622746794922038826845032704823355010418832445485282684982165837272192358704035609444352) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 184) (-148,8288)) (intPairScale ((156850 : ℤ)^185) (gridMul (poleInputGrid 185) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^186) (gridMul (poleInputGrid 186) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^187) (gridMul (poleInputGrid 187) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^188) (gridMul (poleInputGrid 188) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^189) (gridMul (poleInputGrid 189) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^190) (gridMul (poleInputGrid 190) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^191) (gridMul (poleInputGrid 191) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^192) (gridMul (poleInputGrid 192) (4,-224))) = _
  rw [pole_numerator_checkpoint_184] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_192 :
    poleGridRun (poleIntNumerator 192) (156850^192) 192 8 =
      [(-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0)] := by
  rw [pole_numerator_checkpoint_192] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_192 (j : ℕ) (hl : 192 ≤ j) (hu : j ≤ 199) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 192 8 (j-192) (by omega)
  have hj : 192+(j-192) = j := by omega
  rw [hj, pole_grid_run_192] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_200 :
    poleIntNumerator 200 = (-37221481573697628658737974419160585075405336747516125740024040215668780834970606310389551676410112110550700701749228610943122222920116922497516973702612362491778226022050160829670065973253768627935621846646003750654232359060274766136458987733909004870694791742454239564168623282950839275095717613096221691278773689865701958723867672469052002940446194555751533880291880730061540184430869555614052813874944784133258956250897554722983618002489828808188209212408575055946821322124790930186289714261382223441598934683547795611592329998180341566307131649851039242127064006060371275626339744915176391918484808523998920936382172268320016385934617923065794909140177597185833302520504229997222558491468459578692394141723057333323994794484131575194989151144354196974988410128706843549563569395038772441855668229851558838460431489564672,-22898095585799217839712858488607751366489816067038119629121844100803881651218653028521181923503344080426596850310770984511379128228575092667166724127892696637517630446858104663229555199016154248901076499098271374763638746185111156614824918851910829109166315727135073023929800187765672821215126054210776171057393896235367738708734191953252311084242057161676379059254495444083252902392913221358109980295331394729781621909047198766730730107216421725438783157128388136821200136527150434317681026245713685146699267049768868910352472742795697516860097883237823290575106402380101945457722409818277420595552615238434537987368659872039692724422423816008998417192802579278615456655758983009247421406551343548722241375100659807785920676060673250008455652564383589406963933893337452308263271688717907891165932040938464946629517500219392) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 192) (-148,8288)) (intPairScale ((156850 : ℤ)^193) (gridMul (poleInputGrid 193) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^194) (gridMul (poleInputGrid 194) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^195) (gridMul (poleInputGrid 195) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^196) (gridMul (poleInputGrid 196) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^197) (gridMul (poleInputGrid 197) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^198) (gridMul (poleInputGrid 198) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^199) (gridMul (poleInputGrid 199) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^200) (gridMul (poleInputGrid 200) (4,-224))) = _
  rw [pole_numerator_checkpoint_192] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_200 :
    poleGridRun (poleIntNumerator 200) (156850^200) 200 8 =
      [(-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0)] := by
  rw [pole_numerator_checkpoint_200] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_200 (j : ℕ) (hl : 200 ≤ j) (hu : j ≤ 207) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 200 8 (j-200) (by omega)
  have hj : 200+(j-200) = j := by omega
  rw [hj, pole_grid_run_200] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_208 :
    poleIntNumerator 208 = (-748630292068354665795469607095359885967661768902241158714872066432960049918085253205505334506196928418381202988644047444270741067849606857097730768866465116044852209564654727084114622476015491683000380533192983534638917275579462005237478808197337913809503577686194785044327978172031235043437337311883372608522103978761445804505707097547711350536572778564354107543691956238883647954736220538394113662698685001609738006858773345682927032658181167179836855492463102483639420251331441737606958375057541230815511327563053508765289195949293227782077496081151955812178220771178673539786608200862662637782690249610779957486099310163705701422019183050856967895070827354608968724644250919247173150350717656107663200093308792660002254865941440018785994929327233089279926020201830022645467075859575517726844527505359529583427596901457686794645156577657051657579528192,-623368884011457898534056385103818229393412492914641157164991569821393305013174239740650487345738269300398916765188043276646015342322492026019141611071029464199678206776611167633450781188702889495021831630515976819150400954702578146805583089097408674597161027223578370176462460682787078088968490855813671937197845668453110243647918319627466025192004009570474066156059335760600211387274264259166199554460341341793214528527523396798800302813739584152197944650072251094992265557441326951389638465016713201327003499816990144381135258070888274360621016434436436192321433662767012796195817900954719053354750280522972644277443774641747383135198905030559244808267584102846628986651011322597128776127692471423717020517597837071544155545478657547174315788934461131540947291810304820613351521131276093500290069421993532599328171430561174633129180587781337243694661632) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 200) (-148,8288)) (intPairScale ((156850 : ℤ)^201) (gridMul (poleInputGrid 201) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^202) (gridMul (poleInputGrid 202) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^203) (gridMul (poleInputGrid 203) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^204) (gridMul (poleInputGrid 204) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^205) (gridMul (poleInputGrid 205) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^206) (gridMul (poleInputGrid 206) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^207) (gridMul (poleInputGrid 207) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^208) (gridMul (poleInputGrid 208) (4,-224))) = _
  rw [pole_numerator_checkpoint_200] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_208 :
    poleGridRun (poleIntNumerator 208) (156850^208) 208 8 =
      [(-1,-1), (0,-1), (0,0), (-1,0), (-1,-1), (0,-1), (0,0), (-1,0)] := by
  rw [pole_numerator_checkpoint_208] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_208 (j : ℕ) (hl : 208 ≤ j) (hu : j ≤ 215) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 208 8 (j-208) (by omega)
  have hj : 208+(j-208) = j := by omega
  rw [hj, pole_grid_run_208] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_numerator_checkpoint_216 :
    poleIntNumerator 216 = (-14540385452676963176069497666965784385654647771845599600803512406501514806569126329501301407581668976429109738340767958811273649204581982783674387208781519116746699986076951531755341000753406471652726776744855031580507778115718780085255408743322490272610714897818735580950626271677258254483374047013220717622407796726582994647894027451174155166292417887793655624881969468858480436463364868937533456680131503780148410983682713997311238167656268597622204891905117719597368862089747074000850224046973438619744955650393927205813066406536164393302437950246176690903996566651361908995520589891822495584047477733614560790649695206288345073855751889191406436829968393065701768395090124538277713806245006788265899569130522090123771526799742495364514227322576879000126395755289584135483196182058274733368235347685822171403312905361138212052043752910905376845151305449993469371844934321715451789312,-16130430549066351542842537387597158958507687446857645057467770851391479049312924167702341968248093394766268709562936613268599633194610034871834736014380212723297797963779393685643278134199616628044789831856748666910050626356487856134820337233680107514612842632395867452753684515486870654589824858975109372075992088781581290034908346666549456874716625827645284861830612693615828259343336199784358626411579428470264497410215743771955764325857356572512463076823506611985301899504728504036389358163678959167016335480889308529923777199134434531702092539415376586278214298082719178138491056693178182553057927470889240004646710438803644164772425919097142377940430540524897680335303138921816615892346857650483686780683051837284332850414501300503993672117269550671005787075949506635607083708241041925157841970885120408663357551214823215919527724707233017938827075748320020596397211222744416387072) := by
  change gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (gridAdd (gridMul (poleIntNumerator 208) (-148,8288)) (intPairScale ((156850 : ℤ)^209) (gridMul (poleInputGrid 209) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^210) (gridMul (poleInputGrid 210) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^211) (gridMul (poleInputGrid 211) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^212) (gridMul (poleInputGrid 212) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^213) (gridMul (poleInputGrid 213) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^214) (gridMul (poleInputGrid 214) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^215) (gridMul (poleInputGrid 215) (4,-224)))) (-148,8288)) (intPairScale ((156850 : ℤ)^216) (gridMul (poleInputGrid 216) (4,-224))) = _
  rw [pole_numerator_checkpoint_208] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem pole_grid_run_216 :
    poleGridRun (poleIntNumerator 216) (156850^216) 216 5 =
      [(-1,-1), (0,-1), (0,0), (-1,0), (-1,-1)] := by
  rw [pole_numerator_checkpoint_216] <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem pole_grid_block_216 (j : ℕ) (hl : 216 ≤ j) (hu : j ≤ 220) :
    gridEncode (calibrationPoleFastRat j) = poleGridTable j := by
  have h := pole_grid_run_at 216 5 (j-216) (by omega)
  have hj : 216+(j-216) = j := by omega
  rw [hj, pole_grid_run_216] at h
  rw [pole_grid_integer_eq, ← h]
  interval_cases j <;> decide

theorem calibration_pole_grid_table_eq (j : ℕ) (hj : j < 221) :
    gridEncode (calibrationPoleCorrectionRat j) = poleGridTable j := by
  rw [calibration_pole_fast_eq]
  by_cases h7 : j ≤ 7
  · exact pole_grid_block_000 j h7
  by_cases h15 : j ≤ 15
  · exact pole_grid_block_008 j (by omega) h15
  by_cases h23 : j ≤ 23
  · exact pole_grid_block_016 j (by omega) h23
  by_cases h31 : j ≤ 31
  · exact pole_grid_block_024 j (by omega) h31
  by_cases h39 : j ≤ 39
  · exact pole_grid_block_032 j (by omega) h39
  by_cases h47 : j ≤ 47
  · exact pole_grid_block_040 j (by omega) h47
  by_cases h55 : j ≤ 55
  · exact pole_grid_block_048 j (by omega) h55
  by_cases h63 : j ≤ 63
  · exact pole_grid_block_056 j (by omega) h63
  by_cases h71 : j ≤ 71
  · exact pole_grid_block_064 j (by omega) h71
  by_cases h79 : j ≤ 79
  · exact pole_grid_block_072 j (by omega) h79
  by_cases h87 : j ≤ 87
  · exact pole_grid_block_080 j (by omega) h87
  by_cases h95 : j ≤ 95
  · exact pole_grid_block_088 j (by omega) h95
  by_cases h103 : j ≤ 103
  · exact pole_grid_block_096 j (by omega) h103
  by_cases h111 : j ≤ 111
  · exact pole_grid_block_104 j (by omega) h111
  by_cases h119 : j ≤ 119
  · exact pole_grid_block_112 j (by omega) h119
  by_cases h127 : j ≤ 127
  · exact pole_grid_block_120 j (by omega) h127
  by_cases h135 : j ≤ 135
  · exact pole_grid_block_128 j (by omega) h135
  by_cases h143 : j ≤ 143
  · exact pole_grid_block_136 j (by omega) h143
  by_cases h151 : j ≤ 151
  · exact pole_grid_block_144 j (by omega) h151
  by_cases h159 : j ≤ 159
  · exact pole_grid_block_152 j (by omega) h159
  by_cases h167 : j ≤ 167
  · exact pole_grid_block_160 j (by omega) h167
  by_cases h175 : j ≤ 175
  · exact pole_grid_block_168 j (by omega) h175
  by_cases h183 : j ≤ 183
  · exact pole_grid_block_176 j (by omega) h183
  by_cases h191 : j ≤ 191
  · exact pole_grid_block_184 j (by omega) h191
  by_cases h199 : j ≤ 199
  · exact pole_grid_block_192 j (by omega) h199
  by_cases h207 : j ≤ 207
  · exact pole_grid_block_200 j (by omega) h207
  by_cases h215 : j ≤ 215
  · exact pole_grid_block_208 j (by omega) h215
  exact pole_grid_block_216 j (by omega) (by omega)

#print axioms pole_integer_floor
#print axioms pole_grid_integer_eq
#print axioms pole_grid_run_at
#print axioms pole_grid_block_000
#print axioms pole_grid_block_008
#print axioms pole_grid_block_016
#print axioms pole_grid_block_024
#print axioms pole_grid_block_032
#print axioms pole_grid_block_040
#print axioms pole_grid_block_048
#print axioms pole_grid_block_056
#print axioms pole_grid_block_064
#print axioms pole_grid_block_072
#print axioms pole_grid_block_080
#print axioms pole_grid_block_088
#print axioms pole_grid_block_096
#print axioms pole_grid_block_104
#print axioms pole_grid_block_112
#print axioms pole_grid_block_120
#print axioms pole_grid_block_128
#print axioms pole_grid_block_136
#print axioms pole_grid_block_144
#print axioms pole_grid_block_152
#print axioms pole_grid_block_160
#print axioms pole_grid_block_168
#print axioms pole_grid_block_176
#print axioms pole_grid_block_184
#print axioms pole_grid_block_192
#print axioms pole_grid_block_200
#print axioms pole_grid_block_208
#print axioms pole_grid_block_216
#print axioms calibration_pole_grid_table_eq

end IRHR
