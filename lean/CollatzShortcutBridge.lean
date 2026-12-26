import CollatzShortcutStopping

namespace ShortcutAudit

/-- A positive input has a positive shortcut successor. -/
theorem shortcut_positive
    (n : Nat) (hn : 0 < n) :
    0 < shortcut n := by
  unfold shortcut
  split <;> omega

/-- Every iterate of a positive number is positive. -/
theorem iterate_positive
    (k n : Nat) (hn : 0 < n) :
    0 < iterate k n := by
  induction k with
  | zero =>
    exact hn
  | succ k ih =>
    exact shortcut_positive _ ih

/-- Iterating in two stages equals iterating their sum. -/
theorem iterate_add
    (a b n : Nat) :
    iterate (a + b) n =
      iterate b (iterate a n) := by
  induction b with
  | zero =>
    rfl
  | succ b ih =>
    change shortcut (iterate (a + b) n) =
      shortcut (iterate b (iterate a n))
    rw [ih]

/-- Every positive integer eventually reaches 1. -/
def CollatzStatement : Prop :=
  ∀ n : Nat, 0 < n →
    ∃ k : Nat, iterate k n = 1

/-- Every integer greater than 1 eventually descends. -/
def DescentStatement : Prop :=
  ∀ n : Nat, 1 < n →
    ∃ k : Nat, iterate k n < n

/-- A first coefficient crossing exists for every n > 1. -/
def CrossingExists : Prop :=
  ∀ n : Nat, 1 < n →
    ∃ k : Nat, FirstCrossing n k

/-- Strong induction converts descent into Collatz. -/
theorem collatz_from_descent
    (h : DescentStatement) :
    CollatzStatement := by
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
      simpa only [iterate_add] using hj⟩

/-- Crossing existence and crossing descent imply Collatz. -/
theorem collatz_from_coefficient_stopping
    (hc : CoefficientStoppingConjecture)
    (he : CrossingExists) :
    CollatzStatement := by
  apply collatz_from_descent
  intro n hn
  obtain ⟨k, hk⟩ := he n hn
  exact ⟨k, hc n k hn hk⟩

end ShortcutAudit

#print axioms ShortcutAudit.iterate_positive
#print axioms ShortcutAudit.iterate_add
#print axioms ShortcutAudit.collatz_from_descent
#print axioms ShortcutAudit.collatz_from_coefficient_stopping
