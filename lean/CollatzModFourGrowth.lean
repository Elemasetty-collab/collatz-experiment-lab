import Lean
import CollatzOddDescent

namespace CollatzLab

/-- Exact two-step trajectory for 4k+3. -/
theorem two_steps_mod_four_three (k : Nat) :
    iterate 2 (4*k + 3) = 6*k + 5 := by

  have h1 : step (4*k + 3) = 12*k + 10 := by
    unfold step
    split <;> omega

  have h2 : step (12*k + 10) = 6*k + 5 := by
    unfold step
    split <;> omega

  change step (step (4*k + 3)) = 6*k + 5
  rw [h1, h2]

/-- The two-step endpoint exceeds the starting value. -/
theorem mod_four_three_growth (k : Nat) :
    4*k + 3 < iterate 2 (4*k + 3) := by
  rw [two_steps_mod_four_three]
  omega

/-- The endpoint remains odd. -/
theorem mod_four_three_endpoint_odd (k : Nat) :
    (6*k + 5) % 2 = 1 := by
  omega

end CollatzLab

#print axioms CollatzLab.two_steps_mod_four_three
#print axioms CollatzLab.mod_four_three_growth
#print axioms CollatzLab.mod_four_three_endpoint_odd
