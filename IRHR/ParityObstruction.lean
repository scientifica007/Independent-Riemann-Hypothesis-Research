import IRHR.HyperbolicAnalytic
import Mathlib.Data.Nat.ChineseRemainder
import Mathlib.Data.Nat.GCD.BigOperators

set_option warningAsError true

open scoped BigOperators

namespace IRHR

noncomputable def paritySum (M n : ℕ) : ℝ :=
  ∑ d ∈ Finset.Icc 1 M, (ArithmeticFunction.moebius d : ℝ) * parityRow d n

noncomputable def centeredParitySum (M n : ℕ) : ℝ :=
  paritySum M n - (1 / 2 : ℝ) * ∑ d ∈ Finset.Icc 1 M, (ArithmeticFunction.moebius d : ℝ)

def largeParityPrimes (M : ℕ) : Finset ℕ :=
  (Finset.Icc 1 M).filter (fun p => p.Prime ∧ M < 2 * p)

theorem parity_row_zero_of_dvd {d x : ℕ} (hd : 0 < d) (h : d ∣ x) :
    parityRow d (2 * x) = 0 := by
  obtain ⟨k, hk⟩ := h
  have hq : 2 * x / d = 2 * k := by
    rw [hk, show 2 * (d * k) = d * (2 * k) by ring, Nat.mul_div_cancel_left _ hd]
  have hm : (2 * k) % 2 = 0 := by omega
  simp only [parityRow, hq, hm, Nat.cast_zero]

theorem parity_row_one_of_dvd_succ {p x : ℕ} (hp : 2 ≤ p) (h : p ∣ x + 1) :
    parityRow p (2 * x) = 1 := by
  obtain ⟨k, hk⟩ := h
  have hk0 : k ≠ 0 := by
    intro he
    simp [he] at hk
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk0
  change x + 1 = p * (j + 1) at hk
  have he : 2 * x = (p - 2) + p * (2 * j + 1) := by
    nlinarith only [hk, Nat.sub_add_cancel hp]
  have hp0 : 0 < p := by omega
  have hq : 2 * x / p = 2 * j + 1 := by
    rw [he, Nat.add_mul_div_left _ _ hp0, Nat.div_eq_of_lt (by omega : p - 2 < p)]
    omega
  have hm : (2 * j + 1) % 2 = 1 := by omega
  simp only [parityRow, hq, hm, Nat.cast_one]

theorem large_parity_prime_coprime {M p d : ℕ} (hp : p.Prime)
    (hbig : M < 2 * p) (hd : 1 ≤ d) (hdM : d ≤ M) (hne : d ≠ p) :
    Nat.Coprime d p := by
  apply Nat.Coprime.symm
  apply hp.coprime_iff_not_dvd.mpr
  intro h
  obtain ⟨k, hk⟩ := h
  have hk0 : 0 < k := by
    by_contra hzero
    have hz : k = 0 := by omega
    simp [hz] at hk
    omega
  have hk1 : k = 1 := by
    by_contra hn
    have hh := Nat.mul_le_mul_left p (by omega : 2 ≤ k)
    rw [mul_comm p 2] at hh
    omega
  rw [hk1, mul_one] at hk
  exact hne hk

theorem parity_prime_spread (M R : ℕ) :
    ∃ x y : ℕ, R ≤ x ∧ R ≤ y ∧
      paritySum M (2 * x) = 0 ∧
      paritySum M (2 * y) = -((largeParityPrimes M).card : ℝ) := by
  classical
  let S := largeParityPrimes M
  let U := (Finset.Icc 1 M).filter (fun d => ¬ (d.Prime ∧ M < 2 * d))
  let K : ℕ := ∏ d ∈ U, d
  let P : ℕ := ∏ p ∈ S, p
  have hS (p : ℕ) (hp : p ∈ S) : p ∈ Finset.Icc 1 M ∧ p.Prime ∧ M < 2 * p :=
    Finset.mem_filter.mp hp
  have hU (d : ℕ) (hd : d ∈ U) : d ∈ Finset.Icc 1 M ∧ ¬ (d.Prime ∧ M < 2 * d) :=
    Finset.mem_filter.mp hd
  have hK : 0 < K := by
    apply Finset.prod_pos
    intro d hd
    have hh := (Finset.mem_Icc.mp (hU d hd).1).1
    omega
  have hP : 0 < P := by
    apply Finset.prod_pos
    intro p hp
    exact (hS p hp).2.1.pos
  have hcop : K.Coprime P := by
    apply Nat.coprime_prod_right_iff.mpr
    intro p hp
    apply Nat.coprime_prod_left_iff.mpr
    intro d hd
    obtain ⟨_, hprime, hbig⟩ := hS p hp
    obtain ⟨hdI, hn⟩ := hU d hd
    obtain ⟨hd1, hdM⟩ := Finset.mem_Icc.mp hdI
    have hne : d ≠ p := by
      intro he
      subst d
      exact hn ⟨hprime, hbig⟩
    exact large_parity_prime_coprime hprime hbig hd1 hdM hne
  have hKd (d : ℕ) (hd : d ∈ U) : d ∣ K := by
    refine ⟨∏ i ∈ U.erase d, i, ?_⟩
    exact (Finset.mul_prod_erase U (fun i : ℕ => i) hd).symm
  have hPd (p : ℕ) (hp : p ∈ S) : p ∣ P := by
    refine ⟨∏ i ∈ S.erase p, i, ?_⟩
    exact (Finset.mul_prod_erase S (fun i : ℕ => i) hp).symm
  let a := Nat.chineseRemainder hcop 0 (P - 1)
  have ha0 : K ∣ (a : ℕ) := Nat.modEq_zero_iff_dvd.mp a.prop.1
  have ha1 : P ∣ (a : ℕ) + 1 := by
    have he := a.prop.2.add_right 1
    rw [Nat.sub_add_cancel (by omega : 1 ≤ P)] at he
    exact Nat.modEq_zero_iff_dvd.mp (he.trans (Nat.modEq_zero_iff_dvd.mpr (dvd_refl P)))
  let x : ℕ := K * P * (R + 1)
  let y : ℕ := (a : ℕ) + x
  have hKx : K ∣ x := ⟨P * (R + 1), by dsimp [x]; ring⟩
  have hPx : P ∣ x := ⟨K * (R + 1), by dsimp [x]; ring⟩
  have hKy : K ∣ y := dvd_add ha0 hKx
  have hPy : P ∣ y + 1 := by
    simpa only [y, add_assoc, add_left_comm, add_comm] using dvd_add ha1 hPx
  have hx : R ≤ x := by
    have hh : 0 < K * P := Nat.mul_pos hK hP
    have hm := Nat.mul_le_mul_right (R + 1) (by omega : 1 ≤ K * P)
    simp only [one_mul] at hm
    dsimp [x]
    omega
  have hy : R ≤ y := by dsimp [y]; omega
  refine ⟨x, y, hx, hy, ?_, ?_⟩
  · unfold paritySum
    apply Finset.sum_eq_zero
    intro d hd
    have hd0 : 0 < d := by have hh := (Finset.mem_Icc.mp hd).1; omega
    have hdx : d ∣ x := by
      by_cases he : d.Prime ∧ M < 2 * d
      · exact (hPd d (Finset.mem_filter.mpr ⟨hd, he⟩)).trans hPx
      · exact (hKd d (Finset.mem_filter.mpr ⟨hd, he⟩)).trans hKx
    rw [parity_row_zero_of_dvd hd0 hdx, mul_zero]
  · have hs : (∑ d ∈ S, (ArithmeticFunction.moebius d : ℝ) * parityRow d (2 * y)) =
        -(S.card : ℝ) := by
      calc
        _ = ∑ d ∈ S, (-1 : ℝ) := by
          apply Finset.sum_congr rfl
          intro d hd
          have hp := (hS d hd).2.1
          rw [parity_row_one_of_dvd_succ hp.two_le ((hPd d hd).trans hPy),
            ArithmeticFunction.moebius_apply_prime hp]
          norm_num
        _ = _ := by simp
    have hu : (∑ d ∈ U, (ArithmeticFunction.moebius d : ℝ) * parityRow d (2 * y)) = 0 := by
      apply Finset.sum_eq_zero
      intro d hd
      have hd0 : 0 < d := by have hh := (Finset.mem_Icc.mp (hU d hd).1).1; omega
      rw [parity_row_zero_of_dvd hd0 ((hKd d hd).trans hKy), mul_zero]
    have hsplit := Finset.sum_filter_add_sum_filter_not (Finset.Icc 1 M)
      (fun d => d.Prime ∧ M < 2 * d)
      (fun d => (ArithmeticFunction.moebius d : ℝ) * parityRow d (2 * y))
    change (∑ d ∈ S, (ArithmeticFunction.moebius d : ℝ) * parityRow d (2 * y)) +
      (∑ d ∈ U, (ArithmeticFunction.moebius d : ℝ) * parityRow d (2 * y)) =
        paritySum M (2 * y) at hsplit
    rw [hs, hu, add_zero] at hsplit
    exact hsplit.symm

theorem centered_parity_uniform_obstruction (M R : ℕ) (B : ℝ)
    (h : ∀ x : ℕ, R ≤ x → |centeredParitySum M (2 * x)| ≤ B) :
    ((largeParityPrimes M).card : ℝ) ≤ 2 * B := by
  obtain ⟨x, y, hx, hy, hzero, hneg⟩ := parity_prime_spread M R
  have h1 := abs_le.mp (h x hx)
  have h2 := abs_le.mp (h y hy)
  unfold centeredParitySum at h1 h2
  rw [hzero] at h1
  rw [hneg] at h2
  linarith only [h1.2, h2.1]

#print axioms parity_row_zero_of_dvd
#print axioms parity_row_one_of_dvd_succ
#print axioms large_parity_prime_coprime
#print axioms parity_prime_spread
#print axioms centered_parity_uniform_obstruction

end IRHR
