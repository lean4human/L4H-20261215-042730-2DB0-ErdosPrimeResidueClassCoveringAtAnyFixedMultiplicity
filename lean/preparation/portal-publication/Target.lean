import Mathlib

def wishpool_target_prop : Prop := (
∀ r : ℕ, 0 < r →
  ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∃ c : ℕ → ℕ,
    ∀ x ∈ Finset.Icc 1 n,
      r ≤ ((Finset.Icc 2 n).filter (fun p => p.Prime ∧ c p ≡ x [MOD p])).card
)
