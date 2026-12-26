import Lean
import CollatzOddPathAffine
import CollatzContraction

namespace CollatzLab

/-- Exact descent criterion for a recorded odd path. -/
theorem odd_path_descent_exact
    {n y s R : Nat}
    (h : OddPath n y s R) :
    y < n ↔
      ∃ B : Nat,
        2^R * y = 3^s * n + B ∧
        3^s < 2^R ∧
        B < (2^R - 3^s) * n := by

  constructor

  · intro hy

    obtain ⟨B, hB⟩ := odd_path_affine h

    have hp : 3^s < 2^R :=
      valuation_descent_requires_contraction
        s R B n y hB hy

    have hm : B < (2^R - 3^s) * n :=
      (scaled_descent_criterion
        (3^s) (2^R) B n y
        (two_power_positive R)
        (Nat.le_of_lt hp)
        hB).mp hy

    exact ⟨B, hB, hp, hm⟩

  · intro hc

    obtain ⟨B, hB, hp, hm⟩ := hc

    exact
      (scaled_descent_criterion
        (3^s) (2^R) B n y
        (two_power_positive R)
        (Nat.le_of_lt hp)
        hB).mpr hm

/-- Apply the criterion to the verified path from 7 to 5. -/
theorem seven_path_descends :
    (5 : Nat) < 7 := by
  exact (odd_path_descent_exact seven_odd_path).mpr
    ⟨73, by decide, by decide, by decide⟩

end CollatzLab

#print axioms CollatzLab.odd_path_descent_exact
#print axioms CollatzLab.seven_path_descends
