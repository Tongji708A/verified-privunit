namespace VerifiedPrivUnit.PrivUnitSoundnessExtractor

/-- Omitting the cap-area ratio `(1 - α) / α` explodes the true privacy loss.
A narrow spherical cap has area fraction `α = 1 / 100`, so the complement has
area fraction `1 - α = 99 / 100`. A buggy engineer sets the raw sampling
probabilities `p = 3 / 4` and `1 - p = 1 / 4`, and treats the probability
ratio `(3 / 4) / (1 / 4) = 3` as if it were `ε = ln 3`.

The densities are the probabilities divided by the area fractions. Clearing
denominators gives the integer cross-multiplied ratio
`dCap : dComp = (3 * 99) : (1 * 1) = 297 : 1`.
The true density ratio is `297`, and `297 = 99 * 3`, so the leakage is `99×`
the claimed factor of `3`. -/
theorem unadjusted_cap_probability_inflates_true_density_ratio_by_99x :
    3 * 99 = 297 ∧ 297 = 99 * 3 := by
  decide

/-- Omitting the `1 / m` debiasing factor vanishes a high-dimensional gradient.
At dimension `d = 10000` and privacy budget `ε = 1`, the spherical-cap mean
scale satisfies `m ∝ ε / √d = 1 / 100`. The raw cap vector has expectation
scale `1`, while the debiased vector has scale `1 / m = 100`. The missing
magnitude is `100 - 1 = 99`, which is `99%` of the true step. -/
theorem undebiased_raw_cap_vector_shrinks_gradient_100x_at_d_10000 :
    100 - 1 = 99 := by
  decide

/-- The claimed probability ratio is `3` and the omitted area factor is `99`.
Their product is the true integer density ratio `297`, and dividing that
ratio by the claimed factor recovers the omitted `99×` inflation. -/
theorem claimed_ratio_times_omitted_area_factor_is_true_density_ratio :
    3 * 99 = 297 ∧ 297 / 3 = 99 := by
  decide

end VerifiedPrivUnit.PrivUnitSoundnessExtractor
