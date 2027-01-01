# UCM: The Universal Constant Model

**The Immutable 12 Cycles of the Cosmic Clock and the Modulo 3-6-9 Timing**

UCM places the integers on a Mod-9 register and a Mod-12 clock, then draws them as a ladder of three strands. The notes below describe that construction.

## Live links

- Hub: https://sigh-mod9.github.io/UCM/
- Prime Torus: https://sigh-mod9.github.io/UCM/demos/ClockLadderTorus.html
- Harmonic Periodic Wheel — 9 Octaves (2D): https://sigh-mod9.github.io/UCM/demos/HarmonicPeriodicWheel_2D_9Octaves.html
- 3D Helical Periodic Spiral (9 Octaves): https://sigh-mod9.github.io/UCM/demos/HelicalPeriodicSpiral_3D_9Octaves.html

## The moduli

Mod 9 has a 3-6-9 spine and a doubling circuit 1-2-4-8-7-5. The circuit is the digit roots of repeated doubling.

Mod 12 is a 12-spoke clock. 12 is the smallest clock where 3, 6 and 9 land as the quarter marks.

Halves come from mod 12 and thirds from mod 9. Mod 12 steps are 30 degrees and mod 9 steps are 40 degrees, so 3 steps of mod 9 and 4 steps of mod 12 meet at 120 degrees.

## Decimal fractions

“Point nine” means nine points, like a Rubik’s cube face. This table counts those points. It is not a base-10 value. In base 10, 1/3 and 2/3 fall between these rungs.

| Decimal | Reading |
| --- | --- |
| 0.19 repeating | 0.2 |
| 0.29 repeating | 3 of 9 = 1/3 |
| 0.59 repeating | 6 of 9 = 2/3 |
| 0.89 repeating | 9 of 9 = 3/3 |
| 0.99 repeating | 1 |

## Ladder construction

`ring(n) = ceil(n / 12)`. Ring 0 holds only 0. Node `n` sits on spoke `n mod 12`, or spoke 12 when `n` is a multiple of 12.

Node 1 is the splitter. Three strands start there:

- Prime line: 1 → 5 → 7 → 11 → 13 …
- Even line: 1 → 2 → 4 → 6 …
- Odd line: 1 → 3 → 9 → 15 → 21 → 25 … (3 and the odd composites)

After the split, no two lines share a node. The lines step in strict numeric order and never shift.

Colors: primes red `#FF0000`, evens green `#00FF00`, odds blue `#0000FF`.

Close Torus is a pure bend of the ladder into a ring, with no twist or compensation. Helical Twist holds the bottom clock fixed and rotates the top clock by whole revolutions. The rings between turn proportionally.

The Doubling Circuit closure rungs are 12, 24, 36, then doubling: 72, 144, 288, 576, 1152, 2304, 4608, 9216, and so on.
