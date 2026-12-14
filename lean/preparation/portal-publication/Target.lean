import Mathlib

def wishpool_target_prop : Prop :=
  let binomial (upper lower : ℤ) : ℚ :=
    if lower < 0 then
      0
    else
      Finset.prod (Finset.range lower.toNat) (fun h => (upper : ℚ) - (h : ℚ)) /
        (Nat.factorial lower.toNat : ℚ)
  let shiftedDeterminant (alpha beta gamma delta : ℤ) (n : ℕ) : ℚ :=
    Matrix.det (Matrix.of fun (i j : Fin n) =>
      let row : ℤ := (i.val : ℤ)
      let column : ℤ := (j.val : ℤ)
      (3 : ℚ) ^ (row + beta) * binomial (row + 3 * column + gamma) (3 * column + alpha) +
        binomial (-row + 3 * column + delta) (3 * column + alpha))
  let risingFactorial (a : ℚ) (k : ℕ) : ℚ :=
    Finset.prod (Finset.range k) (fun h => a + (h : ℚ))
  let xi (x : ℕ) : ℚ :=
    Finset.prod (Finset.Icc 2 x) (fun i =>
      (3 * (Nat.factorial (i - 1) : ℚ) * (Nat.factorial (4 * i - 4) : ℚ) *
        (Nat.factorial (4 * i - 3) : ℚ)) /
        (2 * (Nat.factorial (3 * i - 3) : ℚ) ^ (2 : ℕ) *
          (Nat.factorial (3 * i - 2) : ℚ)))
  let muZero (x : ℕ) : ℚ := if 3 ∣ x then 2 else 1
  ∀ x n : ℕ, 1 ≤ n → x ≤ n →
    shiftedDeterminant 2 (x : ℤ) (2 - (x : ℤ)) (2 - 3 * (x : ℤ)) n =
      (muZero x / (n : ℚ)) * xi x * (-1 : ℚ) ^ ((x + 1) / 3) *
        Finset.prod (Finset.Icc 2 n) (fun i =>
          ((2 : ℚ) ^ ((i : ℤ) - 3) * (Nat.factorial (4 * i) : ℚ)) /
            (9 * (Nat.factorial (3 * i - 1) : ℚ) *
              risingFactorial (((i : ℚ) - 1) / 3) (i + 1)))
