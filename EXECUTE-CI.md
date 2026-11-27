# Executing the Jacobian CI (nothing has been pushed or run by the preparer)

1. Extract the package. It is the **root of the repository**: `.github/workflows/replay.yml` is already at its actual path.
2. Create a repository you own (private is fine) and a verification branch.
3. Push. Trigger the workflow manually with the historically closest profile first (B: Lean v4.32.1 / Mathlib v4.32.1).
4. Download the receipts. Do not claim anything until the run is green and you have read `axioms.txt`.

See the commands in the preparer's final message; the same commands are in `README-REPRO.md` (local run) and below the repository root.
Acceptance for the historical source (profile B or any profile you label): step "Build historical module" green; "Statement pins + axiom report" green; "Axiom gate" PASS for the four named theorems; `source.sha256` = 57ab0e67ac5632e9296ca4361b5d6e66106c4bf03cb12ff07b8fd6db8215e79b; `leanchecker` outcome recorded (success or failure, both are data). The Extension step is separate and may fail without affecting the historical verdict.
