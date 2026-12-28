module

public import Mathlib

@[expose] public section

/-! Statement of record (Palomar's Challenge): the paper's theorem WITHOUT its RH/GRH/ERH hypothesis.
Theorem 1.1 of Gu and Nguyên, *An explicit power-saving bound for Sárközy's Theorem on shifted
primes, assuming GRH* (arXiv:2609.14471): for every ε > 0 there is C > 0 such that any
A ⊆ {1, …, N} with no two elements differing by p + 1 (p prime) has |A| ≤ C N^(89/90 + ε). -/
theorem shifted_primes_sarkozy_bound {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ (N : ℕ), 1 ≤ N → ∀ (A : Finset ℕ),
      (∀ a ∈ A, 1 ≤ a ∧ a ≤ N) →
      (∀ a₁ ∈ A, ∀ a₂ ∈ A, ∀ p : ℕ, p.Prime → (a₁ : ℤ) - a₂ ≠ (p : ℤ) + 1) →
      (A.card : ℝ) ≤ C * (N : ℝ) ^ ((89 / 90 : ℝ) + ε) := by
  sorry
