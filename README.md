# Base-9 Geometric Origin: Visual Axioms, 3-Axis Symmetry & Harmonic Synthesis

[![Live Demos](https://img.shields.io/badge/Live%20Demos-GitHub%20Pages-38bdf8?style=flat-square)](https://sigh-mod9.github.io/UCM/)
[![Live Lean 4 Proof](https://img.shields.io/badge/Live%20Lean%204-Proof-f5b041?style=flat-square)](https://live.lean-lang.org/#url=https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)
[![Lean 4 CI](https://github.com/Sigh-Mod9/UCM/actions/workflows/lean-ci.yml/badge.svg)](https://github.com/Sigh-Mod9/UCM/actions/workflows/lean-ci.yml)
[![MIT License](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](LICENSE)
[![X @Sol_Sigh](https://img.shields.io/badge/X-@Sol__Sigh-111111?style=flat-square&logo=x&logoColor=white)](https://x.com/Sol_Sigh)

**The Universal Constant Model.**
A primal geometry of Mod-9 (`3–6–9`) cycles and the Base-12 clock—formalized in Lean 4 and explored through live harmonic and toroidal visualizers.

<p align="center">
  <a href="https://sigh-mod9.github.io/UCM/">
    <img src="docs/previews/og-preview.jpg" alt="UCM gallery preview: toroidal standing wave, harmonic wheel, D-centered 3-octave harmony wheel, and 3D helix" width="920">
  </a>
</p>

<p align="center">
  <a href="https://sigh-mod9.github.io/UCM/demos/ToroidalPrimeStandingWave_3D.html">
    <img src="docs/previews/ToroidalPrimeStandingWave_3D.webp" alt="3D toroidal prime standing wave demo" width="30%">
  </a>
  <a href="https://sigh-mod9.github.io/UCM/demos/HarmonicPeriodicWheel_2D_9Octaves.html">
    <img src="docs/previews/HarmonicPeriodicWheel_2D_9Octaves.webp" alt="2D harmonic periodic wheel demo" width="30%">
  </a>
  <a href="https://sigh-mod9.github.io/UCM/demos/Geoctave.html">
    <img src="docs/previews/Geoctave.webp" alt="D-centered 3-octave harmony wheel demo" width="30%">
  </a>
</p>

<p align="center">
  Author / Follow: <a href="https://x.com/Sol_Sigh">@Sol_Sigh</a> on X
</p>

> **Status: Work in Progress** — An independent, solo research project translating hand-drawn geometric sketches into machine-checked mathematics using **Lean 4 + Mathlib**.

## Verify Live in Your Browser

- [Interactive demo gallery (GitHub Pages)](https://sigh-mod9.github.io/UCM/)
- [Run `lean/Base9GeometricOrigin_v4.lean` Live in Lean 4](https://live.lean-lang.org/#url=https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)
- [Raw `lean/Base9GeometricOrigin_v4.lean`](https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)

---

## Core Thesis

The construction starts from the unit seed `1 × 1 = 1` (`1³ = 1`). Seven interior strata between the endpoints produce nine boundary nodes and eight intervals (`1 + 7 + 1 = 9`). Nine tenths plus one tenth seals the unit: `9/10 + 1/10 = 1`. That fencepost step is the `9 → 8` closure used throughout the model: a 9-point cycle folds into an 8-interval container, the `.9` share remains inside the register, and a `.1` remainder is shed at the boundary.

The same midpoint pattern is written as the dual-wing bracket `0[1(234<5/5>678)9]10`. Counting the shared `5` twice gives twelve positions (`0, 1, 2, 3, 4, 5 | 5, 6, 7, 8, 9, 10`) across the eleven distinct integers `0` through `10`. After that twelfth position, the next step is read as an outward radial leap that lifts the planar cycle into helical depth and an ascending ladder. Nested scales `10^{-(d+1)}` then repeat the shed `.1` at finer resolution. Lean 4 machine-checks the seed, the 7-strata fencepost, `.9 + .1 = 1`, and the infinite strata cascade in [`lean/Base9GeometricOrigin_v4.lean`](lean/Base9GeometricOrigin_v4.lean). The reading of accumulated `.1` remainders as an ambient field whose inward pressure (`Push ↔ Resistance`) torques ideal lattices into chiral twists and orbital inclinations is geometric interpretation. [`TwistedMod12PrimeHelix_2000Rings.html`](https://sigh-mod9.github.io/UCM/demos/TwistedMod12PrimeHelix_2000Rings.html) draws that helical lift as the Mod-12 Fractal Prime–Even Ladder through `#777`. [`Mod12PrimeEvenTorus_777.html`](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_777.html) draws the same `#1 → #777` span as a straight Mod-12 Prime–Even Torus with no fractal fold; Merge closes that ladder into a seamless torus and sends `0` to dead center as an always-visible white point.

Inside the sealed register, `ZMod 9` partitions into a stationary 3-axis spine `{0, 3, 6}` (summing to `9`) and an active 6-spoke doubling circuit `{1, 2, 4, 5, 7, 8}` (summing to `27`). Recursive doubling `2^k mod 9` cycles through `[1, 2, 4, 8, 7, 5]`. Every prime `p > 3` lands on that active circuit, and every such square lands on `{1, 4, 7}`. Those statements, together with the Pythagorean comma, 24-step Pisano loop, Dirichlet cancellation, Riemann reflection, golden-ratio seal, and `2π` closure, are the machine-checked core of the project.

Every theorem in **`lean/Base9GeometricOrigin_v4.lean`** is formally verified from the ground up with:
- **Zero `sorry` placeholders**
- **Zero `native_decide` shortcuts**
- **Standard logical axioms only** (`propext`, `Classical.choice`, `Quot.sound`)

The current `v4` file contains **22 theorems** (21 component theorems chained into one master synthesis). Companion files in [`lean/`](lean/) extend the same register into atomic shells, dimensional ladders, Russell octave waves, and `SU(3)` partitions.

From that Mod-9 core the demos lift the register onto a 12-spoke wheel. Twelve is the least common multiple of the crystallographic rotation orders: `LCM(2, 3, 4, 6) = 12`, so one wheel houses `2`-fold `180°`, `3`-fold `120°`, `4`-fold `90°`, and `6`-fold `60°` locks. Five-fold `72°` steps and seven-fold `360/7 ≈ 51.428571°` steps sit outside that crystal set; the golden-ratio layer in `v4` treats the pentagonal identities separately, and [`Sacred9.html`](https://sigh-mod9.github.io/UCM/demos/Sacred9.html) draws the `360/7` tangent as a visual preset.

**9 → 1 Circle Decomposition.** Each fold partitions the same `360°` circle. `360° / 7 = 51.428571...°` is a rational with a repeating decimal expansion whose `1/7` cycle has period 6: `142857`.

| Fold | Partition | Geometric reading |
| --- | --- | --- |
| `10` | `10 = 5 × 2`; `10 × 36° = 360°` | Decimal outer frame (`5`-fold asymmetry paired with `2`-fold inversion) |
| `9` | `9 × 40° = 360°` | Full closure (cube/nonagon 9-step dimensional cycle) |
| `8` | `8 × 45° = 360°` | Octet, cube vertices, octave, and octant/quadrant bridge |
| `7` | `7 × 51.428571...° = 360°` (`360° / 7`, repeating decimal) | The non-divisor repeating tangent leap (the 7 unique flavors) |
| `6` | `6 × 60° = 360°` | The 6 spokes of the 3 axes; sexagesimal/hexagonal symmetry |
| `5` | `5 × 72° = 360°` | The asymmetry fold, creating downstream chiral/structural changes |
| `4` | `4 × 90° = 360°` | The 4 corners of the square (orthogonal cardinal cross) |
| `3` | `3 × 120° = 360°` | The 3 axes, tips of the equilateral triangle (tri-phasic equilibrium) |
| `2` | `2 × 180° = 360°` | The diametric inversion line (polarity axis) |
| `1` | `1 × 360° = 360°` | The seed (undivided source unity) |

**Polarity & Magnetic Field Geometry (`2 × 180°` Inversion).** Within that decomposition, the `2 × 180°` partition establishes the foundational **dipole polarity axis**—splitting the sealed register across its diameter into two equal, opposing phase states (`Push` vs. `Resistance`, mirrored arithmetically in the `12 + 12` Pisano half-cycle inversion, where opposite terms sum to `0` (`9`), i.e. `x ↔ −x ≡ 9 − x` (mod 9)). Because both poles remain bound inside a single closed `360°` container, neither state can exist as an isolated monopole: outward flux emerging from one `180°` pole is forced to curve across the `4 × 90°` orthogonal quadrants and re-enter the inverse pole on the opposite side. In the project's geometric interpretation, lifting that `2 × 180°` dipole loop into 3D helical and toroidal closure ([`Mod12PrimeEvenTorus_777.html`](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_777.html) and [`ToroidalPrimeStandingWave_3D.html`](https://sigh-mod9.github.io/UCM/demos/ToroidalPrimeStandingWave_3D.html)) models how continuous inverse-polarity return flow evolves into **closed magnetic field lines**—circulating poloidally through the compressed inner eye and returning over the outer toroidal shell.

**Two-Sided Planetary-to-Solar Flux Gradient.** As a physical reading of that dipole return, Earth sits between solar fusion photons and charged plasma pouring in from above—trapped and spun by the magnetosphere into circulating ring currents and radiation belts—and Earth's own core dynamo, folding materials, and outgassing pushing up from below. The two fluxes meet across stacked pressure, temperature, and ionization phase boundaries from core to crust to atmosphere to ionosphere, a layered structure that scales self-similarly to the Sun's own plasma boundaries (core, radiative zone, convective zone, corona, heliopause).

The D-centered periodic wheels place eight main families on the seven natural spokes plus `C#`, and pack each 10-element transition expansion onto the four sharp hinges `D#`, `F#`, `G#`, and `A#` in a `3-3-2-2` split: two `1<1>1` triads and two split-half duos, with `β⁻` phase-hold nodes keeping the main columns in register. Along each radial pillar the observed steps are `8, 8, 18, 18, 32` (for example `H → F → Cl → Br → I → At`). [`lean/AtomicAndHinge_Standalone.lean`](lean/AtomicAndHinge_Standalone.lean) machine-checks the related shell capacities `2n² = 2, 8, 18, 32`. The wheel packing itself is the layout used by [`HarmonicPeriodicWheel_2D_9Octaves.html`](https://sigh-mod9.github.io/UCM/demos/HarmonicPeriodicWheel_2D_9Octaves.html) and [`HelicalPeriodicSpiral_3D_9Octaves.html`](https://sigh-mod9.github.io/UCM/demos/HelicalPeriodicSpiral_3D_9Octaves.html).

On the same 12-spoke lattice, every prime `p > 3` occupies one of the four residues coprime to `12`: `{1, 5, 7, 11}`, labeled `D#`, `G`, `A`, and `C#` in the demos. With `30°` per spoke those strands sit at `30°`, `150°`, `210°`, and `330°`, forming `60°` minor gaps (`11–1` and `5–7`), `120°` major gaps (`1–5` and `7–11`), and diametric pairs `S1 ↔ S7` and `S5 ↔ S11`. Twin primes greater than `3` appear only as `(5, 7)` on one ring or `(11, 1)` across consecutive rings, which the torus demo draws as rungs. The fractal prime–even ladder uses a `0.0°–180.0°` helical twist slider; `34.3°` (`360 / 34.3 ≈ 10.5` rings per turn) remains the B-DNA pitch used as a visual reference.

**Ideal Discrete Scaffold vs. Environmental Perturbation.** The Mod-9 / Mod-12 prime lattice is an ideal discrete scaffold that physical media perturb. Past the most dense crystal structures, physical forms immediately veer off along the tangent, adjusting for environmental pressure and the path of least resistance. DNA is the crisp case: its helical twist shifts with hydration, salt, and torsional stress—from native 12-fold `30°` Z-DNA (`12 bp/turn`) toward `10.5 bp/turn` (`≈34.3°`) B-DNA or `11 bp/turn` A-DNA. The deviation is measured against the scaffold rather than fitted into it.

Prime `#777` is `5903`. In the helix demo’s ring index `⌊(n − 1) / 12⌋ + 1`, that prime sits on ring `492` and spoke `11`, paired with even `5904 = 41 × 144` on `R492 · S0`. [`TwistedMod12PrimeHelix_2000Rings.html`](https://sigh-mod9.github.io/UCM/demos/TwistedMod12PrimeHelix_2000Rings.html) runs `#1 → #777`: node `0` sits on the `12th` spoke (`S0`) on the rim; the prime and even strands wind together in a tight double helix from `0` (`S0`) to `1` (`S1`), then split at `1` into the outer even shell (`1 → 2 → 4 → …`, locking in step with prime depth, single-color `0/12 · S0` dots) and the 4-spoke prime core (`1 → 5 → 7 → …` on `S1`, `S5`, `S7`, `S11`), leaving the `0, 3, 9` pillars blank. Three exact `11/12` fractal folds sit at the `144`-prime hinges where primes hit `S11` and evens hit `0/12` (`S0`): `#144` (`827/828`), `#432` (`3011/3012`), and `#576` (`4211/4212`). The HUD keeps four controls: Primes (`#1 → #777`) with hinge ticks, Helical Twist (`0.0°–180.0°`), Ladder Lines, and Primes | Evens | Both. [`Mod12PrimeEvenTorus_777.html`](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_777.html) runs the same `#1 → #777` span as a straight Mod-12 prime–even ladder with no fractal fold. Merge unlocks at `#777` and closes the ladder into a seamless torus, sending `0` to dead center as an always-visible white point. Its HUD keeps prime stepping (`1 | 12 | 259`), a `0.1°` Helical Twist control with an integer-turn closure lock, a 12-step Poloidal counter, `Shell | Interior | Both`, and `Dots | Lines | Both`. Exactly **143** twin-prime pairs have both members `≤ 5903`, and `5903` itself is not a twin (`5901` and `5905` are composite). The torus demo draws **142** of those pairs as Mod-12 rungs through ring `492`, because `(3, 5)` is a twin pair whose smaller member is off the four coprime strands. Closing a 144-rung count (`12²`, and `F₁₂ = 144 ≡ 0 mod 9`) is the model’s toroidal seal: one fencepost step past the open 143-pair helix. [`ToroidalPrimeStandingWave_3D.html`](https://sigh-mod9.github.io/UCM/demos/ToroidalPrimeStandingWave_3D.html) and [`StrobeOscillatorStandingWave.html`](https://sigh-mod9.github.io/UCM/demos/StrobeOscillatorStandingWave.html) render that closed standing wave, with `120°` tri-phasic axes and a harmonic-turn control that reaches `144` in the strobe demo (`Cube.html` also defaults its lattice density to `33`).

The last interpretive layer treats the closed figure as a radial oscillator from the zero point through the nine interior strata to the `144`-rung seal and the `.9 = 1` unit inversion, then back through a light-speed strobe (`c`). High-frequency `0 ↔ Limit` oscillation is drawn as discrete interference nodes that read as solidity. Prime `137` is machine-checked to be prime, greater than `3`, and congruent to `2 mod 9`, which places it on the active circuit. Identifying `α⁻¹ ≈ 137.036` as the coupling between closed `.9` nodes and the surrounding `.1` field remains a physical hypothesis explored by the strobe demo. The golden angle used in `Sacred9.html` is `≈ 137.50776°`, distinct in definition from the prime `137`.

**The Stacking Tax in the Environment.** The stacking tax—the retained `0.9` register share against the full `1.0` fold, with the shed `.1` remainder carried at the boundary—folds outward into higher and higher states of medium: plasma, in which higher and higher states of matter can form. Blood plasma, water as the universal solvent, and gas clouds are such media, driven by rotational forces into eddies, vortices, and fluid and aerodynamic motion. Air itself acts as a discrete gas-plasma layer of mixed compounds, containing both the negative pressure that holds forms in and the components that sustain them—recycled entropy and free-floating information wave states forming a full `1.0` compound of a `0.9` process. This environmental reading is distinct from the machine-checked fencepost identity `9/10 + 1/10 = 1`.

## Structural Invariants

| Invariant / Constant | Arithmetic & Geometric Role | Physical & Harmonic Representation | Lean 4 Module & Interactive Demo |
| --- | --- | --- | --- |
| `1 × 1 = 1` and `9 → 8` | Unit seed; 7 strata give 9 nodes and 8 intervals; `9/10 + 1/10 = 1` | `.9` held in the register; shed `.1` at the unit boundary | [`Base9VisualOrigin`](lean/Base9GeometricOrigin_v4.lean), [`Base9StrataSpeciation`](lean/Base9GeometricOrigin_v4.lean) |
| `{0, 3, 6}` vs `{1, 2, 4, 5, 7, 8}` | Stationary spine (sum `9`) vs 6-step doubling circuit `2^k mod 9` (sum `27`) | `120°` tri-phasic nodes vs active prime and harmonic flow | [`Base9Register`](lean/Base9GeometricOrigin_v4.lean), [`Base9Dynamics`](lean/Base9GeometricOrigin_v4.lean), [mod9-polyrhythm-sequencer-v2.html](https://sigh-mod9.github.io/UCM/demos/mod9-polyrhythm-sequencer-v2.html) |
| `12 = LCM(2, 3, 4, 6)` | Smallest wheel holding the crystal rotation orders; primes `p > 3` occupy `{1, 5, 7, 11}` | 12-spoke D-axis periodic wheel and 4-strand prime helix | [HarmonicPeriodicWheel_2D_9Octaves.html](https://sigh-mod9.github.io/UCM/demos/HarmonicPeriodicWheel_2D_9Octaves.html), [HelicalPeriodicSpiral_3D_9Octaves.html](https://sigh-mod9.github.io/UCM/demos/HelicalPeriodicSpiral_3D_9Octaves.html) |
| `#777 = 5903` and `144 = 12²` | `#777` lands on `R492 · S11` with paired even `5904`; first `11/12` hinge at `#144`; 143 twin pairs `≤ 5903`; `F₁₂ = 144 ≡ 0 mod 9` | Fractal prime–even ladder with three `11/12` folds; straight `#1 → #777` ladder that Merge closes into a torus with `0` at center; standing-wave torus still draws the closed standing wave | [TwistedMod12PrimeHelix_2000Rings.html](https://sigh-mod9.github.io/UCM/demos/TwistedMod12PrimeHelix_2000Rings.html), [Mod12PrimeEvenTorus_777.html](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_777.html), [ToroidalPrimeStandingWave_3D.html](https://sigh-mod9.github.io/UCM/demos/ToroidalPrimeStandingWave_3D.html) |
| `24` and demo density `33` | Pisano period `24` of Fibonacci mod `9`; cube rotation group order `24` | Standing-wave cancellation; cube lattice density default `33` | [`Base9WaveCycles`](lean/Base9GeometricOrigin_v4.lean), [Cube.html](https://sigh-mod9.github.io/UCM/demos/Cube.html) |
| `0 ↔ Limit` strobe and `137` | Radial tick through 9 strata; `137` prime with `137 ≡ 2 mod 9` | Strobe persistence in the torus demo; `α⁻¹ ≈ 137` as a coupling hypothesis | [`lean/AtomicAndHinge_Standalone.lean`](lean/AtomicAndHinge_Standalone.lean), [StrobeOscillatorStandingWave.html](https://sigh-mod9.github.io/UCM/demos/StrobeOscillatorStandingWave.html) |

---

## Ground-Up Proof Architecture (`lean/Base9GeometricOrigin_v4.lean`)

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

7. **Higher Algebra & Trigonometry (`Base9HigherBranches`)**
   - Constructs the cyclic group isomorphism `(ZMod 9)ˣ ≃* Multiplicative (ZMod 6)` via the primitive root `2`.
   - Proves 9-fold roots-of-unity annihilation, including cosine and sine sums across the full register and across the 6 active prime spokes.

8. **Infinite Strata & Lineage Speciation (`Base9StrataSpeciation`)**
   - Formalizes "Hiding in Plane Sight" (`1 * 1 = 1`), the infinite fractal strata cascade `10^-(d+1)`, and phase-locked lineage speciation once a finer quantum resolves two macro-identical deviations.

9. **Golden Ratio, Golden Angle & Pi Closure (`Base9GoldenPi`)**
   - Proves `φ² = φ + 1`, the unit partition `1/φ + 1/φ² = 1`, Golden Angle `2π/φ²`, and `2π` circle seal.

10. **Unified Synthesis (`Base9UnifiedSynthesis`)**
    - Chains all 21 component theorems into one single master proof (`unified_base9_geometric_origin`) accompanied by `#check` and `#print axioms` verification receipts.

---

## Repository Contents

`README.md` and `index.html` stay at the repository root so GitHub and GitHub Pages (`https://sigh-mod9.github.io/UCM/`) keep working. Everything else lives in:

- [`lean/`](lean/) — active Lean 4 formalizations
- [`demos/`](demos/) — interactive HTML demos
- [`docs/`](docs/) — field guide, diagrams, and the sketch gallery
- [`archive/`](archive/) — earlier Lean milestones kept for reference

Build the Lean 4 files locally with [elan](https://github.com/leanprover/elan):

```bash
lake exe cache get
lake build
```

GitHub Actions (`.github/workflows/lean-ci.yml`) rebuilds every file in `lean/` on push and pull request.

### Lean 4 formalizations

- [`lean/Base9GeometricOrigin_v4.lean`](lean/Base9GeometricOrigin_v4.lean) — Newest ground-up Lean 4 formalization (`v4`): visual origin through Golden Ratio / `2π` closure, **22 theorems**.
- [`lean/AtomicAndHinge_Standalone.lean`](lean/AtomicAndHinge_Standalone.lean) — Atomic shell capacities `2n²`, bilateral `<5>`-hinge symmetry, and prime `137` on the active circuit.
- [`lean/DimensionalShells_Standalone.lean`](lean/DimensionalShells_Standalone.lean) — Mod 3 → Mod 6 → Mod 9 dimensional ladder, nested-square `36` vertices, and spherical-shell inward flux.
- [`lean/RussellHarmonicOctave_Standalone.lean`](lean/RussellHarmonicOctave_Standalone.lean) — Walter Russell 9-step octave wave, coupled-pendulum energy conservation, and cube–sphere enclosure.
- [`lean/YangMillsSU3_Standalone.lean`](lean/YangMillsSU3_Standalone.lean) — `U(3) / SU(3)` octet–singlet partition, center-triad confinement on `{0, 3, 6}`, and non-abelian self-interaction.

### Archive

- [`archive/lean/Base9SelfSealing_v34.lean`](archive/lean/Base9SelfSealing_v34.lean) — Self-sealing harmonic and geometric synthesis (`v34`), including the prime firewall, Pisano loop, Dirichlet cancellation, and toroidal closure.
- [`archive/lean/Base9SelfSealing_v18.lean`](archive/lean/Base9SelfSealing_v18.lean) — Earlier formalization milestone integrating Pythagoras, Euclid, and Pythagorean musical tuning.

### Docs and diagrams

- [`docs/Base9_Geometric_System_Field_Guide.pdf`](docs/Base9_Geometric_System_Field_Guide.pdf) — Visual diagrams, divisor tables, and geometric notes.
- [`docs/RadialPtable.jpg`](docs/RadialPtable.jpg) — Radial periodic-table diagram.
- [`docs/Images/`](docs/Images/) — Hand-drawn and photographed diagram gallery (`docs/Images/README.md`).
- [Hand-Drawn Diagrams viewer](https://sigh-mod9.github.io/UCM/#diagrams) — Browse every notebook sketch and the radial periodic table on the live gallery, with click-to-zoom, previous/next navigation, and original-image links.

### AI-Generated Diagrams

- [`docs/ai-diagrams/`](docs/ai-diagrams/) — Ten AI-generated infographics and visualizations.
- [AI-Generated Diagrams viewer](https://sigh-mod9.github.io/UCM/#ai-diagrams) — Browse the same set on the live gallery, with click-to-zoom, previous/next navigation, and original-image links.

These AI-generated infographics and visualizations are for visual exploration and entertainment purposes. AI does not always translate the underlying math accurately into infographics, so details should be taken with a grain of salt. Refer to the Lean 4 proofs in [`lean/`](lean/) and the original hand-drawn diagrams for exact math.

### Interactive HTML demos

There are **12** interactive HTML demos, **20** hand-drawn diagrams, and **10** AI-generated diagrams. Open the live gallery at **[https://sigh-mod9.github.io/UCM/](https://sigh-mod9.github.io/UCM/)**, or launch a demo directly. The same hub also hosts the **Hand-Drawn Diagrams** viewer for `docs/Images/` and `docs/RadialPtable.jpg`, plus the **AI-Generated Diagrams** viewer for `docs/ai-diagrams/`:

Together, the 12 demos trace one loop from the `1 × 1` seed and `9 → 8` fencepost closure through the Mod-12 fractal prime–even ladder, the Mod-12 Prime–Even Torus, the toroidal standing wave, and the `0 ↔ Limit` strobe, then back to the seed.

**Audio & Synths** (2)
- [`demos/Geoctave.html`](demos/Geoctave.html) — 12-spoke D-centered 3-octave geometric harmony wheel.
- [`demos/mod9-polyrhythm-sequencer-v2.html`](demos/mod9-polyrhythm-sequencer-v2.html) — 9-spoke Mod-9 drum sequencer with counter-rotating polygons and per-ring phase-offset sliders for shifting kick, snare, and hat gates.

**3D Helices & Tori** (7)
- [`demos/HelicalPeriodicSpiral_3D_9Octaves.html`](demos/HelicalPeriodicSpiral_3D_9Octaves.html) — 3D helical spiral across 9 octaves and 108 nodes.
- [`demos/TwistedMod12PrimeHelix_2000Rings.html`](demos/TwistedMod12PrimeHelix_2000Rings.html) — Mod-12 Fractal Prime–Even Ladder from `#1` to `#777` (`5903` / even `5904`), with a `0 → 1` rim stem, outer even shell, 4-spoke prime core, three `11/12` folds at `#144`, `#432`, and `#576`, and a Primes | Evens | Both view.
- [`demos/PrimeLadder144_RGB.html`](demos/PrimeLadder144_RGB.html) — 12-spoke clock that splits at `1` into blue even, green odd-placeholder, and red prime strands, stacking one ring per lap through the 144th prime, `827`.
- [`demos/ToroidalPrimeStandingWave_3D.html`](demos/ToroidalPrimeStandingWave_3D.html) — 3D toroidal prime standing-wave visualizer.
- [`demos/Mod12PrimeEvenTorus_777.html`](demos/Mod12PrimeEvenTorus_777.html) — Mod-12 Prime–Even Torus: straight `#1 → #777` ladder with no fractal fold; Merge closes a seamless torus and sends `0` to dead center as an always-visible white point, with prime stepping (`1 | 12 | 259`), `0.1°` Helical Twist and integer-turn closure lock, a 12-step Poloidal counter, `Shell | Interior | Both`, and `Dots | Lines | Both`.
- [`demos/StrobeOscillatorStandingWave.html`](demos/StrobeOscillatorStandingWave.html) — Mod-12 `0 ↔ Limit` strobe oscillator and standing-wave torus.
- [`demos/Mod12TorusTrigChords.html`](demos/Mod12TorusTrigChords.html) — Closed 12-spoke torus. Tap two nodes to draw the chord and read the spoke angle, sine, cosine, and chord length.

**Harmonic Wheels & Cymatics** (3)
- [`demos/HarmonicPeriodicWheel_2D_9Octaves.html`](demos/HarmonicPeriodicWheel_2D_9Octaves.html) — 2D 12-spoke harmonic periodic wheel, 9 octaves / 108 nodes.
- [`demos/Cube.html`](demos/Cube.html) — Mod-9 perfect cymatic cube with X/Y/Z frequency controls.
- [`demos/Sacred9.html`](demos/Sacred9.html) — Mod-9 sacred geometry and phyllotaxis generator.

---

## Author

Independent research by [Sigh-Mod9](https://github.com/Sigh-Mod9). Follow on X: [@Sol_Sigh](https://x.com/Sol_Sigh).

Licensed under the [MIT License](LICENSE).

---

*Note: This repository is actively developed by an individual researcher. Definitions, visual diagrams, and Lean formalizations are continuously refined as new geometric layers are verified.*
