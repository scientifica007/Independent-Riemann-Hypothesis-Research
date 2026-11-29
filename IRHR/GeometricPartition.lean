import IRHR.DirichletGeometricBlock

set_option warningAsError true

open scoped BigOperators

namespace IRHR

theorem dirichlet_geometric_ratio_ne_one {s : ℂ} (hs : 0 < s.re)
    {m : ℕ} (hm : 0 < m) : dirichletGeometricRatio s m ≠ 1 := by
  have hmR : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hm
  have hnorm : ‖dirichletGeometricRatio s m‖ < 1 := by
    unfold dirichletGeometricRatio
    rw [Complex.norm_exp, ← Complex.ofReal_natCast m, Complex.div_ofReal_re,
      Complex.neg_re, ← Real.exp_zero]
    exact Real.exp_lt_exp.mpr (div_neg_of_neg_of_pos (neg_lt_zero.mpr hs) hmR)
  intro he
  rw [he, norm_one] at hnorm
  exact (lt_irrefl _ hnorm)

theorem dirichlet_geometric_closed_form {s : ℂ} (hs : 0 < s.re)
    {m : ℕ} (hm : 0 < m) (k : ℕ) :
    geometricBlock (dirichletWeight s m) (dirichletGeometricRatio s m) k =
      dirichletWeight s m * (1 - dirichletGeometricRatio s m ^ k) /
        (1 - dirichletGeometricRatio s m) :=
  geometric_block_closed_form _ (dirichlet_geometric_ratio_ne_one hs hm) k

theorem finite_zeta_block_split (m k : ℕ) (w : ℕ → ℂ) :
    finiteZeta (m + k) w = finiteZeta m w +
      ∑ j ∈ Finset.range k, w (m + 1 + j) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.add_succ, finite_zeta_succ, ih, Finset.sum_range_succ]
    rw [show m + k + 1 = m + 1 + k by omega]
    ring

/-- m is the length of the exact prefix; the list holds the successive block lengths. -/
noncomputable def partitionExact (w : ℕ → ℂ) (m : ℕ) : List ℕ → ℂ
  | [] => 0
  | k :: ks => (∑ j ∈ Finset.range k, w (m + 1 + j)) +
      partitionExact w (m + k) ks

noncomputable def partitionGeometric (s : ℂ) (m : ℕ) : List ℕ → ℂ
  | [] => 0
  | k :: ks => geometricBlock (dirichletWeight s (m + 1))
      (dirichletGeometricRatio s (m + 1)) k + partitionGeometric s (m + k) ks

noncomputable def partitionBudget (s : ℂ) (m : ℕ) : List ℕ → ℝ
  | [] => 0
  | k :: ks => dirichletGeometricBudget s (m + 1) k + partitionBudget s (m + k) ks

theorem partition_exact_sum (w : ℕ → ℂ) (m : ℕ) (ks : List ℕ) :
    finiteZeta (m + ks.sum) w = finiteZeta m w + partitionExact w m ks := by
  induction ks generalizing m with
  | nil => simp [partitionExact]
  | cons k ks ih =>
    rw [List.sum_cons, ← Nat.add_assoc, ih, finite_zeta_block_split m k w]
    simp only [partitionExact]
    ring

theorem partition_geometric_error {s : ℂ} (hs : 0 < s.re) (m : ℕ) (ks : List ℕ) :
    ‖partitionExact (dirichletWeight s) m ks - partitionGeometric s m ks‖ ≤
      partitionBudget s m ks := by
  induction ks generalizing m with
  | nil => simp [partitionExact, partitionGeometric, partitionBudget]
  | cons k ks ih =>
    have hb := dirichlet_geometric_block_error hs (by omega : 0 < m + 1) k
    have ht := ih (m + k)
    simp only [partitionExact, partitionGeometric, partitionBudget]
    let b : ℂ := ∑ j ∈ Finset.range k, dirichletWeight s (m + 1 + j)
    let g : ℂ := geometricBlock (dirichletWeight s (m + 1))
      (dirichletGeometricRatio s (m + 1)) k
    let a : ℂ := partitionExact (dirichletWeight s) (m + k) ks
    let c : ℂ := partitionGeometric s (m + k) ks
    change ‖b + a - (g + c)‖ ≤ _
    have htri := norm_add_le (b - g) (a - c)
    rw [show b - g + (a - c) = b + a - (g + c) by ring] at htri
    change ‖b - g‖ ≤ _ at hb
    change ‖a - c‖ ≤ _ at ht
    linarith only [hb, ht, htri]

noncomputable def partitionMean (s : ℂ) (m : ℕ) (ks : List ℕ) : ℂ :=
  finiteZeta m (dirichletWeight s) + partitionGeometric s m ks +
    eulerCorrection (m + ks.sum) s -
    (1 / 2 : ℝ) • dirichletWeight s (m + ks.sum) -
    (1 / 12 : ℝ) • endpointDerivative (m + ks.sum) s

theorem partition_mean_error {s : ℂ} (hs : 0 < s.re) (m : ℕ) (ks : List ℕ) :
    ‖meanEndpoint (m + ks.sum) s - partitionMean s m ks‖ ≤ partitionBudget s m ks := by
  have he : meanEndpoint (m + ks.sum) s - partitionMean s m ks =
      partitionExact (dirichletWeight s) m ks - partitionGeometric s m ks := by
    unfold meanEndpoint endpointApprox correctedApprox partitionMean
    rw [partition_exact_sum (dirichletWeight s) m ks]
    abel
  rw [he]
  exact partition_geometric_error hs m ks

theorem partition_hybrid_error {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1)
    (m : ℕ) (ks : List ℕ) (hN : 0 < m + ks.sum) :
    ‖riemannZeta s - partitionMean s m ks‖ ≤
      min (meanEndpointBudget (m + ks.sum) s) (fourthEndpointBudget (m + ks.sum) s) +
        partitionBudget s m ks := by
  have hz := hybrid_endpoint_error hN hs h1
  have hb := partition_mean_error hs m ks
  have ht := norm_add_le (riemannZeta s - meanEndpoint (m + ks.sum) s)
    (meanEndpoint (m + ks.sum) s - partitionMean s m ks)
  rw [show riemannZeta s - meanEndpoint (m + ks.sum) s +
      (meanEndpoint (m + ks.sum) s - partitionMean s m ks) =
        riemannZeta s - partitionMean s m ks by abel] at ht
  linarith only [hz, hb, ht]

theorem partition_hybrid_certificate {s : ℂ} (hs : 0 < s.re) (h1 : s ≠ 1)
    (m : ℕ) (ks : List ℕ) (hN : 0 < m + ks.sum)
    (hc : min (meanEndpointBudget (m + ks.sum) s) (fourthEndpointBudget (m + ks.sum) s) +
        partitionBudget s m ks < ‖partitionMean s m ks‖) : riemannZeta s ≠ 0 := by
  have h := partition_hybrid_error hs h1 m ks hN
  intro hz
  rw [hz, zero_sub, norm_neg] at h
  exact (not_lt_of_ge h) hc

theorem partition_certificate_dominated {s : ℂ} (hs : 0 < s.re)
    (m : ℕ) (ks : List ℕ)
    (hc : min (meanEndpointBudget (m + ks.sum) s) (fourthEndpointBudget (m + ks.sum) s) +
        partitionBudget s m ks < ‖partitionMean s m ks‖) :
    min (meanEndpointBudget (m + ks.sum) s) (fourthEndpointBudget (m + ks.sum) s) <
      ‖meanEndpoint (m + ks.sum) s‖ := by
  have hb := partition_mean_error hs m ks
  rw [norm_sub_rev] at hb
  have ht := norm_add_le (partitionMean s m ks - meanEndpoint (m + ks.sum) s)
    (meanEndpoint (m + ks.sum) s)
  rw [sub_add_cancel] at ht
  linarith only [hb, ht, hc]

#print axioms dirichlet_geometric_ratio_ne_one
#print axioms dirichlet_geometric_closed_form
#print axioms finite_zeta_block_split
#print axioms partition_exact_sum
#print axioms partition_geometric_error
#print axioms partition_mean_error
#print axioms partition_hybrid_error
#print axioms partition_hybrid_certificate
#print axioms partition_certificate_dominated

end IRHR
