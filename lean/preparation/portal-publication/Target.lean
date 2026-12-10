import Mathlib

open scoped BigOperators

private noncomputable def hannaA381364Embed : PowerSeries ℤ →+* LaurentSeries ℚ :=
  (HahnSeries.ofPowerSeries ℤ ℚ).comp (PowerSeries.map (Int.castRingHom ℚ))

/-- The summand of OEIS A381364 in the Laurent series field. -/
noncomputable def hannaA381364Term (A : PowerSeries ℤ) (j : ℤ) : LaurentSeries ℚ :=
  let x := hannaA381364Embed PowerSeries.X
  let B := hannaA381364Embed A
  x ^ j * B ^ j * (B ^ j + 2 * x) ^ ((1 : ℤ) * j - 1) *
    (x ^ j + 2 * B) ^ ((1 : ℤ) * j - 1)

/-- Normalization and the defining identity read in each finite coefficient window. -/
def hannaA381364Equation (A : PowerSeries ℤ) : Prop :=
  PowerSeries.constantCoeff A = 1 ∧
    ∀ N K : ℕ, N ≤ K →
      (∑ j ∈ Finset.Icc (-(K : ℤ)) K, (hannaA381364Term A j).coeff (N : ℤ)) =
        if N = 0 then (1 / 3 : ℚ) else 0

def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℤ, hannaA381364Equation A →
    ∀ n : ℕ, 0 < n → PowerSeries.coeff n A % 9 = 6
