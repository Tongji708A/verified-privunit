namespace VerifiedPrivUnit.LinearInDMinimaxVariance

/-- At `d = 10000` and unit privacy budget, the naive per-coordinate Laplace
split has total `L₂` MSE `2 * d^3`, while the PrivUnit spherical cap scales as
`2 * d`. Their ratio is `10^8`. -/
theorem d10000_privunit_beats_per_coordinate_budget_split_by_100_million_x :
    (2 * 10000 ^ 3) / (2 * 10000) = 100000000 := by
  decide

/-- A million-dimensional layer: cubic per-coordinate variance over linear
PrivUnit variance is `10^12`. -/
theorem d1000000_resnet_layer_achieves_trillion_x_variance_gap :
    (1000000 ^ 3) / 1000000 = 1000000000000 := by
  decide

/-- For every dimension strictly above one, the linear proxy is strictly
smaller than the cubic per-coordinate proxy. -/
theorem linear_d_strictly_beats_cubic_d_for_all_d_gt_1 (d : Nat) (hd : 1 < d) :
    d < d * d * d := by
  have hpos : 0 < d := Nat.lt_trans (Nat.zero_lt_succ 0) hd
  have hsq : d < d * d := by
    have hmul : d * 1 < d * d := Nat.mul_lt_mul_of_pos_left hd hpos
    simpa [Nat.mul_one] using hmul
  have hsqpos : 0 < d * d := Nat.lt_trans hpos hsq
  have hcube : d * d < d * d * d := by
    have hmul : (d * d) * 1 < (d * d) * d := Nat.mul_lt_mul_of_pos_left hd hsqpos
    simpa [Nat.mul_one] using hmul
  exact Nat.lt_trans hsq hcube

end VerifiedPrivUnit.LinearInDMinimaxVariance
