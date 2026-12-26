import Lean
import CollatzDescent32

namespace CollatzLab

/-- A general criterion for descent along an arithmetic progression. -/
theorem descent_of_affine
    (t m a c b : Nat)
    (h : ∀ q : Nat,
      iterate t (m * q + a) = c * q + b)
    (hc : c ≤ m)
    (hb : b < a)
    (q : Nat) :
    iterate t (m * q + a) < m * q + a := by
  rw [h q]
  have hm : c * q ≤ m * q :=
    Nat.mul_le_mul_right q hc
  omega

/-- Apply the general criterion to the 32k+11 family. -/
theorem descent_thirty_two_using_affine (q : Nat) :
    iterate 8 (32 * q + 11) < 32 * q + 11 := by
  exact descent_of_affine
    8 32 11 27 10
    (fun k => iterate_eight_add_eleven k)
    (by decide)
    (by decide)
    q

end CollatzLab

#print axioms CollatzLab.descent_of_affine
#print axioms CollatzLab.descent_thirty_two_using_affine
