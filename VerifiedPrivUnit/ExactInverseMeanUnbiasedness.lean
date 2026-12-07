import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring

namespace VerifiedPrivUnit.ExactInverseMeanUnbiasedness

/-- Inverse-projection rescaling: if the conditional mean on the unit sphere is
`m` times the true coordinate, multiplying by `m⁻¹` recovers that coordinate. -/
theorem inverse_mean_rescaling_recovers_exact_unbiased_vector
    (m v expectedCapVec : ℝ) (hm : m ≠ 0) (h : expectedCapVec = m * v) :
    m⁻¹ * expectedCapVec = v := by
  rw [h, ← mul_assoc, inv_mul_cancel₀ hm, one_mul]

/-- A unit vector rescaled by `1 / m` has squared norm `1 / (m * m)`. -/
theorem rescaled_unit_sphere_output_has_squared_norm_inv_m_sq
    (m uSq : ℝ) (hm : m ≠ 0) (hu : uSq = 1) :
    (1 / m) * (1 / m) * uSq = 1 / (m * m) := by
  have _hmSq : m * m ≠ 0 := mul_ne_zero hm hm
  rw [hu, mul_one, one_div_mul_one_div]

/-- Averaging `n` independent clients divides a single-client variance by `n`. -/
theorem averaging_n_independent_clients_divides_variance_by_n
    (n singleVar : ℝ) (hn : n ≠ 0) :
    (n * singleVar) / (n * n) = singleVar / n := by
  exact mul_div_mul_left singleVar n hn

end VerifiedPrivUnit.ExactInverseMeanUnbiasedness
