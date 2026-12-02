import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# lean-gauge-vortices, Tier 1 pilot

This library states the OpenRSI bench task `lean-abelian-higgs-vortices`
in Lean and proves its first steps.

The task asks for six statements about the critical-coupling Abelian
Higgs (Ginzburg-Landau) model on the plane:
1. The local Bogomolny square identity.
2. Flux quantization, flux = 2 * pi * N.
3. The energy bound E >= 2 * pi * |N|.
4. Equality in the bound exactly for the first-order vortex equations.
5. Existence of a smooth radial degree-one vortex.
6. Taubes's theorem: any finite set of zeros with multiplicities is
   realized by a solution, unique up to gauge.

This file proves statements 1 and 3 and the summary form of
statement 4. Statement 2 is not proved here: flux quantization is
held as a class property in `AdmissibleField`, and the theorem
`flux_quantization` returns that property. This file states
statements 5 and 6 in recorded summary form only.
It does not prove statements 5 or 6. GAP.md names each gap.

## How the admissible class works

A smooth finite-energy field on the plane has four numbers that the
Bogomolny argument uses: its energy, its two square integrals, and
its flux. `AdmissibleField` records those four numbers and the two
decomposition identities that the pointwise Bogomolny identity gives
after integration. The extraction of those numbers from a smooth
field, and the integration step, are GAP item G1. The theorems here
run on the recorded numbers. They are exact. Their scope is the
admissible class, and the README says so.

Conventions: critical coupling, so the potential term is
(1/8) * (1 - |phi|^2)^2. The magnetic field is B. The Higgs modulus
squared is s = |phi|^2. The degree is the integer N.
-/

namespace GaugeVortices

/-- Statement 1, kinetic part. The pointwise Bogomolny identity for
the covariant derivatives. Write D1 phi = (a, b) and D2 phi = (c, d)
as pairs of reals. Then |D1 phi|^2 + |D2 phi|^2 splits into the
Bogomolny square |(D1 + i D2) phi|^2 and the Jacobian term
2 * (a * d - b * c). -/
theorem bogomolny_kinetic_identity (a b c d : ℝ) :
    a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2
      = (a - d) ^ 2 + (b + c) ^ 2 + 2 * (a * d - b * c) := by
  ring

/-- Statement 1, magnetic part. At critical coupling the magnetic
energy and the potential split into a square and the cross term
B * (1 - s) / 2. Here s = |phi|^2. -/
theorem bogomolny_magnetic_identity (B s : ℝ) :
    (1 / 2) * B ^ 2 + (1 / 2) * ((1 - s) / 2) ^ 2
      = (1 / 2) * (B - (1 - s) / 2) ^ 2 + B * (1 - s) / 2 := by
  ring

/-- The summary data of one smooth finite-energy field on the plane,
at critical coupling. The two square parts are the integrals of the
two Bogomolny squares. Each one is nonnegative. The two decomposition
identities come from the pointwise identity after integration, with
the Jacobian terms adding up to the flux. That step is GAP item G1. -/
structure AdmissibleField where
  /-- The total energy E. -/
  energy : ℝ
  /-- Integral of the plus Bogomolny squares. -/
  squarePlus : ℝ
  /-- Integral of the minus Bogomolny squares. -/
  squareMinus : ℝ
  squarePlus_nonneg : 0 ≤ squarePlus
  squareMinus_nonneg : 0 ≤ squareMinus
  /-- The total magnetic flux. -/
  flux : ℝ
  /-- The degree, or vortex number, N. -/
  degree : ℤ
  /-- Statement 2 as a class property: the flux is 2 * pi * N. -/
  flux_quantized : flux = 2 * Real.pi * (degree : ℝ)
  /-- Energy splits as the plus squares plus the flux. -/
  decomp_plus : energy = squarePlus + flux
  /-- Energy splits as the minus squares minus the flux. -/
  decomp_minus : energy = squareMinus - flux

/-- Statement 2, flux quantization, as a class property. An
admissible field has flux = 2 * pi * N with N an integer. This
theorem returns the `flux_quantized` property held in
`AdmissibleField`; it does not prove flux quantization for a
smooth field. That field-level step is GAP item G2. -/
theorem flux_quantization (f : AdmissibleField) :
    f.flux = 2 * Real.pi * (f.degree : ℝ) :=
  f.flux_quantized

/-- Statement 3, the energy bound. Every admissible field has
E >= 2 * pi * |N|. -/
theorem energy_bound (f : AdmissibleField) :
    2 * Real.pi * |(f.degree : ℝ)| ≤ f.energy := by
  have hplus : f.energy = f.squarePlus + 2 * Real.pi * (f.degree : ℝ) := by
    rw [f.decomp_plus, f.flux_quantized]
  have hminus : f.energy = f.squareMinus - 2 * Real.pi * (f.degree : ℝ) := by
    rw [f.decomp_minus, f.flux_quantized]
  rcases le_total 0 (f.degree : ℝ) with h | h
  · have habs : |(f.degree : ℝ)| = (f.degree : ℝ) := abs_of_nonneg h
    rw [habs]
    linarith [f.squarePlus_nonneg]
  · have habs : |(f.degree : ℝ)| = -(f.degree : ℝ) := abs_of_nonpos h
    have h2 : 2 * Real.pi * (-(f.degree : ℝ)) = -(2 * Real.pi * (f.degree : ℝ)) := by
      ring
    rw [habs, h2]
    linarith [f.squareMinus_nonneg]

/-- A field solves the first-order Bogomolny equations at the level
of summary data when the square part for its sign vanishes. -/
def IsBogomolnySolution (f : AdmissibleField) : Prop :=
  (0 ≤ (f.degree : ℝ) ∧ f.squarePlus = 0)
    ∨ ((f.degree : ℝ) ≤ 0 ∧ f.squareMinus = 0)

/-- Statement 4, summary form. A Bogomolny solution meets the energy
bound with equality: E = 2 * pi * |N|. -/
theorem solution_energy (f : AdmissibleField) (hf : IsBogomolnySolution f) :
    f.energy = 2 * Real.pi * |(f.degree : ℝ)| := by
  rcases hf with ⟨hdeg, hsq⟩ | ⟨hdeg, hsq⟩
  · have h1 : f.energy = f.squarePlus + 2 * Real.pi * (f.degree : ℝ) := by
      rw [f.decomp_plus, f.flux_quantized]
    have habs : |(f.degree : ℝ)| = (f.degree : ℝ) := abs_of_nonneg hdeg
    rw [habs, h1, hsq]
    ring
  · have h1 : f.energy = f.squareMinus - 2 * Real.pi * (f.degree : ℝ) := by
      rw [f.decomp_minus, f.flux_quantized]
    have habs : |(f.degree : ℝ)| = -(f.degree : ℝ) := abs_of_nonpos hdeg
    rw [habs, h1, hsq]
    ring

/-- Gauge equivalence at the level of summary data. `GaugeEquiv`
compares degree and energy only: it checks `f.degree = g.degree`
and `f.energy = g.energy`, and nothing else. It does not compare
fields, zero sets, or gauge transformations. Field-level gauge
equivalence is GAP item G5. -/
def GaugeEquiv (f g : AdmissibleField) : Prop :=
  f.degree = g.degree ∧ f.energy = g.energy

/-- Statement 6, uniqueness half, in recorded summary form at
the level of summary data. Two Bogomolny solutions with the same
degree have the same energy. Here `GaugeEquiv` compares degree
and energy only, so this theorem says nothing about uniqueness
up to gauge for a given zero set. Field-level uniqueness up to
gauge is GAP item G5. The existence half is `TaubesStatement`
below. It is a statement in this file, not a proof. -/
theorem summary_uniqueness (f g : AdmissibleField)
    (hf : IsBogomolnySolution f) (hg : IsBogomolnySolution g)
    (hdeg : f.degree = g.degree) : GaugeEquiv f g := by
  have ef := solution_energy f hf
  have eg := solution_energy g hg
  exact ⟨hdeg, by rw [ef, eg, hdeg]⟩

/-- Statement 5, recorded summary form, as a statement only. At
the level of the summary numbers, this asks for a record in the
admissible class with degree 1 and a vanishing square part. This
is a recorded summary form at the level of the summary numbers,
not a statement about a smooth radial field. The field-level
content, a smooth radial degree-one vortex field, is the gap
named in GAP item G3. This file does not prove this statement. -/
def RadialDegreeOneExists : Prop :=
  ∃ f : AdmissibleField, f.degree = 1 ∧ IsBogomolnySolution f

/-- Statement 6, existence half, recorded summary form, as a
statement only. At the level of the summary numbers, for each
total degree N, counted as a zero-set count, this asks for a
record in the admissible class with degree N and a vanishing
square part. This is a recorded summary form at the level of
the summary numbers, not a statement about a solution field.
This file does not prove this statement. Taubes proved the
field-level form in 1980. The field-level content, a smooth
solution field with a named zero set and multiplicities, is
the gap named in GAP item G4. -/
def TaubesStatement : Prop :=
  ∀ N : ℕ, ∃ f : AdmissibleField, f.degree = (N : ℤ) ∧ IsBogomolnySolution f

end GaugeVortices

#print axioms GaugeVortices.bogomolny_kinetic_identity
#print axioms GaugeVortices.bogomolny_magnetic_identity
#print axioms GaugeVortices.flux_quantization
#print axioms GaugeVortices.energy_bound
#print axioms GaugeVortices.solution_energy
#print axioms GaugeVortices.summary_uniqueness
