import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.NumberTheory.DirichletCharacter.Basic
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic

/-!
# Base-9 Self-Sealing Geometric & Harmonic Synthesis (`v34`)
Formalizes the Base-9 register partition, recursive doubling circuit, prime firewall,
Pythagorean 3-4-5 bridge, Euclidean coprimality, musical comma harmonics,
24-step Fibonacci Pisano loop, standing-wave nodal anchoring on `{0, 3, 6}`,
concrete Dirichlet character cancellation, Riemann critical-line reflection (`s <-> 1 - s`),
toroidal phase closure, and inverse-square radial intensity scaling.
-/

namespace Base9SelfSealing

/-- Stationary 3-axis poles (`{0, 3, 6}`) in `ZMod 9`. -/
def stationaryAxis : Finset (ZMod 9) := {0, 3, 6}

/-- Active 6-spoke prime-carrying circuit (`{1, 2, 4, 5, 7, 8}`) in `ZMod 9`. -/
def activeCircuit : Finset (ZMod 9) := {1, 2, 4, 5, 7, 8}

/-- Equilateral triangle of quadratic residues (`{1, 4, 7}`) in `ZMod 9`. -/
def primeSquareTriangle : Finset (ZMod 9) := {1, 4, 7}

/-- Recursive doubling sequence `2^k` in `ZMod 9`. -/
def vortexStep (k : ℕ) : ZMod 9 := (2 : ZMod 9) ^ k

/-- Concrete 6-step doubling orbit starting from `1`. -/
def vortexOrbit : List (ZMod 9) := [1, 2, 4, 8, 7, 5]

/-- Theorem 1.1: The stationary axis and active circuit partition `ZMod 9` without overlap,
and sum to `9 + 27 = 36 = 4 * 9`. -/
theorem full_register_partition :
    stationaryAxis ∪ activeCircuit = Finset.univ ∧
    Disjoint stationaryAxis activeCircuit ∧
    (∑ x ∈ stationaryAxis, x.val) + (∑ x ∈ activeCircuit, x.val) = 4 * 9 := by
  refine ⟨?_, ?_, ?_⟩
  · ext x
    simp only [stationaryAxis, activeCircuit, Finset.mem_union, Finset.mem_insert,
      Finset.mem_singleton, Finset.mem_univ, iff_true]
    fin_cases x <;> tauto
  · decide
  · decide

/-- Theorem 1.2: Infinite recursive 6-step periodicity `2^(k + 6) = 2^k` in `ZMod 9`,
tracing `[1, 2, 4, 8, 7, 5]` and closing back to `1`. -/
theorem vortex_doubling_orbit :
    (∀ k : ℕ, vortexStep (k + 6) = vortexStep k) ∧
    [vortexStep 0, vortexStep 1, vortexStep 2, vortexStep 3, vortexStep 4, vortexStep 5] = vortexOrbit ∧
    vortexStep 6 = 1 ∧
    ∀ x : ZMod 9, x ∈ activeCircuit ↔ x ∈ vortexOrbit := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro k
    have h_step6 : (2 : ZMod 9) ^ 6 = 1 := by decide
    simp only [vortexStep, pow_add, h_step6, mul_one]
  · decide
  · decide
  · intro x
    simp only [activeCircuit, vortexOrbit, Finset.mem_insert, Finset.mem_singleton,
      List.mem_cons, List.not_mem_nil, or_false]
    fin_cases x <;> tauto

/-- Theorem 1.3: Every prime `p > 3` is forced onto `activeCircuit`, and its square lands on `{1, 4, 7}`. -/
theorem prime_firewall_and_triangle (p : ℕ) (hp : p.Prime) (hp3 : p > 3) :
    (p : ZMod 9) ∈ activeCircuit ∧ ((p : ZMod 9) ^ 2) ∈ primeSquareTriangle := by
  have h_not_dvd : ¬ (3 ∣ p) := by
    intro h
    have h1 := (Nat.Prime.eq_one_or_self_of_dvd hp 3 h).resolve_left (by decide)
    omega
  have h_mod3 : p % 3 ≠ 0 := Nat.dvd_iff_mod_eq_zero.not.mp h_not_dvd
  have h_mod9 : p % 9 ∈ ({1, 2, 4, 5, 7, 8} : Finset ℕ) := by
    simp only [Finset.mem_insert, Finset.mem_singleton]
    omega
  have h_cast : (p : ZMod 9) = ((p % 9 : ℕ) : ZMod 9) := by
    symm
    exact ZMod.natCast_mod p 9
  generalize p % 9 = r at h_mod9 h_cast
  rw [h_cast]
  fin_cases h_mod9 <;> decide

end Base9SelfSealing

namespace Base9ClassicalHarmonics

open Base9SelfSealing

/-- Theorem 2.1: Pythagorean `3-4-5` right triangle bridges `3` (stationary axis)
with `4` and `5` (active circuit), while `2 * 5 = 1` anchors halving symmetry. -/
theorem pythagorean_345_bridge :
    (3 : ZMod 9) ∈ stationaryAxis ∧
    (4 : ZMod 9) ∈ activeCircuit ∧
    (5 : ZMod 9) ∈ activeCircuit ∧
    (3 : ZMod 9) ^ 2 + (4 : ZMod 9) ^ 2 = (5 : ZMod 9) ^ 2 ∧
    (3 : ZMod 9) ^ 2 = 0 ∧
    (4 : ZMod 9) ^ 2 ∈ primeSquareTriangle ∧
    (5 : ZMod 9) ^ 2 ∈ primeSquareTriangle ∧
    (2 : ZMod 9) * 5 = 1 := by
  decide

/-- Theorem 2.2: Every active spoke `x ∈ activeCircuit` is Euclidean-coprime to `9`
and admits an inverse `y ∈ activeCircuit` (`x * y = 1`). -/
theorem euclidean_coprime_and_inverse_closure :
    ∀ x ∈ activeCircuit, Nat.gcd x.val 9 = 1 ∧ ∃ y ∈ activeCircuit, x * y = 1 := by
  decide

/-- Theorem 2.3: Forward doubling (`* 2`) vs. backward halving (`* 5`), exact octave from
fifth and fourth `(3/2) * (4/3) = 2`, and the Pythagorean comma (`3^12 / 2^19 = 531441 / 524288`)
whose numerator collapses to `0` (`9`) in `ZMod 9`. -/
theorem pythagorean_musical_harmonics :
    (∀ k : ℕ, vortexStep (k + 1) * 5 = vortexStep k) ∧
    ((3 : ℚ) / 2) * ((4 : ℚ) / 3) = 2 ∧
    ((3 : ℚ) ^ 12) / ((2 : ℚ) ^ 19) = 531441 / 524288 ∧
    ((531441 : ℕ) : ZMod 9) = 0 ∧
    ((524288 : ℕ) : ZMod 9) = 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro k
    have h_inv : (2 : ZMod 9) * 5 = 1 := by decide
    calc
      vortexStep (k + 1) * 5 = (2 : ZMod 9) ^ k * ((2 : ZMod 9) * 5) := by
        simp only [vortexStep, pow_succ]
        ring
      _ = vortexStep k := by
        rw [h_inv, mul_one, vortexStep]
  · norm_num
  · norm_num
  · decide
  · decide

end Base9ClassicalHarmonics

namespace Base9WaveAnchors

open Base9SelfSealing

/-- Theorem 3.1: Clock-to-base decomposition `12 = 3 * 4 = 9 + 3`, collapsing to `3` in `ZMod 9`,
while the doubling hierarchy `3 * 2^k` stays trapped on `stationaryAxis`. -/
theorem clock_to_base_and_369_ladder :
    (12 : ZMod 9) = 3 ∧
    3 * 4 = 12 ∧
    9 + 3 = 12 ∧
    ∀ k : ℕ, (3 * (2 : ZMod 9) ^ k) ∈ stationaryAxis := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro k
  induction k with
  | zero => decide
  | succ n ih =>
    simp only [stationaryAxis, Finset.mem_insert, Finset.mem_singleton] at ih ⊢
    have h_step : (3 : ZMod 9) * (2 : ZMod 9) ^ (n + 1) = (3 * (2 : ZMod 9) ^ n) * 2 := by
      rw [pow_succ]
      ring
    rw [h_step]
    rcases ih with h0 | h3 | h6
    · rw [h0]; decide
    · rw [h3]; decide
    · rw [h6]; decide

/-- Fast linear-time Fibonacci pair generator in `ZMod 9`. -/
def fibPairMod9 : ℕ → ZMod 9 × ZMod 9
  | 0 => (0, 1)
  | n + 1 =>
    let p := fibPairMod9 n
    (p.2, p.1 + p.2)

/-- Fibonacci sequence modulo 9. -/
def fibMod9 (n : ℕ) : ZMod 9 := (fibPairMod9 n).1

lemma fibMod9_succ_succ (n : ℕ) : fibMod9 (n + 2) = fibMod9 n + fibMod9 (n + 1) := rfl

/-- Theorem 3.2: The Fibonacci sequence modulo 9 is strictly periodic with Pisano period 24,
and opposite half-cycle pairs `k` and `k + 12` sum to `0` (`9`) in `ZMod 9`. -/
theorem pisano_24_and_opposite_halves :
    (∀ k : ℕ, fibMod9 (k + 24) = fibMod9 k) ∧
    (∀ k : ℕ, k < 12 → fibMod9 k + fibMod9 (k + 12) = 0) := by
  refine ⟨?_, ?_⟩
  · intro k
    induction k using Nat.strong_induction_on with
    | ind n ih =>
      match n with
      | 0 => decide
      | 1 => decide
      | m + 2 =>
        have h1 : fibMod9 (m + 24) = fibMod9 m := ih m (by omega)
        have h2 : fibMod9 (m + 1 + 24) = fibMod9 (m + 1) := ih (m + 1) (by omega)
        have h_eq : m + 2 + 24 = (m + 24) + 2 := by ring
        calc
          fibMod9 (m + 2 + 24) = fibMod9 ((m + 24) + 2) := by rw [h_eq]
          _ = fibMod9 (m + 24) + fibMod9 (m + 24 + 1) := fibMod9_succ_succ (m + 24)
          _ = fibMod9 (m + 24) + fibMod9 (m + 1 + 24) := by ring_nf
          _ = fibMod9 m + fibMod9 (m + 1) := by rw [h1, h2]
          _ = fibMod9 (m + 2) := (fibMod9_succ_succ m).symm
  · intro k hk
    interval_cases k <;> decide

/-- Counter-propagating standing wave `e^(iθ) + e^(-iθ)` on the circle. -/
noncomputable def standingWave (θ : ℝ) : ℂ :=
  Complex.exp ((θ : ℂ) * Complex.I) + Complex.exp (-(θ : ℂ) * Complex.I)

/-- Pure algebraic reduction: `e^(iθ) + e^(-iθ) = 2 * cos θ` via Euler's formula. -/
lemma standingWave_eq_two_cos (θ : ℝ) : standingWave θ = 2 * (Real.cos θ : ℂ) := by
  unfold standingWave
  have h_neg_cast : -(θ : ℂ) * Complex.I = (((-θ : ℝ) : ℂ) * Complex.I) := by
    push_cast
    ring
  rw [h_neg_cast, Complex.exp_mul_I, Complex.exp_mul_I]
  rw [← Complex.ofReal_cos, ← Complex.ofReal_sin, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  rw [Real.cos_neg, Real.sin_neg]
  push_cast
  ring

/-- Theorem 3.3: Evaluating the standing wave across the three poles `{0, 3, 6}` of `stationaryAxis`
(`0`, `2π/3`, `4π/3`) yields `+2`, `-1`, `-1`, summing to exact zero displacement (`2 - 1 - 1 = 0`). -/
theorem standing_wave_3axis_equilibrium :
    standingWave (0 * (2 * Real.pi / 9)) = 2 ∧
    standingWave (3 * (2 * Real.pi / 9)) = -1 ∧
    standingWave (6 * (2 * Real.pi / 9)) = -1 ∧
    standingWave (0 * (2 * Real.pi / 9)) +
      standingWave (3 * (2 * Real.pi / 9)) +
      standingWave (6 * (2 * Real.pi / 9)) = 0 := by
  have h0 : standingWave (0 * (2 * Real.pi / 9)) = 2 := by
    rw [standingWave_eq_two_cos]
    have hang : 0 * (2 * Real.pi / 9) = 0 := by ring
    rw [hang, Real.cos_zero]
    norm_num
  have h3 : standingWave (3 * (2 * Real.pi / 9)) = -1 := by
    rw [standingWave_eq_two_cos]
    have hang : 3 * (2 * Real.pi / 9) = Real.pi - Real.pi / 3 := by ring
    rw [hang, Real.cos_pi_sub, Real.cos_pi_div_three]
    norm_num
  have h6 : standingWave (6 * (2 * Real.pi / 9)) = -1 := by
    rw [standingWave_eq_two_cos]
    have hang : 6 * (2 * Real.pi / 9) = Real.pi / 3 + Real.pi := by ring
    rw [hang, Real.cos_add_pi, Real.cos_pi_div_three]
    norm_num
  refine ⟨h0, h3, h6, ?_⟩
  rw [h0, h3, h6]
  norm_num

end Base9WaveAnchors

namespace Base9DirichletLayer

/-- Computable triangle residue predicate `{1, 4, 7}` in `ZMod 9`. -/
def isTriangleSpoke (x : ZMod 9) : Bool :=
  x == 1 || x == 4 || x == 7

lemma isTriangleSpoke_mul (a b : (ZMod 9)ˣ) :
    isTriangleSpoke ((a * b : (ZMod 9)ˣ) : ZMod 9) =
      (isTriangleSpoke (a : ZMod 9) == isTriangleSpoke (b : ZMod 9)) := by
  revert a b
  decide

/-- Concrete quadratic sign character on `(ZMod 9)ˣ` (`{1, 4, 7} -> 1`, `{2, 5, 8} -> -1`). -/
def mod9UnitSign : (ZMod 9)ˣ →* ℂˣ where
  toFun u := if isTriangleSpoke (u : ZMod 9) then 1 else -1
  map_one' := by
    have h1 : isTriangleSpoke (((1 : (ZMod 9)ˣ) : ZMod 9)) = true := by decide
    simp only [h1, ↓reduceIte]
  map_mul' a b := by
    have hm := isTriangleSpoke_mul a b
    cases ha : isTriangleSpoke (a : ZMod 9) <;>
    cases hb : isTriangleSpoke (b : ZMod 9) <;>
    simp_all

/-- Concrete non-principal Dirichlet character modulo 9 vanishing on `{0, 3, 6}`. -/
noncomputable def mod9QuadraticChar : DirichletCharacter ℂ 9 :=
  MulChar.ofUnitHom mod9UnitSign

/-- Explicit unit `2` in `(ZMod 9)ˣ` (`2 * 5 = 1`). -/
def unit2Mod9 : (ZMod 9)ˣ where
  val := 2
  inv := 5
  val_inv := by decide
  inv_val := by decide

/-- Purely algebraic cancellation using Mathlib's built-in character orthogonality
`MulChar.sum_eq_zero_of_ne_one` + `MulChar.map_nonunit` (zero Finset manipulation). -/
theorem dirichlet_mod9_concrete_cancellation :
    mod9QuadraticChar ≠ 1 ∧
    (∀ x ∈ Base9SelfSealing.stationaryAxis, mod9QuadraticChar x = 0) ∧
    (∑ u : (ZMod 9)ˣ, mod9QuadraticChar (u : ZMod 9)) = 0 := by
  have h_ne_one : mod9QuadraticChar ≠ 1 := by
    intro h_eq
    have h2 : mod9QuadraticChar (unit2Mod9 : ZMod 9) =
        (1 : DirichletCharacter ℂ 9) (unit2Mod9 : ZMod 9) := by
      rw [h_eq]
    have h_val : mod9QuadraticChar (unit2Mod9 : ZMod 9) = -1 := by
      unfold mod9QuadraticChar
      rw [MulChar.ofUnitHom_coe]
      simp only [mod9UnitSign, MonoidHom.coe_mk, OneHom.coe_mk]
      have hf : isTriangleSpoke (unit2Mod9 : ZMod 9) = false := by decide
      simp [hf]
    have h_one : (1 : DirichletCharacter ℂ 9) (unit2Mod9 : ZMod 9) = 1 :=
      MulChar.one_apply unit2Mod9.isUnit
    rw [h_val, h_one] at h2
    norm_num at h2
  have h_axis_zero : ∀ x ∈ Base9SelfSealing.stationaryAxis, mod9QuadraticChar x = 0 := by
    intro x hx
    apply MulChar.map_nonunit
    revert x hx
    decide
  refine ⟨h_ne_one, h_axis_zero, ?_⟩
  have h_full : (∑ x : ZMod 9, mod9QuadraticChar x) = 0 :=
    MulChar.sum_eq_zero_of_ne_one h_ne_one
  have h_split : (∑ x : ZMod 9, mod9QuadraticChar x) =
      (∑ x ∈ Base9SelfSealing.stationaryAxis, mod9QuadraticChar x) +
      (∑ x ∈ Base9SelfSealing.activeCircuit, mod9QuadraticChar x) := by
    rw [← Finset.sum_union Base9SelfSealing.full_register_partition.2.1,
      Base9SelfSealing.full_register_partition.1]
  have h_axis_sum : (∑ x ∈ Base9SelfSealing.stationaryAxis, mod9QuadraticChar x) = 0 :=
    Finset.sum_eq_zero h_axis_zero
  have h_act_eq : (∑ u : (ZMod 9)ˣ, mod9QuadraticChar (u : ZMod 9)) =
      (∑ x ∈ Base9SelfSealing.activeCircuit, mod9QuadraticChar x) := by
    refine Finset.sum_bij (fun (u : (ZMod 9)ˣ) _ => (u : ZMod 9)) ?_ ?_ ?_ ?_
    · intro u _
      have hu : IsUnit (u : ZMod 9) := u.isUnit
      revert u hu
      decide
    · intro u₁ _ u₂ _ h
      exact Units.val_injective h
    · intro x hx
      have h_cop : IsUnit x := by
        revert x hx
        decide
      exact ⟨h_cop.unit, Finset.mem_univ _, h_cop.unit_spec⟩
    · intro u _
      rfl
  rw [h_act_eq]
  linear_combination h_full - h_split - h_axis_sum

end Base9DirichletLayer

namespace Base9RiemannLayer

/-- Reflection involution `s <-> 1 - s` centered at the `0.5` critical line. -/
def criticalReflection (s : ℂ) : ℂ := 1 - s

/-- Theorem 5.1: `criticalReflection` is an exact involution with unique fixed point `1/2`,
preserving `completedRiemannZeta` values and non-trivial zeros across `s <-> 1 - s`. -/
theorem completedRiemannZeta_reflection_closure :
    (∀ s : ℂ, criticalReflection (criticalReflection s) = s) ∧
    (∀ s : ℂ, criticalReflection s = s ↔ s = (1 / 2 : ℂ)) ∧
    (∀ s : ℂ, completedRiemannZeta (criticalReflection s) = completedRiemannZeta s) ∧
    (∀ s : ℂ, completedRiemannZeta s = 0 → completedRiemannZeta (criticalReflection s) = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro s
    unfold criticalReflection
    ring
  · intro s
    unfold criticalReflection
    constructor
    · intro h
      linear_combination -(1 / 2 : ℂ) * h
    · intro h
      rw [h]
      norm_num
  · intro s
    unfold criticalReflection
    exact completedRiemannZeta_one_sub s
  · intro s hs
    unfold criticalReflection
    rw [completedRiemannZeta_one_sub s, hs]

end Base9RiemannLayer

namespace Base9GeometricLayer

/-- Complex phase wrapping `u ∈ ℝ` onto the unit circle `e^(2πiu)`. -/
noncomputable def torusPhase (u : ℝ) : ℂ :=
  Complex.exp (2 * Real.pi * (u : ℂ) * Complex.I)

/-- Discrete angular spoke `k * (2π / 9)` (`k * 40°`). -/
noncomputable def spokeAngle (k : ℕ) : ℝ :=
  (k : ℝ) * (2 * Real.pi / 9)

/-- Radial inverse-square intensity `I(r) = 1 / r^2` for `r > 0`. -/
noncomputable def radialIntensity (r : ℝ) : ℝ :=
  1 / (r ^ 2)

/-- Theorem 6.1: Periodic unit-circle phase closure (`u + 1` wraps to `u`), full 9-spoke return
(`exp(i * spokeAngle 9) = 1`), and inverse-square radial scaling `I(k * r) = I(r) / k^2`. -/
theorem torus_and_inverse_square_closure :
    (∀ u : ℝ, torusPhase (u + 1) = torusPhase u) ∧
    Complex.exp ((spokeAngle 9 : ℂ) * Complex.I) = 1 ∧
    (∀ (r k : ℝ), 0 < r → 0 < k → radialIntensity (k * r) = radialIntensity r / (k ^ 2)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro u
    unfold torusPhase
    have h_expand : 2 * Real.pi * ((u + 1 : ℝ) : ℂ) * Complex.I =
        2 * Real.pi * (u : ℂ) * Complex.I + 2 * Real.pi * Complex.I := by
      push_cast
      ring
    rw [h_expand, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
  · unfold spokeAngle
    have h_angle : ((9 : ℕ) : ℝ) * (2 * Real.pi / 9) = 2 * Real.pi := by
      push_cast
      ring
    rw [h_angle, Complex.ofReal_mul, Complex.ofReal_ofNat, Complex.exp_two_pi_mul_I]
  · intro r k hr hk
    unfold radialIntensity
    have hr0 : r ≠ 0 := ne_of_gt hr
    have hk0 : k ≠ 0 := ne_of_gt hk
    field_simp [hr0, hk0]

end Base9GeometricLayer

namespace Base9UnifiedSynthesis

open Base9SelfSealing Base9ClassicalHarmonics Base9WaveAnchors
open Base9DirichletLayer Base9RiemannLayer Base9GeometricLayer

/-- Master Self-Sealing Synthesis Theorem (`v34`):
Chains the 9-point register partition, 6-step doubling orbit, prime firewall,
Pythagorean 3-4-5 bridge, Euclidean coprimality, musical comma harmonics,
24-step Fibonacci Pisano cycle, 3-axis standing-wave equilibrium,
Dirichlet character cancellation, Riemann critical-line reflection,
and toroidal inverse-square scaling into one unified proof. -/
theorem unified_base9_self_sealing_synthesis
    (p : ℕ) (hp : p.Prime) (hp3 : p > 3)
    (s : ℂ) (hs : completedRiemannZeta s = 0)
    (r k : ℝ) (hr : 0 < r) (hk : 0 < k) :
    (stationaryAxis ∪ activeCircuit = Finset.univ ∧ Disjoint stationaryAxis activeCircuit) ∧
    (∀ n : ℕ, vortexStep (n + 6) = vortexStep n) ∧
    ((p : ZMod 9) ∈ activeCircuit ∧ ((p : ZMod 9) ^ 2) ∈ primeSquareTriangle) ∧
    ((3 : ZMod 9) ^ 2 + (4 : ZMod 9) ^ 2 = (5 : ZMod 9) ^ 2 ∧
      Nat.gcd (p % 9) 9 = 1 ∧
      ((531441 : ℕ) : ZMod 9) = 0) ∧
    ((∀ n : ℕ, fibMod9 (n + 24) = fibMod9 n) ∧
      standingWave (0 * (2 * Real.pi / 9)) +
      standingWave (3 * (2 * Real.pi / 9)) +
      standingWave (6 * (2 * Real.pi / 9)) = 0) ∧
    (∑ u : (ZMod 9)ˣ, mod9QuadraticChar (u : ZMod 9)) = 0 ∧
    completedRiemannZeta (criticalReflection s) = 0 ∧
    (Complex.exp ((spokeAngle 9 : ℂ) * Complex.I) = 1 ∧
      radialIntensity (k * r) = radialIntensity r / (k ^ 2)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨full_register_partition.1, full_register_partition.2.1⟩
  · exact vortex_doubling_orbit.1
  · exact prime_firewall_and_triangle p hp hp3
  · refine ⟨pythagorean_345_bridge.2.2.2.1, ?_, pythagorean_musical_harmonics.2.2.2.1⟩
    have hp_act : (p : ZMod 9) ∈ activeCircuit := (prime_firewall_and_triangle p hp hp3).1
    have h_gcd := euclidean_coprime_and_inverse_closure (p : ZMod 9) hp_act
    simpa [ZMod.val_natCast] using h_gcd.1
  · exact ⟨pisano_24_and_opposite_halves.1, standing_wave_3axis_equilibrium.2.2.2⟩
  · exact dirichlet_mod9_concrete_cancellation.2.2
  · exact completedRiemannZeta_reflection_closure.2.2.2 s hs
  · exact ⟨torus_and_inverse_square_closure.2.1, torus_and_inverse_square_closure.2.2 r k hr hk⟩

#check unified_base9_self_sealing_synthesis
#print axioms unified_base9_self_sealing_synthesis

end Base9UnifiedSynthesis
