# Jacobian Replay

### Historical Preservation and Formal Verification of a Counterexample to the Jacobian Conjecture

**TOTOGT · DM3-lab · AXLE Research Initiative**

---

## Overview

This repository preserves, reproduces and extends the Lean 4 formalization of a counterexample to the Jacobian conjecture announced by Levent Alpöge in collaboration with Claude in July 2026.

The original independent Lean formalization by Pablo Grossi was developed on July 21, 2026, and subsequently documented through Zenodo.

This repository is dedicated to the reproducibility of that formalization, the preservation of its historical source, and the explicit extension of its mathematical conclusions from rational polynomial data to the classical conjecture over the complex numbers.

It is part of a broader research programme investigating mathematical discovery, formal verification, computational reproducibility and the preservation of mathematical knowledge.

## 1. The Mathematical Certificate

Consider the polynomial mapping

\[
F:\mathbb{Q}^3\longrightarrow\mathbb{Q}^3
\]

with components

\[
F_1(x,y,z)=(1+xy)^3z+y^2(1+xy)(4+3xy),
\]

\[
F_2(x,y,z)=y+3x(1+xy)^2z+3xy^2(4+3xy),
\]

\[
F_3(x,y,z)=2x-3x^2y-x^3z.
\]

Its Jacobian determinant is the nonzero constant

\[
\det J_F=-2.
\]

Nevertheless, the three distinct points

\[
p_1=(0,0,-1/4),
\]

\[
p_2=(1,-3/2,13/2),
\]

\[
p_3=(-1,3/2,13/2)
\]

satisfy

\[
F(p_1)=F(p_2)=F(p_3)=(-1/4,0,0).
\]

The historical formalization establishes the constant Jacobian determinant and the failure of injectivity over the rational numbers.

The corresponding complex-field and higher-dimensional statements are addressed separately in the Extension module.

## 2. Historical Formalization

The original Lean source is preserved from the historical repository:

- Repository: https://github.com/TOTOGT/jacobian
- Historical commit: `4cd01e95fd51f73caf836a70f17e6a76b2ccd7b9`
- Original formalization date: July 21, 2026
- Zenodo record: https://doi.org/10.5281/zenodo.21514514

### Source integrity

The preserved historical Lean file has SHA-256:

```
57ab0e67ac5632e9296ca4361b5d6e66106c4bf03cb12ff07b8fd6db8215e79b
```

The source embedded in the Zenodo record differs from the preserved Git source by one blank line. The non-blank source lines are textually equivalent, but the two representations are not byte-identical.

The historical source is retained without proof-script modifications.

## 3. Formal Verification Status

| Component | Status |
|---|---|
| Historical source preservation | Complete |
| Historical Lean compilation | PASS |
| Declaration-specific axiom audit | PASS |
| Historical statement pins | PASS |
| Lean kernel replay | PASS |
| Complex-field extension | Repair pending verification |
| Higher-dimensional extension | Verification pending |
| General `Fin n` formulation | Not yet formalized |
| Cross-toolchain compatibility | Pending |
| Independent kernel implementation | Not yet executed |

### Verified historical declarations

The following four declarations successfully passed the historical CI replay:

| Declaration | Result |
|---|---|
| `jacobian_det_eq_neg_two` | PASS |
| `points_collide` | PASS |
| `points_pairwise_distinct` | PASS |
| `not_injective_despite_constant_jacobian` | PASS |

All four declarations were reported by Lean to depend only on:

```
propext
Classical.choice
Quot.sound
```

No dependency on `sorryAx` or additional axioms was reported for these declarations.

## 4. Reproducibility Record

The first successful historical replay was executed using GitHub Actions.

| Property | Value |
|---|---|
| Workflow | `replay-historical-jacobian` |
| Run ID | `46062538643` |
| Profile | `B-july-v4.32.1` |
| Lean | v4.32.1 |
| Mathlib | `520045ab14e26149ee970e2e617ca04b09bde5d6` |
| Replay commit | `ea73cb5` |
| Historical build | Successful |
| Build jobs | 3,001 |
| Axiom gate | PASS |
| `leanchecker` exit status | 0 |

[View the historical CI run](https://github.com/TOTOGT/jacobian-replay/actions/runs/46062538643)

The downloaded verification receipts were inspected, and the recorded source hash matched the preserved historical source.

The `leanchecker` execution constitutes replay using Lean's kernel. It is not verification by an independently implemented kernel.

The historical verification status is scoped to this particular source, dependency configuration and successful execution.

## 5. Repository Architecture

The repository separates historical preservation from subsequent mathematical development.

### Historical

Contains the preserved original Lean formalization.

### Extension

Contains subsequent work toward:

- Scalar extension from rational coefficients to complex coefficients.
- Preservation of the polynomial Jacobian determinant identity.
- Explicit formal negation of the Jacobian conjecture over the complex numbers in dimension three.
- Extension to higher-dimensional polynomial mappings.
- Coordinate transport to standard finite-dimensional index types.

### Verification infrastructure

The repository includes statement checks, declaration-specific axiom auditing, source-integrity checks, reproducible dependency profiles and GitHub Actions workflows.

The historical and extension modules have separate verification verdicts.

A successful historical build does not imply that the Extension module has been verified.

## 6. Reproduction

### Prerequisites

- Lean 4 and Elan
- Git
- Python 3
- Lake
- GitHub CLI, if triggering CI remotely

### Clone the repository

```bash
git clone https://github.com/TOTOGT/jacobian-replay.git
cd jacobian-replay
```

### Verify package integrity

```bash
shasum -a 256 -c SHA256SUMS
```

### Test the axiom gate

```bash
python3 test_gate.py
```

### Run the historical replay

The GitHub Actions workflow supports multiple dependency profiles.

The first verified configuration is:

```
B-july-v4.32.1
```

From an authenticated GitHub CLI session with appropriate repository permissions:

```bash
gh workflow run replay.yml \
  --ref main \
  -f profiles='["B-july-v4.32.1"]'
```

Inspect the individual workflow steps and downloadable verification receipts.

Do not rely exclusively on the overall workflow badge: the Extension build may fail independently of the historical build.

## 7. Verification Philosophy

This repository follows a strict distinction between:

1. Mathematical discovery.
2. Mathematical statement specification.
3. Formal proof construction.
4. Successful compilation.
5. Declaration-specific axiom verification.
6. Kernel replay.
7. Independent implementation-level verification.
8. Mathematical interpretation and integration.

A theorem compiling successfully does not, by itself, establish that its formal statement faithfully expresses the intended mathematical claim.

Likewise, preserving an original proof artifact is different from constructing a new proof.

The verification infrastructure is designed to make these distinctions explicit, reproducible and auditable.

## 8. Relationship to AXLE and Living Mathematics

Jacobian Replay forms part of the AXLE research initiative and the broader *Living Mathematics* project.

These projects investigate the relationship between mathematical structures, formal proof systems, computational discovery and the long-term preservation of mathematical knowledge.

The repository serves as a case study in the lifecycle of an AI-assisted mathematical discovery:

**Discovery → Formalization → Preservation → Reproduction → Verification → Integration**

The historical artifact and subsequent extensions remain separately attributed and independently auditable.

Related projects:

- AXLE: https://github.com/TOTOGT/AXLE
- Principia Orthogona: https://totogt.github.io/geometry/
- DM3-lab: https://github.com/TOTOGT/DM3-lab

## 9. Attribution

- **Levent Alpöge, in collaboration with Claude:** original counterexample and mathematical discovery.
- **Pablo Grossi:** independent July 2026 Lean formalization, historical preservation, reproducibility infrastructure and subsequent formalization research.
- **Lean and Mathlib contributors:** foundational formal mathematics and verification infrastructure.
- **AI-assisted research tools:** assistance with formalization, proof engineering, source auditing and reproducibility.

This repository does not claim priority for the original mathematical counterexample.

Its contribution concerns independent formalization, historical preservation, reproducible verification and subsequent formal extensions.

## 10. References

1. Alpöge, L. Original counterexample announcement, July 2026.  
   https://x.com/__alpoge__/status/2079028340955197566

2. Grossi, P. Historical Lean formalization, July 2026.  
   https://doi.org/10.5281/zenodo.21514514

3. Historical Lean source.  
   https://github.com/TOTOGT/jacobian

4. Jacobian counterexample reference materials.  
   https://jacobianconjectures.com/note/

5. Lean 4.  
   https://lean-lang.org/

6. Mathlib.  
   https://github.com/leanprover-community/mathlib4

## Research Status

**Historical formalization: formally verified within the documented CI scope.**

**Complex-field and higher-dimensional extensions: work in progress.**

This repository is a living research artifact. Verification claims are updated only when supported by corresponding mathematical statements, source revisions and execution receipts.

---

**TOTOGT · DM3-lab · AXLE**

*Mathematical knowledge should be not only discoverable, but verifiable, reproducible and preservable.*
