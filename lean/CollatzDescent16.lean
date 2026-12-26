import Lean
import CollatzDescent27

namespace CollatzLab

/-- Six Collatz steps from 16k+3 reach 9k+2. -/
theorem iterate_six_sixteen_add_three (k : Nat) :
    iterate 6 (16 * k + 3) = 9 * k + 2 := by
  have h₁ : step (16 * k + 3) = 48 * k + 10 := by
    unfold step
    split <;> omega

  have h₂ : step (48 * k + 10) = 24 * k + 5 := by
    unfold step
    split <;> omega

  have h₃ : step (24 * k + 5) = 72 * k + 16 := by
    unfold step
    split <;> omega

  have h₄ : step (72 * k + 16) = 36 * k + 8 := by
    unfold step
    split <;> omega

  have h₅ : step (36 * k + 8) = 18 * k + 4 := by
    unfold step
    split <;> omega

  have h₆ : step (18 * k + 4) = 9 * k + 2 := by
    unfold step
    split <;> omega

  change step (step (step (step (step
    (step (16 * k + 3)))))) = 9 * k + 2

  rw [h₁, h₂, h₃, h₄, h₅, h₆]

/-- Every 16k+3 descends in six steps. -/
theorem descent_sixteen_add_three (k : Nat) :
    iterate 6 (16 * k + 3) < 16 * k + 3 := by
  rw [iterate_six_sixteen_add_three]
  omega

end CollatzLab

#print axioms CollatzLab.descent_sixteen_add_three
