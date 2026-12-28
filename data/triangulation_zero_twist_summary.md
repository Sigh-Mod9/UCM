# Zero-Twist Prime Triangulation & Cramér Controls

Numerical note for the Universal Constant Model. This file records only the verified figures from the zero-twist triangulation runs.

## Methodology

- Closures: spoke-11 primes `71`, `5,903`, `35,423`, and `100,019`.
- Indexing: canonical Zero-Ring, with Ring 0 holding only `0` and `ring(n) = ceil(n / 12)` for `n >= 1`.
- Prime counts on those ladders: `20`, `777`, `3,773`, and `9,594`.
- Controls: 10 Cramér-random controls per scale, drawn as random `{1, 5, 7, 11} mod 12`.
- Precision: `float64`.
- Origin-anchored test: `(0, p - 1, p - 2) → p`, elevation off the `(0, E, O)` plane.
- Local rung dihedral: mean `|Δθ|` along successive rungs.
- Sweeps: poloidal `0.5–12` × twist `-360°` to `+360°`.
- Comparison: real primes versus the Cramér controls on the tested metrics, including the period-6 FFT peak.

These measurements are theory-neutral. They describe the discrete Mod-12 embedding.

## Closures

| Closure prime `p` | Primes |
| --- | ---: |
| `71` | 20 |
| `5,903` | 777 |
| `35,423` | 3,773 |
| `100,019` | 9,594 |

## Origin-anchored elevation

- Every prime on spokes `5`, `7`, and `11` (~75% of primes) has exact `0.000` elevation off the `(0, E, O)` plane.
- Only spoke-1 primes lift off-plane, because `p - 1` and `p - 2` wrap the mod-12 seam.
- Spoke-1 RMS elevation: `0.784` at `5,903`, `0.133` at `35,423`, `0.048` at `100,019`.

## Local rung dihedral

- Mean `|Δθ|` shrinks `0.98°` (`5,903`) → `0.17°` (`35,423`) → `0.06°` (`100,019`).
- Transitions inside spokes `5`, `7`, and `11` stay within `±0.01°`.
- Spoke-1 seam transitions jump `2.05°–2.89°`.

## Poloidal × twist sweeps

- No universal lock angle appears.
- Real primes stay within `|z| < 2` of the random `{1, 5, 7, 11} mod 12` Cramér controls across all tested metrics.
- Period-6 FFT peak at `100,019`: `556` vs `562`.

## Numerical precision

`float32` (`2^24`) introduces rounding drift at high prime scales. Precision benchmarks and analysis scripts use `float64`.
