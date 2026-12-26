import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CollatzLab

/-- One ordinary Collatz step. -/
def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

def iterate : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => iterate k (step n)

private def nextSlope (a b : Nat) : Nat :=
  if a % 2 = 0 then b / 2 else 3 * b

private def nextPair (p : Nat × Nat) : Nat × Nat :=
  (step p.1, nextSlope p.1 p.2)

private def affineIter : Nat → (Nat × Nat) → (Nat × Nat)
  | 0, p => p
  | k + 1, p => affineIter k (nextPair p)

-- The slope must be even before each step to keep the parity fixed for all q.
private def evenSlopes : Nat → (Nat × Nat) → Bool
  | 0, _ => true
  | k + 1, p => (p.2 % 2 == 0) && evenSlopes k (nextPair p)

private theorem step_affine (a b q : Nat) (hb : b % 2 = 0) :
    step (a + b * q) = step a + nextSlope a b * q := by
  have parity : (a + b * q) % 2 = a % 2 := by
    rw [Nat.add_mod, Nat.mul_mod, hb]
    simp
  have evenB : b = 2 * (b / 2) := by omega
  have evenProduct : b * q = 2 * ((b / 2) * q) := by
    simpa only [Nat.mul_assoc] using congrArg (fun x : Nat => x * q) evenB
  by_cases ha : a % 2 = 0
  · simp only [step, nextSlope, parity, ha, ite_true]
    rw [evenProduct]
    omega
  · simp only [step, nextSlope, parity, ha, ite_false, Nat.mul_add, Nat.mul_assoc]
    omega

private theorem iterate_affine (k a b q : Nat) (h : evenSlopes k (a, b) = true) :
    iterate k (a + b * q) =
      (affineIter k (a, b)).1 + (affineIter k (a, b)).2 * q := by
  induction k generalizing a b with
  | zero => rfl
  | succ k ih =>
    have checks : b % 2 = 0 ∧ evenSlopes k (nextPair (a, b)) = true := by
      simpa [evenSlopes] using h
    rw [iterate, step_affine a b q checks.1, affineIter]
    exact ih (step a) (nextSlope a b) checks.2

/-- The exact endpoint for the progression represented by the orbit of 27. -/
theorem orbit27_affine (q : Nat) :
    iterate 96 (27 + 2^59 * q) = 23 + 3^37 * q := by
  have h := iterate_affine 96 27 (2^59) q (by decide)
  have endpoint : affineIter 96 (27, 2^59) = (23, 3^37) := by decide
  rw [endpoint] at h
  exact h

theorem orbit27_progression_descends (q : Nat) :
    iterate 96 (27 + 2^59 * q) < 27 + 2^59 * q := by
  rw [orbit27_affine]
  rw [show (3 : Nat)^37 = 450283905890997363 by decide,
      show (2 : Nat)^59 = 576460752303423488 by decide]
  omega

/-- Every natural number congruent to 27 modulo 2^59 descends at step 96. -/
theorem descent_residue_27 (n : Nat) (h : n % 2^59 = 27) :
    iterate 96 n < n := by
  have decompose := Nat.mod_add_div n (2^59)
  rw [h] at decompose
  have descent := orbit27_progression_descends (n / 2^59)
  rw [decompose] at descent
  exact descent

/-- Three ordinary steps send 4k+1 to 3k+1. -/
theorem iterate_three_four_mul_add_one (k : Nat) :
    iterate 3 (4 * k + 1) = 3 * k + 1 := by
  have h₁ : step (4 * k + 1) = 12 * k + 4 := by
    unfold step
    split <;> omega
  have h₂ : step (12 * k + 4) = 6 * k + 2 := by
    unfold step
    split <;> omega
  have h₃ : step (6 * k + 2) = 3 * k + 1 := by
    unfold step
    split <;> omega
  change step (step (step (4 * k + 1))) = 3 * k + 1
  rw [h₁, h₂, h₃]

/-- Every number of the form 4k+1 with k positive descends in three steps. -/
theorem descent_four_mul_add_one (k : Nat) (hk : 0 < k) :
    iterate 3 (4 * k + 1) < 4 * k + 1 := by
  rw [iterate_three_four_mul_add_one]
  omega

#print axioms CollatzLab.descent_four_mul_add_one

end CollatzLab

#print axioms CollatzLab.descent_residue_27
