import Lean
import CollatzContraction

namespace CollatzLab

/-- Exact necessary and sufficient conditions
    for descent in a scaled affine equation. -/
theorem scaled_descent_exact
    (p d b n y : Nat)
    (hd : 0 < d)
    (he : d * y = p * n + b) :
    y < n ↔
      p < d ∧ b < (d - p) * n := by

  constructor

  · intro hy

    have hp : p < d :=
      scaled_descent_requires_contraction
        p d b n y hd he hy

    have hb : b < (d - p) * n :=
      (scaled_descent_criterion
        p d b n y hd (Nat.le_of_lt hp) he).mp hy

    exact ⟨hp, hb⟩

  · intro h

    exact
      (scaled_descent_criterion
        p d b n y hd
        (Nat.le_of_lt h.1) he).mpr h.2

/-- Apply the exact criterion to the trajectory from 7. -/
theorem seven_descends_from_exact_criterion :
    (5 : Nat) < 7 := by

  have he : (128 : Nat) * 5 = 81 * 7 + 73 :=
    by decide

  exact
    (scaled_descent_exact
      81 128 73 7 5
      (by decide) he).mpr
      ⟨by decide, by decide⟩

end CollatzLab

#print axioms CollatzLab.scaled_descent_exact
#print axioms CollatzLab.seven_descends_from_exact_criterion
