import IRHR.IntegerExponential

set_option warningAsError true

namespace IRHR

/-- Final signed grid coordinates for n = 1,...,128, in order.
    The default outside the certified domain is not certified. -/
def expTablePair (n : ℕ) : GridComplex :=
  ([
    (1000000000000000000, 0),
    (-404157293324745390, 115903311208319458),
    (-239825538900086149, -81447779596755593),
    (149909540198531800, -93686337090660007),
    (-114649277099393987, 68877333576327497),
    (106367308017836640, 5121140078295576),
    (-45095022682927359, -75365772091075697),
    (-49728477326409453, 55239028510797354),
    (50882548307475053, 39066515268014720),
    (38353230485433484, -41125507553094041),
    (-27515309195585960, -41650174716349119),
    (-43582680398964449, 10258577090801673),
    (-8802086884848447, 39542990622544263),
    (26960624847077143, 25232964009693246),
    (33105730549204406, -7180614590824938),
    (13695740485070448, -28088951432290996),
    (-11149748481040980, -26737739710981537),
    (-25092491478347997, -9891561238797048),
    (-23397334641044719, 9384315613610842),
    (-10734155322726562, 21066440228062464),
    (4676563322231407, 21747526374753067),
    (15947906051511388, 13644106435173276),
    (19781325976319981, 1693008252183423),
    (16425255092773186, -9197455719955544),
    (8400369658828938, -15793473006119529),
    (-1025735937242814, -17001779075470539),
    (-9021053643287321, -13513418656968575),
    (-13820917244862377, -7073260744696809),
    (-14856967065070416, 271196743800466),
    (-12547665444717411, 6739161548059186),
    (-7930657097000978, 11135477217234452),
    (-2279630925152017, 12939736254874460),
    (3206559605370330, 12229836435529839),
    (7605244734078147, 9513959743119281),
    (10361105175932888, 5534606368315473),
    (11287778139259811, 1089443768221109),
    (10509046734066568, -3105938220711115),
    (8368530186496509, -6504568156448305),
    (5331654015425720, -8766508603184102),
    (1896616983555994, -9758279607489674),
    (-1475935126307401, -9525066262165971),
    (-4410677491798966, -8247392222006717),
    (-6643243898054758, -6192217042571057),
    (-8026859658291494, -3665950008465008),
    (-8524444784206750, -974293481282770),
    (-8190992427295030, 1608479547967715),
    (-7150673422105033, 3860052720097601),
    (-5572371067828958, 5620960261945154),
    (-3646438532110235, 6797242403926785),
    (-1564554847351155, 7356677961182874),
    (496264907170624, 7320515091999467),
    (2385121151341331, 6752506821295655),
    (3984263924819394, 5746808343981501),
    (5212174591495275, 4415976720119662),
    (6023363285890537, 2879981292372718),
    (6405638846299060, 1256819844941123),
    (6375610058877971, -344937594247368),
    (5973118995438358, -1831577819287490),
    (5255211935610772, -3127715944492215),
    (4290139365493584, -4177997263518761),
    (3151757952639840, -4947290987620805),
    (1914594225248323, -5419673749597017),
    (649728415990993, -5596507931308367),
    (-578428813613464, -5493905553664145),
    (-1714462857400639, -5139839563758341),
    (-2713432989404996, -4571126715738830),
    (-3541586191881560, -3830464583642547),
    (-4176414563727475, -2963663171350389),
    (-4606175399449888, -2017171694693071),
    (-4828995428080463, -1035965131768003),
    (-4851676180275138, -61824081316476),
    (-4688308000525573, 867984217931339),
    (-4358787566686776, 1721636150320620),
    (-3887319359274707, 2473320898637769),
    (-3300966488858317, 3103486718293006),
    (-2628301521968305, 3598809018918196),
    (-1898194082923145, 3951928095431661),
    (-1138759480973214, 4161004743575954),
    (-376481675915020, 4229140263611471),
    (364485331656938, 4163704062157160),
    (1062841107076504, 3975607700658942),
    (1700496665035000, 3678559230988152),
    (2262780242717769, 3288326351874718),
    (2738507544178164, 2822031591462287),
    (3119934820341707, 2297497583714983),
    (3402613931688514, 1732655714655869),
    (3585168505417762, 1145027073762217),
    (3669009618097942, 551280819884582),
    (3658008266261984, -33128210606440),
    (3558140371650597, -594243560402863),
    (3377118326787554, -1119815984985082),
    (3124021223438727, -1599441884880606),
    (2808934006214058, -2024637413238903),
    (2442603924029173, -2388855186436766),
    (2036120865744173, -2687451024041239),
    (1600626501645047, -2917608343396521),
    (1147055636155016, -3078227784593647),
    (685911825712019, -3169789392032416),
    (227078137132218, -3194194273812916),
    (-220337082830811, -3154592140028504),
    (-648120390830618, -3055200521201141),
    (-1049041020567349, -2901120819347891),
    (-1416908407121264, -2698155672547985),
    (-1746602008322643, -2452631440978274),
    (-2034076232777219, -2171228965629293),
    (-2276343439693489, -1860825123945204),
    (-2471438038343184, -1528347119702831),
    (-2618364699315465, -1180640904838478),
    (-2717033609457697, -824354643361711),
    (-2768185570341179, -465837694505925),
    (-2773309567965324, -111055214595841),
    (-2734555239757077, 234481845962469),
    (-2654642443059790, 565771844524686),
    (-2536769895356641, 878363361253990),
    (-2384524617385663, 1168382815616925),
    (-2201793671911858, 1432549803769487),
    (-1992679458023483, 1668181268896317),
    (-1761419597258643, 1873185674853392),
    (-1512312236626862, 2046048381651871),
    (-1249647396882707, 2185809423547800),
    (-977644813773711, 2292034870741045),
    (-700398556377332, 2364782917684842),
    (-421828560517149, 2404565788249578),
    (-145639086644449, 2412308483666912),
    (124715999818797, 2389305326196018),
    (386061322439167, 2337175172387552),
    (635521737725229, 2257816086952463),
    (870538068826510, 2153360183554587)
  ] : List GridComplex).getD (n-1) (0,0)

/-- Rational decoding of the finite table. -/
def calibrationExpTable (n : ℕ) : RatComplex :=
  intPairRat (expTablePair n) (10^18)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_001 :
    calibrationDirichletRat 1 = calibrationExpTable 1 := by
  change calibrationDirichletRat 1 = intPairRat (1000000000000000000,0) (10^18)
  exact calibration_exp_grid_pilot_1

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_002 :
    calibrationDirichletRat 2 = calibrationExpTable 2 := by
  change calibrationDirichletRat 2 = intPairRat (-404157293324745390,115903311208319458) (10^18)
  exact calibration_exp_grid_pilot_2

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_003 :
    calibrationDirichletRat 3 = calibrationExpTable 3 := by
  change calibrationDirichletRat 3 = intPairRat (-239825538900086149,-81447779596755593) (10^18)
  have hk : Nat.log 2 3 = 1 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 3 = (8520233995689567755175156837161600,21013482603826560080051422119140625) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 3) 24) =
      (982195040488179578,-118592582725176143) := by
    apply calibration_initial_grid_certificate 3 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (982195040488179578,-118592582725176143) 7 = (-239825538900086149,-81447779596755593) := by decide
  exact (calibration_exp_grid_eq 3 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_004 :
    calibrationDirichletRat 4 = calibrationExpTable 4 := by
  change calibrationDirichletRat 4 = intPairRat (149909540198531800,-93686337090660007) (10^18)
  have hk : Nat.log 2 4 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 4 = (0,44690734985512918117896448321175263641600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 4) 24) =
      (975234266835966097,-149014541500258693) := by
    apply calibration_initial_grid_certificate 4 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (975234266835966097,-149014541500258693) 7 = (149909540198531800,-93686337090660007) := by decide
  exact (calibration_exp_grid_eq 4 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_005 :
    calibrationDirichletRat 5 = calibrationExpTable 5 := by
  change calibrationDirichletRat 5 = intPairRat (-114649277099393987,68877333576327497) (10^18)
  have hk : Nat.log 2 5 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 5 = (384175825886965898795344795051793676981504,1721653274873292859730305796744428723241325) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 5) 24) =
      (969192980159967728,-172393605715326290) := by
    apply calibration_initial_grid_certificate 5 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (969192980159967728,-172393605715326290) 7 = (-114649277099393987,68877333576327497) := by decide
  exact (calibration_exp_grid_eq 5 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_006 :
    calibrationDirichletRat 6 = calibrationExpTable 6 := by
  change calibrationDirichletRat 6 = intPairRat (106367308017836640,5121140078295576) (10^18)
  have hk : Nat.log 2 6 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 6 = (18297063182877049238426716683639934733516800,45126110279250000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 6) 24) =
      (963845096894416478,-191344144792274328) := by
    apply calibration_initial_grid_certificate 6 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (963845096894416478,-191344144792274328) 7 = (106367308017836640,5121140078295576) := by decide
  exact (calibration_exp_grid_eq 6 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_007 :
    calibrationDirichletRat 7 = calibrationExpTable 7 := by
  change calibrationDirichletRat 7 = intPairRat (-45095022682927359,-75365772091075697) (10^18)
  have hk : Nat.log 2 7 = 2 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 7 = (484720177639790424911208561810117114415702272,866166016202039495523480749706981071594822175) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 7) 24) =
      (959037351033353177,-207254598267679222) := by
    apply calibration_initial_grid_certificate 7 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (959037351033353177,-207254598267679222) 7 = (-45095022682927359,-75365772091075697) := by decide
  exact (calibration_exp_grid_eq 7 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_008 :
    calibrationDirichletRat 8 = calibrationExpTable 8 := by
  change calibrationDirichletRat 8 = intPairRat (-49728477326409453,55239028510797354) (10^18)
  have hk : Nat.log 2 8 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 8 = (0,95972622598490508550945558927000930812424932556800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 8) 24) =
      (954662515032683493,-220950421979671946) := by
    apply calibration_initial_grid_certificate 8 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (954662515032683493,-220950421979671946) 7 = (-49728477326409453,55239028510797354) := by decide
  exact (calibration_exp_grid_eq 8 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_009 :
    calibrationDirichletRat 9 = calibrationExpTable 9 := by
  change calibrationDirichletRat 9 = intPairRat (50882548307475053,39066515268014720) (10^18)
  have hk : Nat.log 2 9 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 9 = (74033316732414876867759909884154952548944493986816,628556704451032831907168600156262557764266656091525) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 9) 24) =
      (950642896882148974,-232962093182704334) := by
    apply calibration_initial_grid_certificate 9 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (950642896882148974,-232962093182704334) 7 = (50882548307475053,39066515268014720) := by decide
  exact (calibration_exp_grid_eq 9 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_010 :
    calibrationDirichletRat 10 = calibrationExpTable 10 := by
  change calibrationDirichletRat 10 = intPairRat (38353230485433484,-41125507553094041) (10^18)
  have hk : Nat.log 2 10 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 10 = (825011304049154363996625845895638234387573838446592,3697222255316045688185989388548272318262262995353600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 10) 24) =
      (946920426628312088,-243650583273184517) := by
    apply calibration_initial_grid_certificate 10 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (946920426628312088,-243650583273184517) 7 = (38353230485433484,-41125507553094041) := by decide
  exact (calibration_exp_grid_eq 10 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_011 :
    calibrationDirichletRat 11 = calibrationExpTable 11 := by
  change calibrationDirichletRat 11 = intPairRat (-27515309195585960,-41650174716349119) (10^18)
  have hk : Nat.log 2 11 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 11 = (6292683249776030629554764676001715346636310502694912,19760117828337745725477254622413846115087077355235575) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 11) 24) =
      (943450535576550434,-253272539330038221) := by
    apply calibration_initial_grid_certificate 11 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (943450535576550434,-253272539330038221) 7 = (-27515309195585960,-41650174716349119) := by decide
  exact (calibration_exp_grid_eq 11 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_012 :
    calibrationDirichletRat 12 = calibrationExpTable 12 := by
  change calibrationDirichletRat 12 = intPairRat (-43582680398964449,10258577090801673) (10^18)
  have hk : Nat.log 2 12 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 12 = (39292643991651296834012227324445548960014565533286400,96907583922534088704000000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 12) 24) =
      (940198240860288225,-262016894088344917) := by
    apply calibration_initial_grid_certificate 12 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (940198240860288225,-262016894088344917) 7 = (-43582680398964449,10258577090801673) := by decide
  exact (calibration_exp_grid_eq 12 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_013 :
    calibrationDirichletRat 13 = calibrationExpTable 13 := by
  change calibrationDirichletRat 13 = intPairRat (-8802086884848447,39542990622544263) (10^18)
  have hk : Nat.log 2 13 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 13 = (213511987274677608283427799279198639325141540184448000,439770443099682540980582634384181194199532182605391425) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 13) 24) =
      (937135553874860219,-270026720867872575) := by
    apply calibration_initial_grid_certificate 13 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (937135553874860219,-270026720867872575) 7 = (-8802086884848447,39542990622544263) := by decide
  exact (calibration_exp_grid_eq 13 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_014 :
    calibrationDirichletRat 14 = calibrationExpTable 14 := by
  change calibrationDirichletRat 14 = intPairRat (26960624847077143,25232964009693246) (10^18)
  have hk : Nat.log 2 14 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 14 = (1040928655337105171643792238404823784172665703556448256,1860077356247182880886844110038522642695397902280294400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 14) 24) =
      (934239711462788229,-277412935931978500) := by
    apply calibration_initial_grid_certificate 14 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (934239711462788229,-277412935931978500) 7 = (26960624847077143,25232964009693246) := by decide
  exact (calibration_exp_grid_eq 14 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_015 :
    calibrationDirichletRat 15 = calibrationExpTable 15 := by
  change calibrationDirichletRat 15 = intPairRat (33105730549204406,-7180614590824938) (10^18)
  have hk : Nat.log 2 15 = 3 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 15 = (4638431809166940150174560880231786047418278560960550912,7378886274696208769160373818523813417334897746520831475) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 15) 24) =
      (931491935441992697,-284263243221749145) := by
    apply calibration_initial_grid_certificate 15 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (931491935441992697,-284263243221749145) 7 = (33105730549204406,-7180614590824938) := by decide
  exact (calibration_exp_grid_eq 15 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_016 :
    calibrationDirichletRat 16 = calibrationExpTable 16 := by
  change calibrationDirichletRat 16 = intPairRat (13695740485070448,-28088951432290996) (10^18)
  have hk : Nat.log 2 16 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 16 = (0,206099637685933636596359762733954924600461897893230831206400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 16) 24) =
      (928876541632552003,-290648174255804860) := by
    apply calibration_initial_grid_certificate 16 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (928876541632552003,-290648174255804860) 7 = (13695740485070448,-28088951432290996) := by decide
  exact (calibration_exp_grid_eq 16 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_017 :
    calibrationDirichletRat 17 = calibrationExpTable 17 := by
  change calibrationDirichletRat 17 = intPairRat (-11149748481040980,-26737739710981537) (10^18)
  have hk : Nat.log 2 17 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 17 = (32434639782882027724670598659520536097546700909598441212416,535007704973249999128635661047542791836741103184491272124725) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 17) 24) =
      (926380286288423353,-296625285639588177) := by
    apply calibration_initial_grid_certificate 17 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (926380286288423353,-296625285639588177) 7 = (-11149748481040980,-26737739710981537) := by decide
  exact (calibration_exp_grid_eq 17 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_018 :
    calibrationDirichletRat 18 = calibrationExpTable 18 := by
  change calibrationDirichletRat 18 = intPairRat (-25092491478347997,-9891561238797048) (10^18)
  have hk : Nat.log 2 18 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 18 = (158985337090065739625447864866176334897074220496321687584768,1349815244649361823231777222814624087593418082668189528883200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 18) 24) =
      (923991877648288887,-302242149429130479) := by
    apply calibration_initial_grid_certificate 18 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (923991877648288887,-302242149429130479) 7 = (-25092491478347997,-9891561238797048) := by decide
  exact (calibration_exp_grid_eq 18 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_019 :
    calibrationDirichletRat 19 = calibrationExpTable 19 := by
  change calibrationDirichletRat 19 = intPairRat (-23397334641044719,9384315613610842) (10^18)
  have hk : Nat.log 2 19 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 19 = (569754102541050553142554513028912846795281731123385634035200,3315410245701321929497568855327747754170559346675872802734375) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 19) 24) =
      (921701604777537532,-307538530022156593) := by
    apply calibration_initial_grid_certificate 19 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (921701604777537532,-307538530022156593) 7 = (-23397334641044719,9384315613610842) := by decide
  exact (calibration_exp_grid_eq 19 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_020 :
    calibrationDirichletRat 20 = calibrationExpTable 20 := by
  change calibrationDirichletRat 20 = intPairRat (-10734155322726562,21066440228062464) (10^18)
  have hk : Nat.log 2 20 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 20 = (1771698284860715184910593931235051022870906112456650041327616,7939724336312889187400318994608933262119261557997355977932800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 20) 24) =
      (919501051315625439,-312547999240801761) := by
    apply calibration_initial_grid_certificate 20 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (919501051315625439,-312547999240801761) 7 = (-10734155322726562,21066440228062464) := by decide
  exact (calibration_exp_grid_eq 20 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_021 :
    calibrationDirichletRat 21 = calibrationExpTable 21 := by
  change calibrationDirichletRat 21 = intPairRat (4676563322231407,21747526374753067) (10^18)
  have hk : Nat.log 2 21 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 21 = (5048291254990720216515285178951149742229702069821646239552000,18564418340006836882537630319037305180690654842061461084103025) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 21) 24) =
      (917382871737647919,-317299154925841313) := by
    apply calibration_initial_grid_certificate 21 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (917382871737647919,-317299154925841313) 7 = (4676563322231407,21747526374753067) := by decide
  exact (calibration_exp_grid_eq 21 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_022 :
    calibrationDirichletRat 22 = calibrationExpTable 22 := by
  change calibrationDirichletRat 22 = intPairRat (15947906051511388,13644106435173276) (10^18)
  have hk : Nat.log 2 22 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 22 = (13513434380937525439316002662201701726852128607587983452798976,42434529918908579966644301297566148820937824716479484500377600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 22) 24) =
      (915340614354841278,-321816554284645429) := by
    apply calibration_initial_grid_certificate 22 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (915340614354841278,-321816554284645429) 7 = (15947906051511388,13644106435173276) := by decide
  exact (calibration_exp_grid_eq 22 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_023 :
    calibrationDirichletRat 23 = calibrationExpTable 23 := by
  change calibrationDirichletRat 23 = intPairRat (19781325976319981,1693008252183423) (10^18)
  have hk : Nat.log 2 23 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 23 = (34452779198797384218426067932802411143889360512399363712163328,94935953844466974131752762009878685095664329464352161751399075) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 23) 24) =
      (913368579748496667,-326121438465974467) := by
    apply calibration_initial_grid_certificate 23 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (913368579748496667,-326121438465974467) 7 = (19781325976319981,1693008252183423) := by decide
  exact (calibration_exp_grid_eq 23 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_024 :
    calibrationDirichletRat 24 = calibrationExpTable 24 := by
  change calibrationDirichletRat 24 = intPairRat (16425255092773186,-9197455719955544) (10^18)
  have hk : Nat.log 2 24 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 24 = (84380310458756608469035428411305607058014685324556943700787200,208107451840829654214421512192000000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 24) 24) =
      (911461706408287087,-330232301950842480) := by
    apply calibration_initial_grid_certificate 24 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (911461706408287087,-330232301950842480) 7 = (16425255092773186,-9197455719955544) := by decide
  exact (calibration_exp_grid_eq 24 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_025 :
    calibrationDirichletRat 25 = calibrationExpTable 25 := by
  change calibrationDirichletRat 25 = intPairRat (8400369658828938,-15793473006119529) (10^18)
  have hk : Nat.log 2 25 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 25 = (199683322826916985063025943010101267874443868087115433604471296,447432430045315797475397418351332100786071644023881545965854925) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 25) 24) =
      (909615477499828217,-334165344967519064) := by
    apply calibration_initial_grid_certificate 25 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (909615477499828217,-334165344967519064) 7 = (8400369658828938,-15793473006119529) := by decide
  exact (calibration_exp_grid_eq 25 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_026 :
    calibrationDirichletRat 26 = calibrationExpTable 26 := by
  change calibrationDirichletRat 26 = intPairRat (-1025735937242814,-17001779075470539) (10^18)
  have hk : Nat.log 2 26 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 26 = (458513501324354248260410548340705264494591212831636983906304000,944399835430282690746891092852791664412607811394828121826918400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 26) 24) =
      (907825844217773069,-337934836602487464) := by
    apply calibration_initial_grid_certificate 26 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (907825844217773069,-337934836602487464) 7 = (-1025735937242814,-17001779075470539) := by decide
  exact (calibration_exp_grid_eq 26 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_027 :
    calibrationDirichletRat 27 = calibrationExpTable 27 := by
  change calibrationDirichletRat 27 = intPairRat (-9021053643287321,-13513418656968575) (10^18)
  have hk : Nat.log 2 27 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 27 = (1024843898158419860832711779768093500287261017118568982920193536,1958619271508741377882424275586739670260725311001315098025742975) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 27) 24) =
      (906089162285362579,-341553408936394693) := by
    apply calibration_initial_grid_certificate 27 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (906089162285362579,-341553408936394693) 7 = (-9021053643287321,-13513418656968575) := by decide
  exact (calibration_exp_grid_eq 27 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_028 :
    calibrationDirichletRat 28 = calibrationExpTable 28 := by
  change calibrationDirichletRat 28 = intPairRat (-13820917244862377,-7073260744696809) (10^18)
  have hk : Nat.log 2 28 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 28 = (2235377266071061283761277112683676680832280806957888074718117888,3994485706555895882770029464632840025266113640000434136625971200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 28) 24) =
      (904402138968640710,-345032297335820606) := by
    apply calibration_initial_grid_certificate 28 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (904402138968640710,-345032297335820606) 7 = (-13820917244862377,-7073260744696809) := by decide
  exact (calibration_exp_grid_eq 28 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_029 :
    calibrationDirichletRat 29 = calibrationExpTable 29 := by
  change calibrationDirichletRat 29 = intPairRat (-14856967065070416,271196743800466) (10^18)
  have hk : Nat.log 2 29 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 29 = (4767810179118615921514111418881138007126871716318832890870899200,8017072802750826160098918698469310641481191851198673248291015625) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 29) 24) =
      (902761788570739189,-348381538298410403) := by
    apply calibration_initial_grid_certificate 29 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (902761788570739189,-348381538298410403) 7 = (-14856967065070416,271196743800466) := by decide
  exact (calibration_exp_grid_eq 29 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_030 :
    calibrationDirichletRat 30 = calibrationExpTable 30 := by
  change calibrationDirichletRat 30 = intPairRat (-12547665444717411,6739161548059186) (10^18)
  have hk : Nat.log 2 30 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 30 = (9960956462549060474694533835878246986665305825971754256591486976,15846037615361744499366109464847208812329692650405534483926220800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 30) 24) =
      (901165394818416718,-351610133532051224) := by
    apply calibration_initial_grid_certificate 30 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (901165394818416718,-351610133532051224) 7 = (-12547665444717411,6739161548059186) := by decide
  exact (calibration_exp_grid_eq 30 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_031 :
    calibrationDirichletRat 31 = calibrationExpTable 31 := by
  change calibrationDirichletRat 31 = intPairRat (-7930657097000978,11135477217234452) (10^18)
  have hk : Nat.log 2 31 = 4 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 31 = (20413839240774321487299191555855155997406722436030105829822656000,30864659942175697394897848004511900094927172146592967802782121275) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 31) 24) =
      (899610478890797145,-354726186947346233) := by
    apply calibration_initial_grid_certificate 31 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (899610478890797145,-354726186947346233) 7 = (-7930657097000978,11135477217234452) := by decide
  exact (calibration_exp_grid_eq 31 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_032 :
    calibrationDirichletRat 32 = calibrationExpTable 32 := by
  change calibrationDirichletRat 32 = intPairRat (-2279630925152017,12939736254874460) (10^18)
  have hk : Nat.log 2 32 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 32 = (0,442595601789267044203856966796327974948564858972758859905192112947200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 32) 24) =
      (898094772098089054,-357737019751521852) := by
    apply calibration_initial_grid_certificate 32 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (898094772098089054,-357737019751521852) 7 = (-2279630925152017,12939736254874460) := by decide
  exact (calibration_exp_grid_eq 32 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_033 :
    calibrationDirichletRat 33 = calibrationExpTable 33 := by
  change calibrationDirichletRat 33 = intPairRat (3206559605370330,12229836435529839) (10^18)
  have hk : Nat.log 2 33 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 33 = (22023830842001724101714450708882271409841620902722451670155409241600,715718027439213365525580927759576584009568268549628555774688720703125) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 33) 24) =
      (896616192416691676,-360649267709284739) := by
    apply calibration_initial_grid_certificate 33 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (896616192416691676,-360649267709284739) 7 = (3206559605370330,12229836435529839) := by decide
  exact (calibration_exp_grid_eq 33 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_034 :
    calibrationDirichletRat 34 = calibrationExpTable 34 := by
  change calibrationDirichletRat 34 = intPairRat (7605244734078147,9513959743119281) (10^18)
  have hk : Nat.log 2 34 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 34 = (69652858562509424851812756807691070789675273119709378749952654573568,1148920297984062650544759330649268696049669404698175734086565153996800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 34) 24) =
      (895172824241403151,-363468963782679213) := by
    apply calibration_initial_grid_certificate 34 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (895172824241403151,-363468963782679213) 7 = (7605244734078147,9513959743119281) := by decide
  exact (calibration_exp_grid_eq 34 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_035 :
    calibrationDirichletRat 35 = calibrationExpTable 35 := by
  change calibrationDirichletRat 35 = intPairRat (10361105175932888,5534606368315473) (10^18)
  have hk : Nat.log 2 35 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 35 = (164101943067441567809471469511923880019527831335513336116578072846848,1831246400789215326435405311061811229928447471307830808219104932432775) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 35) 24) =
      (893762900836290033,-366201608707223768) := by
    apply calibration_initial_grid_certificate 35 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (893762900836290033,-366201608707223768) 7 = (10361105175932888,5534606368315473) := by decide
  exact (calibration_exp_grid_eq 35 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_036 :
    calibrationDirichletRat 36 = calibrationExpTable 36 := by
  change calibrationDirichletRat 36 = intPairRat (11287778139259811,1089443768221109) (10^18)
  have hk : Nat.log 2 36 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 36 = (341418411672684079090674934476627387476038651558197268236053893873664,2898706165705624009025708099973257763373785004957449223041495701913600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 36) 24) =
      (892384789061120248,-368852231554977811) := by
    apply calibration_initial_grid_certificate 36 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (892384789061120248,-368852231554977811) 7 = (11287778139259811,1089443768221109) := by decide
  exact (calibration_exp_grid_eq 36 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_037 :
    calibrationDirichletRat 37 = calibrationExpTable 37 := by
  change calibrationDirichletRat 37 = intPairRat (10509046734066568,-3105938220711115) (10^18)
  have hk : Nat.log 2 37 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 37 = (661702107048734704651259895163403376223536432417651614164167046848000,4557741746084608759813432556493872205003992808818261372338289634831825) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 37) 24) =
      (891036976026016801,-371425441940050050) := by
    apply calibration_initial_grid_certificate 37 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (891036976026016801,-371425441940050050) 7 = (10509046734066568,-3105938220711115) := by decide
  exact (calibration_exp_grid_eq 37 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_038 :
    calibrationDirichletRat 38 = calibrationExpTable 38 := by
  change calibrationDirichletRat 38 = intPairRat (8368530186496509,-6504568156448305) (10^18)
  have hk : Nat.log 2 38 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 38 = (1223537618587821311614990829678193289709996721140603319488704256409600,7119789289055251135579837972570415982750000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 38) 24) =
      (889718057387580855,-373925475211556967) := by
    apply calibration_initial_grid_certificate 38 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (889718057387580855,-373925475211556967) 7 = (8368530186496509,-6504568156448305) := by decide
  exact (calibration_exp_grid_eq 38 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_039 :
    calibrationDirichletRat 39 = calibrationExpTable 39 := by
  change calibrationDirichletRat 39 = intPairRat (5331654015425720,-8766508603184102) (10^18)
  have hk : Nat.log 2 39 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 39 = (2186349144686271718205342021185449575175906695333152093408048324971008,11051893994605303586426219151441969415655906161486229493201111963612675) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 39) 24) =
      (888426727048499703,-376356231733318593) := by
    apply calibration_initial_grid_certificate 39 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (888426727048499703,-376356231733318593) 7 = (5331654015425720,-8766508603184102) := by decide
  exact (calibration_exp_grid_eq 39 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_040 :
    calibrationDirichletRat 40 = calibrationExpTable 40 := by
  change calibrationDirichletRat 40 = intPairRat (1896616983555994,-9758279607489674) (10^18)
  have hk : Nat.log 2 40 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 40 = (3804693095928031817180796809295308516060944891443905072609579570823168,17050428181859582141578192670906484335124412021634325589845736842854400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 40) 24) =
      (887161768062137977,-378721311153826885) := by
    apply calibration_initial_grid_certificate 40 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (887161768062137977,-378721311153826885) 7 = (1896616983555994,-9758279607489674) := by decide
  exact (calibration_exp_grid_eq 40 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_041 :
    calibrationDirichletRat 41 = calibrationExpTable 41 := by
  change calibrationDirichletRat 41 = intPairRat (-1475935126307401,-9525066262165971) (10^18)
  have hk : Nat.log 2 41 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 41 = (6480391481014913505813662198231909155581064468123521700569380160751104,26147884872483387122597313556125248599234171169559267208430917823047725) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 41) 24) =
      (885922044575756095,-381024042413095608) := by
    apply calibration_initial_grid_certificate 41 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (885922044575756095,-381024042413095608) 7 = (-1475935126307401,-9525066262165971) := by decide
  exact (calibration_exp_grid_eq 41 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_042 :
    calibrationDirichletRat 42 = calibrationExpTable 42 := by
  change calibrationDirichletRat 42 = intPairRat (-4410677491798966,-8247392222006717) (10^18)
  have hk : Nat.log 2 42 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 42 = (10841122920433970056709594463854347862237700254853739575878610845696000,39866784819795986413452857854801635977518866619739010289099598934835200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 42) 24) =
      (884706494672311343,-383267510106449792) := by
    apply calibration_initial_grid_certificate 42 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (884706494672311343,-383267510106449792) 7 = (-4410677491798966,-8247392222006717) := by decide
  exact (calibration_exp_grid_eq 42 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_043 :
    calibrationDirichletRat 43 = calibrationExpTable 43 := by
  change calibrationDirichletRat 43 = intPairRat (-6643243898054758,-6192217042571057) (10^18)
  have hk : Nat.log 2 43 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 43 = (17857964343401759168770595019471880156673434101122638563663462241497600,60440363211832890773900477262257913135812259497470222413539886474609375) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 43) 24) =
      (883514123992441796,-385454577722682151) := by
    apply calibration_initial_grid_certificate 43 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (883514123992441796,-385454577722682151) 7 = (-6643243898054758,-6192217042571057) := by decide
  exact (calibration_exp_grid_eq 43 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_044 :
    calibrationDirichletRat 44 = calibrationExpTable 44 := by
  change calibrationDirichletRat 44 = intPairRat (-8026859658291494,-3665950008465008) (10^18)
  have hk : Nat.log 2 44 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 44 = (29019879361384338790515132021802622136188308698788203186180380791144448,91127459111422941485269022468908486791298458603329929092030345825484800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 44) 24) =
      (882344000036124829,-387587908190326378) := by
    apply calibration_initial_grid_certificate 44 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (882344000036124829,-387587908190326378) 7 = (-8026859658291494,-3665950008465008) := by decide
  exact (calibration_exp_grid_eq 44 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_045 :
    calibrationDirichletRat 45 = calibrationExpTable 45 := by
  change calibrationDirichletRat 45 = intPairRat (-8524444784206750,-974293481282770) (10^18)
  have hk : Nat.log 2 45 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 45 = (46590916271475835873064743950495560224422819766422621366207956944383488,136659674111877224082402712818299218807764258356639218637306865109226025) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 45) 24) =
      (881195247058358624,-389669982097226093) := by
    apply calibration_initial_grid_certificate 45 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (881195247058358624,-389669982097226093) 7 = (-8524444784206750,-974293481282770) := by decide
  exact (calibration_exp_grid_eq 45 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_046 :
    calibrationDirichletRat 46 = calibrationExpTable 46 := by
  change calibrationDirichletRat 46 = intPairRat (-8190992427295030,1608479547967715) (10^18)
  have hk : Nat.log 2 46 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 46 = (73986779957571923874243241182630340746475376821554534817475325585260544,203873408488275562223978053995050090706680463221580866274580554684825600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 46) 24) =
      (880067041485605585,-391703113892114323) := by
    apply calibration_initial_grid_certificate 46 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (880067041485605585,-391703113892114323) 7 = (-8190992427295030,1608479547967715) := by decide
  exact (calibration_exp_grid_eq 46 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_047 :
    calibrationDirichletRat 47 = calibrationExpTable 47 := by
  change calibrationDirichletRat 47 = intPairRat (-7150673422105033,3860052720097601) (10^18)
  have hk : Nat.log 2 47 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 47 = (116322660475338368815582837724332573566052327434222386494681683706944000,302599168560871033840165762220543981730196133172914363768137512465426075) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 47) 24) =
      (878958607790113100,-393689466330209984) := by
    apply calibration_initial_grid_certificate 47 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (878958607790113100,-393689466330209984) 7 = (-7150673422105033,3860052720097601) := by decide
  exact (calibration_exp_grid_eq 47 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_048 :
    calibrationDirichletRat 48 = calibrationExpTable 48 := by
  change calibrationDirichletRat 48 = intPairRat (-5572371067828958,5620960261945154) (10^18)
  have hk : Nat.log 2 48 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 48 = (181205336923343195099191896845953409487799924078351609442297116727705600,446907349855129181178964483211752636416000000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 48) 24) =
      (877869214767951689,-395631063386029673) := by
    apply calibration_initial_grid_certificate 48 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (877869214767951689,-395631063386029673) 7 = (-5572371067828958,5620960261945154) := by decide
  exact (calibration_exp_grid_eq 48 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_049 :
    calibrationDirichletRat 49 = calibrationExpTable 49 := by
  change calibrationDirichletRat 49 = intPairRat (-3646438532110235,6797242403926785) (10^18)
  have hk : Nat.log 2 49 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 49 = (279871783099690133206684371843823804340631154595973664066942910279013888,656845888231782591081110032947308418807276590502414004166247027737081925) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 49) 24) =
      (876798172173973985,-397529801824233737) := by
    apply calibration_initial_grid_certificate 49 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (876798172173973985,-397529801824233737) 7 = (-3646438532110235,6797242403926785) := by decide
  exact (calibration_exp_grid_eq 49 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_050 :
    calibrationDirichletRat 50 = calibrationExpTable 50 := by
  change calibrationDirichletRat 50 = intPairRat (-1564554847351155,7356677961182874) (10^18)
  have hk : Nat.log 2 50 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 50 = (428816670549109359676308462013972371584435923810949433154031807845367808,960853827107219574074495638210900805455576801697762541450633817777766400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 50) 24) =
      (875744827673135208,-399387461592201878) := by
    apply calibration_initial_grid_certificate 50 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (875744827673135208,-399387461592201878) 7 = (-1564554847351155,7356677961182874) := by decide
  exact (calibration_exp_grid_eq 50 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_051 :
    calibrationDirichletRat 51 = calibrationExpTable 51 := by
  change calibrationDirichletRat 51 = intPairRat (496264907170624,7320515091999467) (10^18)
  have hk : Nat.log 2 51 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 51 = (652106152338942819696662791066310710175432153512415965486371131279081984,1399100024032788807487467129081008303906113454745774862563237484758465975) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 51) 24) =
      (874708564072917501,-401205715175225346) := by
    apply calibration_initial_grid_certificate 51 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (874708564072917501,-401205715175225346) 7 = (496264907170624,7320515091999467) := by decide
  exact (calibration_exp_grid_eq 51 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_052 :
    calibrationDirichletRat 52 = calibrationExpTable 52 := by
  change calibrationDirichletRat 52 = intPairRat (2385121151341331,6752506821295655) (10^18)
  have hk : Nat.log 2 52 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 52 = (984650246481277092298564098328378088289649614000428200010827004116992000,2028083203760423122396389528738219770476778800007461463393859150230323200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 52) 24) =
      (873688796806121946,-402986136035953052) := by
    apply calibration_initial_grid_certificate 52 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (873688796806121946,-402986136035953052) 7 = (2385121151341331,6752506821295655) := by decide
  exact (calibration_exp_grid_eq 52 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_053 :
    calibrationDirichletRat 53 = calibrationExpTable 53 := by
  change calibrationDirichletRat 53 = intPairRat (3984263924819394,5746808343981501) (10^18)
  have hk : Nat.log 2 53 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 53 = (1476807814694407713243599167504468833545030372933596095902528022406233600,2926945241405781507059785538149357576688130647370242513716220855712890625) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 53) 24) =
      (872684971637160619,-404730206243425394) := by
    apply calibration_initial_grid_certificate 53 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (872684971637160619,-404730206243425394) 7 = (3984263924819394,5746808343981501) := by decide
  exact (calibration_exp_grid_eq 53 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_054 :
    calibrationDirichletRat 54 = calibrationExpTable 54 := by
  change calibrationDirichletRat 54 = intPairRat (5212174591495275,4415976720119662) (10^18)
  have hk : Nat.log 2 54 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 54 = (2200835513047783964656684210548958024001976336969974967981106907555299328,4206102858222694398063494998420769047517819501995038679505800121863372800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 54) 24) =
      (871696562568300969,-406439323383174766) := by
    apply calibration_initial_grid_certificate 54 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (871696562568300969,-406439323383174766) 7 = (5212174591495275,4415976720119662) := by decide
  exact (calibration_exp_grid_eq 54 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_055 :
    calibrationDirichletRat 55 = calibrationExpTable 55 := by
  change calibrationDirichletRat 55 = intPairRat (6023363285890537,2879981292372718) (10^18)
  have hk : Nat.log 2 55 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 55 = (3259876957181687957537339044016558715377305530349745483155443699122416128,6019005380785860842903557561237415751343771978041995124656276171053444275) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 55) 24) =
      (870723069925172492,-408114806828059634) := by
    apply calibration_initial_grid_certificate 55 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (870723069925172492,-408114806828059634) 7 = (6023363285890537,2879981292372718) := by decide
  exact (calibration_exp_grid_eq 55 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_056 :
    calibrationDirichletRat 56 = calibrationExpTable 56 := by
  change calibrationDirichletRat 56 = intPairRat (6405638846299060,1256819844941123) (10^18)
  have hk : Nat.log 2 56 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 56 = (4800436125998549312883230535084849068606238063486309265071360373816295424,8578092736998512806239163219777218278058885890410691021305271044118937600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 56) 24) =
      (869764018603312374,-409757903439397251) := by
    apply calibration_initial_grid_certificate 56 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (869764018603312374,-409757903439397251) 7 = (6405638846299060,1256819844941123) := by decide
  exact (calibration_exp_grid_eq 56 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_057 :
    calibrationDirichletRat 57 = calibrationExpTable 57 := by
  change calibrationDirichletRat 57 = intPairRat (6375610058877971,-344937594247368) (10^18)
  have hk : Nat.log 2 57 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 57 = (7029609861169409592079290322189198656069258242982813222091346252258240000,12176377569208441625465476245281299107491527652270165111790281397584495325) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 57) 24) =
      (868818956459661895,-411369792759295052) := by
    apply calibration_initial_grid_certificate 57 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (868818956459661895,-411369792759295052) 7 = (6375610058877971,-344937594247368) := by decide
  exact (calibration_exp_grid_eq 57 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_058 :
    calibrationDirichletRat 58 = calibrationExpTable 58 := by
  change calibrationDirichletRat 58 = intPairRat (5973118995438358,-1831577819287490) (10^18)
  have hk : Nat.log 2 58 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 58 = (10238794396425178743844005673297322325936264472188388387589824511056281600,17216532748732928597303057967444287232413250000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 58) 24) =
      (867887452834778306,-412951591747626740) := by
    apply calibration_initial_grid_certificate 58 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (867887452834778306,-412951591747626740) 7 = (5973118995438358,-1831577819287490) := by decide
  exact (calibration_exp_grid_eq 58 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_059 :
    calibrationDirichletRat 59 = calibrationExpTable 59 := by
  change calibrationDirichletRat 59 = intPairRat (5255211935610772,-3127715944492215) (10^18)
  have hk : Nat.log 2 59 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 59 = (14836164121733997976743215340366740005080301204100442616481818984775520768,24249961997339385747547727645095468901898258064987638328167915940618076175) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 59) 24) =
      (866969097193139056,-414504359110669038) := by
    apply calibration_initial_grid_certificate 59 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (866969097193139056,-414504359110669038) 7 = (5255211935610772,-3127715944492215) := by decide
  exact (calibration_exp_grid_eq 59 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_060 :
    calibrationDirichletRat 60 = calibrationExpTable 60 := by
  change calibrationDirichletRat 60 = intPairRat (4290139365493584,-4177997263518761) (10^18)
  have hk : Nat.log 2 60 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 60 = (21390991121764031767169629207531251122769018310193475975904614496964968448,34029106664582259917142666441137411742919515751611665872931678006437478400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 60) 24) =
      (866063497870321343,-416029099262853549) := by
    apply calibration_initial_grid_certificate 60 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (866063497870321343,-416029099262853549) 7 = (4290139365493584,-4177997263518761) := by decide
  exact (calibration_exp_grid_eq 60 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_061 :
    calibrationDirichletRat 61 = calibrationExpTable 61 := by
  change calibrationDirichletRat 61 = intPairRat (3151757952639840,-4947290987620805) (10^18)
  have hk : Nat.log 2 61 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 61 = (30693887929720400120099324984492812064138514895320154924882663659121380864,47577246678166359950113651867247077935075047523416593765976514995082459225) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 61) 24) =
      (865170280917069256,-417526765958265396) := by
    apply calibration_initial_grid_certificate 61 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (865170280917069256,-417526765958265396) 7 = (3151757952639840,-4947290987620805) := by decide
  exact (calibration_exp_grid_eq 61 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_062 :
    calibrationDirichletRat 62 = calibrationExpTable 62 := by
  change calibrationDirichletRat 62 = intPairRat (1914594225248323,-5419673749597017) (10^18)
  have hk : Nat.log 2 62 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 62 = (43838385962463590252270053549818626160920066836649378305253624499929088000,66281352526902935698539327220078735675265749935689457268265094344815411200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 62) 24) =
      (864289089031337948,-418998265624327822) := by
    apply calibration_initial_grid_certificate 62 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (864289089031337948,-418998265624327822) 7 = (1914594225248323,-5419673749597017) := by decide
  exact (calibration_exp_grid_eq 62 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_063 :
    calibrationDirichletRat 63 = calibrationExpTable 63 := by
  change calibrationDirichletRat 63 = intPairRat (649728415990993,-5596507931308367) (10^18)
  have hk : Nat.log 2 63 = 5 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 63 = (62331001139019913767361656644148236349260162372832654654003901017625049600,92015219052963637399846942268376453384231204889880376867949962615966796875) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 63) 24) =
      (863419580570350234,-420444460426458539) := by
    apply calibration_initial_grid_certificate 63 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (863419580570350234,-420444460426458539) 7 = (649728415990993,-5596507931308367) := by decide
  exact (calibration_exp_grid_eq 63 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_064 :
    calibrationDirichletRat 64 = calibrationExpTable 64 := by
  change calibrationDirichletRat 64 = intPairRat (-578428813613464,-5493905553664145) (10^18)
  have hk : Nat.log 2 64 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 64 = (0,950466817519170519333076014725993272646996675711425729093522892852681087385600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 64) 24) =
      (862561428635533538,-421866171089292661) := by
    apply calibration_initial_grid_certificate 64 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (862561428635533538,-421866171089292661) 7 = (-578428813613464,-5493905553664145) := by decide
  exact (calibration_exp_grid_eq 64 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_065 :
    calibrationDirichletRat 65 = calibrationExpTable 65 := by
  change calibrationDirichletRat 65 = intPairRat (-1714462857400639,-5139839563758341) (10^18)
  have hk : Nat.log 2 65 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 65 = (18756763587488806969061267597585031590224069067538023827420392390325516045824,1209787017459994396849448879040082110477890377420860626946523976930508740522325) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 65) 24) =
      (861714320223939275,-423264179497273738) := by
    apply calibration_initial_grid_certificate 65 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (861714320223939275,-423264179497273738) 7 = (-1714462857400639,-5139839563758341) := by decide
  exact (calibration_exp_grid_eq 65 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_066 :
    calibrationDirichletRat 66 = calibrationExpTable 66 := by
  change calibrationDirichletRat 66 = intPairRat (-2713432989404996,-4571126715738830) (10^18)
  have hk : Nat.log 2 66 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 66 = (47295816599516774096239271662626686209732787158411463644129030965084081356800,1536992760504526016449231968064359989564246132250000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 66) 24) =
      (860877955440395547,-424639231094963825) := by
    apply calibration_initial_grid_certificate 66 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (860877955440395547,-424639231094963825) 7 = (-2713432989404996,-4571126715738830) := by decide
  exact (calibration_exp_grid_eq 66 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_067 :
    calibrationDirichletRat 67 = calibrationExpTable 67 := by
  change calibrationDirichletRat 67 = intPairRat (-3541586191881560,-3830464583642547) (10^18)
  have hk : Nat.log 2 67 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 67 = (89288177584682391076400491529480375449139172039290762449388721921445445171712,1949117701687402066766709396432903787534446146889919472594417254602046112303175) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 67) 24) =
      (860052046765218400,-425992037105269209) := by
    apply calibration_initial_grid_certificate 67 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (860052046765218400,-425992037105269209) 7 = (-3541586191881560,-3830464583642547) := by decide
  exact (calibration_exp_grid_eq 67 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_068 :
    calibrationDirichletRat 68 = calibrationExpTable 68 := by
  change calibrationDirichletRat 68 = intPairRat (-4176414563727475,-2963663171350389) (10^18)
  have hk : Nat.log 2 68 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 68 = (149578374799445775715152718402317255156438096254509837377762006470929693016064,2467287552776061906652408954664729747924947242395226764381294884694729844326400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 68) 24) =
      (859236318372816425,-427323276581880589) := by
    apply calibration_initial_grid_certificate 68 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (859236318372816425,-427323276581880589) 7 = (-4176414563727475,-2963663171350389) := by decide
  exact (calibration_exp_grid_eq 68 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_069 :
    calibrationDirichletRat 69 = calibrationExpTable 69 := by
  change calibrationDirichletRat 69 = intPairRat (-4606175399449888,-2017171694693071) (10^18)
  have hk : Nat.log 2 69 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 69 = (234521061943193077607994553980721722054824253132807415521079781212098069952000,3117660139419555501392756441533970266316371393504861712045231671165723459182225) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 69) 24) =
      (858430505496976245,-428633598310551389) := by
    apply calibration_initial_grid_certificate 69 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (858430505496976245,-428633598310551389) 7 = (-4606175399449888,-2017171694693071) := by decide
  exact (calibration_exp_grid_eq 69 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_070 :
    calibrationDirichletRat 70 = calibrationExpTable 70 := by
  change calibrationDirichletRat 70 = intPairRat (-4828995428080463,-1035965131768003) (10^18)
  have hk : Nat.log 2 70 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 70 = (352406239342357728066323160299387073362649938473916890996279233153958888341504,3932571701153694208271015033757593133534109154660515835001151843595529171763200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 70) 24) =
      (857634353839019513,-429923622572356548) := by
    apply calibration_initial_grid_certificate 70 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (857634353839019513,-429923622572356548) 7 = (-4828995428080463,-1035965131768003) := by decide
  exact (calibration_exp_grid_eq 70 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_071 :
    calibrationDirichletRat 71 = calibrationExpTable 71 := by
  change calibrationDirichletRat 71 = intPairRat (-4851676180275138,-61824081316476) (10^18)
  have hk : Nat.log 2 71 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 71 = (513994724988781994773588343860190909921904073316841068658444758756578233868800,4951932586330764707236627644093046773376891589574071158538572490215301513671875) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 71) 24) =
      (856847619015381465,-431193942780761664) := by
    apply calibration_initial_grid_certificate 71 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (856847619015381465,-431193942780761664) 7 = (-4851676180275138,-61824081316476) := by decide
  exact (calibration_exp_grid_eq 71 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_072 :
    calibrationDirichletRat 72 = calibrationExpTable 72 := by
  change calibrationDirichletRat 72 = intPairRat (-4688308000525573,867984217931339) (10^18)
  have hk : Nat.log 2 72 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 72 = (733190456193221388117163131072028752793752996037198353895195541140420817846272,6224924091209605941018912556313720284134256610013721142271916845321738308812800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 72) 24) =
      (856070066041482150,-432445127003167469) := by
    apply calibration_initial_grid_certificate 72 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (856070066041482150,-432445127003167469) 7 = (-4688308000525573,867984217931339) := by decide
  exact (calibration_exp_grid_eq 72 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_073 :
    calibrationDirichletRat 73 = calibrationExpTable 73 := by
  change calibrationDirichletRat 73 = intPairRat (-4358787566686776,1721636150320620) (10^18)
  have hk : Nat.log 2 73 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 73 = (1027882193450965151554683497638968518319524129919939651896149136678124543450624,7812058417831435466951840812767912288708311607553854365936857451038493139660525) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 73) 24) =
      (855301468849048691,-433677719376558913) := by
    apply calibration_initial_grid_certificate 73 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (855301468849048691,-433677719376558913) 7 = (-4358787566686776,1721636150320620) := by decide
  exact (calibration_exp_grid_eq 73 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_074 :
    calibrationDirichletRat 74 = calibrationExpTable 74 := by
  change calibrationDirichletRat 74 = intPairRat (-3887319359274707,2473320898637769) (10^18)
  have hk : Nat.log 2 74 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 74 = (1420994454734303317328690167461603038468036481349163947978353920646529941504000,9787675871523665336176905945821426772447778331646806500886516515089235417497600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 74) 24) =
      (854541609834304337,-434892241425965649) := by
    apply calibration_initial_grid_certificate 74 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (854541609834304337,-434892241425965649) 7 = (-3887319359274707,2473320898637769) := by decide
  exact (calibration_exp_grid_eq 74 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_075 :
    calibrationDirichletRat 75 = calibrationExpTable 75 := by
  change calibrationDirichletRat 75 = intPairRat (-3300966488858317,3103486718293006) (10^18)
  have hk : Nat.log 2 75 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 75 = (1941796281862118516000791282740047499810385248813765557771967806325369147165184,12242967828318799307347712651190518565780037202597492866963031238519731810716575) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 75) 24) =
      (853790279434671048,-436089193293617858) := by
    apply calibration_initial_grid_certificate 75 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (853790279434671048,-436089193293617858) 7 = (-3300966488858317,3103486718293006) := by decide
  exact (calibration_exp_grid_eq 75 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_076 :
    calibrationDirichletRat 76 = calibrationExpTable 76 := by
  change calibrationDirichletRat 76 = intPairRat (-2628301521968305,3598809018918196) (10^18)
  have hk : Nat.log 2 76 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 76 = (2627527028630207118639105278403873191835544620783061537456512111347615190220800,15289631075451697182191133044584440851513475072000000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 76) 24) =
      (853047275731839994,-437269054885946036) := by
    apply calibration_initial_grid_certificate 76 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (853047275731839994,-437269054885946036) 7 = (-2628301521968305,3598809018918196) := by decide
  exact (calibration_exp_grid_eq 76 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_077 :
    calibrationDirichletRat 77 = calibrationExpTable 77 := by
  change calibrationDirichletRat 77 = intPairRat (-1898194082923145,3951928095431661) (10^18)
  have hk : Nat.log 2 77 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 77 = (3525411115708588891869292719183527214841468480545093368590033725844955666744832,19064279331632754235175869598227747901383529288716974001971724524709674889672425) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 77) 24) =
      (852312404079251203,-438432286944915376) := by
    apply calibration_initial_grid_certificate 77 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (852312404079251203,-438432286944915376) 7 = (-1898194082923145,3951928095431661) := by decide
  exact (calibration_exp_grid_eq 77 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_078 :
    calibrationDirichletRat 78 = calibrationExpTable 78 := by
  change calibrationDirichletRat 78 = intPairRat (-1138759480973214,4161004743575954) (10^18)
  have hk : Nat.log 2 78 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 78 = (4695149037032554604930835896743022538218806351801662032890752369469029754077184,23733761632844289665926060386186064941037173676414125213824715117275390568038400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 78) 24) =
      (851585476752192049,-439579332049595646) := by
    apply calibration_initial_grid_certificate 78 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (851585476752192049,-439579332049595646) 7 = (-1138759480973214,4161004743575954) := by decide
  exact (calibration_exp_grid_eq 78 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_079 :
    calibrationDirichletRat 79 = calibrationExpTable 79 := by
  change calibrationDirichletRat 79 = intPairRat (-376481675915020,4229140263611471) (10^18)
  have hk : Nat.log 2 79 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 79 = (6211990319106130183253363839830342210353415885141205823073851144357509045056000,29501565458650624599895078584400947364133169646270035125901758703503795034800475) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 79) 24) =
      (850866312618876287,-440710615553338098) := by
    apply calibration_initial_grid_certificate 79 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (850866312618876287,-440710615553338098) 7 = (-376481675915020,4229140263611471) := by decide
  exact (calibration_exp_grid_eq 79 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_080 :
    calibrationDirichletRat 80 = calibrationExpTable 80 := by
  change calibrationDirichletRat 80 = intPairRat (364485331656938,4163704062157160) (10^18)
  have hk : Nat.log 2 80 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 80 = (8170516209163943712219486607572249441356024525804921252693324816497611179556864,36615515711941822881151989674165120446847826862074336439701674712540969644851200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 80) 24) =
      (850154736831002738,-441826546461455158) := by
    apply calibration_initial_grid_certificate 80 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (850154736831002738,-441826546461455158) 7 = (364485331656938,4163704062157160) := by decide
  exact (calibration_exp_grid_eq 80 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_081 :
    calibrationDirichletRat 81 = calibrationExpTable 81 := by
  change calibrationDirichletRat 81 = intPairRat (1062841107076504,3975607700658942) (10^18)
  have hk : Nat.log 2 81 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 81 = (10689286284524398687262386647857200201418345918316153395374550637649385993612800,45377019810004677872878960256148163129736567665505698904511518776416778564453125) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 81) 24) =
      (849450580532417111,-442927518253870354) := by
    apply calibration_initial_grid_certificate 81 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (849450580532417111,-442927518253870354) 7 = (1062841107076504,3975607700658942) := by decide
  exact (calibration_exp_grid_eq 81 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_082 :
    calibrationDirichletRat 82 = calibrationExpTable 82 := by
  change calibrationDirichletRat 82 = intPairRat (1700496665035000,3678559230988152) (10^18)
  have hk : Nat.log 2 82 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 82 = (13916534738118029197869192505698759423431823883729080096145896184708607237947392,56152155193444638997431502150507701606790287909461561696968003762626746961100800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 82) 24) =
      (848753680584613046,-444013909656819893) := by
    apply calibration_initial_grid_certificate 82 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (848753680584613046,-444013909656819893) 7 = (1700496665035000,3678559230988152) := by decide
  exact (calibration_exp_grid_eq 82 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_083 :
    calibrationDirichletRat 83 = calibrationExpTable 83 := by
  change calibrationDirichletRat 83 = intPairRat (2262780242717769,3288326351874718) (10^18)
  have hk : Nat.log 2 83 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 83 = (18037139748792325069197142672093386848907131809143286246258761355836485422815744,69384949667685832797205275821481127350674934883597528554219357056010378620678775) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 83) 24) =
      (848063879307910750,-445086085367338939) := by
    apply calibration_initial_grid_certificate 83 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (848063879307910750,-445086085367338939) 7 = (2262780242717769,3288326351874718) := by decide
  exact (calibration_exp_grid_eq 83 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_084 :
    calibrationDirichletRat 84 = calibrationExpTable 84 := by
  change calibrationDirichletRat 84 = intPairRat (2738507544178164,2822031591462287) (10^18)
  have hk : Nat.log 2 84 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 84 = (23281134197589955760505486795838539087859217986423838370849772024087611179008000,85613268498846507518920179462054871545370261677382558623545141355916809574809600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 84) 24) =
      (847381024237244399,-446144396733950708) := by
    apply calibration_initial_grid_certificate 84 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (847381024237244399,-446144396733950708) 7 = (2738507544178164,2822031591462287) := by decide
  exact (calibration_exp_grid_eq 84 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_085 :
    calibrationDirichletRat 85 = calibrationExpTable 85 := by
  change calibrationDirichletRat 85 = intPairRat (3119934820341707,2297497583714983) (10^18)
  have hk : Nat.log 2 85 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 85 = (29934079340647837821766594616788427985513864594504644468356429406546747334956544,105487796641896224912391661195288693648156300519039866498821599807104848862885825) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 85) 24) =
      (846704967891573918,-447189182396691689) := by
    apply calibration_initial_grid_certificate 85 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (846704967891573918,-447189182396691689) 7 = (3119934820341707,2297497583714983) := by decide
  exact (calibration_exp_grid_eq 85 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_086 :
    calibrationDirichletRat 86 = calibrationExpTable 86 := by
  change calibrationDirichletRat 86 = intPairRat (3402613931688514,1732655714655869) (10^18)
  have hk : Nat.log 2 86 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 86 = (38349686414022334509368925067546104232271877808166444758081492138681523031244800,129794691676591893045521340100094676017761230468750000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 86) 24) =
      (846035567556013615,-448220768889348130) := by
    apply calibration_initial_grid_certificate 86 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (846035567556013615,-448220768889348130) 7 = (3402613931688514,1732655714655869) := by decide
  exact (calibration_exp_grid_eq 86 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_087 :
    calibrationDirichletRat 87 = calibrationExpTable 87 := by
  change calibrationDirichletRat 87 = intPairRat (3585168505417762,1145027073762217) (10^18)
  have hk : Nat.log 2 87 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 87 = (48965146299686267843033770814528805835563480607670306609720735779685646428733952,159482585036275500209392923248615099501032932573973491201512830487106291228066675) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 87) 24) =
      (845372685075840235,-449239471206544851) := by
    apply calibration_initial_grid_certificate 87 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (845372685075840235,-449239471206544851) 7 = (3585168505417762,1145027073762217) := by decide
  exact (calibration_exp_grid_eq 87 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_088 :
    calibrationDirichletRat 88 = calibrationExpTable 88 := by
  change calibrationDirichletRat 88 = intPairRat (3669009618097942,551280819884582) (10^18)
  have hk : Nat.log 2 88 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 88 = (62319716395505550195923343513382310520987221979423823757623867327396005285986304,195694728325569376851676058632925563792737428538255941074134654780013669672550400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 88) 24) =
      (844716186661606868,-450245593338114853) := by
    apply calibration_initial_grid_certificate 88 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (844716186661606868,-450245593338114853) 7 = (3669009618097942,551280819884582) := by decide
  exact (calibration_exp_grid_eq 88 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_089 :
    calibrationDirichletRat 89 = calibrationExpTable 89 := by
  change calibrationDirichletRat 89 = intPairRat (3658008266261984,-33128210606440) (10^18)
  have hk : Nat.log 2 89 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 89 = (79077219118371318779022100284803091408670238097530214020566568978553311789760000,239807220689988233397305054442211909826161129118101101727905353810304994692493725) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 89) 24) =
      (844065942704647599,-451239428772984903) := by
    apply calibration_initial_grid_certificate 89 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (844065942704647599,-451239428772984903) 7 = (3658008266261984,-33128210606440) := by decide
  exact (calibration_exp_grid_eq 89 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_090 :
    calibrationDirichletRat 90 = calibrationExpTable 90 := by
  change calibrationDirichletRat 90 = intPairRat (3558140371650597,-594243560402863) (10^18)
  have hk : Nat.log 2 90 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 90 = (100053230838331486364538341278996137078547215686443758841227007305551585921204224,293474415496265261300591630328137567560847800259730074259113335580204622623539200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 90) 24) =
      (843421827602311129,-452221260974636383) := by
    apply calibration_initial_grid_certificate 90 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (843421827602311129,-452221260974636383) 7 = (3558140371650597,-594243560402863) := by decide
  exact (calibration_exp_grid_eq 90 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_091 :
    calibrationDirichletRat 91 = calibrationExpTable 91 := by
  change calibrationDirichletRat 91 = intPairRat (3377118326787554,-1119815984985082) (10^18)
  have hk : Nat.log 2 91 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 91 = (126247886759639994943157941697372569585418463570231191911082496775357387074316800,358682793657639064560031036819371348279859636202261550285271368920803070068359375) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 91) 24) =
      (842783719592310496,-453191363830040396) := by
    apply calibration_initial_grid_certificate 91 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (842783719592310496,-453191363830040396) 7 = (3377118326787554,-1119815984985082) := by decide
  exact (calibration_exp_grid_eq 91 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_092 :
    calibrationDirichletRat 92 = calibrationExpTable 92 := by
  change calibrationDirichletRat 92 = intPairRat (3124021223438727,-1599441884880606) (10^18)
  have hk : Nat.log 2 92 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 92 = (158885400127059840303838168814218838381723985358926577460774926337823048059584512,437814810990596169593999384465231142733513059129410311034336419244432769731788800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 92) 24) =
      (842151500595620765,-454150002073819939) := by
    apply calibration_initial_grid_certificate 92 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (842151500595620765,-454150002073819939) 7 = (3124021223438727,-1599441884880606) := by decide
  exact (calibration_exp_grid_eq 92 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_093 :
    calibrationDirichletRat 93 = calibrationExpTable 93 := by
  change calibrationDirichletRat 93 = intPairRat (2808934006214058,-2024637413238903) (10^18)
  have hk : Nat.log 2 93 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 93 = (199461597545635409197489528327267175246513069474022570437844990961046842190308864,533724482839286182030615765871253925014855083054538214854265836730161335619872025) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 93) 24) =
      (841525056067397667,-455097431689258477) := by
    apply calibration_initial_grid_certificate 93 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (841525056067397667,-455097431689258477) 7 = (2808934006214058,-2024637413238903) := by decide
  exact (calibration_exp_grid_eq 93 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_094 :
    calibrationDirichletRat 94 = calibrationExpTable 94 := by
  change calibrationDirichletRat 94 = intPairRat (2442603924029173,-2388855186436766) (10^18)
  have hk : Nat.log 2 94 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 94 = (249801011262645054298457271602441733446854421077334370592864954725770264051712000,649826766382866237808610619978074370430406943821663952696398971434898661415321600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 94) 24) =
      (840904274855427794,-456033900287652241) := by
    apply calibration_initial_grid_certificate 94 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (840904274855427794,-456033900287652241) 7 = (2442603924029173,-2388855186436766) := by decide
  exact (calibration_exp_grid_eq 94 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_095 :
    calibrationDirichletRat 95 = calibrationExpTable 95 := by
  change calibrationDirichletRat 95 = intPairRat (2036120865744173,-2687451024041239) (10^18)
  have hk : Nat.log 2 95 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 95 = (312125349879650932381705435521670146027594599053496942825946875175302864820539904,790203145891632580058901275290087562357515602423309588221576061885003248324280075) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 95) 24) =
      (840289049065655649,-456959647467391962) := by
    apply calibration_initial_grid_certificate 95 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (840289049065655649,-456959647467391962) 7 = (2036120865744173,-2687451024041239) := by decide
  exact (calibration_exp_grid_eq 95 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_096 :
    calibrationDirichletRat 96 = calibrationExpTable 96 := by
  change calibrationDirichletRat 96 = intPairRat (1600626501645047,-2917608343396521) (10^18)
  have hk : Nat.log 2 96 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 96 = (389135497973210140967588336490787721844898392453901552071815457730295044558028800,959726225984905085509455589270009308124249325568000000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 96) 24) =
      (839679273934364663,-457874905154057544) := by
    apply calibration_initial_grid_certificate 96 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (839679273934364663,-457874905154057544) 7 = (1600626501645047,-2917608343396521) := by decide
  exact (calibration_exp_grid_eq 96 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_097 :
    calibrationDirichletRat 97 = calibrationExpTable 97 := by
  change calibrationDirichletRat 97 = intPairRat (1147055636155016,-3078227784593647) (10^18)
  have hk : Nat.log 2 97 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 97 = (484109580398707068220913813990832302498515063241769623806883126974590147706179072,1164206600981874516668485052860262240069549042859182655848709778181234747024735925) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 97) 24) =
      (839074847706618627,-458779897922715458) := by
    apply calibration_initial_grid_certificate 97 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (839074847706618627,-458779897922715458) 7 = (1147055636155016,-3078227784593647) := by decide
  exact (calibration_exp_grid_eq 97 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_098 :
    calibrationDirichletRat 98 = calibrationExpTable 98 := by
  change calibrationDirichletRat 98 = intPairRat (685911825712019,-3169789392032416) (10^18)
  have hk : Nat.log 2 98 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 98 = (601020077743187314928296492831763229614656826494213490222405077173713442044903424,1410565804233788748237754437443086075001362141517126178473219365593985877173862400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 98) 24) =
      (838475671520596984,-459674843303522703) := by
    apply calibration_initial_grid_certificate 98 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (838475671520596984,-459674843303522703) 7 = (685911825712019,-3169789392032416) := by decide
  exact (calibration_exp_grid_eq 98 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_099 :
    calibrationDirichletRat 99 = calibrationExpTable 99 := by
  change calibrationDirichletRat 99 = intPairRat (227078137132218,-3194194273812916) (10^18)
  have hk : Nat.log 2 99 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 99 = (744673505983570159971146090158209277341090128905748493650587991246006557747264000,1707039760744866246706163333063532129261761083706295415956414571745640244499511975) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 99) 24) =
      (837881649297482344,-460559952071662198) := by
    apply calibration_initial_grid_certificate 99 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (837881649297482344,-460559952071662198) 7 = (227078137132218,-3194194273812916) := by decide
  exact (calibration_exp_grid_eq 99 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_100 :
    calibrationDirichletRat 100 = calibrationExpTable 100 := by
  change calibrationDirichletRat 100 = intPairRat (-220337082830811,-3154592140028504) (10^18)
  have hk : Nat.log 2 100 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 100 = (920876787994015530868622995179034815501355997687787751053152372619805480225603584,2063417881830973178070504116905233455065880372054083695952158322913565041963827200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 100) 24) =
      (837292687636581555,-461435428522561927) := by
    apply calibration_initial_grid_certificate 100 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (837292687636581555,-461435428522561927) 7 = (-220337082830811,-3154592140028504) := by decide
  exact (calibration_exp_grid_eq 100 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_101 :
    calibrationDirichletRat 101 = calibrationExpTable 101 := by
  change calibrationDirichletRat 101 = intPairRat (-648120390830618,-3055200521201141) (10^18)
  have hk : Nat.log 2 101 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 101 = (1136635161050921244933043675583270693284390025188236403049389896362926015101580800,2491323766174027692194262803753571546807610910313628949805744923651218414306640625) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 101) 24) =
      (836708695715382897,-462301470733283393) := by
    apply calibration_initial_grid_certificate 101 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (836708695715382897,-462301470733283393) 7 = (-648120390830618,-3055200521201141) := by decide
  exact (calibration_exp_grid_eq 101 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_102 :
    calibrationDirichletRat 102 = calibrationExpTable 102 := by
  change calibrationDirichletRat 102 = intPairRat (-1049041020567349,-2901120819347891) (10^18)
  have hk : Nat.log 2 102 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 102 = (1400387298908076658905595663984942733789007761001339050856114371281089885091397632,3004544423526820979916755624638970599990593171299339514443999864459454910876876800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 102) 24) =
      (836129585194271593,-463158270810903453) := by
    apply calibration_initial_grid_certificate 102 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (836129585194271593,-463158270810903453) 7 = (-1049041020567349,-2901120819347891) := by decide
  exact (calibration_exp_grid_eq 102 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_103 :
    calibrationDirichletRat 103 = calibrationExpTable 103 := by
  change calibrationDirichletRat 103 = intPairRat (-1416908407121264,-2698155672547985) (10^18)
  have hk : Nat.log 2 103 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 103 = (1722284297735360170356687080946804537053427337524017853903158200348480966253289984,3619416033865027931776707719663352395152233542860009082147602996853239192404490275) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 103) 24) =
      (835555270125643966,-464006015128656987) := by
    apply calibration_initial_grid_certificate 103 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (835555270125643966,-464006015128656987) 7 = (-1416908407121264,-2698155672547985) := by decide
  exact (calibration_exp_grid_eq 103 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_104 :
    calibrationDirichletRat 104 = calibrationExpTable 104 := by
  change calibrationDirichletRat 104 = intPairRat (-1746602008322643,-2452631440978274) (10^18)
  have hk : Nat.log 2 104 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 104 = (2114520303317712093868153135040056078963522833715431424521324414298068998946816000,4355275516858960764907349087203753029729195636729085770628463108734794505755033600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 104) 24) =
      (834985666867177383,-464844884550555590) := by
    apply calibration_initial_grid_certificate 104 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (834985666867177383,-464844884550555590) 7 = (-1746602008322643,-2452631440978274) := by decide
  exact (calibration_exp_grid_eq 104 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_105 :
    calibrationDirichletRat 105 = calibrationExpTable 105 := by
  change calibrationDirichletRat 105 = intPairRat (-2034076232777219,-2171228965629293) (10^18)
  have hk : Nat.log 2 105 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 105 = (2591723866567542339228305075276609485081075020229449328780037715893665360495435264,5234988637896369746820975413629718758925520062184109718730088978547115925692149325) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 105) 24) =
      (834420693999028700,-465675054645149272) := by
    apply calibration_initial_grid_certificate 105 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (834420693999028700,-465675054645149272) 7 = (-2034076232777219,-2171228965629293) := by decide
  exact (calibration_exp_grid_eq 105 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_106 :
    calibrationDirichletRat 106 = calibrationExpTable 106 := by
  change calibrationDirichletRat 106 = intPairRat (-2276343439693489,-1860825123945204) (10^18)
  have hk : Nat.log 2 106 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 106 = (3171420633294854681235702252882259786963586597538239405787318729979164269268172800,6285567044510328319071686001562625577642666560915250000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 106) 24) =
      (833860272244748356,-466496695889053575) := by
    apply calibration_initial_grid_certificate 106 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (833860272244748356,-466496695889053575) 7 = (-2276343439693489,-1860825123945204) := by decide
  exact (calibration_exp_grid_eq 106 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_107 :
    calibrationDirichletRat 107 = calibrationExpTable 107 := by
  change calibrationDirichletRat 107 = intPairRat (-2471438038343184,-1528347119702831) (10^18)
  have hk : Nat.log 2 107 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 107 = (3874579733979328086658004847829637035256506053332239954732838171881454754037320192,7538888541581881795104927342842178233780986022368194804007902466730224570106930175) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 107) 24) =
      (833304324395710630,-467309973860823388) := by
    apply calibration_initial_grid_certificate 107 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (833304324395710630,-467309973860823388) 7 = (-2471438038343184,-1528347119702831) := by decide
  exact (calibration_exp_grid_eq 107 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_108 :
    calibrationDirichletRat 108 = calibrationExpTable 108 := by
  change calibrationDirichletRat 108 = intPairRat (-2618364699315465,-1180640904838478) (10^18)
  have hk : Nat.log 2 108 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 108 = (4726258276207806706736839276053676459982635703325959110708750656914852962625388544,9032537109839298562342558374838387353129052369149848941366218482858000378127974400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 108) 24) =
      (832752775238873063,-468115049425716585) := by
    apply calibration_initial_grid_certificate 108 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (832752775238873063,-468115049425716585) 7 = (-2618364699315465,-1180640904838478) := by decide
  exact (calibration_exp_grid_eq 108 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_109 :
    calibrationDirichletRat 109 = calibrationExpTable 109 := by
  change calibrationDirichletRat 109 = intPairRat (-2717033609457697,-824354643361711) (10^18)
  have hk : Nat.log 2 109 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 109 = (5756360697839326096502460719022560067871440810921194448792552653558616250488768000,10810781689345885748833215748152752068867390785999643907347201101264228158433105225) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 109) 24) =
      (832205551487689533,-468912078911855379) := by
    apply calibration_initial_grid_certificate 109 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (832205551487689533,-468912078911855379) 7 = (-2717033609457697,-824354643361711) := by decide
  exact (calibration_exp_grid_eq 109 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_110 :
    calibrationDirichletRat 110 = calibrationExpTable 110 := by
  change calibrationDirichletRat 110 = intPairRat (-2768185570341179,-465837694505925) (10^18)
  have hk : Nat.log 2 110 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 110 = (7000532460039671053849953946457512082504649776726046146038174786050020585131474944,12925715632461649549738886703784108971788384349485799587495074697909322514641715200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 110) 24) =
      (831662581716012291,-469701214278260578) := by
    apply calibration_initial_grid_certificate 110 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (831662581716012291,-469701214278260578) 7 = (-2768185570341179,-465837694505925) := by decide
  exact (calibration_exp_grid_eq 110 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_111 :
    calibrationDirichletRat 111 = calibrationExpTable 111 := by
  change calibrationDirichletRat 111 = intPairRat (-2773309567965324,-111055214595841) (10^18)
  have hk : Nat.log 2 111 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 111 = (8501210699911046982217717733759934418794148119258359446095831233756296356565004800,15438582029665456756472442556767481165800985631886277360536041669547557830810546875) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 111) 24) =
      (831123796294828174,-470482603275203641) := by
    apply calibration_initial_grid_certificate 111 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (831123796294828174,-470482603275203641) 7 = (-2773309567965324,-111055214595841) := by decide
  exact (calibration_exp_grid_eq 111 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_112 :
    calibrationDirichletRat 112 = calibrationExpTable 112 := by
  change calibrationDirichletRat 112 = intPairRat (-2734555239757077,234481845962469) (10^18)
  have hk : Nat.log 2 112 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 112 = (10308858083850352321138373307509003667379926392132035018611643955885661778977226752,18421313883731870851717195391674606455058174630754878972633489183453305063132364800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 112) 24) =
      (830589127331683610,-471256389597293308) := by
    apply calibration_initial_grid_certificate 112 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (830589127331683610,-471256389597293308) 7 = (-2734555239757077,234481845962469) := by decide
  exact (calibration_exp_grid_eq 112 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_113 :
    calibrationDirichletRat 113 = calibrationExpTable 113 := by
  change calibrationDirichletRat 113 = intPairRat (-2654642443059790,565771844524686) (10^18)
  have hk : Nat.log 2 113 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 113 = (12483410274807286869020321668733230526656740171157820988519019307952233664769519104,21958322417601805169058797021280124346906042827808955228839625773434879860231783525) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 113) 24) =
      (830058508612661608,-472022713029687468) := by
    apply calibration_initial_grid_certificate 113 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (830058508612661608,-472022713029687468) 7 = (-2654642443059790,565771844524686) := by decide
  exact (calibration_exp_grid_eq 113 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_114 :
    calibrationDirichletRat 114 = calibrationExpTable 114 := by
  change calibrationDirichletRat 114 = intPairRat (-2536769895356641,878363361253990) (10^18)
  have hk : Nat.log 2 114 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 114 = (15095972228680857256804626286345955676132308032294802139479358439030653473259520000,26148571721749116694249650625274026993535049931790009655829721306631290408769945600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 114) 24) =
      (829531875546782088,-472781709587796682) := by
    apply calibration_initial_grid_certificate 114 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (829531875546782088,-472781709587796682) 7 = (-2536769895356641,878363361253990) := by decide
  exact (calibration_exp_grid_eq 114 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_115 :
    calibrationDirichletRat 115 = calibrationExpTable 115 := by
  change calibrationDirichletRat 115 = intPairRat (-2384524617385663,1168382815616925) (10^18)
  have hk : Nat.log 2 115 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 115 = (18230804057429724039983399260632678318225123596497321738284260813525924348873562624,31107983560178676135011217326583309553684573694651351462019561280092012476633743575) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 115) 24) =
      (829009165112704385,-473533511650823219) := by
    apply calibration_initial_grid_certificate 115 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (829009165112704385,-473533511650823219) 7 = (-2384524617385663,1168382815616925) := by decide
  exact (calibration_exp_grid_eq 115 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_116 :
    calibrationDirichletRat 116 = calibrationExpTable 116 := by
  change calibrationDirichletRat 116 = intPairRat (-2201793671911858,1432549803769487) (10^18)
  have hk : Nat.log 2 116 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 116 = (21987643541557101007882182846225229937133454244227914837822234268682959943683276800,36972222553160456881859893885482723182622629953536000000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 116) 24) =
      (828490315807617832,-474278248089458492) := by
    apply calibration_initial_grid_certificate 116 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (828490315807617832,-474278248089458492) 7 = (-2201793671911858,1432549803769487) := by decide
  exact (calibration_exp_grid_eq 116 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_117 :
    calibrationDirichletRat 117 = calibrationExpTable 117 := by
  change calibrationDirichletRat 117 = intPairRat (-1992679458023483,1668181268896317) (10^18)
  have hk : Nat.log 2 117 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 117 = (26484419658751007448967020401797843642517714202343798369076175806869004038027597312,43899919243958738100271607266506117648711763235906473389998418737892926323331899425) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 117) 24) =
      (827975267598212885,-475016044388042237) := by
    apply calibration_initial_grid_certificate 117 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (827975267598212885,-475016044388042237) 7 = (-1992679458023483,1668181268896317) := by decide
  exact (calibration_exp_grid_eq 117 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_118 :
    calibrationDirichletRat 118 = calibrationExpTable 118 := by
  change calibrationDirichletRat 118 = intPairRat (-1761419597258643,1873185674853392) (10^18)
  have hk : Nat.log 2 118 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 118 = (31860419850468042060721139238380328483977383762720411068457041559101391799964401664,52076396853907750399223001217400066865719025354245074631878657280715857599030886400) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 118) 24) =
      (827463961873631405,-475747022761468583) := by
    apply calibration_initial_grid_certificate 118 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (827463961873631405,-475747022761468583) 7 = (-1761419597258643,1873185674853392) := by decide
  exact (calibration_exp_grid_eq 118 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_119 :
    calibrationDirichletRat 119 = calibrationExpTable 119 := by
  change calibrationDirichletRat 119 = intPairRat (-1512312236626862,2046048381651871) (10^18)
  have hk : Nat.log 2 119 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 119 = (38279983323531552505096021115491023242271972694616013408059866283222895908273472000,61717976967747721965255917689538742126831983760532460038577267520579106848280523475) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 119) 24) =
      (826956341400300435,-476471302267107229) := by
    apply calibration_initial_grid_certificate 119 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (826956341400300435,-476471302267107229) 7 = (-1512312236626862,2046048381651871) := by decide
  exact (calibration_exp_grid_eq 119 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_120 :
    calibrationDirichletRat 120 = calibrationExpTable 120 := by
  change calibrationDirichletRat 120 = intPairRat (-1249647396882707,2185809423547800) (10^18)
  have hk : Nat.log 2 120 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 120 = (45936803648501435134549321965396560235128107302153081374536001639976015370915938304,73076950118238223922949711065460946238962839856664482108160424340025723598353203200) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 120) 24) =
      (826452350278559202,-477188998911992082) := by
    apply calibration_initial_grid_certificate 120 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (826452350278559202,-477188998911992082) 7 = (-1249647396882707,2185809423547800) := by decide
  exact (calibration_exp_grid_eq 120 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_121 :
    calibrationDirichletRat 121 = calibrationExpTable 121 := by
  change calibrationDirichletRat 121 = intPairRat (-977644813773711,2292034870741045) (10^18)
  have hk : Nat.log 2 121 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 121 = (55058936461997497437004656040970688922291787274223836512375988682250692442978188800,86447309423269875731960080187010137274352157684329250287744333036243915557861328125) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 121) 24) =
      (825951933900994099,-477900225755514987) := by
    apply calibration_initial_grid_certificate 121 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (825951933900994099,-477900225755514987) 7 = (-977644813773711,2292034870741045) := by decide
  exact (calibration_exp_grid_eq 121 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_122 :
    calibrationDirichletRat 122 = calibrationExpTable 122 := by
  change calibrationDirichletRat 122 = intPairRat (-700398556377332,2364782917684842) (10^18)
  have hk : Nat.log 2 122 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 122 = (65914622422619132469930536540036167481274587944704464426012188526647011452620111872,102171359258224576616551163126477766641355270209360032204293304703966381597314252800) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 122) 24) =
      (825455038912401106,-478605093007848385) := by
    apply calibration_initial_grid_certificate 122 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (825455038912401106,-478605093007848385) 7 = (-700398556377332,2364782917684842) := by decide
  exact (calibration_exp_grid_eq 122 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_123 :
    calibrationDirichletRat 123 = calibrationExpTable 123 := by
  change calibrationDirichletRat 123 = intPairRat (-421828560517149,2404565788249578) (10^18)
  have hk : Nat.log 2 123 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 123 = (78819051953941462237041039998860294993403685717692099227960264124990717185511156224,120647326632487767804758099635908614496703063258826533844887183275924152803249001775) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 123) 24) =
      (824961613171299527,-479303708124307834) := by
    apply calibration_initial_grid_certificate 123 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (824961613171299527,-479303708124307834) 7 = (-421828560517149,2404565788249578) := by decide
  exact (calibration_exp_grid_eq 123 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_124 :
    calibrationDirichletRat 124 = calibrationExpTable 124 := by
  change calibrationDirichletRat 124 = intPairRat (-145639086644449,2412308483666912) (10^18)
  have hk : Nat.log 2 124 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 124 = (94142217009103301862122134878319853046400860166771627019898111106329893639553024000,142338120718847534495808662690040382135147436041350161089594039434668369130396057600) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 124) 24) =
      (824471605712925061,-479996175895853339) := by
    apply calibration_initial_grid_certificate 124 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (824471605712925061,-479996175895853339) 7 = (-145639086644449,2412308483666912) := by decide
  exact (calibration_exp_grid_eq 124 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_125 :
    calibrationDirichletRat 125 = calibrationExpTable 125 := by
  change calibrationDirichletRat 125 = intPairRat (124715999818797,2389305326196018) (10^18)
  have hk : Nat.log 2 125 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 125 = (112318016420872935763988948686826523379889831441187620786532700285721119349243241984,167781406123805437010187212335269849211831600570800769559793042626917404304086312825) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 125) 24) =
      (823984966713634105,-480682598535917114) := by
    apply calibration_initial_grid_certificate 125 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (823984966713634105,-480682598535917114) 7 = (124715999818797,2389305326196018) := by decide
  exact (calibration_exp_grid_eq 125 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_126 :
    calibrationDirichletRat 126 = calibrationExpTable 126 := by
  change calibrationDirichletRat 126 = intPairRat (386061322439167,2337175172387552) (10^18)
  have hk : Nat.log 2 126 = 6 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by norm_num) (by norm_num)
  have hp : logTablePair 126 = (133854805709514639561779233745498892448075415593483005309904475163560353811188940800,197601178283377457254772546224138461150870773552355750000000000000000000000000000000) := by rfl
  have h : gridEncode (rcTaylor (calibrationRatArgument 126) 24) =
      (823501647456654840,-481363075763734918) := by
    apply calibration_initial_grid_certificate 126 (by decide) (by decide)
    all_goals
      simp only [calibrationArgumentNumerator, calibrationArgumentDenominator,
        logTableFullNumerator, logTableFullDenominator, hk, hp]
      decide
  have hg : gridSquares (823501647456654840,-481363075763734918) 7 = (386061322439167,2337175172387552) := by decide
  exact (calibration_exp_grid_eq 126 _ h).trans
    (congrArg (fun g => intPairRat g (10^18)) hg)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_127 :
    calibrationDirichletRat 127 = calibrationExpTable 127 := by
  change calibrationDirichletRat 127 = intPairRat (635521737725229,2257816086952463) (10^18)
  exact calibration_exp_grid_pilot_127

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem exp_table_row_128 :
    calibrationDirichletRat 128 = calibrationExpTable 128 := by
  change calibrationDirichletRat 128 = intPairRat (870538068826510,2153360183554587) (10^18)
  exact calibration_exp_grid_pilot_128

theorem exp_table_block_01 (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 8) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_001
  · exact exp_table_row_002
  · exact exp_table_row_003
  · exact exp_table_row_004
  · exact exp_table_row_005
  · exact exp_table_row_006
  · exact exp_table_row_007
  · exact exp_table_row_008

theorem exp_table_block_02 (n : ℕ) (hl : 9 ≤ n) (hu : n ≤ 16) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_009
  · exact exp_table_row_010
  · exact exp_table_row_011
  · exact exp_table_row_012
  · exact exp_table_row_013
  · exact exp_table_row_014
  · exact exp_table_row_015
  · exact exp_table_row_016

theorem exp_table_block_03 (n : ℕ) (hl : 17 ≤ n) (hu : n ≤ 24) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_017
  · exact exp_table_row_018
  · exact exp_table_row_019
  · exact exp_table_row_020
  · exact exp_table_row_021
  · exact exp_table_row_022
  · exact exp_table_row_023
  · exact exp_table_row_024

theorem exp_table_block_04 (n : ℕ) (hl : 25 ≤ n) (hu : n ≤ 32) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_025
  · exact exp_table_row_026
  · exact exp_table_row_027
  · exact exp_table_row_028
  · exact exp_table_row_029
  · exact exp_table_row_030
  · exact exp_table_row_031
  · exact exp_table_row_032

theorem exp_table_block_05 (n : ℕ) (hl : 33 ≤ n) (hu : n ≤ 40) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_033
  · exact exp_table_row_034
  · exact exp_table_row_035
  · exact exp_table_row_036
  · exact exp_table_row_037
  · exact exp_table_row_038
  · exact exp_table_row_039
  · exact exp_table_row_040

theorem exp_table_block_06 (n : ℕ) (hl : 41 ≤ n) (hu : n ≤ 48) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_041
  · exact exp_table_row_042
  · exact exp_table_row_043
  · exact exp_table_row_044
  · exact exp_table_row_045
  · exact exp_table_row_046
  · exact exp_table_row_047
  · exact exp_table_row_048

theorem exp_table_block_07 (n : ℕ) (hl : 49 ≤ n) (hu : n ≤ 56) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_049
  · exact exp_table_row_050
  · exact exp_table_row_051
  · exact exp_table_row_052
  · exact exp_table_row_053
  · exact exp_table_row_054
  · exact exp_table_row_055
  · exact exp_table_row_056

theorem exp_table_block_08 (n : ℕ) (hl : 57 ≤ n) (hu : n ≤ 64) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_057
  · exact exp_table_row_058
  · exact exp_table_row_059
  · exact exp_table_row_060
  · exact exp_table_row_061
  · exact exp_table_row_062
  · exact exp_table_row_063
  · exact exp_table_row_064

theorem exp_table_block_09 (n : ℕ) (hl : 65 ≤ n) (hu : n ≤ 72) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_065
  · exact exp_table_row_066
  · exact exp_table_row_067
  · exact exp_table_row_068
  · exact exp_table_row_069
  · exact exp_table_row_070
  · exact exp_table_row_071
  · exact exp_table_row_072

theorem exp_table_block_10 (n : ℕ) (hl : 73 ≤ n) (hu : n ≤ 80) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_073
  · exact exp_table_row_074
  · exact exp_table_row_075
  · exact exp_table_row_076
  · exact exp_table_row_077
  · exact exp_table_row_078
  · exact exp_table_row_079
  · exact exp_table_row_080

theorem exp_table_block_11 (n : ℕ) (hl : 81 ≤ n) (hu : n ≤ 88) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_081
  · exact exp_table_row_082
  · exact exp_table_row_083
  · exact exp_table_row_084
  · exact exp_table_row_085
  · exact exp_table_row_086
  · exact exp_table_row_087
  · exact exp_table_row_088

theorem exp_table_block_12 (n : ℕ) (hl : 89 ≤ n) (hu : n ≤ 96) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_089
  · exact exp_table_row_090
  · exact exp_table_row_091
  · exact exp_table_row_092
  · exact exp_table_row_093
  · exact exp_table_row_094
  · exact exp_table_row_095
  · exact exp_table_row_096

theorem exp_table_block_13 (n : ℕ) (hl : 97 ≤ n) (hu : n ≤ 104) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_097
  · exact exp_table_row_098
  · exact exp_table_row_099
  · exact exp_table_row_100
  · exact exp_table_row_101
  · exact exp_table_row_102
  · exact exp_table_row_103
  · exact exp_table_row_104

theorem exp_table_block_14 (n : ℕ) (hl : 105 ≤ n) (hu : n ≤ 112) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_105
  · exact exp_table_row_106
  · exact exp_table_row_107
  · exact exp_table_row_108
  · exact exp_table_row_109
  · exact exp_table_row_110
  · exact exp_table_row_111
  · exact exp_table_row_112

theorem exp_table_block_15 (n : ℕ) (hl : 113 ≤ n) (hu : n ≤ 120) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_113
  · exact exp_table_row_114
  · exact exp_table_row_115
  · exact exp_table_row_116
  · exact exp_table_row_117
  · exact exp_table_row_118
  · exact exp_table_row_119
  · exact exp_table_row_120

theorem exp_table_block_16 (n : ℕ) (hl : 121 ≤ n) (hu : n ≤ 128) :
    calibrationDirichletRat n = calibrationExpTable n := by
  interval_cases n
  · exact exp_table_row_121
  · exact exp_table_row_122
  · exact exp_table_row_123
  · exact exp_table_row_124
  · exact exp_table_row_125
  · exact exp_table_row_126
  · exact exp_table_row_127
  · exact exp_table_row_128

/-- Every actual calibration row agrees exactly with the prior rational algorithm. -/
theorem calibration_exp_table_eq (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    calibrationDirichletRat n = calibrationExpTable n := by
  by_cases h1 : n ≤ 8
  · exact exp_table_block_01 n (by omega) h1
  by_cases h2 : n ≤ 16
  · exact exp_table_block_02 n (by omega) h2
  by_cases h3 : n ≤ 24
  · exact exp_table_block_03 n (by omega) h3
  by_cases h4 : n ≤ 32
  · exact exp_table_block_04 n (by omega) h4
  by_cases h5 : n ≤ 40
  · exact exp_table_block_05 n (by omega) h5
  by_cases h6 : n ≤ 48
  · exact exp_table_block_06 n (by omega) h6
  by_cases h7 : n ≤ 56
  · exact exp_table_block_07 n (by omega) h7
  by_cases h8 : n ≤ 64
  · exact exp_table_block_08 n (by omega) h8
  by_cases h9 : n ≤ 72
  · exact exp_table_block_09 n (by omega) h9
  by_cases h10 : n ≤ 80
  · exact exp_table_block_10 n (by omega) h10
  by_cases h11 : n ≤ 88
  · exact exp_table_block_11 n (by omega) h11
  by_cases h12 : n ≤ 96
  · exact exp_table_block_12 n (by omega) h12
  by_cases h13 : n ≤ 104
  · exact exp_table_block_13 n (by omega) h13
  by_cases h14 : n ≤ 112
  · exact exp_table_block_14 n (by omega) h14
  by_cases h15 : n ≤ 120
  · exact exp_table_block_15 n (by omega) h15
  exact exp_table_block_16 n (by omega) hu

/-- The entire table inherits the already-proved sharp analytic error. -/
theorem calibration_exp_table_enclosure (n : ℕ) (hl : 1 ≤ n) (hu : n ≤ 128) :
    ‖emDirichletTerm n (calibrationCenter 14) -
      rcEmbed (calibrationExpTable n)‖ ≤ 2 / 10^13 := by
  rw [← calibration_exp_table_eq n hl hu]
  exact calibration_dirichlet_computable_sharp n hl hu

#print axioms exp_table_block_01
#print axioms exp_table_block_02
#print axioms exp_table_block_03
#print axioms exp_table_block_04
#print axioms exp_table_block_05
#print axioms exp_table_block_06
#print axioms exp_table_block_07
#print axioms exp_table_block_08
#print axioms exp_table_block_09
#print axioms exp_table_block_10
#print axioms exp_table_block_11
#print axioms exp_table_block_12
#print axioms exp_table_block_13
#print axioms exp_table_block_14
#print axioms exp_table_block_15
#print axioms exp_table_block_16
#print axioms calibration_exp_table_eq
#print axioms calibration_exp_table_enclosure

end IRHR
