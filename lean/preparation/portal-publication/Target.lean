import Mathlib

open scoped BigOperators
open Matrix Set

/-- The odd power-law spectrum with exponent d. -/
noncomputable def BoseSelectionTwoBath.spow (d x : ℝ) : ℝ :=
  if x = 0 then 0 else x * |x| ^ (d - 1)

/-- Coupling weights obtained by dividing each coordinate by the sum. -/
noncomputable def BoseSelectionTwoBath.normalize {m : ℕ} (F : Fin m → ℝ)
    (i : Fin m) : ℝ :=
  F i / ∑ j, F j

/-- Rate asymmetry for two projectors with opposite spectra. -/
noncomputable def BoseSelectionTwoBath.asym (d : ℝ) {m : ℕ} (ε F G : Fin m → ℝ) :
    Matrix (Fin m) (Fin m) ℝ :=
  fun i j => BoseSelectionTwoBath.spow d (ε j - ε i) *
    (BoseSelectionTwoBath.normalize F i * BoseSelectionTwoBath.normalize F j -
      BoseSelectionTwoBath.normalize G i * BoseSelectionTwoBath.normalize G j)

/-- The occupation and rate sign conditions of Eq. (11). -/
def BoseSelectionTwoBath.IsSelected {m : ℕ} (a : Matrix (Fin m) (Fin m) ℝ)
    (s : Finset (Fin m)) (w : Fin m → ℝ) : Prop :=
  ∀ i, (i ∈ s → 0 < w i ∧ (a *ᵥ w) i = 0) ∧
    (i ∉ s → w i = 0 ∧ (a *ᵥ w) i < 0)

/-- Positive coupling parameters with at least four selected modes. -/
def BoseSelectionTwoBath.violating (d : ℝ) (m : ℕ) :
    Set ((Fin m → ℝ) × (Fin m → ℝ) × (Fin m → ℝ)) :=
  {p | (∀ i, 0 < p.2.1 i) ∧ (∀ i, 0 < p.2.2 i) ∧
    ∃ s w, BoseSelectionTwoBath.IsSelected
      (BoseSelectionTwoBath.asym d p.1 p.2.1 p.2.2) s w ∧ 4 ≤ s.card}

/-- The generic three-mode bound for positive power-law exponents. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℝ, 0 < d → ∀ m : ℕ, interior (BoseSelectionTwoBath.violating d m) = ∅
