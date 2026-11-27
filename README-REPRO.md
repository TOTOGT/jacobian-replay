# Reproduction package: historical `JacobianCounterexample.lean` (commit 4cd01e9)

**Status: prepared, NOT executed.** No Lean toolchain or Mathlib cache was reachable from the preparing environment, so nothing here claims compilation, kernel acceptance or a clean axiom report. Those claims may be made only after the workflow below has actually run green, and then only about the profile that ran.

## Contents
- `Historical/JacobianCounterexample.lean` — unmodified original (SHA-256 57ab0e67ac5632e9296ca4361b5d6e66106c4bf03cb12ff07b8fd6db8215e79b; git blob 07fd013dc53f3b0718e644580dc8a559f1477535; commit 4cd01e95fd51f73caf836a70f17e6a76b2ccd7b9).
- `Check.lean` — statement pins (each intended claim restated and closed by the historical theorem) plus `#print axioms` for the four theorems.
- `axiom_gate.py` — declaration-specific gate: whitelist {propext, Classical.choice, Quot.sound}; fails on `sorryAx`, any other axiom, any error, or a missing declaration (self-tested on synthetic outputs; this tests the gate, not the Lean).
- `profiles/` — three toolchain/Mathlib pins:
  - **A-repo-pins**: Lean v4.36.0-rc2, Mathlib af6dcfbf23867d9df7ee4835e28567fe509a2677; `lake-manifest.json` verbatim from TOTOGT/jacobian@0c1e3d9 (full transitive pins). Later than the file's July era.
  - **B-july-v4.32.1**: Lean v4.32.1, Mathlib tag v4.32.1 = 520045ab14e26149ee970e2e617ca04b09bde5d6 (era of the first recorded `lean-toolchain`, bcd9fe7, 2026-07-23). No manifest shipped: `lake update` in CI creates it and uploads it as a receipt.
  - **C-replay-runner-4.32.0**: Lean v4.32.0, Mathlib 81a5d257c8e410db227a6665ed08f64fea08e997 (pin recorded by the replay-runner CI).
  Which Lean/Mathlib the author originally used on 2026-07-21 is **not documented**; profiles are candidates, not a reconstruction.
- `.github/workflows/replay.yml` — manual (`workflow_dispatch`) matrix over the three profiles. Not pushed.
- `STATEMENT-AUDIT.md` — what each theorem does and does not say.

## Local reproduction (any machine with elan)
```
mkdir work && cp -r Historical Check.lean work/ && cp profiles/A-repo-pins/* work/ && cd work
echo "57ab0e67ac5632e9296ca4361b5d6e66106c4bf03cb12ff07b8fd6db8215e79b  Historical/JacobianCounterexample.lean" | sha256sum -c -
[ -f lake-manifest.json ] || lake update
lake exe cache get ; lake build Historical
lake env lean Check.lean | tee axioms.txt ; python3 ../axiom_gate.py axioms.txt
lake env leanchecker Historical.JacobianCounterexample
```
Exact-algebra check, independent of Lean: `python3 ../check_jacobian_counterexample.py` (SymPy).

## What a green run would and would not show
Shows: at that profile, the file elaborates, the four theorems are accepted by the kernel (and by `leanchecker`), with the listed axioms, and the statement pins match. Does not show: that the Jacobian conjecture is false as a formal Lean proposition (see STATEMENT-AUDIT §What the file does NOT establish), nor that it compiled in July 2026.
