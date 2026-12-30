# Universal Constant Model (UCM)

[![Live Demos](https://img.shields.io/badge/Live%20Demos-GitHub%20Pages-38bdf8?style=flat-square)](https://sigh-mod9.github.io/UCM/)
[![Live Lean 4 Proof](https://img.shields.io/badge/Live%20Lean%204-Proof-f5b041?style=flat-square)](https://live.lean-lang.org/#url=https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)
[![Lean 4 CI](https://github.com/Sigh-Mod9/UCM/actions/workflows/lean-ci.yml/badge.svg)](https://github.com/Sigh-Mod9/UCM/actions/workflows/lean-ci.yml)
[![MIT License](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](LICENSE)
[![X @Sol_Sigh](https://img.shields.io/badge/X-@Sol__Sigh-111111?style=flat-square&logo=x&logoColor=white)](https://x.com/Sol_Sigh)

A Base-9 / Mod-9 register and a Base-12 clock, drawn as live visualizers and checked in Lean 4.

The canonical geometry (December 2026) is the `3–6–9` spine, the `1–2–4–8–7–5` doubling circuit, Zero-Ring indexing, and Spoke-12 (`p + 1`) Polar Lock closure. Harmonic, helical, and toroidal demos sit on that scaffold. Physical or geometric analogies below are metaphors for the discrete model.

<p align="center">
  <a href="https://sigh-mod9.github.io/UCM/">
    <img src="docs/previews/og-preview.jpg" alt="UCM gallery preview: toroidal standing wave, harmonic wheel, D-centered 3-octave harmony wheel, and 3D helix" width="920">
  </a>
</p>

<p align="center">
  <a href="https://sigh-mod9.github.io/UCM/demos/RecursiveSeedZoomTorus.html">
    <img src="docs/previews/RecursiveSeedZoomTorus.webp" alt="Recursive Center-Seed Zoom Torus" width="30%">
  </a>
  <a href="https://sigh-mod9.github.io/UCM/demos/Spoke11SeedTorus.html">
    <img src="docs/previews/Spoke11SeedTorus.webp" alt="Spoke-11 Seed-to-Torus" width="30%">
  </a>
  <a href="https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_777.html">
    <img src="docs/previews/Mod12PrimeEvenTorus_777.webp" alt="Mod-12 Prime-Even Torus through prime 777" width="30%">
  </a>
</p>

<p align="center">
  Author / Follow: <a href="https://x.com/Sol_Sigh">@Sol_Sigh</a> on X
</p>

> **Status: Work in Progress.** Independent research. Lean 4 files machine-check the Mod-9 register. Visualizers explore the Base-12 clock. Empirical notes report measured numbers only.

## Open the live tools

- [Interactive demo gallery](https://sigh-mod9.github.io/UCM/)
- [Run `lean/Base9GeometricOrigin_v4.lean` in Lean 4](https://live.lean-lang.org/#url=https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)
- [Raw `lean/Base9GeometricOrigin_v4.lean`](https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)

---

## Core Geometry (Canonical Dec 2026 spec)

### Base-9 / Mod-9 framework

`ZMod 9` splits into two sets:

- **`3–6–9` spine:** `{0, 3, 6}` (the `9` residue is `0`). These three classes stay on the stationary axis.
- **Doubling circuit:** `{1, 2, 4, 5, 7, 8}`. Recursive doubling `2^k mod 9` walks `[1, 2, 4, 8, 7, 5]`.

Every prime `p > 3` lands on the doubling circuit. Every such square lands on `{1, 4, 7}`. Lean 4 checks those statements in [`lean/Base9GeometricOrigin_v4.lean`](lean/Base9GeometricOrigin_v4.lean).

### Base-12 clock

The demos lift the register onto a 12-spoke wheel with `30°` per spoke. **12 is the smallest clock where 3, 6 and 9 land as the quarter marks:** `3/12`, `6/12`, and `9/12` sit at `90°`, `180°`, and `270°`.

Every prime `p > 3` occupies one of the four residues coprime to `12`: spokes `{1, 5, 7, 11}`. Twin primes greater than `3` appear only as `(5, 7)` on one ring or `(11, 1)` across consecutive rings.

### Canonical Zero-Ring Indexing

- **Ring 0** holds **only `0`**, on spoke 12 (`0 mod 12`).
- **Ring 1** holds `1–12`.
- For every `n >= 1`, `ring(n) = ceil(n / 12)`, equivalently `(n + 11) / 12` in integer division.

The step `0 → 1` is a ring-up seam, identical to every later `12k → 12k + 1` crossing: `12 → 13`, `24 → 25`, …, `5904 → 5905`.

The Zero-Ring / Spoke-12 visualizers use this indexing: [`RecursiveSeedZoomTorus.html`](https://sigh-mod9.github.io/UCM/demos/RecursiveSeedZoomTorus.html), [`Spoke11SeedTorus.html`](https://sigh-mod9.github.io/UCM/demos/Spoke11SeedTorus.html), [`Mod12Clock3Hands137.html`](https://sigh-mod9.github.io/UCM/demos/Mod12Clock3Hands137.html), [`VortexCorkscrewTorus.html`](https://sigh-mod9.github.io/UCM/demos/VortexCorkscrewTorus.html), [`Mod12PrimeEvenTorus_777.html`](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_777.html), [`Mod12PrimeEvenTorus_35423.html`](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_35423.html), [`PrimeLadder144_RGB.html`](https://sigh-mod9.github.io/UCM/demos/PrimeLadder144_RGB.html), [`TwistedMod12PrimeHelix_2000Rings.html`](https://sigh-mod9.github.io/UCM/demos/TwistedMod12PrimeHelix_2000Rings.html), and [`Mod12TorusTrigChords.html`](https://sigh-mod9.github.io/UCM/demos/Mod12TorusTrigChords.html).

### Proper Spoke-12 (`p + 1`) Polar Lock Closure

A closing spoke-11 prime `p` (for example `71`, `5,903`, `35,423`, `100,019`) stays on its true spoke. Every prime, including that closing prime, remains on `{1, 5, 7, 11}`.

The closing **spoke-12 even node `p + 1` (`0 mod 12`)** drops to `(0, 0, 0)`. The lone initial `0` on Ring 0 slides in and locks onto that node. Spoke 11 keeps zero distortion: `p` is never pulled off its lane to fake the center.

`p + 1 = 12k` is the center anchor because it is divisible by `2`, `3`, `4`, and `6` (halves, thirds, quarters, and sixths on the 12-spoke clock). The integer `12k` still encodes its exact ring `k = (p + 1) / 12`, spoke-12 position, and the ladder configuration up to `p`. Ring recovery is `(p + 1) / 12 = ring(p)` and `ring(p + 1) = ring(p)`.

[`RecursiveSeedZoomTorus.html`](https://sigh-mod9.github.io/UCM/demos/RecursiveSeedZoomTorus.html) then treats that locked center as a tiny sphere-torus and zooms sphere-to-sphere down the nested seeds.

---

## Live Interactive Visualizers

Gallery: **[https://sigh-mod9.github.io/UCM/](https://sigh-mod9.github.io/UCM/)**

There are **19** HTML demos in [`demos/`](demos/). Each link below is the live GitHub Pages URL.

### Zero-Ring / Spoke-12 visualizers

- [Recursive Center-Seed Zoom Torus](https://sigh-mod9.github.io/UCM/demos/RecursiveSeedZoomTorus.html) — Near-spherical Mod-12 torus through `#777` (`5,903`). Dive zooms into the tiny central sphere, which resolves as the next sphere-torus, stepping toward origin `0`. Ring 0 holds only `0`; Polar Lock seats `p + 1` at the center while `5,903` stays on spoke 11.
- [Spoke-11 Seed-to-Torus](https://sigh-mod9.github.io/UCM/demos/Spoke11SeedTorus.html) — Primes-only Mod-12 ladder from Ring 0 to a chosen spoke-11 prime. Presets include `71`, `5,903`, `35,423`, and `100,019`. Torus Bend, poloidal loops, twist, and a log scrubber. Closure drops `p + 1` to the origin.
- [3-Hand Mod-12 Clock & 33-Prime Ladder](https://sigh-mod9.github.io/UCM/demos/Mod12Clock3Hands137.html) — Red prime, green even, and blue odd hands from `n = 0` to `137`. Ring 0 holds `0` on spoke 12; `ring(n) = ceil(n / 12)` stacks the ladder through the 33rd prime.
- [Vortex Corkscrew Torus](https://sigh-mod9.github.io/UCM/demos/VortexCorkscrewTorus.html) — Same Zero-Ring / Spoke-12 prime torus, drawn in a pulsing vortex-ring field (poloidal roll, corkscrew, radial pulse). Flow imagery is a visual metaphor. Closures `71`, `5,903`, `35,423`, `100,019`.
- [Mod-12 Prime–Even Torus (#777)](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_777.html) — Straight `#1 → #777` prime–even ladder. Merge closes the torus: `5,903` stays on spoke 11, spoke-12 node `5,904` drops to center, and Ring 0’s `0` locks onto it.
- [Mod-12 Prime–Even Torus (#3773)](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_35423.html) — Same closure at `#3773` (`35,423` / even `35,424`).

### Harmonic, periodic, strobe, and polyrhythm demos

- [D-Centered 3-Octave Harmony Wheel](https://sigh-mod9.github.io/UCM/demos/Geoctave.html) — 12-spoke geometric chord wheel centered on D.
- [Mod-9 Polyrhythm Sequencer v2](https://sigh-mod9.github.io/UCM/demos/mod9-polyrhythm-sequencer-v2.html) — 9-spoke drum sequencer with counter-rotating polygons and per-ring phase offsets.
- [Mod-12 Prime & Heartbeat Synthesizer](https://sigh-mod9.github.io/UCM/demos/Mod9-synth.html) — Dual-channel synth: D3 sine against a mirrored D2 kick heartbeat, 120 BPM.
- [Harmonic Periodic Wheel — 9 Octaves (2D)](https://sigh-mod9.github.io/UCM/demos/HarmonicPeriodicWheel_2D_9Octaves.html) — 12-spoke D-axis wheel, 108 nodes.
- [3D Helical Periodic Spiral (9 Octaves)](https://sigh-mod9.github.io/UCM/demos/HelicalPeriodicSpiral_3D_9Octaves.html) — Rotatable 9-octave helix of 108 nodes.
- [Mod-9 Perfect Cymatic Cube](https://sigh-mod9.github.io/UCM/demos/Cube.html) — Standing-wave cube with independent X/Y/Z frequencies.
- [Mod-9 Sacred Geometry & Phyllotaxis](https://sigh-mod9.github.io/UCM/demos/Sacred9.html) — Seed of Life, Flower of Life, Metatron’s Cube, Mod-9 nonagram, golden-spiral presets.
- [Strobe Oscillator & Standing-Wave Torus](https://sigh-mod9.github.io/UCM/demos/StrobeOscillatorStandingWave.html) — Mod-12 `0 ↔ Limit` strobe and standing-wave torus.

### Other Mod-12 ladders, helices, and tori

- [Mod-12 Fractal Prime–Even Ladder](https://sigh-mod9.github.io/UCM/demos/TwistedMod12PrimeHelix_2000Rings.html) — Zero-Ring prime–even double helix through `#777`, with three `11/12` folds and a helical twist slider. Ring 0 holds only `0` on spoke 12.
- [Prime Ladder 144 RGB](https://sigh-mod9.github.io/UCM/demos/PrimeLadder144_RGB.html) — Zero-Ring 12-spoke clock that splits at `1` into even, odd-placeholder, and prime strands through the 144th prime, `827`. Ring 0 holds only `0`; `ring(n) = ceil(n / 12)`.
- [3D Toroidal Prime Standing Wave](https://sigh-mod9.github.io/UCM/demos/ToroidalPrimeStandingWave_3D.html) — Mod-12 prime strands on a torus, with twin chords and a `120°` spin lock.
- [Toroidal Closure & Inner Vortex](https://sigh-mod9.github.io/UCM/demos/ToroidalClosureInnerVortex.html) — Mod-12 helical strands, `120°` spine, and an inner-vortex particle field. The vortex reading is metaphor.
- [Mod-12 Torus Trig Chords](https://sigh-mod9.github.io/UCM/demos/Mod12TorusTrigChords.html) — Closed 12-spoke torus on Zero-Ring indexing. Tap two nodes to read spoke angle, sine, cosine, and chord length.

---

## Lean 4 Formalization

Live check: [Base9GeometricOrigin_v4.lean](https://live.lean-lang.org/#url=https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)

The current `v4` file contains **36 theorems**: 21 Mod-9 component theorems chained into one master synthesis, plus 14 Zero-Ring / Spoke-12 theorems. Every theorem is checked with zero `sorry`, zero `native_decide`, and only the standard logical axioms (`propext`, `Classical.choice`, `Quot.sound`).

Companion files in [`lean/`](lean/) check odd-integer sums, modular casts, discrete amplitude identities, and `3 × 3` matrix commutators. A full theorem list is in [`docs/LEAN_INVENTORY.md`](docs/LEAN_INVENTORY.md).

### Local build

Install [elan](https://github.com/leanprover/elan). The repo pins Lean `v4.37.0` and Mathlib `v4.37.0`.

```bash
lake exe cache get
lake build
```

GitHub Actions ([`.github/workflows/lean-ci.yml`](.github/workflows/lean-ci.yml)) rebuilds every file in `lean/` on push and pull request with `lake env lean`.

### Active modules

- [`lean/Base9GeometricOrigin_v4.lean`](lean/Base9GeometricOrigin_v4.lean) — Mod-9 register identities through Golden Ratio / `2π` arithmetic, plus Zero-Ring indexing and Spoke-12 (`p + 1`) residue facts.
- [`lean/AtomicAndHinge_Standalone.lean`](lean/AtomicAndHinge_Standalone.lean) — Odd-integer sums equal to `n²`, values of `2n²`, `<5>` pairing, and prime `137` modulo `9`.
- [`lean/DimensionalShells_Standalone.lean`](lean/DimensionalShells_Standalone.lean) — Casts from `ZMod 9` and `ZMod 6` to `ZMod 3`, the count `36`, odd-integer sums, and comparisons of `-(1 / r²)`.
- [`lean/RussellHarmonicOctave_Standalone.lean`](lean/RussellHarmonicOctave_Standalone.lean) — Mirror symmetry of a 9-step integer sequence, `(A cos θ)² + (A sin θ)² = A²`, and sphere volume versus cube volume.
- [`lean/YangMillsSU3_Standalone.lean`](lean/YangMillsSU3_Standalone.lean) — Integer identities `3² = 9` and `8 + 1 = 9`, `exp(2πi / 3)` cube and sum identities, and Gell-Mann matrix traces and commutators.

### Archive

- [`archive/lean/Base9SelfSealing_v34.lean`](archive/lean/Base9SelfSealing_v34.lean)
- [`archive/lean/Base9SelfSealing_v18.lean`](archive/lean/Base9SelfSealing_v18.lean)

### What `v4` checks

1. **Visual Seed & Strata** — `1³` seed, 7 interior strata, 9 nodes and 8 intervals, `K_9` at 36 edges, `.9 + .1 = 1`.
2. **9-Point Register Partition** — spine `{0, 3, 6}` vs circuit `{1, 2, 4, 5, 7, 8}`.
3. **Recursive Doubling & Prime Residues** — `[1, 2, 4, 8, 7, 5]`; primes `p > 3` on the circuit; squares on `{1, 4, 7}`.
4. **Pythagorean & Musical Harmonics** — `3-4-5` bridge, modular inverses, Pythagorean comma collapse in `ZMod 9`.
5. **Wave Cycles** — `3 · 2^k` trapped on the spine; 24-step Pisano loop; standing-wave equilibrium.
6. **Analytic & Toroidal Layers** — mod-9 Dirichlet cancellation, Riemann reflection, `2π` return, `1 / r²` scaling.
7. **Higher Algebra & Trigonometry** — `(ZMod 9)ˣ` isomorphism; 9-fold roots-of-unity annihilation.
8. **Decimal strata** — positive decreasing quantities `10^{-(d+1)}`, and floor identities for `1 + δ` with `0 ≤ δ < 1`.
9. **Golden Ratio & Pi** — `φ² = φ + 1`, Golden Angle, `2π` seal.
10. **Unified Synthesis** — master theorem `unified_base9_geometric_origin`.
11. **Zero-Ring & Spoke-12** — `zeroRing 0 = 0`; for `n ≥ 1`, `zeroRing n = (n + 11) / 12`; seam `zeroRing (12k + 1) = k + 1`; `p % 12 = 11 → (p + 1) % 12 = 0`; `p + 1` divisible by `2`, `3`, `4`, and `6`; ring recovery `(p + 1) / 12 = zeroRing p` and `zeroRing (p + 1) = zeroRing p`. Checked by `zero_ring_holds_only_zero`, `zero_ring_eq_ceil_div`, `seam_step`, `spoke_eleven_plus_one_mod`, `closure_divisible_by_two_three_four_six`, and `closure_ring_recovery`.

Companion files in [`lean/`](lean/) remain Mod-9 modules. Zero-Ring indexing and Spoke-12 Polar Lock are machine-checked in `v4`.

---

## Python / Blender

[`python/`](python/) holds the canonical Blender/Python build of the closed Mod-12 Prime–Even Torus (`#777`). [`python/build_torus_777.py`](python/build_torus_777.py) matches [`demos/Mod12PrimeEvenTorus_777.html`](demos/Mod12PrimeEvenTorus_777.html) in the closed state: Zero-Ring indexing, Ring 492 closure at `5,903` / `5,904`, shared tube radius `68`, clockwise evens, counter-clockwise odds, periodic 492-ring twist, and the `0 ↔ 5904` Polar Lock swap.

```bash
blender -b -P python/build_torus_777.py -- [--twist 0.0] [--poloidal 9] [--out PNG] [--blend FILE]
```

See [`python/README.md`](python/README.md) for requirements, CLI flags, and the Blender collection layout.

---

## Empirical & Numerical Analysis

These figures are measured on the discrete Mod-12 embedding. They are theory-neutral: they report what the coordinates do, and they do not claim a physical lock. Full methodology and the same verified numbers are in [`data/triangulation_zero_twist_summary.md`](data/triangulation_zero_twist_summary.md).

**Zero-Twist Prime Triangulation & Cramér Controls** were run at four spoke-11 closures, with 10 Cramér-random controls per scale, in `float64`:

| Closure prime `p` | Primes on the ladder |
| --- | ---: |
| `71` | 20 |
| `5,903` | 777 |
| `35,423` | 3,773 |
| `100,019` | 9,594 |

**Origin-anchored triangulation** `(0, p - 1, p - 2) → p`:

- Every prime on spokes `5`, `7`, and `11` (~75% of primes) has exact `0.000` elevation off the `(0, E, O)` plane.
- Only spoke-1 primes lift off-plane, because `p - 1` and `p - 2` wrap the mod-12 seam.
- Spoke-1 RMS elevation: `0.784` at `5,903`, `0.133` at `35,423`, `0.048` at `100,019`.

**Local rung dihedral.** Mean `|Δθ|` shrinks `0.98°` (`5,903`) → `0.17°` (`35,423`) → `0.06°` (`100,019`). Transitions inside spokes `5`, `7`, and `11` stay within `±0.01°`. Spoke-1 seam transitions jump `2.05°–2.89°`.

**Poloidal × twist sweeps.** Across poloidal `0.5–12` and twist `-360°` to `+360°`, no universal lock angle appears. Real primes stay within `|z| < 2` of random `{1, 5, 7, 11} mod 12` Cramér controls on every tested metric (for example, period-6 FFT peak `556` vs `562` at `100,019`).

**Numerical precision.** `float32` (`2^24`) introduces rounding drift at high prime scales. Precision benchmarks and analysis scripts use `float64`.

---

## Repository Contents

`README.md` and `index.html` stay at the repository root so GitHub and GitHub Pages keep working.

- [`lean/`](lean/) — Lean 4 formalizations
- [`python/`](python/) — Blender/Python canonical `#777` torus build
- [`demos/`](demos/) — interactive HTML demos
- [`data/`](data/) — numerical notes, including the triangulation summary
- [`docs/`](docs/) — diagrams, preview images, the sketch gallery, and [`LEAN_INVENTORY.md`](docs/LEAN_INVENTORY.md)
- [`archive/`](archive/) — earlier Lean milestones

### Diagrams

- [`docs/RadialPtable.jpg`](docs/RadialPtable.jpg) — Radial periodic-table diagram.
- [`docs/Images/`](docs/Images/) — Hand-drawn diagram gallery.
- [Hand-Drawn Diagrams viewer](https://sigh-mod9.github.io/UCM/#diagrams)
- [`docs/ai-diagrams/`](docs/ai-diagrams/) — Ten AI-generated infographics.
- [AI-Generated Diagrams viewer](https://sigh-mod9.github.io/UCM/#ai-diagrams)

AI-generated images are for visual exploration. They are not a substitute for the Lean files or the hand-drawn diagrams.

---

## Author

Independent research by [Sigh-Mod9](https://github.com/Sigh-Mod9). Follow on X: [@Sol_Sigh](https://x.com/Sol_Sigh).

Licensed under the [MIT License](LICENSE).
