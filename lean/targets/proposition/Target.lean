import Mathlib

open Matrix
open scoped Kronecker ComplexOrder Matrix.Norms.L2Operator

abbrev GwozdzJakobczykQubit := Matrix (Fin 2) (Fin 2) ℂ
abbrev GwozdzJakobczykTwoQubit := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ

/-- The unread projective measurement on the first qubit in the column basis of a unitary. -/
noncomputable def gwozdzJakobczykMeasuredState (U : GwozdzJakobczykQubit)
    (ρ : GwozdzJakobczykTwoQubit) : GwozdzJakobczykTwoQubit :=
  let P (k : Fin 2) :=
    (U * Matrix.single k k 1 * Uᴴ) ⊗ₖ (1 : GwozdzJakobczykQubit)
  ∑ k : Fin 2, P k * ρ * P k

noncomputable def gwozdzJakobczykHilbertSchmidtSquare (M : GwozdzJakobczykTwoQubit) : ℝ :=
  (Matrix.trace (Mᴴ * M)).re

/-- The one-sided geometric discord with the two-qubit normalization factor. -/
noncomputable def gwozdzJakobczykGeometricDiscord (ρ : GwozdzJakobczykTwoQubit) : ℝ :=
  2 * sInf ((fun U =>
    gwozdzJakobczykHilbertSchmidtSquare (ρ - gwozdzJakobczykMeasuredState U ρ)) ''
      (Matrix.unitaryGroup (Fin 2) ℂ : Set GwozdzJakobczykQubit))

noncomputable def gwozdzJakobczykLocalCovariance (ρ : GwozdzJakobczykTwoQubit)
    (a b : GwozdzJakobczykQubit) : ℂ :=
  Matrix.trace (ρ * (a ⊗ₖ b)) -
    Matrix.trace (ρ * (a ⊗ₖ (1 : GwozdzJakobczykQubit))) *
      Matrix.trace (ρ * ((1 : GwozdzJakobczykQubit) ⊗ₖ b))

/-- The supremum of the modulus of the local covariance on the two operator-norm unit spheres. -/
noncomputable def gwozdzJakobczykMaximalMutualCorrelation (ρ : GwozdzJakobczykTwoQubit) : ℝ :=
  sSup {r | ∃ a b : GwozdzJakobczykQubit, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧
    r = ‖gwozdzJakobczykLocalCovariance ρ a b‖}

/-- The first inequality in Eq. (II.23), for every two-qubit density matrix. -/
def wishpool_target_prop : Prop :=
  ∀ ρ : GwozdzJakobczykTwoQubit, ρ.PosSemidef → Matrix.trace ρ = 1 →
    Real.sqrt (gwozdzJakobczykGeometricDiscord ρ) ≤ gwozdzJakobczykMaximalMutualCorrelation ρ
