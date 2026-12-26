import Lean

namespace ShortcutAudit

/-- One shortcut Collatz step. -/
def shortcut (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2
  else (3 * n + 1) / 2

/-- Apply the shortcut map k times. -/
def iterate : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => shortcut (iterate k n)

/-- Count odd inputs during the first k steps. -/
def oddCount : Nat → Nat → Nat
  | 0, _ => 0
  | k + 1, n =>
    oddCount k n +
      (if iterate k n % 2 = 1 then 1 else 0)

/-- The first coefficient crossing occurs at step k. -/
def FirstCrossing (n k : Nat) : Prop :=
  0 < k ∧
  3 ^ oddCount k n < 2 ^ k ∧
  ∀ j : Nat, 0 < j → j < k →
    2 ^ j ≤ 3 ^ oddCount j n

/-- The universal coefficient stopping time conjecture. -/
def CoefficientStoppingConjecture : Prop :=
  ∀ n k : Nat,
    1 < n →
    FirstCrossing n k →
    iterate k n < n

/-- Verify actual descent for n = 3. -/
example : iterate 4 3 < 3 := by
  decide

/-- Verify that step 4 is the first crossing for n = 3. -/
theorem three_first_crossing :
    FirstCrossing 3 4 := by
  unfold FirstCrossing
  refine ⟨by decide, by decide, ?_⟩
  intro j hj hlt
  have hcases : j = 1 ∨ j = 2 ∨ j = 3 := by
    omega
  rcases hcases with h | h | h
  · subst j
    decide
  · subst j
    decide
  · subst j
    decide

end ShortcutAudit

#check ShortcutAudit.CoefficientStoppingConjecture

#print axioms ShortcutAudit.three_first_crossing
