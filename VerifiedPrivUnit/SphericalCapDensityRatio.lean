import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace VerifiedPrivUnit.SphericalCapDensityRatio

/-- Cap-area-adjusted local-DP density ratio: with
`p = c * (k * α)` and `q = c * (1 - α)`, the cap density `p / α`
equals `k` times the complement density `q / (1 - α)`. -/
theorem area_calibrated_cap_to_complement_density_ratio_equals_exact_exp_eps
    (α k c p q : ℝ) (hα_pos : 0 < α) (hα_lt : α < 1)
    (hp : p = c * (k * α)) (hq : q = c * (1 - α)) :
    p / α = k * (q / (1 - α)) := by
  have hα_ne : α ≠ 0 := ne_of_gt hα_pos
  have hcomp_ne : 1 - α ≠ 0 := sub_ne_zero.mpr (ne_of_lt hα_lt).symm
  calc
    p / α = c * (k * α) / α := by rw [hp]
    _ = c * k * α / α := by rw [← mul_assoc]
    _ = c * k := mul_div_cancel_right₀ (c * k) hα_ne
    _ = k * c := mul_comm c k
    _ = k * (q / (1 - α)) := by
      rw [hq, mul_div_cancel_right₀ c hcomp_ne]

/-- Calibrated cap and complement masses sum to one:
`c * (k * α) + c * (1 - α) = 1` when `c` is the reciprocal of the denominator. -/
theorem calibrated_cap_and_complement_probabilities_sum_to_one
    (α k c : ℝ) (hc : c = 1 / (k * α + (1 - α))) (hden : k * α + (1 - α) ≠ 0) :
    c * (k * α) + c * (1 - α) = 1 := by
  rw [hc, ← mul_add]
  exact one_div_mul_cancel hden

/-- When the density multiplier exceeds one, the unnormalized cap weight strictly
exceeds the uniform area weight `α`. -/
theorem cap_probability_strictly_exceeds_uniform_area_alpha_when_k_gt_1
    (α k : ℝ) (hα_pos : 0 < α) (hα_lt : α < 1) (hk : 1 < k) :
    k * α > α := by
  have hα_lt_k : α < k := lt_trans hα_lt hk
  nlinarith [hα_pos, hα_lt_k]

end VerifiedPrivUnit.SphericalCapDensityRatio
