import IRHR.IntegerDirichlet

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

/-- Zero is an absorbing state of the signed integer recurrence. -/
theorem grid_coeff_step_zero (p : ℤ) (q j : ℕ) :
    gridCoeffStep (0,0) p q j = (0,0) := by
  simp [gridCoeffStep]

/-- A single zero pair certifies the whole subsequent computational tail. -/
theorem grid_coefficient_zero_add (a : GridComplex) (p : ℤ) (q j k : ℕ)
    (h : gridCoefficient a p q j = (0,0)) :
    gridCoefficient a p q (j+k) = (0,0) := by
  induction k with
  | zero => exact h
  | succ k ih =>
    rw [Nat.add_succ, gridCoefficient, ih, grid_coeff_step_zero]

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_001 :
    calibrationCoeffGrid 1 31 = (0,0) := by
  have hk : Nat.log 2 1 = 0 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 1 = (0,9690758392253408870400) := by rfl
  have he : expTablePair 1 = (1000000000000000000,0) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_002 :
    calibrationCoeffGrid 2 31 = (0,0) := by
  have hk : Nat.log 2 2 = 1 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 2 = (0,20810745184082965421442151219200) := by rfl
  have he : expTablePair 2 = (-404157293324745390,115903311208319458) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_003 :
    calibrationCoeffGrid 3 31 = (0,0) := by
  have hk : Nat.log 2 3 = 1 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 3 = (8520233995689567755175156837161600,21013482603826560080051422119140625) := by rfl
  have he : expTablePair 3 = (-239825538900086149,-81447779596755593) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_004 :
    calibrationCoeffGrid 4 31 = (0,0) := by
  have hk : Nat.log 2 4 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 4 = (0,44690734985512918117896448321175263641600) := by rfl
  have he : expTablePair 4 = (149909540198531800,-93686337090660007) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_005 :
    calibrationCoeffGrid 5 31 = (0,0) := by
  have hk : Nat.log 2 5 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 5 = (384175825886965898795344795051793676981504,1721653274873292859730305796744428723241325) := by rfl
  have he : expTablePair 5 = (-114649277099393987,68877333576327497) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_006 :
    calibrationCoeffGrid 6 31 = (0,0) := by
  have hk : Nat.log 2 6 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 6 = (18297063182877049238426716683639934733516800,45126110279250000000000000000000000000000000) := by rfl
  have he : expTablePair 6 = (106367308017836640,5121140078295576) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_007 :
    calibrationCoeffGrid 7 31 = (0,0) := by
  have hk : Nat.log 2 7 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 7 = (484720177639790424911208561810117114415702272,866166016202039495523480749706981071594822175) := by rfl
  have he : expTablePair 7 = (-45095022682927359,-75365772091075697) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_008 :
    calibrationCoeffGrid 8 31 = (0,0) := by
  have hk : Nat.log 2 8 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 8 = (0,95972622598490508550945558927000930812424932556800) := by rfl
  have he : expTablePair 8 = (-49728477326409453,55239028510797354) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_009 :
    calibrationCoeffGrid 9 31 = (0,0) := by
  have hk : Nat.log 2 9 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 9 = (74033316732414876867759909884154952548944493986816,628556704451032831907168600156262557764266656091525) := by rfl
  have he : expTablePair 9 = (50882548307475053,39066515268014720) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_010 :
    calibrationCoeffGrid 10 31 = (0,0) := by
  have hk : Nat.log 2 10 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 10 = (825011304049154363996625845895638234387573838446592,3697222255316045688185989388548272318262262995353600) := by rfl
  have he : expTablePair 10 = (38353230485433484,-41125507553094041) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_011 :
    calibrationCoeffGrid 11 31 = (0,0) := by
  have hk : Nat.log 2 11 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 11 = (6292683249776030629554764676001715346636310502694912,19760117828337745725477254622413846115087077355235575) := by rfl
  have he : expTablePair 11 = (-27515309195585960,-41650174716349119) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_012 :
    calibrationCoeffGrid 12 31 = (0,0) := by
  have hk : Nat.log 2 12 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 12 = (39292643991651296834012227324445548960014565533286400,96907583922534088704000000000000000000000000000000000) := by rfl
  have he : expTablePair 12 = (-43582680398964449,10258577090801673) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_013 :
    calibrationCoeffGrid 13 31 = (0,0) := by
  have hk : Nat.log 2 13 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 13 = (213511987274677608283427799279198639325141540184448000,439770443099682540980582634384181194199532182605391425) := by rfl
  have he : expTablePair 13 = (-8802086884848447,39542990622544263) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_014 :
    calibrationCoeffGrid 14 31 = (0,0) := by
  have hk : Nat.log 2 14 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 14 = (1040928655337105171643792238404823784172665703556448256,1860077356247182880886844110038522642695397902280294400) := by rfl
  have he : expTablePair 14 = (26960624847077143,25232964009693246) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_015 :
    calibrationCoeffGrid 15 31 = (0,0) := by
  have hk : Nat.log 2 15 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 15 = (4638431809166940150174560880231786047418278560960550912,7378886274696208769160373818523813417334897746520831475) := by rfl
  have he : expTablePair 15 = (33105730549204406,-7180614590824938) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_016 :
    calibrationCoeffGrid 16 31 = (0,0) := by
  have hk : Nat.log 2 16 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 16 = (0,206099637685933636596359762733954924600461897893230831206400) := by rfl
  have he : expTablePair 16 = (13695740485070448,-28088951432290996) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_017 :
    calibrationCoeffGrid 17 31 = (0,0) := by
  have hk : Nat.log 2 17 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 17 = (32434639782882027724670598659520536097546700909598441212416,535007704973249999128635661047542791836741103184491272124725) := by rfl
  have he : expTablePair 17 = (-11149748481040980,-26737739710981537) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_018 :
    calibrationCoeffGrid 18 31 = (0,0) := by
  have hk : Nat.log 2 18 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 18 = (158985337090065739625447864866176334897074220496321687584768,1349815244649361823231777222814624087593418082668189528883200) := by rfl
  have he : expTablePair 18 = (-25092491478347997,-9891561238797048) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_019 :
    calibrationCoeffGrid 19 31 = (0,0) := by
  have hk : Nat.log 2 19 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 19 = (569754102541050553142554513028912846795281731123385634035200,3315410245701321929497568855327747754170559346675872802734375) := by rfl
  have he : expTablePair 19 = (-23397334641044719,9384315613610842) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_020 :
    calibrationCoeffGrid 20 31 = (0,0) := by
  have hk : Nat.log 2 20 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 20 = (1771698284860715184910593931235051022870906112456650041327616,7939724336312889187400318994608933262119261557997355977932800) := by rfl
  have he : expTablePair 20 = (-10734155322726562,21066440228062464) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_021 :
    calibrationCoeffGrid 21 31 = (0,0) := by
  have hk : Nat.log 2 21 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 21 = (5048291254990720216515285178951149742229702069821646239552000,18564418340006836882537630319037305180690654842061461084103025) := by rfl
  have he : expTablePair 21 = (4676563322231407,21747526374753067) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_022 :
    calibrationCoeffGrid 22 31 = (0,0) := by
  have hk : Nat.log 2 22 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 22 = (13513434380937525439316002662201701726852128607587983452798976,42434529918908579966644301297566148820937824716479484500377600) := by rfl
  have he : expTablePair 22 = (15947906051511388,13644106435173276) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_023 :
    calibrationCoeffGrid 23 31 = (0,0) := by
  have hk : Nat.log 2 23 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 23 = (34452779198797384218426067932802411143889360512399363712163328,94935953844466974131752762009878685095664329464352161751399075) := by rfl
  have he : expTablePair 23 = (19781325976319981,1693008252183423) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_024 :
    calibrationCoeffGrid 24 31 = (0,0) := by
  have hk : Nat.log 2 24 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 24 = (84380310458756608469035428411305607058014685324556943700787200,208107451840829654214421512192000000000000000000000000000000000) := by rfl
  have he : expTablePair 24 = (16425255092773186,-9197455719955544) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_025 :
    calibrationCoeffGrid 25 31 = (0,0) := by
  have hk : Nat.log 2 25 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 25 = (199683322826916985063025943010101267874443868087115433604471296,447432430045315797475397418351332100786071644023881545965854925) := by rfl
  have he : expTablePair 25 = (8400369658828938,-15793473006119529) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_026 :
    calibrationCoeffGrid 26 31 = (0,0) := by
  have hk : Nat.log 2 26 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 26 = (458513501324354248260410548340705264494591212831636983906304000,944399835430282690746891092852791664412607811394828121826918400) := by rfl
  have he : expTablePair 26 = (-1025735937242814,-17001779075470539) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_027 :
    calibrationCoeffGrid 27 31 = (0,0) := by
  have hk : Nat.log 2 27 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 27 = (1024843898158419860832711779768093500287261017118568982920193536,1958619271508741377882424275586739670260725311001315098025742975) := by rfl
  have he : expTablePair 27 = (-9021053643287321,-13513418656968575) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_028 :
    calibrationCoeffGrid 28 31 = (0,0) := by
  have hk : Nat.log 2 28 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 28 = (2235377266071061283761277112683676680832280806957888074718117888,3994485706555895882770029464632840025266113640000434136625971200) := by rfl
  have he : expTablePair 28 = (-13820917244862377,-7073260744696809) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_029 :
    calibrationCoeffGrid 29 31 = (0,0) := by
  have hk : Nat.log 2 29 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 29 = (4767810179118615921514111418881138007126871716318832890870899200,8017072802750826160098918698469310641481191851198673248291015625) := by rfl
  have he : expTablePair 29 = (-14856967065070416,271196743800466) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_030 :
    calibrationCoeffGrid 30 31 = (0,0) := by
  have hk : Nat.log 2 30 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 30 = (9960956462549060474694533835878246986665305825971754256591486976,15846037615361744499366109464847208812329692650405534483926220800) := by rfl
  have he : expTablePair 30 = (-12547665444717411,6739161548059186) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_031 :
    calibrationCoeffGrid 31 31 = (0,0) := by
  have hk : Nat.log 2 31 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 31 = (20413839240774321487299191555855155997406722436030105829822656000,30864659942175697394897848004511900094927172146592967802782121275) := by rfl
  have he : expTablePair 31 = (-7930657097000978,11135477217234452) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_032 :
    calibrationCoeffGrid 32 31 = (0,0) := by
  have hk : Nat.log 2 32 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 32 = (0,442595601789267044203856966796327974948564858972758859905192112947200) := by rfl
  have he : expTablePair 32 = (-2279630925152017,12939736254874460) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_033 :
    calibrationCoeffGrid 33 31 = (0,0) := by
  have hk : Nat.log 2 33 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 33 = (22023830842001724101714450708882271409841620902722451670155409241600,715718027439213365525580927759576584009568268549628555774688720703125) := by rfl
  have he : expTablePair 33 = (3206559605370330,12229836435529839) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_034 :
    calibrationCoeffGrid 34 31 = (0,0) := by
  have hk : Nat.log 2 34 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 34 = (69652858562509424851812756807691070789675273119709378749952654573568,1148920297984062650544759330649268696049669404698175734086565153996800) := by rfl
  have he : expTablePair 34 = (7605244734078147,9513959743119281) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_035 :
    calibrationCoeffGrid 35 31 = (0,0) := by
  have hk : Nat.log 2 35 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 35 = (164101943067441567809471469511923880019527831335513336116578072846848,1831246400789215326435405311061811229928447471307830808219104932432775) := by rfl
  have he : expTablePair 35 = (10361105175932888,5534606368315473) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_036 :
    calibrationCoeffGrid 36 31 = (0,0) := by
  have hk : Nat.log 2 36 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 36 = (341418411672684079090674934476627387476038651558197268236053893873664,2898706165705624009025708099973257763373785004957449223041495701913600) := by rfl
  have he : expTablePair 36 = (11287778139259811,1089443768221109) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_037 :
    calibrationCoeffGrid 37 31 = (0,0) := by
  have hk : Nat.log 2 37 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 37 = (661702107048734704651259895163403376223536432417651614164167046848000,4557741746084608759813432556493872205003992808818261372338289634831825) := by rfl
  have he : expTablePair 37 = (10509046734066568,-3105938220711115) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_038 :
    calibrationCoeffGrid 38 31 = (0,0) := by
  have hk : Nat.log 2 38 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 38 = (1223537618587821311614990829678193289709996721140603319488704256409600,7119789289055251135579837972570415982750000000000000000000000000000000) := by rfl
  have he : expTablePair 38 = (8368530186496509,-6504568156448305) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_039 :
    calibrationCoeffGrid 39 31 = (0,0) := by
  have hk : Nat.log 2 39 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 39 = (2186349144686271718205342021185449575175906695333152093408048324971008,11051893994605303586426219151441969415655906161486229493201111963612675) := by rfl
  have he : expTablePair 39 = (5331654015425720,-8766508603184102) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_040 :
    calibrationCoeffGrid 40 31 = (0,0) := by
  have hk : Nat.log 2 40 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 40 = (3804693095928031817180796809295308516060944891443905072609579570823168,17050428181859582141578192670906484335124412021634325589845736842854400) := by rfl
  have he : expTablePair 40 = (1896616983555994,-9758279607489674) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_041 :
    calibrationCoeffGrid 41 31 = (0,0) := by
  have hk : Nat.log 2 41 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 41 = (6480391481014913505813662198231909155581064468123521700569380160751104,26147884872483387122597313556125248599234171169559267208430917823047725) := by rfl
  have he : expTablePair 41 = (-1475935126307401,-9525066262165971) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_042 :
    calibrationCoeffGrid 42 31 = (0,0) := by
  have hk : Nat.log 2 42 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 42 = (10841122920433970056709594463854347862237700254853739575878610845696000,39866784819795986413452857854801635977518866619739010289099598934835200) := by rfl
  have he : expTablePair 42 = (-4410677491798966,-8247392222006717) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_043 :
    calibrationCoeffGrid 43 31 = (0,0) := by
  have hk : Nat.log 2 43 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 43 = (17857964343401759168770595019471880156673434101122638563663462241497600,60440363211832890773900477262257913135812259497470222413539886474609375) := by rfl
  have he : expTablePair 43 = (-6643243898054758,-6192217042571057) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_044 :
    calibrationCoeffGrid 44 31 = (0,0) := by
  have hk : Nat.log 2 44 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 44 = (29019879361384338790515132021802622136188308698788203186180380791144448,91127459111422941485269022468908486791298458603329929092030345825484800) := by rfl
  have he : expTablePair 44 = (-8026859658291494,-3665950008465008) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_045 :
    calibrationCoeffGrid 45 31 = (0,0) := by
  have hk : Nat.log 2 45 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 45 = (46590916271475835873064743950495560224422819766422621366207956944383488,136659674111877224082402712818299218807764258356639218637306865109226025) := by rfl
  have he : expTablePair 45 = (-8524444784206750,-974293481282770) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_046 :
    calibrationCoeffGrid 46 31 = (0,0) := by
  have hk : Nat.log 2 46 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 46 = (73986779957571923874243241182630340746475376821554534817475325585260544,203873408488275562223978053995050090706680463221580866274580554684825600) := by rfl
  have he : expTablePair 46 = (-8190992427295030,1608479547967715) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_047 :
    calibrationCoeffGrid 47 31 = (0,0) := by
  have hk : Nat.log 2 47 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 47 = (116322660475338368815582837724332573566052327434222386494681683706944000,302599168560871033840165762220543981730196133172914363768137512465426075) := by rfl
  have he : expTablePair 47 = (-7150673422105033,3860052720097601) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_048 :
    calibrationCoeffGrid 48 31 = (0,0) := by
  have hk : Nat.log 2 48 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 48 = (181205336923343195099191896845953409487799924078351609442297116727705600,446907349855129181178964483211752636416000000000000000000000000000000000) := by rfl
  have he : expTablePair 48 = (-5572371067828958,5620960261945154) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_049 :
    calibrationCoeffGrid 49 31 = (0,0) := by
  have hk : Nat.log 2 49 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 49 = (279871783099690133206684371843823804340631154595973664066942910279013888,656845888231782591081110032947308418807276590502414004166247027737081925) := by rfl
  have he : expTablePair 49 = (-3646438532110235,6797242403926785) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_050 :
    calibrationCoeffGrid 50 31 = (0,0) := by
  have hk : Nat.log 2 50 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 50 = (428816670549109359676308462013972371584435923810949433154031807845367808,960853827107219574074495638210900805455576801697762541450633817777766400) := by rfl
  have he : expTablePair 50 = (-1564554847351155,7356677961182874) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_051 :
    calibrationCoeffGrid 51 31 = (0,0) := by
  have hk : Nat.log 2 51 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 51 = (652106152338942819696662791066310710175432153512415965486371131279081984,1399100024032788807487467129081008303906113454745774862563237484758465975) := by rfl
  have he : expTablePair 51 = (496264907170624,7320515091999467) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_052 :
    calibrationCoeffGrid 52 31 = (0,0) := by
  have hk : Nat.log 2 52 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 52 = (984650246481277092298564098328378088289649614000428200010827004116992000,2028083203760423122396389528738219770476778800007461463393859150230323200) := by rfl
  have he : expTablePair 52 = (2385121151341331,6752506821295655) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_053 :
    calibrationCoeffGrid 53 31 = (0,0) := by
  have hk : Nat.log 2 53 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 53 = (1476807814694407713243599167504468833545030372933596095902528022406233600,2926945241405781507059785538149357576688130647370242513716220855712890625) := by rfl
  have he : expTablePair 53 = (3984263924819394,5746808343981501) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_054 :
    calibrationCoeffGrid 54 31 = (0,0) := by
  have hk : Nat.log 2 54 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 54 = (2200835513047783964656684210548958024001976336969974967981106907555299328,4206102858222694398063494998420769047517819501995038679505800121863372800) := by rfl
  have he : expTablePair 54 = (5212174591495275,4415976720119662) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_055 :
    calibrationCoeffGrid 55 31 = (0,0) := by
  have hk : Nat.log 2 55 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 55 = (3259876957181687957537339044016558715377305530349745483155443699122416128,6019005380785860842903557561237415751343771978041995124656276171053444275) := by rfl
  have he : expTablePair 55 = (6023363285890537,2879981292372718) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_056 :
    calibrationCoeffGrid 56 31 = (0,0) := by
  have hk : Nat.log 2 56 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 56 = (4800436125998549312883230535084849068606238063486309265071360373816295424,8578092736998512806239163219777218278058885890410691021305271044118937600) := by rfl
  have he : expTablePair 56 = (6405638846299060,1256819844941123) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_057 :
    calibrationCoeffGrid 57 31 = (0,0) := by
  have hk : Nat.log 2 57 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 57 = (7029609861169409592079290322189198656069258242982813222091346252258240000,12176377569208441625465476245281299107491527652270165111790281397584495325) := by rfl
  have he : expTablePair 57 = (6375610058877971,-344937594247368) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_058 :
    calibrationCoeffGrid 58 31 = (0,0) := by
  have hk : Nat.log 2 58 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 58 = (10238794396425178743844005673297322325936264472188388387589824511056281600,17216532748732928597303057967444287232413250000000000000000000000000000000) := by rfl
  have he : expTablePair 58 = (5973118995438358,-1831577819287490) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_059 :
    calibrationCoeffGrid 59 31 = (0,0) := by
  have hk : Nat.log 2 59 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 59 = (14836164121733997976743215340366740005080301204100442616481818984775520768,24249961997339385747547727645095468901898258064987638328167915940618076175) := by rfl
  have he : expTablePair 59 = (5255211935610772,-3127715944492215) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_060 :
    calibrationCoeffGrid 60 31 = (0,0) := by
  have hk : Nat.log 2 60 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 60 = (21390991121764031767169629207531251122769018310193475975904614496964968448,34029106664582259917142666441137411742919515751611665872931678006437478400) := by rfl
  have he : expTablePair 60 = (4290139365493584,-4177997263518761) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_061 :
    calibrationCoeffGrid 61 31 = (0,0) := by
  have hk : Nat.log 2 61 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 61 = (30693887929720400120099324984492812064138514895320154924882663659121380864,47577246678166359950113651867247077935075047523416593765976514995082459225) := by rfl
  have he : expTablePair 61 = (3151757952639840,-4947290987620805) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_062 :
    calibrationCoeffGrid 62 31 = (0,0) := by
  have hk : Nat.log 2 62 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 62 = (43838385962463590252270053549818626160920066836649378305253624499929088000,66281352526902935698539327220078735675265749935689457268265094344815411200) := by rfl
  have he : expTablePair 62 = (1914594225248323,-5419673749597017) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_063 :
    calibrationCoeffGrid 63 31 = (0,0) := by
  have hk : Nat.log 2 63 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 63 = (62331001139019913767361656644148236349260162372832654654003901017625049600,92015219052963637399846942268376453384231204889880376867949962615966796875) := by rfl
  have he : expTablePair 63 = (649728415990993,-5596507931308367) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_064 :
    calibrationCoeffGrid 64 31 = (0,0) := by
  have hk : Nat.log 2 64 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 64 = (0,950466817519170519333076014725993272646996675711425729093522892852681087385600) := by rfl
  have he : expTablePair 64 = (-578428813613464,-5493905553664145) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_065 :
    calibrationCoeffGrid 65 31 = (0,0) := by
  have hk : Nat.log 2 65 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 65 = (18756763587488806969061267597585031590224069067538023827420392390325516045824,1209787017459994396849448879040082110477890377420860626946523976930508740522325) := by rfl
  have he : expTablePair 65 = (-1714462857400639,-5139839563758341) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_066 :
    calibrationCoeffGrid 66 31 = (0,0) := by
  have hk : Nat.log 2 66 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 66 = (47295816599516774096239271662626686209732787158411463644129030965084081356800,1536992760504526016449231968064359989564246132250000000000000000000000000000000) := by rfl
  have he : expTablePair 66 = (-2713432989404996,-4571126715738830) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_067 :
    calibrationCoeffGrid 67 31 = (0,0) := by
  have hk : Nat.log 2 67 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 67 = (89288177584682391076400491529480375449139172039290762449388721921445445171712,1949117701687402066766709396432903787534446146889919472594417254602046112303175) := by rfl
  have he : expTablePair 67 = (-3541586191881560,-3830464583642547) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_068 :
    calibrationCoeffGrid 68 31 = (0,0) := by
  have hk : Nat.log 2 68 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 68 = (149578374799445775715152718402317255156438096254509837377762006470929693016064,2467287552776061906652408954664729747924947242395226764381294884694729844326400) := by rfl
  have he : expTablePair 68 = (-4176414563727475,-2963663171350389) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_069 :
    calibrationCoeffGrid 69 31 = (0,0) := by
  have hk : Nat.log 2 69 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 69 = (234521061943193077607994553980721722054824253132807415521079781212098069952000,3117660139419555501392756441533970266316371393504861712045231671165723459182225) := by rfl
  have he : expTablePair 69 = (-4606175399449888,-2017171694693071) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_070 :
    calibrationCoeffGrid 70 31 = (0,0) := by
  have hk : Nat.log 2 70 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 70 = (352406239342357728066323160299387073362649938473916890996279233153958888341504,3932571701153694208271015033757593133534109154660515835001151843595529171763200) := by rfl
  have he : expTablePair 70 = (-4828995428080463,-1035965131768003) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_071 :
    calibrationCoeffGrid 71 31 = (0,0) := by
  have hk : Nat.log 2 71 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 71 = (513994724988781994773588343860190909921904073316841068658444758756578233868800,4951932586330764707236627644093046773376891589574071158538572490215301513671875) := by rfl
  have he : expTablePair 71 = (-4851676180275138,-61824081316476) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_072 :
    calibrationCoeffGrid 72 31 = (0,0) := by
  have hk : Nat.log 2 72 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 72 = (733190456193221388117163131072028752793752996037198353895195541140420817846272,6224924091209605941018912556313720284134256610013721142271916845321738308812800) := by rfl
  have he : expTablePair 72 = (-4688308000525573,867984217931339) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_073 :
    calibrationCoeffGrid 73 31 = (0,0) := by
  have hk : Nat.log 2 73 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 73 = (1027882193450965151554683497638968518319524129919939651896149136678124543450624,7812058417831435466951840812767912288708311607553854365936857451038493139660525) := by rfl
  have he : expTablePair 73 = (-4358787566686776,1721636150320620) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_074 :
    calibrationCoeffGrid 74 31 = (0,0) := by
  have hk : Nat.log 2 74 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 74 = (1420994454734303317328690167461603038468036481349163947978353920646529941504000,9787675871523665336176905945821426772447778331646806500886516515089235417497600) := by rfl
  have he : expTablePair 74 = (-3887319359274707,2473320898637769) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_075 :
    calibrationCoeffGrid 75 31 = (0,0) := by
  have hk : Nat.log 2 75 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 75 = (1941796281862118516000791282740047499810385248813765557771967806325369147165184,12242967828318799307347712651190518565780037202597492866963031238519731810716575) := by rfl
  have he : expTablePair 75 = (-3300966488858317,3103486718293006) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_076 :
    calibrationCoeffGrid 76 31 = (0,0) := by
  have hk : Nat.log 2 76 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 76 = (2627527028630207118639105278403873191835544620783061537456512111347615190220800,15289631075451697182191133044584440851513475072000000000000000000000000000000000) := by rfl
  have he : expTablePair 76 = (-2628301521968305,3598809018918196) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_077 :
    calibrationCoeffGrid 77 31 = (0,0) := by
  have hk : Nat.log 2 77 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 77 = (3525411115708588891869292719183527214841468480545093368590033725844955666744832,19064279331632754235175869598227747901383529288716974001971724524709674889672425) := by rfl
  have he : expTablePair 77 = (-1898194082923145,3951928095431661) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_078 :
    calibrationCoeffGrid 78 31 = (0,0) := by
  have hk : Nat.log 2 78 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 78 = (4695149037032554604930835896743022538218806351801662032890752369469029754077184,23733761632844289665926060386186064941037173676414125213824715117275390568038400) := by rfl
  have he : expTablePair 78 = (-1138759480973214,4161004743575954) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_079 :
    calibrationCoeffGrid 79 31 = (0,0) := by
  have hk : Nat.log 2 79 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 79 = (6211990319106130183253363839830342210353415885141205823073851144357509045056000,29501565458650624599895078584400947364133169646270035125901758703503795034800475) := by rfl
  have he : expTablePair 79 = (-376481675915020,4229140263611471) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_080 :
    calibrationCoeffGrid 80 31 = (0,0) := by
  have hk : Nat.log 2 80 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 80 = (8170516209163943712219486607572249441356024525804921252693324816497611179556864,36615515711941822881151989674165120446847826862074336439701674712540969644851200) := by rfl
  have he : expTablePair 80 = (364485331656938,4163704062157160) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_081 :
    calibrationCoeffGrid 81 31 = (0,0) := by
  have hk : Nat.log 2 81 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 81 = (10689286284524398687262386647857200201418345918316153395374550637649385993612800,45377019810004677872878960256148163129736567665505698904511518776416778564453125) := by rfl
  have he : expTablePair 81 = (1062841107076504,3975607700658942) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_082 :
    calibrationCoeffGrid 82 31 = (0,0) := by
  have hk : Nat.log 2 82 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 82 = (13916534738118029197869192505698759423431823883729080096145896184708607237947392,56152155193444638997431502150507701606790287909461561696968003762626746961100800) := by rfl
  have he : expTablePair 82 = (1700496665035000,3678559230988152) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_083 :
    calibrationCoeffGrid 83 31 = (0,0) := by
  have hk : Nat.log 2 83 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 83 = (18037139748792325069197142672093386848907131809143286246258761355836485422815744,69384949667685832797205275821481127350674934883597528554219357056010378620678775) := by rfl
  have he : expTablePair 83 = (2262780242717769,3288326351874718) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_084 :
    calibrationCoeffGrid 84 31 = (0,0) := by
  have hk : Nat.log 2 84 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 84 = (23281134197589955760505486795838539087859217986423838370849772024087611179008000,85613268498846507518920179462054871545370261677382558623545141355916809574809600) := by rfl
  have he : expTablePair 84 = (2738507544178164,2822031591462287) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_085 :
    calibrationCoeffGrid 85 31 = (0,0) := by
  have hk : Nat.log 2 85 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 85 = (29934079340647837821766594616788427985513864594504644468356429406546747334956544,105487796641896224912391661195288693648156300519039866498821599807104848862885825) := by rfl
  have he : expTablePair 85 = (3119934820341707,2297497583714983) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_086 :
    calibrationCoeffGrid 86 31 = (0,0) := by
  have hk : Nat.log 2 86 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 86 = (38349686414022334509368925067546104232271877808166444758081492138681523031244800,129794691676591893045521340100094676017761230468750000000000000000000000000000000) := by rfl
  have he : expTablePair 86 = (3402613931688514,1732655714655869) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_087 :
    calibrationCoeffGrid 87 31 = (0,0) := by
  have hk : Nat.log 2 87 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 87 = (48965146299686267843033770814528805835563480607670306609720735779685646428733952,159482585036275500209392923248615099501032932573973491201512830487106291228066675) := by rfl
  have he : expTablePair 87 = (3585168505417762,1145027073762217) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_088 :
    calibrationCoeffGrid 88 31 = (0,0) := by
  have hk : Nat.log 2 88 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 88 = (62319716395505550195923343513382310520987221979423823757623867327396005285986304,195694728325569376851676058632925563792737428538255941074134654780013669672550400) := by rfl
  have he : expTablePair 88 = (3669009618097942,551280819884582) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_089 :
    calibrationCoeffGrid 89 31 = (0,0) := by
  have hk : Nat.log 2 89 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 89 = (79077219118371318779022100284803091408670238097530214020566568978553311789760000,239807220689988233397305054442211909826161129118101101727905353810304994692493725) := by rfl
  have he : expTablePair 89 = (3658008266261984,-33128210606440) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_090 :
    calibrationCoeffGrid 90 31 = (0,0) := by
  have hk : Nat.log 2 90 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 90 = (100053230838331486364538341278996137078547215686443758841227007305551585921204224,293474415496265261300591630328137567560847800259730074259113335580204622623539200) := by rfl
  have he : expTablePair 90 = (3558140371650597,-594243560402863) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_091 :
    calibrationCoeffGrid 91 31 = (0,0) := by
  have hk : Nat.log 2 91 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 91 = (126247886759639994943157941697372569585418463570231191911082496775357387074316800,358682793657639064560031036819371348279859636202261550285271368920803070068359375) := by rfl
  have he : expTablePair 91 = (3377118326787554,-1119815984985082) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_092 :
    calibrationCoeffGrid 92 31 = (0,0) := by
  have hk : Nat.log 2 92 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 92 = (158885400127059840303838168814218838381723985358926577460774926337823048059584512,437814810990596169593999384465231142733513059129410311034336419244432769731788800) := by rfl
  have he : expTablePair 92 = (3124021223438727,-1599441884880606) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_093 :
    calibrationCoeffGrid 93 31 = (0,0) := by
  have hk : Nat.log 2 93 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 93 = (199461597545635409197489528327267175246513069474022570437844990961046842190308864,533724482839286182030615765871253925014855083054538214854265836730161335619872025) := by rfl
  have he : expTablePair 93 = (2808934006214058,-2024637413238903) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_094 :
    calibrationCoeffGrid 94 31 = (0,0) := by
  have hk : Nat.log 2 94 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 94 = (249801011262645054298457271602441733446854421077334370592864954725770264051712000,649826766382866237808610619978074370430406943821663952696398971434898661415321600) := by rfl
  have he : expTablePair 94 = (2442603924029173,-2388855186436766) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_095 :
    calibrationCoeffGrid 95 31 = (0,0) := by
  have hk : Nat.log 2 95 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 95 = (312125349879650932381705435521670146027594599053496942825946875175302864820539904,790203145891632580058901275290087562357515602423309588221576061885003248324280075) := by rfl
  have he : expTablePair 95 = (2036120865744173,-2687451024041239) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_096 :
    calibrationCoeffGrid 96 31 = (0,0) := by
  have hk : Nat.log 2 96 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 96 = (389135497973210140967588336490787721844898392453901552071815457730295044558028800,959726225984905085509455589270009308124249325568000000000000000000000000000000000) := by rfl
  have he : expTablePair 96 = (1600626501645047,-2917608343396521) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_097 :
    calibrationCoeffGrid 97 31 = (0,0) := by
  have hk : Nat.log 2 97 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 97 = (484109580398707068220913813990832302498515063241769623806883126974590147706179072,1164206600981874516668485052860262240069549042859182655848709778181234747024735925) := by rfl
  have he : expTablePair 97 = (1147055636155016,-3078227784593647) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_098 :
    calibrationCoeffGrid 98 31 = (0,0) := by
  have hk : Nat.log 2 98 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 98 = (601020077743187314928296492831763229614656826494213490222405077173713442044903424,1410565804233788748237754437443086075001362141517126178473219365593985877173862400) := by rfl
  have he : expTablePair 98 = (685911825712019,-3169789392032416) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_099 :
    calibrationCoeffGrid 99 31 = (0,0) := by
  have hk : Nat.log 2 99 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 99 = (744673505983570159971146090158209277341090128905748493650587991246006557747264000,1707039760744866246706163333063532129261761083706295415956414571745640244499511975) := by rfl
  have he : expTablePair 99 = (227078137132218,-3194194273812916) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_100 :
    calibrationCoeffGrid 100 31 = (0,0) := by
  have hk : Nat.log 2 100 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 100 = (920876787994015530868622995179034815501355997687787751053152372619805480225603584,2063417881830973178070504116905233455065880372054083695952158322913565041963827200) := by rfl
  have he : expTablePair 100 = (-220337082830811,-3154592140028504) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_101 :
    calibrationCoeffGrid 101 31 = (0,0) := by
  have hk : Nat.log 2 101 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 101 = (1136635161050921244933043675583270693284390025188236403049389896362926015101580800,2491323766174027692194262803753571546807610910313628949805744923651218414306640625) := by rfl
  have he : expTablePair 101 = (-648120390830618,-3055200521201141) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_102 :
    calibrationCoeffGrid 102 31 = (0,0) := by
  have hk : Nat.log 2 102 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 102 = (1400387298908076658905595663984942733789007761001339050856114371281089885091397632,3004544423526820979916755624638970599990593171299339514443999864459454910876876800) := by rfl
  have he : expTablePair 102 = (-1049041020567349,-2901120819347891) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_103 :
    calibrationCoeffGrid 103 31 = (0,0) := by
  have hk : Nat.log 2 103 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 103 = (1722284297735360170356687080946804537053427337524017853903158200348480966253289984,3619416033865027931776707719663352395152233542860009082147602996853239192404490275) := by rfl
  have he : expTablePair 103 = (-1416908407121264,-2698155672547985) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_104 :
    calibrationCoeffGrid 104 31 = (0,0) := by
  have hk : Nat.log 2 104 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 104 = (2114520303317712093868153135040056078963522833715431424521324414298068998946816000,4355275516858960764907349087203753029729195636729085770628463108734794505755033600) := by rfl
  have he : expTablePair 104 = (-1746602008322643,-2452631440978274) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_105 :
    calibrationCoeffGrid 105 31 = (0,0) := by
  have hk : Nat.log 2 105 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 105 = (2591723866567542339228305075276609485081075020229449328780037715893665360495435264,5234988637896369746820975413629718758925520062184109718730088978547115925692149325) := by rfl
  have he : expTablePair 105 = (-2034076232777219,-2171228965629293) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_106 :
    calibrationCoeffGrid 106 31 = (0,0) := by
  have hk : Nat.log 2 106 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 106 = (3171420633294854681235702252882259786963586597538239405787318729979164269268172800,6285567044510328319071686001562625577642666560915250000000000000000000000000000000) := by rfl
  have he : expTablePair 106 = (-2276343439693489,-1860825123945204) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_107 :
    calibrationCoeffGrid 107 31 = (0,0) := by
  have hk : Nat.log 2 107 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 107 = (3874579733979328086658004847829637035256506053332239954732838171881454754037320192,7538888541581881795104927342842178233780986022368194804007902466730224570106930175) := by rfl
  have he : expTablePair 107 = (-2471438038343184,-1528347119702831) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_108 :
    calibrationCoeffGrid 108 31 = (0,0) := by
  have hk : Nat.log 2 108 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 108 = (4726258276207806706736839276053676459982635703325959110708750656914852962625388544,9032537109839298562342558374838387353129052369149848941366218482858000378127974400) := by rfl
  have he : expTablePair 108 = (-2618364699315465,-1180640904838478) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_109 :
    calibrationCoeffGrid 109 31 = (0,0) := by
  have hk : Nat.log 2 109 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 109 = (5756360697839326096502460719022560067871440810921194448792552653558616250488768000,10810781689345885748833215748152752068867390785999643907347201101264228158433105225) := by rfl
  have he : expTablePair 109 = (-2717033609457697,-824354643361711) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_110 :
    calibrationCoeffGrid 110 31 = (0,0) := by
  have hk : Nat.log 2 110 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 110 = (7000532460039671053849953946457512082504649776726046146038174786050020585131474944,12925715632461649549738886703784108971788384349485799587495074697909322514641715200) := by rfl
  have he : expTablePair 110 = (-2768185570341179,-465837694505925) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_111 :
    calibrationCoeffGrid 111 31 = (0,0) := by
  have hk : Nat.log 2 111 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 111 = (8501210699911046982217717733759934418794148119258359446095831233756296356565004800,15438582029665456756472442556767481165800985631886277360536041669547557830810546875) := by rfl
  have he : expTablePair 111 = (-2773309567965324,-111055214595841) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_112 :
    calibrationCoeffGrid 112 31 = (0,0) := by
  have hk : Nat.log 2 112 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 112 = (10308858083850352321138373307509003667379926392132035018611643955885661778977226752,18421313883731870851717195391674606455058174630754878972633489183453305063132364800) := by rfl
  have he : expTablePair 112 = (-2734555239757077,234481845962469) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_113 :
    calibrationCoeffGrid 113 31 = (0,0) := by
  have hk : Nat.log 2 113 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 113 = (12483410274807286869020321668733230526656740171157820988519019307952233664769519104,21958322417601805169058797021280124346906042827808955228839625773434879860231783525) := by rfl
  have he : expTablePair 113 = (-2654642443059790,565771844524686) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_114 :
    calibrationCoeffGrid 114 31 = (0,0) := by
  have hk : Nat.log 2 114 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 114 = (15095972228680857256804626286345955676132308032294802139479358439030653473259520000,26148571721749116694249650625274026993535049931790009655829721306631290408769945600) := by rfl
  have he : expTablePair 114 = (-2536769895356641,878363361253990) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_115 :
    calibrationCoeffGrid 115 31 = (0,0) := by
  have hk : Nat.log 2 115 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 115 = (18230804057429724039983399260632678318225123596497321738284260813525924348873562624,31107983560178676135011217326583309553684573694651351462019561280092012476633743575) := by rfl
  have he : expTablePair 115 = (-2384524617385663,1168382815616925) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_116 :
    calibrationCoeffGrid 116 31 = (0,0) := by
  have hk : Nat.log 2 116 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 116 = (21987643541557101007882182846225229937133454244227914837822234268682959943683276800,36972222553160456881859893885482723182622629953536000000000000000000000000000000000) := by rfl
  have he : expTablePair 116 = (-2201793671911858,1432549803769487) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_117 :
    calibrationCoeffGrid 117 31 = (0,0) := by
  have hk : Nat.log 2 117 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 117 = (26484419658751007448967020401797843642517714202343798369076175806869004038027597312,43899919243958738100271607266506117648711763235906473389998418737892926323331899425) := by rfl
  have he : expTablePair 117 = (-1992679458023483,1668181268896317) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_118 :
    calibrationCoeffGrid 118 31 = (0,0) := by
  have hk : Nat.log 2 118 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 118 = (31860419850468042060721139238380328483977383762720411068457041559101391799964401664,52076396853907750399223001217400066865719025354245074631878657280715857599030886400) := by rfl
  have he : expTablePair 118 = (-1761419597258643,1873185674853392) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_119 :
    calibrationCoeffGrid 119 31 = (0,0) := by
  have hk : Nat.log 2 119 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 119 = (38279983323531552505096021115491023242271972694616013408059866283222895908273472000,61717976967747721965255917689538742126831983760532460038577267520579106848280523475) := by rfl
  have he : expTablePair 119 = (-1512312236626862,2046048381651871) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_120 :
    calibrationCoeffGrid 120 31 = (0,0) := by
  have hk : Nat.log 2 120 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 120 = (45936803648501435134549321965396560235128107302153081374536001639976015370915938304,73076950118238223922949711065460946238962839856664482108160424340025723598353203200) := by rfl
  have he : expTablePair 120 = (-1249647396882707,2185809423547800) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_121 :
    calibrationCoeffGrid 121 31 = (0,0) := by
  have hk : Nat.log 2 121 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 121 = (55058936461997497437004656040970688922291787274223836512375988682250692442978188800,86447309423269875731960080187010137274352157684329250287744333036243915557861328125) := by rfl
  have he : expTablePair 121 = (-977644813773711,2292034870741045) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_122 :
    calibrationCoeffGrid 122 31 = (0,0) := by
  have hk : Nat.log 2 122 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 122 = (65914622422619132469930536540036167481274587944704464426012188526647011452620111872,102171359258224576616551163126477766641355270209360032204293304703966381597314252800) := by rfl
  have he : expTablePair 122 = (-700398556377332,2364782917684842) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_123 :
    calibrationCoeffGrid 123 31 = (0,0) := by
  have hk : Nat.log 2 123 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 123 = (78819051953941462237041039998860294993403685717692099227960264124990717185511156224,120647326632487767804758099635908614496703063258826533844887183275924152803249001775) := by rfl
  have he : expTablePair 123 = (-421828560517149,2404565788249578) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_124 :
    calibrationCoeffGrid 124 31 = (0,0) := by
  have hk : Nat.log 2 124 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 124 = (94142217009103301862122134878319853046400860166771627019898111106329893639553024000,142338120718847534495808662690040382135147436041350161089594039434668369130396057600) := by rfl
  have he : expTablePair 124 = (-145639086644449,2412308483666912) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_125 :
    calibrationCoeffGrid 125 31 = (0,0) := by
  have hk : Nat.log 2 125 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 125 = (112318016420872935763988948686826523379889831441187620786532700285721119349243241984,167781406123805437010187212335269849211831600570800769559793042626917404304086312825) := by rfl
  have he : expTablePair 125 = (124715999818797,2389305326196018) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_126 :
    calibrationCoeffGrid 126 31 = (0,0) := by
  have hk : Nat.log 2 126 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 126 = (133854805709514639561779233745498892448075415593483005309904475163560353811188940800,197601178283377457254772546224138461150870773552355750000000000000000000000000000000) := by rfl
  have he : expTablePair 126 = (386061322439167,2337175172387552) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_127 :
    calibrationCoeffGrid 127 31 = (0,0) := by
  have hk : Nat.log 2 127 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 127 = (159347609903371655272866029891402133197622897157062975584047061962350600763693650432,232521055156262979188372277784808565523669290939188858232183170519881845749686893675) := by rfl
  have he : expTablePair 127 = (635521737725229,2257816086952463) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem coeff_tail_row_128 :
    calibrationCoeffGrid 128 31 = (0,0) := by
  have hk : Nat.log 2 128 = 7 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 128 = (0,2041111948589018616791448607165077753567431037400645519994818275114788708119435070668800) := by rfl
  have he : expTablePair 128 = (870538068826510,2153360183554587) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

theorem coeff_tail_block_01 (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 8) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_001
  · exact coeff_tail_row_002
  · exact coeff_tail_row_003
  · exact coeff_tail_row_004
  · exact coeff_tail_row_005
  · exact coeff_tail_row_006
  · exact coeff_tail_row_007
  · exact coeff_tail_row_008

theorem coeff_tail_block_02 (n : ℕ) (hl : 9 ≤ n) (hu : n ≤ 16) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_009
  · exact coeff_tail_row_010
  · exact coeff_tail_row_011
  · exact coeff_tail_row_012
  · exact coeff_tail_row_013
  · exact coeff_tail_row_014
  · exact coeff_tail_row_015
  · exact coeff_tail_row_016

theorem coeff_tail_block_03 (n : ℕ) (hl : 17 ≤ n) (hu : n ≤ 24) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_017
  · exact coeff_tail_row_018
  · exact coeff_tail_row_019
  · exact coeff_tail_row_020
  · exact coeff_tail_row_021
  · exact coeff_tail_row_022
  · exact coeff_tail_row_023
  · exact coeff_tail_row_024

theorem coeff_tail_block_04 (n : ℕ) (hl : 25 ≤ n) (hu : n ≤ 32) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_025
  · exact coeff_tail_row_026
  · exact coeff_tail_row_027
  · exact coeff_tail_row_028
  · exact coeff_tail_row_029
  · exact coeff_tail_row_030
  · exact coeff_tail_row_031
  · exact coeff_tail_row_032

theorem coeff_tail_block_05 (n : ℕ) (hl : 33 ≤ n) (hu : n ≤ 40) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_033
  · exact coeff_tail_row_034
  · exact coeff_tail_row_035
  · exact coeff_tail_row_036
  · exact coeff_tail_row_037
  · exact coeff_tail_row_038
  · exact coeff_tail_row_039
  · exact coeff_tail_row_040

theorem coeff_tail_block_06 (n : ℕ) (hl : 41 ≤ n) (hu : n ≤ 48) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_041
  · exact coeff_tail_row_042
  · exact coeff_tail_row_043
  · exact coeff_tail_row_044
  · exact coeff_tail_row_045
  · exact coeff_tail_row_046
  · exact coeff_tail_row_047
  · exact coeff_tail_row_048

theorem coeff_tail_block_07 (n : ℕ) (hl : 49 ≤ n) (hu : n ≤ 56) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_049
  · exact coeff_tail_row_050
  · exact coeff_tail_row_051
  · exact coeff_tail_row_052
  · exact coeff_tail_row_053
  · exact coeff_tail_row_054
  · exact coeff_tail_row_055
  · exact coeff_tail_row_056

theorem coeff_tail_block_08 (n : ℕ) (hl : 57 ≤ n) (hu : n ≤ 64) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_057
  · exact coeff_tail_row_058
  · exact coeff_tail_row_059
  · exact coeff_tail_row_060
  · exact coeff_tail_row_061
  · exact coeff_tail_row_062
  · exact coeff_tail_row_063
  · exact coeff_tail_row_064

theorem coeff_tail_block_09 (n : ℕ) (hl : 65 ≤ n) (hu : n ≤ 72) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_065
  · exact coeff_tail_row_066
  · exact coeff_tail_row_067
  · exact coeff_tail_row_068
  · exact coeff_tail_row_069
  · exact coeff_tail_row_070
  · exact coeff_tail_row_071
  · exact coeff_tail_row_072

theorem coeff_tail_block_10 (n : ℕ) (hl : 73 ≤ n) (hu : n ≤ 80) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_073
  · exact coeff_tail_row_074
  · exact coeff_tail_row_075
  · exact coeff_tail_row_076
  · exact coeff_tail_row_077
  · exact coeff_tail_row_078
  · exact coeff_tail_row_079
  · exact coeff_tail_row_080

theorem coeff_tail_block_11 (n : ℕ) (hl : 81 ≤ n) (hu : n ≤ 88) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_081
  · exact coeff_tail_row_082
  · exact coeff_tail_row_083
  · exact coeff_tail_row_084
  · exact coeff_tail_row_085
  · exact coeff_tail_row_086
  · exact coeff_tail_row_087
  · exact coeff_tail_row_088

theorem coeff_tail_block_12 (n : ℕ) (hl : 89 ≤ n) (hu : n ≤ 96) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_089
  · exact coeff_tail_row_090
  · exact coeff_tail_row_091
  · exact coeff_tail_row_092
  · exact coeff_tail_row_093
  · exact coeff_tail_row_094
  · exact coeff_tail_row_095
  · exact coeff_tail_row_096

theorem coeff_tail_block_13 (n : ℕ) (hl : 97 ≤ n) (hu : n ≤ 104) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_097
  · exact coeff_tail_row_098
  · exact coeff_tail_row_099
  · exact coeff_tail_row_100
  · exact coeff_tail_row_101
  · exact coeff_tail_row_102
  · exact coeff_tail_row_103
  · exact coeff_tail_row_104

theorem coeff_tail_block_14 (n : ℕ) (hl : 105 ≤ n) (hu : n ≤ 112) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_105
  · exact coeff_tail_row_106
  · exact coeff_tail_row_107
  · exact coeff_tail_row_108
  · exact coeff_tail_row_109
  · exact coeff_tail_row_110
  · exact coeff_tail_row_111
  · exact coeff_tail_row_112

theorem coeff_tail_block_15 (n : ℕ) (hl : 113 ≤ n) (hu : n ≤ 120) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_113
  · exact coeff_tail_row_114
  · exact coeff_tail_row_115
  · exact coeff_tail_row_116
  · exact coeff_tail_row_117
  · exact coeff_tail_row_118
  · exact coeff_tail_row_119
  · exact coeff_tail_row_120

theorem coeff_tail_block_16 (n : ℕ) (hl : 121 ≤ n) (hu : n ≤ 128) :
    calibrationCoeffGrid n 31 = (0,0) := by
  interval_cases n
  · exact coeff_tail_row_121
  · exact coeff_tail_row_122
  · exact coeff_tail_row_123
  · exact coeff_tail_row_124
  · exact coeff_tail_row_125
  · exact coeff_tail_row_126
  · exact coeff_tail_row_127
  · exact coeff_tail_row_128

/-- All 128 actual rounded coefficient rows reach the absorbing state. -/
theorem calibration_coeff_grid_zero_31 (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    calibrationCoeffGrid n 31 = (0,0) := by
  by_cases h1 : n ≤ 8
  · exact coeff_tail_block_01 n (by omega) h1
  by_cases h2 : n ≤ 16
  · exact coeff_tail_block_02 n (by omega) h2
  by_cases h3 : n ≤ 24
  · exact coeff_tail_block_03 n (by omega) h3
  by_cases h4 : n ≤ 32
  · exact coeff_tail_block_04 n (by omega) h4
  by_cases h5 : n ≤ 40
  · exact coeff_tail_block_05 n (by omega) h5
  by_cases h6 : n ≤ 48
  · exact coeff_tail_block_06 n (by omega) h6
  by_cases h7 : n ≤ 56
  · exact coeff_tail_block_07 n (by omega) h7
  by_cases h8 : n ≤ 64
  · exact coeff_tail_block_08 n (by omega) h8
  by_cases h9 : n ≤ 72
  · exact coeff_tail_block_09 n (by omega) h9
  by_cases h10 : n ≤ 80
  · exact coeff_tail_block_10 n (by omega) h10
  by_cases h11 : n ≤ 88
  · exact coeff_tail_block_11 n (by omega) h11
  by_cases h12 : n ≤ 96
  · exact coeff_tail_block_12 n (by omega) h12
  by_cases h13 : n ≤ 104
  · exact coeff_tail_block_13 n (by omega) h13
  by_cases h14 : n ≤ 112
  · exact coeff_tail_block_14 n (by omega) h14
  by_cases h15 : n ≤ 120
  · exact coeff_tail_block_15 n (by omega) h15
  exact coeff_tail_block_16 n (by omega) hu

theorem calibration_coeff_grid_zero_tail (n j : ℕ)
    (hl : 1 ≤ n) (hu : n ≤ 128) (hj : 31 ≤ j) :
    calibrationCoeffGrid n j = (0,0) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hj
  exact grid_coefficient_zero_add (expTablePair n) (calibrationCoeffNumerator n)
    (calibrationCoeffDenominator n) 31 k (calibration_coeff_grid_zero_31 n hl hu)

theorem grid_dirichlet_sum_zero_tail (j m : ℕ) (hm : m ≤ 128) (hj : 31 ≤ j) :
    gridDirichletSum j m = (0,0) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [gridDirichletSum, ih (by omega),
      calibration_coeff_grid_zero_tail (m+1) j (by omega) hm hj]
    rfl

/-- The analytic coefficients need not vanish. Only the rounded sum is zero;
    the previously established analytic error still bounds the true sum. -/
theorem dirichlet_sum_tail_enclosure (j : ℕ) (hj : 31 ≤ j) :
    ‖∑ i ∈ range 127, calibrationDirichletCoeff (i+1) j‖ ≤ 317500 / 10^15 := by
  have hz : rcEmbed (intPairRat (0,0) (10^18)) = 0 := by
    apply Complex.ext <;> norm_num [intPairRat, rcEmbed]
  simpa only [grid_dirichlet_sum_zero_tail j 127 (by norm_num) hj, hz, sub_zero]
    using grid_dirichlet_sum_enclosure j

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
/-- The common cutoff 31 cannot be lowered to 30 for every row. -/
theorem calibration_coeff_grid_nonzero_100_30 :
    calibrationCoeffGrid 100 30 ≠ (0,0) := by
  have hk : Nat.log 2 100 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 100 = (920876787994015530868622995179034815501355997687787751053152372619805480225603584,2063417881830973178070504116905233455065880372054083695952158322913565041963827200) := by rfl
  have he : expTablePair 100 = (-220337082830811,-3154592140028504) := by rfl
  simp only [calibrationCoeffGrid, calibrationCoeffNumerator, calibrationCoeffDenominator,
    logTableFullNumerator, logTableFullDenominator, hk, hp, he]
  decide

#print axioms grid_coeff_step_zero
#print axioms grid_coefficient_zero_add
#print axioms coeff_tail_block_01
#print axioms coeff_tail_block_02
#print axioms coeff_tail_block_03
#print axioms coeff_tail_block_04
#print axioms coeff_tail_block_05
#print axioms coeff_tail_block_06
#print axioms coeff_tail_block_07
#print axioms coeff_tail_block_08
#print axioms coeff_tail_block_09
#print axioms coeff_tail_block_10
#print axioms coeff_tail_block_11
#print axioms coeff_tail_block_12
#print axioms coeff_tail_block_13
#print axioms coeff_tail_block_14
#print axioms coeff_tail_block_15
#print axioms coeff_tail_block_16
#print axioms calibration_coeff_grid_zero_31
#print axioms calibration_coeff_grid_zero_tail
#print axioms grid_dirichlet_sum_zero_tail
#print axioms dirichlet_sum_tail_enclosure
#print axioms calibration_coeff_grid_nonzero_100_30

end IRHR
