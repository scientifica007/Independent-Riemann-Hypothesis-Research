import IRHR.DirichletTail

set_option warningAsError true

open scoped BigOperators
open Finset

namespace IRHR

/-- A forward run stores each coefficient once; the start degree is explicit. -/
def gridRowRun (a : GridComplex) (p : ℤ) (q j : ℕ) : ℕ → List GridComplex
  | 0 => []
  | k+1 => a :: gridRowRun (gridCoeffStep a p q j) p q (j+1) k

/-- Total coordinate lookup, with zero beyond a finite row. -/
def gridRowAt : List GridComplex → ℕ → GridComplex
  | [], _ => (0,0)
  | x :: _, 0 => x
  | _ :: xs, i+1 => gridRowAt xs i

theorem grid_row_run_at (a : GridComplex) (p : ℤ) (q j k i : ℕ) (hi : i < k) :
    gridRowAt (gridRowRun (gridCoefficient a p q j) p q j k) i =
      gridCoefficient a p q (j+i) := by
  induction i generalizing j k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => rfl
  | succ i ih =>
    cases k with
    | zero => omega
    | succ k =>
      change gridRowAt (gridRowRun (gridCoefficient a p q (j+1)) p q (j+1) k) i =
        gridCoefficient a p q (j+(i+1))
      rw [show j+(i+1) = j+1+i by omega]
      exact ih (j+1) k (by omega)

/-- Pointwise addition, treating missing coordinates as zero. -/
def gridRowsAdd : List GridComplex → List GridComplex → List GridComplex
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => gridAdd x y :: gridRowsAdd xs ys

theorem grid_rows_add_at (xs ys : List GridComplex) (i : ℕ) :
    gridRowAt (gridRowsAdd xs ys) i = gridAdd (gridRowAt xs i) (gridRowAt ys i) := by
  induction i generalizing xs ys with
  | zero =>
    cases xs <;> cases ys <;> simp [gridRowsAdd, gridRowAt, gridAdd]
  | succ i ih =>
    cases xs <;> cases ys <;> simp [gridRowsAdd, gridRowAt, ih, gridAdd]

def calibrationGridRow (n : ℕ) : List GridComplex :=
  gridRowRun (expTablePair n) (calibrationCoeffNumerator n)
    (calibrationCoeffDenominator n) 0 31

theorem calibration_grid_row_at (n j : ℕ) (hj : j < 31) :
    gridRowAt (calibrationGridRow n) j = calibrationCoeffGrid n j := by
  simpa only [calibrationGridRow, calibrationCoeffGrid, gridCoefficient, Nat.zero_add] using
    grid_row_run_at (expTablePair n) (calibrationCoeffNumerator n)
      (calibrationCoeffDenominator n) 0 31 j hj

def gridDirichletRows : ℕ → List GridComplex
  | 0 => []
  | m+1 => gridRowsAdd (gridDirichletRows m) (calibrationGridRow (m+1))

theorem grid_dirichlet_rows_at (m j : ℕ) (hj : j < 31) :
    gridRowAt (gridDirichletRows m) j = gridDirichletSum j m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [gridDirichletRows, grid_rows_add_at, ih, calibration_grid_row_at (m+1) j hj,
      gridDirichletSum]

private theorem dirichlet_prefix_000 : gridDirichletRows 0 = [] := rfl

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_008 :
    gridDirichletRows 8 = [(402821238882806102,-5359075404751412), (385459789916189869,37575250835013906), (-146980215618679969,-20351885231626687), (47190543061264411,4121388145019288), (-14222664657029723,365466364790903), (3968970668444945,-539682371419273), (-990787023586470,215637685637196), (218064005832112,-59905389230786), (-42380809863808,13421181933369), (7333245866138,-2570086610107), (-1140736577854,433587106449), (161011955621,-65637957182), (-20791475552,9027685117), (2473794730,-1138410184), (-272876429,132561992), (28054784,-14337631), (-2700877,1447531), (244469,-137010), (-20884,12201), (1688,-1028), (-132,78), (8,-7), (-2,-1), (0,0), (0,0), (0,0), (0,0), (0,0), (0,0), (0,0), (0,0)] := by
  have hk1 : Nat.log 2 1 = 0 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp1 : logTablePair 1 = (0,9690758392253408870400) := by rfl
  have he1 : expTablePair 1 = (1000000000000000000,0) := by rfl
  have hk2 : Nat.log 2 2 = 1 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp2 : logTablePair 2 = (0,20810745184082965421442151219200) := by rfl
  have he2 : expTablePair 2 = (-404157293324745390,115903311208319458) := by rfl
  have hk3 : Nat.log 2 3 = 1 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp3 : logTablePair 3 = (8520233995689567755175156837161600,21013482603826560080051422119140625) := by rfl
  have he3 : expTablePair 3 = (-239825538900086149,-81447779596755593) := by rfl
  have hk4 : Nat.log 2 4 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp4 : logTablePair 4 = (0,44690734985512918117896448321175263641600) := by rfl
  have he4 : expTablePair 4 = (149909540198531800,-93686337090660007) := by rfl
  have hk5 : Nat.log 2 5 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp5 : logTablePair 5 = (384175825886965898795344795051793676981504,1721653274873292859730305796744428723241325) := by rfl
  have he5 : expTablePair 5 = (-114649277099393987,68877333576327497) := by rfl
  have hk6 : Nat.log 2 6 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp6 : logTablePair 6 = (18297063182877049238426716683639934733516800,45126110279250000000000000000000000000000000) := by rfl
  have he6 : expTablePair 6 = (106367308017836640,5121140078295576) := by rfl
  have hk7 : Nat.log 2 7 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp7 : logTablePair 7 = (484720177639790424911208561810117114415702272,866166016202039495523480749706981071594822175) := by rfl
  have he7 : expTablePair 7 = (-45095022682927359,-75365772091075697) := by rfl
  have hk8 : Nat.log 2 8 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp8 : logTablePair 8 = (0,95972622598490508550945558927000930812424932556800) := by rfl
  have he8 : expTablePair 8 = (-49728477326409453,55239028510797354) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 0) (calibrationGridRow 1)) (calibrationGridRow 2)) (calibrationGridRow 3)) (calibrationGridRow 4)) (calibrationGridRow 5)) (calibrationGridRow 6)) (calibrationGridRow 7)) (calibrationGridRow 8) = _
  simp only [dirichlet_prefix_000, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk1, hp1, he1, hk2, hp2, he2, hk3, hp3, he3, hk4, hp4, he4, hk5, hp5, he5, hk6, hp6, he6, hk7, hp7, he7, hk8, hp8, he8]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_016 :
    gridDirichletRows 16 = [(485919037077667780,-9303276706256604), (235955663184802661,46859136551969940), (-10189978247625243,-30831367066650078), (-37653420654065861,11869930037570530), (25874655136155613,-3907032926961087), (-11411061559735823,1344819216550069), (3987950753107807,-478439232436179), (-1178347191267518,159686868471392), (303379589282433,-47452134008781), (-69311095610469,12432681992234), (14235292414365,-2891018933377), (-2655118862053,602810414977), (453483961543,-113837654397), (-71421614038,19640474385), (10434567258,-3118923843), (-1421455657,458767401), (181367721,-62845610), (-21760851,8055592), (2463811,-970184), (-264078,110179), (26861,-11847), (-2606,1202), (235,-122), (-26,7), (0,-3), (-1,0), (0,0), (0,0), (0,0), (0,0), (0,0)] := by
  have hk9 : Nat.log 2 9 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp9 : logTablePair 9 = (74033316732414876867759909884154952548944493986816,628556704451032831907168600156262557764266656091525) := by rfl
  have he9 : expTablePair 9 = (50882548307475053,39066515268014720) := by rfl
  have hk10 : Nat.log 2 10 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp10 : logTablePair 10 = (825011304049154363996625845895638234387573838446592,3697222255316045688185989388548272318262262995353600) := by rfl
  have he10 : expTablePair 10 = (38353230485433484,-41125507553094041) := by rfl
  have hk11 : Nat.log 2 11 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp11 : logTablePair 11 = (6292683249776030629554764676001715346636310502694912,19760117828337745725477254622413846115087077355235575) := by rfl
  have he11 : expTablePair 11 = (-27515309195585960,-41650174716349119) := by rfl
  have hk12 : Nat.log 2 12 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp12 : logTablePair 12 = (39292643991651296834012227324445548960014565533286400,96907583922534088704000000000000000000000000000000000) := by rfl
  have he12 : expTablePair 12 = (-43582680398964449,10258577090801673) := by rfl
  have hk13 : Nat.log 2 13 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp13 : logTablePair 13 = (213511987274677608283427799279198639325141540184448000,439770443099682540980582634384181194199532182605391425) := by rfl
  have he13 : expTablePair 13 = (-8802086884848447,39542990622544263) := by rfl
  have hk14 : Nat.log 2 14 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp14 : logTablePair 14 = (1040928655337105171643792238404823784172665703556448256,1860077356247182880886844110038522642695397902280294400) := by rfl
  have he14 : expTablePair 14 = (26960624847077143,25232964009693246) := by rfl
  have hk15 : Nat.log 2 15 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp15 : logTablePair 15 = (4638431809166940150174560880231786047418278560960550912,7378886274696208769160373818523813417334897746520831475) := by rfl
  have he15 : expTablePair 15 = (33105730549204406,-7180614590824938) := by rfl
  have hk16 : Nat.log 2 16 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp16 : logTablePair 16 = (0,206099637685933636596359762733954924600461897893230831206400) := by rfl
  have he16 : expTablePair 16 = (13695740485070448,-28088951432290996) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 8) (calibrationGridRow 9)) (calibrationGridRow 10)) (calibrationGridRow 11)) (calibrationGridRow 12)) (calibrationGridRow 13)) (calibrationGridRow 14)) (calibrationGridRow 15)) (calibrationGridRow 16) = _
  simp only [dirichlet_prefix_008, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk9, hp9, he9, hk10, hp10, he10, hk11, hp11, he11, hk12, hp12, he12, hk13, hp13, he13, hk14, hp14, he14, hk15, hp15, he15, hk16, hp16, he16]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_024 :
    gridDirichletRows 24 = [(472376357597343484,12405363527792339), (256236687697038521,-5577782798236639), (-21748562915149725,31827442949131919), (-37291102456656406,-37610203270276502), (30276337574290379,25183631544408010), (-15438421639512019,-12252485238076716), (6257542909855560,4789333646076025), (-2149798172650481,-1581333848073645), (644179078017442,453935342061073), (-171321533840475,-115436335806421), (40958228162460,26359215151814), (-8891451736441,-5461155222147), (1767304036770,1035254197168), (-323883459157,-180822240631), (55054507466,29273100112), (-8724858406,-4414752867), (1294895790,622994356), (-180691633,-82581766), (23789749,10317899), (-2964503,-1218790), (350612,136466), (-39467,-14532), (4227,1462), (-443,-149), (37,6), (-7,-4), (0,-1), (0,0), (0,0), (0,0), (0,0)] := by
  have hk17 : Nat.log 2 17 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp17 : logTablePair 17 = (32434639782882027724670598659520536097546700909598441212416,535007704973249999128635661047542791836741103184491272124725) := by rfl
  have he17 : expTablePair 17 = (-11149748481040980,-26737739710981537) := by rfl
  have hk18 : Nat.log 2 18 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp18 : logTablePair 18 = (158985337090065739625447864866176334897074220496321687584768,1349815244649361823231777222814624087593418082668189528883200) := by rfl
  have he18 : expTablePair 18 = (-25092491478347997,-9891561238797048) := by rfl
  have hk19 : Nat.log 2 19 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp19 : logTablePair 19 = (569754102541050553142554513028912846795281731123385634035200,3315410245701321929497568855327747754170559346675872802734375) := by rfl
  have he19 : expTablePair 19 = (-23397334641044719,9384315613610842) := by rfl
  have hk20 : Nat.log 2 20 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp20 : logTablePair 20 = (1771698284860715184910593931235051022870906112456650041327616,7939724336312889187400318994608933262119261557997355977932800) := by rfl
  have he20 : expTablePair 20 = (-10734155322726562,21066440228062464) := by rfl
  have hk21 : Nat.log 2 21 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp21 : logTablePair 21 = (5048291254990720216515285178951149742229702069821646239552000,18564418340006836882537630319037305180690654842061461084103025) := by rfl
  have he21 : expTablePair 21 = (4676563322231407,21747526374753067) := by rfl
  have hk22 : Nat.log 2 22 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp22 : logTablePair 22 = (13513434380937525439316002662201701726852128607587983452798976,42434529918908579966644301297566148820937824716479484500377600) := by rfl
  have he22 : expTablePair 22 = (15947906051511388,13644106435173276) := by rfl
  have hk23 : Nat.log 2 23 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp23 : logTablePair 23 = (34452779198797384218426067932802411143889360512399363712163328,94935953844466974131752762009878685095664329464352161751399075) := by rfl
  have he23 : expTablePair 23 = (19781325976319981,1693008252183423) := by rfl
  have hk24 : Nat.log 2 24 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp24 : logTablePair 24 = (84380310458756608469035428411305607058014685324556943700787200,208107451840829654214421512192000000000000000000000000000000000) := by rfl
  have he24 : expTablePair 24 = (16425255092773186,-9197455719955544) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 16) (calibrationGridRow 17)) (calibrationGridRow 18)) (calibrationGridRow 19)) (calibrationGridRow 20)) (calibrationGridRow 21)) (calibrationGridRow 22)) (calibrationGridRow 23)) (calibrationGridRow 24) = _
  simp only [dirichlet_prefix_016, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk17, hp17, he17, hk18, hp18, he18, hk19, hp19, he19, hk20, hp20, he20, hk21, hp21, he21, hk22, hp22, he22, hk23, hp23, he23, hk24, hp24, he24]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_032 :
    gridDirichletRows 32 = [(419294099898839088,-9890996191494549), (389383043376411270,44312297684338724), (-188716607577550457,-23390898336673469), (102283644381387625,2584981053649405), (-57223730810486739,3620380987397807), (28442171900745813,-3213029008997119), (-12079671920349296,1734186064591111), (4418163963699864,-739331074871861), (-1414193596611550,267217583918292), (402078222263235,-84418983998755), (-102799272941171,23729116510143), (23873683615657,-6009342842505), (-5078270146262,1384575671164), (996361153330,-292567342153), (-181388486933,57079269080), (30798222211,-10341310290), (-4899016435,1748570464), (732941775,-277137486), (-103495988,41331633), (13836429,-5820111), (-1756275,776170), (212176,-98319), (-24469,11842), (2683,-1375), (-294,139), (21,-23), (-6,-4), (0,-1), (0,0), (0,0), (0,0)] := by
  have hk25 : Nat.log 2 25 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp25 : logTablePair 25 = (199683322826916985063025943010101267874443868087115433604471296,447432430045315797475397418351332100786071644023881545965854925) := by rfl
  have he25 : expTablePair 25 = (8400369658828938,-15793473006119529) := by rfl
  have hk26 : Nat.log 2 26 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp26 : logTablePair 26 = (458513501324354248260410548340705264494591212831636983906304000,944399835430282690746891092852791664412607811394828121826918400) := by rfl
  have he26 : expTablePair 26 = (-1025735937242814,-17001779075470539) := by rfl
  have hk27 : Nat.log 2 27 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp27 : logTablePair 27 = (1024843898158419860832711779768093500287261017118568982920193536,1958619271508741377882424275586739670260725311001315098025742975) := by rfl
  have he27 : expTablePair 27 = (-9021053643287321,-13513418656968575) := by rfl
  have hk28 : Nat.log 2 28 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp28 : logTablePair 28 = (2235377266071061283761277112683676680832280806957888074718117888,3994485706555895882770029464632840025266113640000434136625971200) := by rfl
  have he28 : expTablePair 28 = (-13820917244862377,-7073260744696809) := by rfl
  have hk29 : Nat.log 2 29 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp29 : logTablePair 29 = (4767810179118615921514111418881138007126871716318832890870899200,8017072802750826160098918698469310641481191851198673248291015625) := by rfl
  have he29 : expTablePair 29 = (-14856967065070416,271196743800466) := by rfl
  have hk30 : Nat.log 2 30 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp30 : logTablePair 30 = (9960956462549060474694533835878246986665305825971754256591486976,15846037615361744499366109464847208812329692650405534483926220800) := by rfl
  have he30 : expTablePair 30 = (-12547665444717411,6739161548059186) := by rfl
  have hk31 : Nat.log 2 31 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp31 : logTablePair 31 = (20413839240774321487299191555855155997406722436030105829822656000,30864659942175697394897848004511900094927172146592967802782121275) := by rfl
  have he31 : expTablePair 31 = (-7930657097000978,11135477217234452) := by rfl
  have hk32 : Nat.log 2 32 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp32 : logTablePair 32 = (0,442595601789267044203856966796327974948564858972758859905192112947200) := by rfl
  have he32 : expTablePair 32 = (-2279630925152017,12939736254874460) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 24) (calibrationGridRow 25)) (calibrationGridRow 26)) (calibrationGridRow 27)) (calibrationGridRow 28)) (calibrationGridRow 29)) (calibrationGridRow 30)) (calibrationGridRow 31)) (calibrationGridRow 32) = _
  simp only [dirichlet_prefix_024, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk25, hp25, he25, hk26, hp26, he26, hk27, hp27, he27, hk28, hp28, he28, hk29, hp29, he29, hk30, hp30, he30, hk31, hp31, he31, hk32, hp32, he32]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_040 :
    gridDirichletRows 40 = [(477860635473025055,-9658444464142043), (233808635796457647,46604162678172203), (17954079136033495,-30301951893521045), (-80783503807349727,12132532532355685), (64418739723497121,-5000515379724017), (-36232166405611979,2581245109862589), (16580540021680531,-1370136496934288), (-6470179588803403,643917415079783), (2206018323829546,-260481545781969), (-668048601831825,91605968895486), (181948605121856,-28440630616281), (-45019206818053,7902605296467), (10203756784779,-1987483104523), (-2133365870630,456598173597), (413900928107,-96554273813), (-74899917704,18914670292), (12698781378,-3451365287), (-2025099006,589385917), (304822987,-94583864), (-43442816,14315981), (5878531,-2050316), (-757197,278635), (93034,-36046), (-10947,4429), (1217,-538), (-145,49), (8,-15), (-7,-4), (0,0), (0,0), (0,0)] := by
  have hk33 : Nat.log 2 33 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp33 : logTablePair 33 = (22023830842001724101714450708882271409841620902722451670155409241600,715718027439213365525580927759576584009568268549628555774688720703125) := by rfl
  have he33 : expTablePair 33 = (3206559605370330,12229836435529839) := by rfl
  have hk34 : Nat.log 2 34 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp34 : logTablePair 34 = (69652858562509424851812756807691070789675273119709378749952654573568,1148920297984062650544759330649268696049669404698175734086565153996800) := by rfl
  have he34 : expTablePair 34 = (7605244734078147,9513959743119281) := by rfl
  have hk35 : Nat.log 2 35 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp35 : logTablePair 35 = (164101943067441567809471469511923880019527831335513336116578072846848,1831246400789215326435405311061811229928447471307830808219104932432775) := by rfl
  have he35 : expTablePair 35 = (10361105175932888,5534606368315473) := by rfl
  have hk36 : Nat.log 2 36 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp36 : logTablePair 36 = (341418411672684079090674934476627387476038651558197268236053893873664,2898706165705624009025708099973257763373785004957449223041495701913600) := by rfl
  have he36 : expTablePair 36 = (11287778139259811,1089443768221109) := by rfl
  have hk37 : Nat.log 2 37 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp37 : logTablePair 37 = (661702107048734704651259895163403376223536432417651614164167046848000,4557741746084608759813432556493872205003992808818261372338289634831825) := by rfl
  have he37 : expTablePair 37 = (10509046734066568,-3105938220711115) := by rfl
  have hk38 : Nat.log 2 38 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp38 : logTablePair 38 = (1223537618587821311614990829678193289709996721140603319488704256409600,7119789289055251135579837972570415982750000000000000000000000000000000) := by rfl
  have he38 : expTablePair 38 = (8368530186496509,-6504568156448305) := by rfl
  have hk39 : Nat.log 2 39 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp39 : logTablePair 39 = (2186349144686271718205342021185449575175906695333152093408048324971008,11051893994605303586426219151441969415655906161486229493201111963612675) := by rfl
  have he39 : expTablePair 39 = (5331654015425720,-8766508603184102) := by rfl
  have hk40 : Nat.log 2 40 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp40 : logTablePair 40 = (3804693095928031817180796809295308516060944891443905072609579570823168,17050428181859582141578192670906484335124412021634325589845736842854400) := by rfl
  have he40 : expTablePair 40 = (1896616983555994,-9758279607489674) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 32) (calibrationGridRow 33)) (calibrationGridRow 34)) (calibrationGridRow 35)) (calibrationGridRow 36)) (calibrationGridRow 37)) (calibrationGridRow 38)) (calibrationGridRow 39)) (calibrationGridRow 40) = _
  simp only [dirichlet_prefix_032, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk33, hp33, he33, hk34, hp34, he34, hk35, hp35, he35, hk36, hp36, he36, hk37, hp37, he37, hk38, hp38, he38, hk39, hp39, he39, hk40, hp40, he40]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_048 :
    gridDirichletRows 48 = [(427865437597136665,-27173870950623096), (374587234110866159,94178570363834785), (-180276325054358808,-94851182805321832), (105325666998975987,70461187087360310), (-66644691328759192,-44488485881963061), (37616067127184027,23942704309356445), (-18098903116441180,-10987750627869446), (7490669553239993,4350400135396033), (-2712269477419250,-1508489518634427), (872295233171996,464524486035763), (-252279461601257,-128551205648669), (66276702978922,32286554664420), (-15948281516517,-7420024902950), (3539769740498,1571156525582), (-729001845797,-308323903196), (140024203231,56357624160), (-25196494009,-9637148151), (4264291737,1547558947), (-681140477,-234153239), (103005387,33480183), (-14788724,-4535726), (2020874,583528), (-263463,-71462), (32812,8320), (-3936,-948), (434,86), (-58,-23), (-3,-8), (-4,0), (0,0), (0,0)] := by
  have hk41 : Nat.log 2 41 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp41 : logTablePair 41 = (6480391481014913505813662198231909155581064468123521700569380160751104,26147884872483387122597313556125248599234171169559267208430917823047725) := by rfl
  have he41 : expTablePair 41 = (-1475935126307401,-9525066262165971) := by rfl
  have hk42 : Nat.log 2 42 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp42 : logTablePair 42 = (10841122920433970056709594463854347862237700254853739575878610845696000,39866784819795986413452857854801635977518866619739010289099598934835200) := by rfl
  have he42 : expTablePair 42 = (-4410677491798966,-8247392222006717) := by rfl
  have hk43 : Nat.log 2 43 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp43 : logTablePair 43 = (17857964343401759168770595019471880156673434101122638563663462241497600,60440363211832890773900477262257913135812259497470222413539886474609375) := by rfl
  have he43 : expTablePair 43 = (-6643243898054758,-6192217042571057) := by rfl
  have hk44 : Nat.log 2 44 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp44 : logTablePair 44 = (29019879361384338790515132021802622136188308698788203186180380791144448,91127459111422941485269022468908486791298458603329929092030345825484800) := by rfl
  have he44 : expTablePair 44 = (-8026859658291494,-3665950008465008) := by rfl
  have hk45 : Nat.log 2 45 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp45 : logTablePair 45 = (46590916271475835873064743950495560224422819766422621366207956944383488,136659674111877224082402712818299218807764258356639218637306865109226025) := by rfl
  have he45 : expTablePair 45 = (-8524444784206750,-974293481282770) := by rfl
  have hk46 : Nat.log 2 46 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp46 : logTablePair 46 = (73986779957571923874243241182630340746475376821554534817475325585260544,203873408488275562223978053995050090706680463221580866274580554684825600) := by rfl
  have he46 : expTablePair 46 = (-8190992427295030,1608479547967715) := by rfl
  have hk47 : Nat.log 2 47 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp47 : logTablePair 47 = (116322660475338368815582837724332573566052327434222386494681683706944000,302599168560871033840165762220543981730196133172914363768137512465426075) := by rfl
  have he47 : expTablePair 47 = (-7150673422105033,3860052720097601) := by rfl
  have hk48 : Nat.log 2 48 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp48 : logTablePair 48 = (181205336923343195099191896845953409487799924078351609442297116727705600,446907349855129181178964483211752636416000000000000000000000000000000000) := by rfl
  have he48 : expTablePair 48 = (-5572371067828958,5620960261945154) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 40) (calibrationGridRow 41)) (calibrationGridRow 42)) (calibrationGridRow 43)) (calibrationGridRow 44)) (calibrationGridRow 45)) (calibrationGridRow 46)) (calibrationGridRow 47)) (calibrationGridRow 48) = _
  simp only [dirichlet_prefix_040, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk41, hp41, he41, hk42, hp42, he42, hk43, hp43, he43, hk44, hp44, he44, hk45, hp45, he45, hk46, hp46, he46, hk47, hp47, he47, hk48, hp48, he48]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_056 :
    gridDirichletRows 56 = [(447161270924691496,15352657529196689), (317166113542066792,-29940802544975399), (-94851458672542571,86294825043707563), (20614049217023490,-105803922254277146), (-3650162393557926,84160082076271305), (145080248606112,-51180376686843933), (472771182059851,25571772200053935), (-398065820885450,-10901392223891734), (219441692725001,4059384693399834), (-96058411795469,-1342423363719974), (35555066096221,399267289661065), (-11493751485925,-107888667295073), (3311672077703,26707890257890), (-862665188000,-6099395934862), (205342407179,1292705829361), (-45039087266,-255566911183), (9164769737,47341431549), (-1739903233,-8249269042), (309655164,1356870022), (-51876615,-211328772), (8210403,31252690), (-1231530,-4399688), (175535,590924), (-23868,-75911), (3073,9314), (-402,-1118), (34,108), (-18,-26), (-4,0), (0,0), (0,0)] := by
  have hk49 : Nat.log 2 49 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp49 : logTablePair 49 = (279871783099690133206684371843823804340631154595973664066942910279013888,656845888231782591081110032947308418807276590502414004166247027737081925) := by rfl
  have he49 : expTablePair 49 = (-3646438532110235,6797242403926785) := by rfl
  have hk50 : Nat.log 2 50 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp50 : logTablePair 50 = (428816670549109359676308462013972371584435923810949433154031807845367808,960853827107219574074495638210900805455576801697762541450633817777766400) := by rfl
  have he50 : expTablePair 50 = (-1564554847351155,7356677961182874) := by rfl
  have hk51 : Nat.log 2 51 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp51 : logTablePair 51 = (652106152338942819696662791066310710175432153512415965486371131279081984,1399100024032788807487467129081008303906113454745774862563237484758465975) := by rfl
  have he51 : expTablePair 51 = (496264907170624,7320515091999467) := by rfl
  have hk52 : Nat.log 2 52 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp52 : logTablePair 52 = (984650246481277092298564098328378088289649614000428200010827004116992000,2028083203760423122396389528738219770476778800007461463393859150230323200) := by rfl
  have he52 : expTablePair 52 = (2385121151341331,6752506821295655) := by rfl
  have hk53 : Nat.log 2 53 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp53 : logTablePair 53 = (1476807814694407713243599167504468833545030372933596095902528022406233600,2926945241405781507059785538149357576688130647370242513716220855712890625) := by rfl
  have he53 : expTablePair 53 = (3984263924819394,5746808343981501) := by rfl
  have hk54 : Nat.log 2 54 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp54 : logTablePair 54 = (2200835513047783964656684210548958024001976336969974967981106907555299328,4206102858222694398063494998420769047517819501995038679505800121863372800) := by rfl
  have he54 : expTablePair 54 = (5212174591495275,4415976720119662) := by rfl
  have hk55 : Nat.log 2 55 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp55 : logTablePair 55 = (3259876957181687957537339044016558715377305530349745483155443699122416128,6019005380785860842903557561237415751343771978041995124656276171053444275) := by rfl
  have he55 : expTablePair 55 = (6023363285890537,2879981292372718) := by rfl
  have hk56 : Nat.log 2 56 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp56 : logTablePair 56 = (4800436125998549312883230535084849068606238063486309265071360373816295424,8578092736998512806239163219777218278058885890410691021305271044118937600) := by rfl
  have he56 : expTablePair 56 = (6405638846299060,1256819844941123) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 48) (calibrationGridRow 49)) (calibrationGridRow 50)) (calibrationGridRow 51)) (calibrationGridRow 52)) (calibrationGridRow 53)) (calibrationGridRow 54)) (calibrationGridRow 55)) (calibrationGridRow 56) = _
  simp only [dirichlet_prefix_048, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk49, hp49, he49, hk50, hp50, he50, hk51, hp51, he51, hk52, hp52, he52, hk53, hp53, he53, hk54, hp54, he54, hk55, hp55, he55, hk56, hp56, he56]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_064 :
    gridDirichletRows 64 = [(474193003060377873,-15586949314539479), (235641333674512258,64358999791362623), (28088321731528285,-57419700413747303), (-102986675813102624,40219694368417329), (89552415218290868,-27123356067079814), (-56081527296400557,16669898686885151), (28740548779998169,-8904081463600915), (-12579873550036527,4114638712872147), (4813081652007088,-1663654953154175), (-1635866977884733,596538077818592), (500108965213867,-191991158448997), (-138911490385149,56025328182378), (35348699156180,-14949230161058), (-8298496092084,3673501859942), (1807994310514,-836392445117), (-367444822747,177373049014), (69971921990,-35196515915), (-12534208549,6561355783), (2119445240,-1153236134), (-339350015,191714970), (51592218,-30230771), (-7466665,4533310), (1030985,-648034), (-136141,88458), (17190,-11590), (-2112,1430), (230,-196), (-45,5), (-4,-7), (0,0), (0,0)] := by
  have hk57 : Nat.log 2 57 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp57 : logTablePair 57 = (7029609861169409592079290322189198656069258242982813222091346252258240000,12176377569208441625465476245281299107491527652270165111790281397584495325) := by rfl
  have he57 : expTablePair 57 = (6375610058877971,-344937594247368) := by rfl
  have hk58 : Nat.log 2 58 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp58 : logTablePair 58 = (10238794396425178743844005673297322325936264472188388387589824511056281600,17216532748732928597303057967444287232413250000000000000000000000000000000) := by rfl
  have he58 : expTablePair 58 = (5973118995438358,-1831577819287490) := by rfl
  have hk59 : Nat.log 2 59 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp59 : logTablePair 59 = (14836164121733997976743215340366740005080301204100442616481818984775520768,24249961997339385747547727645095468901898258064987638328167915940618076175) := by rfl
  have he59 : expTablePair 59 = (5255211935610772,-3127715944492215) := by rfl
  have hk60 : Nat.log 2 60 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp60 : logTablePair 60 = (21390991121764031767169629207531251122769018310193475975904614496964968448,34029106664582259917142666441137411742919515751611665872931678006437478400) := by rfl
  have he60 : expTablePair 60 = (4290139365493584,-4177997263518761) := by rfl
  have hk61 : Nat.log 2 61 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp61 : logTablePair 61 = (30693887929720400120099324984492812064138514895320154924882663659121380864,47577246678166359950113651867247077935075047523416593765976514995082459225) := by rfl
  have he61 : expTablePair 61 = (3151757952639840,-4947290987620805) := by rfl
  have hk62 : Nat.log 2 62 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp62 : logTablePair 62 = (43838385962463590252270053549818626160920066836649378305253624499929088000,66281352526902935698539327220078735675265749935689457268265094344815411200) := by rfl
  have he62 : expTablePair 62 = (1914594225248323,-5419673749597017) := by rfl
  have hk63 : Nat.log 2 63 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp63 : logTablePair 63 = (62331001139019913767361656644148236349260162372832654654003901017625049600,92015219052963637399846942268376453384231204889880376867949962615966796875) := by rfl
  have he63 : expTablePair 63 = (649728415990993,-5596507931308367) := by rfl
  have hk64 : Nat.log 2 64 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp64 : logTablePair 64 = (0,950466817519170519333076014725993272646996675711425729093522892852681087385600) := by rfl
  have he64 : expTablePair 64 = (-578428813613464,-5493905553664145) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 56) (calibrationGridRow 57)) (calibrationGridRow 58)) (calibrationGridRow 59)) (calibrationGridRow 60)) (calibrationGridRow 61)) (calibrationGridRow 62)) (calibrationGridRow 63)) (calibrationGridRow 64) = _
  simp only [dirichlet_prefix_056, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk57, hp57, he57, hk58, hp58, he58, hk59, hp59, he59, hk60, hp60, he60, hk61, hp61, he61, hk62, hp62, he62, hk63, hp63, he63, hk64, hp64, he64]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_072 :
    gridDirichletRows 72 = [(443071951449632141,-34339020038875797), (333165449564008523,122605820305211332), (-124725363911322093,-147882835551118422), (56654027528449234,133886591990253669), (-35533564994741925,-99862499420851034), (22331086237792295,61860323812907043), (-12223627127328918,-32300509931112830), (5764290011991128,14497378810788428), (-2375145427097524,-5695357141910306), (868022814624461,1988150504985936), (-284897348449275,-624302368794879), (84837122667322,178117485062963), (-23114271335391,-46557166746284), (5802867767292,11226997882673), (-1350487884074,-2512572545054), (292874817258,524537735390), (-59454485836,-102606930662), (11343035549,18880902874), (-2041034456,-3279631568), (347469990,539425025), (-56125573,-84246352), (8623620,12524954), (-1263361,-1776677), (176800,240922), (-23723,-31331), (3018,3879), (-393,-493), (22,36), (-16,-13), (0,0), (0,0)] := by
  have hk65 : Nat.log 2 65 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp65 : logTablePair 65 = (18756763587488806969061267597585031590224069067538023827420392390325516045824,1209787017459994396849448879040082110477890377420860626946523976930508740522325) := by rfl
  have he65 : expTablePair 65 = (-1714462857400639,-5139839563758341) := by rfl
  have hk66 : Nat.log 2 66 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp66 : logTablePair 66 = (47295816599516774096239271662626686209732787158411463644129030965084081356800,1536992760504526016449231968064359989564246132250000000000000000000000000000000) := by rfl
  have he66 : expTablePair 66 = (-2713432989404996,-4571126715738830) := by rfl
  have hk67 : Nat.log 2 67 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp67 : logTablePair 67 = (89288177584682391076400491529480375449139172039290762449388721921445445171712,1949117701687402066766709396432903787534446146889919472594417254602046112303175) := by rfl
  have he67 : expTablePair 67 = (-3541586191881560,-3830464583642547) := by rfl
  have hk68 : Nat.log 2 68 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp68 : logTablePair 68 = (149578374799445775715152718402317255156438096254509837377762006470929693016064,2467287552776061906652408954664729747924947242395226764381294884694729844326400) := by rfl
  have he68 : expTablePair 68 = (-4176414563727475,-2963663171350389) := by rfl
  have hk69 : Nat.log 2 69 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp69 : logTablePair 69 = (234521061943193077607994553980721722054824253132807415521079781212098069952000,3117660139419555501392756441533970266316371393504861712045231671165723459182225) := by rfl
  have he69 : expTablePair 69 = (-4606175399449888,-2017171694693071) := by rfl
  have hk70 : Nat.log 2 70 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp70 : logTablePair 70 = (352406239342357728066323160299387073362649938473916890996279233153958888341504,3932571701153694208271015033757593133534109154660515835001151843595529171763200) := by rfl
  have he70 : expTablePair 70 = (-4828995428080463,-1035965131768003) := by rfl
  have hk71 : Nat.log 2 71 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp71 : logTablePair 71 = (513994724988781994773588343860190909921904073316841068658444758756578233868800,4951932586330764707236627644093046773376891589574071158538572490215301513671875) := by rfl
  have he71 : expTablePair 71 = (-4851676180275138,-61824081316476) := by rfl
  have hk72 : Nat.log 2 72 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp72 : logTablePair 72 = (733190456193221388117163131072028752793752996037198353895195541140420817846272,6224924091209605941018912556313720284134256610013721142271916845321738308812800) := by rfl
  have he72 : expTablePair 72 = (-4688308000525573,867984217931339) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 64) (calibrationGridRow 65)) (calibrationGridRow 66)) (calibrationGridRow 67)) (calibrationGridRow 68)) (calibrationGridRow 69)) (calibrationGridRow 70)) (calibrationGridRow 71)) (calibrationGridRow 72) = _
  simp only [dirichlet_prefix_064, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk65, hp65, he65, hk66, hp66, he66, hk67, hp67, he67, hk68, hp68, he68, hk69, hp69, he69, hk70, hp70, he70, hk71, hp71, he71, hk72, hp72, he72]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_080 :
    gridDirichletRows 80 = [(425847626604689595,-6935990087929960), (388163208076092155,34519286744130502), (-212531927103066945,-6300783813510232), (150114273106178451,-17830088521427150), (-110143615654560412,22075031444288886), (69981531041587828,-16545637158232890), (-37584521326027621,9713788618137333), (17334056817335826,-4800781945543111), (-6993655933653368,2061044566851004), (2506860648752264,-783060674771880), (-808282957957932,266823186143663), (236795319803278,-82397605255576), (-63557626068116,23258946073455), (15738999830125,-6044645011543), (-3617282144157,1455176724118), (775547678776,-326225652255), (-155809470406,68418943972), (29447088220,-13478689696), (-5253682069,2503163144), (887575405,-439633051), (-142389029,73231586), (21745466,-11599568), (-3168690,1751179), (441431,-252569), (-58951,34823), (7515,-4640), (-949,557), (84,-92), (-27,-2), (0,-7), (0,0)] := by
  have hk73 : Nat.log 2 73 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp73 : logTablePair 73 = (1027882193450965151554683497638968518319524129919939651896149136678124543450624,7812058417831435466951840812767912288708311607553854365936857451038493139660525) := by rfl
  have he73 : expTablePair 73 = (-4358787566686776,1721636150320620) := by rfl
  have hk74 : Nat.log 2 74 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp74 : logTablePair 74 = (1420994454734303317328690167461603038468036481349163947978353920646529941504000,9787675871523665336176905945821426772447778331646806500886516515089235417497600) := by rfl
  have he74 : expTablePair 74 = (-3887319359274707,2473320898637769) := by rfl
  have hk75 : Nat.log 2 75 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp75 : logTablePair 75 = (1941796281862118516000791282740047499810385248813765557771967806325369147165184,12242967828318799307347712651190518565780037202597492866963031238519731810716575) := by rfl
  have he75 : expTablePair 75 = (-3300966488858317,3103486718293006) := by rfl
  have hk76 : Nat.log 2 76 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp76 : logTablePair 76 = (2627527028630207118639105278403873191835544620783061537456512111347615190220800,15289631075451697182191133044584440851513475072000000000000000000000000000000000) := by rfl
  have he76 : expTablePair 76 = (-2628301521968305,3598809018918196) := by rfl
  have hk77 : Nat.log 2 77 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp77 : logTablePair 77 = (3525411115708588891869292719183527214841468480545093368590033725844955666744832,19064279331632754235175869598227747901383529288716974001971724524709674889672425) := by rfl
  have he77 : expTablePair 77 = (-1898194082923145,3951928095431661) := by rfl
  have hk78 : Nat.log 2 78 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp78 : logTablePair 78 = (4695149037032554604930835896743022538218806351801662032890752369469029754077184,23733761632844289665926060386186064941037173676414125213824715117275390568038400) := by rfl
  have he78 : expTablePair 78 = (-1138759480973214,4161004743575954) := by rfl
  have hk79 : Nat.log 2 79 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp79 : logTablePair 79 = (6211990319106130183253363839830342210353415885141205823073851144357509045056000,29501565458650624599895078584400947364133169646270035125901758703503795034800475) := by rfl
  have he79 : expTablePair 79 = (-376481675915020,4229140263611471) := by rfl
  have hk80 : Nat.log 2 80 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp80 : logTablePair 80 = (8170516209163943712219486607572249441356024525804921252693324816497611179556864,36615515711941822881151989674165120446847826862074336439701674712540969644851200) := by rfl
  have he80 : expTablePair 80 = (364485331656938,4163704062157160) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 72) (calibrationGridRow 73)) (calibrationGridRow 74)) (calibrationGridRow 75)) (calibrationGridRow 76)) (calibrationGridRow 77)) (calibrationGridRow 78)) (calibrationGridRow 79)) (calibrationGridRow 80) = _
  simp only [dirichlet_prefix_072, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk73, hp73, he73, hk74, hp74, he74, hk75, hp75, he75, hk76, hp76, he76, hk77, hp77, he77, hk78, hp78, he78, hk79, hp79, he79, hk80, hp80, he80]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_088 :
    gridDirichletRows 88 = [(447388979039242957,12554995979071790), (317306332524446107,-29285115431575669), (-95992111934835031,98135096985437098), (22326690731475606,-131794656260323916), (-5049723368581541,115349661880379198), (835144771812782,-77620085797148607), (328938913450242,43040057774142694), (-484958751865770,-20388389019980836), (334507600922244,8440633305333541), (-172105038972608,-3104011019753669), (73160996474257,1026788916324720), (-26863669045583,-308623333174903), (8738475456394,84991459206682), (-2560449283679,-21594859356574), (683915330748,5092540275584), (-168057692315,-1120346205196), (38268189973,230962621958), (-8123203259,-44792611307), (1615464345,8200789280), (-302275733,-1421792646), (53413723,234076198), (-8942521,-36686901), (1422516,5486358), (-215615,-784529), (31158,107425), (-4353,-14157), (550,1752), (-104,-240), (-9,10), (-7,-14), (0,0)] := by
  have hk81 : Nat.log 2 81 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp81 : logTablePair 81 = (10689286284524398687262386647857200201418345918316153395374550637649385993612800,45377019810004677872878960256148163129736567665505698904511518776416778564453125) := by rfl
  have he81 : expTablePair 81 = (1062841107076504,3975607700658942) := by rfl
  have hk82 : Nat.log 2 82 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp82 : logTablePair 82 = (13916534738118029197869192505698759423431823883729080096145896184708607237947392,56152155193444638997431502150507701606790287909461561696968003762626746961100800) := by rfl
  have he82 : expTablePair 82 = (1700496665035000,3678559230988152) := by rfl
  have hk83 : Nat.log 2 83 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp83 : logTablePair 83 = (18037139748792325069197142672093386848907131809143286246258761355836485422815744,69384949667685832797205275821481127350674934883597528554219357056010378620678775) := by rfl
  have he83 : expTablePair 83 = (2262780242717769,3288326351874718) := by rfl
  have hk84 : Nat.log 2 84 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp84 : logTablePair 84 = (23281134197589955760505486795838539087859217986423838370849772024087611179008000,85613268498846507518920179462054871545370261677382558623545141355916809574809600) := by rfl
  have he84 : expTablePair 84 = (2738507544178164,2822031591462287) := by rfl
  have hk85 : Nat.log 2 85 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp85 : logTablePair 85 = (29934079340647837821766594616788427985513864594504644468356429406546747334956544,105487796641896224912391661195288693648156300519039866498821599807104848862885825) := by rfl
  have he85 : expTablePair 85 = (3119934820341707,2297497583714983) := by rfl
  have hk86 : Nat.log 2 86 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp86 : logTablePair 86 = (38349686414022334509368925067546104232271877808166444758081492138681523031244800,129794691676591893045521340100094676017761230468750000000000000000000000000000000) := by rfl
  have he86 : expTablePair 86 = (3402613931688514,1732655714655869) := by rfl
  have hk87 : Nat.log 2 87 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp87 : logTablePair 87 = (48965146299686267843033770814528805835563480607670306609720735779685646428733952,159482585036275500209392923248615099501032932573973491201512830487106291228066675) := by rfl
  have he87 : expTablePair 87 = (3585168505417762,1145027073762217) := by rfl
  have hk88 : Nat.log 2 88 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp88 : logTablePair 88 = (62319716395505550195923343513382310520987221979423823757623867327396005285986304,195694728325569376851676058632925563792737428538255941074134654780013669672550400) := by rfl
  have he88 : expTablePair 88 = (3669009618097942,551280819884582) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 80) (calibrationGridRow 81)) (calibrationGridRow 82)) (calibrationGridRow 83)) (calibrationGridRow 84)) (calibrationGridRow 85)) (calibrationGridRow 86)) (calibrationGridRow 87)) (calibrationGridRow 88) = _
  simp only [dirichlet_prefix_080, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk81, hp81, he81, hk82, hp82, he82, hk83, hp83, he83, hk84, hp84, he84, hk85, hp85, he85, hk86, hp86, he86, hk87, hp87, he87, hk88, hp88, he88]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_096 :
    gridDirichletRows 96 = [(469994552525014270,-810185628916630), (241680111379237308,15626816076499304), (30513880877209514,22673442219130688), (-118754909708786884,-47265339514846545), (112955918786521377,44333476430820710), (-78130288329354786,-29888597263914125), (44364334887903206,16305129676820958), (-21533979455536603,-7552856049587940), (9138544325917270,3048452299234151), (-3445445614320021,-1090425429543828), (1168516223061426,350042728414089), (-360089021375943,-101849099214275), (101666024490514,27077132902092), (-26482631366749,-6621438911022), (6402445233197,1497706131285), (-1443958074481,-314817601605), (305158259635,61738672547), (-60668171482,-11332975834), (11385998064,1952452355), (-2023495701,-316355645), (341478462,48280963), (-54858791,-6946066), (8408885,941963), (-1232437,-120331), (172984,14385), (-23347,-1650), (2991,129), (-410,-41), (23,-18), (-15,-14), (0,0)] := by
  have hk89 : Nat.log 2 89 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp89 : logTablePair 89 = (79077219118371318779022100284803091408670238097530214020566568978553311789760000,239807220689988233397305054442211909826161129118101101727905353810304994692493725) := by rfl
  have he89 : expTablePair 89 = (3658008266261984,-33128210606440) := by rfl
  have hk90 : Nat.log 2 90 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp90 : logTablePair 90 = (100053230838331486364538341278996137078547215686443758841227007305551585921204224,293474415496265261300591630328137567560847800259730074259113335580204622623539200) := by rfl
  have he90 : expTablePair 90 = (3558140371650597,-594243560402863) := by rfl
  have hk91 : Nat.log 2 91 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp91 : logTablePair 91 = (126247886759639994943157941697372569585418463570231191911082496775357387074316800,358682793657639064560031036819371348279859636202261550285271368920803070068359375) := by rfl
  have he91 : expTablePair 91 = (3377118326787554,-1119815984985082) := by rfl
  have hk92 : Nat.log 2 92 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp92 : logTablePair 92 = (158885400127059840303838168814218838381723985358926577460774926337823048059584512,437814810990596169593999384465231142733513059129410311034336419244432769731788800) := by rfl
  have he92 : expTablePair 92 = (3124021223438727,-1599441884880606) := by rfl
  have hk93 : Nat.log 2 93 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp93 : logTablePair 93 = (199461597545635409197489528327267175246513069474022570437844990961046842190308864,533724482839286182030615765871253925014855083054538214854265836730161335619872025) := by rfl
  have he93 : expTablePair 93 = (2808934006214058,-2024637413238903) := by rfl
  have hk94 : Nat.log 2 94 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp94 : logTablePair 94 = (249801011262645054298457271602441733446854421077334370592864954725770264051712000,649826766382866237808610619978074370430406943821663952696398971434898661415321600) := by rfl
  have he94 : expTablePair 94 = (2442603924029173,-2388855186436766) := by rfl
  have hk95 : Nat.log 2 95 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp95 : logTablePair 95 = (312125349879650932381705435521670146027594599053496942825946875175302864820539904,790203145891632580058901275290087562357515602423309588221576061885003248324280075) := by rfl
  have he95 : expTablePair 95 = (2036120865744173,-2687451024041239) := by rfl
  have hk96 : Nat.log 2 96 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp96 : logTablePair 96 = (389135497973210140967588336490787721844898392453901552071815457730295044558028800,959726225984905085509455589270009308124249325568000000000000000000000000000000000) := by rfl
  have he96 : expTablePair 96 = (1600626501645047,-2917608343396521) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 88) (calibrationGridRow 89)) (calibrationGridRow 90)) (calibrationGridRow 91)) (calibrationGridRow 92)) (calibrationGridRow 93)) (calibrationGridRow 94)) (calibrationGridRow 95)) (calibrationGridRow 96) = _
  simp only [dirichlet_prefix_088, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk89, hp89, he89, hk90, hp90, he90, hk91, hp91, he91, hk92, hp92, he92, hk93, hp93, he93, hk94, hp94, he94, hk95, hp95, he95, hk96, hp96, he96]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_104 :
    gridDirichletRows 104 = [(466973589214340838,-24514097673459404), (252114655972418219,96460306029143961), (12495581486170680,-115156263105611443), (-98015012082726202,109414551100654225), (95053738810669543,-89250740863562087), (-65769622333264503,61227943689940546), (37253106931507305,-35487534391801623), (-18027672894988402,17682107753590223), (7625980040234276,-7710138132380403), (-2865513537170094,2986809547495539), (968421342607242,-1040642423390306), (-297332864644280,329381340934042), (83625736870366,-95500615856684), (-21696056376968,25541962091016), (5223268129266,-6339076575577), (-1172858745555,1467399549661), (246731935633,-318244972790), (-48818122794,64918884918), (9116292946,-12499369378), (-1611682896,2278563550), (270501573,-394367416), (-43209257,64968153), (6583887,-10210676), (-958993,1534085), (133718,-220820), (-17939,30447), (2271,-4086), (-322,488), (8,-86), (-17,-9), (0,-5)] := by
  have hk97 : Nat.log 2 97 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp97 : logTablePair 97 = (484109580398707068220913813990832302498515063241769623806883126974590147706179072,1164206600981874516668485052860262240069549042859182655848709778181234747024735925) := by rfl
  have he97 : expTablePair 97 = (1147055636155016,-3078227784593647) := by rfl
  have hk98 : Nat.log 2 98 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp98 : logTablePair 98 = (601020077743187314928296492831763229614656826494213490222405077173713442044903424,1410565804233788748237754437443086075001362141517126178473219365593985877173862400) := by rfl
  have he98 : expTablePair 98 = (685911825712019,-3169789392032416) := by rfl
  have hk99 : Nat.log 2 99 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp99 : logTablePair 99 = (744673505983570159971146090158209277341090128905748493650587991246006557747264000,1707039760744866246706163333063532129261761083706295415956414571745640244499511975) := by rfl
  have he99 : expTablePair 99 = (227078137132218,-3194194273812916) := by rfl
  have hk100 : Nat.log 2 100 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp100 : logTablePair 100 = (920876787994015530868622995179034815501355997687787751053152372619805480225603584,2063417881830973178070504116905233455065880372054083695952158322913565041963827200) := by rfl
  have he100 : expTablePair 100 = (-220337082830811,-3154592140028504) := by rfl
  have hk101 : Nat.log 2 101 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp101 : logTablePair 101 = (1136635161050921244933043675583270693284390025188236403049389896362926015101580800,2491323766174027692194262803753571546807610910313628949805744923651218414306640625) := by rfl
  have he101 : expTablePair 101 = (-648120390830618,-3055200521201141) := by rfl
  have hk102 : Nat.log 2 102 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp102 : logTablePair 102 = (1400387298908076658905595663984942733789007761001339050856114371281089885091397632,3004544423526820979916755624638970599990593171299339514443999864459454910876876800) := by rfl
  have he102 : expTablePair 102 = (-1049041020567349,-2901120819347891) := by rfl
  have hk103 : Nat.log 2 103 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp103 : logTablePair 103 = (1722284297735360170356687080946804537053427337524017853903158200348480966253289984,3619416033865027931776707719663352395152233542860009082147602996853239192404490275) := by rfl
  have he103 : expTablePair 103 = (-1416908407121264,-2698155672547985) := by rfl
  have hk104 : Nat.log 2 104 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp104 : logTablePair 104 = (2114520303317712093868153135040056078963522833715431424521324414298068998946816000,4355275516858960764907349087203753029729195636729085770628463108734794505755033600) := by rfl
  have he104 : expTablePair 104 = (-1746602008322643,-2452631440978274) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 96) (calibrationGridRow 97)) (calibrationGridRow 98)) (calibrationGridRow 99)) (calibrationGridRow 100)) (calibrationGridRow 101)) (calibrationGridRow 102)) (calibrationGridRow 103)) (calibrationGridRow 104) = _
  simp only [dirichlet_prefix_096, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk97, hp97, he97, hk98, hp98, he98, hk99, hp99, he99, hk100, hp100, he100, hk101, hp101, he101, hk102, hp102, he102, hk103, hp103, he103, hk104, hp104, he104]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_112 :
    gridDirichletRows 112 = [(446580282816690204,-32421905494076218), (322867954773788841,123785464033217477), (-110243862610444060,-162367178260339090), (43936084507304499,163793906098372211), (-28076014610547484,-136228262454386333), (19675178845193463,93694728788607089), (-12159232295747498,-54186189574086110), (6465597236741472,26912875293172785), (-2997689519584084,-11697415519705112), (1230469761473281,4517776094993015), (-452901275780910,-1569697148238886), (151043615026430,495587051050029), (-46036276557377,-143364269903666), (12916121706527,38265467545538), (-3356365513257,-9479774359251), (812109920197,2190977643656), (-183812675189,-474530608315), (39076443283,96689592501), (-7830620419,-18599150260), (1483928132,3388054043), (-266696011,-586083985), (45575961,96518885), (-7423343,-15166996), (1154819,2278825), (-171993,-328067), (24502,45269), (-3399,-6060), (404,737), (-87,-121), (-10,-10), (-7,-5)] := by
  have hk105 : Nat.log 2 105 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp105 : logTablePair 105 = (2591723866567542339228305075276609485081075020229449328780037715893665360495435264,5234988637896369746820975413629718758925520062184109718730088978547115925692149325) := by rfl
  have he105 : expTablePair 105 = (-2034076232777219,-2171228965629293) := by rfl
  have hk106 : Nat.log 2 106 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp106 : logTablePair 106 = (3171420633294854681235702252882259786963586597538239405787318729979164269268172800,6285567044510328319071686001562625577642666560915250000000000000000000000000000000) := by rfl
  have he106 : expTablePair 106 = (-2276343439693489,-1860825123945204) := by rfl
  have hk107 : Nat.log 2 107 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp107 : logTablePair 107 = (3874579733979328086658004847829637035256506053332239954732838171881454754037320192,7538888541581881795104927342842178233780986022368194804007902466730224570106930175) := by rfl
  have he107 : expTablePair 107 = (-2471438038343184,-1528347119702831) := by rfl
  have hk108 : Nat.log 2 108 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp108 : logTablePair 108 = (4726258276207806706736839276053676459982635703325959110708750656914852962625388544,9032537109839298562342558374838387353129052369149848941366218482858000378127974400) := by rfl
  have he108 : expTablePair 108 = (-2618364699315465,-1180640904838478) := by rfl
  have hk109 : Nat.log 2 109 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp109 : logTablePair 109 = (5756360697839326096502460719022560067871440810921194448792552653558616250488768000,10810781689345885748833215748152752068867390785999643907347201101264228158433105225) := by rfl
  have he109 : expTablePair 109 = (-2717033609457697,-824354643361711) := by rfl
  have hk110 : Nat.log 2 110 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp110 : logTablePair 110 = (7000532460039671053849953946457512082504649776726046146038174786050020585131474944,12925715632461649549738886703784108971788384349485799587495074697909322514641715200) := by rfl
  have he110 : expTablePair 110 = (-2768185570341179,-465837694505925) := by rfl
  have hk111 : Nat.log 2 111 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp111 : logTablePair 111 = (8501210699911046982217717733759934418794148119258359446095831233756296356565004800,15438582029665456756472442556767481165800985631886277360536041669547557830810546875) := by rfl
  have he111 : expTablePair 111 = (-2773309567965324,-111055214595841) := by rfl
  have hk112 : Nat.log 2 112 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp112 : logTablePair 112 = (10308858083850352321138373307509003667379926392132035018611643955885661778977226752,18421313883731870851717195391674606455058174630754878972633489183453305063132364800) := by rfl
  have he112 : expTablePair 112 = (-2734555239757077,234481845962469) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 104) (calibrationGridRow 105)) (calibrationGridRow 106)) (calibrationGridRow 107)) (calibrationGridRow 108)) (calibrationGridRow 109)) (calibrationGridRow 110)) (calibrationGridRow 111)) (calibrationGridRow 112) = _
  simp only [dirichlet_prefix_104, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk105, hp105, he105, hk106, hp106, he106, hk107, hp107, he107, hk108, hp108, he108, hk109, hp109, he109, hk110, hp110, he110, hk111, hp111, he111, hk112, hp112, he112]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_120 :
    gridDirichletRows 120 = [(430286493500184557,-20603612919961750), (380179378099045818,82114741001598456), (-211038446879254331,-88901676930783293), (162117408376681472,77446221746743548), (-132003084100479424,-60110626043841881), (92789999649133703,40014302431657302), (-55024726940589476,-22638218145531383), (28006822530627697,11020596069782647), (-12469826249736572,-4692304334869064), (4932840770676765,1773060244507583), (-1755352220228031,-601802071746454), (567583971739419,185293679439127), (-168151889923866,-52177011852244), (45962979128428,13528885007029), (-11660826081568,-3248648275300), (2759874401811,725982707445), (-612104431848,-151619532275), (127714665655,29700087664), (-25156120077,-5473738261), (4692238678,951680078), (-831109831,-156444221), (140142297,24361362), (-22547782,-3598922), (3468604,504872), (-511224,-67369), (72244,8486), (-9865,-1074), (1244,81), (-196,-41), (-2,-24), (-15,-5)] := by
  have hk113 : Nat.log 2 113 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp113 : logTablePair 113 = (12483410274807286869020321668733230526656740171157820988519019307952233664769519104,21958322417601805169058797021280124346906042827808955228839625773434879860231783525) := by rfl
  have he113 : expTablePair 113 = (-2654642443059790,565771844524686) := by rfl
  have hk114 : Nat.log 2 114 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp114 : logTablePair 114 = (15095972228680857256804626286345955676132308032294802139479358439030653473259520000,26148571721749116694249650625274026993535049931790009655829721306631290408769945600) := by rfl
  have he114 : expTablePair 114 = (-2536769895356641,878363361253990) := by rfl
  have hk115 : Nat.log 2 115 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp115 : logTablePair 115 = (18230804057429724039983399260632678318225123596497321738284260813525924348873562624,31107983560178676135011217326583309553684573694651351462019561280092012476633743575) := by rfl
  have he115 : expTablePair 115 = (-2384524617385663,1168382815616925) := by rfl
  have hk116 : Nat.log 2 116 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp116 : logTablePair 116 = (21987643541557101007882182846225229937133454244227914837822234268682959943683276800,36972222553160456881859893885482723182622629953536000000000000000000000000000000000) := by rfl
  have he116 : expTablePair 116 = (-2201793671911858,1432549803769487) := by rfl
  have hk117 : Nat.log 2 117 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp117 : logTablePair 117 = (26484419658751007448967020401797843642517714202343798369076175806869004038027597312,43899919243958738100271607266506117648711763235906473389998418737892926323331899425) := by rfl
  have he117 : expTablePair 117 = (-1992679458023483,1668181268896317) := by rfl
  have hk118 : Nat.log 2 118 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp118 : logTablePair 118 = (31860419850468042060721139238380328483977383762720411068457041559101391799964401664,52076396853907750399223001217400066865719025354245074631878657280715857599030886400) := by rfl
  have he118 : expTablePair 118 = (-1761419597258643,1873185674853392) := by rfl
  have hk119 : Nat.log 2 119 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp119 : logTablePair 119 = (38279983323531552505096021115491023242271972694616013408059866283222895908273472000,61717976967747721965255917689538742126831983760532460038577267520579106848280523475) := by rfl
  have he119 : expTablePair 119 = (-1512312236626862,2046048381651871) := by rfl
  have hk120 : Nat.log 2 120 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp120 : logTablePair 120 = (45936803648501435134549321965396560235128107302153081374536001639976015370915938304,73076950118238223922949711065460946238962839856664482108160424340025723598353203200) := by rfl
  have he120 : expTablePair 120 = (-1249647396882707,2185809423547800) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 112) (calibrationGridRow 113)) (calibrationGridRow 114)) (calibrationGridRow 115)) (calibrationGridRow 116)) (calibrationGridRow 117)) (calibrationGridRow 118)) (calibrationGridRow 119)) (calibrationGridRow 120) = _
  simp only [dirichlet_prefix_112, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk113, hp113, he113, hk114, hp114, he114, hk115, hp115, he115, hk116, hp116, he116, hk117, hp117, he117, hk118, hp118, he118, hk119, hp119, he119, hk120, hp120, he120]
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem dirichlet_prefix_127 :
    gridDirichletRows 127 = [(429187281542855109,-4145624274083340), (384055048034459996,23411544953085150), (-217870145666671504,15792254693776371), (170144618957526829,-47032403332696267), (-139076118943000975,50892213534180837), (97775163781798707,-39175297780134760), (-57952335240534084,24440619787115137), (29480285681617889,-12970014245350317), (-13118627501334481,6004884897599640), (5186743857783121,-2466787922766468), (-1844765401090035,910638103949638), (596204354574328,-305182799648854), (-176548267921032,93628643298631), (48236378595548,-26481544017197), (-12232307649309,6946466659939), (2893931814695,-1698686970226), (-641580799263,388996688519), (133813533105,-83749097938), (-26347690183,17011363950), (4912747141,-3270259460), (-869868464,596664212), (146629139,-103582213), (-23583890,17149293), (3626861,-2713550), (-534387,411066), (75493,-59796), (-10307,8294), (1299,-1159), (-206,114), (-4,-45), (-16,-5)] := by
  have hk121 : Nat.log 2 121 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp121 : logTablePair 121 = (55058936461997497437004656040970688922291787274223836512375988682250692442978188800,86447309423269875731960080187010137274352157684329250287744333036243915557861328125) := by rfl
  have he121 : expTablePair 121 = (-977644813773711,2292034870741045) := by rfl
  have hk122 : Nat.log 2 122 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp122 : logTablePair 122 = (65914622422619132469930536540036167481274587944704464426012188526647011452620111872,102171359258224576616551163126477766641355270209360032204293304703966381597314252800) := by rfl
  have he122 : expTablePair 122 = (-700398556377332,2364782917684842) := by rfl
  have hk123 : Nat.log 2 123 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp123 : logTablePair 123 = (78819051953941462237041039998860294993403685717692099227960264124990717185511156224,120647326632487767804758099635908614496703063258826533844887183275924152803249001775) := by rfl
  have he123 : expTablePair 123 = (-421828560517149,2404565788249578) := by rfl
  have hk124 : Nat.log 2 124 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp124 : logTablePair 124 = (94142217009103301862122134878319853046400860166771627019898111106329893639553024000,142338120718847534495808662690040382135147436041350161089594039434668369130396057600) := by rfl
  have he124 : expTablePair 124 = (-145639086644449,2412308483666912) := by rfl
  have hk125 : Nat.log 2 125 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp125 : logTablePair 125 = (112318016420872935763988948686826523379889831441187620786532700285721119349243241984,167781406123805437010187212335269849211831600570800769559793042626917404304086312825) := by rfl
  have he125 : expTablePair 125 = (124715999818797,2389305326196018) := by rfl
  have hk126 : Nat.log 2 126 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp126 : logTablePair 126 = (133854805709514639561779233745498892448075415593483005309904475163560353811188940800,197601178283377457254772546224138461150870773552355750000000000000000000000000000000) := by rfl
  have he126 : expTablePair 126 = (386061322439167,2337175172387552) := by rfl
  have hk127 : Nat.log 2 127 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp127 : logTablePair 127 = (159347609903371655272866029891402133197622897157062975584047061962350600763693650432,232521055156262979188372277784808565523669290939188858232183170519881845749686893675) := by rfl
  have he127 : expTablePair 127 = (635521737725229,2257816086952463) := by rfl
  change gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridRowsAdd (gridDirichletRows 120) (calibrationGridRow 121)) (calibrationGridRow 122)) (calibrationGridRow 123)) (calibrationGridRow 124)) (calibrationGridRow 125)) (calibrationGridRow 126)) (calibrationGridRow 127) = _
  simp only [dirichlet_prefix_120, calibrationGridRow, calibrationCoeffNumerator, calibrationCoeffDenominator, logTableFullNumerator, logTableFullDenominator, hk121, hp121, he121, hk122, hp122, he122, hk123, hp123, he123, hk124, hp124, he124, hk125, hp125, he125, hk126, hp126, he126, hk127, hp127, he127]
  decide

/-- The exact finite 127-term sum table, degrees 0 through 30. -/
def dirichletSumData : List GridComplex :=
  [(429187281542855109,-4145624274083340), (384055048034459996,23411544953085150), (-217870145666671504,15792254693776371), (170144618957526829,-47032403332696267), (-139076118943000975,50892213534180837), (97775163781798707,-39175297780134760), (-57952335240534084,24440619787115137), (29480285681617889,-12970014245350317), (-13118627501334481,6004884897599640), (5186743857783121,-2466787922766468), (-1844765401090035,910638103949638), (596204354574328,-305182799648854), (-176548267921032,93628643298631), (48236378595548,-26481544017197), (-12232307649309,6946466659939), (2893931814695,-1698686970226), (-641580799263,388996688519), (133813533105,-83749097938), (-26347690183,17011363950), (4912747141,-3270259460), (-869868464,596664212), (146629139,-103582213), (-23583890,17149293), (3626861,-2713550), (-534387,411066), (75493,-59796), (-10307,8294), (1299,-1159), (-206,114), (-4,-45), (-16,-5)]

theorem dirichlet_rows_data_eq : gridDirichletRows 127 = dirichletSumData :=
  dirichlet_prefix_127

/-- The established absorbing tail supplies all higher degrees. -/
def dirichletSumTable (j : ℕ) : GridComplex :=
  if j < 31 then gridRowAt dirichletSumData j else (0,0)

theorem grid_dirichlet_sum_table_eq (j : ℕ) :
    gridDirichletSum j 127 = dirichletSumTable j := by
  by_cases hj : j < 31
  · rw [dirichletSumTable, if_pos hj, ← dirichlet_rows_data_eq,
      grid_dirichlet_rows_at 127 j hj]
  · rw [dirichletSumTable, if_neg hj, grid_dirichlet_sum_zero_tail j 127 (by norm_num) (by omega)]

theorem grid_dirichlet_sum_table_enclosure (j : ℕ) :
    ‖(∑ i ∈ range 127, calibrationDirichletCoeff (i+1) j) -
      rcEmbed (intPairRat (dirichletSumTable j) (10^18))‖ ≤ 317500 / 10^15 := by
  rw [← grid_dirichlet_sum_table_eq j]
  exact grid_dirichlet_sum_enclosure j

#print axioms grid_row_run_at
#print axioms grid_rows_add_at
#print axioms calibration_grid_row_at
#print axioms grid_dirichlet_rows_at
#print axioms dirichlet_prefix_008
#print axioms dirichlet_prefix_016
#print axioms dirichlet_prefix_024
#print axioms dirichlet_prefix_032
#print axioms dirichlet_prefix_040
#print axioms dirichlet_prefix_048
#print axioms dirichlet_prefix_056
#print axioms dirichlet_prefix_064
#print axioms dirichlet_prefix_072
#print axioms dirichlet_prefix_080
#print axioms dirichlet_prefix_088
#print axioms dirichlet_prefix_096
#print axioms dirichlet_prefix_104
#print axioms dirichlet_prefix_112
#print axioms dirichlet_prefix_120
#print axioms dirichlet_prefix_127
#print axioms dirichlet_rows_data_eq
#print axioms grid_dirichlet_sum_table_eq
#print axioms grid_dirichlet_sum_table_enclosure

end IRHR
