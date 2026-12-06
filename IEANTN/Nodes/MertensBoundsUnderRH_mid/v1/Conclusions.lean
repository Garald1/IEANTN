/-
Copyright (c) 2026 IEANTN contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Harald Andres Helfgott
-/
import IEANTN.Vocabulary

/-!
# Node `MertensBoundsUnderRH_mid`

Claude, *Explicit bounds for the Mertens function under the Riemann hypothesis* (2026): (1.4) with
`c = 1/2` for `10^219 ≤ x ≤ e^B`, `B = 2030443649883725 / 2^27 = 15127984.0609…`. With
`MertensBoundsUnderRH_low` (below `10^219`) it is one of the two pieces that `MertensBoundsUnderRH`
assembles into Theorem 1.1. The split is made only so that each verification fits in one run of
the verification workflow; the note proves Theorem 1.1 in one piece.

In the note, this range is covered by sets 6–8 of its small certificate (§4.2). `B` is where set 8
ends and set 9 begins: a multiple of `2^-27`, just below `6570000 log 10` (by less than `2·10^-9`).
It is stated exactly, because `MertensBoundsUnderRH` continues from exactly there; a rounder
endpoint would leave a gap.
-/

namespace MertensBoundsUnderRH_mid.v1

/-- **(1.4) with `c = 1/2` for `10^219 ≤ x ≤ e^B`.** Assume the Riemann hypothesis (Mathlib's
`RiemannHypothesis`). Then `|M(x)| ≤ √x exp(log x / (2 log log x))` for every `x ≥ 10^219` with
`log x ≤ B = 2030443649883725 / 2^27`.

`M(x) = ∑_{1 ≤ n ≤ x} μ(n)` is `IEANTN.mertens`. -/
def theorem_1_1_mid : Prop :=
  RiemannHypothesis → ∀ x : ℝ, 10 ^ 219 ≤ x → Real.log x ≤ 2030443649883725 / 2 ^ 27 →
    |IEANTN.mertens x| ≤ Real.sqrt x * Real.exp (0.5 * (Real.log x / Real.log (Real.log x)))

end MertensBoundsUnderRH_mid.v1
