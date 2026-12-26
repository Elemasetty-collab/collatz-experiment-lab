import Lean
import CollatzDescent27

namespace CollatzLab

/-- Eleven Collatz steps from 128k+7 reach 81k+5. -/
theorem iterate_eleven_add_seven (k : Nat) :
    iterate 11 (128 * k + 7) = 81 * k + 5 := by
  have h₁ : step (128 * k + 7) = 384 * k + 22 := by
    unfold step
    split <;> omega

  have h₂ : step (384 * k + 22) = 192 * k + 11 := by
    unfold step
    split <;> omega

  have h₃ : step (192 * k + 11) = 576 * k + 34 := by
    unfold step
    split <;> omega

  have h₄ : step (576 * k + 34) = 288 * k + 17 := by
    unfold step
    split <;> omega

  have h₅ : step (288 * k + 17) = 864 * k + 52 := by
    unfold step
    split <;> omega

  have h₆ : step (864 * k + 52) = 432 * k + 26 := by
    unfold step
    split <;> omega

  have h₇ : step (432 * k + 26) = 216 * k + 13 := by
    unfold step
    split <;> omega

  have h₈ : step (216 * k + 13) = 648 * k + 40 := by
    unfold step
    split <;> omega

  have h₉ : step (648 * k + 40) = 324 * k + 20 := by
    unfold step
    split <;> omega

  have h₁₀ : step (324 * k + 20) = 162 * k + 10 := by
    unfold step
    split <;> omega

  have h₁₁ : step (162 * k + 10) = 81 * k + 5 := by
    unfold step
    split <;> omega

  simp only [iterate, h₁, h₂, h₃, h₄, h₅, h₆,
    h₇, h₈, h₉, h₁₀, h₁₁]

/-- Every 128k+7 descends in eleven steps. -/
theorem descent_one_hundred_twenty_eight_add_seven (k : Nat) :
    iterate 11 (128 * k + 7) < 128 * k + 7 := by
  rw [iterate_eleven_add_seven]
  omega

end CollatzLab

#print axioms CollatzLab.descent_one_hundred_twenty_eight_add_seven
