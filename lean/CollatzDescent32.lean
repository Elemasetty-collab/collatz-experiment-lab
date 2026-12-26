import Lean
import CollatzDescent27

namespace CollatzLab

/-- Eight Collatz steps from 32k+11 reach 27k+10. -/
theorem iterate_eight_add_eleven (k : Nat) :
    iterate 8 (32 * k + 11) = 27 * k + 10 := by

  have h₁ : step (32 * k + 11) = 96 * k + 34 := by
    unfold step
    split <;> omega

  have h₂ : step (96 * k + 34) = 48 * k + 17 := by
    unfold step
    split <;> omega

  have h₃ : step (48 * k + 17) = 144 * k + 52 := by
    unfold step
    split <;> omega

  have h₄ : step (144 * k + 52) = 72 * k + 26 := by
    unfold step
    split <;> omega

  have h₅ : step (72 * k + 26) = 36 * k + 13 := by
    unfold step
    split <;> omega

  have h₆ : step (36 * k + 13) = 108 * k + 40 := by
    unfold step
    split <;> omega

  have h₇ : step (108 * k + 40) = 54 * k + 20 := by
    unfold step
    split <;> omega

  have h₈ : step (54 * k + 20) = 27 * k + 10 := by
    unfold step
    split <;> omega

  simp only [iterate, h₁, h₂, h₃, h₄,
    h₅, h₆, h₇, h₈]

/-- Every integer of the form 32k+11 descends. -/
theorem descent_thirty_two_add_eleven (k : Nat) :
    iterate 8 (32 * k + 11) < 32 * k + 11 := by
  rw [iterate_eight_add_eleven]
  omega

end CollatzLab

#print axioms CollatzLab.descent_thirty_two_add_eleven
