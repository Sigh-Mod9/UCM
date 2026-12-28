# Python / Blender

Canonical closed-torus build of the Mod-12 Prime–Even Torus (`#777`) for Blender.

[`build_torus_777.py`](build_torus_777.py) writes a `.blend` scene and a PNG preview. Geometry matches [`demos/Mod12PrimeEvenTorus_777.html`](../demos/Mod12PrimeEvenTorus_777.html) on `main` after PR #78, in the closed state (`torusMorph = 1`).

## Requirements

- [Blender](https://www.blender.org/) with its bundled Python (`bpy`, `mathutils`, `bmesh`).
- Coordinates use 64-bit floats (`float64`).
- Cycles rendering auto-selects a HIP, OPTIX, CUDA, or ONEAPI GPU when one is available; otherwise it uses the CPU.

## Usage

From the repository root:

```bash
blender -b -P python/build_torus_777.py -- [--twist 0.0] [--poloidal 9] [--out PNG] [--blend FILE] [--samples 96] [--elev 64.0]
```

Defaults: twist `0.0`, poloidal `9`, 96 samples, camera elevation `64.0°`. Output files default to `python/torus_777_preview.png` and `python/torus_777_canonical.blend`. Demo Y-up coordinates are mapped to Blender Z-up as `(x, z, y)`.

## Canonical geometry

- **Zero-Ring indexing.** Ring 0 holds only `0` (Spoke 12); `ring(n) = ceil(n / 12)`.
- **Ring 492 closure.** Prime `#777 = 5903` is Ring 492 Spoke 11; closing even `5904` is Ring 492 Spoke 12.
- **Shared tube radius.** Primes, evens, and odds all sit on radius `68`, the 12 clock spoke tips.
- **Directions.** Evens run clockwise `2–4–6–8–10–12`; odds run counter-clockwise `11–9–7–5–3–1` on each ring.
- **Periodic 492-ring twist.** Locked twist is the nearest whole number of turns spread over the 492 rings, so the Ring 492 → 1 seam has no kink.
- **Polar Lock swap.** `0 ↔ 5904`: `5904` sits at the center `(0, 0, 0)`; `0` takes `5904`'s Ring 492 Spoke 12 slot on the shell (`5902 → 0 → 2`). A white axis runs `0 → 5904`.

Closed-torus starter chords `1 → 2` (even shell) and `1 → 5` (prime line) are not drawn. The interior prime line is hidden once closed.

## Blender collections

```
UCM_Torus_777
├── Primes
│   ├── Primes_Spoke_1
│   ├── Primes_Spoke_5
│   ├── Primes_Spoke_7
│   └── Primes_Spoke_11
├── Evens_Shell
├── Odds_CounterRotating
└── PolarLock
```
