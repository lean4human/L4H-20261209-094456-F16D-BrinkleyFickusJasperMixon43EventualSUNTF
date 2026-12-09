-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.QuantumBounds.Designs.StratifiedTightFrames.Problem43

open D5.S3.QuantumBounds.Designs.StratifiedTightFrames.Problem43 (Definition32 result)
open BrinkleyFickusJasperMixon43 (IsSUNTF)

theorem wishpool_solution : wishpool_target_prop := by
  intro D N hD hDN
  obtain ⟨R₀, hR₀, h⟩ := result hD hDN
  constructor
  · refine ⟨R₀, hR₀, fun R hR => ?_⟩
    obtain ⟨φ, hφ, _⟩ := (h R hR).1
    exact ⟨φ, by simpa only [IsSUNTF, Definition32] using hφ⟩
  · refine ⟨R₀, hR₀, fun R hR => ?_⟩
    obtain ⟨φ, hφ, _⟩ := (h R hR).2
    exact ⟨φ, by simpa only [IsSUNTF, Definition32] using hφ⟩
