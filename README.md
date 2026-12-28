# An explicit power-saving bound for Sárközy's Theorem on shifted primes, unconditional

**Paper.** Qijun (Davey) Gu and Minh Quang Nguyên, *An explicit power-saving bound for
Sárközy's Theorem on shifted primes, assuming GRH*, arXiv:2609.14471v2 (2026), CC BY 4.0.

**Theorem formalized.** Theorem 1.1 of the paper (`shifted_primes_sarkozy_bound`). For every
real `ε > 0` there exists `C > 0` such that for every `N ≥ 1` and every `A ⊆ {1, …, N}`, if no
two elements of `A` differ by `p + 1` with `p` prime, then
`|A| ≤ C * N^(89/90 + ε)`. The statement is the paper's full Theorem 1.1, with no extra
hypotheses and no weakening.

**How the hypothesis is discharged.** The conditional proof is ported from the formalization
in `google-deepmind/formal-papers-2026` at commit
`f9d1bd914e884d4f49573abc7aa3f2ba82fec413`, directory `arxiv/2609.14471`
(`Papers.arxiv_2609_14471.shifted_primes_sarkozy_bound_of_grh`). Its hypothesis
`GeneralizedRiemannHypothesis` (Dirichlet GRH for every complex character) is proved in
`ClaimProof.lean` by `bridgeGRH` from the OAI theorem
`OAI.NumberTheory.GRH.generalized_riemann_hypothesis` in
`OAI.NumberTheory.ExtendedRiemannHypothesis.FormalConjectures`: GRH for primitive characters
implies GRH for all characters via `generalizedRiemannHypothesis_iff_isPrimitive`, and in the
open critical strip a zero cannot be one of the trivial zeros (non-positive integers). No
axioms beyond `propext`, `Quot.sound` and `Classical.choice` are used.

**Vendored formalization.** The `Papers.arxiv_2609_14471` modules and the transitive closure
of `PaperLib` and `TauCeti` are vendored under `ClaimProof/` with imports rewritten to
`ClaimProof.*`. Licences and notices are kept: `LICENSE-formal-papers-2026` (Apache 2.0),
`LICENSE-formal-papers` (Apache 2.0, `google-deepmind/formal-papers` at commit
`73c76b4ba5589d4214cc55baeacc7d3984d29c86`), `LICENSE-TauCeti` (Apache 2.0,
`TauCetiProject/TauCeti` at commit `d91980bdc255e6e50506be147ad9bcb88eb9fcc0`), with the
corresponding `NOTICE-*` files.

**Notes on the upstream formalization.** The package README documents five discrepancies in
`conditional_paper_v4.tex` (a missing `+ X` in Lemma A.2, a lower-cutoff boundary term in
Lemma 5.1, boundary intervals in Lemma 5.2, a constant factor in the local Euler factor bound
of Proposition 5.1, and the `q_3^ε` versus `q^ε` factor in Proposition 6.4), each with an
explicit counterexample and a repaired bound in the package. The repaired bounds are the ones
carried through the ported proof; they preserve the paper's final Theorem 1.1 bound.

## Provenance

The conditional argument is ported from https://github.com/google-deepmind/formal-papers-2026 at commit f9d1bd914e884d4f49573abc7aa3f2ba82fec413. The conditional proof is taken from the directory arxiv/2609.14471 (theorem shifted_primes_sarkozy_bound_of_grh). Its supporting libraries are also vendored: 29 PaperLib files from google-deepmind/formal-papers at commit 73c76b4ba5589d4214cc55baeacc7d3984d29c86 and 396 TauCeti files from TauCetiProject/TauCeti at commit d91980bdc255e6e50506be147ad9bcb88eb9fcc0. All three are under Apache License 2.0. Comparing every vendored Lean file with those commits, ignoring module headers, imports, set_option lines, indentation and blank lines, all 20 paper files, all 396 TauCeti files and 28 of the 29 PaperLib files are unchanged; PaperLib/NumberTheory/Sieve/Kloosterman.lean has one proof step rewritten. Two source files, DirichletGRHBounds.lean and CoeffErrTwoCounterexample.lean, were not taken. The new part is ClaimProof.lean, which derives the GRH hypothesis from the theorem OAI.NumberTheory.GRH.generalized_riemann_hypothesis in the dependency. Its licence and notices are in `ClaimProof/`.
