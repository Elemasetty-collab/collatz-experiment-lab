import Lean
import CollatzDescent27

namespace CollatzLab

/-- A Collatz step preserves positivity. -/
theorem step_positive (n : Nat) (hn : 0 < n) :
    0 < step n := by
  unfold step
  split <;> omega

/-- Every iterate of a positive integer remains positive. -/
theorem iterate_positive (k n : Nat) (hn : 0 < n) :
    0 < iterate k n := by
  induction k generalizing n with
  | zero =>
    exact hn
  | succ k ih =>
    change 0 < iterate k (step n)
    exact ih (step n) (step_positive n hn)

/-- Combining two sequences of Collatz iterations. -/
theorem iterate_add_steps (a b n : Nat) :
    iterate (a + b) n = iterate b (iterate a n) := by
  induction a generalizing n with
  | zero =>
    simp [iterate]
  | succ a ih =>
    simp only [Nat.succ_add, iterate, ih]

/-- The universal descent hypothesis. -/
def UniversalDescent : Prop :=
  ∀ n : Nat, 1 < n →
    ∃ k : Nat, iterate k n < n

/-- The full Collatz conjecture. -/
def CollatzConjecture : Prop :=
  ∀ n : Nat, 0 < n →
    ∃ k : Nat, iterate k n = 1

/-- Universal descent implies the Collatz conjecture
    by strong induction. -/
theorem collatz_from_descent
    (h : UniversalDescent) :
    CollatzConjecture := by
  unfold CollatzConjecture
  intro n
  refine Nat.strongRecOn n ?_
  intro n ih hn
  by_cases h1 : n = 1
  · subst n
    exact ⟨0, rfl⟩
  · have hn1 : 1 < n := by omega
    obtain ⟨k, hk⟩ := h n hn1

    have hp : 0 < iterate k n :=
      iterate_positive k n hn

    obtain ⟨j, hj⟩ :=
      ih (iterate k n) hk hp

    exact ⟨k + j, by
      rw [iterate_add_steps]
      exact hj⟩

#print axioms collatz_from_descent

end CollatzLab
