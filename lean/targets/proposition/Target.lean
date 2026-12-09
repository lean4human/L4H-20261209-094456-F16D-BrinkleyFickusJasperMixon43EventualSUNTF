import Mathlib.Analysis.InnerProductSpace.PiL2

open scoped BigOperators InnerProductSpace

/-- Definition 3.2 of *Incoherent filter banks* in Euclidean coordinates. -/
def BrinkleyFickusJasperMixon43.IsSUNTF {𝕜 : Type*} [RCLike 𝕜] {D N R : ℕ}
    (φ : Fin R → Fin N → EuclideanSpace 𝕜 (Fin D)) : Prop :=
  0 < N ∧ 0 < R ∧ 0 < D ∧
    (∀ r, (∀ i, ‖φ r i‖ = 1) ∧
      ∃ c : ℝ, 0 < c ∧ ∀ x : EuclideanSpace 𝕜 (Fin D),
        (∑ i, ‖⟪φ r i, x⟫_𝕜‖ ^ 2) = c * ‖x‖ ^ 2) ∧
    ∃ Λ : ℝ, 0 ≤ Λ ∧ ∀ i j : Fin N, i ≠ j →
      (1 / (R : ℝ)) * (∑ r, ‖⟪φ r i, φ r j⟫_𝕜‖ ^ 2) = Λ

/-- Problem 4.3 of arXiv:2610.05302v1, with a threshold for each field. -/
def wishpool_target_prop : Prop :=
  ∀ (D N : ℕ), 1 < D → D ≤ N →
    (∃ R₀ : ℕ, 0 < R₀ ∧ ∀ R : ℕ, R₀ ≤ R →
      ∃ φ : Fin R → Fin N → EuclideanSpace ℝ (Fin D),
        BrinkleyFickusJasperMixon43.IsSUNTF φ) ∧
    (∃ R₀ : ℕ, 0 < R₀ ∧ ∀ R : ℕ, R₀ ≤ R →
      ∃ φ : Fin R → Fin N → EuclideanSpace ℂ (Fin D),
        BrinkleyFickusJasperMixon43.IsSUNTF φ)
