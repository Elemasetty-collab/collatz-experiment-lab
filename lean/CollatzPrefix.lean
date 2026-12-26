import Lean
import CollatzDescent27

namespace CollatzLab

def prefixSlope (a b : Nat) : Nat :=
  if a % 2 = 0 then b / 2 else 3 * b

def prefixPair (p : Nat × Nat) : Nat × Nat :=
  (step p.1, prefixSlope p.1 p.2)

def prefixRun : Nat → (Nat × Nat) → (Nat × Nat)
  | 0, p => p
  | k + 1, p => prefixRun k (prefixPair p)

def prefixEven : Nat → (Nat × Nat) → Bool
  | 0, _ => true
  | k + 1, p =>
      (p.2 % 2 == 0) && prefixEven k (prefixPair p)

/-- A single step preserves the affine formula when the slope is even. -/
theorem step_affine_prefix
    (a b q : Nat) (hb : b % 2 = 0) :
    step (a + b * q) =
      step a + prefixSlope a b * q := by
  have parity : (a + b * q) % 2 = a % 2 := by
    rw [Nat.add_mod, Nat.mul_mod, hb]
    simp

  have evenB : b = 2 * (b / 2) := by omega

  have evenProduct : b * q = 2 * ((b / 2) * q) := by
    simpa only [Nat.mul_assoc] using
      congrArg (fun x : Nat => x * q) evenB

  by_cases ha : a % 2 = 0
  · simp only [step, prefixSlope, parity, ha, ite_true]
    rw [evenProduct]
    omega
  · simp only [step, prefixSlope, parity, ha, ite_false,
      Nat.mul_add, Nat.mul_assoc]
    omega

/-- The affine identity holds across a valid parity prefix. -/
theorem iterate_affine_prefix
    (k a b q : Nat)
    (h : prefixEven k (a, b) = true) :
    iterate k (a + b * q) =
      (prefixRun k (a, b)).1 +
      (prefixRun k (a, b)).2 * q := by
  induction k generalizing a b with
  | zero => rfl
  | succ k ih =>
    have checks :
        b % 2 = 0 ∧ prefixEven k (prefixPair (a, b)) = true := by
      simpa [prefixEven] using h
    rw [iterate, step_affine_prefix a b q checks.1, prefixRun]
    exact ih (step a) (prefixSlope a b) checks.2

/-- Every 8q+5 descends in three steps. -/
theorem descent_eight_add_five (q : Nat) :
    iterate 3 (8 * q + 5) < 8 * q + 5 := by
  have h := iterate_affine_prefix 3 5 8 q (by decide)

  have endpoint : prefixRun 3 (5, 8) = (4, 6) := by decide

  rw [endpoint] at h

  rw [show 8 * q + 5 = 5 + 8 * q by omega]
  rw [h]
  omega

end CollatzLab

#print axioms CollatzLab.iterate_affine_prefix
#print axioms CollatzLab.descent_eight_add_five
