# Fidelity audit of `Extension/ComplexBridge.lean` (UNTESTED; by reading only)

## Does `JC k σ` state the classical Jacobian conjecture?
`JC k σ := ∀ F : σ → MvPolynomial σ k, (∃ c : k, c ≠ 0 ∧ (jac F).det = C c) → ∃ G, (∀ i, bind₁ G (F i) = X i) ∧ (∀ i, bind₁ F (G i) = X i)`.
- "Polynomial map k^n→k^n": a tuple of polynomials in n variables (formal, not a function) ✓.
- "Jacobian determinant is a nonzero constant": `det (pderiv j (F i)) = C c`, `c ≠ 0` ✓ (stated transparently; no `IsUnit` shortcut).
- "Invertible with polynomial inverse": a tuple `G` with F∘G = id and G∘F = id as substitutions (`bind₁`) ✓. (`bind₁ G (F i)` substitutes `G j` for `X j` in `F i`, i.e. `F ∘ G`.)
- The classical statement is for `k` of characteristic 0 (`k = ℂ` here). The definition is stated for any field `k`; it is only used at `ℂ`, and no `CharZero` hypothesis is needed for the negation, so nothing is weakened.
- Index type: `σ` finite, `n = |σ|`.

## What the negations actually prove (if CI is green)
1. `not_JC_complex_three : ¬ JC ℂ (Fin 3)` — the classical conjecture for n = 3 over ℂ is refuted, with the witness map `Fc` obtained from the historical ℚ-polynomials by coefficient extension, the Jacobian determinant `C (-2)` obtained from the historical polynomial identity `jacobian_det_eq_neg_two` via `pderiv_map` and `RingHom.map_det` (the bridge is a polynomial-identity transfer, not pointwise evaluation), and three collision points transported along the injective ring map ℚ→ℂ.
2. `not_JC_complex_extension τ : ¬ JC ℂ (Fin 3 ⊕ τ)` for every finite type τ with `DecidableEq` — the stabilized map `Fc × id_τ` has block-diagonal Jacobian with determinant `C (-2)` and still collides. This covers dimension `3 + |τ|`.

## Gaps (stated plainly)
- **`Fin n` is not covered.** The theorems are about the index types `Fin 3` and `Fin 3 ⊕ τ`. The statement "JC fails in `Fin n` for all n ≥ 3" needs an index-equivalence invariance lemma (`σ ≃ σ'` ⇒ `JC k σ ↔ JC k σ'`, via `rename` and a reindexed determinant) that is NOT formalized. Mathematically it is routine; formally it is open work.
- Over ℂ only; no statement about other fields.
- Nothing here connects to the Dixmier or Poisson conjectures.
- The module proves nothing about the discovery's novelty or attribution.

## Risk list for the first compile (where fixes are most likely)
`jacobianMatrix_eq_jac` (`fin_cases` + `rfl`), `jac_Fc_eq` (`simp` closing a `mapMatrix` entry), `evalMap_Fq_collide` (`exact` through `Matrix.vecCons` unfolding), `jac_Fext` (four `ext` cases; `Pi.single_apply` orientation), `det_jac_Fext` (`AlgHom.mapMatrix_apply` simp set), `pderiv_inr_rename_inl` (`vars_rename` form), induction-principle argument order in `eval_bind₁'` and `eval_map_cast`. Names were checked by reading Mathlib at v4.32.1 (`pderiv_map`, `pderiv_rename`, `pderiv_X`, `pderiv_eq_zero_of_notMem_vars`, `vars_rename`, `Matrix.det_fromBlocks_zero₂₁`, `RingHom.map_det`, `AlgHom.map_det`, `eval_map`, `eval_rename`, `bind₁_X_right`, `bind₁_C_right`), not by compiling. Profile A's Mathlib is later and names may have moved there.
