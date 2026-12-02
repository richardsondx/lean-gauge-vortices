# GAP, lean-gauge-vortices

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: A smooth finite-energy field on the plane gives an AdmissibleField record: the two decomposition identities and flux = 2 * pi * N, by integration of the pointwise identity with decay at infinity. Source: Jaffe and Taubes, Vortices and Monopoles (1980), Chapter II. Status: not yet stated in Lean at field level.
- G2: Flux quantization for a smooth finite-energy field: the flux is 2 * pi times an integer, from the winding of the Higgs field at infinity. Source: Jaffe and Taubes, Vortices and Monopoles (1980), Chapter II. Status: held as a class property in this pilot.
- G3: A smooth radial degree-one vortex field exists. Source: Taubes, Arbitrary N-vortex solutions to the first order Ginzburg-Landau equations, Commun. Math. Phys. 72 (1980), Theorem 1, the N = 1 case. Status: stated in Lean as RadialDegreeOneExists in recorded summary form at the level of the summary numbers only, not proved. The field-level content, a smooth radial field, is this gap.
- G4: Taubes's theorem at field level: a smooth solution exists for each finite zero set with multiplicities. Source: Taubes, Commun. Math. Phys. 72 (1980), Theorem 1. Status: stated in Lean in recorded summary form at the level of the summary numbers as TaubesStatement, not proved. The field-level content, a smooth solution field with a named zero set and multiplicities, is this gap.
- G5: Field-level uniqueness: the Taubes solution is unique up to gauge. Source: Taubes, Commun. Math. Phys. 72 (1980), Theorem 1. Status: open in Lean. This pilot proves uniqueness of degree and energy only, and GaugeEquiv compares degree and energy only.
- G6: The first-order Bogomolny equations as PDE statements on the plane in Mathlib form: covariant derivatives of a Higgs field, curvature of a connection, finite-energy decay conditions. Source: open. Mathlib holds no vortex or connection-curvature API for this model today.

## Non-claims

- This library states the bench problem and proves its algebraic first steps.
- It does not solve the bench problem.
