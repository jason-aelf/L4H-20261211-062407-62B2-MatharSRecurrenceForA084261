import Mathlib

-- Source definition (eq:sum): a_n = ∑_{k=0}^{⌊n/2⌋} binom(n,2k) k!
def matharA (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.range (n / 2 + 1), Nat.choose n (2 * k) * Nat.factorial k

def wishpool_target_prop : Prop :=
  matharA 0 = 1 ∧ matharA 1 = 1 ∧ matharA 2 = 2 ∧
  ∀ n : ℕ, 3 ≤ n →
    2 * (matharA n : ℤ) - 4 * (matharA (n - 1) : ℤ)
      + (2 - (n : ℤ)) * (matharA (n - 2) : ℤ)
      + ((n : ℤ) - 2) * (matharA (n - 3) : ℤ) = 0
