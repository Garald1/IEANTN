/-
Copyright (c) 2026 IEANTN contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Harald Andres Helfgott
-/
import IEANTN.Nodes.MertensBoundsUnderRH_mid.v1.Conclusions
import IEANTN.Nodes.RosserSchoenfeld1962.v1.Conclusions
import IEANTN.Nodes.ZetaHadamard.v1.Conclusions
import IEANTN.Nodes.WeilExplicitFormula.v1.Conclusions
import MertensNote.TheoremOneOneParts

/-!
# Solution: `MertensBoundsUnderRH_mid.v1`

Proves the same declaration `Challenge.lean` states. Do **not** import the challenge module --
Comparator compares two modules declaring the same names, so importing it would collide.

The proof is `MertensNote.theorem_1_1_v2_mid_of` of the library `MertensNote` of
`Garald1/WeilExplicitFormula`, pinned in `lakefile.toml`: sets 6–8 of the note's small certificate,
each interval checked by the kernel. Its statement `MertensNote.theorem_1_1_v2_mid` is this node's
conclusion with the library's own `mertens`, `bound` and `logEndMid = 2030443649883725 / 2^27`, and
its hypotheses are the three imported conclusions verbatim, with the library's own copies of the
Vocabulary they use; so it applies as is, by unfolding.
-/

theorem MertensBoundsUnderRH_mid.v1.challenge_theorem_1_1_mid
    (rosserschoenfeld1962_v1_equation_3_35 : RosserSchoenfeld1962.v1.equation_3_35)
    (zetahadamard_v1_logderiv_partial_fractions : ZetaHadamard.v1.logDeriv_partial_fractions)
    (weilexplicitformula_v1_theorem_12_13 : WeilExplicitFormula.v1.theorem_12_13) :
    MertensBoundsUnderRH_mid.v1.theorem_1_1_mid :=
  MertensNote.theorem_1_1_v2_mid_of rosserschoenfeld1962_v1_equation_3_35
    zetahadamard_v1_logderiv_partial_fractions weilexplicitformula_v1_theorem_12_13
