import Mathlib
import Extension.ComplexBridge

/-!
# Phase 3C (approach B): ¬ JC ℂ (Fin n) for every n ≥ 3, by transporting the WITNESS only

STATUS: **UNTESTED** until a CI run has built it, passed the statement pins and the declaration-specific
axiom gate, and the kernel replay has been recorded.  Extension/ComplexBridge.lean is imported
UNCHANGED (hash enforced in CI).

Method.  For an equivalence e : σ ≃ ρ define transport e F i := rename e.symm (F (e i)).
Only three facts are needed (no inverse-substitution identities, no invariance of JC):
  1. jac (transport e F) = ((jac F).submatrix e e).map (rename e.symm)  (from pderiv_rename);
  2. hence det (jac (transport e F)) = rename e.symm (det (jac F))  (det_submatrix_equiv_self);
  3. evalMap (transport e F) p = fun i => evalMap F (p ∘ e.symm) (e i)  (from eval_rename).
A constant-determinant map with two distinct points of equal image transports to one on σ, and
not_JC_of_witness finishes.  Applied to Fext (Fin m) on Fin 3 ⊕ Fin m and finSumFinEquiv.
-/

open MvPolynomial

noncomputable section

namespace JCExt

section Transport
variable {σ ρ : Type*} [Fintype σ] [DecidableEq σ] [Fintype ρ] [DecidableEq ρ]

/-- Conjugate a polynomial endomorphism of ρ-variables by an equivalence σ ≃ ρ. -/
def transport (e : σ ≃ ρ) (F : ρ → MvPolynomial ρ ℂ) : σ → MvPolynomial σ ℂ :=
  fun i => rename e.symm (F (e i))

theorem jac_transport (e : σ ≃ ρ) (F : ρ → MvPolynomial ρ ℂ) :
    jac (transport e F) = ((jac F).submatrix e e).map (rename (R := ℂ) e.symm) := by
  refine Matrix.ext fun i j => ?_
  simp only [jac, transport, Matrix.of_apply, Matrix.map_apply, Matrix.submatrix_apply]
  have h := pderiv_rename (R := ℂ) e.symm.injective (e j) (F (e i))
  rwa [Equiv.symm_apply_apply] at h

theorem det_jac_transport (e : σ ≃ ρ) (F : ρ → MvPolynomial ρ ℂ) :
    (jac (transport e F)).det = rename (R := ℂ) e.symm (jac F).det := by
  have h : (((jac F).submatrix e e).map (rename (R := ℂ) e.symm)).det
      = rename (R := ℂ) e.symm ((jac F).submatrix e e).det := by
    have h0 := AlgHom.map_det (rename (R := ℂ) e.symm) ((jac F).submatrix e e)
    simpa [AlgHom.mapMatrix_apply] using h0.symm
  rw [jac_transport, h, Matrix.det_submatrix_equiv_self]

theorem evalMap_transport (e : σ ≃ ρ) (F : ρ → MvPolynomial ρ ℂ) (p : σ → ℂ) :
    evalMap (transport e F) p = fun i => evalMap F (p ∘ e.symm) (e i) := by
  funext i
  exact eval_rename e.symm p (F (e i))

/-- Witness transport: a constant-nonzero-determinant map on ρ with a collision of two distinct points
refutes the Jacobian conjecture on any σ ≃ ρ. -/
theorem not_JC_of_equiv_witness (e : σ ≃ ρ) (F : ρ → MvPolynomial ρ ℂ) (c : ℂ) (hc : c ≠ 0)
    (hdet : (jac F).det = C c) (p q : ρ → ℂ) (hpq : p ≠ q)
    (hcol : evalMap F p = evalMap F q) : ¬ JC ℂ σ := by
  refine not_JC_of_witness (transport e F) c hc ?_ (p ∘ e) (q ∘ e) ?_ ?_
  · rw [det_jac_transport, hdet, rename_C]
  · intro h
    apply hpq
    funext x
    have := congrFun h (e.symm x)
    simpa using this
  · have hp : (p ∘ e) ∘ e.symm = p := by funext x; simp
    have hq : (q ∘ e) ∘ e.symm = q := by funext x; simp
    rw [evalMap_transport, evalMap_transport, hp, hq, hcol]

end Transport

/-- **Phase 3C.** The Jacobian conjecture over ℂ is false in every dimension n ≥ 3
(in the formulation JC of Extension/ComplexBridge.lean). -/
theorem not_JC_complex_fin (n : ℕ) (hn : 3 ≤ n) : ¬ JC ℂ (Fin n) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  obtain ⟨hne, hcol⟩ := collision_over_C
  refine not_JC_of_equiv_witness (finSumFinEquiv.symm : Fin (3 + m) ≃ Fin 3 ⊕ Fin m)
    (Fext (Fin m)) (-2) (by norm_num) (det_jac_Fext (Fin m))
    (Sum.elim (fun i => qc (p1 i)) (fun _ => 0))
    (Sum.elim (fun i => qc (p2 i)) (fun _ => 0)) ?_ ?_
  · intro h
    apply hne
    funext i
    simpa using congrFun h (Sum.inl i)
  · rw [evalMap_Fext, evalMap_Fext, hcol]

end JCExt

end
