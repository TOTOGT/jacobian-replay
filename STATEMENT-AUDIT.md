# Statement-fidelity audit of the historical Lean source (4cd01e9) — by reading only; NOT compiled

Source: `Historical/JacobianCounterexample.lean`, SHA-256 `57ab0e67…e79b`, byte-identical to `git show 4cd01e9:JacobianCounterexample.lean`. 70 lines, no `sorry`, no `axiom`, no `native_decide`, no `@[implemented_by]`/`unsafe` (static read).

| Declaration | What it actually says | Conclusion embedded in a hypothesis? | Fidelity verdict (reading) |
|---|---|---|---|
| `F1,F2,F3 : MvPolynomial (Fin 3) ℚ` | Literal definitions of the three components with u=1+xy, matching the printed map F₁=u³z+y²u(4+3xy), F₂=y+3xu²z+3xy²(4+3xy), F₃=2x−3x²y−x³z | n/a (definitions) | Matches the announced map; also re-verified exactly by `../check_jacobian_counterexample.py` (SymPy), independent of Lean. |
| `jacobianMatrix` | 3×3 matrix of `pderiv j Fi`, rows = components, columns = variables | n/a | Correct Jacobian layout (det is transpose-invariant anyway). Built from the same `F1..F3`, not from fresh symbols. |
| `jacobian_det_eq_neg_two` | `jacobianMatrix.det = C (-2 : ℚ)`: the determinant is the constant polynomial −2 | No hypotheses at all | Establishes the intended claim, over ℚ[x,y,z]. A polynomial identity over ℚ transfers to ℂ[x,y,z] by the ring map ℚ→ℂ; that transfer is NOT formalized in this file. |
| `p1,p2,p3 : Fin 3 → ℚ` | (0,0,−1/4), (1,−3/2,13/2), (−1,3/2,13/2) | n/a | Match VT-J2. |
| `points_collide` | `(eval pᵢ F1, eval pᵢ F2, eval pᵢ F3) = (−1/4,0,0)` for i=1,2,3 | No hypotheses | Establishes the intended claim by evaluation. |
| `points_pairwise_distinct` | p1≠p2 ∧ p1≠p3 ∧ p2≠p3 | No hypotheses | Intended claim. Proof distinguishes the points by coordinate 0 (0,1,−1), which is genuinely sufficient. |
| `not_injective_despite_constant_jacobian` | `det = C(−2) ∧ ¬ Injective (p ↦ (eval p F1, eval p F2, eval p F3))` on `Fin 3 → ℚ` | `hinj` is introduced only to derive a contradiction (proof by `intro`), not assumed in the statement | Establishes: constant Jacobian determinant −2 AND non-injectivity of F on ℚ³. |

## What the file does NOT establish (stated plainly)
1. It does not state or negate "the Jacobian conjecture" as a Lean proposition. The conjecture is over ℂ (or any char-0 field), and requires "invertible polynomial inverse"/injectivity for all such maps; this file proves only the specific pieces. The step "non-injective on ℚ³ ⊂ ℂ³ ⇒ counterexample over ℂ ⇒ false for n≥3 via (F,id)" is mathematics outside the file (see VT-J5).
2. Injectivity failure is shown over ℚ (rational points), which suffices since ℚ³ ⊂ ℂ³ and F has rational coefficients; again this embedding is not formalized.
3. Nothing here has been compiled by us. `simp [...]`/`simp only [map_ofNat]`/`Pi.single_*` lemma names were only statically checked against Mathlib source (some could have been renamed between July 2026 and a given pin). A compile failure would be a mechanical-proof failure, not a statement defect; the exact algebra is independently confirmed (EXACT_CHECK).
4. `jacobian_det_eq_neg_two` proof depends on a large `simp`; reproduction at the chosen Mathlib pin is the only way to know it still elaborates (heartbeat options are set in the file).

## Verdict
No weakened statement and no conclusion hidden in hypotheses were found by reading. **No corrected version was created**: no compiler error is known, and repairing proofs blind would create an unverified variant. If CI reports an error at a given profile, a corrected copy is to be made *beside* (never over) the original, with a full `diff -u` recorded. Status stays `FORMALIZED_REPORTED` (named declarations; kernel acceptance not claimed).
