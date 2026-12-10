import Mathlib

open Matrix ComplexOrder

def HuttonMehtaVukovicCQOverlap.IsDensity {d : ℕ} (σ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  σ.PosSemidef ∧ σ.trace = 1

noncomputable def HuttonMehtaVukovicCQOverlap.channelOutput {n d : ℕ}
    (σ : Fin n → Matrix (Fin d) (Fin d) ℂ) (u : Fin n → ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  ∑ i, ((Complex.normSq (u i) : ℝ) : ℂ) • σ i

def HuttonMehtaVukovicCQOverlap.IsOrthonormalFamily {n k : ℕ} (u : Fin k → Fin n → ℂ) : Prop :=
  ∀ r s, ∑ i, star (u r i) * u s i = if r = s then 1 else 0

noncomputable def HuttonMehtaVukovicCQOverlap.averageOutputOverlap {n d k : ℕ}
    (σ : Fin n → Matrix (Fin d) (Fin d) ℂ) (u : Fin k → Fin n → ℂ) : ℝ :=
  (1 / ((k : ℝ) * ((k : ℝ) - 1))) *
    ∑ r : Fin k, ∑ s : Fin k, if r = s then 0 else
      ((HuttonMehtaVukovicCQOverlap.channelOutput σ (u r)) *
        (HuttonMehtaVukovicCQOverlap.channelOutput σ (u s))).trace.re

noncomputable def HuttonMehtaVukovicCQOverlap.minDistinctOverlap {n d : ℕ}
    (σ : Fin n → Matrix (Fin d) (Fin d) ℂ) (k : ℕ) : ℝ :=
  ⨅ ι : {ι : Fin k → Fin n // Function.Injective ι},
    (1 / ((k : ℝ) * ((k : ℝ) - 1))) *
      ∑ r : Fin k, ∑ s : Fin k, if r = s then 0 else (σ (ι.1 r) * σ (ι.1 s)).trace.re

def wishpool_target_prop : Prop :=
  ∀ (n d k : ℕ) (σ : Fin n → Matrix (Fin d) (Fin d) ℂ),
    (∀ i, HuttonMehtaVukovicCQOverlap.IsDensity (σ i)) → 2 ≤ k → k ≤ n →
      ∀ u : Fin k → Fin n → ℂ,
        HuttonMehtaVukovicCQOverlap.IsOrthonormalFamily u →
          HuttonMehtaVukovicCQOverlap.minDistinctOverlap σ k ≤
            HuttonMehtaVukovicCQOverlap.averageOutputOverlap σ u
