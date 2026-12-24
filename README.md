# Base-9 Geometric Origin: Visual Axioms, 3-Axis Symmetry & Harmonic Synthesis

[![Live Demos](https://img.shields.io/badge/Live%20Demos-GitHub%20Pages-38bdf8?style=flat-square)](https://sigh-mod9.github.io/UCM/)
[![Live Lean 4 Proof](https://img.shields.io/badge/Live%20Lean%204-Proof-f5b041?style=flat-square)](https://live.lean-lang.org/#url=https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)
[![Lean 4 CI](https://github.com/Sigh-Mod9/UCM/actions/workflows/lean-ci.yml/badge.svg)](https://github.com/Sigh-Mod9/UCM/actions/workflows/lean-ci.yml)
[![MIT License](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](LICENSE)
[![X @Sol_Sigh](https://img.shields.io/badge/X-@Sol__Sigh-111111?style=flat-square&logo=x&logoColor=white)](https://x.com/Sol_Sigh)

<p align="center">
  <a href="https://sigh-mod9.github.io/UCM/">
    <img src="docs/previews/og-preview.jpg" alt="UCM gallery preview: toroidal standing wave, harmonic wheel, wavetable synth, and 3D helix" width="920">
  </a>
</p>

<p align="center">
  <a href="https://sigh-mod9.github.io/UCM/demos/ToroidalPrimeStandingWave_3D.html">
    <img src="docs/previews/ToroidalPrimeStandingWave_3D.webp" alt="3D toroidal prime standing wave demo" width="30%">
  </a>
  <a href="https://sigh-mod9.github.io/UCM/demos/HarmonicPeriodicWheel_2D_9Octaves.html">
    <img src="docs/previews/HarmonicPeriodicWheel_2D_9Octaves.webp" alt="2D harmonic periodic wheel demo" width="30%">
  </a>
  <a href="https://sigh-mod9.github.io/UCM/demos/Mod9-synth.html">
    <img src="docs/previews/Mod9-synth.webp" alt="Mod-9 wavetable synthesizer demo" width="30%">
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

A simple geometric seed (`1³ = 1`) partitioned by `7` interior strata across `4` orthogonal `90°` turns naturally produces a **self-sealing base-9 coordinate system**. Within this register, a stationary 3-axis spine (`{0, 3, 6}`) anchors standing-wave equilibrium while an active 6-spoke doubling circuit (`{1, 2, 4, 5, 7, 8}`) carries all primes greater than `3`, musical comma ratios, and analytic symmetries without external constants.

Every theorem in **`lean/Base9GeometricOrigin_v4.lean`** is formally verified from the ground up with:
- **Zero `sorry` placeholders**
- **Zero `native_decide` shortcuts**
- **Standard logical axioms only** (`propext`, `Classical.choice`, `Quot.sound`)

The current `v4` file contains **22 theorems** (21 component theorems chained into one master synthesis).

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

There are **11** interactive HTML demos. Open the live gallery at **[https://sigh-mod9.github.io/UCM/](https://sigh-mod9.github.io/UCM/)**, or launch a demo directly. The same hub also hosts the **Hand-Drawn Diagrams** viewer for `docs/Images/` and `docs/RadialPtable.jpg`, plus the **AI-Generated Diagrams** viewer for `docs/ai-diagrams/`:

**Audio & Synths** (3)
- [`demos/Mod9-synth.html`](demos/Mod9-synth.html) — Mod-9 prime and even-square wavetable synthesizer.
- [`demos/Geoctave.html`](demos/Geoctave.html) — 12-spoke D-centered 3-octave geometric harmony wheel.
- [`demos/mod9-polyrhythm-sequencer-v2.html`](demos/mod9-polyrhythm-sequencer-v2.html) — 9-spoke Mod-9 drum sequencer with counter-rotating polygons and per-ring phase-offset sliders for shifting kick, snare, and hat gates.

**3D Helices & Tori** (5)
- [`demos/HelicalPeriodicSpiral_3D_9Octaves.html`](demos/HelicalPeriodicSpiral_3D_9Octaves.html) — 3D helical spiral across 9 octaves and 108 nodes.
- [`demos/TwistedMod12PrimeHelix_2000Rings.html`](demos/TwistedMod12PrimeHelix_2000Rings.html) — Twisted Mod-12 prime helix with 2,000 rings.
- [`demos/ToroidalPrimeStandingWave_3D.html`](demos/ToroidalPrimeStandingWave_3D.html) — 3D toroidal prime standing-wave visualizer.
- [`demos/ToroidalClosureInnerVortex.html`](demos/ToroidalClosureInnerVortex.html) — Toroidal closure and inner-vortex visualizer (Mod-12 / Base-9).
- [`demos/StrobeOscillatorStandingWave.html`](demos/StrobeOscillatorStandingWave.html) — Mod-12 `0 ↔ Limit` strobe oscillator and standing-wave torus.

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
