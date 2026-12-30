import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# Discrete tent amplitudes, cosine-sine identities, and cube-sphere volumes (`RussellHarmonicOctave_Standalone`)
Standalone Lean 4 + Mathlib module containing:
1. `tent_amplitude_mirror_and_range_sums`: Discrete 9-step sequence `[0, 1, 2, 3, 4, 3, 2, 1, 0]` and shifted sequence `[1, 2, 3, 4, 5, 4, 3, 2, 1]`, mirror identity `f(k) = f(8 - k)`, and sums `16 = 4^2` and `25 = 5^2`.
2. `scaled_cos_sin_sq_sum_eq_sq_and_shift_pi_div_two`: For `x₁(θ) = A cos θ` and `x₂(θ) = A sin θ`, `x₁(θ)^2 + x₂(θ)^2 = A^2`, `x₁(θ + π/2) = -x₂(θ)`, and `x₂(θ + π/2) = x₁(θ)`.
3. `sphere_volume_pos_lt_cube_volume`: For `R > 0`, cube volume `(2R)^3 = 8R^3`, sphere volume `(4/3)π R^3` is positive and strictly less than the cube volume, and `0 < R / √2 < R`.
-/

namespace Base9RussellHarmonicOctave

/-- Discrete 9-node octave amplitude profile (`0..4..0`, 8 intervals across 9 nodes). -/
def octaveAmplitude (k : ℕ) : ℕ :=
  if k ≤ 4 then k else 8 - k

/-- Shifted 9-stage `<5>`-crest wave profile (`1..5..1`, matching `1(234<5>678)9` amplitude). -/
def crestWaveAmplitude (k : ℕ) : ℕ :=
  octaveAmplitude k + 1

/-- For `k ≤ 8`, `octaveAmplitude k = octaveAmplitude (8 - k)`; the values at `0`, `4`, and `8`
are `0`, `4`, and `0`; the sum of `octaveAmplitude` over `range 9` is `4^2`; and the sum of
`crestWaveAmplitude` over `range 9` is `5^2`. -/
theorem tent_amplitude_mirror_and_range_sums :
    (∀ k : ℕ, k ≤ 8 → octaveAmplitude k = octaveAmplitude (8 - k)) ∧
    octaveAmplitude 0 = 0 ∧
    octaveAmplitude 4 = 4 ∧
    octaveAmplitude 8 = 0 ∧
    (∑ k ∈ Finset.range 9, octaveAmplitude k) = 4 ^ 2 ∧
    (∑ k ∈ Finset.range 9, crestWaveAmplitude k) = 5 ^ 2 := by
  refine ⟨?_, rfl, rfl, rfl, by decide, by decide⟩
  intro k hk
  interval_cases k <;> decide

/-- The real function `(A, θ) ↦ A cos θ`. -/
noncomputable def oscillatorPrimary (A θ : ℝ) : ℝ :=
  A * Real.cos θ

/-- The real function `(A, θ) ↦ A sin θ`. -/
noncomputable def oscillatorQuadrature (A θ : ℝ) : ℝ :=
  A * Real.sin θ

/-- For all real `A` and `θ`: `(A cos θ)^2 + (A sin θ)^2 = A^2`,
`A cos (θ + π/2) = -(A sin θ)`, and `A sin (θ + π/2) = A cos θ`. -/
theorem scaled_cos_sin_sq_sum_eq_sq_and_shift_pi_div_two (A θ : ℝ) :
    oscillatorPrimary A θ ^ 2 + oscillatorQuadrature A θ ^ 2 = A ^ 2 ∧
    oscillatorPrimary A (θ + Real.pi / 2) = -oscillatorQuadrature A θ ∧
    oscillatorQuadrature A (θ + Real.pi / 2) = oscillatorPrimary A θ := by
  refine ⟨?_, ?_, ?_⟩
  · unfold oscillatorPrimary oscillatorQuadrature
    calc
      (A * Real.cos θ) ^ 2 + (A * Real.sin θ) ^ 2
        = A ^ 2 * (Real.cos θ ^ 2 + Real.sin θ ^ 2) := by ring
      _ = A ^ 2 * 1 := by rw [Real.cos_sq_add_sin_sq]
      _ = A ^ 2 := by ring
  · unfold oscillatorPrimary oscillatorQuadrature
    rw [Real.cos_add_pi_div_two]
    ring
  · unfold oscillatorPrimary oscillatorQuadrature
    rw [Real.sin_add_pi_div_two]

/-- Volume of a bounding cube of half-side `R` (`(2R)^3 = 8R^3`). -/
noncomputable def boundingCubeVolume (R : ℝ) : ℝ :=
  (2 * R) ^ 3

/-- Volume of an inscribed sphere of radius `R` (`(4 / 3) * π * R^3`). -/
noncomputable def inscribedSphereVolume (R : ℝ) : ℝ :=
  (4 / 3) * Real.pi * R ^ 3

/-- For `R > 0`: `(2R)^3 = 8R^3`, `(4/3)π R^3 > 0`, `(4/3)π R^3 < (2R)^3`, and `0 < R / √2 < R`. -/
theorem sphere_volume_pos_lt_cube_volume (R : ℝ) (hR : 0 < R) :
    boundingCubeVolume R = 8 * R ^ 3 ∧
    0 < inscribedSphereVolume R ∧
    inscribedSphereVolume R < boundingCubeVolume R ∧
    0 < R / Real.sqrt 2 ∧
    R / Real.sqrt 2 < R := by
  have h_pi_pos : 0 < Real.pi := Real.pi_pos
  have h_pi_lt_four : Real.pi < 4 := Real.pi_lt_four
  have h_R3_pos : 0 < R ^ 3 := pow_pos hR 3
  have h_sqrt2_pos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have h_gt1 : 1 < Real.sqrt 2 := by
    rw [← Real.sqrt_one]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  refine ⟨by unfold boundingCubeVolume; ring, ?_, ?_, div_pos hR h_sqrt2_pos, div_lt_self hR h_gt1⟩
  · unfold inscribedSphereVolume
    positivity
  · unfold inscribedSphereVolume boundingCubeVolume
    have h_coeff : (4 / 3 : ℝ) * Real.pi < 8 := by linarith
    calc
      (4 / 3) * Real.pi * R ^ 3 < 8 * R ^ 3 :=
        mul_lt_mul_of_pos_right h_coeff h_R3_pos
      _ = (2 * R) ^ 3 := by ring

#check tent_amplitude_mirror_and_range_sums
#check scaled_cos_sin_sq_sum_eq_sq_and_shift_pi_div_two
#check sphere_volume_pos_lt_cube_volume

#print axioms tent_amplitude_mirror_and_range_sums
#print axioms scaled_cos_sin_sq_sum_eq_sq_and_shift_pi_div_two
#print axioms sphere_volume_pos_lt_cube_volume

end Base9RussellHarmonicOctave
