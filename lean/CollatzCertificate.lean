import Lean
import CollatzPrefixDescent

namespace CollatzLab

/-- Check whether a prefix certifies descent
    for every number in an arithmetic progression. -/
def prefixCertificate (t a m : Nat) : Bool :=
  prefixEven t (a, m) &&
    decide (
      (prefixRun t (a, m)).1 < a ∧
      (prefixRun t (a, m)).2 ≤ m
    )

/-- An accepted certificate guarantees descent
    for every q in the progression a + m*q. -/
theorem certificate_sound
    (t a m q : Nat)
    (h : prefixCertificate t a m = true) :
    iterate t (a + m * q) < a + m * q := by

  have checks :
      prefixEven t (a, m) = true ∧
      (prefixRun t (a, m)).1 < a ∧
      (prefixRun t (a, m)).2 ≤ m := by
    simpa [prefixCertificate] using h

  exact descent_from_prefix
    t a m
    (prefixRun t (a, m)).1
    (prefixRun t (a, m)).2
    q
    checks.1
    (by rfl)
    checks.2.1
    checks.2.2

/-- Example certificate for the class 16q+3. -/
theorem certificate_sixteen_three (q : Nat) :
    iterate 6 (3 + 16 * q) < 3 + 16 * q := by
  have hc : prefixCertificate 6 3 16 = true :=
    by decide
  exact certificate_sound 6 3 16 q hc

end CollatzLab

#print axioms CollatzLab.certificate_sound
#print axioms CollatzLab.certificate_sixteen_three
