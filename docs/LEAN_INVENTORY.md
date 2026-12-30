# Lean theorem inventory

This inventory lists every `theorem` and `lemma` in the active `lean/` folder. Archive files are omitted.

Each row records the file, the previous name, the current name, a plain statement of what the Lean declaration proves, and the proof style used in the file.

Renames change identifiers only. Theorem statements and proof terms are unchanged.

| File | Old name | New name | What it proves | Proof style |
| --- | --- | --- | --- | --- |
| `lean/AtomicAndHinge_Standalone.lean` | `sum_subshell_orbitals_eq_sq` | `sum_range_two_mul_add_one_eq_sq` | For every natural `n`, the sum of `2ℓ + 1` over `ℓ` in `range n` equals `n^2`. | real proof |
| `lean/AtomicAndHinge_Standalone.lean` | `electron_shell_spin_capacity` | `odd_sum_eq_sq_and_two_mul_sq_values` | The same odd-integer sum equals `n^2` for every `n`, and `2n^2` equals `2`, `8`, `18`, and `32` for `n = 1, 2, 3, 4`, with `2 * 3^2 = 2 * 9`. | rfl |
| `lean/AtomicAndHinge_Standalone.lean` | `five_hinge_palindrome_symmetry` | unchanged | `1+9 = 2+8 = 3+7 = 4+6 = 10`; every `x` in `{1,2,4,5,7,8}` has `9-x` in the same set and `x + (9-x) = 0` in `ZMod 9`; `2 * 5 = 1` in `ZMod 9`; and `5^2` lies in `{1,4,7}`. | decide |
| `lean/AtomicAndHinge_Standalone.lean` | `fine_structure_137_anchor` | `prime_137_mod_nine_eq_two` | `137` is prime and greater than `3`; `(137 : ZMod 9) = 2`; that residue lies in `{1,2,4,5,7,8}` and not in `{0,3,6}`; and its square equals `4` and lies in `{1,4,7}`. | mixed (`norm_num`, `decide`) |
| `lean/DimensionalShells_Standalone.lean` | `dimensional_scaling_ladder` | `zmod_nine_six_cast_to_zmod_three` | The casts `ZMod 9 → ZMod 3` and `ZMod 6 → ZMod 3` send `0` to `0`; every element of `{0,3,6}` in `ZMod 9` casts to `0`; every element of `{1,2,4,5,7,8}` casts into `{1,2}`. | mixed (`rfl`, `decide`) |
| `lean/DimensionalShells_Standalone.lean` | `nested_squares_36_vertices_and_tangent_core` | `thirty_six_choose_and_radius_div_sqrt_two` | For `R > 0`: `9 * 4 = Nat.choose 9 2`; `36 * (2π / 36) = 2π`; `(R/2)^2 + (R/2)^2 = (R / √2)^2`; and `0 < R / √2 < R`. | real proof |
| `lean/DimensionalShells_Standalone.lean` | `sum_spherical_shells_eq_sq` | `sum_range_two_mul_add_one_eq_sq` | For every natural `n`, the sum of `2ℓ + 1` over `ℓ` in `range n` equals `n^2`. | real proof |
| `lean/DimensionalShells_Standalone.lean` | `spherical_shells_and_inward_flux` | `odd_sums_trig_id_and_neg_inv_sq_mono` | Odd-integer partial sums equal `n^2`; `1+3+5 = 9` and `1+3+5+7 = 16`; `cos²θ + sin²θ = 1`; and if `0 < r₁ < r₂`, then `-(1/r₁^2) < 0` and `-(1/r₁^2) < -(1/r₂^2)`. | real proof |
| `lean/RussellHarmonicOctave_Standalone.lean` | `russell_octave_wave_symmetry` | `tent_amplitude_mirror_and_range_sums` | The function that rises `0..4` then falls `4..0` satisfies `f(k) = f(8-k)` for `k ≤ 8`, takes values `0`, `4`, `0` at `0`, `4`, `8`, sums to `16` over nine steps, and the shifted sequence summing `1..5..1` sums to `25`. | mixed (`rfl`, `decide`) |
| `lean/RussellHarmonicOctave_Standalone.lean` | `coupled_pendulum_energy_conservation` | `scaled_cos_sin_sq_sum_eq_sq_and_shift_pi_div_two` | For all real `A` and `θ`: `(A cos θ)^2 + (A sin θ)^2 = A^2`, `A cos(θ + π/2) = -(A sin θ)`, and `A sin(θ + π/2) = A cos θ`. | real proof |
| `lean/RussellHarmonicOctave_Standalone.lean` | `cube_sphere_octave_enclosure` | `sphere_volume_pos_lt_cube_volume` | For `R > 0`: `(2R)^3 = 8R^3`; `(4/3)π R^3 > 0`; `(4/3)π R^3 < (2R)^3`; and `0 < R / √2 < R`. | real proof |
| `lean/YangMillsSU3_Standalone.lean` | `su3_octet_and_nine_matrix_partition` | `three_sq_eight_plus_one_and_angle_products` | `3^2 = 9`, `3^2 - 1 = 8`, `8 + 1 = 9`, `1 + 7 + 1 = 9`, `4 * 90 = 360`, and `360 = 40 * 9`. | decide |
| `lean/YangMillsSU3_Standalone.lean` | `su3_center_triad_confinement` | `exp_two_pi_div_three_cube_and_sum_zero` | If `ω = exp(2πi / 3)`, then `ω^3 = 1`, `ω ≠ 1`, and `1 + ω + ω^2 = 0`. | real proof |
| `lean/YangMillsSU3_Standalone.lean` | `nonabelian_yang_mills_self_interaction` | `gell_mann_trace_zero_and_commutator_eq` | The three listed `3 × 3` complex matrices have trace `0`; the commutator of the first two equals `(2i)` times the third; the `(0,0)` entry of that commutator is `2i`; and the commutator is not the zero matrix. | mixed (`simp`, `ring`) |
| `lean/Base9GeometricOrigin_v4.lean` | `seed_seven_strata_and_cube` | `one_cubed_seven_strata_counts_and_angle_products` | `1^3 = 1`, `1+7+1 = 9`, `7+1 = 8`, `6+3 = 9`, `4*90 = 360`, and `360 = 40*9`. | decide |
| `lean/Base9GeometricOrigin_v4.lean` | `complete_graph_k9_and_mirror` | unchanged | `Nat.choose 9 2 = 36`, `9+27 = 36`, `2*5 = 10`, and `1+9+1 = 11`. | decide |
| `lean/Base9GeometricOrigin_v4.lean` | `unit_inversion_and_quadrant_balance` | `nine_tenths_plus_tenth_eq_one` | `(9 : ℚ) * (1/10) + 1/10 = 1`, `(9/2) + (9/2) = 9`, and `(9/2) - (9/2) = 0`. | norm_num |
| `lean/Base9GeometricOrigin_v4.lean` | `full_register_partition` | unchanged | `{0,3,6}` and `{1,2,4,5,7,8}` union to all of `ZMod 9` and are disjoint; the residue values sum to `9` and `27`; those sums add to `Nat.choose 9 2`. | mixed (`simp`, `decide`) |
| `lean/Base9GeometricOrigin_v4.lean` | `vortex_doubling_orbit` | `two_pow_period_six_mod_nine` | In `ZMod 9`, `2^(k+6) = 2^k` for every `k`; the first six powers of `2` are `[1,2,4,8,7,5]`; `2^6 = 1`; and a residue lies in `{1,2,4,5,7,8}` iff it appears in that list. | mixed (`decide`, `simp`) |
| `lean/Base9GeometricOrigin_v4.lean` | `prime_firewall_and_triangle` | `prime_gt_three_mod_nine_in_units_and_sq_in_one_four_seven` | If `p` is prime and `p > 3`, then `(p : ZMod 9)` lies in `{1,2,4,5,7,8}` and `(p : ZMod 9)^2` lies in `{1,4,7}`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `pythagorean_345_bridge` | unchanged | In `ZMod 9`: `3` lies in `{0,3,6}`; `4` and `5` lie in `{1,2,4,5,7,8}`; `3^2 + 4^2 = 5^2`; `3^2 = 0`; `4^2` and `5^2` lie in `{1,4,7}`; and `2*5 = 1`. | decide |
| `lean/Base9GeometricOrigin_v4.lean` | `euclidean_coprime_and_inverse_closure` | unchanged | Every residue in `{1,2,4,5,7,8}` is coprime to `9` and has a multiplicative inverse in the same set. | decide |
| `lean/Base9GeometricOrigin_v4.lean` | `pythagorean_musical_harmonics` | unchanged | In `ZMod 9`, multiplying `2^(k+1)` by `5` recovers `2^k`; `(3/2)*(4/3) = 2` in `ℚ`; `3^12 / 2^19 = 531441/524288`; `531441 ≡ 0 (mod 9)`; and `524288 ≡ 2 (mod 9)`. | mixed (`ring`, `norm_num`, `decide`) |
| `lean/Base9GeometricOrigin_v4.lean` | `clock_to_base_and_369_ladder` | unchanged | `(12 : ZMod 9) = 3`, `3*4 = 12`, `9+3 = 12`, and `3 * 2^k` lies in `{0,3,6}` for every natural `k`. | mixed (`decide`, induction) |
| `lean/Base9GeometricOrigin_v4.lean` | `fibMod9_succ_succ` | unchanged | The Fibonacci sequence modulo `9` satisfies `F(n+2) = F(n) + F(n+1)`. | rfl |
| `lean/Base9GeometricOrigin_v4.lean` | `pisano_24_and_opposite_halves` | unchanged | Fibonacci modulo `9` has period `24`, and `F(k) + F(k+12) = 0` in `ZMod 9` for `k < 12`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `standingWave_eq_two_cos` | unchanged | `exp(iθ) + exp(-iθ) = 2 cos θ` as complex numbers, for real `θ`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `standing_wave_3axis_equilibrium` | unchanged | The standing wave `exp(iθ) + exp(-iθ)` equals `2`, `-1`, and `-1` at angles `0`, `2π/3`, and `4π/3`, and those three values sum to `0`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `isTriangleSpoke_mul` | unchanged | For units of `ZMod 9`, the predicate of lying in `{1,4,7}` is multiplicative in the Boolean-equality sense recorded in the lemma. | decide |
| `lean/Base9GeometricOrigin_v4.lean` | `dirichlet_mod9_concrete_cancellation` | unchanged | The constructed Dirichlet character modulo `9` is not principal, vanishes on `{0,3,6}`, and sums to `0` over the six units of `ZMod 9`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `completedRiemannZeta_reflection_closure` | unchanged | The map `s ↦ 1 - s` is an involution with unique fixed point `1/2`; `completedRiemannZeta (1 - s) = completedRiemannZeta s`; and a zero of `completedRiemannZeta` is sent to a zero. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `torus_and_inverse_square_closure` | unchanged | `exp(2πi (u+1)) = exp(2πi u)` for real `u`; `exp(i * 9 * (2π/9)) = 1`; and for `r > 0`, `k > 0`, `1/(k r)^2 = (1/r^2) / k^2`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `active_circuit_group_isomorphism` | unchanged | There exists a multiplicative isomorphism `Multiplicative (ZMod 6) ≃* (ZMod 9)ˣ`, and `(ZMod 9)ˣ` has cardinality `6`. | mixed (`decide`) |
| `lean/Base9GeometricOrigin_v4.lean` | `trig_nine_spoke_annihilation` | unchanged | The nine complex numbers `exp(i * k * 2π/9)` for `k = 0..8` sum to `0`; the corresponding cosine and sine sums over those nine angles are `0`; and the cosine and sine sums over residues `{1,2,4,5,7,8}` are `0`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `infinite_strata_fractal_cascade` | `strata_quantum_pos_strict_anti_ticks_mem_Ioo` | `1*1 = 1`; `10^(-(d+1)) > 0`; `10^(-(d+2)) < 10^(-(d+1))`; and for `1 ≤ k ≤ 9`, `0 < k * 10^(-(d+1)) < 1`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `phase_locked_eclipse_and_speciation` | `floor_one_add_lt_one_eq_one_and_scaled_floors_lt` | If `0 ≤ δ₁ < δ₂ < 1`, then `⌊1+δ₁⌋ = ⌊1+δ₂⌋ = 1`; and if `10^(-(d+1)) < δ₂ - δ₁`, then `⌊(1+δ₁) 10^(d+1)⌋ < ⌊(1+δ₂) 10^(d+1)⌋`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `golden_ratio_self_similarity` | unchanged | `φ = (1+√5)/2` is positive, satisfies `φ^2 = φ + 1` and `1/φ = φ - 1`, and `1/φ + 1/φ^2 = 1`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `golden_angle_pi_circle_closure` | unchanged | `2π/φ + 2π/φ^2 = 2π`, `(2π/φ) / (2π/φ^2) = φ`, and `exp(i * 2π) = 1`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `unified_base9_geometric_origin` | unchanged | A conjunction of selected earlier statements in this file, including strata counts, the register partition, the doubling period, prime residue membership, residue arithmetic, the Fibonacci period, a standing-wave sum, a Dirichlet character sum, reflection of a `completedRiemannZeta` zero, inverse-square scaling, the unit-group isomorphism, cosine and sine sums, the floor comparison, and Golden Ratio identities. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `zero_ring_holds_only_zero` | unchanged | The function `zeroRing` equals `0` if and only if its argument is `0`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `ring_zero_is_zero_on_spoke_twelve` | unchanged | `zeroRing 0 = 0` and `spoke 0 = 12`. | decide |
| `lean/Base9GeometricOrigin_v4.lean` | `zero_ring_eq_ceil_div` | unchanged | If `n ≥ 1`, then `zeroRing n = (n + 11) / 12`. | simp |
| `lean/Base9GeometricOrigin_v4.lean` | `ring_one_holds_one_through_twelve` | unchanged | If `1 ≤ n ≤ 12`, then `zeroRing n = 1`, and `zeroRing 13 = 2`. | mixed (`decide`, `omega`) |
| `lean/Base9GeometricOrigin_v4.lean` | `seam_step` | unchanged | `zeroRing (12k + 1) = k + 1` for every natural `k`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `zero_to_one_ring_up` | unchanged | `zeroRing 0 + 1 = zeroRing 1`. | decide |
| `lean/Base9GeometricOrigin_v4.lean` | `twelve_k_ring_up` | unchanged | If `k ≥ 1`, then `zeroRing (12k) + 1 = zeroRing (12k + 1)`. | mixed (`omega`) |
| `lean/Base9GeometricOrigin_v4.lean` | `twelve_is_quarter_mark_clock` | unchanged | `4` divides `12`, `12/4 = 3`, `12/2 = 6`, and `(3*12)/4 = 9`. | decide |
| `lean/Base9GeometricOrigin_v4.lean` | `quarter_mark_clock_unique` | unchanged | If `4` divides `n`, `n/4 = 3`, `n/2 = 6`, and `(3n)/4 = 9`, then `n = 12`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `spoke_eleven_stays` | unchanged | If `p % 12 = 11`, then `spoke p = 11`. | simp |
| `lean/Base9GeometricOrigin_v4.lean` | `spoke_eleven_plus_one_mod` | unchanged | If `p % 12 = 11`, then `(p + 1) % 12 = 0`. | omega |
| `lean/Base9GeometricOrigin_v4.lean` | `spoke_twelve_closure_node` | unchanged | If `p % 12 = 11`, then `spoke (p + 1) = 12`. | simp |
| `lean/Base9GeometricOrigin_v4.lean` | `closure_divisible_by_two_three_four_six` | unchanged | If `p % 12 = 11`, then `2`, `3`, `4`, and `6` each divide `p + 1`. | real proof |
| `lean/Base9GeometricOrigin_v4.lean` | `closure_ring_recovery` | unchanged | If `p % 12 = 11`, then `(p + 1) / 12 = zeroRing p` and `zeroRing (p + 1) = zeroRing p`. | mixed (`omega`) |

Count: 53 declarations (48 theorems and 5 lemmas).
