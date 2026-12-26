import Lean
import CollatzInduction

namespace CollatzLab

/-- Powers of two are positive. -/
theorem two_power_positive (j : Nat) :
    0 < (2 : Nat)^j := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [Nat.pow_succ]
    omega

/-- Two Collatz steps from 2y-1 reach 3y-1. -/
theorem two_steps_double_minus_one
    (y : Nat) (hy : 0 < y) :
    iterate 2 (2 * y - 1) = 3 * y - 1 := by

  have h1 : step (2 * y - 1) = 6 * y - 2 := by
    unfold step
    split <;> omega

  have h2 : step (6 * y - 2) = 3 * y - 1 := by
    unfold step
    split <;> omega

  change step (step (2 * y - 1)) = 3 * y - 1
  rw [h1, h2]

/-- The exact trajectory after 2j steps. -/
theorem iterate_power_family
    (j x : Nat) (hx : 0 < x) :
    iterate (2 * j) (2^j * x - 1) =
      3^j * x - 1 := by

  induction j generalizing x with
  | zero =>
    simp [iterate]

  | succ j ih =>
    have hs : 0 < 2^j * x :=
      Nat.mul_pos (two_power_positive j) hx

    have h1 : 2^(j+1) * x = 2 * (2^j * x) := by
      rw [Nat.pow_succ]
      ac_rfl

    have h2 : 3 * (2^j * x) = 2^j * (3*x) := by
      ac_rfl

    have h3 : 3^j * (3*x) = 3^(j+1) * x := by
      rw [Nat.pow_succ]
      ac_rfl

    rw [show 2 * (j+1) = 2 + 2*j by omega,
      iterate_add_steps, h1]

    rw [two_steps_double_minus_one _ hs]
    rw [h2, ih (3*x) (by omega), h3]

end CollatzLab

#print axioms CollatzLab.two_steps_double_minus_one
#print axioms CollatzLab.iterate_power_family
