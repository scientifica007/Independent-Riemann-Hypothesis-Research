import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Tactic

set_option warningAsError true

namespace IRHR

abbrev Target : Prop := RiemannHypothesis

theorem target_iff_mathlib : Target ↔ RiemannHypothesis := Iff.rfl

def counterexamplePolynomial (z : ℂ) : ℂ := (4 * z - 1) * (4 * z - 3)

theorem polynomial_reflection (z : ℂ) :
    counterexamplePolynomial (1 - z) = counterexamplePolynomial z := by
  unfold counterexamplePolynomial
  ring

theorem polynomial_nonzero : counterexamplePolynomial 0 ≠ 0 := by
  norm_num [counterexamplePolynomial]

theorem polynomial_left_zero :
    counterexamplePolynomial (⟨1 / 4, 0⟩ : ℂ) = 0 := by
  have h : 4 * (⟨1 / 4, 0⟩ : ℂ) - 1 = 0 := by
    apply Complex.ext <;>
      norm_num [Complex.mul_re, Complex.mul_im, Complex.sub_re, Complex.sub_im]
  unfold counterexamplePolynomial
  rw [h, zero_mul]

theorem polynomial_right_zero :
    counterexamplePolynomial (⟨3 / 4, 0⟩ : ℂ) = 0 := by
  have h : 4 * (⟨3 / 4, 0⟩ : ℂ) - 3 = 0 := by
    apply Complex.ext <;>
      norm_num [Complex.mul_re, Complex.mul_im, Complex.sub_re, Complex.sub_im]
  simp [counterexamplePolynomial, h]

theorem symmetry_insufficient :
    ∃ f : ℂ → ℂ, f 0 ≠ 0 ∧ (∀ z, f (1 - z) = f z) ∧
      ∃ z : ℂ, 0 < z.re ∧ z.re < 1 ∧ z.re ≠ 1 / 2 ∧ f z = 0 := by
  refine ⟨counterexamplePolynomial, polynomial_nonzero, polynomial_reflection,
    ⟨1 / 4, 0⟩, ?_, ?_, ?_, polynomial_left_zero⟩ <;> norm_num

#print axioms target_iff_mathlib
#print axioms polynomial_reflection
#print axioms polynomial_nonzero
#print axioms polynomial_left_zero
#print axioms polynomial_right_zero
#print axioms symmetry_insufficient

end IRHR
