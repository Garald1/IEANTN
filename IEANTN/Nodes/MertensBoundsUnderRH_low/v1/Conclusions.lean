/-
Copyright (c) 2026 IEANTN contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Harald Andres Helfgott
-/
import IEANTN.Vocabulary

/-!
# Node `MertensBoundsUnderRH_low`

Claude, *Explicit bounds for the Mertens function under the Riemann hypothesis* (2026): Theorem 1.1,
(1.4), for `x ≤ 10^219`. With `MertensBoundsUnderRH_mid` (from `10^219` to `e^B`, `B ≈ 15127984.06`)
it is one of the two pieces that `MertensBoundsUnderRH` assembles into Theorem 1.1. The split is
made only so that each verification fits in one run of the verification workflow; the note proves
Theorem 1.1 in one piece.

In the note, this range is covered by sets 0–5 of its small certificate (§4.2), together with the
certificate of one parameter set per decade for the decades `10^14`–`10^16` and `10^23`–`10^28`.
-/

namespace MertensBoundsUnderRH_low.v1

/-- **Theorem 1.1, (1.4), up to `10^219`.** Assume the Riemann hypothesis (Mathlib's
`RiemannHypothesis`). Then `|M(x)| ≤ √x exp(c log x / log log x)` holds
* with `c = 0.877` for `10^14 ≤ x ≤ 10^219`,
* with `c = 0.75` for `10^23 ≤ x ≤ 10^219`,
* with `c = 0.5` for `10^73 ≤ x ≤ 10^219`.

`M(x) = ∑_{1 ≤ n ≤ x} μ(n)` is `IEANTN.mertens`. For `x ≥ 10^14`, `log log x > 0`, so the exponent
is finite and no junk value of division enters. -/
def theorem_1_1_low : Prop :=
  RiemannHypothesis →
    (∀ x : ℝ, 10 ^ 14 ≤ x → x ≤ 10 ^ 219 →
      |IEANTN.mertens x| ≤ Real.sqrt x * Real.exp (0.877 * (Real.log x / Real.log (Real.log x)))) ∧
    (∀ x : ℝ, 10 ^ 23 ≤ x → x ≤ 10 ^ 219 →
      |IEANTN.mertens x| ≤ Real.sqrt x * Real.exp (0.75 * (Real.log x / Real.log (Real.log x)))) ∧
    (∀ x : ℝ, 10 ^ 73 ≤ x → x ≤ 10 ^ 219 →
      |IEANTN.mertens x| ≤ Real.sqrt x * Real.exp (0.5 * (Real.log x / Real.log (Real.log x))))

end MertensBoundsUnderRH_low.v1
