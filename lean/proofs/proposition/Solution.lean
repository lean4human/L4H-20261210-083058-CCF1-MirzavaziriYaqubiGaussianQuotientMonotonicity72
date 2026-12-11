-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.GaussianQuotient.MirzavaziriYaqubiMonotonicityRefutation

open D5.S3.Combinatorics.CylindricPartition.LiUncuDefs (gauss)
open D5.S0.Certificates.Polynomials.QProductNecessityRefutation (qInteger)
open D5.S3.Combinatorics.GaussianQuotient.MirzavaziriYaqubiMonotonicityRefutation
  (claim increasingFromOne twoExceptionSignPattern)

private theorem gaussian_agrees (n k : ℕ) : MYGaussianQuotient.gauss n k = gauss n k := by
  induction n generalizing k with
  | zero => cases k <;> rfl
  | succ n ih =>
    cases k with
    | zero => rfl
    | succ k => simp only [MYGaussianQuotient.gauss, gauss, ih]

private theorem qInteger_agrees (r : ℕ) : MYGaussianQuotient.qInteger r = qInteger r :=
  rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, increasingFromOne, twoExceptionSignPattern,
    gaussian_agrees, qInteger_agrees] using
    D5.S3.Combinatorics.GaussianQuotient.MirzavaziriYaqubiMonotonicityRefutation.result
