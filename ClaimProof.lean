module

public import Mathlib
public import OAI.NumberTheory.ExtendedRiemannHypothesis.FormalConjectures
public import ClaimProof.Papers.arxiv_2609_14471.MainTheorem

@[expose] public section

/-! Discharge the Dirichlet GRH hypothesis of Theorem 1.1 with the OAI proof of
`OAI.NumberTheory.GRH.generalized_riemann_hypothesis`. -/

/-- OAI's primitive-character GRH theorem implies `PaperLib`'s formulation of GRH for every
Dirichlet character, which is the hypothesis used by the ported proof of Theorem 1.1. -/
theorem bridgeGRH : GeneralizedRiemannHypothesis := by
  rw [generalizedRiemannHypothesis_iff_isPrimitive]
  intro N _ χ hχ
  rw [DirichletCharacter.riemannHypothesis_iff]
  intro s hs0 hs1 hL
  refine OAI.NumberTheory.GRH.generalized_riemann_hypothesis N χ hχ s hL ?_
  rintro ⟨m, -, hms⟩
  have hre : s.re = (m : ℝ) := by
    have := congrArg Complex.re hms
    simpa using this.symm
  have h0R : (0 : ℝ) < (m : ℝ) := by rw [← hre]; exact hs0
  have h1R : (m : ℝ) < 1 := by rw [← hre]; exact hs1
  have hm0 : (0 : ℤ) < m := by exact_mod_cast h0R
  have hm1 : m < 1 := by exact_mod_cast h1R
  omega

theorem shifted_primes_sarkozy_bound {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ (N : ℕ), 1 ≤ N → ∀ (A : Finset ℕ),
      (∀ a ∈ A, 1 ≤ a ∧ a ≤ N) →
      (∀ a₁ ∈ A, ∀ a₂ ∈ A, ∀ p : ℕ, p.Prime → (a₁ : ℤ) - a₂ ≠ (p : ℤ) + 1) →
      (A.card : ℝ) ≤ C * (N : ℝ) ^ ((89 / 90 : ℝ) + ε) :=
  Papers.arxiv_2609_14471.shifted_primes_sarkozy_bound_of_grh bridgeGRH hε
