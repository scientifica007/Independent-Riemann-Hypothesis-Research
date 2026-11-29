import IRHR.HeightObstruction

set_option warningAsError true

namespace IRHR

theorem height_normalized_upper {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (hσ : s.re < 1)
    (ht : (N : ℝ) ≤ |s.im|) :
    meanEndpointUpper N s / (N : ℝ) ^ (-s.re) ≤
      (N : ℝ) * (1 / (1 - s.re)) + 3 / 2 +
        (|s.im| / (N : ℝ) + 1) / 12 := by
  let n : ℝ := N
  let p : ℝ := n ^ (-s.re)
  have hn : 0 < n := by
    change (0 : ℝ) < (N : ℝ)
    exact_mod_cast hN
  have hn1 : 1 ≤ n := by
    change (1 : ℝ) ≤ (N : ℝ)
    exact_mod_cast (by omega : 1 ≤ N)
  have hp : 0 < p := Real.rpow_pos_of_pos hn _
  have hd : 0 < 1 - s.re := by linarith
  have hnorm : |s.im| ≤ ‖s - 1‖ := by
    simpa [Complex.sub_im] using Complex.abs_im_le_norm (s - 1)
  have hnormpos : 0 < ‖s - 1‖ := hn.trans_le (ht.trans hnorm)
  have hsupper : ‖s‖ ≤ |s.im| + 1 := by
    have h := Complex.norm_le_abs_re_add_abs_im s
    rw [abs_of_pos hs] at h
    linarith
  have hpow0 : n ^ (1 - s.re) = n * p := by
    dsimp [p]
    rw [show 1 - s.re = -s.re + 1 by ring, Real.rpow_add_one hn.ne']
    ring
  have hpow1 : n ^ (-s.re - 1) = p / n := by
    apply (eq_div_iff hn.ne').2
    rw [← Real.rpow_add_one hn.ne']
    dsimp [p]
    congr 1
    ring
  have he : meanEndpointUpper N s / p =
      n * (1 / (1 - s.re)) + n / ‖s - 1‖ + 1 / 2 +
        (‖s‖ / n) / 12 := by
    change (n ^ (1 - s.re) / (1 - s.re) +
      n ^ (1 - s.re) / ‖s - 1‖ + (1 / 2 : ℝ) * p +
      (1 / 12 : ℝ) * (‖s‖ * n ^ (-s.re - 1))) / p = _
    rw [hpow0, hpow1]
    field_simp [hp.ne', hn.ne', hd.ne', hnormpos.ne']
    ring
  have hfrac : n / ‖s - 1‖ ≤ 1 :=
    (div_le_iff₀ hnormpos).2 (by simpa only [one_mul] using ht.trans hnorm)
  have hder : ‖s‖ / n ≤ |s.im| / n + 1 := by
    apply (div_le_iff₀ hn).2
    have hcancel : (|s.im| / n) * n = |s.im| := by
      field_simp [hn.ne']
    rw [add_mul, hcancel, one_mul]
    linarith
  change meanEndpointUpper N s / p ≤ _
  rw [he]
  linarith only [hfrac, hder]

theorem height_normalized_third_lower {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (hσ : s.re < 1) :
    (N : ℝ) * (|s.im| / (N : ℝ)) ^ 3 / 144 ≤
      meanEndpointBudget N s / (N : ℝ) ^ (-s.re) := by
  let n : ℝ := N
  let p : ℝ := n ^ (-s.re)
  let t : ℝ := |s.im|
  have hn : 0 < n := by
    change (0 : ℝ) < (N : ℝ)
    exact_mod_cast hN
  have hp : 0 < p := Real.rpow_pos_of_pos hn _
  have ht : 0 ≤ t := abs_nonneg _
  have h0 : t ≤ ‖s‖ := Complex.abs_im_le_norm s
  have h1 : t ≤ ‖s + 1‖ := by
    simpa [t, Complex.add_im] using Complex.abs_im_le_norm (s + 1)
  have h2 : t ≤ ‖s + 2‖ := by
    simpa [t, Complex.add_im] using Complex.abs_im_le_norm (s + 2)
  have hm : t * t ≤ ‖s‖ * ‖s + 1‖ :=
    mul_le_mul h0 h1 ht (norm_nonneg s)
  have hprod : t ^ 3 ≤ ‖s‖ * ‖s + 1‖ * ‖s + 2‖ := by
    rw [show t ^ 3 = t * t * t by ring]
    exact mul_le_mul hm h2 ht (mul_nonneg (norm_nonneg s) (norm_nonneg (s + 1)))
  have hstep (x : ℝ) : n ^ (x - 1) = n ^ x / n := by
    apply (eq_div_iff hn.ne').2
    rw [← Real.rpow_add_one hn.ne']
    congr 1
    ring
  have hpow : n ^ (-s.re - 2) = p / n ^ 2 := by
    rw [show -s.re - 2 = (-s.re - 1) - 1 by ring, hstep, hstep]
    change p / n / n = p / n ^ 2
    apply (eq_div_iff (pow_ne_zero 2 hn.ne')).2
    rw [pow_two, ← mul_assoc, div_mul_cancel₀ _ hn.ne', div_mul_cancel₀ _ hn.ne']
  have hd : 0 < s.re + 2 := by linarith
  have he : meanEndpointBudget N s / p =
      (‖s‖ * ‖s + 1‖ * ‖s + 2‖) / (48 * (s.re + 2) * n ^ 2) := by
    change (‖s‖ * ‖s + 1‖ * ‖s + 2‖ / (48 * (s.re + 2)) *
      n ^ (-s.re - 2)) / p = _
    rw [hpow]
    field_simp [hp.ne', hn.ne', hd.ne']
    ring
  have hden : 48 * (s.re + 2) * n ^ 2 ≤ 144 * n ^ 2 := by
    have h := mul_le_mul_of_nonneg_right (show 48 * (s.re + 2) ≤ (144 : ℝ) by linarith)
      (sq_nonneg n)
    exact h
  change n * (t / n) ^ 3 / 144 ≤ meanEndpointBudget N s / p
  rw [he]
  calc
    _ = t ^ 3 / (144 * n ^ 2) := by field_simp [hn.ne']; ring
    _ ≤ (‖s‖ * ‖s + 1‖ * ‖s + 2‖) / (144 * n ^ 2) :=
      div_le_div_of_nonneg_right hprod (by positivity)
    _ ≤ _ := div_le_div_of_nonneg_left (by positivity) (by positivity) hden

theorem height_normalized_fourth_lower {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (hσ : s.re < 1) :
    (N : ℝ) * (|s.im| / (N : ℝ)) ^ 4 / 1536 ≤
      fourthEndpointBudget N s / (N : ℝ) ^ (-s.re) := by
  let n : ℝ := N
  let p : ℝ := n ^ (-s.re)
  let t : ℝ := |s.im|
  have hn : 0 < n := by
    change (0 : ℝ) < (N : ℝ)
    exact_mod_cast hN
  have hp : 0 < p := Real.rpow_pos_of_pos hn _
  have ht : 0 ≤ t := abs_nonneg _
  have h0 : t ≤ ‖s‖ := Complex.abs_im_le_norm s
  have h1 : t ≤ ‖s + 1‖ := by
    simpa [t, Complex.add_im] using Complex.abs_im_le_norm (s + 1)
  have h2 : t ≤ ‖s + 2‖ := by
    simpa [t, Complex.add_im] using Complex.abs_im_le_norm (s + 2)
  have h3 : t ≤ ‖s + 3‖ := by
    simpa [t, Complex.add_im] using Complex.abs_im_le_norm (s + 3)
  have hm : t * t ≤ ‖s‖ * ‖s + 1‖ :=
    mul_le_mul h0 h1 ht (norm_nonneg s)
  have hm' : t * t * t ≤ ‖s‖ * ‖s + 1‖ * ‖s + 2‖ :=
    mul_le_mul hm h2 ht (mul_nonneg (norm_nonneg s) (norm_nonneg (s + 1)))
  have hprod : t ^ 4 ≤ ‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ := by
    rw [show t ^ 4 = t * t * t * t by ring]
    exact mul_le_mul hm' h3 ht (by positivity)
  have hstep (x : ℝ) : n ^ (x - 1) = n ^ x / n := by
    apply (eq_div_iff hn.ne').2
    rw [← Real.rpow_add_one hn.ne']
    congr 1
    ring
  have hpow : n ^ (-s.re - 3) = p / n ^ 3 := by
    rw [show -s.re - 3 = ((-s.re - 1) - 1) - 1 by ring, hstep, hstep, hstep]
    change p / n / n / n = p / n ^ 3
    apply (eq_div_iff (pow_ne_zero 3 hn.ne')).2
    rw [pow_succ, pow_two, ← mul_assoc, ← mul_assoc, div_mul_cancel₀ _ hn.ne',
      div_mul_cancel₀ _ hn.ne', div_mul_cancel₀ _ hn.ne']
  have hd : 0 < s.re + 3 := by linarith
  have he : fourthEndpointBudget N s / p =
      (‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖) / (384 * (s.re + 3) * n ^ 3) := by
    change (‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖ / (384 * (s.re + 3)) *
      n ^ (-s.re - 3)) / p = _
    rw [hpow]
    field_simp [hp.ne', hn.ne', hd.ne']
    ring
  have hden : 384 * (s.re + 3) * n ^ 3 ≤ 1536 * n ^ 3 :=
    mul_le_mul_of_nonneg_right (by linarith) (by positivity)
  change n * (t / n) ^ 4 / 1536 ≤ fourthEndpointBudget N s / p
  rw [he]
  calc
    _ = t ^ 4 / (1536 * n ^ 3) := by field_simp [hn.ne']; ring
    _ ≤ (‖s‖ * ‖s + 1‖ * ‖s + 2‖ * ‖s + 3‖) / (1536 * n ^ 3) :=
      div_le_div_of_nonneg_right hprod (by positivity)
    _ ≤ _ := div_le_div_of_nonneg_left (by positivity) (by positivity) hden

theorem hybrid_height_obstruction {N : ℕ} (hN : 0 < N) {s : ℂ}
    (hs : 0 < s.re) (hσ : s.re < 1)
    (hheight : 16 * (N : ℝ) / (1 - s.re) ≤ |s.im|) :
    ‖meanEndpoint N s‖ ≤ min (meanEndpointBudget N s) (fourthEndpointBudget N s) := by
  let n : ℝ := N
  let q : ℝ := |s.im| / n
  let d : ℝ := 1 / (1 - s.re)
  let p : ℝ := n ^ (-s.re)
  have hn : 0 < n := by
    change (0 : ℝ) < (N : ℝ)
    exact_mod_cast hN
  have hn1 : 1 ≤ n := by
    change (1 : ℝ) ≤ (N : ℝ)
    exact_mod_cast (by omega : 1 ≤ N)
  have hp : 0 < p := Real.rpow_pos_of_pos hn _
  have hd : 0 < 1 - s.re := by linarith
  have hd1 : 1 ≤ d := by
    dsimp [d]
    exact (le_div_iff₀ hd).2 (by linarith)
  have hq16d : 16 * d ≤ q := by
    dsimp [q]
    apply (le_div_iff₀ hn).2
    calc
      16 * d * n = 16 * (N : ℝ) / (1 - s.re) := by dsimp [d, n]; ring
      _ ≤ _ := hheight
  have hq : 16 ≤ q := by linarith
  have hdq : d ≤ q / 16 := by linarith
  have ht : (N : ℝ) ≤ |s.im| := by
    have hqt : (1 : ℝ) ≤ |s.im| / n := by change 1 ≤ q; linarith
    have h := (le_div_iff₀ hn).1 hqt
    simpa only [one_mul] using h
  have ha := height_normalized_upper hN hs hσ ht
  have hr := height_normalized_third_lower hN hs hσ
  have hw := height_normalized_fourth_lower hN hs hσ
  have h := scaled_height_obstruction hn1 hq hdq ha hr hw
  apply hybrid_endpoint_fails_of_upper hN hs hσ
  · exact (div_le_div_iff_of_pos_right hp).1 (h.trans (min_le_left _ _))
  · exact (div_le_div_iff_of_pos_right hp).1 (h.trans (min_le_right _ _))

theorem hybrid_strip_cutoff_obstruction {N : ℕ} (hN : 0 < N) {s : ℂ} {δ : ℝ}
    (hs : 0 < s.re) (hδ : 0 < δ) (hσ : s.re ≤ 1 - δ)
    (hcut : 16 * (N : ℝ) ≤ δ * |s.im|) :
    ‖meanEndpoint N s‖ ≤ min (meanEndpointBudget N s) (fourthEndpointBudget N s) := by
  apply hybrid_height_obstruction hN hs (by linarith)
  apply (div_le_iff₀ (show 0 < 1 - s.re by linarith)).2
  have h := mul_le_mul_of_nonneg_right (show δ ≤ 1 - s.re by linarith)
    (abs_nonneg s.im)
  linarith only [hcut, h]

#print axioms height_normalized_upper
#print axioms height_normalized_third_lower
#print axioms height_normalized_fourth_lower
#print axioms hybrid_height_obstruction
#print axioms hybrid_strip_cutoff_obstruction

end IRHR
