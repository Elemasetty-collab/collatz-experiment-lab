import Lean
import CollatzInduction

namespace CollatzLab

/-- Descent for all integers congruent to 3 modulo 4
    is sufficient for universal descent. -/
theorem descent_reduced_to_mod_four
    (h : ∀ n : Nat, n % 4 = 3 →
      ∃ k : Nat, iterate k n < n) :
    UniversalDescent := by

  intro n hn

  by_cases he : n % 2 = 0

  · -- Even integers descend in one step.
    refine ⟨1, ?_⟩
    change step n < n
    unfold step
    simp only [he, if_true]
    omega

  · by_cases hr : n % 4 = 3

    · -- The remaining class is covered by the hypothesis.
      exact h n hr

    · -- Every other odd integer is 4k+1.
      have hr1 : n % 4 = 1 := by omega

      have hd : n = 4 * (n / 4) + 1 := by omega

      have hp : 0 < n / 4 := by omega

      refine ⟨3, ?_⟩
      rw [hd]
      exact descent_four_mul_add_one (n / 4) hp

/-- Proving descent for the 3 modulo 4 class
    would establish the full Collatz conjecture. -/
theorem collatz_from_mod_four
    (h : ∀ n : Nat, n % 4 = 3 →
      ∃ k : Nat, iterate k n < n) :
    CollatzConjecture := by

  exact collatz_from_descent
    (descent_reduced_to_mod_four h)

end CollatzLab

#print axioms CollatzLab.descent_reduced_to_mod_four
#print axioms CollatzLab.collatz_from_mod_four
