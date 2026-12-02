# lean-gauge-vortices

Abelian Higgs vortices on the plane, in Lean: the Bogomolny identity, flux quantization, and the energy bound.

Part of Physics in Lean: https://github.com/richardsondx/physics-in-lean

## Scope

- The OpenRSI problem this library states: bench task lean-abelian-higgs-vortices, critical-coupling Abelian Higgs (Ginzburg-Landau) model on the plane.
- Audit, 2 Dec 2026: vortex 0 files in Physlib, 0 in Mathlib. Bogomolny 0 and 0. Taubes 0 and 0.

## What the Lean file proves

- bogomolny_kinetic_identity: the pointwise Bogomolny split of |D1 phi|^2 + |D2 phi|^2.
- bogomolny_magnetic_identity: the critical-coupling split of the magnetic and potential terms.
- flux_quantization: an admissible field has flux = 2 * pi * N.
- energy_bound: every admissible field has E >= 2 * pi * |N|.
- solution_energy: a Bogomolny solution meets the bound with equality.
- summary_uniqueness: two Bogomolny solutions with the same degree have the same energy.

Theorem count: 6 proved theorems, 2 statements.

## What the Lean file states and does not prove

- RadialDegreeOneExists: a smooth radial degree-one vortex exists.
- TaubesStatement: a Bogomolny solution exists for each total degree N.

## How the admissible class works

- AdmissibleField records the four numbers the Bogomolny argument uses: energy, two square integrals, and flux.
- The class also records the two decomposition identities and flux quantization.
- The theorems run on those numbers, inside that stated class.
- GAP.md names the step from a smooth field to those numbers as gap G1.

## What this library does not claim

- It does not solve the OpenRSI bench task.
- It does not prove the existence of any smooth vortex field.
- It does not prove Taubes's theorem at field level.
- Uniqueness here covers degree and energy only. Field-level uniqueness up to gauge is gap G5.

## Check

- Lean toolchain: leanprover/lean4:v4.36.0, against Mathlib v4.36.0.
- Compile lean/GaugeVortices.lean. Exit code 0.
- No sorry, no admit.
- Axioms: propext, Classical.choice, Quot.sound only.

## License

MIT. See LICENSE.
