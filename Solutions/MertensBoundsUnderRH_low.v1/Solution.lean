/-
Copyright (c) 2026 IEANTN contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Harald Andres Helfgott
-/
import IEANTN.Nodes.MertensBoundsUnderRH_low.v1.Conclusions
import IEANTN.Nodes.ZetaHadamard.v1.Conclusions
import IEANTN.Nodes.WeilExplicitFormula.v1.Conclusions
import MertensNote.TheoremOneOneLow

/-!
# Solution: `MertensBoundsUnderRH_low.v1`

Proves the same declaration `Challenge.lean` states. Do **not** import the challenge module --
Comparator compares two modules declaring the same names, so importing it would collide.

The proof is `MertensNote.theorem_1_1_v2_low_of` of the library `MertensNote` of
`Garald1/WeilExplicitFormula`, pinned in `lakefile.toml`: sets 0–5 of the note's small certificate
and the decades 14, 15 and 23–27 of its decade certificate, each interval checked by the kernel.
Its statement `MertensNote.theorem_1_1_v2_low` is this node's conclusion with the library's own
`mertens` and `bound`, and its hypotheses `MertensNote.Inputs.ZetaPartialFractions` and
`MertensNote.Inputs.WeilExplicitFormula` are the conclusions `ZetaHadamard.v1.logDeriv_partial_fractions`
and `WeilExplicitFormula.v1.theorem_12_13` verbatim, with the library's own copies of the Vocabulary
they use; so it applies as is, by unfolding.
-/

theorem MertensBoundsUnderRH_low.v1.challenge_theorem_1_1_low
    (zetahadamard_v1_logderiv_partial_fractions : ZetaHadamard.v1.logDeriv_partial_fractions)
    (weilexplicitformula_v1_theorem_12_13 : WeilExplicitFormula.v1.theorem_12_13) :
    MertensBoundsUnderRH_low.v1.theorem_1_1_low :=
  MertensNote.theorem_1_1_v2_low_of zetahadamard_v1_logderiv_partial_fractions
    weilexplicitformula_v1_theorem_12_13
