import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic

/-!
# Integer identities, a cube root of unity, and Gell-Mann matrix commutators (`YangMillsSU3_Standalone`)
Standalone Lean 4 + Mathlib module containing:
1. `three_sq_eight_plus_one_and_angle_products`: `3^2 = 9`, `3^2 - 1 = 8`, `8 + 1 = 9`,
   `1 + 7 + 1 = 9`, `4 * 90 = 360`, and `360 = 40 * 9`.
2. `exp_two_pi_div_three_cube_and_sum_zero`: for `ω = exp(2πi / 3)`, `ω ^ 3 = 1`, `ω ≠ 1`,
   and `1 + ω + ω ^ 2 = 0`.
3. `gell_mann_trace_zero_and_commutator_eq`: the matrices named `gellMann1`, `gellMann2`,
   and `gellMann3` are traceless, `[λ₁, λ₂] = (2i) • λ₃`, the `(0,0)` entry is `2i`,
   and the commutator is nonzero.
-/

namespace Base9YangMillsSU3

/-- The natural number `N^2`. -/
def unitaryDim (N : ℕ) : ℕ := N ^ 2

/-- The natural number `N^2 - 1`. -/
def specialUnitaryDim (N : ℕ) : ℕ := N ^ 2 - 1

/-- `3^2 = 9`, `3^2 - 1 = 8`, `8 + 1 = 9`, `1 + 7 + 1 = 9`, `4 * 90 = 360`, and `360 = 40 * 9`. -/
theorem three_sq_eight_plus_one_and_angle_products :
    unitaryDim 3 = 9 ∧
    specialUnitaryDim 3 = 8 ∧
    specialUnitaryDim 3 + 1 = unitaryDim 3 ∧
    1 + 7 + 1 = unitaryDim 3 ∧
    4 * 90 = 360 ∧
    360 = 40 * 9 := by
  decide

/-- The complex number `exp(i * 3 * (2π / 9)) = exp(2πi / 3)`. -/
noncomputable def su3CenterGenerator : ℂ :=
  Complex.exp (((3 : ℝ) * (2 * Real.pi / 9) : ℝ) * Complex.I)

/-- For `ω = su3CenterGenerator`: `ω ^ 3 = 1`, `ω ≠ 1`, and `1 + ω + ω ^ 2 = 0`. -/
theorem exp_two_pi_div_three_cube_and_sum_zero :
    su3CenterGenerator ^ 3 = 1 ∧
    su3CenterGenerator ≠ 1 ∧
    1 + su3CenterGenerator + su3CenterGenerator ^ 2 = 0 := by
  have h_angle : (3 : ℝ) * (2 * Real.pi / 9) = 2 * Real.pi / 3 := by ring
  have h_cube : su3CenterGenerator ^ 3 = 1 := by
    unfold su3CenterGenerator
    rw [← Complex.exp_natCast_mul]
    have h_exp : ((3 : ℕ) : ℂ) * (((3 : ℝ) * (2 * Real.pi / 9) : ℝ) * Complex.I) =
        2 * Real.pi * Complex.I := by
      push_cast
      ring
    rw [h_exp, Complex.exp_two_pi_mul_I]
  have h_ne_one : su3CenterGenerator ≠ 1 := by
    intro h1
    have hre := congr_arg Complex.re h1
    unfold su3CenterGenerator at hre
    rw [h_angle, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin] at hre
    simp only [Complex.add_re, Complex.ofReal_re, Complex.mul_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, mul_zero, mul_one, sub_self, add_zero, Complex.one_re] at hre
    have h_cos : Real.cos (2 * Real.pi / 3) = -(1 / 2) := by
      have h_sub : 2 * Real.pi / 3 = Real.pi - Real.pi / 3 := by ring
      rw [h_sub, Real.cos_pi_sub, Real.cos_pi_div_three]
    linarith
  have h_sum : 1 + su3CenterGenerator + su3CenterGenerator ^ 2 = 0 := by
    have h_fac : (su3CenterGenerator - 1) * (1 + su3CenterGenerator + su3CenterGenerator ^ 2) =
        su3CenterGenerator ^ 3 - 1 := by ring
    rw [h_cube, sub_self] at h_fac
    exact (mul_eq_zero.mp h_fac).resolve_left (sub_ne_zero.mpr h_ne_one)
  exact ⟨h_cube, h_ne_one, h_sum⟩

/-- Gell-Mann generator `λ₁` in `Matrix (Fin 3) (Fin 3) ℂ`. -/
noncomputable def gellMann1 : Matrix (Fin 3) (Fin 3) ℂ :=
  !![0, 1, 0;
     1, 0, 0;
     0, 0, 0]

/-- Gell-Mann generator `λ₂` in `Matrix (Fin 3) (Fin 3) ℂ`. -/
noncomputable def gellMann2 : Matrix (Fin 3) (Fin 3) ℂ :=
  !![0, -Complex.I, 0;
     Complex.I, 0, 0;
     0, 0, 0]

/-- Gell-Mann generator `λ₃` (diagonal isospin Cartan generator) in `Matrix (Fin 3) (Fin 3) ℂ`. -/
noncomputable def gellMann3 : Matrix (Fin 3) (Fin 3) ℂ :=
  !![1, 0, 0;
     0, -1, 0;
     0, 0, 0]

/-- Matrix Lie bracket `[A, B] = A * B - B * A`. -/
noncomputable def lieCommutator (A B : Matrix (Fin 3) (Fin 3) ℂ) : Matrix (Fin 3) (Fin 3) ℂ :=
  A * B - B * A

/-- `gellMann1`, `gellMann2`, and `gellMann3` have trace `0`;
`[gellMann1, gellMann2] = (2i) • gellMann3`; the `(0,0)` entry of the commutator is `2i`;
and the commutator is not the zero matrix. -/
theorem gell_mann_trace_zero_and_commutator_eq :
    Matrix.trace gellMann1 = 0 ∧
    Matrix.trace gellMann2 = 0 ∧
    Matrix.trace gellMann3 = 0 ∧
    lieCommutator gellMann1 gellMann2 = (2 * Complex.I) • gellMann3 ∧
    (lieCommutator gellMann1 gellMann2) 0 0 = 2 * Complex.I ∧
    lieCommutator gellMann1 gellMann2 ≠ 0 := by
  have h_tr1 : Matrix.trace gellMann1 = 0 := by
    simp [Matrix.trace, Fin.sum_univ_three, gellMann1]
  have h_tr2 : Matrix.trace gellMann2 = 0 := by
    simp [Matrix.trace, Fin.sum_univ_three, gellMann2]
  have h_tr3 : Matrix.trace gellMann3 = 0 := by
    simp [Matrix.trace, Fin.sum_univ_three, gellMann3]
  have h_bracket : lieCommutator gellMann1 gellMann2 = (2 * Complex.I) • gellMann3 := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [lieCommutator, gellMann1, gellMann2, gellMann3] <;> ring
  have h_00 : (lieCommutator gellMann1 gellMann2) 0 0 = 2 * Complex.I := by
    rw [h_bracket]
    simp [gellMann3]
  have h_ne0 : lieCommutator gellMann1 gellMann2 ≠ 0 := by
    intro h0
    have h00 : (lieCommutator gellMann1 gellMann2) 0 0 = (0 : Matrix (Fin 3) (Fin 3) ℂ) 0 0 := by
      rw [h0]
    rw [h_00, Matrix.zero_apply] at h00
    have hi : (2 * Complex.I).im = (0 : ℂ).im := congr_arg Complex.im h00
    simp at hi
  exact ⟨h_tr1, h_tr2, h_tr3, h_bracket, h_00, h_ne0⟩

#check three_sq_eight_plus_one_and_angle_products
#check exp_two_pi_div_three_cube_and_sum_zero
#check gell_mann_trace_zero_and_commutator_eq

#print axioms three_sq_eight_plus_one_and_angle_products
#print axioms exp_two_pi_div_three_cube_and_sum_zero
#print axioms gell_mann_trace_zero_and_commutator_eq

end Base9YangMillsSU3
