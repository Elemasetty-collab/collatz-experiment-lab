import Lean

namespace CollatzLab

/-- An exact criterion for descent in a scaled affine equation. -/
theorem scaled_descent_criterion
    (p d b n y : Nat)
    (hd : 0 < d)
    (hp : p ≤ d)
    (he : d * y = p * n + b) :
    y < n ↔ b < (d - p) * n := by

  have hm : p * n ≤ d * n :=
    Nat.mul_le_mul_right n hp

  rw [Nat.sub_mul]

  constructor
  · intro hy

    have hh : d * y < d * n :=
      Nat.mul_lt_mul_of_pos_left hy hd

    omega

  · intro hb

    have hh : d * y < d * n := by
      omega

    exact (Nat.mul_lt_mul_left hd).mp hh

/-- The arithmetic certificate for the trajectory from 7. -/
theorem trajectory_seven_margin :
    (2^7 - 3^4) * 7 > (73 : Nat) := by
  decide

end CollatzLab

#print axioms CollatzLab.scaled_descent_criterion
#print axioms CollatzLab.trajectory_seven_margin
