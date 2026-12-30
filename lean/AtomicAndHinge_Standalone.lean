import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# Base-9 odd sums, `<5>` pairing, and prime 137 (`AtomicAndHinge_Standalone`)
Standalone Lean 4 + Mathlib module containing:
1. `odd_sum_eq_sq_and_two_mul_sq_values`: sum of the first `n` values of `2ℓ + 1` equals `n^2`, and `2n^2` equals `2, 8, 18, 32` for `n = 1, 2, 3, 4`
2. `five_hinge_palindrome_symmetry`: Bilateral `<5>`-hinge pairing (`1+9 = 2+8 = 3+7 = 4+6 = 2 * 5`), `ZMod 9` additive inverse closure on `activeCircuit`, halving `2 * 5 = 1`, & `5^2 ∈ {1, 4, 7}`
3. `prime_137_mod_nine_eq_two`: Prime `137 > 3` landing on `2 ∈ activeCircuit` with `137^2 = 4 ∈ primeSquareTriangle`
-/

namespace Base9AtomicAndHinge

/-- Stationary 3-axis poles (`{0, 3, 6}`) in `ZMod 9`. -/
def stationaryAxis : Finset (ZMod 9) := {0, 3, 6}

/-- Active 6-spoke prime-carrying circuit (`{1, 2, 4, 5, 7, 8}`) in `ZMod 9`. -/
def activeCircuit : Finset (ZMod 9) := {1, 2, 4, 5, 7, 8}

/-- Equilateral triangle of quadratic residues (`{1, 4, 7}`) in `ZMod 9`. -/
def primeSquareTriangle : Finset (ZMod 9) := {1, 4, 7}

/-- The odd natural number `2ℓ + 1`. -/
def subshellOrbitals (l : ℕ) : ℕ := 2 * l + 1

/-- The natural number `2n^2`. -/
def shellElectronCapacity (n : ℕ) : ℕ := 2 * n ^ 2

/-- The first `n` values of `2ℓ + 1` sum to `n^2`. -/
lemma sum_range_two_mul_add_one_eq_sq (n : ℕ) :
    (∑ l ∈ Finset.range n, subshellOrbitals l) = n ^ 2 := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, ih]
    unfold subshellOrbitals
    ring

/-- The first `n` values of `2ℓ + 1` sum to `n^2`, and `2n^2` equals `2`, `8`, `18`, and `32`
for `n = 1, 2, 3, 4`, with `2 * 3^2 = 2 * 9`. -/
theorem odd_sum_eq_sq_and_two_mul_sq_values :
    (∀ n : ℕ, (∑ l ∈ Finset.range n, subshellOrbitals l) = n ^ 2) ∧
    shellElectronCapacity 1 = 2 ∧
    shellElectronCapacity 2 = 8 ∧
    shellElectronCapacity 3 = 18 ∧
    shellElectronCapacity 3 = 2 * 9 ∧
    shellElectronCapacity 4 = 32 := by
  exact ⟨sum_range_two_mul_add_one_eq_sq, rfl, rfl, rfl, rfl, rfl⟩

/-- Theorem 13.2 (`1(234<5>678)9` Symmetric `<5>`-Hinge):
Formalizes bilateral pairing around the `<5>` pivot (`1 + 9 = 2 + 8 = 3 + 7 = 4 + 6 = 2 * 5`),
proves every spoke `x ∈ activeCircuit` pairs with `9 - x ∈ activeCircuit` to cancel to `0` (`9`)
in `ZMod 9`, and verifies multiplicative halving (`2 * 5 = 1`) and `5^2 ∈ {1, 4, 7}`. -/
theorem five_hinge_palindrome_symmetry :
    (1 + 9 = 2 * 5 ∧ 2 + 8 = 2 * 5 ∧ 3 + 7 = 2 * 5 ∧ 4 + 6 = 2 * 5) ∧
    (∀ x ∈ activeCircuit, (9 - x) ∈ activeCircuit ∧ x + (9 - x) = 0) ∧
    (2 : ZMod 9) * 5 = 1 ∧
    ((5 : ZMod 9) ^ 2) ∈ primeSquareTriangle := by
  decide

/-- `137` is prime and `> 3`, `(137 : ZMod 9) = 2 ∈ activeCircuit`,
`(137 : ZMod 9) ∉ stationaryAxis`, and `((137 : ZMod 9) ^ 2) = 4 ∈ primeSquareTriangle`. -/
theorem prime_137_mod_nine_eq_two :
    Nat.Prime 137 ∧
    137 > 3 ∧
    (137 : ZMod 9) = 2 ∧
    (137 : ZMod 9) ∈ activeCircuit ∧
    (137 : ZMod 9) ∉ stationaryAxis ∧
    ((137 : ZMod 9) ^ 2) = 4 ∧
    ((137 : ZMod 9) ^ 2) ∈ primeSquareTriangle := by
  refine ⟨by norm_num, by decide, by decide, by decide, by decide, by decide, by decide⟩

#check odd_sum_eq_sq_and_two_mul_sq_values
#check five_hinge_palindrome_symmetry
#check prime_137_mod_nine_eq_two

#print axioms odd_sum_eq_sq_and_two_mul_sq_values
#print axioms five_hinge_palindrome_symmetry
#print axioms prime_137_mod_nine_eq_two

end Base9AtomicAndHinge
