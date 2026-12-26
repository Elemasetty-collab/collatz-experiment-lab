import Lean
import CollatzModFourGrowth

namespace CollatzLab

/-- Two steps for the 8k+3 family. -/
theorem odd_branch_three (k : Nat) :
    iterate 2 (8*k + 3) = 12*k + 5 := by
  rw [show 8*k + 3 = 4*(2*k) + 3 by omega,
      two_steps_mod_four_three]
  omega

/-- Two steps for the 8k+7 family. -/
theorem odd_branch_seven (k : Nat) :
    iterate 2 (8*k + 7) = 12*k + 11 := by
  rw [show 8*k + 7 = 4*(2*k + 1) + 3 by omega,
      two_steps_mod_four_three]
  omega

/-- The first branch reaches 1 modulo 4. -/
theorem branch_three_residue (k : Nat) :
    (iterate 2 (8*k + 3)) % 4 = 1 := by
  rw [odd_branch_three]
  omega

/-- The second branch remains 3 modulo 4. -/
theorem branch_seven_residue (k : Nat) :
    (iterate 2 (8*k + 7)) % 4 = 3 := by
  rw [odd_branch_seven]
  omega

/-- Descent below the original starting value can
    be transferred from the two-step endpoint. -/
theorem lift_descent_mod_four
    (k : Nat)
    (h : ∃ t : Nat, iterate t (6*k + 5) < 4*k + 3) :
    ∃ t : Nat, iterate t (4*k + 3) < 4*k + 3 := by
  obtain ⟨t, ht⟩ := h
  refine ⟨2 + t, ?_⟩
  rw [iterate_add_steps, two_steps_mod_four_three]
  exact ht

end CollatzLab

#print axioms CollatzLab.odd_branch_three
#print axioms CollatzLab.odd_branch_seven
#print axioms CollatzLab.branch_three_residue
#print axioms CollatzLab.branch_seven_residue
#print axioms CollatzLab.lift_descent_mod_four
