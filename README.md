# Base-9 Geometric Origin: Visual Axioms, 3-Axis Symmetry & Harmonic Synthesis

> **Status: Work in Progress** — An independent, solo research project translating hand-drawn geometric sketches into machine-checked mathematics using **Lean 4 + Mathlib**.

## Verify Live in Your Browser

- [Run `Base9GeometricOrigin_v1.lean` Live in Lean 4](https://live.lean-lang.org/#url=https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/Base9GeometricOrigin_v1.lean)

---

## Core Thesis

A simple geometric seed (`1³ = 1`) partitioned by `7` interior strata across `4` orthogonal `90°` turns naturally produces a **self-sealing base-9 coordinate system**. Within this register, a stationary 3-axis spine (`{0, 3, 6}`) anchors standing-wave equilibrium while an active 6-spoke doubling circuit (`{1, 2, 4, 5, 7, 8}`) carries all primes greater than `3`, musical comma ratios, and analytic symmetries without external constants.

Every theorem in **`Base9GeometricOrigin_v1.lean`** is formally verified from the ground up with:
- **Zero `sorry` placeholders**
- **Zero `native_decide` shortcuts**
- **Standard logical axioms only** (`propext`, `Classical.choice`, `Quot.sound`)

---

## Ground-Up Proof Architecture (`Base9GeometricOrigin_v1.lean`)

1. **Visual Seed & Strata (`Base9VisualOrigin`)**
   - Formalizes the `1³` seed, `7` interior strata yielding `9` boundary points and `8` intervals (`1 + 7 + 1 = 9`), and a 3D cube's `6` faces plus `3` internal axes (`6 + 3 = 9`).
   - Proves complete graph `K_9` saturation at `36` edges (`9` choose `2`), bilateral 5-fold mirror symmetry (`10` intervals across `11` ticks), `.9 = 1` unit inversion (`9/10 + 1/10 = 1`), and `4.5 + 4.5 = 9.0` quadrant balance.

2. **9-Point Register Partition (`Base9Register`)**
   - Splits `ZMod 9` into the stationary spine `{0, 3, 6}` (summing to `9`) and the active circuit `{1, 2, 4, 5, 7, 8}` (summing to `27`), matching `9 + 27 = 36` edges of `K_9`.

3. **Recursive Doubling & Prime Firewall (`Base9Dynamics`)**
   - Proves infinite 6-step periodicity (`2^(k + 6) = 2^k`) cycling through `[1, 2, 4, 8, 7, 5]`.
   - Forces every prime `p > 3` onto the active circuit and maps its square onto the equilateral residue triangle `{1, 4, 7}`.

4. **Pythagorean & Musical Harmonics (`Base9Harmonics`)**
   - Embeds the `3-4-5` right triangle across the axis and circuit, establishes Euclidean coprimality and modular inverses (`2 * 5 = 1`), and collapses the Pythagorean comma numerator (`531441`) to `0` (`9`) in `ZMod 9`.

5. **Wave Cycles & Nodal Equilibrium (`Base9WaveCycles`)**
   - Proves `3 * 2^k` remains trapped on `{0, 3, 6}`, verifies the 24-step Fibonacci Pisano cycle with opposite half-cycle cancellation, and proves zero net displacement (`+2 - 1 - 1 = 0`) for standing waves across `{0, 3, 6}`.

6. **Analytic & Toroidal Layers (`Base9AnalyticLayers`)**
   - Constructs a concrete non-principal mod-9 Dirichlet character vanishing on `{0, 3, 6}` and canceling across all `6` units.
   - Verifies Riemann critical-line reflection symmetry (`s ↔ 1 - s`) across `Re(s) = 1/2`, `9 × 40° = 2π` toroidal phase return, and `1 / r²` radial scaling.

7. **Unified Synthesis (`Base9UnifiedSynthesis`)**
   - Chains all 15 theorems into one single master proof (`unified_base9_geometric_origin`) accompanied by `#check` and `#print axioms` verification receipts.

---

## Repository Contents

- `Base9GeometricOrigin_v1.lean` — Complete ground-up Lean 4 formalization (`v1` series).
- `Base9SelfSealing_v18.lean` — Earlier formalization milestone.
- `Base9_Geometric_System_Field_Guide.pdf` — Visual diagrams, divisor tables, and geometric notes.

---

*Note: This repository is actively developed by an individual researcher. Definitions, visual diagrams, and Lean formalizations are continuously refined as new geometric layers are verified.*
