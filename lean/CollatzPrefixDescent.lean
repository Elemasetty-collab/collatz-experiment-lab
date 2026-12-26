import Lean
import CollatzPrefix

namespace CollatzLab

/-- A valid affine prefix guarantees descent
    when its endpoint and slope satisfy the bounds. -/
theorem descent_from_prefix
    (t a m b c q : Nat)
    (he : prefixEven t (a, m) = true)
    (hend : prefixRun t (a, m) = (b, c))
    (hb : b < a)
    (hc : c ≤ m) :
    iterate t (a + m * q) < a + m * q := by

  have h := iterate_affine_prefix t a m q he
  rw [hend] at h
  rw [h]

  change b + c * q < a + m * q

  have hm : c * q ≤ m * q :=
    Nat.mul_le_mul_right q hc

  omega

/-- Every number of the form 3+16q descends. -/
theorem descent_three_mod_sixteen (q : Nat) :
    iterate 6 (3 + 16 * q) < 3 + 16 * q := by

  exact descent_from_prefix
    6 3 16 2 9 q
    (by decide)
    (by decide)
    (by decide)
    (by decide)

end CollatzLab

#print axioms CollatzLab.descent_from_prefix
#print axioms CollatzLab.descent_three_mod_sixteen
