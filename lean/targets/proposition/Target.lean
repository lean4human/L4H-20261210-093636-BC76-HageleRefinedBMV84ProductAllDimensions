import Mathlib

/- Enumerate each ordered word once. The first letter is true. -/
def hageleBMVWords : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (hageleBMVWords 0 b).map (false :: ·)
  | a + 1, 0 => (hageleBMVWords a 0).map (true :: ·)
  | a + 1, b + 1 =>
      (hageleBMVWords a (b + 1)).map (true :: ·) ++
        (hageleBMVWords (a + 1) b).map (false :: ·)

/-- Evaluate a word from left to right, with the identity for the empty word. -/
noncomputable def hageleBMVEval {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * hageleBMVEval A B w
  | false :: w => B * hageleBMVEval A B w

/-- The sum of the real traces of the words with n copies of A and m copies of B. -/
noncomputable def hageleBMVTraceSum {d : ℕ}
    (n m : ℕ) (A B : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  ((hageleBMVWords n m).map fun w =>
    (Matrix.trace (hageleBMVEval A B w)).re).sum

/-- Spectral evaluation of x ↦ x^r in the indicated orthonormal eigenbasis. -/
noncomputable def hageleBMVSpectralPow {d : ℕ}
    (U : Matrix (Fin d) (Fin d) ℂ) (a : Fin d → ℝ) (r : ℝ) :
    Matrix (Fin d) (Fin d) ℂ :=
  U * Matrix.diagonal (fun i => Complex.ofReal (Real.rpow (a i) r)) *
    Matrix.conjTranspose U

open scoped ComplexOrder in
/-- Hägele's product trace comparison E_{n,m} for all admissible parameters. -/
def wishpool_target_prop : Prop :=
  ∀ (d n m : ℕ) (A B U : Matrix (Fin d) (Fin d) ℂ) (a : Fin d → ℝ),
    0 < d → 0 < m → A.PosSemidef → B.PosSemidef →
    (∀ i, 0 ≤ a i) →
    U * Matrix.conjTranspose U = 1 →
    Matrix.conjTranspose U * U = 1 →
    A = U * Matrix.diagonal (fun i => Complex.ofReal (a i)) *
      Matrix.conjTranspose U →
    (Nat.choose (n + m) m : ℝ) *
      (Matrix.trace ((hageleBMVSpectralPow U a ((n : ℝ) / (m : ℝ)) * B) ^ m)).re ≤
        hageleBMVTraceSum n m A B
