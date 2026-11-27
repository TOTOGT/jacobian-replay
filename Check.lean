import Historical.JacobianCounterexample
open MvPolynomial

/-! Statement pins: each `example` restates the intended claim and is closed by the historical
theorem. If the historical statement were weakened or altered, these fail to elaborate.
Nothing here edits the historical source. -/

example : jacobianMatrix.det = C (-2 : ℚ) := jacobian_det_eq_neg_two

example :
    (eval p1 F1, eval p1 F2, eval p1 F3) = (-1/4, 0, 0) ∧
    (eval p2 F1, eval p2 F2, eval p2 F3) = (-1/4, 0, 0) ∧
    (eval p3 F1, eval p3 F2, eval p3 F3) = (-1/4, 0, 0) := points_collide

example : p1 ≠ p2 ∧ p1 ≠ p3 ∧ p2 ≠ p3 := points_pairwise_distinct

example : jacobianMatrix.det = C (-2 : ℚ) ∧
    ¬ Function.Injective (fun p : Fin 3 → ℚ => (eval p F1, eval p F2, eval p F3)) :=
  not_injective_despite_constant_jacobian

#print axioms jacobian_det_eq_neg_two
#print axioms points_collide
#print axioms points_pairwise_distinct
#print axioms not_injective_despite_constant_jacobian
