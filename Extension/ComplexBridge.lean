import Mathlib
import Historical.JacobianCounterexample

/-!
# Extension of the historical certificate: ℚ → ℂ, higher dimensions, and the conjecture itself

STATUS: **UNTESTED**. Never compiled by the author of this file (no Lean toolchain was available).
Do not describe anything here as verified until CI has built it and the axiom gate has passed.
The historical file `Historical/JacobianCounterexample.lean` is imported UNCHANGED.

Contents
1. `jac`, `evalMap`, `JC`: transparent definitions of the Jacobian matrix of a polynomial endomorphism,
   its evaluation map, and the Jacobian conjecture JC(k,σ) (polynomial endomorphism of `k^σ` whose
   Jacobian determinant is a nonzero constant has a two-sided polynomial inverse).
2. A generic lemma: a polynomial inverse forces injectivity of the evaluation map.
3. The bridge ℚ → ℂ: `Fc := map (ℚ→ℂ) ∘ (F1,F2,F3)`; Jacobian determinant `C (-2)` over ℂ obtained from the
   historical `jacobian_det_eq_neg_two` via `pderiv_map` and `RingHom.map_det` (NOT by re-evaluating at points).
4. Collision of three distinct points over ℂ; hence `¬ JC ℂ (Fin 3)`.
5. Stabilization: for every finite type τ, `Fext τ = Fc × id_τ` on index type `Fin 3 ⊕ τ`; block-diagonal
   Jacobian with determinant `C (-2)`; hence `¬ JC ℂ (Fin 3 ⊕ τ)`.

NOT done here: transfer to the index type `Fin n` (n ≥ 3) through an equivalence `Fin n ≃ Fin 3 ⊕ Fin (n-3)`.
`Fin 3 ⊕ τ` with `Fintype.card τ = n - 3` is the same dimension n, but that identification is not formalized.
-/

open MvPolynomial

noncomputable section

namespace JCExt

/-! ### 1. Definitions -/

/-- Jacobian matrix of a polynomial endomorphism `F` (row `i` = partial derivatives of `F i`). -/
def jac {k : Type*} [CommRing k] {σ : Type*} [Fintype σ] [DecidableEq σ]
    (F : σ → MvPolynomial σ k) : Matrix σ σ (MvPolynomial σ k) :=
  Matrix.of fun i j => pderiv j (F i)

/-- The map `k^σ → k^σ` defined by `F`. -/
def evalMap {k : Type*} [CommRing k] {σ : Type*} (F : σ → MvPolynomial σ k) (p : σ → k) : σ → k :=
  fun i => eval p (F i)

/-- The Jacobian conjecture over the field `k` in the variables `σ`: every polynomial endomorphism
whose Jacobian determinant is a nonzero constant has a polynomial two-sided inverse
(`bind₁ G (F i) = X i` is `F ∘ G = id`; `bind₁ F (G i) = X i` is `G ∘ F = id`).
The classical conjecture is the case `k` of characteristic zero (in particular `k = ℂ`). -/
def JC (k : Type*) [Field k] (σ : Type*) [Fintype σ] [DecidableEq σ] : Prop :=
  ∀ F : σ → MvPolynomial σ k,
    (∃ c : k, c ≠ 0 ∧ (jac F).det = C c) →
    ∃ G : σ → MvPolynomial σ k,
      (∀ i, bind₁ G (F i) = X i) ∧ (∀ i, bind₁ F (G i) = X i)

/-! ### 2. Generic lemmas -/

theorem eval_bind₁' {k : Type*} [CommRing k] {σ τ : Type*} (F : σ → MvPolynomial τ k)
    (r : τ → k) (φ : MvPolynomial σ k) :
    eval r (bind₁ F φ) = eval (fun j => eval r (F j)) φ := by
  refine MvPolynomial.induction_on φ (fun a => ?_) (fun p q hp hq => ?_) (fun p j hp => ?_)
  · simp
  · simp [hp, hq]
  · simp [hp]

theorem evalMap_injective_of_inverse {k : Type*} [CommRing k] {σ : Type*}
    (F G : σ → MvPolynomial σ k) (hGF : ∀ i, bind₁ F (G i) = X i) :
    Function.Injective (evalMap F) := by
  intro p q h
  funext i
  have key : ∀ r : σ → k, r i = eval (evalMap F r) (G i) := by
    intro r
    have := congrArg (eval r) (hGF i)
    rw [eval_bind₁', eval_X] at this
    exact this.symm
  calc p i = eval (evalMap F p) (G i) := key p
    _ = eval (evalMap F q) (G i) := by rw [h]
    _ = q i := (key q).symm

/-- A witness (constant nonzero Jacobian determinant + two distinct points with the same image)
refutes `JC k σ`. -/
theorem not_JC_of_witness {k : Type*} [Field k] {σ : Type*} [Fintype σ] [DecidableEq σ]
    (F : σ → MvPolynomial σ k) (c : k) (hc : c ≠ 0) (hdet : (jac F).det = C c)
    (p q : σ → k) (hpq : p ≠ q) (hcol : evalMap F p = evalMap F q) : ¬ JC k σ := by
  intro h
  obtain ⟨G, _, hGF⟩ := h F ⟨c, hc, hdet⟩
  exact hpq (evalMap_injective_of_inverse F G hGF hcol)

theorem eval_map_cast {n : ℕ} (c : ℚ →+* ℂ) (p : Fin n → ℚ) (φ : MvPolynomial (Fin n) ℚ) :
    eval (fun i => c (p i)) (map c φ) = c (eval p φ) := by
  refine MvPolynomial.induction_on φ (fun a => ?_) (fun p' q hp hq => ?_) (fun p' j hp => ?_)
  · simp
  · simp [hp, hq]
  · simp [hp]

/-! ### 3. The ℚ → ℂ bridge -/

/-- The three components over ℚ, as a function on `Fin 3` (taken from the historical file). -/
def Fq : Fin 3 → MvPolynomial (Fin 3) ℚ := ![F1, F2, F3]

/-- Coefficient extension ℚ → ℂ. -/
def qc : ℚ →+* ℂ := Rat.castHom ℂ

/-- The same map over ℂ: coefficient extension of each component. -/
def Fc (i : Fin 3) : MvPolynomial (Fin 3) ℂ := map qc (Fq i)

theorem jacobianMatrix_eq_jac : jacobianMatrix = jac Fq := by
  ext i j
  fin_cases i <;> fin_cases j <;> first | rfl | simp [jac, jacobianMatrix, Fq]

theorem jac_Fc_eq : jac Fc = (map qc).mapMatrix (jac Fq) := by
  ext i j
  simp [jac, Fc, pderiv_map]

/-- Determinant identity over ℂ, derived from the historical polynomial identity over ℚ[x,y,z]
by scalar extension (not by evaluation at points). -/
theorem det_jac_Fc : (jac Fc).det = C (-2 : ℂ) := by
  rw [jac_Fc_eq, ← RingHom.map_det, ← jacobianMatrix_eq_jac, jacobian_det_eq_neg_two, map_C]
  simp

theorem evalMap_Fq_collide :
    evalMap Fq p1 = ![(-1/4 : ℚ), 0, 0] ∧ evalMap Fq p2 = ![(-1/4 : ℚ), 0, 0] ∧
    evalMap Fq p3 = ![(-1/4 : ℚ), 0, 0] := by
  obtain ⟨e1, e2, e3⟩ := points_collide
  simp only [Prod.mk.injEq] at e1 e2 e3
  refine ⟨?_, ?_, ?_⟩
  · funext i; fin_cases i
    · exact e1.1
    · exact e1.2.1
    · exact e1.2.2
  · funext i; fin_cases i
    · exact e2.1
    · exact e2.2.1
    · exact e2.2.2
  · funext i; fin_cases i
    · exact e3.1
    · exact e3.2.1
    · exact e3.2.2

theorem evalMap_Fc (p : Fin 3 → ℚ) :
    evalMap Fc (fun i => qc (p i)) = fun i => qc (evalMap Fq p i) := by
  funext i
  exact eval_map_cast qc p (Fq i)

/-- Three distinct rational points, viewed in ℂ³, with the same image under `Fc`. -/
theorem collision_over_C :
    (fun i => qc (p1 i)) ≠ (fun i => qc (p2 i)) ∧
    evalMap Fc (fun i => qc (p1 i)) = evalMap Fc (fun i => qc (p2 i)) := by
  refine ⟨?_, ?_⟩
  · intro h
    apply points_pairwise_distinct.1
    funext i
    exact qc.injective (congrFun h i)
  · obtain ⟨e1, e2, _⟩ := evalMap_Fq_collide
    rw [evalMap_Fc, evalMap_Fc, e1, e2]

/-- Dimension 3: the Jacobian conjecture over ℂ is false. -/
theorem not_JC_complex_three : ¬ JC ℂ (Fin 3) :=
  not_JC_of_witness Fc (-2) (by norm_num) det_jac_Fc _ _ collision_over_C.1 collision_over_C.2

/-! ### 5. Stabilization: `Fc × id` on `Fin 3 ⊕ τ` -/

section Ext
variable (τ : Type*) [Fintype τ] [DecidableEq τ]

/-- `F × id_τ`. -/
def Fext : Fin 3 ⊕ τ → MvPolynomial (Fin 3 ⊕ τ) ℂ
  | Sum.inl a => rename Sum.inl (Fc a)
  | Sum.inr t => X (Sum.inr t)

theorem pderiv_inr_rename_inl (t : τ) (p : MvPolynomial (Fin 3) ℂ) :
    pderiv (Sum.inr t) (rename (Sum.inl : Fin 3 → Fin 3 ⊕ τ) p) = 0 := by
  apply pderiv_eq_zero_of_notMem_vars
  intro h
  have := MvPolynomial.vars_rename (Sum.inl : Fin 3 → Fin 3 ⊕ τ) p h
  simp at this

theorem jac_Fext :
    jac (Fext τ) = Matrix.fromBlocks ((jac Fc).map (rename (Sum.inl : Fin 3 → Fin 3 ⊕ τ))) 0 0 1 := by
  ext (a | t) (b | s)
  · simp [jac, Fext, pderiv_rename Sum.inl_injective]
  · simp [jac, Fext, pderiv_inr_rename_inl]
  · simp [jac, Fext, pderiv_X]
  · simp [jac, Fext, pderiv_X, Matrix.one_apply, Pi.single_apply]

theorem det_jac_Fext : (jac (Fext τ)).det = C (-2 : ℂ) := by
  have h : ((jac Fc).map (rename (Sum.inl : Fin 3 → Fin 3 ⊕ τ))).det
      = rename (R := ℂ) (Sum.inl : Fin 3 → Fin 3 ⊕ τ) (jac Fc).det := by
    have h0 := AlgHom.map_det (rename (R := ℂ) (Sum.inl : Fin 3 → Fin 3 ⊕ τ)) (jac Fc)
    simpa [AlgHom.mapMatrix_apply] using h0.symm
  rw [jac_Fext, Matrix.det_fromBlocks_zero₂₁, Matrix.det_one, mul_one, h, det_jac_Fc, rename_C]

theorem evalMap_Fext (q : Fin 3 → ℂ) :
    evalMap (Fext τ) (Sum.elim q (fun _ => 0)) = Sum.elim (evalMap Fc q) (fun _ => 0) := by
  funext i
  rcases i with a | t
  · simp [evalMap, Fext, eval_rename]
  · simp [evalMap, Fext]

/-- The Jacobian conjecture over ℂ is false in index type `Fin 3 ⊕ τ`, for every finite `τ`. -/
theorem not_JC_complex_extension : ¬ JC ℂ (Fin 3 ⊕ τ) := by
  obtain ⟨hne, hcol⟩ := collision_over_C
  refine not_JC_of_witness (Fext τ) (-2) (by norm_num) (det_jac_Fext τ)
    (Sum.elim (fun i => qc (p1 i)) (fun _ => 0))
    (Sum.elim (fun i => qc (p2 i)) (fun _ => 0)) ?_ ?_
  · intro h
    apply hne
    funext i
    simpa using congrFun h (Sum.inl i)
  · rw [evalMap_Fext, evalMap_Fext, hcol]

end Ext

end JCExt

end
