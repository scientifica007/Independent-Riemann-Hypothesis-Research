import IRHR.EulerIdentification

set_option warningAsError true

open scoped BigOperators

namespace IRHR

def hyperbolaPairs (X M : ℕ) : Finset (ℕ × ℕ) :=
  (rectangle X M).filter (fun p => p.1 * p.2 ≤ X)

noncomputable def hyperbolicRows (X M : ℕ) (w : ℕ → ℂ) : ℂ :=
  ∑ d ∈ Finset.Icc 1 M, ((ArithmeticFunction.moebius d : ℂ) * w d) *
    finiteZeta (X / d) w

theorem hyperbolic_product_grouped (X M : ℕ) (w : ℕ → ℂ) :
    (∑ p ∈ hyperbolaPairs X M, (ArithmeticFunction.moebius p.2 : ℂ) *
        w (p.1 * p.2)) =
      ∑ n ∈ Finset.Icc 1 X, cutCoefficient X M n * w n := by
  classical
  calc
    _ = ∑ n ∈ Finset.Icc 1 X,
        ∑ p ∈ (hyperbolaPairs X M).filter (fun p => p.1 * p.2 = n),
          (ArithmeticFunction.moebius p.2 : ℂ) * w (p.1 * p.2) := by
      symm
      apply Finset.sum_fiberwise_of_maps_to
      intro p hp
      obtain ⟨hp, hprod⟩ := Finset.mem_filter.mp hp
      obtain ⟨ha, hb⟩ := Finset.mem_product.mp hp
      exact Finset.mem_Icc.mpr
        ⟨Nat.mul_pos (Finset.mem_Icc.mp ha).1 (Finset.mem_Icc.mp hb).1, hprod⟩
    _ = _ := by
      apply Finset.sum_congr rfl
      intro n hn
      have hf : (hyperbolaPairs X M).filter (fun p => p.1 * p.2 = n) =
          (rectangle X M).filter (fun p => p.1 * p.2 = n) := by
        ext p
        simp only [hyperbolaPairs, Finset.mem_filter]
        constructor
        · rintro ⟨⟨hp, _⟩, he⟩
          exact ⟨hp, he⟩
        · rintro ⟨hp, he⟩
          exact ⟨⟨hp, by rw [he]; exact (Finset.mem_Icc.mp hn).2⟩, he⟩
      rw [hf]
      unfold cutCoefficient
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro p hp
      rw [(Finset.mem_filter.mp hp).2]

theorem hyperbolic_product_rows (X M : ℕ) (w : ℕ → ℂ)
    (hw : ∀ a b : ℕ, w (a * b) = w a * w b) :
    (∑ p ∈ hyperbolaPairs X M, (ArithmeticFunction.moebius p.2 : ℂ) *
        w (p.1 * p.2)) = hyperbolicRows X M w := by
  classical
  unfold hyperbolicRows
  calc
    _ = ∑ d ∈ Finset.Icc 1 M,
        ∑ p ∈ (hyperbolaPairs X M).filter (fun p => p.2 = d),
          (ArithmeticFunction.moebius p.2 : ℂ) * w (p.1 * p.2) := by
      symm
      apply Finset.sum_fiberwise_of_maps_to
      intro p hp
      exact (Finset.mem_product.mp (Finset.mem_filter.mp hp).1).2
    _ = _ := by
      apply Finset.sum_congr rfl
      intro d hd
      obtain ⟨hd1, hdM⟩ := Finset.mem_Icc.mp hd
      have hdp : 0 < d := by omega
      have hf : (hyperbolaPairs X M).filter (fun p => p.2 = d) =
          (Finset.Icc 1 (X / d)).product ({d} : Finset ℕ) := by
        ext p
        rcases p with ⟨a, b⟩
        constructor
        · intro hp
          obtain ⟨hh, he⟩ := Finset.mem_filter.mp hp
          change b = d at he
          subst b
          obtain ⟨hr, hab⟩ := Finset.mem_filter.mp hh
          change (a, d) ∈ (Finset.Icc 1 X).product (Finset.Icc 1 M) at hr
          obtain ⟨ha, _⟩ := Finset.mem_product.mp hr
          have hab' : a * d ≤ X := hab
          exact Finset.mem_product.mpr
            ⟨Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp ha).1,
              (Nat.le_div_iff_mul_le hdp).2 hab'⟩, Finset.mem_singleton.mpr rfl⟩
        · intro hp
          obtain ⟨ha, hb⟩ := Finset.mem_product.mp hp
          have he : b = d := Finset.mem_singleton.mp hb
          subst b
          obtain ⟨ha1, hax⟩ := Finset.mem_Icc.mp ha
          have hr : (a, d) ∈ rectangle X M := Finset.mem_product.mpr
            ⟨Finset.mem_Icc.mpr ⟨ha1, hax.trans (Nat.div_le_self X d)⟩,
              Finset.mem_Icc.mpr ⟨hd1, hdM⟩⟩
          have hab : a * d ≤ X := (Nat.le_div_iff_mul_le hdp).1 hax
          have hh : (a, d) ∈ hyperbolaPairs X M := Finset.mem_filter.mpr ⟨hr, hab⟩
          exact Finset.mem_filter.mpr ⟨hh, rfl⟩
      rw [hf, Finset.product_eq_sprod]
      rw [Finset.sum_product (Finset.Icc 1 (X / d)) ({d} : Finset ℕ)
        (fun p : ℕ × ℕ => (ArithmeticFunction.moebius p.2 : ℂ) * w (p.1 * p.2))]
      simp only [Finset.sum_singleton]
      unfold finiteZeta
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro a _
      rw [hw]
      ring

theorem hyperbolic_full_identity {X : ℕ} (hX : 0 < X) (w : ℕ → ℂ)
    (h1 : w 1 = 1) :
    (∑ p ∈ hyperbolaPairs X X, (ArithmeticFunction.moebius p.2 : ℂ) *
      w (p.1 * p.2)) = 1 := by
  rw [hyperbolic_product_grouped]
  have hm : 1 ∈ Finset.Icc 1 X := Finset.mem_Icc.mpr ⟨le_rfl, hX⟩
  rw [Finset.sum_eq_single_of_mem 1 hm]
  · rw [cut_coefficient_low (by decide : (1 : ℕ) ≠ 0) hX hX, if_pos rfl, h1, mul_one]
  · intro n hn hne
    obtain ⟨hn1, hnX⟩ := Finset.mem_Icc.mp hn
    rw [cut_coefficient_low (by omega : n ≠ 0) hnX hnX, if_neg hne, zero_mul]

theorem hyperbolic_full_rows {X : ℕ} (hX : 0 < X) (s : ℂ) :
    hyperbolicRows X X (dirichletWeight s) = 1 := by
  rw [← hyperbolic_product_rows X X (dirichletWeight s) (dirichlet_weight_mul s)]
  exact hyperbolic_full_identity hX _ (by simp [dirichletWeight])

theorem hyperbolic_dyadic_boundary {M : ℕ} (hM : 0 < M) (s : ℂ) :
    hyperbolicRows (2 * M) M (dirichletWeight s) =
      1 - (finiteMoebius (2 * M) (dirichletWeight s) -
        finiteMoebius M (dirichletWeight s)) := by
  classical
  let w := dirichletWeight s
  have hfilter : (Finset.Icc 1 (2 * M)).filter (fun d => d ≤ M) =
      Finset.Icc 1 M := by
    ext d
    simp only [Finset.mem_filter, Finset.mem_Icc]
    omega
  have hhi : (∑ d ∈ (Finset.Icc 1 (2 * M)).filter (fun d => ¬ d ≤ M),
      ((ArithmeticFunction.moebius d : ℂ) * w d) * finiteZeta (2 * M / d) w) =
      ∑ d ∈ (Finset.Icc 1 (2 * M)).filter (fun d => ¬ d ≤ M),
        (ArithmeticFunction.moebius d : ℂ) * w d := by
    apply Finset.sum_congr rfl
    intro d hd
    obtain ⟨hd, hn⟩ := Finset.mem_filter.mp hd
    obtain ⟨hd1, hd2⟩ := Finset.mem_Icc.mp hd
    have hdp : 0 < d := by omega
    have hq1 : 1 ≤ 2 * M / d := (Nat.le_div_iff_mul_le hdp).2 (by omega)
    have hq2 : 2 * M / d < 2 := (Nat.div_lt_iff_lt_mul hdp).2 (by omega)
    have hq : 2 * M / d = 1 := by omega
    rw [hq]
    simp [finiteZeta, w, dirichletWeight]
  have hfull := hyperbolic_full_rows (by omega : 0 < 2 * M) s
  change hyperbolicRows (2 * M) (2 * M) w = 1 at hfull
  unfold hyperbolicRows at hfull
  rw [← Finset.sum_filter_add_sum_filter_not (Finset.Icc 1 (2 * M))
    (fun d => d ≤ M), hfilter, hhi] at hfull
  have hmu := Finset.sum_filter_add_sum_filter_not (Finset.Icc 1 (2 * M))
    (fun d => d ≤ M) (fun d => (ArithmeticFunction.moebius d : ℂ) * w d)
  rw [hfilter] at hmu
  change finiteMoebius M w + _ = finiteMoebius (2 * M) w at hmu
  change hyperbolicRows (2 * M) M w = 1 - (finiteMoebius (2 * M) w - finiteMoebius M w)
  unfold hyperbolicRows
  linear_combination hfull - hmu

theorem dyadic_pole_elimination (z m c e₁ e₂ Δ lam : ℂ)
    (h₁ : 1 = z * m - c + e₁)
    (h₂ : 1 - Δ = z * m - lam * c + e₂) :
    (lam - 1) * (z * m) = lam - 1 + Δ - lam * e₁ + e₂ := by
  linear_combination -lam * h₁ + h₂

theorem dyadic_zero_obstruction (z m c e₁ e₂ Δ lam : ℂ) (E₁ E₂ : ℝ)
    (h₁ : 1 = z * m - c + e₁)
    (h₂ : 1 - Δ = z * m - lam * c + e₂)
    (he₁ : ‖e₁‖ ≤ E₁) (he₂ : ‖e₂‖ ≤ E₂)
    (hz : z = 0) : ‖lam - 1 + Δ‖ ≤ ‖lam‖ * E₁ + E₂ := by
  have h := dyadic_pole_elimination z m c e₁ e₂ Δ lam h₁ h₂
  rw [hz, zero_mul, mul_zero] at h
  have he : lam - 1 + Δ = lam * e₁ - e₂ := by linear_combination -h
  rw [he]
  calc
    _ ≤ ‖lam * e₁‖ + ‖e₂‖ := norm_sub_le _ _
    _ ≤ _ := by
      rw [norm_mul]
      exact add_le_add (mul_le_mul_of_nonneg_left he₁ (norm_nonneg lam)) he₂

theorem dyadic_correlated_certificate (z m c e₁ e₂ Δ lam : ℂ)
    (h₁ : 1 = z * m - c + e₁)
    (h₂ : 1 - Δ = z * m - lam * c + e₂)
    (hc : ‖lam * e₁ - e₂‖ < ‖lam - 1 + Δ‖) : z ≠ 0 := by
  intro hz
  have h := dyadic_pole_elimination z m c e₁ e₂ Δ lam h₁ h₂
  rw [hz, zero_mul, mul_zero] at h
  have he : lam - 1 + Δ = lam * e₁ - e₂ := by linear_combination -h
  rw [he] at hc
  exact (lt_irrefl _ hc)

#print axioms hyperbolic_product_grouped
#print axioms hyperbolic_product_rows
#print axioms hyperbolic_full_identity
#print axioms hyperbolic_full_rows
#print axioms hyperbolic_dyadic_boundary
#print axioms dyadic_pole_elimination
#print axioms dyadic_zero_obstruction
#print axioms dyadic_correlated_certificate

end IRHR
