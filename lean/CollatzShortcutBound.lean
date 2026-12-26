import CollatzShortcutStopping
import Lean

namespace ShortcutAudit

/-- One shortcut step bounds the multiplicative contribution. -/
theorem shortcut_scaled_bound (x : Nat) :
    (if x % 2 = 1 then 3 else 1) * x ≤
      2 * shortcut x := by
  by_cases h : x % 2 = 1
  · have h0 : x % 2 ≠ 0 := by omega
    simp [shortcut, h, h0] <;> omega
  · have h0 : x % 2 = 0 := by omega
    simp [shortcut, h, h0] <;> omega

/-- The odd-step coefficient updates multiplicatively. -/
theorem odd_coefficient_succ (k n : Nat) :
    3 ^ oddCount (k + 1) n =
      3 ^ oddCount k n *
        (if iterate k n % 2 = 1 then 3 else 1) := by
  by_cases h : iterate k n % 2 = 1
  · simp [oddCount, h, Nat.pow_succ]
  · simp [oddCount, h]

/-- The multiplicative contribution is a lower bound
    for the scaled shortcut iterate. -/
theorem shortcut_coefficient_bound (k n : Nat) :
    3 ^ oddCount k n * n ≤
      2 ^ k * iterate k n := by
  induction k with
  | zero =>
    simp [oddCount, iterate]
  | succ k ih =>
    calc
      3 ^ oddCount (k + 1) n * n =
          (3 ^ oddCount k n * n) *
            (if iterate k n % 2 = 1 then 3 else 1) := by
              rw [odd_coefficient_succ]
              ac_rfl

      _ ≤ (2 ^ k * iterate k n) *
            (if iterate k n % 2 = 1 then 3 else 1) :=
              Nat.mul_le_mul_right _ ih

      _ = 2 ^ k *
            ((if iterate k n % 2 = 1 then 3 else 1) *
              iterate k n) := by
                ac_rfl

      _ ≤ 2 ^ k * (2 * shortcut (iterate k n)) :=
            Nat.mul_le_mul_left _
              (shortcut_scaled_bound (iterate k n))

      _ = 2 ^ (k + 1) * iterate (k + 1) n := by
            rw [Nat.pow_succ]
            change
              2 ^ k * (2 * shortcut (iterate k n)) =
                (2 ^ k * 2) * shortcut (iterate k n)
            ac_rfl

/-- A power of two is positive. -/
theorem two_power_positive (k : Nat) :
    0 < (2 : Nat) ^ k := by
  induction k with
  | zero =>
    decide
  | succ k ih =>
    rw [Nat.pow_succ]
    omega

/-- Actual descent requires coefficient contraction. -/
theorem descent_requires_contraction
    (k n : Nat)
    (h : iterate k n < n) :
    3 ^ oddCount k n < 2 ^ k := by
  have hb := shortcut_coefficient_bound k n
  have hd := two_power_positive k

  by_cases hc : 3 ^ oddCount k n < 2 ^ k
  · exact hc
  · have hp : 2 ^ k ≤ 3 ^ oddCount k n := by
      omega

    have hle :
        2 ^ k * n ≤ 3 ^ oddCount k n * n :=
      Nat.mul_le_mul_right n hp

    have hlt :
        2 ^ k * iterate k n < 2 ^ k * n :=
      Nat.mul_lt_mul_of_pos_left h hd

    omega

end ShortcutAudit

#print axioms ShortcutAudit.shortcut_scaled_bound
#print axioms ShortcutAudit.shortcut_coefficient_bound
#print axioms ShortcutAudit.descent_requires_contraction
