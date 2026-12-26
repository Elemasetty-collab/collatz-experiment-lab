import Lean
import CollatzInduction

namespace CollatzLab

/-- Dividing a multiple of 2^r by two r times
    reaches the remaining factor. -/
theorem halve_power_factor (r y : Nat) :
    iterate r (2^r * y) = y := by
  induction r with
  | zero =>
    simp [iterate]

  | succ r ih =>
    have hp : 2^(r+1) * y = 2 * (2^r * y) := by
      rw [Nat.pow_succ]
      ac_rfl

    have hs : step (2 * (2^r * y)) = 2^r * y := by
      unfold step
      split <;> omega

    change iterate r (step (2^(r+1) * y)) = y
    rw [hp, hs, ih]

/-- An odd start descends if removing a power of two
    from 3n+1 leaves a factor smaller than n. -/
theorem odd_descent_from_factor
    (n r y : Nat)
    (hn : n % 2 = 1)
    (he : 3*n + 1 = 2^r * y)
    (hy : y < n) :
    ∃ t : Nat, iterate t n < n := by

  have hs : step n = 3*n + 1 := by
    unfold step
    split <;> omega

  refine ⟨1 + r, ?_⟩
  rw [iterate_add_steps]
  change iterate r (step n) < n
  rw [hs, he, halve_power_factor]
  exact hy

/-- Example starting at 13. -/
theorem odd_descent_thirteen :
    ∃ t : Nat, iterate t 13 < 13 := by
  exact odd_descent_from_factor 13 3 5
    (by decide)
    (by decide)
    (by decide)

end CollatzLab

#print axioms CollatzLab.halve_power_factor
#print axioms CollatzLab.odd_descent_from_factor
#print axioms CollatzLab.odd_descent_thirteen
