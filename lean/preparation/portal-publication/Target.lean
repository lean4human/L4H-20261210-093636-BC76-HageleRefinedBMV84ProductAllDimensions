import Mathlib

/-- Enumerate the words with specified counts of the two letters. -/
def hagele84ProductWords : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (hagele84ProductWords 0 b).map (false :: ·)
  | a + 1, 0 => (hagele84ProductWords a 0).map (true :: ·)
  | a + 1, b + 1 =>
      (hagele84ProductWords a (b + 1)).map (true :: ·) ++
        (hagele84ProductWords (a + 1) b).map (false :: ·)

/-- Evaluate the word, with true representing the first matrix. -/
noncomputable def hagele84ProductEval {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * hagele84ProductEval A B w
  | false :: w => B * hagele84ProductEval A B w

/-- Hägele's product comparison at (8,4), with the denominator 495 cleared. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (A B : Matrix (Fin d) (Fin d) ℂ),
    0 < d → A.PosSemidef → B.PosSemidef →
      495 * (Matrix.trace ((A ^ 2 * B) ^ 4)).re ≤
        ((hagele84ProductWords 8 4).map fun w =>
          (Matrix.trace (hagele84ProductEval A B w)).re).sum
