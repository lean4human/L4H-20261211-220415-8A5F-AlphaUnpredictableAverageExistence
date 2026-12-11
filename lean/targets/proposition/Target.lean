import Mathlib

open Filter
open scoped Topology

def alphaAveragePoissonReturn (f : ℝ → ℝ) (q : ℕ → ℝ) : Prop :=
  UniformContinuous f ∧
  (∃ M : ℝ, ∀ t : ℝ, |f t| ≤ M) ∧
  StrictMono q ∧ Tendsto q atTop atTop ∧
  ∀ (a b ε : ℝ), a ≤ b → 0 < ε →
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      ∀ t : ℝ, t ∈ Set.Icc a b → |f (t + q n) - f t| < ε

def alphaAverageIsAlphaUnpredictable (f : ℝ → ℝ) : Prop :=
  ∃ q : ℕ → ℝ, alphaAveragePoissonReturn f q ∧
    ∃ (s : ℕ → ℝ) (ε₀ δ : ℝ),
      StrictMono s ∧ Tendsto s atTop atTop ∧ 0 < ε₀ ∧ 0 < δ ∧
      ∀ n : ℕ, ∀ t : ℝ, t ∈ Set.Icc (s n) (s n + δ) →
        ε₀ < |f (t + q n) - f t|

def wishpool_target : Prop :=
  (∀ f : ℝ → ℝ, alphaAverageIsAlphaUnpredictable f →
    ∃ m : ℝ, Tendsto
      (fun T : ℝ => (∫ t in (0 : ℝ)..T, f t) / T) atTop (nhds m)) ∨
  (∀ f : ℝ → ℝ, alphaAverageIsAlphaUnpredictable f →
    ∃ m : ℝ, Tendsto
      (fun T : ℝ => (∫ t in -T..T, f t) / (2 * T)) atTop (nhds m))

def wishpool_target_prop : Prop := wishpool_target
