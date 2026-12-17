import Mathlib

open Polynomial
open scoped ENNReal

/-- An admissible path from the origin to the unit circle in the closed unit sublevel set. -/
private def admissiblePath (f : ℂ[X]) (γ : ℝ → ℂ) : Prop :=
  ContinuousOn γ (Set.Icc (0 : ℝ) 1) ∧
    γ 0 = 0 ∧ ‖γ 1‖ = 1 ∧
    ∀ t ∈ Set.Icc (0 : ℝ) 1, ‖f.eval (γ t)‖ ≤ 1

/-- Extended infimum of the lengths of admissible rectifiable paths. -/
private noncomputable def shortestPathLength (f : ℂ[X]) : ℝ≥0∞ :=
  sInf {L : ℝ≥0∞ | ∃ γ : ℝ → ℂ,
    admissiblePath f γ ∧ L = eVariationOn γ (Set.Icc (0 : ℝ) 1) ∧ L < ⊤}

/-- Worst attainable infimum at fixed degree, expressed as a supremum. -/
private noncomputable def worstShortestPathLength (n : ℕ) : ℝ≥0∞ :=
  sSup {L : ℝ≥0∞ | ∃ f : ℂ[X],
    f.Monic ∧ f.natDegree = n ∧
      (∀ z : ℂ, f.eval z = 0 → ‖z‖ ≤ 1) ∧ L = shortestPathLength f}

/-- Erdős's qualitative divergence conjecture from Problem 4.22. -/
def wishpool_target_prop : Prop :=
  ∀ B : ℝ≥0∞, B < ⊤ →
    ∃ N : ℕ, 1 ≤ N ∧ ∀ n : ℕ, N ≤ n → B < worstShortestPathLength n
