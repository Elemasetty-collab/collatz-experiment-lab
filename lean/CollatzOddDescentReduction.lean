import Lean
import CollatzOddFactor
import CollatzReduction

namespace CollatzLab

/-- The remaining odd-path descent hypothesis. -/
def OddDescentHypothesis : Prop :=
  ∀ n : Nat, n % 4 = 3 →
    ∃ y s R : Nat,
      OddPath n y s R ∧ y < n

/-- Odd-path descent for the remaining class
    implies the full Collatz conjecture. -/
theorem collatz_from_odd_descent
    (h : OddDescentHypothesis) :
    CollatzConjecture := by
  apply collatz_from_mod_four
  intro n hn

  obtain ⟨y, s, R, hp, hy⟩ := h n hn

  exact odd_path_descent hp hy

end CollatzLab

#print axioms CollatzLab.collatz_from_odd_descent
