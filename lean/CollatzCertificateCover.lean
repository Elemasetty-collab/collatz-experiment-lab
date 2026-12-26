import Lean
import CollatzCertificate
import CollatzReduction

namespace CollatzLab

/-- Every remaining integer belongs to a progression
    with a valid descent certificate. -/
def CertificateCover : Prop :=
  ∀ n : Nat, n % 4 = 3 →
    ∃ t a m q : Nat,
      n = a + m * q ∧
      prefixCertificate t a m = true

/-- Complete certificate coverage implies Collatz. -/
theorem collatz_from_certificate_cover
    (cover : CertificateCover) :
    CollatzConjecture := by
  apply collatz_from_mod_four
  intro n hn

  obtain ⟨t, a, m, q, hn_eq, hc⟩ := cover n hn

  refine ⟨t, ?_⟩
  rw [hn_eq]
  exact certificate_sound t a m q hc

end CollatzLab

#print axioms CollatzLab.collatz_from_certificate_cover
