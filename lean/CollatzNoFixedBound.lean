import Lean
import CollatzNoEarlyDescent

namespace CollatzLab

/-- Every fixed step limit has a starting integer
    congruent to 3 modulo 4 that does not descend
    within that limit. -/
theorem no_fixed_descent_bound (T : Nat) :
    ∃ n : Nat,
      1 < n ∧
      n % 4 = 3 ∧
      ∀ t : Nat, t ≤ T → n ≤ iterate t n := by

  have hp : 0 < (2 : Nat)^T :=
    two_power_positive T

  have he : (2 : Nat)^(T+2) = 4 * 2^T := by
    rw [Nat.pow_add]
    change (2 : Nat)^T * 4 = 4 * 2^T
    omega

  refine ⟨2^(T+2)-1, ?_, ?_, ?_⟩

  · rw [he]
    omega

  · rw [he]
    omega

  · intro t ht
    have h := no_descent_power_prefix
      (T+2) 1 t
      (by decide)
      (by omega)

    simpa only [Nat.mul_one] using h

end CollatzLab

#print axioms CollatzLab.no_fixed_descent_bound
