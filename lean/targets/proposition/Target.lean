import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 < n →
    ((Odd n ∧ Nat.Prime n ∧ ¬ Nat.Prime (n + 2)) ↔
      (∀ p : ℕ, Nat.Prime p →
        ¬ (n < p ∧ p < n + (Nat.divisors n).card ^ 2)))
