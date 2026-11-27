import Extension.ComplexBridge
-- UNTESTED. Statement pins for the extension module; fails to elaborate if statements drift.
open JCExt
example : ¬ JC ℂ (Fin 3) := not_JC_complex_three
example (τ : Type) [Fintype τ] [DecidableEq τ] : ¬ JC ℂ (Fin 3 ⊕ τ) := not_JC_complex_extension τ
example : (jac Fc).det = MvPolynomial.C (-2 : ℂ) := det_jac_Fc
#print axioms JCExt.det_jac_Fc
#print axioms JCExt.not_JC_complex_three
#print axioms JCExt.not_JC_complex_extension
