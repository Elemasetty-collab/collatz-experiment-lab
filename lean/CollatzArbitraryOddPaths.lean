import Lean
import CollatzOddFactor

namespace CollatzLab

/-- Two consecutive odd paths can be joined. -/
theorem odd_path_append
    {a b : Nat}
    {s R : Nat}
    (h : OddPath a b s R) :
    ∀ {c t Q : Nat},
      OddPath b c t Q →
      OddPath a c (s + t) (R + Q) := by

  induction h with

  | done n =>
    intro c t Q g
    simpa using g

  | @next n m y r s R hn hm he rest ih =>
    intro c t Q g

    have hrest :
        OddPath m c (s + t) (R + Q) :=
      ih g

    have hnext :
        OddPath n c ((s + t) + 1)
          (r + (R + Q)) :=
      OddPath.next hn hm he hrest

    have hs : (s + 1) + t = (s + t) + 1 := by
      omega

    have hr : (r + R) + Q = r + (R + Q) := by
      omega

    rw [hs, hr]
    exact hnext

/-- Every odd starting number admits a path
    of any prescribed finite number of odd transitions. -/
theorem exists_odd_path_length
    (s n : Nat)
    (hn : n % 2 = 1) :
    ∃ y R : Nat,
      y % 2 = 1 ∧ OddPath n y s R := by

  induction s generalizing n with

  | zero =>
    exact ⟨n, 0, hn, OddPath.done n⟩

  | succ s ih =>
    obtain ⟨m, r, hm, hfirst⟩ :=
      exists_next_odd_path n hn

    obtain ⟨y, R, hy, hrest⟩ :=
      ih m hm

    have hp : OddPath n y (1 + s) (r + R) :=
      odd_path_append hfirst hrest

    have hs : 1 + s = s.succ := by
      omega

    rw [hs] at hp

    exact ⟨y, r + R, hy, hp⟩

end CollatzLab

#print axioms CollatzLab.odd_path_append
#print axioms CollatzLab.exists_odd_path_length
