import IRHR.BernoulliInteger

set_option warningAsError true

namespace IRHR

/-- Exact numerator of the Bernoulli correction, not a rounded grid value. -/
def bernoulliCorrectionNumerator (j : ℕ) : GridComplex :=
  gridPolyMul poleInputGrid bernoulliNumeratorTable j

def bernoulliCorrectionDenom : ℤ :=
  (10^18 : ℤ) * bernoulliDenom

theorem bernoulli_correction_denom_pos : 0 < bernoulliCorrectionDenom := by
  unfold bernoulliCorrectionDenom
  exact mul_pos (by norm_num) bernoulli_denom_pos

theorem bernoulli_correction_integer_decode (j : ℕ) :
    calibrationBernoulliCorrectionRat j =
      intPairRat (bernoulliCorrectionNumerator j) bernoulliCorrectionDenom := by
  unfold calibrationBernoulliCorrectionRat bernoulliCorrectionNumerator bernoulliCorrectionDenom
  exact grid_poly_mul_decode poleInputGrid bernoulliNumeratorTable
    (10^18) bernoulliDenom (by norm_num) bernoulli_denom_pos.ne' _ _
    (fun i => by simpa only [poleInputRat] using pole_input_rat_eq i)
    bernoulli_table_decode j

theorem bernoulli_correction_rat_zero_tail (j : ℕ) (hj : 36 ≤ j) :
    calibrationBernoulliCorrectionRat j = (0,0) := by
  apply rc_embed_injective_exact
  have ha : ∀ i, 30 < i → rcEmbed (calibrationDirichletCoeffRat 128 i) = 0 := by
    intro i hi
    rw [pole_input_rat_eq, pole_input_rat_tail i (by omega)]
    apply Complex.ext <;> norm_num [rcEmbed]
  have h := rc_poly_mul_support (calibrationDirichletCoeffRat 128)
    calibrationBernoulliRat 30 5 j ha calibration_bernoulli_support (by omega)
  rw [calibrationBernoulliCorrectionRat, h]
  apply Complex.ext <;> norm_num [rcEmbed]

/-- Stored exact numerators for degrees 0 through 35.
    This is a finite representation of the rounded-input correction,
    not a claim that the analytic correction has finite support. -/
def bernoulliCorrectionData : List GridComplex :=
  [(4326012086098400527734539323462949218750,11287806946290358184243510572541083984375), (-15528194411709660020605802006652046484375,-40518113166373250056601514772214640234375), (27869178427779267260385617377370767078125,72720829728497441522119640157121516062500), (-33345411718588464367179177850657565562500,-87011598428519869610492240634531898702500), (29923282739092405376751979095993927946000,78083037556109356105382339688081002842625), (-21481882955790689215807686255816468695635,-56056529626125164084178784420868664308962), (12851510652547889439706234317616903742621,33536245317448695168570938910127228288505), (-6590057383131813008602013151297829403899,-17197124937924208414333217516755015701278), (2956870032303248749946125667330942952816,7716231988431373573200810862807432917236), (-1179295723440979250180025560595734167732,-3077528983625350591016941568011767340005), (423307235435587975739502823246313861616,1104692752735880441864594965839151358592), (-138132523413475054984781388652443917859,-360485782607983149298756334879303624387), (41318791376224131198838997676732628864,107831633570063758739881095823449661159), (-11408725681844997508319789061569404991,-29774336337335439383497153602674534730), (2925108324339400390916834632192379836,7634019768831688402737821456579346651), (-699976592455876949579197336588620968,-1826842957945183240326320296346841862), (157034952700758127683817902200073273,409845711627055118931634341226547907), (-33157377292961588355744319950124258,-86538747381628765486720343087199926), (6612115041562987127406787227769292,17257472838970364442580157421671782), (-1249164136436074111483636397725276,-3260338296802239155899680254650084), (224193070678276420129709888949061,585156054271450215766760141537697), (-38320889803305662871006587982548,-100021051119046258839891092523273), (6252377614006607472727356529242,16319530411426628407890013593912), (-975777260646769873855559487947,-2546941584291231899784398578845), (145939095956608031040526426213,380926667168937296149088702062), (-20956890023727263830382165373,-54695174329715124374803832648), (2890726159282323484609202924,7548197220275380667248792994), (-384669141717093728581699506,-1004431323805991335613312465), (49372616361687924038009510,124868282555931398418595494), (-10073069786601257252600942,-15680202139635584983279511), (-10016541123231701488628,-15025851894200445210246), (-452106976794000336,326307482416555800), (5598327950715328,8383448513115568), (554451790240,-512740463024), (-4438013248,-6657019872), (0,0)]

def bernoulliCorrectionTable (j : ℕ) : GridComplex :=
  if j < 36 then gridRowAt bernoulliCorrectionData j else (0,0)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem bernoulli_correction_block_00 (j : ℕ) (hu : j ≤ 5) :
    bernoulliCorrectionNumerator j = bernoulliCorrectionTable j := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem bernoulli_correction_block_06 (j : ℕ) (hl : 6 ≤ j) (hu : j ≤ 11) :
    bernoulliCorrectionNumerator j = bernoulliCorrectionTable j := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem bernoulli_correction_block_12 (j : ℕ) (hl : 12 ≤ j) (hu : j ≤ 17) :
    bernoulliCorrectionNumerator j = bernoulliCorrectionTable j := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem bernoulli_correction_block_18 (j : ℕ) (hl : 18 ≤ j) (hu : j ≤ 23) :
    bernoulliCorrectionNumerator j = bernoulliCorrectionTable j := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem bernoulli_correction_block_24 (j : ℕ) (hl : 24 ≤ j) (hu : j ≤ 29) :
    bernoulliCorrectionNumerator j = bernoulliCorrectionTable j := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem bernoulli_correction_block_30 (j : ℕ) (hl : 30 ≤ j) (hu : j ≤ 35) :
    bernoulliCorrectionNumerator j = bernoulliCorrectionTable j := by
  interval_cases j <;> decide

theorem bernoulli_correction_table_decode (j : ℕ) :
    calibrationBernoulliCorrectionRat j =
      intPairRat (bernoulliCorrectionTable j) bernoulliCorrectionDenom := by
  by_cases h0 : j ≤ 5
  · rw [bernoulli_correction_integer_decode, bernoulli_correction_block_00 j h0]
  by_cases h1 : j ≤ 11
  · rw [bernoulli_correction_integer_decode, bernoulli_correction_block_06 j (by omega) h1]
  by_cases h2 : j ≤ 17
  · rw [bernoulli_correction_integer_decode, bernoulli_correction_block_12 j (by omega) h2]
  by_cases h3 : j ≤ 23
  · rw [bernoulli_correction_integer_decode, bernoulli_correction_block_18 j (by omega) h3]
  by_cases h4 : j ≤ 29
  · rw [bernoulli_correction_integer_decode, bernoulli_correction_block_24 j (by omega) h4]
  by_cases h5 : j ≤ 35
  · rw [bernoulli_correction_integer_decode, bernoulli_correction_block_30 j (by omega) h5]
  rw [bernoulli_correction_rat_zero_tail j (by omega),
    bernoulliCorrectionTable, if_neg (show ¬ j < 36 by omega)]
  norm_num [intPairRat]

theorem bernoulli_correction_table_enclosure (j : ℕ) :
    ‖(scalarSeriesMul (emDirichletSeries 128 (calibrationCenter 14) calibrationRadius)
      (emBernoulliSeries 128 (calibrationCenter 14) calibrationRadius)).coeff j -
      rcEmbed (intPairRat (bernoulliCorrectionTable j) bernoulliCorrectionDenom)‖ ≤
      15000 / 10^15 := by
  rw [← bernoulli_correction_table_decode j]
  exact calibration_bernoulli_correction_enclosure j

#print axioms bernoulli_correction_denom_pos
#print axioms bernoulli_correction_integer_decode
#print axioms bernoulli_correction_rat_zero_tail
#print axioms bernoulli_correction_block_00
#print axioms bernoulli_correction_block_06
#print axioms bernoulli_correction_block_12
#print axioms bernoulli_correction_block_18
#print axioms bernoulli_correction_block_24
#print axioms bernoulli_correction_block_30
#print axioms bernoulli_correction_table_decode
#print axioms bernoulli_correction_table_enclosure

end IRHR
