# UCM: The Universal Constant Model

**The Immutable 12 Cycles of the Cosmic Clock and the Modulo 3-6-9 Timing**

[![Live Demos](https://img.shields.io/badge/Live%20Demos-GitHub%20Pages-38bdf8?style=flat-square)](https://sigh-mod9.github.io/UCM/)
[![Live Lean 4 Proof](https://img.shields.io/badge/Live%20Lean%204-Proof-f5b041?style=flat-square)](https://live.lean-lang.org/#url=https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)
[![Lean 4 CI](https://github.com/Sigh-Mod9/UCM/actions/workflows/lean-ci.yml/badge.svg)](https://github.com/Sigh-Mod9/UCM/actions/workflows/lean-ci.yml)
[![MIT License](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](LICENSE)
[![X @Sol_Sigh](https://img.shields.io/badge/X-@Sol__Sigh-111111?style=flat-square&logo=x&logoColor=white)](https://x.com/Sol_Sigh)

A Base-9 / Mod-9 register and a Base-12 clock, drawn as live visualizers and checked in Lean 4.

The canonical geometry (December 2026) is the `3–6–9` spine, the `1–2–4–8–7–5` doubling circuit, Zero-Ring indexing, and Spoke-12 (`p + 1`) Polar Lock closure. Harmonic, helical, and toroidal demos sit on that scaffold. Later notes record ring closures at `144` and at rings of the form `144k − 1`, a golden-angle twist measurement, and a nested strata torus built in Blender. Physical, harmonic, or geometric analogies below are metaphors or hypotheses for the discrete model. They are not presented as proved physics.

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

> **Status: Work in Progress.** Independent research. Lean 4 files machine-check the Mod-9 register and the Zero-Ring / Spoke-12 indexing facts listed in the inventory. Visualizers explore the Base-12 clock. Empirical notes report measured numbers only.

## Open the live tools

- [Interactive demo hub](https://sigh-mod9.github.io/UCM/)
- [Run `lean/Base9GeometricOrigin_v4.lean` in Lean 4](https://live.lean-lang.org/#url=https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)
- [Raw `lean/Base9GeometricOrigin_v4.lean`](https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)

The hub currently links the Prime Torus and the 2D and 3D periodic tables. The other HTML demos remain in [`demos/`](demos/) and are listed below.

---

## Core geometry

### Base-9 / Mod-9 framework

`ZMod 9` splits into two sets:

- **`3–6–9` spine:** `{0, 3, 6}` (the `9` residue is `0`). These three classes stay on the stationary axis.
- **Doubling circuit:** `{1, 2, 4, 5, 7, 8}`. Recursive doubling `2^k mod 9` walks `[1, 2, 4, 8, 7, 5]`.

Every prime `p > 3` lands on the doubling circuit. Every such square lands on `{1, 4, 7}`. Lean 4 checks those statements in [`lean/Base9GeometricOrigin_v4.lean`](lean/Base9GeometricOrigin_v4.lean).

### Base-12 clock

The demos lift the register onto a 12-spoke wheel with `30°` per spoke. **12 is the smallest clock where 3, 6 and 9 land as the quarter marks:** `3/12`, `6/12`, and `9/12` sit at `90°`, `180°`, and `270°`. Lean checks the arithmetic form of that statement in `twelve_is_quarter_mark_clock` and `quarter_mark_clock_unique`.

Every prime `p > 3` occupies one of the four residues coprime to `12`: spokes `{1, 5, 7, 11}`. Twin primes greater than `3` appear only as `(5, 7)` on one ring or `(11, 1)` across consecutive rings.

Three sequences are drawn on that clock:

- **Primes**, on spokes `{1, 5, 7, 11}` once `p > 3`.
- **Evens**, on the even spokes.
- **Non-prime odds**, the odd composites together with `1` (and, on the current odd-line rule, `3`).

### Canonical Zero-Ring indexing

- **Ring 0** holds **only `0`**, on spoke 12 (`0 mod 12`).
- **Ring 1** holds `1–12`.
- For every `n >= 1`, `ring(n) = ceil(n / 12)`, equivalently `(n + 11) / 12` in integer division.

The step `0 → 1` is a ring-up seam, identical to every later `12k → 12k + 1` crossing: `12 → 13`, `24 → 25`, …, `5904 → 5905`.

Spoke of a positive integer `n` is `n mod 12`, with residue `0` drawn as spoke 12.

### Spoke-12 (`p + 1`) Polar Lock closure

A closing spoke-11 prime `p` (for example `71`, `5,903`, `35,423`, `96,911`, `100,019`) stays on its true spoke. Every prime, including that closing prime, remains on `{1, 5, 7, 11}`.

The closing **spoke-12 even node `p + 1` (`0 mod 12`)** drops to the center. The lone initial `0` on Ring 0 slides onto the shell slot that `p + 1` left. Spoke 11 keeps zero distortion: `p` is never pulled off its lane to fake the center.

`p + 1 = 12k` is the center anchor because it is divisible by `2`, `3`, `4`, and `6`. The integer `12k` still encodes its exact ring `k = (p + 1) / 12`, spoke-12 position, and the ladder configuration up to `p`. Ring recovery is `(p + 1) / 12 = ring(p)` and `ring(p + 1) = ring(p)`.

[`RecursiveSeedZoomTorus.html`](https://sigh-mod9.github.io/UCM/demos/RecursiveSeedZoomTorus.html) then treats that locked center as a tiny sphere-torus and zooms sphere-to-sphere down the nested seeds.

---

## Measured ring closures

These counts use Zero-Ring indexing. They are arithmetic facts about the clock, not a physical lock.

### Closure at ring 144

Counting the zero ring as one ring, the ladder through ring `144` has `144` rings. Ring `144` is the `12 × 12` ring. The same count without the zero ring leaves `143` rings (`144 − 1`).

Ring `144` ends at `1728 = 12^3`. The next integer is `1729 = 12^3 + 1`, which is `1001` in base 12. `1729` is spoke `1` of ring `145`, the first number after that closure.

The 144th prime is `827`. That prime is a spoke-11 closure on ring `69` (`828 / 12`), and it is one of the stops on the straight-chord torus. It is a different landmark from the ring-144 / `1728` closure.

### Closure at ring `144k − 1`

A ring count of `144,000`, counting the zero ring as one ring, ends at ring `143,999 = 144 × 1000 − 1`. That ring ends at the even node `1,727,988`. The preceding integer `1,727,987` is prime, lies on spoke 11, and is prime number `130,078`. Direct trial division confirms that `1,727,987` is prime.

The straight-chord demo uses a related but separate stepper: prime closures of the form `144k − 1`, which are congruent to `11 mod 12` when they are prime. The first such prime on that page is `431`. The ring-`143,999` closure prime `1,727,987` is not of the form `144k − 1` (`1,727,987 ≡ 131 mod 144`).

Stacking copies of the `143,999`-ring ladder end to end puts the next spoke-11 closure at `k × 1,727,988 − 1`. Trial division and a Miller–Rabin check give:

| `k` | Closing value `k × 1,727,988 − 1` | Prime? |
| ---: | ---: | --- |
| 1 | `1,727,987` | yes |
| 2 | `3,455,975` | no |
| 3 | `5,183,963` | no |
| 4 | `6,911,951` | no |
| 5 | `8,639,939` | no |
| 6 | `10,367,927` | yes |
| 9 | `15,551,891` | yes |

Among the first six stacks, the spoke-11 closure is prime only for `k = 1` and `k = 6`. The same formula is also prime for later `k`, including `k = 9`. A scan through `k = 200` found further prime closures. The `k = 1` and `k = 6` values are measured primes; they are not the only prime closures of this stacking rule.

### Golden-angle twist

The golden-angle fraction of a turn used here is `(3 − √5) / 2`, which is `137.507764…°`. The nearby clock fraction `55/144` of a turn is exactly `137.5°`.

Over `143,999` rings, that golden twist totals `143,999 × (3 − √5) / 2 = 55,002.723654…` turns. The leftover seam is `0.723654…` turn.

On the nested strata torus, one unsnapped turn total is chosen so the center stratum advances by exactly that golden angle per ring. See the strata results and the Methods section.

---

## Nested strata torus (Blender)

The `.blend` scenes are not in this repository. The numbers below are results of the builder in [`blender/strata/`](blender/strata/), recomputed from [`blender/strata/segments.py`](blender/strata/segments.py).

The outer membrane is the ring-`143,999` closure at prime `1,727,987`. Each inner stratum continues the prime count from the previous closing even and closes at a prime congruent to `11 mod 12`, after about `130,078` primes. The membrane node list drops primes `2` and `3`, so the membrane contributes `130,076` drawn nodes while its prime count remains `130,078`.

Seven inner strata (`inner = 7`, eight shells counting the membrane):

| Shell | Scale | Closing prime | Rings | Prime count | Drawn nodes |
| --- | ---: | ---: | ---: | ---: | ---: |
| Membrane S0 | 1 | `1,727,987` | 143,999 | 130,078 | 130,076 |
| S1 | 7/8 | `3,651,539` | 160,296 | 130,078 | 130,078 |
| S2 | 6/8 | `5,647,667` | 166,344 | 130,080 | 130,080 |
| S3 | 5/8 | `7,690,691` | 170,252 | 130,079 | 130,079 |
| S4 | 4/8 | `9,769,979` | 173,274 | 130,076 | 130,076 |
| S5 | 3/8 | `11,876,663` | 175,557 | 130,075 | 130,075 |
| S6 | 2/8 | `14,007,911` | 177,604 | 130,079 | 130,079 |
| S7 | 1/8 | `16,158,491` | 179,215 | 130,078 | 130,078 |

Center stratum is S4 (`center_index(7) = 4`). Total twist is `173,274 × (3 − √5) / 2` turns, so S4 advances `137.507764…°` per ring. Drawn prime nodes on this nest: `1,040,621`.

The same rule scaled to 84 inner strata (`85` shells) gives `11,056,618` drawn prime nodes. The last closure is prime `199,573,307`. The center stratum is S42, with `199,100` rings, again at `137.507764…°` per ring. Other shells share that one turn total, so their degrees per ring differ from the golden angle.

A separate HTML page, [`demos/Mod12PrimeEvenTorus_strata.html`](demos/Mod12PrimeEvenTorus_strata.html), draws a smaller nest on the same Polar Lock idea: membrane plus seven inner shells, each closing near 144 primes, at `827`, `1,871`, `2,999`, `4,211`, `5,471`, `6,719`, `8,039`, and `9,323`. That page is in the repository. It is not linked from the hub.

### Constellation search (null result)

A search looked for the real constellations Polaris, Ursa Minor, Ursa Major, Cassiopeia, Cepheus, and Draco as seen from prime nodes of the 7-strata torus, at poloidal settings 9 and 36. No match was better than random point clouds of the same size. This is reported as a null result. The search scripts and sky catalogs are not in this repository.

### Digit-sum notes

In base 10, a cube is congruent to `0`, `1`, or `8` modulo `9`. No cube has digit sum `4`, because digit sum `4` would be congruent to `4` modulo `9`. Positive cubes have digital root `1`, `8`, or `9`.

In base 12, digit sums are taken modulo `11`. A fifth power is congruent to `0`, `1`, or `10` modulo `11`. No fifth power is congruent to `4` modulo `11`, so no fifth power has base-12 digit sum `4`.

---

## Methods

### Web torus models

The Prime–Even torus pages place every integer `n` on the 12-spoke clock as follows. This is the placement used by [`demos/Mod12PrimeEvenTorus_777_hands.html`](demos/Mod12PrimeEvenTorus_777_hands.html), [`demos/Mod12PrimeEvenTorus_9329_hands.html`](demos/Mod12PrimeEvenTorus_9329_hands.html), [`demos/Mod12PrimeEvenTorus_9329_chords.html`](demos/Mod12PrimeEvenTorus_9329_chords.html), and the HTML strata page.

1. **Ring and spoke.** If `n ≤ 0`, ring `0` and spoke residue `0` (drawn as spoke 12). Otherwise `ring(n) = ceil(n / 12)` and the spoke residue is `n mod 12`.
2. **Clock angle.** Spoke residue `s` sits at `s × 30°`. Helical twist adds `ringIndex × twistDegrees`. On the open ladder the twist ring index is `ring − 1` for ring `≥ 1`. As Merge morphs the ladder into the torus, that index moves toward `ring`. On the hands pages, a closed torus snaps twist to the nearest whole number of turns spread across the top ring, so the seam has no leftover kink.
3. **Open ladder.** With tube radius `68` for primes, evens, and odds, the open position is  
   `(sin(rad) × 68, ring × spacing, cos(rad) × 68)`  
   in the page’s Y-up coordinates, where `rad` is the clock angle in radians.
4. **Poloidal bend.** Poloidal steps run from `1` to `36`, default `9`. The closed map uses `t = ring / topRing` (clamped to `[0, 1]`), `u = 2π t`, and  
   `v = θ + 2π t × poloidal`,  
   where `θ` is the clock angle already including twist. With major radius `R` and tube radius `r` from the poloidal shape, the Y-up point is  
   `((R + r cos v) cos u, r sin v, (R + r cos v) sin u)`.  
   Merge interpolates from the open ladder to this closed point.
5. **Polar Lock.** After the bend, the closing even `p + 1` moves to `(0, 0, 0)` and `0` moves to the shell position of `p + 1`.
6. **Lines.** Even nodes are joined in even order. Prime nodes from `5` upward are joined on the prime line. On the straight-chord and HTML strata pages, each link is a straight chord, and the odd line keeps `1`, `3`, and odd composites, skipping every prime `≥ 5` (PRs [#114](https://github.com/Sigh-Mod9/UCM/pull/114) and [#115](https://github.com/Sigh-Mod9/UCM/pull/115)). On the current `main` hands pages, the odd strand still visits consecutive odd nodes, including odd primes. [PR #118](https://github.com/Sigh-Mod9/UCM/pull/118) would apply the chords-page odd-line rule to those hands pages; it is open and unmerged.
7. **Pings.** Strand pings walk the drawn node lists. On the chords and HTML strata pages, the odd ping uses the same non-prime odd list, including `1` and `3`. The prime ping starts at `0` and then walks primes from `5`. Play, Stop, Ping All, speed, and node-to-node streaks are controls on those pages.

The `#777` hands page also draws three clock hands and a Divide control that cuts the closed `5904` ladder by angle, including diameters, thirds as radii, and eighths. The dense `#9329` hands page steps the build by `1`, `144`, or `1728`. The straight-chord page steps closure primes of the form `144k − 1`, plus `827`, up through `96,911`.

[`python/build_torus_777.py`](python/build_torus_777.py) builds the closed `#777` torus in Blender with the same Zero-Ring indexing, shared radius `68`, and Polar Lock swap. Its coordinates are mapped from the demo’s Y-up frame to Blender Z-up.

### Nested strata torus

[`blender/strata/segments.py`](blender/strata/segments.py) sieves primes and cuts the ladder into shells. [`blender/strata/build_v15.py`](blender/strata/build_v15.py) places those primes in Blender. The builder opens a source `.blend` under `/workspace/blender-torus/strata63/`, which is not in this repository, so the placement math can be checked from the script even though the scene file cannot be rebuilt from the repo alone.

For shell index `j` from `0` to `N`, with `N` the inner-stratum count:

- `local_zero` starts at `0`. After a shell closes at prime `p`, the next `local_zero` is `p + 1`.
- The membrane closes at `1,727,987`. Each later shell searches prime indices near `start_index + 130,078 − 1` for a prime congruent to `11 mod 12` whose prime count on that shell is closest to `130,078`. The search window in the script is `±499` indices.
- Shell scale is `(N + 1 − j) / (N + 1)`.
- For a prime `p` on that shell, with `k = p − local_zero`:  
  `spoke = k mod 12` (residue `0` is spoke 12),  
  `ring = ceil(k / 12)`,  
  `t = ring / rings`.
- The center shell index is `(N + 1) // 2`. Total twist turns equal that center shell’s ring count times `(3 − √5) / 2`. The same turn total is used on every shell.
- Twist fraction is the fractional part of `t × turns`.
- `θ = spoke × 30° + twistFraction × 360°`, with spoke residue `0` contributing `0°`.
- `u = 2π t`, `v = u × poloidal + θ`, with poloidal `9` in the builder.
- The builder’s tube radius is `6.8`. Major radius follows the same poloidal shape lerp used by the web models, scaled by `0.1`. The Z-up point is  
  `((R + r cos v) cos u, (R + r cos v) sin u, r sin v) × scale`.

The membrane prime list used for drawing keeps primes `≥ 5`. Later shells keep every prime on the segment.

---

## Live interactive visualizers

Hub: **[https://sigh-mod9.github.io/UCM/](https://sigh-mod9.github.io/UCM/)**

There are **25** HTML demos in [`demos/`](demos/). Each link below is the live GitHub Pages URL. The hub itself currently shows five of them.

### Pages linked from the hub

- [Mod-12 Prime–Even Torus (#777), hands](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_777_hands.html) — Featured hub model. Clock hands, Divide cuts, and Polar Lock at prime `#777` (`5,903` / even `5,904`). Opens looking down on the clock.
- [Prime–Even Torus · 9329 primes](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_9329_hands.html) — Same hands-and-Divide layout, closed at prime `#9329` (`96,911` / even `96,912`). Build steps of `1`, `144`, and `1728`.
- [Prime–Even Torus · straight chords](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_9329_chords.html) — Straight chords, closure stepper over primes `144k − 1` plus `827`, Merge at any stop, and odd line / odd ping on non-prime odds.
- [Harmonic Periodic Wheel — 9 Octaves (2D)](https://sigh-mod9.github.io/UCM/demos/HarmonicPeriodicWheel_2D_9Octaves.html) — 12-spoke D-axis wheel, 108 nodes.
- [3D Helical Periodic Spiral (9 Octaves)](https://sigh-mod9.github.io/UCM/demos/HelicalPeriodicSpiral_3D_9Octaves.html) — Rotatable 9-octave helix of 108 nodes.

### Other Prime–Even and Zero-Ring pages

- [Mod-12 Prime–Even Torus (#777)](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_777.html) — Straight `#1 → #777` prime–even ladder. Merge closes the torus: `5,903` stays on spoke 11, spoke-12 node `5,904` drops to center, and Ring 0’s `0` locks onto the shell.
- [Mod-12 Prime–Even Torus (#777), linear vs √](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_777_sqrt.html) — Side-by-side `#777` tori. One maps rings linearly; the other maps ring `k` by `√(k / kMax)`.
- [Mod-12 Prime–Even Torus (#3773)](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_35423.html) — Same closure at `#3773` (`35,423` / even `35,424`).
- [Mod-12 Prime–Even Torus (strata)](https://sigh-mod9.github.io/UCM/demos/Mod12PrimeEvenTorus_strata.html) — Nested RGB shells on black, rebuilt from the straight-chord page. Closures near 144 primes, from `827` through `9,323`. Not linked from the hub.
- [Recursive Center-Seed Zoom Torus](https://sigh-mod9.github.io/UCM/demos/RecursiveSeedZoomTorus.html) — Near-spherical Mod-12 torus through `#777` (`5,903`). Dive zooms into the tiny central sphere.
- [Spoke-11 Seed-to-Torus](https://sigh-mod9.github.io/UCM/demos/Spoke11SeedTorus.html) — Primes-only Mod-12 ladder from Ring 0 to a chosen spoke-11 prime. Presets include `71`, `5,903`, `35,423`, and `100,019`.
- [3-Hand Mod-12 Clock & 33-Prime Ladder](https://sigh-mod9.github.io/UCM/demos/Mod12Clock3Hands137.html) — Red prime, green even, and blue odd hands from `n = 0` to `137`.
- [Vortex Corkscrew Torus](https://sigh-mod9.github.io/UCM/demos/VortexCorkscrewTorus.html) — Zero-Ring / Spoke-12 prime torus in a pulsing vortex-ring field. The flow imagery is a visual metaphor.
- [Prime Torus](https://sigh-mod9.github.io/UCM/demos/ClockLadderTorus.html) — Mod-12 clock ladder with prime, even, and odd strands. Close Torus bends the ladder into a ring. Default step `4608`.
- [Prime Ladder 144 RGB](https://sigh-mod9.github.io/UCM/demos/PrimeLadder144_RGB.html) — Zero-Ring 12-spoke clock that splits at `1` into even, odd-placeholder, and prime strands through the 144th prime, `827`.
- [Mod-12 Fractal Prime–Even Ladder](https://sigh-mod9.github.io/UCM/demos/TwistedMod12PrimeHelix_2000Rings.html) — Zero-Ring prime–even double helix through `#777`, with three `11/12` folds and a helical twist slider.
- [Mod-12 Torus Trig Chords](https://sigh-mod9.github.io/UCM/demos/Mod12TorusTrigChords.html) — Closed 12-spoke torus on Zero-Ring indexing. Tap two nodes to read spoke angle, sine, cosine, and chord length.
- [3D Toroidal Prime Standing Wave](https://sigh-mod9.github.io/UCM/demos/ToroidalPrimeStandingWave_3D.html) — Mod-12 prime strands on a torus, with twin chords and a `120°` spin lock.
- [Toroidal Closure & Inner Vortex](https://sigh-mod9.github.io/UCM/demos/ToroidalClosureInnerVortex.html) — Mod-12 helical strands, `120°` spine, and an inner-vortex particle field. The vortex reading is metaphor.

### Harmonic, periodic, strobe, and polyrhythm demos

- [D-Centered 3-Octave Harmony Wheel](https://sigh-mod9.github.io/UCM/demos/Geoctave.html) — 12-spoke geometric chord wheel centered on D.
- [Mod-9 Polyrhythm Sequencer v2](https://sigh-mod9.github.io/UCM/demos/mod9-polyrhythm-sequencer-v2.html) — 9-spoke drum sequencer with counter-rotating polygons and per-ring phase offsets.
- [Mod-12 Prime & Heartbeat Synthesizer](https://sigh-mod9.github.io/UCM/demos/Mod9-synth.html) — Dual-channel synth: D3 sine against a mirrored D2 kick heartbeat, 120 BPM.
- [Mod-9 Perfect Cymatic Cube](https://sigh-mod9.github.io/UCM/demos/Cube.html) — Standing-wave cube with independent X/Y/Z frequencies.
- [Mod-9 Sacred Geometry & Phyllotaxis](https://sigh-mod9.github.io/UCM/demos/Sacred9.html) — Seed of Life, Flower of Life, Metatron’s Cube, Mod-9 nonagram, golden-spiral presets.
- [Strobe Oscillator & Standing-Wave Torus](https://sigh-mod9.github.io/UCM/demos/StrobeOscillatorStandingWave.html) — Mod-12 `0 ↔ Limit` strobe and standing-wave torus.

---

## Lean 4 formalization

Live check: [Base9GeometricOrigin_v4.lean](https://live.lean-lang.org/#url=https://raw.githubusercontent.com/Sigh-Mod9/UCM/refs/heads/main/lean/Base9GeometricOrigin_v4.lean)

Theorem names were revised so each identifier matches the statement it proves ([PR #96](https://github.com/Sigh-Mod9/UCM/pull/96)). The full list, including old names, plain statements, and proof style, is in [`docs/LEAN_INVENTORY.md`](docs/LEAN_INVENTORY.md). That inventory counts 53 declarations in [`lean/`](lean/): 48 theorems and 5 lemmas.

[`lean/Base9GeometricOrigin_v4.lean`](lean/Base9GeometricOrigin_v4.lean) contains 36 theorems and 3 lemmas. Every declaration is checked with zero `sorry`, zero `native_decide`, and only the standard logical axioms (`propext`, `Classical.choice`, `Quot.sound`).

Companion files check odd-integer sums, modular casts, discrete amplitude identities, and `3 × 3` matrix commutators. Their current names describe those integer and modular statements. Older titles that suggested atomic, spherical-shell, or Yang–Mills conclusions are listed as old names in the inventory.

### Local build

Install [elan](https://github.com/leanprover/elan). The repo pins Lean `v4.37.0` and Mathlib `v4.37.0`.

```bash
lake exe cache get
lake build
```

GitHub Actions ([`.github/workflows/lean-ci.yml`](.github/workflows/lean-ci.yml)) rebuilds every file in `lean/` on push and pull request with `lake env lean`.

### Active modules

- [`lean/Base9GeometricOrigin_v4.lean`](lean/Base9GeometricOrigin_v4.lean) — Mod-9 register identities through Golden Ratio / `2π` arithmetic, plus Zero-Ring indexing and Spoke-12 (`p + 1`) residue facts.
- [`lean/AtomicAndHinge_Standalone.lean`](lean/AtomicAndHinge_Standalone.lean) — Odd-integer sums equal to `n²`, values of `2n²`, the `<5>` pairing, and prime `137` modulo `9`.
- [`lean/DimensionalShells_Standalone.lean`](lean/DimensionalShells_Standalone.lean) — Casts from `ZMod 9` and `ZMod 6` to `ZMod 3`, the count `36`, odd-integer sums, and comparisons of `-(1 / r²)`.
- [`lean/RussellHarmonicOctave_Standalone.lean`](lean/RussellHarmonicOctave_Standalone.lean) — Mirror symmetry of a 9-step integer sequence, `(A cos θ)² + (A sin θ)² = A²`, and sphere volume versus cube volume.
- [`lean/YangMillsSU3_Standalone.lean`](lean/YangMillsSU3_Standalone.lean) — Integer identities `3² = 9` and `8 + 1 = 9`, `exp(2πi / 3)` cube and sum identities, and traces and commutators of three listed `3 × 3` matrices.

### Archive

- [`archive/lean/Base9SelfSealing_v34.lean`](archive/lean/Base9SelfSealing_v34.lean)
- [`archive/lean/Base9SelfSealing_v18.lean`](archive/lean/Base9SelfSealing_v18.lean)

### What `v4` checks

1. **Seed counts** — `1³ = 1`, `1 + 7 + 1 = 9`, and the related integer counts in `one_cubed_seven_strata_counts_and_angle_products`.
2. **9-point register partition** — spine `{0, 3, 6}` versus circuit `{1, 2, 4, 5, 7, 8}`.
3. **Recursive doubling and prime residues** — `[1, 2, 4, 8, 7, 5]`; primes `p > 3` on the circuit; squares on `{1, 4, 7}`.
4. **Pythagorean and modular harmonics** — `3-4-5` in `ZMod 9`, modular inverses, and the comma ratio `531441/524288` modulo `9`.
5. **Wave cycles** — `3 · 2^k` on the spine; 24-step Pisano loop; standing-wave values at `0`, `2π/3`, and `4π/3`.
6. **Analytic identities recorded in the file** — a mod-9 Dirichlet character sum, reflection of `completedRiemannZeta`, `2π` return, and `1 / r²` scaling.
7. **Unit group and 9th roots** — `(ZMod 9)ˣ` isomorphism; 9-fold roots-of-unity sums.
8. **Decimal scales** — positive decreasing quantities `10^{-(d+1)}`, and floor identities for `1 + δ` with `0 ≤ δ < 1`.
9. **Golden ratio and `2π`** — `φ² = φ + 1`, the golden-angle split of `2π`, and `exp(i · 2π) = 1`.
10. **Unified conjunction** — `unified_base9_geometric_origin` collects selected earlier statements.
11. **Zero-Ring and Spoke-12** — `zeroRing 0 = 0`; for `n ≥ 1`, `zeroRing n = (n + 11) / 12`; seam `zeroRing (12k + 1) = k + 1`; `p % 12 = 11 → (p + 1) % 12 = 0`; `p + 1` divisible by `2`, `3`, `4`, and `6`; ring recovery `(p + 1) / 12 = zeroRing p` and `zeroRing (p + 1) = zeroRing p`.

The ring-144 counts, the `1,727,987` closure, the golden-twist totals, and the nested strata placements are computational notes. They are not theorems in these Lean files.

---

## Python / Blender

[`python/`](python/) holds the canonical Blender/Python build of the closed Mod-12 Prime–Even Torus (`#777`). [`python/build_torus_777.py`](python/build_torus_777.py) matches [`demos/Mod12PrimeEvenTorus_777.html`](demos/Mod12PrimeEvenTorus_777.html) in the closed state: Zero-Ring indexing, Ring 492 closure at `5,903` / `5,904`, shared tube radius `68`, clockwise evens, counter-clockwise odds, periodic 492-ring twist, and the `0 ↔ 5904` Polar Lock swap.

```bash
blender -b -P python/build_torus_777.py -- [--twist 0.0] [--poloidal 9] [--out PNG] [--blend FILE]
```

See [`python/README.md`](python/README.md) for requirements, CLI flags, and the Blender collection layout.

[`blender/strata/segments.py`](blender/strata/segments.py) builds the nested-strata prime segments. [`blender/strata/build_v15.py`](blender/strata/build_v15.py) writes those segments into a Blender scene. The source and output `.blend` paths in that builder are outside this repository.

```bash
python3 -c "from segments import build_segments, sieve; segs = build_segments(7, sieve(int(2.2e6 * 8) + 1000)); print([(s['shell'], s['closing_prime'], s['prime_count'], len(s['primes'])) for s in segs])"
```

Run that check from [`blender/strata/`](blender/strata/).

---

## Empirical and numerical analysis

These figures are measured on the discrete Mod-12 embedding. They report what the coordinates do. They do not claim a physical lock. Full methodology and the same verified numbers are in [`data/triangulation_zero_twist_summary.md`](data/triangulation_zero_twist_summary.md).

**Zero-twist prime triangulation and Cramér controls** were run at four spoke-11 closures, with 10 Cramér-random controls per scale, in `float64`:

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

The later constellation search on the 7-strata torus is recorded above as a null result.

---

## Repository contents

`README.md` and `index.html` stay at the repository root so GitHub and GitHub Pages keep working.

- [`lean/`](lean/) — Lean 4 formalizations
- [`python/`](python/) — Blender/Python canonical `#777` torus build
- [`blender/strata/`](blender/strata/) — nested-strata segment builder and Blender placement script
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

The current hub page does not include those diagram anchors. The diagram files remain in `docs/`.

---

## Author

Independent research by [Sigh-Mod9](https://github.com/Sigh-Mod9). Follow on X: [@Sol_Sigh](https://x.com/Sol_Sigh).

Licensed under the [MIT License](LICENSE).
