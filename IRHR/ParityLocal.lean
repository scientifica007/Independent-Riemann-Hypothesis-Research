import IRHR.ParityObstruction
import Mathlib.Data.Complex.BigOperators

set_option warningAsError true

open scoped BigOperators

namespace IRHR

noncomputable def floorRows (X M : ℕ) : ℝ :=
  ∑ d ∈ Finset.Icc 1 M, (ArithmeticFunction.moebius d : ℝ) * (X / d : ℕ)

noncomputable def mertensReal (X : ℕ) : ℝ :=
  ∑ d ∈ Finset.Icc 1 X, (ArithmeticFunction.moebius d : ℝ)

noncomputable def moebiusSegment (X M : ℕ) : ℝ :=
  ∑ d ∈ (Finset.Icc 1 X).filter (fun d => ¬ d ≤ M), (ArithmeticFunction.moebius d : ℝ)

theorem floor_rows_full {X : ℕ} (hX : 0 < X) : floorRows X X = 1 := by
  apply Complex.ofReal_injective
  have h := hyperbolic_full_rows hX 0
  unfold floorRows
  rw [Complex.ofReal_sum]
  simp only [Complex.ofReal_mul, Complex.ofReal_intCast, Complex.ofReal_natCast,
    Complex.ofReal_one]
  simpa [hyperbolicRows, dirichletWeight, finiteZeta, Nat.card_Icc] using h

theorem floor_rows_truncated {X M : ℕ} (hX : 0 < X) (hMX : M ≤ X) :
    floorRows X M = 1 -
      ∑ d ∈ (Finset.Icc 1 X).filter (fun d => ¬ d ≤ M),
        (ArithmeticFunction.moebius d : ℝ) * (X / d : ℕ) := by
  classical
  have hf : (Finset.Icc 1 X).filter (fun d => d ≤ M) = Finset.Icc 1 M := by
    ext d
    simp only [Finset.mem_filter, Finset.mem_Icc]
    omega
  have h := floor_rows_full hX
  unfold floorRows at h ⊢
  rw [← Finset.sum_filter_add_sum_filter_not (Finset.Icc 1 X)
    (fun d => d ≤ M), hf] at h
  linarith

theorem moebius_segment_difference {X M : ℕ} (hMX : M ≤ X) :
    moebiusSegment X M = mertensReal X - mertensReal M := by
  classical
  have hf : (Finset.Icc 1 X).filter (fun d => d ≤ M) = Finset.Icc 1 M := by
    ext d
    simp only [Finset.mem_filter, Finset.mem_Icc]
    omega
  have h := Finset.sum_filter_add_sum_filter_not (Finset.Icc 1 X)
    (fun d => d ≤ M) (fun d => (ArithmeticFunction.moebius d : ℝ))
  rw [hf] at h
  unfold moebiusSegment mertensReal
  linarith

theorem floor_rows_first_window {X M : ℕ} (hX : 0 < X)
    (hMX : M ≤ X) (hX2 : X ≤ 2 * M) :
    floorRows X M = 1 - moebiusSegment X M := by
  rw [floor_rows_truncated hX hMX]
  unfold moebiusSegment
  congr 1
  apply Finset.sum_congr rfl
  intro d hd
  obtain ⟨hdI, hn⟩ := Finset.mem_filter.mp hd
  obtain ⟨hd1, hdX⟩ := Finset.mem_Icc.mp hdI
  have hdp : 0 < d := by omega
  have hl : 1 ≤ X / d := (Nat.le_div_iff_mul_le hdp).2 (by omega)
  have hu : X / d < 2 := (Nat.div_lt_iff_lt_mul hdp).2 (by omega)
  have he : X / d = 1 := by omega
  simp [he]

theorem floor_rows_double_window {x M : ℕ} (hx : 0 < x)
    (hMx : M ≤ x) (h3 : 2 * x ≤ 3 * M) :
    floorRows (2 * x) M = 1 - moebiusSegment (2 * x) M - moebiusSegment x M := by
  classical
  rw [floor_rows_truncated (by omega : 0 < 2 * x) (by omega : M ≤ 2 * x)]
  let T := (Finset.Icc 1 (2 * x)).filter (fun d => ¬ d ≤ M)
  have hf : T.filter (fun d => d ≤ x) =
      (Finset.Icc 1 x).filter (fun d => ¬ d ≤ M) := by
    ext d
    simp only [T, Finset.mem_filter, Finset.mem_Icc]
    omega
  have hrow : (∑ d ∈ T, (ArithmeticFunction.moebius d : ℝ) * ((2 * x) / d : ℕ)) =
      ∑ d ∈ T, ((ArithmeticFunction.moebius d : ℝ) +
        if d ≤ x then (ArithmeticFunction.moebius d : ℝ) else 0) := by
    apply Finset.sum_congr rfl
    intro d hd
    obtain ⟨hdI, hn⟩ := Finset.mem_filter.mp hd
    obtain ⟨hd1, hdX⟩ := Finset.mem_Icc.mp hdI
    have hdp : 0 < d := by omega
    have hl : 1 ≤ 2 * x / d := (Nat.le_div_iff_mul_le hdp).2 (by omega)
    have hu : 2 * x / d < 3 := (Nat.div_lt_iff_lt_mul hdp).2 (by omega)
    by_cases he : d ≤ x
    · have h2 : 2 ≤ 2 * x / d := (Nat.le_div_iff_mul_le hdp).2 (by omega)
      have hq : 2 * x / d = 2 := by omega
      simp only [if_pos he, hq, Nat.cast_ofNat]
      ring
    · have h2 : 2 * x / d < 2 := (Nat.div_lt_iff_lt_mul hdp).2 (by omega)
      have hq : 2 * x / d = 1 := by omega
      simp [hq, he]
  rw [Finset.sum_add_distrib, ← Finset.sum_filter, hf] at hrow
  change 1 - (∑ d ∈ T, (ArithmeticFunction.moebius d : ℝ) * ((2 * x) / d : ℕ)) =
    1 - moebiusSegment (2 * x) M - moebiusSegment x M
  rw [hrow]
  unfold moebiusSegment
  change 1 - ((∑ d ∈ T, (ArithmeticFunction.moebius d : ℝ)) +
    ∑ d ∈ (Finset.Icc 1 x).filter (fun d => ¬ d ≤ M), (ArithmeticFunction.moebius d : ℝ)) = _
  ring

theorem parity_row_floor_difference (d n : ℕ) :
    parityRow d n = (n / d : ℕ) - (2 : ℝ) * (n / 2 / d : ℕ) := by
  have he : n / d / 2 = n / 2 / d := by
    rw [Nat.div_div_eq_div_mul, Nat.div_div_eq_div_mul, Nat.mul_comm d 2]
  have hh := Nat.mod_add_div (n / d) 2
  rw [he] at hh
  have hR : ((((n / d) % 2 : ℕ) : ℝ)) + 2 * (n / 2 / d : ℕ) = (n / d : ℕ) := by
    exact_mod_cast hh
  unfold parityRow
  linarith

theorem parity_floor_rows_identity (M n : ℕ) :
    paritySum M n = floorRows n M - 2 * floorRows (n / 2) M := by
  unfold paritySum floorRows
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro d _
  rw [parity_row_floor_difference]
  ring

theorem local_parity_mertens_identity {M x : ℕ} (hx : 0 < x)
    (hMx : M ≤ x) (h3 : 2 * x ≤ 3 * M) :
    paritySum M (2 * x) = -1 - mertensReal (2 * x) + mertensReal x := by
  rw [parity_floor_rows_identity, Nat.mul_div_cancel_left x (by decide : 0 < (2 : ℕ)),
    floor_rows_double_window hx hMx h3,
    floor_rows_first_window hx hMx (by omega : x ≤ 2 * M),
    moebius_segment_difference (by omega : M ≤ 2 * x), moebius_segment_difference hMx]
  ring

#print axioms floor_rows_full
#print axioms floor_rows_truncated
#print axioms moebius_segment_difference
#print axioms floor_rows_first_window
#print axioms floor_rows_double_window
#print axioms parity_row_floor_difference
#print axioms parity_floor_rows_identity
#print axioms local_parity_mertens_identity

end IRHR
