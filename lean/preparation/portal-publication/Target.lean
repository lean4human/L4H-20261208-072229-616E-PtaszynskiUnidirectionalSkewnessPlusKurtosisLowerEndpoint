import Mathlib

open scoped BigOperators

noncomputable def inverseRatePowerSum {n : ℕ} (j : ℕ) (k : Fin n → ℝ) : ℝ :=
  ∑ i, ((k i)⁻¹) ^ j

noncomputable def windingCurrentSkewness {n : ℕ} (k : Fin n → ℝ) : ℝ :=
  let R := fun j => inverseRatePowerSum j k
  3 * (R 2) ^ 2 / (R 1) ^ 4 - 2 * R 3 / (R 1) ^ 3

noncomputable def windingCurrentKurtosis {n : ℕ} (k : Fin n → ℝ) : ℝ :=
  let R := fun j => inverseRatePowerSum j k
  15 * (R 2) ^ 2 / (R 1) ^ 4 - 20 * R 3 / (R 1) ^ 3
    + 6 * R 4 / ((R 1) ^ 2 * R 2)

noncomputable def skewnessPlusKurtosisLowerEndpoint : ℝ := -8 / 27

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 2 ≤ n → ∀ k : Fin n → ℝ, (∀ i, 0 < k i) →
    skewnessPlusKurtosisLowerEndpoint < windingCurrentSkewness k + windingCurrentKurtosis k) ∧
  IsGLB {s : ℝ | ∃ n : ℕ, 2 ≤ n ∧ ∃ k : Fin n → ℝ,
    (∀ i, 0 < k i) ∧ s = windingCurrentSkewness k + windingCurrentKurtosis k}
    skewnessPlusKurtosisLowerEndpoint
