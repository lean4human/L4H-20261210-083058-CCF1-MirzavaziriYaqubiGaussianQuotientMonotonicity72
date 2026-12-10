import Mathlib

open Polynomial
open scoped BigOperators

/-- The Gaussian binomial polynomial, defined by the q-Pascal recurrence. -/
noncomputable def MYGaussianQuotient.gauss : ℕ → ℕ → ℤ[X]
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 =>
      MYGaussianQuotient.gauss n (k + 1) + X ^ (n - k) * MYGaussianQuotient.gauss n k

/-- The q-integer, with its coefficients in the natural numbers. -/
noncomputable def MYGaussianQuotient.qInteger (r : ℕ) : ℕ[X] :=
  ∑ j ∈ Finset.range r, X ^ j

/-- The final sufficiency question in Mirzavaziri and Yaqubi, Problem 7.2. -/
def wishpool_target_prop : Prop :=
  ∀ N k a b : ℕ, k ≤ N → 1 ≤ a → 1 ≤ b →
    ∀ U P : ℤ[X],
      MYGaussianQuotient.gauss N k = (MYGaussianQuotient.qInteger a).map (Nat.castRingHom ℤ) * U →
      U = (MYGaussianQuotient.qInteger b).map (Nat.castRingHom ℤ) * P →
      (∀ s : ℕ, 2 ≤ s → s ≤ U.natDegree / 2 → U.coeff (s - 1) ≤ U.coeff s) →
      P.coeff 1 = -1 ∧ P.coeff (P.natDegree - 1) = -1 ∧
        ∀ t : ℕ, t ≠ 1 → t ≠ P.natDegree - 1 → 0 ≤ P.coeff t
