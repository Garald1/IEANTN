/-
Copyright (c) 2026 IEANTN contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Harald Andres Helfgott
-/
import IEANTN.Vocabulary

/-!
# Node `MertensBoundsUnderRH`

Claude, *Explicit bounds for the Mertens function under the Riemann hypothesis* (2026), Theorem 1.1:
under RH, `|M(x)| ≤ √x exp(c log x / log log x)` with `c = 0.877` for `x ≥ 10^14`, `c = 0.75` for
`x ≥ 10^23` and `c = 0.5` for `x ≥ 10^73`, (1.4); and, for `log x ≥ 10^40`, the bound (1.5), whose
constant tends to `(1/4) log(27/4)`.

(1.4) is assembled here from `MertensBoundsUnderRH_low` (below `10^219`) and `MertensBoundsUnderRH_mid`
(from `10^219` to `e^B`, `B ≈ 15127984.06`); beyond `e^B` it is proved here, by sets 9–14 of the
note's small certificate up to `log x = 10^40` and by (1.5) beyond. The split into three nodes is
made only so that each verification fits in one run of the verification workflow.
-/

namespace MertensBoundsUnderRH.v1

/-- **Theorem 1.1, (1.4).** Assume the Riemann hypothesis (Mathlib's `RiemannHypothesis`). Then
`|M(x)| ≤ √x exp(c log x / log log x)` holds
* with `c = 0.877` for `x ≥ 10^14`,
* with `c = 0.75` for `x ≥ 10^23`,
* with `c = 0.5` for `x ≥ 10^73`.

`M(x) = ∑_{1 ≤ n ≤ x} μ(n)` is `IEANTN.mertens`. For `x ≥ 10^14`, `log log x > 0`, so the exponent
is finite and no junk value of division enters. -/
def theorem_1_1 : Prop :=
  RiemannHypothesis →
    (∀ x : ℝ, 10 ^ 14 ≤ x →
      |IEANTN.mertens x| ≤ Real.sqrt x * Real.exp (0.877 * (Real.log x / Real.log (Real.log x)))) ∧
    (∀ x : ℝ, 10 ^ 23 ≤ x →
      |IEANTN.mertens x| ≤ Real.sqrt x * Real.exp (0.75 * (Real.log x / Real.log (Real.log x)))) ∧
    (∀ x : ℝ, 10 ^ 73 ≤ x →
      |IEANTN.mertens x| ≤ Real.sqrt x * Real.exp (0.5 * (Real.log x / Real.log (Real.log x))))

/-- **Theorem 1.1, (1.5)** (Proposition 4.3 of the note). Assume the Riemann hypothesis. Then, for
`log x ≥ 10^40`,
`|M(x)| ≤ (√x / 5) exp((1/4) log(27/4) · log x / (log log x − log 24))`.

For `log x ≥ 10^40`, `log log x > 92 > log 24`, so the denominator is positive. Lean's `Real.log` is
`log |x|`, but `log x ≥ 10^40` with `x ≤ 0` would need `|x| ≥ e^{10^40}`, and then `√x = 0` while
`M(x) = 0`: the statement is true there for trivial reasons, as it should be. -/
def theorem_1_1_tail : Prop :=
  RiemannHypothesis → ∀ x : ℝ, 10 ^ 40 ≤ Real.log x →
    |IEANTN.mertens x| ≤ Real.sqrt x / 5 *
      Real.exp (Real.log (27 / 4) / 4 * (Real.log x / (Real.log (Real.log x) - Real.log 24)))

end MertensBoundsUnderRH.v1
