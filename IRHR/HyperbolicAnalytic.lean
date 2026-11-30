import IRHR.HyperbolicConvolution
import IRHR.DilationSieve

set_option warningAsError true

open scoped BigOperators

namespace IRHR

noncomputable def realCutoffCorrection (X d : ℕ) (s : ℂ) : ℂ :=
  ((((X : ℝ) / (d : ℝ)) : ℝ) : ℂ) ^ (1 - s) / (s - 1)

noncomputable def realCutoffError (X d : ℕ) (s : ℂ) : ℂ :=
  finiteZeta (X / d) (dirichletWeight s) + realCutoffCorrection X d s -
    riemannZeta s

noncomputable def hyperbolicPole (X M : ℕ) (s : ℂ) : ℂ :=
  eulerCorrection X s * ∑ d ∈ Finset.Icc 1 M,
    (ArithmeticFunction.moebius d : ℂ) / (d : ℂ)

noncomputable def hyperbolicError (X M : ℕ) (s : ℂ) : ℂ :=
  ∑ d ∈ Finset.Icc 1 M,
    ((ArithmeticFunction.moebius d : ℂ) * dirichletWeight s d) *
      realCutoffError X d s

theorem real_cutoff_pole_factor (X : ℕ) {d : ℕ} (hd : 0 < d) (s : ℂ) :
    dirichletWeight s d * realCutoffCorrection X d s =
      eulerCorrection X s / (d : ℂ) := by
  have hdR : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
  have hdC : (d : ℂ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hd)
  have hmul : (d : ℝ) * ((X : ℝ) / (d : ℝ)) = (X : ℝ) := by
    field_simp [hdR.ne']
  have hpow := Complex.mul_cpow_ofReal_nonneg (Nat.cast_nonneg d)
    (div_nonneg (Nat.cast_nonneg X) hdR.le) (1 - s)
  rw [← Complex.ofReal_mul, hmul] at hpow
  simp only [Complex.ofReal_natCast] at hpow
  have hdpow : (d : ℂ) ^ (1 - s) = (d : ℂ) * (d : ℂ) ^ (-s) := by
    rw [sub_eq_add_neg, Complex.cpow_add _ _ hdC, Complex.cpow_one]
  apply (eq_div_iff hdC).2
  unfold dirichletWeight realCutoffCorrection eulerCorrection
  calc
    _ = ((d : ℂ) * (d : ℂ) ^ (-s)) *
        (((((X : ℝ) / (d : ℝ)) : ℝ) : ℂ) ^ (1 - s) / (s - 1)) := by ring
    _ = _ := by
      rw [← hdpow, ← mul_div_assoc, ← hpow]

theorem hyperbolic_analytic_decomposition (X M : ℕ) (s : ℂ) :
    hyperbolicRows X M (dirichletWeight s) =
      riemannZeta s * finiteMoebius M (dirichletWeight s) -
        hyperbolicPole X M s + hyperbolicError X M s := by
  unfold hyperbolicRows finiteMoebius hyperbolicPole hyperbolicError
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro d hd
  have hdp : 0 < d := by
    have hh := (Finset.mem_Icc.mp hd).1
    omega
  have hp := real_cutoff_pole_factor X hdp s
  unfold realCutoffError
  linear_combination -(ArithmeticFunction.moebius d : ℂ) * hp

theorem hyperbolic_pole_dyadic (X M : ℕ) (s : ℂ) :
    hyperbolicPole (2 * X) M s =
      (2 * dirichletWeight s 2) * hyperbolicPole X M s := by
  unfold hyperbolicPole
  rw [dilation_euler_correction (by decide : 0 < (2 : ℕ))]
  simp only [Nat.cast_ofNat, mul_assoc]

theorem hyperbolic_actual_dyadic_identity {M : ℕ} (hM : 0 < M) (s : ℂ) :
    (2 * dirichletWeight s 2 - 1) *
        (riemannZeta s * finiteMoebius M (dirichletWeight s)) =
      2 * dirichletWeight s 2 - 1 +
        (finiteMoebius (2 * M) (dirichletWeight s) - finiteMoebius M (dirichletWeight s)) -
        (2 * dirichletWeight s 2 * hyperbolicError M M s - hyperbolicError (2 * M) M s) := by
  have ha := hyperbolic_analytic_decomposition M M s
  rw [hyperbolic_full_rows hM s] at ha
  have hb := hyperbolic_analytic_decomposition (2 * M) M s
  rw [hyperbolic_dyadic_boundary hM s, hyperbolic_pole_dyadic M M s] at hb
  have h := dyadic_pole_elimination _ _ _ _ _ _ _ ha hb
  linear_combination h

theorem hyperbolic_actual_correlated_certificate {M : ℕ} (hM : 0 < M) (s : ℂ)
    (hc : ‖2 * dirichletWeight s 2 * hyperbolicError M M s -
        hyperbolicError (2 * M) M s‖ <
      ‖2 * dirichletWeight s 2 - 1 +
        (finiteMoebius (2 * M) (dirichletWeight s) - finiteMoebius M (dirichletWeight s))‖) :
    riemannZeta s ≠ 0 := by
  have ha := hyperbolic_analytic_decomposition M M s
  rw [hyperbolic_full_rows hM s] at ha
  have hb := hyperbolic_analytic_decomposition (2 * M) M s
  rw [hyperbolic_dyadic_boundary hM s, hyperbolic_pole_dyadic M M s] at hb
  exact dyadic_correlated_certificate _ _ _ _ _ _ _ ha hb hc

def parityRow (d n : ℕ) : ℝ := ((n / d) % 2 : ℕ)

theorem parity_row_period_sum {d : ℕ} (hd : 0 < d) :
    (∑ n ∈ Finset.range (d + d), parityRow d n) = (d : ℝ) := by
  rw [Finset.sum_range_add]
  have h0 : (∑ n ∈ Finset.range d, parityRow d n) = 0 := by
    apply Finset.sum_eq_zero
    intro n hn
    have hq : n / d = 0 := Nat.div_eq_of_lt (Finset.mem_range.mp hn)
    simp [parityRow, hq]
  have h1 : (∑ n ∈ Finset.range d, parityRow d (d + n)) = (d : ℝ) := by
    calc
      _ = ∑ n ∈ Finset.range d, (1 : ℝ) := by
        apply Finset.sum_congr rfl
        intro n hn
        have hn' := Finset.mem_range.mp hn
        have hl : 1 ≤ (d + n) / d := (Nat.le_div_iff_mul_le hd).2 (by omega)
        have hu : (d + n) / d < 2 := (Nat.div_lt_iff_lt_mul hd).2 (by omega)
        have hq : (d + n) / d = 1 := by omega
        simp [parityRow, hq]
      _ = _ := by simp
  rw [h0, h1, zero_add]

#print axioms real_cutoff_pole_factor
#print axioms hyperbolic_analytic_decomposition
#print axioms hyperbolic_pole_dyadic
#print axioms hyperbolic_actual_dyadic_identity
#print axioms hyperbolic_actual_correlated_certificate
#print axioms parity_row_period_sum

end IRHR
