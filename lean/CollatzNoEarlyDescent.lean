import Lean
import CollatzLongTrajectories

namespace CollatzLab

/-- No descent occurs within the first 2j steps
    for a starting value of the form 2^j*x-1,
    where x is positive. -/
theorem no_descent_power_prefix (j : Nat) :
    ∀ (x t : Nat), 0 < x → t ≤ 2*j →
      2^j*x - 1 ≤ iterate t (2^j*x - 1) := by

  induction j with
  | zero =>
    intro x t hx ht
    have ht0 : t = 0 := by omega
    subst t
    simp [iterate]

  | succ j ih =>
    intro x t hx ht

    have hy : 0 < 2^j*x :=
      Nat.mul_pos (two_power_positive j) hx

    have hstart :
        2^(j+1)*x = 2*(2^j*x) := by
      rw [Nat.pow_succ]
      ac_rfl

    rw [hstart]

    cases t with
    | zero =>
      simp [iterate]

    | succ t =>
      cases t with
      | zero =>
        change 2*(2^j*x)-1 ≤ step (2*(2^j*x)-1)
        unfold step
        split <;> omega

      | succ t =>
        have ht' : t ≤ 2*j := by omega

        have htime : t + 1 + 1 = 2 + t := by
          omega

        rw [htime, iterate_add_steps,
          two_steps_double_minus_one _ hy]

        have hscale :
            3*(2^j*x) = 2^j*(3*x) := by
          ac_rfl

        rw [hscale]

        have hnext :=
          ih (3*x) t (by omega) ht'

        have hle :
            2*(2^j*x)-1 ≤ 2^j*(3*x)-1 := by
          rw [← hscale]
          omega

        exact Nat.le_trans hle hnext

end CollatzLab

#print axioms CollatzLab.no_descent_power_prefix
