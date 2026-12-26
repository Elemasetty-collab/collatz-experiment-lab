import Lean
import CollatzOddPaths

namespace CollatzLab

/-- Every positive natural number can be written
    as a power of two times an odd number. -/
theorem exists_odd_factor :
    ∀ z : Nat, 0 < z →
      ∃ r y : Nat,
        z = 2^r * y ∧ y % 2 = 1 := by

  intro z
  refine Nat.strongRecOn z ?_
  intro z ih hz

  by_cases ho : z % 2 = 1

  · exact ⟨0, z, by simp, ho⟩

  · have he : z % 2 = 0 := by omega

    have hlt : z / 2 < z := by omega

    have hpos : 0 < z / 2 := by omega

    obtain ⟨r, y, hzy, hy⟩ :=
      ih (z / 2) hlt hpos

    refine ⟨r + 1, y, ?_, hy⟩

    rw [Nat.pow_succ]

    calc
      z = 2 * (z / 2) := by omega

      _ = 2^r * 2 * y := by
        rw [hzy]
        ac_rfl

/-- Every odd number has a next odd transition. -/
theorem exists_next_odd_path
    (n : Nat)
    (hn : n % 2 = 1) :
    ∃ m r : Nat,
      m % 2 = 1 ∧ OddPath n m 1 r := by

  have hp : 0 < 3*n + 1 := by omega

  obtain ⟨r, m, he, hm⟩ :=
    exists_odd_factor (3*n + 1) hp

  refine ⟨m, r, hm, ?_⟩

  exact OddPath.next (r := r)
    hn hm he (OddPath.done m)

/-- Example: the next odd value after 27 is 41. -/
theorem twenty_seven_odd_transition :
    OddPath 27 41 1 1 := by

  exact OddPath.next (r := 1)
    (by decide)
    (by decide)
    (by decide)
    (OddPath.done 41)

end CollatzLab

#print axioms CollatzLab.exists_odd_factor
#print axioms CollatzLab.exists_next_odd_path
#print axioms CollatzLab.twenty_seven_odd_transition
