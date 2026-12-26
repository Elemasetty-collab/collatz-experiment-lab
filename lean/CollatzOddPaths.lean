import Lean
import CollatzOddDescent

namespace CollatzLab

/-- A sequence of odd transitions.
    The last two parameters count odd transitions
    and divisions by two. -/
inductive OddPath : Nat → Nat → Nat → Nat → Prop
  | done (n : Nat) :
      OddPath n n 0 0

  | next {n m y r s R : Nat}
      (hn : n % 2 = 1)
      (hm : m % 2 = 1)
      (he : 3*n + 1 = 2^r * m)
      (rest : OddPath m y s R) :
      OddPath n y (s + 1) (r + R)

/-- An odd path corresponds to an ordinary Collatz path. -/
theorem odd_path_reaches
    {n y s R : Nat}
    (h : OddPath n y s R) :
    iterate (s + R) n = y := by
  induction h with
  | done n =>
    simp [iterate]

  | @next n m y r s R hn hm he rest ih =>
    have hstep : iterate (1 + r) n = m := by
      rw [iterate_add_steps]
      change iterate r (step n) = m

      have hs : step n = 3*n + 1 := by
        unfold step
        split <;> omega

      rw [hs, he, halve_power_factor]

    have ht : s + 1 + (r + R) =
        (1 + r) + (s + R) := by
      omega

    rw [ht, iterate_add_steps, hstep]
    exact ih

/-- A descending odd path gives ordinary descent. -/
theorem odd_path_descent
    {n y s R : Nat}
    (h : OddPath n y s R)
    (hy : y < n) :
    ∃ t : Nat, iterate t n < n := by
  exact ⟨s + R, by
    rw [odd_path_reaches h]
    exact hy⟩

/-- The four odd transitions from 7 to 5. -/
theorem seven_odd_path :
    OddPath 7 5 4 7 := by
  have h1 : OddPath 13 5 1 3 := by
    exact OddPath.next (r := 3)
      (by decide) (by decide) (by decide)
      (OddPath.done 5)

  have h2 : OddPath 17 5 2 5 := by
    exact OddPath.next (r := 2)
      (by decide) (by decide) (by decide) h1

  have h3 : OddPath 11 5 3 6 := by
    exact OddPath.next (r := 1)
      (by decide) (by decide) (by decide) h2

  exact OddPath.next (r := 1)
    (by decide) (by decide) (by decide) h3

theorem seven_reaches_five :
    iterate 11 7 = 5 := by
  exact odd_path_reaches seven_odd_path

end CollatzLab

#print axioms CollatzLab.odd_path_reaches
#print axioms CollatzLab.odd_path_descent
#print axioms CollatzLab.seven_reaches_five
