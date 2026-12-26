import Lean
import CollatzOddPaths
import CollatzLongTrajectories
import CollatzValuationMargin

namespace CollatzLab

/-- Every recorded odd path satisfies an exact
    affine identity for some additive term B. -/
theorem odd_path_affine
    {n y s R : Nat}
    (h : OddPath n y s R) :
    ∃ B : Nat, 2^R * y = 3^s * n + B := by
  induction h with
  | done n =>
    exact ⟨0, by simp⟩

  | @next n m y r s R hn hm he rest ih =>
    obtain ⟨B, hB⟩ := ih

    refine ⟨3^s + 2^r * B, ?_⟩

    calc
      2^(r + R) * y = 2^r * (2^R * y) := by
        rw [Nat.pow_add]
        ac_rfl

      _ = 2^r * (3^s * m + B) := by
        rw [hB]

      _ = 3^s * (3*n + 1) + 2^r * B := by
        rw [he]
        simp only [Nat.mul_add]
        ac_rfl

      _ = 3^(s+1) * n + (3^s + 2^r * B) := by
        rw [Nat.pow_succ]
        simp only [Nat.mul_add, Nat.mul_one]
        ac_rfl

/-- An odd path has an additive term that
    characterizes descent when 3^s ≤ 2^R. -/
theorem odd_path_margin_criterion
    {n y s R : Nat}
    (h : OddPath n y s R)
    (hc : 3^s ≤ 2^R) :
    ∃ B : Nat,
      2^R * y = 3^s * n + B ∧
      (y < n ↔ B < (2^R - 3^s) * n) := by
  obtain ⟨B, hB⟩ := odd_path_affine h

  exact ⟨B, hB,
    scaled_descent_criterion
      (3^s) (2^R) B n y
      (two_power_positive R) hc hB⟩

/-- The affine identity for the path from 7 to 5. -/
theorem seven_affine_identity :
    (2 : Nat)^7 * 5 = 3^4 * 7 + 73 := by
  decide

end CollatzLab

#print axioms CollatzLab.odd_path_affine
#print axioms CollatzLab.odd_path_margin_criterion
#print axioms CollatzLab.seven_affine_identity
