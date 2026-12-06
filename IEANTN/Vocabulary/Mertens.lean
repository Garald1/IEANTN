/-
Copyright (c) 2026 IEANTN contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Harald Andres Helfgott
-/
import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# The Mertens function

`mertens x = M(x) = ∑_{1 ≤ n ≤ x} μ(n)`, for real `x`.
-/

namespace IEANTN

/-- The Mertens function `M(x) = ∑_{1 ≤ n ≤ x} μ(n)` of a real `x`: the sum of the Möbius function
over `1 ≤ n ≤ ⌊x⌋`. For `x < 1` the sum is empty and `M(x) = 0` (`⌊x⌋₊ = 0` for `x < 1`, negative
`x` included). -/
noncomputable def mertens (x : ℝ) : ℝ :=
  ∑ n ∈ Finset.Icc 1 ⌊x⌋₊, (ArithmeticFunction.moebius n : ℝ)

end IEANTN
