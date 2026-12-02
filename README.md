# lean-gauge-vortices

[![Lean](https://github.com/richardsondx/lean-gauge-vortices/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-gauge-vortices/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Abelian Higgs vortices on the plane, in Lean: the Bogomolny identity, flux quantization, and the energy bound. The library states the bench task lean-abelian-higgs-vortices, the critical-coupling Abelian Higgs (Ginzburg-Landau) model on the plane. It proves the Bogomolny identities and the energy bound E >= 2 * pi * |N| on a recorded admissible class. Flux quantization is a class property held in AdmissibleField, and the theorem returns it. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problem at the level of a recorded admissible class. The PDE floor for this topic sits in lean-geometry-pde. This pilot does not import it. GAP.md item G1 names the step. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: vortex 0 files in Physlib, 0 in Mathlib. Bogomolny 0 and 0. Taubes 0 and 0.

## What Lean has checked

Six named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `bogomolny_kinetic_identity` in [lean/GaugeVortices.lean](lean/GaugeVortices.lean): the pointwise Bogomolny split of |D1 phi|^2 + |D2 phi|^2.
- `bogomolny_magnetic_identity` in [lean/GaugeVortices.lean](lean/GaugeVortices.lean): the critical-coupling split of the magnetic and potential terms.
- `flux_quantization` in [lean/GaugeVortices.lean](lean/GaugeVortices.lean): an admissible field has flux = 2 * pi * N. This theorem returns the class property held in AdmissibleField.
- `energy_bound` in [lean/GaugeVortices.lean](lean/GaugeVortices.lean): every admissible field has E >= 2 * pi * |N|.
- `solution_energy` in [lean/GaugeVortices.lean](lean/GaugeVortices.lean): a Bogomolny solution meets the bound with equality.
- `summary_uniqueness` in [lean/GaugeVortices.lean](lean/GaugeVortices.lean): two Bogomolny solutions with the same degree have the same energy. GaugeEquiv compares degree and energy only.

Two statements sit in the same file, stated and not proved:

- `RadialDegreeOneExists`: in recorded summary form at the level of the summary numbers, a record with degree 1 and a vanishing square part. The field-level content, a smooth radial degree-one vortex field, is gap G3.
- `TaubesStatement`: in recorded summary form at the level of the summary numbers, a record exists for each total degree N, counted as a zero-set count. The field-level content, a smooth solution field with a named zero set and multiplicities, is gap G4.

Lean exits 0, no sorry, no admit.

## What this project covers

- The admissible class: energy, two square integrals, and flux, with the two decomposition identities and flux quantization recorded.
- The Bogomolny kinetic and magnetic identities.
- Flux quantization, held as a class property in AdmissibleField and returned by the theorem.
- The energy bound, and the equality case for Bogomolny solutions.
- Degree and energy uniqueness at summary level. GaugeEquiv compares degree and energy only.
- Lean statements, in recorded summary form at the level of the summary numbers, of radial existence and the Taubes theorem. The field-level content is gaps G3 and G4.

## What this project does not claim

- It does not solve the OpenRSI bench task.
- It does not prove the existence of any smooth vortex field.
- It does not prove Taubes's theorem at field level.
- Uniqueness here covers degree and energy only. GaugeEquiv compares degree and energy only. Field-level uniqueness up to gauge is gap G5.
- The step from a smooth field to the recorded admissible numbers is gap G1.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build GaugeVortices
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/GaugeVortices.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds no vortex file, no Bogomolny file, and no Taubes file. Mathlib holds none either. The Higgs hits in Physlib are the particle Higgs, not plane vortices. Our own floor library lean-geometry-pde holds the Sobolev suite, the PDE floor under this topic. The audit is in the expansion run workspace, file evidence/audit-u1.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-gauge-vortices,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-gauge-vortices: Abelian Higgs vortices in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-gauge-vortices}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
