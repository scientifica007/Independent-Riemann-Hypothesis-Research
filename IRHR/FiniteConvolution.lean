import IRHR.NonvanishingCertificate
import Mathlib.NumberTheory.ArithmeticFunction

set_option warningAsError true

open scoped BigOperators

namespace IRHR

def rectangle (N M : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.Icc 1 N).product (Finset.Icc 1 M)

noncomputable def cutCoefficient (N M n : ℕ) : ℂ :=
  ∑ p ∈ (rectangle N M).filter (fun p => p.1 * p.2 = n),
    (ArithmeticFunction.moebius p.2 : ℂ)

theorem moebius_divisor_cancellation (n : ℕ) :
    (∑ d ∈ n.divisors, (ArithmeticFunction.moebius d : ℂ)) =
      if n = 1 then 1 else 0 := by
  have h : ((ArithmeticFunction.zeta : ArithmeticFunction ℂ) *
      (ArithmeticFunction.moebius : ArithmeticFunction ℂ)) = 1 :=
    ArithmeticFunction.coe_zeta_mul_coe_moebius
  have he := congrArg (fun f : ArithmeticFunction ℂ => f n) h
  change ((ArithmeticFunction.zeta : ArithmeticFunction ℂ) *
    (ArithmeticFunction.moebius : ArithmeticFunction ℂ)) n =
      (1 : ArithmeticFunction ℂ) n at he
  rw [ArithmeticFunction.coe_zeta_mul_apply, ArithmeticFunction.one_apply] at he
  exact he

theorem cut_coefficient_low {N M n : ℕ} (hn : n ≠ 0)
    (hN : n ≤ N) (hM : n ≤ M) :
    cutCoefficient N M n = if n = 1 then 1 else 0 := by
  have hf : (rectangle N M).filter (fun p => p.1 * p.2 = n) =
      n.divisorsAntidiagonal := by
    ext p
    constructor
    · intro hp
      exact Nat.mem_divisorsAntidiagonal.mpr ⟨(Finset.mem_filter.mp hp).2, hn⟩
    · intro hp
      have h₁ := Nat.fst_mem_divisors_of_mem_antidiagonal hp
      have h₂ := Nat.snd_mem_divisors_of_mem_antidiagonal hp
      refine Finset.mem_filter.mpr ⟨?_, (Nat.mem_divisorsAntidiagonal.mp hp).1⟩
      unfold rectangle
      exact Finset.mem_product.mpr
        ⟨Finset.mem_Icc.mpr ⟨Nat.pos_of_mem_divisors h₁, (Nat.divisor_le h₁).trans hN⟩,
         Finset.mem_Icc.mpr ⟨Nat.pos_of_mem_divisors h₂, (Nat.divisor_le h₂).trans hM⟩⟩
  unfold cutCoefficient
  rw [hf]
  calc
    (∑ p ∈ n.divisorsAntidiagonal, (ArithmeticFunction.moebius p.2 : ℂ)) =
        ∑ d ∈ n.divisors, (ArithmeticFunction.moebius d : ℂ) := by
          exact Nat.sum_divisorsAntidiagonal' (fun _ d => (ArithmeticFunction.moebius d : ℂ))
    _ = _ := moebius_divisor_cancellation n

theorem cut_coefficient_high {N M n : ℕ} (h : N * M < n) :
    cutCoefficient N M n = 0 := by
  apply Finset.sum_eq_zero
  intro p hp
  obtain ⟨hp, he⟩ := Finset.mem_filter.mp hp
  obtain ⟨ha, hb⟩ := Finset.mem_product.mp hp
  have hle := Nat.mul_le_mul (Finset.mem_Icc.mp ha).2 (Finset.mem_Icc.mp hb).2
  rw [he] at hle
  exact (not_le_of_gt h hle).elim

noncomputable def finiteZeta (N : ℕ) (w : ℕ → ℂ) : ℂ :=
  ∑ a ∈ Finset.Icc 1 N, w a

noncomputable def finiteMoebius (M : ℕ) (w : ℕ → ℂ) : ℂ :=
  ∑ b ∈ Finset.Icc 1 M, (ArithmeticFunction.moebius b : ℂ) * w b

theorem finite_product_grouped (N M : ℕ) (w : ℕ → ℂ)
    (hw : ∀ a b : ℕ, w (a * b) = w a * w b) :
    finiteZeta N w * finiteMoebius M w =
      ∑ n ∈ Finset.Icc 1 (N * M), cutCoefficient N M n * w n := by
  classical
  calc
    finiteZeta N w * finiteMoebius M w =
        ∑ a ∈ Finset.Icc 1 N, ∑ b ∈ Finset.Icc 1 M,
          (ArithmeticFunction.moebius b : ℂ) * w (a * b) := by
      unfold finiteZeta finiteMoebius
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro a _
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro b _
      rw [hw]
      ring
    _ = ∑ p ∈ rectangle N M, (ArithmeticFunction.moebius p.2 : ℂ) * w (p.1 * p.2) := by
      unfold rectangle
      exact (Finset.sum_product (Finset.Icc 1 N) (Finset.Icc 1 M)
        (fun p : ℕ × ℕ => (ArithmeticFunction.moebius p.2 : ℂ) * w (p.1 * p.2))).symm
    _ = ∑ n ∈ Finset.Icc 1 (N * M),
          ∑ p ∈ (rectangle N M).filter (fun p => p.1 * p.2 = n),
            (ArithmeticFunction.moebius p.2 : ℂ) * w (p.1 * p.2) := by
      symm
      apply Finset.sum_fiberwise_of_maps_to
      intro p hp
      obtain ⟨ha, hb⟩ := Finset.mem_product.mp hp
      obtain ⟨ha₁, ha₂⟩ := Finset.mem_Icc.mp ha
      obtain ⟨hb₁, hb₂⟩ := Finset.mem_Icc.mp hb
      exact Finset.mem_Icc.mpr ⟨Nat.mul_pos ha₁ hb₁, Nat.mul_le_mul ha₂ hb₂⟩
    _ = _ := by
      apply Finset.sum_congr rfl
      intro n _
      unfold cutCoefficient
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro p hp
      rw [(Finset.mem_filter.mp hp).2]

theorem finite_product_residual {N M : ℕ} (hN : 0 < N) (hM : 0 < M)
    (w : ℕ → ℂ) (hw : ∀ a b : ℕ, w (a * b) = w a * w b)
    (h1 : w 1 = 1) :
    finiteZeta N w * finiteMoebius M w =
      1 + ∑ n ∈ (Finset.Icc 1 (N * M)).filter (fun n => ¬ n ≤ min N M),
        cutCoefficient N M n * w n := by
  classical
  rw [finite_product_grouped N M w hw]
  rw [← Finset.sum_filter_add_sum_filter_not (Finset.Icc 1 (N * M))
    (fun n => n ≤ min N M) (fun n => cutCoefficient N M n * w n)]
  have hm : 1 ∈ (Finset.Icc 1 (N * M)).filter (fun n => n ≤ min N M) := by
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_Icc.mpr ⟨le_rfl, Nat.mul_pos hN hM⟩, le_min hN hM⟩
  have hlo : (∑ n ∈ (Finset.Icc 1 (N * M)).filter (fun n => n ≤ min N M),
      cutCoefficient N M n * w n) = 1 := by
    rw [Finset.sum_eq_single_of_mem 1 hm]
    · rw [cut_coefficient_low (by decide : (1 : ℕ) ≠ 0) hN hM, if_pos rfl, h1, mul_one]
    · intro n hn hne
      obtain ⟨hi, hl⟩ := Finset.mem_filter.mp hn
      have hn0 : n ≠ 0 := Nat.ne_of_gt (Finset.mem_Icc.mp hi).1
      rw [cut_coefficient_low hn0 (hl.trans (min_le_left _ _)) (hl.trans (min_le_right _ _)),
        if_neg hne, zero_mul]
  rw [hlo]

noncomputable def dirichletWeight (s : ℂ) (n : ℕ) : ℂ :=
  (n : ℂ) ^ (-s)

theorem dirichlet_weight_mul (s : ℂ) (a b : ℕ) :
    dirichletWeight s (a * b) = dirichletWeight s a * dirichletWeight s b := by
  unfold dirichletWeight
  rw [Nat.cast_mul]
  simpa only [Complex.ofReal_natCast] using
    (Complex.mul_cpow_ofReal_nonneg (a := (a : ℝ)) (b := (b : ℝ))
      (Nat.cast_nonneg a) (Nat.cast_nonneg b) (-s))

theorem finite_dirichlet_residual {N M : ℕ} (hN : 0 < N) (hM : 0 < M) (s : ℂ) :
    finiteZeta N (dirichletWeight s) * finiteMoebius M (dirichletWeight s) =
      1 + ∑ n ∈ (Finset.Icc 1 (N * M)).filter (fun n => ¬ n ≤ min N M),
        cutCoefficient N M n * dirichletWeight s n := by
  apply finite_product_residual hN hM (dirichletWeight s) (dirichlet_weight_mul s)
  simp [dirichletWeight]

#print axioms moebius_divisor_cancellation
#print axioms cut_coefficient_low
#print axioms cut_coefficient_high
#print axioms finite_product_grouped
#print axioms finite_product_residual
#print axioms dirichlet_weight_mul
#print axioms finite_dirichlet_residual

end IRHR
