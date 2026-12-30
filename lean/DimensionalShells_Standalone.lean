import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# Base-9 modular casts, 36-count identities, and odd sums (`DimensionalShells_Standalone`)
Standalone Lean 4 Web module containing:
1. `zmod_nine_six_cast_to_zmod_three`: casts from `ZMod 9` and `ZMod 6` to `ZMod 3`
2. `thirty_six_choose_and_radius_div_sqrt_two`: `9 * 4 = Nat.choose 9 2`, `36 * (2π / 36) = 2π`, and `R / √2` identities
3. `odd_sums_trig_id_and_neg_inv_sq_mono`: odd-integer sums equal `n^2`, `cos²θ + sin²θ = 1`, and `-(1 / r^2)` comparisons
-/

namespace Base9DimensionalAndHarmonicShells

/-- Total edges in a complete graph `K_n` (`n choose 2`), matching `Base9VisualOrigin`. -/
def completeGraphEdges (n : ℕ) : ℕ := Nat.choose n 2

/-- Stationary 3-axis poles (`{0, 3, 6}`) in `ZMod 9`, matching `Base9Register`. -/
def stationaryAxis : Finset (ZMod 9) := {0, 3, 6}

/-- Active 6-spoke prime-carrying circuit (`{1, 2, 4, 5, 7, 8}`) in `ZMod 9`, matching `Base9Register`. -/
def activeCircuit : Finset (ZMod 9) := {1, 2, 4, 5, 7, 8}

/-- Ring homomorphism `ZMod 9 →+* ZMod 3`. -/
def dim3ToDim1 : ZMod 9 →+* ZMod 3 :=
  ZMod.castHom (by decide : 3 ∣ 9) (ZMod 3)

/-- Ring homomorphism `ZMod 6 →+* ZMod 3`. -/
def dim2ToDim1 : ZMod 6 →+* ZMod 3 :=
  ZMod.castHom (by decide : 3 ∣ 6) (ZMod 3)

/-- Both casts send `0` to `0`; every element of `stationaryAxis` maps to `0` in `ZMod 3`;
every element of `activeCircuit` maps into `{1, 2}` in `ZMod 3`. -/
theorem zmod_nine_six_cast_to_zmod_three :
    dim3ToDim1 0 = 0 ∧
    dim2ToDim1 0 = 0 ∧
    (∀ x ∈ stationaryAxis, dim3ToDim1 x = 0) ∧
    (∀ x ∈ activeCircuit, dim3ToDim1 x ∈ ({1, 2} : Finset (ZMod 3))) := by
  refine ⟨rfl, rfl, ?_, ?_⟩
  · intro x hx
    revert x hx
    decide
  · intro x hx
    revert x hx
    decide

/-- For `R > 0`: `9 * 4 = completeGraphEdges 9`, `36 * (2π / 36) = 2π`,
`(R / 2)^2 + (R / 2)^2 = (R / √2)^2`, and `0 < R / √2 < R`. -/
theorem thirty_six_choose_and_radius_div_sqrt_two (R : ℝ) (hR : 0 < R) :
    9 * 4 = completeGraphEdges 9 ∧
    (36 : ℝ) * (2 * Real.pi / 36) = 2 * Real.pi ∧
    (R / 2) ^ 2 + (R / 2) ^ 2 = (R / Real.sqrt 2) ^ 2 ∧
    0 < R / Real.sqrt 2 ∧
    R / Real.sqrt 2 < R := by
  have h_sqrt2_pos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have h_sqrt2_sq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h_gt1 : 1 < Real.sqrt 2 := by
    rw [← Real.sqrt_one]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  refine ⟨by decide, by ring, ?_, div_pos hR h_sqrt2_pos, div_lt_self hR h_gt1⟩
  calc
    (R / 2) ^ 2 + (R / 2) ^ 2
      = R ^ 2 / 2 := by ring
    _ = R ^ 2 / (Real.sqrt 2 ^ 2) := by rw [h_sqrt2_sq]
    _ = (R / Real.sqrt 2) ^ 2 := by rw [div_pow]

/-- The odd natural number `2ℓ + 1`. -/
def sphericalHarmonicStates (l : ℕ) : ℕ := 2 * l + 1

/-- The first `n` values of `2ℓ + 1` sum to `n^2`. -/
lemma sum_range_two_mul_add_one_eq_sq (n : ℕ) :
    (∑ l ∈ Finset.range n, sphericalHarmonicStates l) = n ^ 2 := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, ih]
    unfold sphericalHarmonicStates
    ring

/-- The real function `r ↦ -(1 / r^2)`. -/
noncomputable def inwardRadialFlux (r : ℝ) : ℝ := -(1 / (r ^ 2))

/-- The first `n` values of `2ℓ + 1` sum to `n^2`; `1 + 3 + 5 = 9` and `1 + 3 + 5 + 7 = 16`;
`cos²θ + sin²θ = 1`; and for `0 < r₁ < r₂`, `-(1 / r₁^2) < 0` and `-(1 / r₁^2) < -(1 / r₂^2)`. -/
theorem odd_sums_trig_id_and_neg_inv_sq_mono
    (θ r₁ r₂ : ℝ) (hr₁ : 0 < r₁) (hlt : r₁ < r₂) :
    (∀ n : ℕ, (∑ l ∈ Finset.range n, sphericalHarmonicStates l) = n ^ 2) ∧
    (sphericalHarmonicStates 0 + sphericalHarmonicStates 1 + sphericalHarmonicStates 2 = 9 ∧
      sphericalHarmonicStates 0 + sphericalHarmonicStates 1 +
        sphericalHarmonicStates 2 + sphericalHarmonicStates 3 = 4 ^ 2) ∧
    Real.cos θ ^ 2 + Real.sin θ ^ 2 = 1 ∧
    inwardRadialFlux r₁ < 0 ∧
    inwardRadialFlux r₁ < inwardRadialFlux r₂ := by
  have hr₂ : 0 < r₂ := lt_trans hr₁ hlt
  have hsq₁ : 0 < r₁ ^ 2 := sq_pos_of_pos hr₁
  have hsq_lt : r₁ ^ 2 < r₂ ^ 2 := sq_lt_sq.mpr (by
    rw [abs_of_pos hr₁, abs_of_pos hr₂]
    exact hlt)
  refine ⟨sum_range_two_mul_add_one_eq_sq, ⟨by decide, by decide⟩, Real.cos_sq_add_sin_sq θ, ?_, ?_⟩
  · unfold inwardRadialFlux
    linarith [one_div_pos.mpr hsq₁]
  · unfold inwardRadialFlux
    have h_inv : 1 / (r₂ ^ 2) < 1 / (r₁ ^ 2) := one_div_lt_one_div_of_lt hsq₁ hsq_lt
    linarith

#check zmod_nine_six_cast_to_zmod_three
#check thirty_six_choose_and_radius_div_sqrt_two
#check odd_sums_trig_id_and_neg_inv_sq_mono
#print axioms odd_sums_trig_id_and_neg_inv_sq_mono

end Base9DimensionalAndHarmonicShells
