import Phase3C.FinN
-- Statement pins for Phase 3C. Fails to elaborate if the statement drifts.
open JCExt
example (n : ℕ) (hn : 3 ≤ n) : ¬ JC ℂ (Fin n) := not_JC_complex_fin n hn
#check @not_JC_complex_fin
#print axioms JCExt.not_JC_complex_fin
#print axioms JCExt.not_JC_of_equiv_witness
#print axioms JCExt.det_jac_transport
