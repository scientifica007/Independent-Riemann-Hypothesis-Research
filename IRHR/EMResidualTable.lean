import IRHR.EMInverseTable

set_option warningAsError true

namespace IRHR

/-- Total zero-extended lookup through concatenation. -/
theorem grid_row_at_append (xs ys : List GridComplex) (j : ℕ) :
    gridRowAt (xs ++ ys) j =
      if j < xs.length then gridRowAt xs j else gridRowAt ys (j-xs.length) := by
  induction xs generalizing j with
  | nil => simp [gridRowAt]
  | cons x xs ih =>
    cases j with
    | zero => simp [gridRowAt]
    | succ j => simp [gridRowAt, ih]

theorem grid_row_at_drop (xs : List GridComplex) (n j : ℕ) :
    gridRowAt (xs.drop n) j = gridRowAt xs (n+j) := by
  induction n generalizing xs with
  | zero => simp
  | succ n ih =>
    cases xs with
    | nil => simp [gridRowAt]
    | cons x xs =>
      change gridRowAt (xs.drop n) j = gridRowAt (x::xs) (n+1+j)
      rw [show n+1+j = n+j+1 by omega]
      exact ih xs

def emFlatData : List GridComplex :=
  emGridPrefix ++ poleGridData.drop 36

theorem em_flat_data_at (j : ℕ) :
    gridRowAt emFlatData j = emGridTable j := by
  have hlen : emGridPrefix.length = 36 := by decide
  rw [emFlatData, grid_row_at_append, hlen, emGridTable]
  by_cases h : j < 36
  · simp only [if_pos h]
  · simp only [if_neg h, grid_row_at_drop, poleGridTable]
    rw [show 36+(j-36) = j by omega]

/-- A forward list dot product against a reverse prefix. -/
def gridDot : List GridComplex → List GridComplex → GridComplex
  | x::xs, y::ys => gridAdd (gridMul x y) (gridDot xs ys)
  | _, _ => (0,0)

def gridReversePrefix (b : ℕ → GridComplex) : ℕ → List GridComplex
  | 0 => []
  | k+1 => b k :: gridReversePrefix b k

theorem grid_convolution_zero_left (b : ℕ → GridComplex) (j m : ℕ) :
    gridConvolution (fun _ => (0,0)) b j m = (0,0) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [gridConvolution, ih]
    simp [gridAdd, gridMul]

/-- Shift the first index, separating the constant term. -/
theorem grid_convolution_shift (a b : ℕ → GridComplex) (j m : ℕ)
    (hm : m ≤ j) :
    gridConvolution a b j (m+1) =
      gridAdd (gridMul (a 0) (b j))
        (gridConvolution (fun i => a (i+1)) b (j-1) m) := by
  induction m with
  | zero => simp [gridConvolution, gridAdd]
  | succ m ih =>
    have hidx : j-(m+1) = j-1-m := by omega
    rw [gridConvolution, ih (by omega), gridConvolution, hidx]
    apply Prod.ext <;> simp only [gridAdd] <;> ring

theorem grid_dot_reverse_eq (xs : List GridComplex)
    (b : ℕ → GridComplex) (j : ℕ) :
    gridDot xs (gridReversePrefix b (j+1)) =
      gridConvolution (gridRowAt xs) b j (j+1) := by
  induction j generalizing xs with
  | zero =>
    cases xs <;> simp [gridDot, gridReversePrefix, gridConvolution, gridRowAt, gridAdd, gridMul]
  | succ j ih =>
    cases xs with
    | nil =>
      change (0,0) = gridConvolution (fun _ => (0,0)) b (j+1) (j+1+1)
      exact (grid_convolution_zero_left b _ _).symm
    | cons x xs =>
      change gridAdd (gridMul x (b (j+1)))
        (gridDot xs (gridReversePrefix b (j+1))) = _
      rw [ih xs]
      exact (grid_convolution_shift (gridRowAt (x::xs)) b (j+1) (j+1)
        (by omega)).symm

def emResidualFast (j : ℕ) : GridComplex :=
  gridSub (gridUnit j) (gridDot emFlatData (gridReversePrefix emInverseTable (j+1)))

theorem em_residual_fast_eq (j : ℕ) :
    emResidualFast j = gridResidual emGridTable emInverseTable j := by
  unfold emResidualFast gridResidual
  rw [grid_dot_reverse_eq, show gridRowAt emFlatData = emGridTable from funext em_flat_data_at]

/-- Carry the reverse prefix between successive residual degrees. -/
def emResidualRun (j : ℕ) (rev : List GridComplex) : ℕ → List GridComplex
  | 0 => []
  | k+1 =>
    let next := emInverseTable j :: rev
    gridSub (gridUnit j) (gridDot emFlatData next) :: emResidualRun (j+1) next k

theorem em_residual_run_at (j k i : ℕ) (hi : i < k) :
    gridRowAt (emResidualRun j (gridReversePrefix emInverseTable j) k) i =
      emResidualFast (j+i) := by
  induction i generalizing j k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => rfl
  | succ i ih =>
    cases k with
    | zero => omega
    | succ k =>
      change gridRowAt
        (emResidualRun (j+1) (gridReversePrefix emInverseTable (j+1)) k) i = _
      rw [show j+(i+1) = j+1+i by omega]
      exact ih (j+1) k (by omega)

/-- Explicit residual data. All entries must be checked by the kernel. -/
def emResidualData : List GridComplex :=
  [
    (159260687540187228,247043505210154304), (169910480677260533,203924911109486728), (45753803673960489,421673717234730515), (396065135208280816,48147007487904230),
    (447510880541482933,53787366414838272), (133413860625013886,109141332769374648), (313135881414571621,156507268068240218), (356645463421241686,423804078563258331),
    (335809882526123650,329958117483854450), (255964575983440541,230846502984084403), (178863796803957235,124573446819562916), (342388300713267307,99356870962881305),
    (91972341572218227,301177018158623220), (338458431606676719,349675834032344690), (191385097778667307,91822234797332124), (368105696746680944,336987382285314306),
    (27274433643818099,415030564444656654), (295362774890533055,174672563264705462), (319994261475647879,27703601040220168), (243458421633763574,199573917754515524),
    (152901317639617710,172558693994229164), (172901925473701994,42360213905908359), (445982754309501955,427625655432343656), (260824369910336964,22339460636923145),
    (10487418663318590,141074774729181020), (68920247105628817,378567179448651693), (430498112681774188,382332286656668661), (98463931808566876,133173638125802445),
    (41043229455922139,307090703371255150), (130992677412353273,9913443960639124), (451265001927775374,107486292025241779), (163734785214230651,73740239060024618),
    (422655604259969903,85859032122458762), (370513396281705498,78733982500741573), (371382967545499414,140145662108831409), (200148635186391110,249314444163515094),
    (114193275339209995,357310839898835273), (266386518682518099,5188977326404491), (204164431450480095,149722122627204241), (390339217129516341,323914247738173889),
    (221600067581992091,178854866103573967), (420688031691170132,214292962226793317), (181403790967413038,367065818833702053), (454121712295698305,308908396921273171),
    (9714890412183292,255869203363868942), (62421134106418824,68607740193660153), (431581299805892014,294495842046306474), (446405438807570789,413930790060264895),
    (213561729673543573,380985214461118672), (93771930059571588,378650717836560609), (10361470755194549,278056056597723306), (157760451569932488,89564834759148429),
    (170821547732781910,203315483885157570), (411437468469701151,13629726666961899), (289388008364554874,290135544702883005), (322830389564353121,118761655909870466),
    (53502638701003237,310601727592111504), (31981871883560082,117067696300125946), (45878447432427387,94084194422811242), (329647634637924849,142417462472467640),
    (64773575329945586,251617413635916250), (348688350421311855,59368454805359393), (166642019225369005,297133452260160671), (162521453411224138,184059757876270281),
    (265572764934734163,371328416433726814), (356785606816974178,41273389053013238), (202926757225944317,213043145760597106), (273489533837359759,335280139945659656),
    (286168389492441552,62078095528568970), (105153015073519362,326649031422745953), (325100949721844103,170589573109663558), (421082676659395488,379512981330422828),
    (232152189149179362,158795457628830931), (325796306214040778,312569023686473606), (456368523570881425,377580114396114119), (290361542585197166,371370090709139712),
    (425316559407248498,275501859687902465), (440393771229312839,354522273473907426), (395495002917771580,187471657337368651), (139189129556947833,395535164921888917),
    (72060750564718383,244793261180221383), (101582694193280046,190448866397665527), (411400074429705796,326957938136456605), (408578991614966947,364625040101779725),
    (146811221267670252,92370603497421243), (61188049786509169,33821894678369978), (178031125828953297,373074589786630014), (92439727941743560,220514334423552248),
    (221095279335080179,-2008804917911761), (155433468228814739,119555518680045428), (258072845985467185,219530442983604617), (174997021477774978,354587123039237408),
    (99527997425083415,312889478723927207), (8734034784540327,64592624754890395), (388080113988126998,153445242645124714), (55145271808045702,185017927962171580),
    (423851407259920024,227030648433524214), (235417507808211005,382312944115900429), (245909826137476374,65484690083316784), (308784724700032103,153242822466714426),
    (46720748054392383,254052814325870890), (200047484357381704,273936278222779016), (449420893443032422,247618438465761679), (412010350654423596,4157431186872731),
    (35532850868836728,13373992966217074), (223796687483061980,45732399300715082), (183544172773292524,336897370725674226), (45380019658581480,409504582796742846),
    (216078320194043862,137123690399938915), (295112710322836058,133464395136444976), (417767958860362760,336965199836808028), (62164402997192184,127723146600171950),
    (300576223577438408,89875260315711728), (162563556810096399,243671831893654046), (234743304259713286,37158857265023051), (59043423578154858,387869392517675386),
    (72083439358876193,267962544990105314), (391475750279717009,377446871387702502), (50326083128077512,31540348895845996), (174429261572229502,164262787895118911),
    (204275042791743558,271551662143986762), (9334693519686737,234703355345718681), (398829313754251697,224520649816118129), (15927950380337162,377131586555338519),
    (318971565860117409,208816169165281792), (336655578986752683,173284399993215496), (285923173336000182,132311280467460391), (159086579566150864,120417939840513723),
    (187678548620992278,189766226031785893), (80244756723427277,279921459061274826), (254600714675739612,72741493015909928), (104870111767528782,116519207059955164),
    (17318512114723137,162584795893380522), (303817487452107696,-2924468681154353), (237597074854253712,289025848755015099), (253057122180634802,405932825191672093),
    (426474485118313771,304311800174230240), (197996261853413146,47830273139941155), (264588419693205010,345906858915813314), (294991090068618644,171881921643232882),
    (448660939000802615,46103848890652833), (65878238497640287,2605844882127472), (381201129141469230,9370076870511066), (137344560903835216,288167726872718161),
    (238062316918049290,351209554603607440), (25511726342043437,380725599903155664), (432577431581374940,177864703517792187), (46285416759643868,431487179351069059),
    (238092098404564861,130622406749866942), (329963453418872112,196839278033308231), (111602154704402516,249475939493281754), (246339037933575004,290015207164346552),
    (377837951776702777,188090171326038416), (92975819145665785,34648347052583385), (188947731404315432,277796783839970174), (115757501031254322,422729100391234172),
    (266555747790236671,437516056750319079), (1031109970054610,38508294288008785), (65096759134608335,388060817511776500), (79339297741314935,244031479413258901),
    (339515589100505631,50020546007980374), (424842684306960823,206076446601870385), (243314459630525220,33105305535849952), (366262695946124966,381693637201490180),
    (162076557495087815,244646131064940072), (32836180254472655,143513653480805339), (394708336127776311,199198966997528156), (336562814313552292,253983347944136476),
    (315189834415461557,107443492259813821), (374978559898163711,240461920857093621), (112507886701800828,122499099886494014), (437290085035970860,423213184135360948),
    (250457451053680560,387924733083444275), (141886921634893610,142737886065770584), (17592023600264052,221329683331182783), (314000453277568064,332523228712078476),
    (53723824554887288,40891403851944353), (286502729424608256,143124185702708154), (304821641541919077,370485598648915257), (340212522991579274,213917466294868414),
    (116660560910563290,78949581646613375), (56222588921727852,288732246715467981), (30572356368014733,434497122089208909), (34728407930553809,372945718219788521),
    (303553390172476114,392257750334571701), (331472804000361996,344307600390272841), (160713365305418359,321782293614606188), (382929783902740388,431832176540873752),
    (338467961753655285,45865574222429516), (359872119957339053,145438846760522531), (248964918010903466,306422428833663610), (88545000687907775,400957392096887087),
    (233807776997316526,344441036546940565), (338654118804658241,417031277806415615), (444032865562652134,305071639942422739), (283642209316932248,409555338434349024),
    (72229606786186498,430745327376498787), (55378341247379623,52452039116388332), (319402259638376323,354928368762190419), (174667844465250558,196752216040898410),
    (13402025973717176,382564089807393237), (373441133454329650,370941813371756391), (39404568720208318,284672297704538535), (75940396617480369,58740664950386402),
    (417299270090543561,24998832520827233), (373475410099103407,338349885124784693), (152089140673463256,287710455951362830), (168797977433424615,283588140106180056),
    (455406262630038512,283643461918127146), (317081614608295174,150164213974959347), (185899294710170977,89551654848150357), (357870398508803828,428112599387756006),
    (236469021896853901,244302776769186668), (101154146007106530,55473289279170151), (48725482632930751,241248088603192850), (84954982754005871,206031108354317087),
    (271107088484702515,246896557805789183), (23757269553296216,96503810780183241), (11848250797121016,55793048607916227), (36216406112632524,243777157434635897),
    (59058147700112514,172240449223996096)
  ]

def emResidualTable (j : ℕ) : GridComplex :=
  gridRowAt emResidualData j

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_000 :
    emResidualRun 0 (gridReversePrefix emInverseTable 0) 8 =
      [(159260687540187228,247043505210154304), (169910480677260533,203924911109486728), (45753803673960489,421673717234730515), (396065135208280816,48147007487904230), (447510880541482933,53787366414838272), (133413860625013886,109141332769374648), (313135881414571621,156507268068240218), (356645463421241686,423804078563258331)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_000 (j : ℕ) (hu : j ≤ 7) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 0 8 (j-0) (by omega)
  have hj : 0+(j-0) = j := by omega
  rw [hj, em_residual_run_000, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_000 (j : ℕ) (hu : j ≤ 7) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_008 :
    emResidualRun 8 (gridReversePrefix emInverseTable 8) 8 =
      [(335809882526123650,329958117483854450), (255964575983440541,230846502984084403), (178863796803957235,124573446819562916), (342388300713267307,99356870962881305), (91972341572218227,301177018158623220), (338458431606676719,349675834032344690), (191385097778667307,91822234797332124), (368105696746680944,336987382285314306)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_008 (j : ℕ) (hl : 8 ≤ j) (hu : j ≤ 15) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 8 8 (j-8) (by omega)
  have hj : 8+(j-8) = j := by omega
  rw [hj, em_residual_run_008, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_008 (j : ℕ) (hl : 8 ≤ j) (hu : j ≤ 15) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_016 :
    emResidualRun 16 (gridReversePrefix emInverseTable 16) 8 =
      [(27274433643818099,415030564444656654), (295362774890533055,174672563264705462), (319994261475647879,27703601040220168), (243458421633763574,199573917754515524), (152901317639617710,172558693994229164), (172901925473701994,42360213905908359), (445982754309501955,427625655432343656), (260824369910336964,22339460636923145)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_016 (j : ℕ) (hl : 16 ≤ j) (hu : j ≤ 23) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 16 8 (j-16) (by omega)
  have hj : 16+(j-16) = j := by omega
  rw [hj, em_residual_run_016, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_016 (j : ℕ) (hl : 16 ≤ j) (hu : j ≤ 23) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_024 :
    emResidualRun 24 (gridReversePrefix emInverseTable 24) 8 =
      [(10487418663318590,141074774729181020), (68920247105628817,378567179448651693), (430498112681774188,382332286656668661), (98463931808566876,133173638125802445), (41043229455922139,307090703371255150), (130992677412353273,9913443960639124), (451265001927775374,107486292025241779), (163734785214230651,73740239060024618)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_024 (j : ℕ) (hl : 24 ≤ j) (hu : j ≤ 31) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 24 8 (j-24) (by omega)
  have hj : 24+(j-24) = j := by omega
  rw [hj, em_residual_run_024, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_024 (j : ℕ) (hl : 24 ≤ j) (hu : j ≤ 31) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_032 :
    emResidualRun 32 (gridReversePrefix emInverseTable 32) 8 =
      [(422655604259969903,85859032122458762), (370513396281705498,78733982500741573), (371382967545499414,140145662108831409), (200148635186391110,249314444163515094), (114193275339209995,357310839898835273), (266386518682518099,5188977326404491), (204164431450480095,149722122627204241), (390339217129516341,323914247738173889)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_032 (j : ℕ) (hl : 32 ≤ j) (hu : j ≤ 39) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 32 8 (j-32) (by omega)
  have hj : 32+(j-32) = j := by omega
  rw [hj, em_residual_run_032, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_032 (j : ℕ) (hl : 32 ≤ j) (hu : j ≤ 39) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_040 :
    emResidualRun 40 (gridReversePrefix emInverseTable 40) 8 =
      [(221600067581992091,178854866103573967), (420688031691170132,214292962226793317), (181403790967413038,367065818833702053), (454121712295698305,308908396921273171), (9714890412183292,255869203363868942), (62421134106418824,68607740193660153), (431581299805892014,294495842046306474), (446405438807570789,413930790060264895)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_040 (j : ℕ) (hl : 40 ≤ j) (hu : j ≤ 47) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 40 8 (j-40) (by omega)
  have hj : 40+(j-40) = j := by omega
  rw [hj, em_residual_run_040, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_040 (j : ℕ) (hl : 40 ≤ j) (hu : j ≤ 47) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_048 :
    emResidualRun 48 (gridReversePrefix emInverseTable 48) 8 =
      [(213561729673543573,380985214461118672), (93771930059571588,378650717836560609), (10361470755194549,278056056597723306), (157760451569932488,89564834759148429), (170821547732781910,203315483885157570), (411437468469701151,13629726666961899), (289388008364554874,290135544702883005), (322830389564353121,118761655909870466)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_048 (j : ℕ) (hl : 48 ≤ j) (hu : j ≤ 55) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 48 8 (j-48) (by omega)
  have hj : 48+(j-48) = j := by omega
  rw [hj, em_residual_run_048, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_048 (j : ℕ) (hl : 48 ≤ j) (hu : j ≤ 55) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_056 :
    emResidualRun 56 (gridReversePrefix emInverseTable 56) 8 =
      [(53502638701003237,310601727592111504), (31981871883560082,117067696300125946), (45878447432427387,94084194422811242), (329647634637924849,142417462472467640), (64773575329945586,251617413635916250), (348688350421311855,59368454805359393), (166642019225369005,297133452260160671), (162521453411224138,184059757876270281)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_056 (j : ℕ) (hl : 56 ≤ j) (hu : j ≤ 63) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 56 8 (j-56) (by omega)
  have hj : 56+(j-56) = j := by omega
  rw [hj, em_residual_run_056, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_056 (j : ℕ) (hl : 56 ≤ j) (hu : j ≤ 63) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_064 :
    emResidualRun 64 (gridReversePrefix emInverseTable 64) 8 =
      [(265572764934734163,371328416433726814), (356785606816974178,41273389053013238), (202926757225944317,213043145760597106), (273489533837359759,335280139945659656), (286168389492441552,62078095528568970), (105153015073519362,326649031422745953), (325100949721844103,170589573109663558), (421082676659395488,379512981330422828)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_064 (j : ℕ) (hl : 64 ≤ j) (hu : j ≤ 71) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 64 8 (j-64) (by omega)
  have hj : 64+(j-64) = j := by omega
  rw [hj, em_residual_run_064, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_064 (j : ℕ) (hl : 64 ≤ j) (hu : j ≤ 71) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_072 :
    emResidualRun 72 (gridReversePrefix emInverseTable 72) 8 =
      [(232152189149179362,158795457628830931), (325796306214040778,312569023686473606), (456368523570881425,377580114396114119), (290361542585197166,371370090709139712), (425316559407248498,275501859687902465), (440393771229312839,354522273473907426), (395495002917771580,187471657337368651), (139189129556947833,395535164921888917)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_072 (j : ℕ) (hl : 72 ≤ j) (hu : j ≤ 79) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 72 8 (j-72) (by omega)
  have hj : 72+(j-72) = j := by omega
  rw [hj, em_residual_run_072, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_072 (j : ℕ) (hl : 72 ≤ j) (hu : j ≤ 79) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_080 :
    emResidualRun 80 (gridReversePrefix emInverseTable 80) 8 =
      [(72060750564718383,244793261180221383), (101582694193280046,190448866397665527), (411400074429705796,326957938136456605), (408578991614966947,364625040101779725), (146811221267670252,92370603497421243), (61188049786509169,33821894678369978), (178031125828953297,373074589786630014), (92439727941743560,220514334423552248)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_080 (j : ℕ) (hl : 80 ≤ j) (hu : j ≤ 87) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 80 8 (j-80) (by omega)
  have hj : 80+(j-80) = j := by omega
  rw [hj, em_residual_run_080, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_080 (j : ℕ) (hl : 80 ≤ j) (hu : j ≤ 87) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_088 :
    emResidualRun 88 (gridReversePrefix emInverseTable 88) 8 =
      [(221095279335080179,-2008804917911761), (155433468228814739,119555518680045428), (258072845985467185,219530442983604617), (174997021477774978,354587123039237408), (99527997425083415,312889478723927207), (8734034784540327,64592624754890395), (388080113988126998,153445242645124714), (55145271808045702,185017927962171580)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_088 (j : ℕ) (hl : 88 ≤ j) (hu : j ≤ 95) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 88 8 (j-88) (by omega)
  have hj : 88+(j-88) = j := by omega
  rw [hj, em_residual_run_088, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_088 (j : ℕ) (hl : 88 ≤ j) (hu : j ≤ 95) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_096 :
    emResidualRun 96 (gridReversePrefix emInverseTable 96) 8 =
      [(423851407259920024,227030648433524214), (235417507808211005,382312944115900429), (245909826137476374,65484690083316784), (308784724700032103,153242822466714426), (46720748054392383,254052814325870890), (200047484357381704,273936278222779016), (449420893443032422,247618438465761679), (412010350654423596,4157431186872731)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_096 (j : ℕ) (hl : 96 ≤ j) (hu : j ≤ 103) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 96 8 (j-96) (by omega)
  have hj : 96+(j-96) = j := by omega
  rw [hj, em_residual_run_096, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_096 (j : ℕ) (hl : 96 ≤ j) (hu : j ≤ 103) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_104 :
    emResidualRun 104 (gridReversePrefix emInverseTable 104) 8 =
      [(35532850868836728,13373992966217074), (223796687483061980,45732399300715082), (183544172773292524,336897370725674226), (45380019658581480,409504582796742846), (216078320194043862,137123690399938915), (295112710322836058,133464395136444976), (417767958860362760,336965199836808028), (62164402997192184,127723146600171950)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_104 (j : ℕ) (hl : 104 ≤ j) (hu : j ≤ 111) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 104 8 (j-104) (by omega)
  have hj : 104+(j-104) = j := by omega
  rw [hj, em_residual_run_104, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_104 (j : ℕ) (hl : 104 ≤ j) (hu : j ≤ 111) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_112 :
    emResidualRun 112 (gridReversePrefix emInverseTable 112) 8 =
      [(300576223577438408,89875260315711728), (162563556810096399,243671831893654046), (234743304259713286,37158857265023051), (59043423578154858,387869392517675386), (72083439358876193,267962544990105314), (391475750279717009,377446871387702502), (50326083128077512,31540348895845996), (174429261572229502,164262787895118911)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_112 (j : ℕ) (hl : 112 ≤ j) (hu : j ≤ 119) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 112 8 (j-112) (by omega)
  have hj : 112+(j-112) = j := by omega
  rw [hj, em_residual_run_112, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_112 (j : ℕ) (hl : 112 ≤ j) (hu : j ≤ 119) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_120 :
    emResidualRun 120 (gridReversePrefix emInverseTable 120) 8 =
      [(204275042791743558,271551662143986762), (9334693519686737,234703355345718681), (398829313754251697,224520649816118129), (15927950380337162,377131586555338519), (318971565860117409,208816169165281792), (336655578986752683,173284399993215496), (285923173336000182,132311280467460391), (159086579566150864,120417939840513723)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_120 (j : ℕ) (hl : 120 ≤ j) (hu : j ≤ 127) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 120 8 (j-120) (by omega)
  have hj : 120+(j-120) = j := by omega
  rw [hj, em_residual_run_120, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_120 (j : ℕ) (hl : 120 ≤ j) (hu : j ≤ 127) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_128 :
    emResidualRun 128 (gridReversePrefix emInverseTable 128) 8 =
      [(187678548620992278,189766226031785893), (80244756723427277,279921459061274826), (254600714675739612,72741493015909928), (104870111767528782,116519207059955164), (17318512114723137,162584795893380522), (303817487452107696,-2924468681154353), (237597074854253712,289025848755015099), (253057122180634802,405932825191672093)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_128 (j : ℕ) (hl : 128 ≤ j) (hu : j ≤ 135) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 128 8 (j-128) (by omega)
  have hj : 128+(j-128) = j := by omega
  rw [hj, em_residual_run_128, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_128 (j : ℕ) (hl : 128 ≤ j) (hu : j ≤ 135) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_136 :
    emResidualRun 136 (gridReversePrefix emInverseTable 136) 8 =
      [(426474485118313771,304311800174230240), (197996261853413146,47830273139941155), (264588419693205010,345906858915813314), (294991090068618644,171881921643232882), (448660939000802615,46103848890652833), (65878238497640287,2605844882127472), (381201129141469230,9370076870511066), (137344560903835216,288167726872718161)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_136 (j : ℕ) (hl : 136 ≤ j) (hu : j ≤ 143) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 136 8 (j-136) (by omega)
  have hj : 136+(j-136) = j := by omega
  rw [hj, em_residual_run_136, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_136 (j : ℕ) (hl : 136 ≤ j) (hu : j ≤ 143) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_144 :
    emResidualRun 144 (gridReversePrefix emInverseTable 144) 8 =
      [(238062316918049290,351209554603607440), (25511726342043437,380725599903155664), (432577431581374940,177864703517792187), (46285416759643868,431487179351069059), (238092098404564861,130622406749866942), (329963453418872112,196839278033308231), (111602154704402516,249475939493281754), (246339037933575004,290015207164346552)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_144 (j : ℕ) (hl : 144 ≤ j) (hu : j ≤ 151) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 144 8 (j-144) (by omega)
  have hj : 144+(j-144) = j := by omega
  rw [hj, em_residual_run_144, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_144 (j : ℕ) (hl : 144 ≤ j) (hu : j ≤ 151) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_152 :
    emResidualRun 152 (gridReversePrefix emInverseTable 152) 8 =
      [(377837951776702777,188090171326038416), (92975819145665785,34648347052583385), (188947731404315432,277796783839970174), (115757501031254322,422729100391234172), (266555747790236671,437516056750319079), (1031109970054610,38508294288008785), (65096759134608335,388060817511776500), (79339297741314935,244031479413258901)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_152 (j : ℕ) (hl : 152 ≤ j) (hu : j ≤ 159) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 152 8 (j-152) (by omega)
  have hj : 152+(j-152) = j := by omega
  rw [hj, em_residual_run_152, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_152 (j : ℕ) (hl : 152 ≤ j) (hu : j ≤ 159) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_160 :
    emResidualRun 160 (gridReversePrefix emInverseTable 160) 8 =
      [(339515589100505631,50020546007980374), (424842684306960823,206076446601870385), (243314459630525220,33105305535849952), (366262695946124966,381693637201490180), (162076557495087815,244646131064940072), (32836180254472655,143513653480805339), (394708336127776311,199198966997528156), (336562814313552292,253983347944136476)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_160 (j : ℕ) (hl : 160 ≤ j) (hu : j ≤ 167) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 160 8 (j-160) (by omega)
  have hj : 160+(j-160) = j := by omega
  rw [hj, em_residual_run_160, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_160 (j : ℕ) (hl : 160 ≤ j) (hu : j ≤ 167) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_168 :
    emResidualRun 168 (gridReversePrefix emInverseTable 168) 8 =
      [(315189834415461557,107443492259813821), (374978559898163711,240461920857093621), (112507886701800828,122499099886494014), (437290085035970860,423213184135360948), (250457451053680560,387924733083444275), (141886921634893610,142737886065770584), (17592023600264052,221329683331182783), (314000453277568064,332523228712078476)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_168 (j : ℕ) (hl : 168 ≤ j) (hu : j ≤ 175) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 168 8 (j-168) (by omega)
  have hj : 168+(j-168) = j := by omega
  rw [hj, em_residual_run_168, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_168 (j : ℕ) (hl : 168 ≤ j) (hu : j ≤ 175) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_176 :
    emResidualRun 176 (gridReversePrefix emInverseTable 176) 8 =
      [(53723824554887288,40891403851944353), (286502729424608256,143124185702708154), (304821641541919077,370485598648915257), (340212522991579274,213917466294868414), (116660560910563290,78949581646613375), (56222588921727852,288732246715467981), (30572356368014733,434497122089208909), (34728407930553809,372945718219788521)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_176 (j : ℕ) (hl : 176 ≤ j) (hu : j ≤ 183) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 176 8 (j-176) (by omega)
  have hj : 176+(j-176) = j := by omega
  rw [hj, em_residual_run_176, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_176 (j : ℕ) (hl : 176 ≤ j) (hu : j ≤ 183) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_184 :
    emResidualRun 184 (gridReversePrefix emInverseTable 184) 8 =
      [(303553390172476114,392257750334571701), (331472804000361996,344307600390272841), (160713365305418359,321782293614606188), (382929783902740388,431832176540873752), (338467961753655285,45865574222429516), (359872119957339053,145438846760522531), (248964918010903466,306422428833663610), (88545000687907775,400957392096887087)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_184 (j : ℕ) (hl : 184 ≤ j) (hu : j ≤ 191) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 184 8 (j-184) (by omega)
  have hj : 184+(j-184) = j := by omega
  rw [hj, em_residual_run_184, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_184 (j : ℕ) (hl : 184 ≤ j) (hu : j ≤ 191) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_192 :
    emResidualRun 192 (gridReversePrefix emInverseTable 192) 8 =
      [(233807776997316526,344441036546940565), (338654118804658241,417031277806415615), (444032865562652134,305071639942422739), (283642209316932248,409555338434349024), (72229606786186498,430745327376498787), (55378341247379623,52452039116388332), (319402259638376323,354928368762190419), (174667844465250558,196752216040898410)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_192 (j : ℕ) (hl : 192 ≤ j) (hu : j ≤ 199) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 192 8 (j-192) (by omega)
  have hj : 192+(j-192) = j := by omega
  rw [hj, em_residual_run_192, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_192 (j : ℕ) (hl : 192 ≤ j) (hu : j ≤ 199) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_200 :
    emResidualRun 200 (gridReversePrefix emInverseTable 200) 8 =
      [(13402025973717176,382564089807393237), (373441133454329650,370941813371756391), (39404568720208318,284672297704538535), (75940396617480369,58740664950386402), (417299270090543561,24998832520827233), (373475410099103407,338349885124784693), (152089140673463256,287710455951362830), (168797977433424615,283588140106180056)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_200 (j : ℕ) (hl : 200 ≤ j) (hu : j ≤ 207) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 200 8 (j-200) (by omega)
  have hj : 200+(j-200) = j := by omega
  rw [hj, em_residual_run_200, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_200 (j : ℕ) (hl : 200 ≤ j) (hu : j ≤ 207) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_208 :
    emResidualRun 208 (gridReversePrefix emInverseTable 208) 8 =
      [(455406262630038512,283643461918127146), (317081614608295174,150164213974959347), (185899294710170977,89551654848150357), (357870398508803828,428112599387756006), (236469021896853901,244302776769186668), (101154146007106530,55473289279170151), (48725482632930751,241248088603192850), (84954982754005871,206031108354317087)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_208 (j : ℕ) (hl : 208 ≤ j) (hu : j ≤ 215) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 208 8 (j-208) (by omega)
  have hj : 208+(j-208) = j := by omega
  rw [hj, em_residual_run_208, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_208 (j : ℕ) (hl : 208 ≤ j) (hu : j ≤ 215) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
private theorem em_residual_run_216 :
    emResidualRun 216 (gridReversePrefix emInverseTable 216) 5 =
      [(271107088484702515,246896557805789183), (23757269553296216,96503810780183241), (11848250797121016,55793048607916227), (36216406112632524,243777157434635897), (59058147700112514,172240449223996096)] := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_block_216 (j : ℕ) (hl : 216 ≤ j) (hu : j ≤ 220) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  have h := em_residual_run_at 216 5 (j-216) (by omega)
  have hj : 216+(j-216) = j := by omega
  rw [hj, em_residual_run_216, em_residual_fast_eq] at h
  rw [← h]
  interval_cases j <;> decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 5000000 in
theorem em_residual_bound_216 (j : ℕ) (hl : 216 ≤ j) (hu : j ≤ 220) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  interval_cases j <;> decide

theorem em_residual_table_eq (j : ℕ) (hj : j < 221) :
    gridResidual emGridTable emInverseTable j = emResidualTable j := by
  by_cases h7 : j ≤ 7
  · exact em_residual_block_000 j h7
  by_cases h15 : j ≤ 15
  · exact em_residual_block_008 j (by omega) h15
  by_cases h23 : j ≤ 23
  · exact em_residual_block_016 j (by omega) h23
  by_cases h31 : j ≤ 31
  · exact em_residual_block_024 j (by omega) h31
  by_cases h39 : j ≤ 39
  · exact em_residual_block_032 j (by omega) h39
  by_cases h47 : j ≤ 47
  · exact em_residual_block_040 j (by omega) h47
  by_cases h55 : j ≤ 55
  · exact em_residual_block_048 j (by omega) h55
  by_cases h63 : j ≤ 63
  · exact em_residual_block_056 j (by omega) h63
  by_cases h71 : j ≤ 71
  · exact em_residual_block_064 j (by omega) h71
  by_cases h79 : j ≤ 79
  · exact em_residual_block_072 j (by omega) h79
  by_cases h87 : j ≤ 87
  · exact em_residual_block_080 j (by omega) h87
  by_cases h95 : j ≤ 95
  · exact em_residual_block_088 j (by omega) h95
  by_cases h103 : j ≤ 103
  · exact em_residual_block_096 j (by omega) h103
  by_cases h111 : j ≤ 111
  · exact em_residual_block_104 j (by omega) h111
  by_cases h119 : j ≤ 119
  · exact em_residual_block_112 j (by omega) h119
  by_cases h127 : j ≤ 127
  · exact em_residual_block_120 j (by omega) h127
  by_cases h135 : j ≤ 135
  · exact em_residual_block_128 j (by omega) h135
  by_cases h143 : j ≤ 143
  · exact em_residual_block_136 j (by omega) h143
  by_cases h151 : j ≤ 151
  · exact em_residual_block_144 j (by omega) h151
  by_cases h159 : j ≤ 159
  · exact em_residual_block_152 j (by omega) h159
  by_cases h167 : j ≤ 167
  · exact em_residual_block_160 j (by omega) h167
  by_cases h175 : j ≤ 175
  · exact em_residual_block_168 j (by omega) h175
  by_cases h183 : j ≤ 183
  · exact em_residual_block_176 j (by omega) h183
  by_cases h191 : j ≤ 191
  · exact em_residual_block_184 j (by omega) h191
  by_cases h199 : j ≤ 199
  · exact em_residual_block_192 j (by omega) h199
  by_cases h207 : j ≤ 207
  · exact em_residual_block_200 j (by omega) h207
  by_cases h215 : j ≤ 215
  · exact em_residual_block_208 j (by omega) h215
  exact em_residual_block_216 j (by omega) (by omega)

theorem em_residual_table_bound (j : ℕ) (hj : j < 221) :
    gridL1 (emResidualTable j) ≤ (873608409741845611 : ℤ) := by
  by_cases h7 : j ≤ 7
  · exact em_residual_bound_000 j h7
  by_cases h15 : j ≤ 15
  · exact em_residual_bound_008 j (by omega) h15
  by_cases h23 : j ≤ 23
  · exact em_residual_bound_016 j (by omega) h23
  by_cases h31 : j ≤ 31
  · exact em_residual_bound_024 j (by omega) h31
  by_cases h39 : j ≤ 39
  · exact em_residual_bound_032 j (by omega) h39
  by_cases h47 : j ≤ 47
  · exact em_residual_bound_040 j (by omega) h47
  by_cases h55 : j ≤ 55
  · exact em_residual_bound_048 j (by omega) h55
  by_cases h63 : j ≤ 63
  · exact em_residual_bound_056 j (by omega) h63
  by_cases h71 : j ≤ 71
  · exact em_residual_bound_064 j (by omega) h71
  by_cases h79 : j ≤ 79
  · exact em_residual_bound_072 j (by omega) h79
  by_cases h87 : j ≤ 87
  · exact em_residual_bound_080 j (by omega) h87
  by_cases h95 : j ≤ 95
  · exact em_residual_bound_088 j (by omega) h95
  by_cases h103 : j ≤ 103
  · exact em_residual_bound_096 j (by omega) h103
  by_cases h111 : j ≤ 111
  · exact em_residual_bound_104 j (by omega) h111
  by_cases h119 : j ≤ 119
  · exact em_residual_bound_112 j (by omega) h119
  by_cases h127 : j ≤ 127
  · exact em_residual_bound_120 j (by omega) h127
  by_cases h135 : j ≤ 135
  · exact em_residual_bound_128 j (by omega) h135
  by_cases h143 : j ≤ 143
  · exact em_residual_bound_136 j (by omega) h143
  by_cases h151 : j ≤ 151
  · exact em_residual_bound_144 j (by omega) h151
  by_cases h159 : j ≤ 159
  · exact em_residual_bound_152 j (by omega) h159
  by_cases h167 : j ≤ 167
  · exact em_residual_bound_160 j (by omega) h167
  by_cases h175 : j ≤ 175
  · exact em_residual_bound_168 j (by omega) h175
  by_cases h183 : j ≤ 183
  · exact em_residual_bound_176 j (by omega) h183
  by_cases h191 : j ≤ 191
  · exact em_residual_bound_184 j (by omega) h191
  by_cases h199 : j ≤ 199
  · exact em_residual_bound_192 j (by omega) h199
  by_cases h207 : j ≤ 207
  · exact em_residual_bound_200 j (by omega) h207
  by_cases h215 : j ≤ 215
  · exact em_residual_bound_208 j (by omega) h215
  exact em_residual_bound_216 j (by omega) (by omega)

theorem em_residual_bound_all (j : ℕ) (hj : j < 221) :
    gridL1 (gridResidual emGridTable emInverseTable j) ≤ (10^28 : ℤ) := by
  rw [em_residual_table_eq j hj]
  exact (em_residual_table_bound j hj).trans (by norm_num)

theorem em_residual_max_attained :
    gridL1 (gridResidual emGridTable emInverseTable 22) =
      (873608409741845611 : ℤ) := by
  rw [em_residual_table_eq 22 (by decide)]
  decide

/-- The finite analytic certificate has no remaining numerical assumptions. -/
theorem calibration_height14_grid_verified (z : ℂ) (hz : ‖z‖ ≤ 35 / 37) :
    riemannZeta (calibrationPoint 14 z) ≠ 0 := by
  exact calibration_em_inverse_certificate em_residual_bound_all z hz

#print axioms grid_row_at_append
#print axioms grid_row_at_drop
#print axioms em_flat_data_at
#print axioms grid_convolution_zero_left
#print axioms grid_convolution_shift
#print axioms grid_dot_reverse_eq
#print axioms em_residual_fast_eq
#print axioms em_residual_run_at
#print axioms em_residual_block_000
#print axioms em_residual_bound_000
#print axioms em_residual_block_008
#print axioms em_residual_bound_008
#print axioms em_residual_block_016
#print axioms em_residual_bound_016
#print axioms em_residual_block_024
#print axioms em_residual_bound_024
#print axioms em_residual_block_032
#print axioms em_residual_bound_032
#print axioms em_residual_block_040
#print axioms em_residual_bound_040
#print axioms em_residual_block_048
#print axioms em_residual_bound_048
#print axioms em_residual_block_056
#print axioms em_residual_bound_056
#print axioms em_residual_block_064
#print axioms em_residual_bound_064
#print axioms em_residual_block_072
#print axioms em_residual_bound_072
#print axioms em_residual_block_080
#print axioms em_residual_bound_080
#print axioms em_residual_block_088
#print axioms em_residual_bound_088
#print axioms em_residual_block_096
#print axioms em_residual_bound_096
#print axioms em_residual_block_104
#print axioms em_residual_bound_104
#print axioms em_residual_block_112
#print axioms em_residual_bound_112
#print axioms em_residual_block_120
#print axioms em_residual_bound_120
#print axioms em_residual_block_128
#print axioms em_residual_bound_128
#print axioms em_residual_block_136
#print axioms em_residual_bound_136
#print axioms em_residual_block_144
#print axioms em_residual_bound_144
#print axioms em_residual_block_152
#print axioms em_residual_bound_152
#print axioms em_residual_block_160
#print axioms em_residual_bound_160
#print axioms em_residual_block_168
#print axioms em_residual_bound_168
#print axioms em_residual_block_176
#print axioms em_residual_bound_176
#print axioms em_residual_block_184
#print axioms em_residual_bound_184
#print axioms em_residual_block_192
#print axioms em_residual_bound_192
#print axioms em_residual_block_200
#print axioms em_residual_bound_200
#print axioms em_residual_block_208
#print axioms em_residual_bound_208
#print axioms em_residual_block_216
#print axioms em_residual_bound_216
#print axioms em_residual_table_eq
#print axioms em_residual_table_bound
#print axioms em_residual_bound_all
#print axioms em_residual_max_attained
#print axioms calibration_height14_grid_verified

end IRHR
