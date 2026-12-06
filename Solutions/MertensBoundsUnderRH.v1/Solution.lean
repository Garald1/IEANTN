/-
Copyright (c) 2026 IEANTN contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Harald Andres Helfgott
-/
import IEANTN.Nodes.MertensBoundsUnderRH.v1.Conclusions
import IEANTN.Nodes.MertensBoundsUnderRH_low.v1.Conclusions
import IEANTN.Nodes.MertensBoundsUnderRH_mid.v1.Conclusions
import IEANTN.Nodes.RosserSchoenfeld1962.v1.Conclusions
import IEANTN.Nodes.ZetaHadamard.v1.Conclusions
import IEANTN.Nodes.WeilExplicitFormula.v1.Conclusions
import MertensNote.TheoremOneOneParts

/-!
# Solution: `MertensBoundsUnderRH.v1`

Proves the same declarations `Challenge.lean` states. Do **not** import the challenge module --
Comparator compares two modules declaring the same names, so importing it would collide.

The proofs are in the library `MertensNote` of `Garald1/WeilExplicitFormula`, pinned in
`lakefile.toml`:
* `MertensNote.theorem_1_1_v2_of_parts` for (1.4): below `e^B` the two imported pieces; beyond, sets
  9–14 of the note's small certificate (each interval checked by the kernel) up to `log x = 10^40`,
  and Proposition 4.3 beyond;
* `MertensNote.proposition_4_3_of` for (1.5).
Their statements are this node's conclusions with the library's own `mertens` and `bound`, and their
hypotheses are the imported conclusions verbatim, with the library's own copies of the Vocabulary
they use; so they apply as is, by unfolding.
-/

theorem MertensBoundsUnderRH.v1.challenge_theorem_1_1
    (mertensboundsunderrh_low_v1_theorem_1_1_low : MertensBoundsUnderRH_low.v1.theorem_1_1_low)
    (mertensboundsunderrh_mid_v1_theorem_1_1_mid : MertensBoundsUnderRH_mid.v1.theorem_1_1_mid)
    (rosserschoenfeld1962_v1_equation_3_35 : RosserSchoenfeld1962.v1.equation_3_35)
    (zetahadamard_v1_logderiv_partial_fractions : ZetaHadamard.v1.logDeriv_partial_fractions)
    (weilexplicitformula_v1_theorem_12_13 : WeilExplicitFormula.v1.theorem_12_13) :
    MertensBoundsUnderRH.v1.theorem_1_1 :=
  MertensNote.theorem_1_1_v2_of_parts mertensboundsunderrh_low_v1_theorem_1_1_low
    mertensboundsunderrh_mid_v1_theorem_1_1_mid rosserschoenfeld1962_v1_equation_3_35
    zetahadamard_v1_logderiv_partial_fractions weilexplicitformula_v1_theorem_12_13

theorem MertensBoundsUnderRH.v1.challenge_theorem_1_1_tail
    (rosserschoenfeld1962_v1_equation_3_35 : RosserSchoenfeld1962.v1.equation_3_35)
    (zetahadamard_v1_logderiv_partial_fractions : ZetaHadamard.v1.logDeriv_partial_fractions)
    (weilexplicitformula_v1_theorem_12_13 : WeilExplicitFormula.v1.theorem_12_13) :
    MertensBoundsUnderRH.v1.theorem_1_1_tail :=
  MertensNote.proposition_4_3_of zetahadamard_v1_logderiv_partial_fractions
    weilexplicitformula_v1_theorem_12_13 rosserschoenfeld1962_v1_equation_3_35
