import IRHR.FiniteConvolution
import Mathlib.Analysis.SpecialFunctions.Integrals

set_option warningAsError true

open scoped BigOperators Interval Topology
open Filter Set

namespace IRHR

noncomputable def eulerCorrection (N : ℕ) (s : ℂ) : ℂ :=
  (N : ℂ) ^ (1 - s) / (s - 1)

noncomputable def correctedApprox (N : ℕ) (s : ℂ) : ℂ :=
  finiteZeta N (dirichletWeight s) + eulerCorrection N s

noncomputable def boundaryResidual (N M : ℕ) (s : ℂ) : ℂ :=
  ∑ n ∈ (Finset.Icc 1 (N * M)).filter (fun n => ¬ n ≤ min N M),
    cutCoefficient N M n * dirichletWeight s n

noncomputable def eulerErrorBound (N : ℕ) (s : ℂ) : ℝ :=
  ‖s‖ / s.re * (N : ℝ) ^ (-s.re)

theorem euler_cell_integral {a b : ℝ} (ha : 0 < a) (hab : a ≤ b)
    {s : ℂ} (hs : s ≠ 1) :
    (∫ x : ℝ in a..b, (x : ℂ) ^ (-s)) =
      ((b : ℂ) ^ (1 - s) - (a : ℂ) ^ (1 - s)) / (1 - s) := by
  have hn : -s ≠ (-1 : ℂ) := by
    intro h
    apply hs
    simpa using congrArg Neg.neg h
  have hzero : (0 : ℝ) ∉ Set.uIcc a b := by
    rw [Set.uIcc_of_le hab]
    intro h
    exact (not_le_of_gt ha) h.1
  have h := integral_cpow (a := a) (b := b) (r := -s) (Or.inr ⟨hn, hzero⟩)
  rw [show -s + 1 = 1 - s by ring] at h
  exact h

theorem corrected_product {N M : ℕ} (hN : 0 < N) (hM : 0 < M) (s : ℂ) :
    correctedApprox N s * finiteMoebius M (dirichletWeight s) =
      1 + (boundaryResidual N M s +
        eulerCorrection N s * finiteMoebius M (dirichletWeight s)) := by
  unfold correctedApprox boundaryResidual
  rw [add_mul, finite_dirichlet_residual hN hM s]
  ring

theorem telescoping_budget (a : ℕ → ℂ) (b : ℕ → ℝ)
    (h : ∀ n, ‖a (n + 1) - a n‖ ≤ b n - b (n + 1)) (N k : ℕ) :
    ‖a (N + k) - a N‖ ≤ b N - b (N + k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hstep := h (N + k)
    have htri := norm_add_le (a (N + k + 1) - a (N + k)) (a (N + k) - a N)
    have he : a (N + k + 1) - a (N + k) + (a (N + k) - a N) =
        a (N + k + 1) - a N := by ring
    rw [he] at htri
    rw [Nat.add_succ]
    linarith

theorem limit_error_of_finite_budget {a : ℕ → ℂ} {z : ℂ} {e : ℝ} (N : ℕ)
    (hlim : Tendsto (fun k : ℕ => a (N + k)) atTop (𝓝 z))
    (hbound : ∀ k : ℕ, ‖a (N + k) - a N‖ ≤ e) :
    ‖z - a N‖ ≤ e := by
  have hnorm : Tendsto (fun k : ℕ => ‖a (N + k) - a N‖) atTop (𝓝 ‖z - a N‖) :=
    (hlim.sub tendsto_const_nhds).norm
  exact le_of_tendsto hnorm (Eventually.of_forall hbound)

theorem corrected_moebius_certificate {N M : ℕ} (hN : 0 < N) (hM : 0 < M)
    (s : ℂ) {e : ℝ} (herr : ‖correctedApprox N s - riemannZeta s‖ ≤ e)
    (hcert : ‖boundaryResidual N M s +
        eulerCorrection N s * finiteMoebius M (dirichletWeight s)‖ +
        e * ‖finiteMoebius M (dirichletWeight s)‖ < 1) :
    riemannZeta s ≠ 0 := by
  apply zeta_nonzero_of_certificate (a := correctedApprox N s)
    (m := finiteMoebius M (dirichletWeight s)) herr
  rw [corrected_product hN hM s]
  have he : 1 - (1 + (boundaryResidual N M s +
      eulerCorrection N s * finiteMoebius M (dirichletWeight s))) =
      -(boundaryResidual N M s + eulerCorrection N s * finiteMoebius M (dirichletWeight s)) := by ring
  rw [he, norm_neg]
  exact hcert

#print axioms euler_cell_integral
#print axioms corrected_product
#print axioms telescoping_budget
#print axioms limit_error_of_finite_budget
#print axioms corrected_moebius_certificate

end IRHR
