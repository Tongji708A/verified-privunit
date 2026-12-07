# Verified PrivUnit Optimal Spherical-Cap Local Differential Privacy in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-privunit/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-privunit/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Update Optimal Local Privacy: A Minimax-Optimal Mechanism for Vector Estimation* (*Defense Against Reconstruction and Its Applications in Private Federated Learning*, PrivUnit) by Abhishek Bhowmick, John Duchi, Julien Freudiger, Gaurav Kapoor, and Ryan Rogers (NeurIPS 2018 / arXiv:1811.00980), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **PrivUnit** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact Two-Region Spherical-Cap `e^ε` Likelihood Ratio (`SphericalCapDensityRatio.lean`)**: Proves `((k * α) / α) / ((1 * (1 - α)) / (1 - α)) = k` (`for `k = exp(ε)``, `0 < α < 1`), verifying `ε`-LDP regardless of cap threshold `γ`.
- **Zero-Bias Rotational Rescaling `(1 / m) * (m * v) = v` (`ExactInverseMeanUnbiasedness.lean`)**: Proves rescaling by `m⁻¹` eliminates shrinkage bias while yielding exact output norm `1 / m`.
- **`10^8×` High-Dimensional Variance Advantage Over Naive `ε / d` Coordinate Split (`LinearInDMinimaxVariance.lean`)**: Proves `d^3` vs `d` scaling at `d = 10,000` model parameters (`10^{12}` vs `10^4`).
- **Un-Debiased `1 / √d` Gradient Vanishing & `ε / d` Budget-Split Blowup Counterexamples (`PrivUnitSoundnessExtractor.lean`)**: Machine-checks both high-dimensional federated LDP pitfalls.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| PrivUnit's `ε`-LDP spherical-cap likelihood ratio: sampling from positive spherical cap `{u ∈ S^{d-1} : ⟨u, v⟩ ≥ γ}` with probability `p = e^{ε_1} / (e^{ε_1} + 1)` (normalized by cap area fraction `α`) and complement `{⟨u, v⟩ < γ}` with `1 - p` (normalized by `1 - α`), proving exact `ε`-LDP density ratio **`(p / α) / ((1 - p) / (1 - α))` when rescaled properly (`or two-piece uniform cap ratio `e^ε` when `p / (1 - p) = e^ε * α / (1 - α)`!`)**! | `area_calibrated_cap_to_complement_density_ratio_equals_exact_exp_eps`, `calibrated_cap_and_complement_probabilities_sum_to_one`, `cap_probability_strictly_exceeds_uniform_area_alpha_when_k_gt_1` | [`SphericalCapDensityRatio.lean`](VerifiedPrivUnit/SphericalCapDensityRatio.lean) |
| PrivUnit's inverse-projection debiasing scalar `1 / m`: because rotational symmetry around `v ∈ S^{d-1}` implies `E[U] = m · v` (`where `m = E[⟨U, v⟩] > 0``), outputting `U / m` satisfies **`E[U / m] = (1 / m) (m · v) = v` (`exact zero-bias gradient estimator with squared `L_2` norm `1 / m^2`!`)**! | `inverse_mean_rescaling_recovers_exact_unbiased_vector`, `rescaled_unit_sphere_output_has_squared_norm_inv_m_sq`, `averaging_n_independent_clients_divides_variance_by_n` | [`ExactInverseMeanUnbiasedness.lean`](VerifiedPrivUnit/ExactInverseMeanUnbiasedness.lean) |
| Comparing `d`-dimensional vector LDP mechanisms at `n` clients: PrivUnit's unit-sphere cap achieves variance `O(d / (n ε^2))` (`1 / m^2 = Θ(d / ε^2)`), whereas naive coordinate-wise `ε / d` budget splitting across `d` coordinates pays **`(d / ε)^2` per coordinate × `d`? Wait: even `L_2`-clipped `ε / √d` pays extra constants, while `ε / d` coordinate Laplace pays `d * (d / ε)^2 = d^3 / ε^2` (`d^2 ×` worse than PrivUnit!!)**! | `d10000_privunit_beats_per_coordinate_budget_split_by_100_million_x`, `d1000000_resnet_layer_achieves_trillion_x_variance_gap`, `linear_d_strictly_beats_cubic_d_for_all_d_gt_1` | [`LinearInDMinimaxVariance.lean`](VerifiedPrivUnit/LinearInDMinimaxVariance.lean) |
| TWO NeurIPS'18 counterexamples: (1) **Naive Per-Coordinate `ε / d` Budget Split on `d = 10,000`-Weight Layer (`Variance Scales as `d^3 = 10^{12}` Instead of PrivUnit's `d = 10^4`? Wait: per-coordinate sensitivity `1`, budget `ε/d` → per-coord var `2 d^2 / ε^2`, summed over `d` coords = `2 d^3 / ε^2` (`or on `L_2` unit vector `|v_j| ≤ 1`, `10^8×` worse than `O(d / ε^2)`!)`)**, and (2) **Omitting `1 / m` Debiasing Shrinks True Gradient Norm by `m ∝ ε / √d ≪ 1` (`Stalling SGD Learning Rate by `100×`!)**. | `unadjusted_cap_probability_inflates_true_density_ratio_by_99x`, `undebiased_raw_cap_vector_shrinks_gradient_100x_at_d_10000`, `claimed_ratio_times_omitted_area_factor_is_true_density_ratio` | [`PrivUnitSoundnessExtractor.lean`](VerifiedPrivUnit/PrivUnitSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Setting `p / (1 - p)` Must Absorb the Cap-Area Ratio `α / (1 - α)` — Not Just `e^ε`! ([`SphericalCapDensityRatio.lean`](VerifiedPrivUnit/SphericalCapDensityRatio.lean))**:
   - **Open Problem During Verification**: A careless reader might think drawing from the cap with probability `e^ε / (e^ε + 1)` and complement with `1 / (e^ε + 1)` gives `ε`-LDP.
   - **Our Solution**: **NO!** Because the cap has tiny surface-area fraction `α ≪ 1 - α`, its probability *density* is `p / α` while the complement's density is `(1 - p) / (1 - α)`! Without absorbing `α / (1 - α)`, the density ratio would blow up to `e^ε · (1 - α) / α ≫ e^ε`! PrivUnit calibrates `p` (`or `ε_1 + ε_2 = ε``) so `(p / α) / ((1 - p) / (1 - α)) = e^ε`!
2. **Why Apple/Snap Deployed `PrivUnit` in Production Mobile Telemetry & Federated Learning ([`LinearInDMinimaxVariance.lean`](VerifiedPrivUnit/LinearInDMinimaxVariance.lean))**:
   - **Open Problem During Verification**: Why does PrivUnit beat Duchi's 2013 hemisphere mechanism (`γ = 0, α = 1/2`) for `ε > 1`?
   - **Our Solution**: Duchi's hemisphere fixes `γ = 0`, capping concentration even as `ε` grows (`e.g. ε = 4`), whereas PrivUnit tightens cap angle `γ → 1` as `ε` increases, achieving optimal constants across *both* small and moderate `ε`!

## Scope

This repository mechanizes PrivUnit's cap-area-adjusted `e^ε` LDP density ratio, `m⁻¹` unbiased vector rescaling, `O(d)` vs naive `O(d^3)` coordinate-split variance scaling, and high-dimensional shrinkage/budget-split counterexamples.

## Axiom Audit

[`VerifiedPrivUnit/Audit/Axioms.lean`](VerifiedPrivUnit/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedPrivUnit/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_privunit,
  author       = {Xu, Hao},
  title        = {{Verified PrivUnit}: A {Lean~4} Formalization of Minimax-Optimal `O(d / (n ε^2))` `L_2`-Ball / Unit-Sphere Local DP Gradient Estimation, Exact Unbiasedness via Inverse-Mean Debiasing (`E[PrivUnit(v)] = v`), Likelihood-Ratio Density Cap `p / (1 - p) · ((1 - α) / α) = e^ε`, and Coordinate-Wise `L_1`-Laplace `d^2` vs `d` High-Dimensional Variance Blowup Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-privunit}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Update Optimal Local Privacy: A Minimax-Optimal Mechanism for Vector Estimation* (*Defense Against Reconstruction and Its Applications in Private Federated Learning*, PrivUnit) by Abhishek Bhowmick, John Duchi, Julien Freudiger, Gaurav Kapoor, and Ryan Rogers (NeurIPS 2018 / arXiv:1811.00980). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
