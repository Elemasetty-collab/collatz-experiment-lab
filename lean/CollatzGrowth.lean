import Lean
import CollatzLongTrajectories

namespace CollatzLab

/-- Powers of three dominate powers of two. -/
theorem two_power_le_three_power (j : Nat) :
    (2 : Nat)^j ≤ 3^j := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    omega

/-- The power family does not descend at step 2j. -/
theorem power_family_checkpoint
    (j x : Nat) (hx : 0 < x) :
    2^j * x - 1 ≤
      iterate (2*j) (2^j * x - 1) := by

  rw [iterate_power_family j x hx]

  have h : 2^j * x ≤ 3^j * x :=
    Nat.mul_le_mul_right x
      (two_power_le_three_power j)

  omega

end CollatzLab

#print axioms CollatzLab.two_power_le_three_power
#print axioms CollatzLab.power_family_checkpoint
