import Lean
import CollatzValuationMargin

namespace CollatzLab

/-- Powers of two are positive. -/
private theorem contraction_two_power_positive (r : Nat) :
    0 < (2 : Nat)^r := by
  induction r with
  | zero => decide
  | succ r ih =>
    rw [Nat.pow_succ]
    omega

/-- Descent requires contraction of the multiplicative coefficient. -/
theorem scaled_descent_requires_contraction
    (p d b n y : Nat)
    (hd : 0 < d)
    (he : d * y = p * n + b)
    (hy : y < n) :
    p < d := by
  by_cases h : p < d
  · exact h
  · have hdp : d ≤ p := by omega

    have hm : d * n ≤ p * n :=
      Nat.mul_le_mul_right n hdp

    have hh : d * y < d * n :=
      Nat.mul_lt_mul_of_pos_left hy hd

    omega

/-- A descending odd trajectory requires 3^s < 2^r. -/
theorem valuation_descent_requires_contraction
    (s r b n y : Nat)
    (he : 2^r * y = 3^s * n + b)
    (hy : y < n) :
    3^s < 2^r := by
  exact scaled_descent_requires_contraction
    (3^s) (2^r) b n y
    (contraction_two_power_positive r)
    he hy

end CollatzLab

#print axioms CollatzLab.scaled_descent_requires_contraction
#print axioms CollatzLab.valuation_descent_requires_contraction
