import Mathlib

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d →
    (¬ ∃ p k : ℕ, Nat.Prime p ∧ 0 < k ∧ d = p ^ k) →
    ¬ ∃ bases : Fin (d + 1) → Fin d → Fin d → ℂ,
      let innerProduct (b c : Fin (d + 1)) (i j : Fin d) : ℂ :=
        Finset.univ.sum fun r : Fin d => star (bases b i r) * bases c j r
      (∀ (b : Fin (d + 1)) (i j : Fin d),
        innerProduct b b i j = (if i = j then (1 : ℂ) else 0)) ∧
      (∀ (b c : Fin (d + 1)) (i j : Fin d), b ≠ c →
        Complex.normSq (innerProduct b c i j) = (1 : ℝ) / (d : ℝ))
