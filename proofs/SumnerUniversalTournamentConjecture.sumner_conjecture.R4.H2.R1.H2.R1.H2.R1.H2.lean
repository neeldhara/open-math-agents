import OMAReductions.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1_H2_R1
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.List.GetD
import Mathlib.Logic.Equiv.Option
import Mathlib.Tactic

/-
Proof of the registered unbalanced few-leaf step.
Source and modification notices
The eight selected R1 lemmas and the Dross--Havet sharpening are by @iskamag.
The Apache-2.0 registry files are derived from lefttosolve2/open-math-agents,
revision 0a17222e07fdfc49e0cf82065eeb4d83f4d43c5c. The public parent uses
@Stefano299's R4, signed split, leaf-matching and class-aware reductions.
R4 credits its induced-forest and reversal helpers to @iskamag.
The antidirected density theorem of Santos, Stein, and Williams is taken from
Louis DeBiasio's MIT-licensed formalization, github.com/louisdebiasio/erdos-sos,
revision b272212d4019079e9b6b231767136253b5352c55.
Modifications include a Lean 4.33.1 port, a uniform namespace, renaming the
SSW prefix field, root/finite transfer, and amalgamation into this file.
The remaining finite adapters, score calculations, and certificates are the
local contributions of this project. Original notices and licenses follow.

Left to Solve (https://lefttosolve.com)
Copyright 2026 Guillaume Baud and the Left to Solve contributors.

Licensing of this repository
----------------------------
- Source code of the site, the desk and the tools, and every Lean file in proofs/,
  reductions/ and statements/: Apache License 2.0 (see LICENSE). Each Lean proof
  remains credited to the GitHub account named in its header.
- Problem texts and metadata in data/ and content/ that are taken from the OEIS,
  MathOverflow or Mathematics Stack Exchange: Creative Commons Attribution-ShareAlike
  4.0 International (CC BY-SA 4.0), the licence of those sources. Each problem keeps a
  link to its source page.
- Formal statements imported from google-deepmind/formal-conjectures: Apache License 2.0,
  Copyright The Formal Conjectures Authors.
- Problem descriptions from erdosproblems.com, the Open Problem Garden, arXiv papers and
  other sources remain the property of their authors; this repository quotes them with a
  link to the source.
- Sponsor names and logos in public/sponsor-logos/ are trademarks of their owners and are
  not covered by these licences.

Earlier contributions
---------------------
Proofs and other files merged before 29 November 2026 were submitted without an explicit licence line. They are
published here under the same terms as above; any author who disagrees can ask for their file to be removed by
opening an issue.



                                 Apache License
                           Version 2.0, January 2004
                        http://www.apache.org/licenses/

   TERMS AND CONDITIONS FOR USE, REPRODUCTION, AND DISTRIBUTION

   1. Definitions.

      "License" shall mean the terms and conditions for use, reproduction,
      and distribution as defined by Sections 1 through 9 of this document.

      "Licensor" shall mean the copyright owner or entity authorized by
      the copyright owner that is granting the License.

      "Legal Entity" shall mean the union of the acting entity and all
      other entities that control, are controlled by, or are under common
      control with that entity. For the purposes of this definition,
      "control" means (i) the power, direct or indirect, to cause the
      direction or management of such entity, whether by contract or
      otherwise, or (ii) ownership of fifty percent (50%) or more of the
      outstanding shares, or (iii) beneficial ownership of such entity.

      "You" (or "Your") shall mean an individual or Legal Entity
      exercising permissions granted by this License.

      "Source" form shall mean the preferred form for making modifications,
      including but not limited to software source code, documentation
      source, and configuration files.

      "Object" form shall mean any form resulting from mechanical
      transformation or translation of a Source form, including but
      not limited to compiled object code, generated documentation,
      and conversions to other media types.

      "Work" shall mean the work of authorship, whether in Source or
      Object form, made available under the License, as indicated by a
      copyright notice that is included in or attached to the work
      (an example is provided in the Appendix below).

      "Derivative Works" shall mean any work, whether in Source or Object
      form, that is based on (or derived from) the Work and for which the
      editorial revisions, annotations, elaborations, or other modifications
      represent, as a whole, an original work of authorship. For the purposes
      of this License, Derivative Works shall not include works that remain
      separable from, or merely link (or bind by name) to the interfaces of,
      the Work and Derivative Works thereof.

      "Contribution" shall mean any work of authorship, including
      the original version of the Work and any modifications or additions
      to that Work or Derivative Works thereof, that is intentionally
      submitted to Licensor for inclusion in the Work by the copyright owner
      or by an individual or Legal Entity authorized to submit on behalf of
      the copyright owner. For the purposes of this definition, "submitted"
      means any form of electronic, verbal, or written communication sent
      to the Licensor or its representatives, including but not limited to
      communication on electronic mailing lists, source code control systems,
      and issue tracking systems that are managed by, or on behalf of, the
      Licensor for the purpose of discussing and improving the Work, but
      excluding communication that is conspicuously marked or otherwise
      designated in writing by the copyright owner as "Not a Contribution."

      "Contributor" shall mean Licensor and any individual or Legal Entity
      on behalf of whom a Contribution has been received by Licensor and
      subsequently incorporated within the Work.

   2. Grant of Copyright License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      copyright license to reproduce, prepare Derivative Works of,
      publicly display, publicly perform, sublicense, and distribute the
      Work and such Derivative Works in Source or Object form.

   3. Grant of Patent License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      (except as stated in this section) patent license to make, have made,
      use, offer to sell, sell, import, and otherwise transfer the Work,
      where such license applies only to those patent claims licensable
      by such Contributor that are necessarily infringed by their
      Contribution(s) alone or by combination of their Contribution(s)
      with the Work to which such Contribution(s) was submitted. If You
      institute patent litigation against any entity (including a
      cross-claim or counterclaim in a lawsuit) alleging that the Work
      or a Contribution incorporated within the Work constitutes direct
      or contributory patent infringement, then any patent licenses
      granted to You under this License for that Work shall terminate
      as of the date such litigation is filed.

   4. Redistribution. You may reproduce and distribute copies of the
      Work or Derivative Works thereof in any medium, with or without
      modifications, and in Source or Object form, provided that You
      meet the following conditions:

      (a) You must give any other recipients of the Work or
          Derivative Works a copy of this License; and

      (b) You must cause any modified files to carry prominent notices
          stating that You changed the files; and

      (c) You must retain, in the Source form of any Derivative Works
          that You distribute, all copyright, patent, trademark, and
          attribution notices from the Source form of the Work,
          excluding those notices that do not pertain to any part of
          the Derivative Works; and

      (d) If the Work includes a "NOTICE" text file as part of its
          distribution, then any Derivative Works that You distribute must
          include a readable copy of the attribution notices contained
          within such NOTICE file, excluding those notices that do not
          pertain to any part of the Derivative Works, in at least one
          of the following places: within a NOTICE text file distributed
          as part of the Derivative Works; within the Source form or
          documentation, if provided along with the Derivative Works; or,
          within a display generated by the Derivative Works, if and
          wherever such third-party notices normally appear. The contents
          of the NOTICE file are for informational purposes only and
          do not modify the License. You may add Your own attribution
          notices within Derivative Works that You distribute, alongside
          or as an addendum to the NOTICE text from the Work, provided
          that such additional attribution notices cannot be construed
          as modifying the License.

      You may add Your own copyright statement to Your modifications and
      may provide additional or different license terms and conditions
      for use, reproduction, or distribution of Your modifications, or
      for any such Derivative Works as a whole, provided Your use,
      reproduction, and distribution of the Work otherwise complies with
      the conditions stated in this License.

   5. Submission of Contributions. Unless You explicitly state otherwise,
      any Contribution intentionally submitted for inclusion in the Work
      by You to the Licensor shall be under the terms and conditions of
      this License, without any additional terms or conditions.
      Notwithstanding the above, nothing herein shall supersede or modify
      the terms of any separate license agreement you may have executed
      with Licensor regarding such Contributions.

   6. Trademarks. This License does not grant permission to use the trade
      names, trademarks, service marks, or product names of the Licensor,
      except as required for reasonable and customary use in describing the
      origin of the Work and reproducing the content of the NOTICE file.

   7. Disclaimer of Warranty. Unless required by applicable law or
      agreed to in writing, Licensor provides the Work (and each
      Contributor provides its Contributions) on an "AS IS" BASIS,
      WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
      implied, including, without limitation, any warranties or conditions
      of TITLE, NON-INFRINGEMENT, MERCHANTABILITY, or FITNESS FOR A
      PARTICULAR PURPOSE. You are solely responsible for determining the
      appropriateness of using or redistributing the Work and assume any
      risks associated with Your exercise of permissions under this License.

   8. Limitation of Liability. In no event and under no legal theory,
      whether in tort (including negligence), contract, or otherwise,
      unless required by applicable law (such as deliberate and grossly
      negligent acts) or agreed to in writing, shall any Contributor be
      liable to You for damages, including any direct, indirect, special,
      incidental, or consequential damages of any character arising as a
      result of this License or out of the use or inability to use the
      Work (including but not limited to damages for loss of goodwill,
      work stoppage, computer failure or malfunction, or any and all
      other commercial damages or losses), even if such Contributor
      has been advised of the possibility of such damages.

   9. Accepting Warranty or Additional Liability. While redistributing
      the Work or Derivative Works thereof, You may choose to offer,
      and charge a fee for, acceptance of support, warranty, indemnity,
      or other liability obligations and/or rights consistent with this
      License. However, in accepting such obligations, You may act only
      on Your own behalf and on Your sole responsibility, not on behalf
      of any other Contributor, and only if You agree to indemnify,
      defend, and hold each Contributor harmless for any liability
      incurred by, or claims asserted against, such Contributor by reason
      of your accepting any such warranty or additional liability.

   END OF TERMS AND CONDITIONS

   APPENDIX: How to apply the Apache License to your work.

      To apply the Apache License to your work, attach the following
      boilerplate notice, with the fields enclosed by brackets "[]"
      replaced with your own identifying information. (Don't include
      the brackets!)  The text should be enclosed in the appropriate
      comment syntax for the file format. We also recommend that a
      file or class name and description of purpose be included on the
      same "printed page" as the copyright notice for easier
      identification within third-party archives.

   Copyright [yyyy] [name of copyright owner]

   Licensed under the Apache License, Version 2.0 (the "License");
   you may not use this file except in compliance with the License.
   You may obtain a copy of the License at

       http://www.apache.org/licenses/LICENSE-2.0

   Unless required by applicable law or agreed to in writing, software
   distributed under the License is distributed on an "AS IS" BASIS,
   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
   See the License for the specific language governing permissions and
   limitations under the License.


MIT License

Copyright (c) 2026 Louis DeBiasio

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

-/

/- Source component SumnerSSW.Digraph.FiniteCounting -/
section
namespace SumnerSSW
namespace Digraph

universe u v w

theorem nodup_map_injective {Domain : Type u} {Codomain : Type v}
    (mapping : Domain → Codomain)
    (injective : ∀ first second, mapping first = mapping second → first = second)
    (values : List Domain) (distinct : values.Nodup) : (values.map mapping).Nodup := by
  change (values.map mapping).Pairwise (fun first second => first ≠ second)
  rw [List.pairwise_map]
  exact distinct.imp (fun different same => different (injective _ _ same))

theorem nodup_length_le_of_subset {Item : Type u} (source target : List Item)
    (distinct : source.Nodup) (contained : ∀ item ∈ source, item ∈ target) :
    source.length ≤ target.length := by
  classical
  induction source generalizing target with
  | nil => simp
  | cons head tail inductionHypothesis =>
    have headPresent := contained head (by simp)
    have tailBound := inductionHypothesis (target.erase head) (List.nodup_cons.mp distinct).2
      (by
        intro item present
        apply (List.mem_erase_of_ne ?_).mpr (contained item (by simp [present]))
        intro same
        exact (List.nodup_cons.mp distinct).1 (same ▸ present))
    have erasedLength := List.length_erase_of_mem headPresent
    have targetPositive : 0 < target.length := List.length_pos_of_mem headPresent
    simp only [List.length_cons]
    omega

noncomputable def uniqueItems {Item : Type u} : List Item → List Item
  | [] => []
  | head :: tail => by
    classical
    exact if head ∈ uniqueItems tail then uniqueItems tail else head :: uniqueItems tail

theorem mem_uniqueItems {Item : Type u} (values : List Item) (item : Item) :
    item ∈ uniqueItems values ↔ item ∈ values := by
  classical
  induction values generalizing item with
  | nil => simp [uniqueItems]
  | cons head tail inductionHypothesis =>
    simp only [uniqueItems]
    split
    · rename_i repeated
      have headPresent := (inductionHypothesis head).mp repeated
      simp only [inductionHypothesis, List.mem_cons]
      constructor
      · exact Or.inr
      · intro present
        rcases present with same | present
        · exact same ▸ headPresent
        · exact present
    · simp [inductionHypothesis]

theorem uniqueItems_nodup {Item : Type u} (values : List Item) :
    (uniqueItems values).Nodup := by
  classical
  induction values with
  | nil => simp [uniqueItems]
  | cons head tail inductionHypothesis =>
    simp only [uniqueItems]
    split <;> simp_all [List.nodup_cons]

structure ListingFor {Item : Type u} (predicate : Item → Prop) where
  values : List Item
  distinct : values.Nodup
  membership : ∀ item, item ∈ values ↔ predicate item

def ListingFor.card {Item : Type u} {predicate : Item → Prop}
    (listing : ListingFor predicate) : Nat := listing.values.length

noncomputable def ListingFor.ofCover {Item : Type u} (candidates : List Item)
    (predicate : Item → Prop) (complete : ∀ item, predicate item → item ∈ candidates) :
    ListingFor predicate := by
  classical
  exact ⟨(uniqueItems candidates).filter (fun item => decide (predicate item)),
    (uniqueItems_nodup candidates).filter _, by
      intro item
      simp only [List.mem_filter, mem_uniqueItems, decide_eq_true_eq]
      exact ⟨fun present => present.2, fun supported => ⟨complete item supported, supported⟩⟩⟩

def ListingFor.attached {Item : Type u} {predicate : Item → Prop}
    (listing : ListingFor predicate) : List {item // predicate item} :=
  listing.values.attachWith predicate (fun item present => (listing.membership item).mp present)

theorem ListingFor.attached_complete {Item : Type u} {predicate : Item → Prop}
    (listing : ListingFor predicate) (item : {item // predicate item}) :
    item ∈ listing.attached := by
  simp only [ListingFor.attached, List.mem_attachWith, listing.membership]
  exact item.property

theorem ListingFor.attached_nodup {Item : Type u} {predicate : Item → Prop}
    (listing : ListingFor predicate) : listing.attached.Nodup := by
  apply List.Pairwise.of_map (S := fun first second => first ≠ second) Subtype.val
    (fun first second different same => different (congrArg Subtype.val same))
  simpa only [ListingFor.attached, List.attachWith_map_subtype_val] using
    (List.nodup_iff_pairwise_ne.mp listing.distinct)

theorem ListingFor.attached_length {Item : Type u} {predicate : Item → Prop}
    (listing : ListingFor predicate) : listing.attached.length = listing.card := by
  simp [ListingFor.attached, ListingFor.card]

theorem ListingFor.card_le_of_injection {Domain : Type u} {Codomain : Type v}
    {sourcePredicate : Domain → Prop} {targetPredicate : Codomain → Prop}
    (source : ListingFor sourcePredicate) (target : ListingFor targetPredicate)
    (mapping : {item // sourcePredicate item} → {item // targetPredicate item})
    (injective : ∀ first second, mapping first = mapping second → first = second) :
    source.card ≤ target.card := by
  have bound := nodup_length_le_of_subset (source.attached.map mapping) target.attached
    (nodup_map_injective mapping injective source.attached source.attached_nodup)
    (fun item _ => target.attached_complete item)
  simpa only [List.length_map, ListingFor.attached_length] using bound

theorem ListingFor.card_eq {Item : Type u} {predicate : Item → Prop}
    (first second : ListingFor predicate) : first.card = second.card :=
  Nat.le_antisymm (first.card_le_of_injection second id (fun _ _ same => same))
    (second.card_le_of_injection first id (fun _ _ same => same))

theorem ListingFor.card_eq_of_iff {Item : Type u} {firstPredicate secondPredicate : Item → Prop}
    (first : ListingFor firstPredicate) (second : ListingFor secondPredicate)
    (equivalent : ∀ item, firstPredicate item ↔ secondPredicate item) : first.card = second.card := by
  apply Nat.le_antisymm
  · exact first.card_le_of_injection second (fun item => ⟨item.val, (equivalent item.val).mp item.property⟩)
      (fun _ _ same => Subtype.ext (congrArg (fun item : {item // secondPredicate item} => item.val) same))
  · exact second.card_le_of_injection first (fun item => ⟨item.val, (equivalent item.val).mpr item.property⟩)
      (fun _ _ same => Subtype.ext (congrArg (fun item : {item // firstPredicate item} => item.val) same))

theorem ListingFor.card_eq_of_bijection {Domain : Type u} {Codomain : Type v}
    {sourcePredicate : Domain → Prop} {targetPredicate : Codomain → Prop}
    (source : ListingFor sourcePredicate) (target : ListingFor targetPredicate)
    (mapping : {item // sourcePredicate item} → {item // targetPredicate item})
    (injective : ∀ first second, mapping first = mapping second → first = second)
    (surjective : ∀ item, ∃ preimage, mapping preimage = item) :
    source.card = target.card := by
  classical
  apply Nat.le_antisymm (source.card_le_of_injection target mapping injective)
  let reverse := fun item => Classical.choose (surjective item)
  have reverseSpec : ∀ item, mapping (reverse item) = item :=
    fun item => Classical.choose_spec (surjective item)
  apply target.card_le_of_injection source reverse
  intro first second same
  have mapped := congrArg mapping same
  simpa only [reverseSpec] using mapped

noncomputable def ListingFor.restrict {Item : Type u} {base : Item → Prop}
    (listing : ListingFor base) (predicate : Item → Prop) :
    ListingFor (fun item => base item ∧ predicate item) := by
  classical
  exact ⟨listing.values.filter (fun item => decide (predicate item)),
    listing.distinct.filter _, by
      intro item
      simp only [List.mem_filter, listing.membership, decide_eq_true_eq]⟩

theorem filter_length_split {Item : Type u} (values : List Item)
    (first joint : Item → Prop) [DecidablePred first] [DecidablePred joint]
    (included : ∀ item ∈ values, joint item → first item) :
    (values.filter (fun item => decide (first item))).length =
      (values.filter (fun item => decide (first item ∧ ¬ joint item))).length +
      (values.filter (fun item => decide (joint item))).length := by
  induction values with
  | nil => simp
  | cons head tail inductionHypothesis =>
    have tailIncluded : ∀ item ∈ tail, joint item → first item :=
      fun item present => included item (by simp [present])
    have tailEquality := inductionHypothesis tailIncluded
    have headIncluded := included head (by simp)
    by_cases firstHead : first head <;> by_cases jointHead : joint head <;>
      simp_all [List.filter_cons, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem ListingFor.restrict_card_split {Item : Type u} {base : Item → Prop}
    (listing : ListingFor base) (first joint : Item → Prop)
    (included : ∀ item, base item → joint item → first item) :
    (listing.restrict first).card =
      (listing.restrict (fun item => first item ∧ ¬ joint item)).card +
      (listing.restrict joint).card := by
  classical
  simpa [ListingFor.restrict, ListingFor.card] using filter_length_split listing.values first joint
    (fun item present => included item ((listing.membership item).mp present))

theorem ListingFor.restrict_card_complement {Item : Type u} {base : Item → Prop}
    (listing : ListingFor base) (predicate : Item → Prop) :
    (listing.restrict (fun item => ¬ predicate item)).card +
      (listing.restrict predicate).card = listing.card := by
  classical
  have split := filter_length_split listing.values (fun _ => True) predicate (by simp)
  have allValues : listing.values.filter (fun _ => true) = listing.values :=
    List.filter_eq_self.mpr (by simp)
  simpa [ListingFor.restrict, ListingFor.card, allValues] using split.symm

theorem ListingFor.card_le_add_of_injection
    {Domain : Type u} {Left : Type v} {Right : Type w}
    {sourcePredicate : Domain → Prop} {leftPredicate : Left → Prop} {rightPredicate : Right → Prop}
    (source : ListingFor sourcePredicate) (left : ListingFor leftPredicate)
    (right : ListingFor rightPredicate)
    (mapping : {item // sourcePredicate item} →
      Sum {item // leftPredicate item} {item // rightPredicate item})
    (injective : ∀ first second, mapping first = mapping second → first = second) :
    source.card ≤ left.card + right.card := by
  let target := left.attached.map (Sum.inl : _ → Sum _ {item // rightPredicate item}) ++
    right.attached.map (Sum.inr : _ → Sum {item // leftPredicate item} _)
  have bound := nodup_length_le_of_subset (source.attached.map mapping) target
    (nodup_map_injective mapping injective source.attached source.attached_nodup) (by
      intro item _
      cases item with
      | inl item => exact List.mem_append.mpr (Or.inl
          (List.mem_map.mpr ⟨item, left.attached_complete item, rfl⟩))
      | inr item => exact List.mem_append.mpr (Or.inr
          (List.mem_map.mpr ⟨item, right.attached_complete item, rfl⟩)))
  simpa only [target, List.length_append, List.length_map, ListingFor.attached_length] using bound

def ListingFor.product {Left : Type u} {Right : Type v}
    {leftPredicate : Left → Prop} {rightPredicate : Right → Prop}
    (left : ListingFor leftPredicate) (right : ListingFor rightPredicate) :
    ListingFor (fun pair : Left × Right => leftPredicate pair.1 ∧ rightPredicate pair.2) where
  values := left.values.flatMap (fun first => right.values.map (fun second => (first, second)))
  distinct := by
    apply List.pairwise_flatMap.mpr
    constructor
    · intro first _
      exact nodup_map_injective (fun second => (first, second))
        (fun _ _ same => congrArg Prod.snd same) right.values right.distinct
    · apply left.distinct.imp
      intro first second different firstPair inFirst secondPair inSecond samePair
      obtain ⟨firstRight, _, rfl⟩ := List.mem_map.mp inFirst
      obtain ⟨secondRight, _, rfl⟩ := List.mem_map.mp inSecond
      exact different (congrArg Prod.fst samePair)
  membership := by
    intro pair
    simp only [List.mem_flatMap, List.mem_map, left.membership, right.membership]
    constructor
    · rintro ⟨first, inLeft, second, inRight, same⟩
      cases same
      exact ⟨inLeft, inRight⟩
    · intro present
      exact ⟨pair.1, present.1, pair.2, present.2, rfl⟩

theorem ListingFor.product_card {Left : Type u} {Right : Type v}
    {leftPredicate : Left → Prop} {rightPredicate : Right → Prop}
    (left : ListingFor leftPredicate) (right : ListingFor rightPredicate) :
    (left.product right).card = left.card * right.card := by
  change (left.values.flatMap (fun first => right.values.map (fun second => (first, second)))).length =
    left.values.length * right.values.length
  induction left.values with
  | nil => simp
  | cons head tail inductionHypothesis =>
    simp [List.flatMap_cons, inductionHypothesis, Nat.succ_mul, Nat.add_comm]

def rangeListing (bound : Nat) : ListingFor (fun index : Nat => index < bound) :=
  ⟨List.range bound, List.nodup_range, fun _ => List.mem_range⟩

theorem rangeListing_card (bound : Nat) : (rangeListing bound).card = bound :=
  List.length_range

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.PrefixRotation -/
section
namespace SumnerSSW
namespace Digraph

universe u

variable {Vertex : Type u}

structure Cut (Vertex : Type u) where
  «leftPart» : List Vertex
  suffix : List Vertex
  deriving DecidableEq, Repr

def Cut.word (state : Cut Vertex) : List Vertex :=
  state.leftPart ++ state.suffix

def Cut.ofWord (word : List Vertex) (divider : Nat) : Cut Vertex :=
  ⟨word.take divider, word.drop divider⟩

theorem Cut.word_ofWord (word : List Vertex) (divider : Nat) :
    (Cut.ofWord word divider).word = word := by
  simp [Cut.ofWord, Cut.word]

theorem Cut.ofWord_word (state : Cut Vertex) :
    Cut.ofWord state.word state.leftPart.length = state := by
  simp [Cut.ofWord, Cut.word]

theorem Cut.divider_ofWord (word : List Vertex) (divider : Nat)
    (validDivider : divider ≤ word.length) :
    (Cut.ofWord word divider).leftPart.length = divider := by
  simp [Cut.ofWord, Nat.min_eq_left validDivider]

theorem Cut.eq_of_word_and_divider (source target : Cut Vertex)
    (sameWord : source.word = target.word)
    (sameDivider : source.leftPart.length = target.leftPart.length) : source = target := by
  calc
    source = Cut.ofWord source.word source.leftPart.length := (Cut.ofWord_word source).symm
    _ = Cut.ofWord target.word target.leftPart.length := by rw [sameWord, sameDivider]
    _ = target := Cut.ofWord_word target

def FirstSupport (supports : List Vertex → Prop) (block : List Vertex) : Prop :=
  supports block ∧ ∀ index, index < block.length → ¬ supports (block.take index)

def HasSupportingPrefix (supports : List Vertex → Prop) (word : List Vertex) : Prop :=
  ∃ index, index ≤ word.length ∧ supports (word.take index)

private theorem exists_least_index (predicate : Nat → Prop) (bound : Nat)
    (witness : predicate bound) :
    ∃ index, index ≤ bound ∧ predicate index ∧
      ∀ earlier, earlier < index → ¬ predicate earlier := by
  classical
  induction bound using Nat.strongRecOn with
  | ind bound inductionHypothesis =>
    by_cases earlierExists : ∃ earlier, earlier < bound ∧ predicate earlier
    · obtain ⟨earlier, earlierBound, earlierWitness⟩ := earlierExists
      obtain ⟨index, indexBound, indexWitness, minimal⟩ :=
        inductionHypothesis earlier earlierBound earlierWitness
      exact ⟨index, by omega, indexWitness, minimal⟩
    · exact ⟨bound, Nat.le_refl bound, witness,
        fun earlier earlierBound earlierWitness =>
          earlierExists ⟨earlier, earlierBound, earlierWitness⟩⟩

theorem exists_least_supporting_prefix (supports : List Vertex → Prop)
    (word : List Vertex) (existsPrefix : HasSupportingPrefix supports word) :
    ∃ index, index ≤ word.length ∧ supports (word.take index) ∧
      ∀ earlier, earlier < index → ¬ supports (word.take earlier) := by
  obtain ⟨bound, boundLength, witness⟩ := existsPrefix
  obtain ⟨index, indexBound, indexWitness, minimal⟩ :=
    exists_least_index (fun index => supports (word.take index)) bound witness
  exact ⟨index, by omega, indexWitness, minimal⟩

noncomputable def firstIndex (supports : List Vertex → Prop) (word : List Vertex) : Nat := by
  classical
  exact if existsPrefix : HasSupportingPrefix supports word then
    Classical.choose (exists_least_supporting_prefix supports word existsPrefix)
  else
    0

theorem firstIndex_spec (supports : List Vertex → Prop) (word : List Vertex)
    (existsPrefix : HasSupportingPrefix supports word) :
    firstIndex supports word ≤ word.length ∧
      supports (word.take (firstIndex supports word)) ∧
      ∀ earlier, earlier < firstIndex supports word → ¬ supports (word.take earlier) := by
  classical
  simp only [firstIndex, dif_pos existsPrefix]
  exact Classical.choose_spec (exists_least_supporting_prefix supports word existsPrefix)

theorem firstIndex_eq_length (supports : List Vertex → Prop) (block tail : List Vertex)
    (minimal : FirstSupport supports block) :
    firstIndex supports (block ++ tail) = block.length := by
  have existsPrefix : HasSupportingPrefix supports (block ++ tail) := by
    refine ⟨block.length, ?_, ?_⟩
    · simp
    · simpa using minimal.1
  have specification := firstIndex_spec supports (block ++ tail) existsPrefix
  by_cases tooShort : firstIndex supports (block ++ tail) < block.length
  · have shorterSupport : supports (block.take (firstIndex supports (block ++ tail))) := by
      simpa only [List.take_append_of_le_length (Nat.le_of_lt tooShort)]
        using specification.2.1
    exact False.elim (minimal.2 _ tooShort shorterSupport)
  · by_cases tooLong : block.length < firstIndex supports (block ++ tail)
    · have notSupported := specification.2.2 block.length tooLong
      exact False.elim (notSupported (by simpa using minimal.1))
    · omega

theorem firstIndex_firstSupport (supports : List Vertex → Prop) (word : List Vertex)
    (supported : supports word) :
    FirstSupport supports (word.take (firstIndex supports word)) := by
  have existsPrefix : HasSupportingPrefix supports word :=
    ⟨word.length, Nat.le_refl _, by simpa using supported⟩
  have specification := firstIndex_spec supports word existsPrefix
  refine ⟨specification.2.1, ?_⟩
  intro earlier shorter
  have earlierBound : earlier < firstIndex supports word := by
    simpa only [List.length_take, Nat.min_eq_left specification.1] using shorter
  simpa only [List.take_take, Nat.min_eq_left (Nat.le_of_lt earlierBound)]
    using specification.2.2 earlier earlierBound

noncomputable def rotate (supports : List Vertex → Prop) (state : Cut Vertex) : Cut Vertex :=
  let index := firstIndex supports state.leftPart
  ⟨state.leftPart.drop index, state.leftPart.take index ++ state.suffix⟩

noncomputable def recover (supports : List Vertex → Prop) (state : Cut Vertex) : Cut Vertex :=
  let index := firstIndex supports state.suffix
  ⟨state.suffix.take index ++ state.leftPart, state.suffix.drop index⟩

theorem rotate_blocks (supports : List Vertex → Prop) (first second tail : List Vertex)
    (minimal : FirstSupport supports first) :
    rotate supports ⟨first ++ second, tail⟩ = ⟨second, first ++ tail⟩ := by
  simp [rotate, firstIndex_eq_length supports first second minimal]

theorem recover_blocks (supports : List Vertex → Prop) (first second tail : List Vertex)
    (minimal : FirstSupport supports first) :
    recover supports ⟨second, first ++ tail⟩ = ⟨first ++ second, tail⟩ := by
  simp [recover, firstIndex_eq_length supports first tail minimal]

theorem recover_rotate (supports : List Vertex → Prop) (state : Cut Vertex)
    (supported : supports state.leftPart) :
    recover supports (rotate supports state) = state := by
  have minimal := firstIndex_firstSupport supports state.leftPart supported
  change recover supports
    ⟨state.leftPart.drop (firstIndex supports state.leftPart),
      state.leftPart.take (firstIndex supports state.leftPart) ++ state.suffix⟩ = state
  rw [recover_blocks supports _ _ _ minimal]
  simp only [List.take_append_drop]

theorem rotate_injective_on_support (supports : List Vertex → Prop)
    (source target : Cut Vertex) (sourceSupported : supports source.leftPart)
    (targetSupported : supports target.leftPart)
    (sameImage : rotate supports source = rotate supports target) : source = target := by
  calc
    source = recover supports (rotate supports source) :=
      (recover_rotate supports source sourceSupported).symm
    _ = recover supports (rotate supports target) := congrArg (recover supports) sameImage
    _ = target := recover_rotate supports target targetSupported

theorem rotate_word_perm (supports : List Vertex → Prop) (state : Cut Vertex) :
    (rotate supports state).word.Perm state.word := by
  have exchange := (List.perm_append_comm
    (l₁ := state.leftPart.drop (firstIndex supports state.leftPart))
    (l₂ := state.leftPart.take (firstIndex supports state.leftPart))).append_right state.suffix
  simpa only [List.take_append_drop, List.append_assoc, Cut.word, rotate] using exchange

theorem rotate_anchored_word_perm (supports : List Vertex → Prop)
    (anchor : List Vertex) (state : Cut Vertex) :
    (anchor ++ (rotate supports state).word).Perm (anchor ++ state.word) :=
  (rotate_word_perm supports state).append_left anchor

theorem rotate_nodup_iff (supports : List Vertex → Prop) (state : Cut Vertex) :
    (rotate supports state).word.Nodup ↔ state.word.Nodup :=
  (rotate_word_perm supports state).nodup_iff

theorem rotate_mem_iff (supports : List Vertex → Prop) (state : Cut Vertex)
    (vertex : Vertex) : vertex ∈ (rotate supports state).word ↔ vertex ∈ state.word :=
  (rotate_word_perm supports state).mem_iff

def GluingCompatible (firstSupport secondSupport jointSupport : List Vertex → Prop) : Prop :=
  ∀ first second, (first ++ second).Nodup →
    firstSupport first → secondSupport second → jointSupport (first ++ second)

theorem rotate_avoids_second (firstSupport secondSupport jointSupport : List Vertex → Prop)
    (compatible : GluingCompatible firstSupport secondSupport jointSupport)
    (state : Cut Vertex) (noDuplicates : state.leftPart.Nodup)
    (supported : firstSupport state.leftPart) (notJoint : ¬ jointSupport state.leftPart) :
    ¬ secondSupport (rotate firstSupport state).leftPart := by
  intro secondSupported
  have minimal := firstIndex_firstSupport firstSupport state.leftPart supported
  have glued := compatible
    (state.leftPart.take (firstIndex firstSupport state.leftPart))
    (state.leftPart.drop (firstIndex firstSupport state.leftPart))
    (by simpa only [List.take_append_drop] using noDuplicates)
    minimal.1 secondSupported
  exact notJoint (by simpa only [List.take_append_drop] using glued)

def GluingSource (firstSupport jointSupport : List Vertex → Prop) :=
  {state : Cut Vertex // state.leftPart.Nodup ∧ firstSupport state.leftPart ∧ ¬ jointSupport state.leftPart}

noncomputable def gluingMap
    (firstSupport secondSupport jointSupport : List Vertex → Prop)
    (compatible : GluingCompatible firstSupport secondSupport jointSupport)
    (source : GluingSource firstSupport jointSupport) :
    {state : Cut Vertex // ¬ secondSupport state.leftPart} :=
  ⟨rotate firstSupport source.val,
    rotate_avoids_second firstSupport secondSupport jointSupport compatible source.val
      source.property.1 source.property.2.1 source.property.2.2⟩

theorem gluingMap_injective
    (firstSupport secondSupport jointSupport : List Vertex → Prop)
    (compatible : GluingCompatible firstSupport secondSupport jointSupport)
    (source target : GluingSource firstSupport jointSupport)
    (sameImage : gluingMap firstSupport secondSupport jointSupport compatible source =
      gluingMap firstSupport secondSupport jointSupport compatible target) : source = target := by
  apply Subtype.ext
  exact rotate_injective_on_support firstSupport source.val target.val
    source.property.2.1 target.property.2.1 (congrArg Subtype.val sameImage)

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.MarkedStates -/
section
namespace SumnerSSW
namespace Digraph

universe u v
variable {Host : Type v}

structure MarkedCut (Vertex : Type u) where
  before : List Vertex
  marker : Vertex
  after : List Vertex
  deriving DecidableEq, Repr

def MarkedCut.word (state : MarkedCut Host) : List Host :=
  state.before ++ state.marker :: state.after

def MarkedCut.prefixList (state : MarkedCut Host) : List Host :=
  state.before ++ [state.marker]

theorem MarkedCut.eq_of_word_index (source target : MarkedCut Host)
    (sameWord : source.word = target.word)
    (sameIndex : source.before.length = target.before.length) : source = target := by
  have sameBefore : source.before = target.before := by
    calc
      source.before = source.word.take source.before.length := by simp [MarkedCut.word]
      _ = target.word.take target.before.length := by rw [sameWord, sameIndex]
      _ = target.before := by simp [MarkedCut.word]
  have sameRest : source.marker :: source.after = target.marker :: target.after :=
    List.append_cancel_left (by simpa only [MarkedCut.word, sameBefore] using sameWord)
  have sameMarker := (List.cons.inj sameRest).1
  have sameAfter := (List.cons.inj sameRest).2
  cases source
  cases target
  simp_all

theorem MarkedCut.prefixList_eq_take (state : MarkedCut Host) :
    state.prefixList = state.word.take (state.before.length + 1) := by
  simp [MarkedCut.prefixList, MarkedCut.word, List.take_append]

theorem MarkedCut.earlier_prefix_subset (earlier later : MarkedCut Host)
    (sameWord : earlier.word = later.word)
    (earlierIndex : earlier.before.length < later.before.length) :
    ∀ vertex, vertex ∈ earlier.prefixList → vertex ∈ later.before := by
  intro vertex present
  have bound : earlier.before.length + 1 ≤ later.before.length := by omega
  rw [earlier.prefixList_eq_take, sameWord, MarkedCut.word,
    List.take_append_of_le_length bound] at present
  exact List.mem_of_mem_take present

theorem MarkedCut.marker_not_before (face : List Host) (state : MarkedCut Host)
    (noDuplicates : (face ++ state.word).Nodup) : state.marker ∉ face ++ state.before := by
  intro repeated
  have distinct : ((face ++ state.before) ++ state.marker :: state.after).Nodup := by
    simpa only [MarkedCut.word, List.append_assoc] using noDuplicates
  exact (List.pairwise_append.mp distinct).2.2 state.marker repeated state.marker (by simp) rfl

theorem MarkedCut.marker_not_earlier (face : List Host) (earlier later : MarkedCut Host)
    (sameWord : earlier.word = later.word)
    (earlierIndex : earlier.before.length < later.before.length)
    (noDuplicates : (face ++ later.word).Nodup) :
    later.marker ∉ face ++ earlier.prefixList := by
  intro repeated
  apply later.marker_not_before face noDuplicates
  rcases List.mem_append.mp repeated with inFace | inEarlier
  · exact List.mem_append.mpr (Or.inl inFace)
  · exact List.mem_append.mpr (Or.inr
      (MarkedCut.earlier_prefix_subset earlier later sameWord earlierIndex _ inEarlier))

def EarlierSupported (supports : MarkedCut Host → Prop) (state : MarkedCut Host) : Prop :=
  ∃ earlier, earlier.word = state.word ∧ earlier.before.length < state.before.length ∧ supports earlier

theorem first_exception_word_injective (supports : MarkedCut Host → Prop)
    (source target : MarkedCut Host) (sourceSupported : supports source)
    (targetSupported : supports target) (sourceFirst : ¬ EarlierSupported supports source)
    (targetFirst : ¬ EarlierSupported supports target) (sameWord : source.word = target.word) :
    source = target := by
  apply MarkedCut.eq_of_word_index source target sameWord
  by_cases before : source.before.length < target.before.length
  · exact False.elim (targetFirst ⟨source, sameWord, before, sourceSupported⟩)
  · by_cases after : target.before.length < source.before.length
    · exact False.elim (sourceFirst ⟨target, sameWord.symm, after, targetSupported⟩)
    · omega

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.StateEnumeration -/
section
namespace SumnerSSW
namespace Digraph

universe u

variable {Vertex : Type u}

def wordsOfLength (alphabet : List Vertex) : Nat → List (List Vertex)
  | 0 => [[]]
  | length + 1 => alphabet.flatMap (fun head =>
      (wordsOfLength alphabet length).map (fun tail => head :: tail))

theorem wordsOfLength_complete (alphabet word : List Vertex)
    (contained : ∀ vertex ∈ word, vertex ∈ alphabet) :
    word ∈ wordsOfLength alphabet word.length := by
  induction word with
  | nil => simp [wordsOfLength]
  | cons head tail inductionHypothesis =>
    apply List.mem_flatMap.mpr
    refine ⟨head, contained head (by simp), ?_⟩
    exact List.mem_map.mpr ⟨tail,
      inductionHypothesis (fun vertex present => contained vertex (by simp [present])), rfl⟩

theorem permutation_in_words (remaining word : List Vertex) (ordering : word.Perm remaining) :
    word ∈ wordsOfLength remaining remaining.length := by
  rw [← ordering.length_eq]
  exact wordsOfLength_complete remaining word (fun _ present => ordering.mem_iff.mp present)

def cutCandidates (remaining : List Vertex) : List (Cut Vertex) :=
  (wordsOfLength remaining remaining.length).flatMap (fun word =>
    (List.range (remaining.length + 1)).map (Cut.ofWord word))

theorem cutCandidates_complete (remaining : List Vertex) (state : Cut Vertex)
    (ordering : state.word.Perm remaining) : state ∈ cutCandidates remaining := by
  apply List.mem_flatMap.mpr
  refine ⟨state.word, permutation_in_words remaining state.word ordering, ?_⟩
  apply List.mem_map.mpr
  refine ⟨state.leftPart.length, ?_, Cut.ofWord_word state⟩
  apply List.mem_range.mpr
  have lengthEquality := ordering.length_eq
  simp only [Cut.word, List.length_append] at lengthEquality
  omega

def marksOfWord : List Vertex → List (MarkedCut Vertex)
  | [] => []
  | head :: tail => ⟨[], head, tail⟩ ::
      (marksOfWord tail).map (fun state => ⟨head :: state.before, state.marker, state.after⟩)

theorem marksOfWord_complete (state : MarkedCut Vertex) : state ∈ marksOfWord state.word := by
  rcases state with ⟨before, marker, after⟩
  induction before with
  | nil => simp [MarkedCut.word, marksOfWord]
  | cons head tail inductionHypothesis =>
    apply List.mem_cons_of_mem
    exact List.mem_map.mpr ⟨⟨tail, marker, after⟩, inductionHypothesis, rfl⟩

def markedCandidates (remaining : List Vertex) : List (MarkedCut Vertex) :=
  (wordsOfLength remaining remaining.length).flatMap marksOfWord

theorem markedCandidates_complete (remaining : List Vertex) (state : MarkedCut Vertex)
    (ordering : state.word.Perm remaining) : state ∈ markedCandidates remaining :=
  List.mem_flatMap.mpr ⟨state.word, permutation_in_words remaining state.word ordering,
    marksOfWord_complete state⟩

noncomputable def cutUniverse (remaining : List Vertex) :
    ListingFor (fun state : Cut Vertex => state.word.Perm remaining) :=
  ListingFor.ofCover (cutCandidates remaining) (fun state => state.word.Perm remaining)
    (cutCandidates_complete remaining)

noncomputable def markedUniverse (remaining : List Vertex) :
    ListingFor (fun state : MarkedCut Vertex => state.word.Perm remaining) :=
  ListingFor.ofCover (markedCandidates remaining) (fun state => state.word.Perm remaining)
    (markedCandidates_complete remaining)

noncomputable def orderingUniverse (remaining : List Vertex) :
    ListingFor (fun word : List Vertex => word.Perm remaining) :=
  ListingFor.ofCover (wordsOfLength remaining remaining.length)
    (fun word => word.Perm remaining) (permutation_in_words remaining)

noncomputable def cutListing (remaining : List Vertex) (support : List Vertex → Prop) :=
  (cutUniverse remaining).restrict (fun state => support state.leftPart)

noncomputable def markedListing (remaining : List Vertex) (support : MarkedCut Vertex → Prop) :=
  (markedUniverse remaining).restrict support

noncomputable def cutCount (remaining : List Vertex) (support : List Vertex → Prop) : Nat :=
  (cutListing remaining support).card

noncomputable def markedCount (remaining : List Vertex) (support : MarkedCut Vertex → Prop) : Nat :=
  (markedListing remaining support).card

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.Basic -/
section
namespace SumnerSSW
namespace Digraph

universe u v

structure FiniteDigraph (Vertex : Type u) where
  vertices : List Vertex
  arcs : List (Vertex × Vertex)
  vertices_nodup : vertices.Nodup
  arcs_nodup : arcs.Nodup
  endpoints : ∀ a b, (a, b) ∈ arcs → a ∈ vertices ∧ b ∈ vertices
  loopless : ∀ a, (a, a) ∉ arcs

def FiniteDigraph.Arc {V : Type u} (G : FiniteDigraph V) (a b : V) : Prop :=
  (a, b) ∈ G.arcs

inductive Sign where
  | plus | minus
  deriving DecidableEq, Repr

def Sign.flip : Sign → Sign
  | .plus => .minus
  | .minus => .plus

@[simp] theorem Sign.flip_flip (s : Sign) : s.flip.flip = s := by cases s <;> rfl

def FiniteDigraph.Adj {V : Type u} (G : FiniteDigraph V) (s : Sign) (a b : V) : Prop :=
  match s with
  | .plus => G.Arc a b
  | .minus => G.Arc b a

@[simp] theorem adj_flip {V : Type u} (G : FiniteDigraph V) (s : Sign) (a b : V) :
    G.Adj s.flip a b ↔ G.Adj s b a := by cases s <;> rfl

theorem adj_endpoints {V : Type u} (G : FiniteDigraph V) (s : Sign) {a b : V}
    (h : G.Adj s a b) : a ∈ G.vertices ∧ b ∈ G.vertices := by
  cases s with
  | plus => exact G.endpoints a b h
  | minus => exact (G.endpoints b a h).symm

def Antidirected {V : Type u} (T : FiniteDigraph V) : Prop :=
  ∃ color : V → Sign, ∀ a b, T.Arc a b → color a = .plus ∧ color b = .minus

structure Embedding {A : Type u} {B : Type v}
    (T : FiniteDigraph A) (D : FiniteDigraph B) where
  toFun : A → B
  maps_vertices : ∀ a, a ∈ T.vertices → toFun a ∈ D.vertices
  injective : ∀ a, a ∈ T.vertices → ∀ b, b ∈ T.vertices → toFun a = toFun b → a = b
  maps_arcs : ∀ a b, T.Arc a b → D.Arc (toFun a) (toFun b)

theorem Embedding.maps_adj {A : Type u} {B : Type v}
    {T : FiniteDigraph A} {D : FiniteDigraph B} (f : Embedding T D)
    (s : Sign) (a b : A) (h : T.Adj s a b) : D.Adj s (f.toFun a) (f.toFun b) := by
  cases s with
  | plus => exact f.maps_arcs a b h
  | minus => exact f.maps_arcs b a h

def Supports {A : Type u} {B : Type v} (T : FiniteDigraph A) (D : FiniteDigraph B)
    (r : A) (x : B) (block : List B) : Prop :=
  ∃ f : Embedding T D, f.toFun r = x ∧
    ∀ a, a ∈ T.vertices → f.toFun a ∈ x :: block

theorem supports_mono {A : Type u} {B : Type v} (T : FiniteDigraph A)
    (D : FiniteDigraph B) (r : A) (x : B) (a b : List B)
    (included : ∀ y, y ∈ a → y ∈ b) (h : Supports T D r x a) : Supports T D r x b := by
  obtain ⟨f, root, inside⟩ := h
  refine ⟨f, root, ?_⟩
  intro y hy
  rcases List.mem_cons.mp (inside y hy) with eq | mem
  · exact List.mem_cons.mpr (Or.inl eq)
  · exact List.mem_cons.mpr (Or.inr (included _ mem))

theorem nonroot_in_block {A : Type u} {B : Type v} {T : FiniteDigraph A}
    {D : FiniteDigraph B} (f : Embedding T D) (r : A) (hr : r ∈ T.vertices)
    (x : B) (block : List B) (root : f.toFun r = x)
    (inside : ∀ a, a ∈ T.vertices → f.toFun a ∈ x :: block)
    (a : A) (ha : a ∈ T.vertices) (ne : a ≠ r) : f.toFun a ∈ block := by
  rcases List.mem_cons.mp (inside a ha) with eq | mem
  · exact False.elim (ne (f.injective a ha r hr (eq.trans root.symm)))
  · exact mem

structure LeafExtension {A : Type u} (S T : FiniteDigraph A) (p l : A) (s : Sign) : Prop where
  old_root : p ∈ S.vertices
  fresh : l ∉ S.vertices
  vertices : ∀ a, a ∈ T.vertices ↔ a ∈ S.vertices ∨ a = l
  arcs : ∀ a b, T.Arc a b ↔ S.Arc a b ∨
    (s = .plus ∧ a = l ∧ b = p) ∨ (s = .minus ∧ a = p ∧ b = l)

theorem extend_leaf_embedding {A : Type u} {B : Type v}
    (S T : FiniteDigraph A) (D : FiniteDigraph B) (p l : A) (s : Sign)
    (ext : LeafExtension S T p l s) (f : Embedding S D) (z : B)
    (fresh : ∀ a, a ∈ S.vertices → f.toFun a ≠ z)
    (mark : D.Adj s z (f.toFun p)) :
    ∃ g : Embedding T D, g.toFun l = z ∧
      ∀ a, a ∈ S.vertices → g.toFun a = f.toFun a := by
  classical
  let combined := fun a => if a = l then z else f.toFun a
  have onNew : combined l = z := by simp [combined]
  have onOld : ∀ a, a ∈ S.vertices → combined a = f.toFun a := by
    intro a ha
    have ne : a ≠ l := fun eq => ext.fresh (eq ▸ ha)
    simp [combined, ne]
  refine ⟨{ toFun := combined, maps_vertices := ?_, injective := ?_, maps_arcs := ?_ },
    onNew, onOld⟩
  · intro a ha
    rcases (ext.vertices a).mp ha with old | new
    · rw [onOld a old]; exact f.maps_vertices a old
    · rw [new, onNew]; exact (adj_endpoints D s mark).1
  · intro a ha b hb eq
    rcases (ext.vertices a).mp ha with oldA | newA <;>
      rcases (ext.vertices b).mp hb with oldB | newB
    · exact f.injective a oldA b oldB ((onOld a oldA).symm.trans (eq.trans (onOld b oldB)))
    · exact False.elim (fresh a oldA (by simpa [onOld a oldA, newB, onNew] using eq))
    · exact False.elim (fresh b oldB (by simpa [onOld b oldB, newA, onNew] using eq.symm))
    · exact newA.trans newB.symm
  · intro a b hab
    rcases (ext.arcs a b).mp hab with old | ⟨sign, rfl, rfl⟩ | ⟨sign, rfl, rfl⟩
    · rw [onOld a (S.endpoints a b old).1, onOld b (S.endpoints a b old).2]
      exact f.maps_arcs a b old
    · rw [onNew, onOld _ ext.old_root]; simpa [sign, FiniteDigraph.Adj] using mark
    · rw [onOld _ ext.old_root, onNew]; simpa [sign, FiniteDigraph.Adj] using mark

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.SignedStates -/
section
namespace SumnerSSW
namespace Digraph

universe u v
variable {A : Type u} {B : Type v}

structure State (B : Type v) where
  root : B
  cut : MarkedCut B
  deriving DecidableEq, Repr

def State.word (q : State B) : List B := q.root :: q.cut.word

theorem State.ext (q t : State B) (root : q.root = t.root) (cut : q.cut = t.cut) : q = t := by
  cases q; cases t; simp_all

def State.swap (q : State B) : State B :=
  ⟨q.cut.marker, ⟨q.cut.before, q.root, q.cut.after⟩⟩

@[simp] theorem State.swap_swap (q : State B) : q.swap.swap = q := by cases q; rfl

theorem State.swap_injective (q t : State B) (h : q.swap = t.swap) : q = t := by
  have h' := congrArg State.swap h
  simpa using h'

theorem State.swap_word_perm (q : State B) : q.swap.word.Perm q.word := by
  exact List.cons_append_cons_perm

def Valid (D : FiniteDigraph B) (s : Sign) (q : State B) : Prop :=
  q.word.Perm D.vertices ∧ D.Adj s q.root q.cut.marker

theorem valid_swap (D : FiniteDigraph B) (s : Sign) (q : State B) (h : Valid D s q) :
    Valid D s.flip q.swap :=
  ⟨q.swap_word_perm.trans h.1, (adj_flip D s _ _).mpr h.2⟩

def Good (T : FiniteDigraph A) (D : FiniteDigraph B) (r : A) (s : Sign)
    (q : State B) : Prop := Valid D s q ∧ Supports T D r q.root q.cut.prefixList

def statesOfWord : List B → List (State B)
  | [] => []
  | x :: rest => (marksOfWord rest).map (fun cut => ⟨x, cut⟩)

def stateCandidates (vertices : List B) : List (State B) :=
  (wordsOfLength vertices vertices.length).flatMap statesOfWord

theorem stateCandidates_complete (vertices : List B) (q : State B)
    (h : q.word.Perm vertices) : q ∈ stateCandidates vertices := by
  apply List.mem_flatMap.mpr
  refine ⟨q.word, permutation_in_words vertices q.word h, ?_⟩
  exact List.mem_map.mpr ⟨q.cut, marksOfWord_complete q.cut, rfl⟩

noncomputable def validListing (D : FiniteDigraph B) (s : Sign) : ListingFor (Valid D s) :=
  ListingFor.ofCover (stateCandidates D.vertices) (Valid D s)
    (fun q h => stateCandidates_complete D.vertices q h.1)

noncomputable def goodListing (T : FiniteDigraph A) (D : FiniteDigraph B)
    (r : A) (s : Sign) : ListingFor (Good T D r s) :=
  (validListing D s).restrict (fun q => Supports T D r q.root q.cut.prefixList)

noncomputable def M (D : FiniteDigraph B) (s : Sign) : Nat := (validListing D s).card
noncomputable def R (T : FiniteDigraph A) (D : FiniteDigraph B) (r : A) (s : Sign) : Nat :=
  (goodListing T D r s).card
noncomputable def Q (D : FiniteDigraph B) : Nat := (orderingUniverse D.vertices).card

theorem signed_population_eq (D : FiniteDigraph B) (s : Sign) : M D s = M D s.flip := by
  apply ListingFor.card_eq_of_bijection (validListing D s) (validListing D s.flip)
    (fun q => ⟨q.val.swap, valid_swap D s q.val q.property⟩)
  · intro q t h
    exact Subtype.ext (State.swap_injective _ _ (congrArg Subtype.val h))
  · intro t
    refine ⟨⟨t.val.swap, ?_⟩, ?_⟩
    · simpa using valid_swap D s.flip t.val t.property
    · exact Subtype.ext t.val.swap_swap

theorem free_support_empty (T : FiniteDigraph A) (D : FiniteDigraph B)
    (r : A) (s : Sign) (free : ¬ Nonempty (Embedding T D)) : R T D r s = 0 := by
  have noGood : ∀ q, ¬ Good T D r s q := by
    intro q h
    obtain ⟨f, _, _⟩ := h.2
    exact free ⟨f⟩
  have empty : (goodListing T D r s).values = [] := by
    apply List.eq_nil_iff_forall_not_mem.mpr
    intro q h
    exact noGood q (((goodListing T D r s).membership q).mp h)
  unfold R ListingFor.card
  rw [empty]
  rfl

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.SignedLeaf -/
section
namespace SumnerSSW
namespace Digraph

universe u v
variable {A : Type u} {B : Type v}

def TailGood (S : FiniteDigraph A) (D : FiniteDigraph B) (p : A) (s : Sign)
    (x : B) (cut : MarkedCut B) : Prop :=
  D.Adj s x cut.marker ∧ Supports S D p x cut.prefixList

theorem leaf_swap_good (S T : FiniteDigraph A) (D : FiniteDigraph B)
    (p l : A) (s : Sign) (ext : LeafExtension S T p l s)
    (q : State B) (valid : Valid D s.flip q)
    (earlier : EarlierSupported (TailGood S D p s.flip q.root) q.cut) :
    Good T D l s q.swap := by
  obtain ⟨old, sameWord, earlierIndex, oldMark, f, root, inside⟩ := earlier
  have distinct : ([q.root] ++ q.cut.word).Nodup :=
    valid.1.nodup_iff.mpr D.vertices_nodup
  have avoided := MarkedCut.marker_not_earlier [q.root] old q.cut sameWord earlierIndex distinct
  have fresh : ∀ a, a ∈ S.vertices → f.toFun a ≠ q.cut.marker := by
    intro a ha eq
    apply avoided
    rw [← eq]
    exact inside a ha
  have marking : D.Adj s q.cut.marker (f.toFun p) := by
    rw [root]
    exact (adj_flip D s _ _).mp valid.2
  obtain ⟨g, atNew, onOld⟩ := extend_leaf_embedding S T D p l s ext f q.cut.marker fresh marking
  refine ⟨?_, g, atNew, ?_⟩
  · simpa using valid_swap D s.flip q valid
  · intro a ha
    rcases (ext.vertices a).mp ha with oldVertex | newVertex
    · rw [onOld a oldVertex]
      rcases List.mem_cons.mp (inside a oldVertex) with atRoot | inOld
      · simp [State.swap, MarkedCut.prefixList, atRoot]
      · have inBefore := MarkedCut.earlier_prefix_subset old q.cut sameWord earlierIndex _ inOld
        simp [State.swap, MarkedCut.prefixList, inBefore]
    · simp [newVertex, atNew, State.swap]

noncomputable def leafMap (S T : FiniteDigraph A) (D : FiniteDigraph B)
    (p l : A) (s : Sign) (ext : LeafExtension S T p l s)
    (q : {q // Good S D p s.flip q}) :
    Sum {q // Good T D l s q} {word : List B // word.Perm D.vertices} := by
  classical
  exact if earlier : EarlierSupported (TailGood S D p s.flip q.val.root) q.val.cut then
    Sum.inl ⟨q.val.swap, leaf_swap_good S T D p l s ext q.val q.property.1 earlier⟩
  else Sum.inr ⟨q.val.word, q.property.1.1⟩

theorem leafMap_injective (S T : FiniteDigraph A) (D : FiniteDigraph B)
    (p l : A) (s : Sign) (ext : LeafExtension S T p l s)
    (q t : {q // Good S D p s.flip q})
    (same : leafMap S T D p l s ext q = leafMap S T D p l s ext t) : q = t := by
  classical
  by_cases qe : EarlierSupported (TailGood S D p s.flip q.val.root) q.val.cut <;>
    by_cases te : EarlierSupported (TailGood S D p s.flip t.val.root) t.val.cut
  · simp only [leafMap, dif_pos qe, dif_pos te] at same
    exact Subtype.ext (State.swap_injective _ _ (congrArg Subtype.val (Sum.inl.inj same)))
  · simp [leafMap, qe, te] at same
  · simp [leafMap, qe, te] at same
  · simp only [leafMap, dif_neg qe, dif_neg te] at same
    have words := congrArg Subtype.val (Sum.inr.inj same)
    have roots := (List.cons.inj words).1
    have tails := (List.cons.inj words).2
    have cutEq := first_exception_word_injective
      (TailGood S D p s.flip q.val.root) q.val.cut t.val.cut
      ⟨q.property.1.2, q.property.2⟩
      (by simpa only [roots, TailGood] using And.intro t.property.1.2 t.property.2)
      qe (by simpa [roots] using te) tails
    exact Subtype.ext (State.ext _ _ roots cutEq)

theorem signed_leaf_count (S T : FiniteDigraph A) (D : FiniteDigraph B)
    (p l : A) (s : Sign) (ext : LeafExtension S T p l s) :
    R S D p s.flip ≤ R T D l s + Q D :=
  ListingFor.card_le_add_of_injection (goodListing S D p s.flip)
    (goodListing T D l s) (orderingUniverse D.vertices)
    (leafMap S T D p l s ext) (leafMap_injective S T D p l s ext)

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.BranchSupport -/
section
namespace SumnerSSW
namespace Digraph

universe u v
variable {A : Type u} {B : Type v}

structure RootAmalgam (S U T : FiniteDigraph A) (r : A) : Prop where
  first_root : r ∈ S.vertices
  second_root : r ∈ U.vertices
  vertices_union : ∀ a, a ∈ T.vertices ↔ a ∈ S.vertices ∨ a ∈ U.vertices
  vertices_intersection : ∀ a, (a ∈ S.vertices ∧ a ∈ U.vertices) ↔ a = r
  arcs_union : ∀ a b, T.Arc a b ↔ S.Arc a b ∨ U.Arc a b

theorem supports_restrict (S T : FiniteDigraph A) (D : FiniteDigraph B)
    (r : A) (x : B) (block : List B)
    (vertices : ∀ a, a ∈ S.vertices → a ∈ T.vertices)
    (arcs : ∀ a b, S.Arc a b → T.Arc a b)
    (h : Supports T D r x block) : Supports S D r x block := by
  obtain ⟨f, root, inside⟩ := h
  let g : Embedding S D := {
    toFun := f.toFun
    maps_vertices := fun a ha => f.maps_vertices a (vertices a ha)
    injective := fun a ha b hb eq => f.injective a (vertices a ha) b (vertices b hb) eq
    maps_arcs := fun a b h => f.maps_arcs a b (arcs a b h)
  }
  exact ⟨g, root, fun a ha => inside a (vertices a ha)⟩

theorem supports_glue (S U T : FiniteDigraph A) (D : FiniteDigraph B)
    (r : A) (am : RootAmalgam S U T r) (x : B) (a b : List B)
    (distinct : (a ++ b).Nodup) (hs : Supports S D r x a) (hu : Supports U D r x b) :
    Supports T D r x (a ++ b) := by
  classical
  obtain ⟨f, fr, fi⟩ := hs
  obtain ⟨g, gr, gi⟩ := hu
  let combined := fun y => if y ∈ S.vertices then f.toFun y else g.toFun y
  have onS : ∀ y, y ∈ S.vertices → combined y = f.toFun y := by
    intro y hy; simp [combined, hy]
  have onU : ∀ y, y ∈ U.vertices → combined y = g.toFun y := by
    intro y hy
    by_cases h : y ∈ S.vertices
    · have eq := (am.vertices_intersection y).mp ⟨h, hy⟩
      simp [combined, h, eq, fr, gr]
    · simp [combined, h]
  have cross : ∀ y, y ∈ S.vertices → ∀ z, z ∈ U.vertices →
      combined y = combined z → y = z := by
    intro y hy z hz eq
    by_cases yu : y ∈ U.vertices
    · apply g.injective y yu z hz
      simpa only [onU y yu, onU z hz] using eq
    · by_cases zs : z ∈ S.vertices
      · apply f.injective y hy z zs
        simpa only [onS y hy, onS z zs] using eq
      · have yr : y ≠ r := fun h => yu (h ▸ am.second_root)
        have zr : z ≠ r := fun h => zs (h ▸ am.first_root)
        have fy := nonroot_in_block f r am.first_root x a fr fi y hy yr
        have gz := nonroot_in_block g r am.second_root x b gr gi z hz zr
        have disj := (List.pairwise_append.mp distinct).2.2
        exact False.elim (disj _ fy _ gz (by simpa only [onS y hy, onU z hz] using eq))
  have inj : ∀ y, y ∈ T.vertices → ∀ z, z ∈ T.vertices →
      combined y = combined z → y = z := by
    intro y hy z hz eq
    rcases (am.vertices_union y).mp hy with sy | uy <;>
      rcases (am.vertices_union z).mp hz with sz | uz
    · apply f.injective y sy z sz
      simpa only [onS y sy, onS z sz] using eq
    · exact cross y sy z uz eq
    · exact (cross z sz y uy eq.symm).symm
    · apply g.injective y uy z uz
      simpa only [onU y uy, onU z uz] using eq
  refine ⟨{ toFun := combined, maps_vertices := ?_, injective := inj, maps_arcs := ?_ }, ?_, ?_⟩
  · intro y hy
    rcases (am.vertices_union y).mp hy with sy | uy
    · rw [onS y sy]; exact f.maps_vertices y sy
    · rw [onU y uy]; exact g.maps_vertices y uy
  · intro y z h
    rcases (am.arcs_union y z).mp h with sh | uh
    · rw [onS y (S.endpoints y z sh).1, onS z (S.endpoints y z sh).2]
      exact f.maps_arcs y z sh
    · rw [onU y (U.endpoints y z uh).1, onU z (U.endpoints y z uh).2]
      exact g.maps_arcs y z uh
  · exact (onS r am.first_root).trans fr
  · intro y hy
    change combined y ∈ x :: (a ++ b)
    rcases (am.vertices_union y).mp hy with sy | uy
    · rw [onS y sy]
      rcases List.mem_cons.mp (fi y sy) with eq | mem
      · simp [eq]
      · simp [mem]
    · rw [onU y uy]
      rcases List.mem_cons.mp (gi y uy) with eq | mem
      · simp [eq]
      · simp [mem]

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.SignedBranch -/
section
namespace SumnerSSW
namespace Digraph

universe u v
variable {A : Type u} {B : Type v}

def State.asCut (q : State B) : Cut B := ⟨q.cut.prefixList, q.cut.after⟩

@[simp] theorem State.asCut_word (q : State B) : q.asCut.word = q.cut.word := by
  simp [State.asCut, Cut.word, MarkedCut.prefixList, MarkedCut.word, List.append_assoc]

def EndMark (D : FiniteDigraph B) (s : Sign) (x : B) (block : List B) : Prop :=
  ∃ before z, block = before ++ [z] ∧ D.Adj s x z

def MarkedBlock (S : FiniteDigraph A) (D : FiniteDigraph B) (r : A) (s : Sign)
    (x : B) (block : List B) : Prop := EndMark D s x block ∧ Supports S D r x block

theorem endMark_suffix (D : FiniteDigraph B) (s : Sign) (x : B) (a b : List B)
    (mark : EndMark D s x (a ++ b)) (nonempty : b ≠ []) : EndMark D s x b := by
  obtain ⟨before, z, eq, adj⟩ := mark
  rcases List.eq_nil_or_concat b with empty | ⟨rest, last, hb⟩
  · exact False.elim (nonempty empty)
  · have lastEq : last = z := by
      apply List.last_eq_of_concat_eq (l₁ := a ++ rest) (l₂ := before)
      simpa [hb, List.concat_eq_append, List.append_assoc] using eq
    exact ⟨rest, last, by simpa only [List.concat_eq_append] using hb, lastEq ▸ adj⟩

def fromCut (x : B) (c : Cut B) (h : c.leftPart ≠ []) : State B :=
  ⟨x, ⟨c.leftPart.dropLast, c.leftPart.getLast h, c.suffix⟩⟩

@[simp] theorem fromCut_asCut (x : B) (c : Cut B) (h : c.leftPart ≠ []) :
    (fromCut x c h).asCut = c := by
  cases c
  simp [fromCut, State.asCut, MarkedCut.prefixList, List.dropLast_concat_getLast]

@[simp] theorem fromCut_prefix (x : B) (c : Cut B) (h : c.leftPart ≠ []) :
    (fromCut x c h).cut.prefixList = c.leftPart :=
  congrArg Cut.leftPart (fromCut_asCut x c h)

@[simp] theorem fromCut_word (x : B) (c : Cut B) (h : c.leftPart ≠ []) :
    (fromCut x c h).word = x :: c.word := by
  have eq := congrArg Cut.word (fromCut_asCut x c h)
  change x :: (fromCut x c h).cut.word = x :: c.word
  simpa only [State.asCut_word] using congrArg (List.cons x) eq

theorem State.asCut_injective (q t : State B) (root : q.root = t.root)
    (cut : q.asCut = t.asCut) : q = t := by
  apply State.ext q t root
  apply MarkedCut.eq_of_word_index
  · simpa using congrArg Cut.word cut
  · have h := congrArg (fun c : Cut B => c.leftPart.length) cut
    simp only [State.asCut, MarkedCut.prefixList, List.length_append, List.length_singleton] at h
    omega

def RootCut (B : Type v) := B × Cut B

noncomputable def encode (q : RootCut B) : Sum (State B) (List B) := by
  classical
  exact if empty : q.2.leftPart = [] then Sum.inr (q.1 :: q.2.word)
    else Sum.inl (fromCut q.1 q.2 empty)

def decode : Sum (State B) (List B) → Option (RootCut B)
  | .inl q => some (q.root, q.asCut)
  | .inr [] => none
  | .inr (x :: rest) => some (x, ⟨[], rest⟩)

theorem decode_encode (q : RootCut B) : decode (encode q) = some q := by
  classical
  rcases q with ⟨x, c⟩
  by_cases h : c.leftPart = []
  · simp only [encode, dif_pos h, decode, Cut.word, h, List.nil_append]
    cases c with
    | mk a b => change a = [] at h; subst a; rfl
  · simp only [encode, dif_neg h, decode]
    rw [fromCut_asCut]
    rfl

theorem encode_injective (q t : RootCut B) (h : encode q = encode t) : q = t := by
  have eq := congrArg decode h
  simpa only [decode_encode, Option.some.injEq] using eq

noncomputable def branchRotate (S : FiniteDigraph A) (D : FiniteDigraph B)
    (r : A) (s : Sign) (q : State B) : RootCut B :=
  (q.root, rotate (MarkedBlock S D r s q.root) q.asCut)

theorem branchRotate_spec (S U T : FiniteDigraph A) (D : FiniteDigraph B)
    (r : A) (s : Sign) (am : RootAmalgam S U T r) (q : State B)
    (good : Good S D r s q) (bad : ¬ Supports T D r q.root q.cut.prefixList) :
    let out := branchRotate S D r s q
    (out.1 :: out.2.word).Perm D.vertices ∧
    ¬ Supports U D r out.1 out.2.leftPart ∧
    (out.2.leftPart ≠ [] → EndMark D s out.1 out.2.leftPart) := by
  let P := MarkedBlock S D r s q.root
  have supported : P q.asCut.leftPart := ⟨⟨q.cut.before, q.cut.marker, rfl, good.1.2⟩, good.2⟩
  have tailDistinct : q.cut.word.Nodup :=
    (List.nodup_cons.mp (good.1.1.nodup_iff.mpr D.vertices_nodup)).2
  have preDistinct : q.asCut.leftPart.Nodup :=
    List.Sublist.nodup (List.sublist_append_left q.asCut.leftPart q.asCut.suffix)
      (by change q.asCut.word.Nodup; simpa using tailDistinct)
  have comp : GluingCompatible P (Supports U D r q.root) (Supports T D r q.root) := by
    intro a b distinct hs hu
    exact supports_glue S U T D r am q.root a b distinct hs.2 hu
  refine ⟨?_, rotate_avoids_second P _ _ comp q.asCut preDistinct supported bad, ?_⟩
  · exact ((rotate_word_perm P q.asCut).cons q.root).trans
      (by simpa only [State.asCut_word, State.word] using good.1.1)
  · intro nonempty
    have mark : EndMark D s q.root
        (q.asCut.leftPart.take (firstIndex P q.asCut.leftPart) ++
          q.asCut.leftPart.drop (firstIndex P q.asCut.leftPart)) := by
      simpa only [List.take_append_drop] using supported.1
    exact endMark_suffix D s q.root _ _ mark nonempty

def BranchSource (S T : FiniteDigraph A) (D : FiniteDigraph B) (r : A) (s : Sign) :=
  {q // Good S D r s q ∧ ¬ Supports T D r q.root q.cut.prefixList}

def BranchTarget (U : FiniteDigraph A) (D : FiniteDigraph B) (r : A) (s : Sign) :=
  Sum {q // Valid D s q ∧ ¬ Supports U D r q.root q.cut.prefixList}
    {word : List B // word.Perm D.vertices}

noncomputable def branchMap (S U T : FiniteDigraph A) (D : FiniteDigraph B)
    (r : A) (s : Sign) (am : RootAmalgam S U T r) (q : BranchSource S T D r s) :
    BranchTarget U D r s := by
  classical
  let out := branchRotate S D r s q.val
  have spec := branchRotate_spec S U T D r s am q.val q.property.1 q.property.2
  exact if empty : out.2.leftPart = [] then
    Sum.inr ⟨out.1 :: out.2.word, spec.1⟩
  else Sum.inl ⟨fromCut out.1 out.2 empty, by
    have mark := spec.2.2 empty
    obtain ⟨before, z, hz, adj⟩ := mark
    have last_aux : ∀ (block : List B) (hn : block ≠ []), block = before ++ [z] →
        block.getLast hn = z := by
      intro block hn h; subst block; exact List.getLast_concat
    have last : out.2.leftPart.getLast empty = z := last_aux _ empty hz
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · simpa only [fromCut_word] using spec.1
    · change D.Adj s out.1 (out.2.leftPart.getLast empty)
      rw [last]; exact adj
    · change ¬ Supports U D r out.1 (fromCut out.1 out.2 empty).cut.prefixList
      rw [fromCut_prefix]; exact spec.2.1⟩

theorem branchMap_encode (S U T : FiniteDigraph A) (D : FiniteDigraph B)
    (r : A) (s : Sign) (am : RootAmalgam S U T r) (q : BranchSource S T D r s) :
    Sum.map Subtype.val Subtype.val (branchMap S U T D r s am q) =
      encode (branchRotate S D r s q.val) := by
  classical
  unfold branchMap encode
  split <;> simp_all

theorem branchMap_injective (S U T : FiniteDigraph A) (D : FiniteDigraph B)
    (r : A) (s : Sign) (am : RootAmalgam S U T r) (q t : BranchSource S T D r s)
    (same : branchMap S U T D r s am q = branchMap S U T D r s am t) : q = t := by
  have enc := congrArg (Sum.map Subtype.val Subtype.val) same
  rw [branchMap_encode, branchMap_encode] at enc
  have eq := encode_injective _ _ enc
  have roots : q.val.root = t.val.root := congrArg Prod.fst eq
  have cuts := congrArg Prod.snd eq
  have qs : MarkedBlock S D r s q.val.root q.val.asCut.leftPart :=
    ⟨⟨q.val.cut.before, q.val.cut.marker, rfl, q.property.1.1.2⟩, q.property.1.2⟩
  have ts : MarkedBlock S D r s q.val.root t.val.asCut.leftPart := by
    rw [roots]
    exact ⟨⟨t.val.cut.before, t.val.cut.marker, rfl, t.property.1.1.2⟩, t.property.1.2⟩
  have sameCuts := rotate_injective_on_support (MarkedBlock S D r s q.val.root)
    q.val.asCut t.val.asCut qs ts (by simpa only [branchRotate, roots] using cuts)
  exact Subtype.ext (State.asCut_injective q.val t.val roots sameCuts)

theorem signed_branch_count (S U T : FiniteDigraph A) (D : FiniteDigraph B)
    (r : A) (s : Sign) (am : RootAmalgam S U T r) :
    R S D r s + R U D r s ≤ M D s + Q D + R T D r s := by
  let base := validListing D s
  let ps := fun q : State B => Supports S D r q.root q.cut.prefixList
  let pu := fun q : State B => Supports U D r q.root q.cut.prefixList
  let pt := fun q : State B => Supports T D r q.root q.cut.prefixList
  have incl : ∀ q, Valid D s q → pt q → ps q := by
    intro q _ h
    exact supports_restrict S T D r q.root q.cut.prefixList
      (fun a ha => (am.vertices_union a).mpr (Or.inl ha))
      (fun a b h => (am.arcs_union a b).mpr (Or.inl h)) h
  have split := base.restrict_card_split ps pt incl
  have complement := base.restrict_card_complement pu
  have bound := ListingFor.card_le_add_of_injection
    ((goodListing S D r s).restrict (fun q => ¬ pt q))
    (base.restrict (fun q => ¬ pu q)) (orderingUniverse D.vertices)
    (branchMap S U T D r s am) (branchMap_injective S U T D r s am)
  have sameCount : ((goodListing S D r s).restrict (fun q => ¬ pt q)).card =
      (base.restrict (fun q => ps q ∧ ¬ pt q)).card := by
    apply ListingFor.card_eq_of_iff
    intro q; change ((Valid D s q ∧ ps q) ∧ ¬ pt q) ↔ (Valid D s q ∧ ps q ∧ ¬ pt q)
    exact and_assoc
  rw [sameCount] at bound
  change (base.restrict ps).card + (base.restrict pu).card ≤
    base.card + (orderingUniverse D.vertices).card + (base.restrict pt).card
  omega

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.DividerCounts -/
section
namespace SumnerSSW
namespace Digraph

universe u

variable {Vertex : Type u}

def cutEncode (remaining : List Vertex)
    (state : {state : Cut Vertex // state.word.Perm remaining}) :
    {pair : List Vertex × Nat // pair.1.Perm remaining ∧ pair.2 < remaining.length + 1} := by
  refine ⟨(state.val.word, state.val.leftPart.length), state.property, ?_⟩
  have lengthEquality := state.property.length_eq
  simp only [Cut.word, List.length_append] at lengthEquality
  omega

theorem cutEncode_injective (remaining : List Vertex)
    (first second : {state : Cut Vertex // state.word.Perm remaining})
    (same : cutEncode remaining first = cutEncode remaining second) : first = second := by
  have pairEquality := congrArg Subtype.val same
  apply Subtype.ext
  exact Cut.eq_of_word_and_divider first.val second.val
    (congrArg Prod.fst pairEquality) (congrArg Prod.snd pairEquality)

def cutDecode (remaining : List Vertex)
    (pair : {pair : List Vertex × Nat // pair.1.Perm remaining ∧ pair.2 < remaining.length + 1}) :
    {state : Cut Vertex // state.word.Perm remaining} :=
  ⟨Cut.ofWord pair.val.1 pair.val.2, by rw [Cut.word_ofWord]; exact pair.property.1⟩

theorem cutEncode_decode (remaining : List Vertex)
    (pair : {pair : List Vertex × Nat // pair.1.Perm remaining ∧ pair.2 < remaining.length + 1}) :
    cutEncode remaining (cutDecode remaining pair) = pair := by
  have lengthEquality := pair.property.1.length_eq
  have indexBound := pair.property.2
  apply Subtype.ext
  apply Prod.ext
  · exact Cut.word_ofWord pair.val.1 pair.val.2
  · exact Cut.divider_ofWord pair.val.1 pair.val.2 (by omega)

theorem cutDecode_encode (remaining : List Vertex)
    (state : {state : Cut Vertex // state.word.Perm remaining}) :
    cutDecode remaining (cutEncode remaining state) = state :=
  Subtype.ext (Cut.ofWord_word state.val)

theorem cutUniverse_card (remaining : List Vertex) :
    (cutUniverse remaining).card = (orderingUniverse remaining).card * (remaining.length + 1) := by
  let pairs := (orderingUniverse remaining).product (rangeListing (remaining.length + 1))
  have forward := (cutUniverse remaining).card_le_of_injection pairs
    (cutEncode remaining) (cutEncode_injective remaining)
  have backward := pairs.card_le_of_injection (cutUniverse remaining) (cutDecode remaining) (by
    intro first second same
    have encoded := congrArg (cutEncode remaining) same
    simpa only [cutEncode_decode] using encoded)
  have countEquality := Nat.le_antisymm forward backward
  simpa only [pairs, ListingFor.product_card, rangeListing_card] using countEquality

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.FactorialCounts -/
section
namespace SumnerSSW
namespace Digraph

universe u v

variable {Vertex : Type u} {Target : Type u} {Host : Type v}

def factorial : Nat → Nat
  | 0 => 1
  | size + 1 => (size + 1) * factorial size

theorem factorial_positive (size : Nat) : 0 < factorial size := by
  induction size with
  | zero => decide
  | succ size inductionHypothesis =>
    exact Nat.mul_pos (by omega) inductionHypothesis

def insertAtCut (marker : Vertex) (remaining : List Vertex)
    (state : {state : Cut Vertex // state.word.Perm remaining}) :
    {word : List Vertex // word.Perm (marker :: remaining)} :=
  ⟨state.val.leftPart ++ marker :: state.val.suffix,
    List.perm_middle.trans (state.property.cons marker)⟩

theorem insertAtCut_injective (marker : Vertex) (remaining : List Vertex)
    (fresh : marker ∉ remaining)
    (first second : {state : Cut Vertex // state.word.Perm remaining})
    (same : insertAtCut marker remaining first = insertAtCut marker remaining second) :
    first = second := by
  classical
  have firstAbsent : marker ∉ first.val.leftPart := by
    intro present
    exact fresh (first.property.mem_iff.mp (List.mem_append_left first.val.suffix present))
  have secondAbsent : marker ∉ second.val.leftPart := by
    intro present
    exact fresh (second.property.mem_iff.mp (List.mem_append_left second.val.suffix present))
  have sameWords := congrArg Subtype.val same
  change first.val.leftPart ++ marker :: first.val.suffix =
    second.val.leftPart ++ marker :: second.val.suffix at sameWords
  have sameIndex := congrArg (fun word : List Vertex => word.idxOf marker) sameWords
  simp only [List.idxOf_append, if_neg firstAbsent, if_neg secondAbsent,
    List.idxOf_cons_self, Nat.add_zero, Nat.zero_add] at sameIndex
  have samePrefix := List.append_inj_left sameWords sameIndex
  have sameSuffix := (List.cons.inj (List.append_inj_right sameWords sameIndex)).2
  apply Subtype.ext
  exact Cut.eq_of_word_and_divider first.val second.val
    (by simp only [Cut.word, samePrefix, sameSuffix]) sameIndex

theorem insertAtCut_surjective (marker : Vertex) (remaining : List Vertex)
    (word : {word : List Vertex // word.Perm (marker :: remaining)}) :
    ∃ state, insertAtCut marker remaining state = word := by
  have markerPresent : marker ∈ word.val := word.property.mem_iff.mpr (by simp)
  obtain ⟨before, after, splitWord⟩ := List.mem_iff_append.mp markerPresent
  have ordering := word.property
  rw [splitWord] at ordering
  have removed : (before ++ after).Perm remaining :=
    (List.perm_middle.symm.trans ordering).cons_inv
  exact ⟨⟨⟨before, after⟩, removed⟩, Subtype.ext splitWord.symm⟩

theorem orderingUniverse_cons_card (marker : Vertex) (remaining : List Vertex)
    (fresh : marker ∉ remaining) :
    (orderingUniverse (marker :: remaining)).card = (cutUniverse remaining).card :=
  ((cutUniverse remaining).card_eq_of_bijection (orderingUniverse (marker :: remaining))
    (insertAtCut marker remaining) (insertAtCut_injective marker remaining fresh)
    (insertAtCut_surjective marker remaining)).symm

theorem orderingUniverse_nil_card : (orderingUniverse ([] : List Vertex)).card = 1 := by
  simp [orderingUniverse, wordsOfLength, ListingFor.ofCover, ListingFor.card, uniqueItems]

theorem orderingUniverse_card_factorial (remaining : List Vertex) (distinct : remaining.Nodup) :
    (orderingUniverse remaining).card = factorial remaining.length := by
  induction remaining with
  | nil => exact orderingUniverse_nil_card
  | cons marker remaining inductionHypothesis =>
    rw [orderingUniverse_cons_card marker remaining (List.nodup_cons.mp distinct).1,
      cutUniverse_card, inductionHypothesis (List.nodup_cons.mp distinct).2]
    simp only [List.length_cons, factorial, Nat.mul_comm]

theorem cutUniverse_card_factorial (remaining : List Vertex) (distinct : remaining.Nodup) :
    (cutUniverse remaining).card = factorial (remaining.length + 1) := by
  rw [cutUniverse_card, orderingUniverse_card_factorial remaining distinct]
  simp only [factorial, Nat.mul_comm]

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.FiberCounting -/
section
namespace SumnerSSW
namespace Digraph

universe u v

def sumOn {Item : Type u} (values : List Item) (weight : Item → Nat) : Nat :=
  (values.map weight).sum

theorem length_flatMap_constant {Base : Type u} {Value : Type v}
    (values : List Base) (fiber : Base → List Value) (size : Nat)
    (same : ∀ item ∈ values, (fiber item).length = size) :
    (values.flatMap fiber).length = values.length * size := by
  induction values with
  | nil => simp
  | cons head tail inductionHypothesis =>
    have headLength := same head (by simp)
    have tailLength := inductionHypothesis (fun item present => same item (by simp [present]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, headLength, tailLength,
      Nat.succ_mul, Nat.add_comm]

theorem sumOn_add {Item : Type u} (values : List Item) (first second : Item → Nat) :
    sumOn values (fun item => first item + second item) = sumOn values first + sumOn values second := by
  induction values with
  | nil => rfl
  | cons head tail inductionHypothesis =>
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    omega

theorem sumOn_mono {Item : Type u} (values : List Item) (first second : Item → Nat)
    (bound : ∀ item ∈ values, first item ≤ second item) : sumOn values first ≤ sumOn values second := by
  induction values with
  | nil => exact Nat.le_refl _
  | cons head tail inductionHypothesis =>
    have headBound := bound head (by simp)
    have tailBound := inductionHypothesis (fun item present => bound item (by simp [present]))
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    omega

theorem sumOn_constant {Item : Type u} (values : List Item) (weight : Item → Nat) (constant : Nat)
    (same : ∀ item ∈ values, weight item = constant) : sumOn values weight = values.length * constant := by
  induction values with
  | nil => simp [sumOn]
  | cons head tail inductionHypothesis =>
    have headSame := same head (by simp)
    have tailSame := inductionHypothesis (fun item present => same item (by simp [present]))
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    rw [headSame, tailSame, List.length_cons, Nat.succ_mul, Nat.add_comm]

def ListingFor.fiber {Base : Type u} {Value : Type v} {basePredicate : Base → Prop}
    {fiberPredicate : Base → Value → Prop} (base : ListingFor basePredicate)
    (fibers : ∀ item, ListingFor (fiberPredicate item)) :
    ListingFor (fun pair : Base × Value => basePredicate pair.1 ∧ fiberPredicate pair.1 pair.2) where
  values := base.values.flatMap (fun item => (fibers item).values.map (fun value => (item, value)))
  distinct := by
    apply List.pairwise_flatMap.mpr
    constructor
    · intro item _
      exact nodup_map_injective (fun value => (item, value))
        (fun _ _ same => congrArg Prod.snd same) (fibers item).values (fibers item).distinct
    · apply base.distinct.imp
      intro first second different firstPair inFirst secondPair inSecond same
      obtain ⟨firstValue, _, rfl⟩ := List.mem_map.mp inFirst
      obtain ⟨secondValue, _, rfl⟩ := List.mem_map.mp inSecond
      exact different (congrArg Prod.fst same)
  membership := by
    intro pair
    simp only [List.mem_flatMap, List.mem_map, base.membership]
    constructor
    · rintro ⟨item, present, value, inFiber, same⟩
      cases same
      exact ⟨present, ((fibers item).membership value).mp inFiber⟩
    · intro present
      exact ⟨pair.1, present.1, pair.2, ((fibers pair.1).membership pair.2).mpr present.2, rfl⟩

theorem ListingFor.fiber_card {Base : Type u} {Value : Type v} {basePredicate : Base → Prop}
    {fiberPredicate : Base → Value → Prop} (base : ListingFor basePredicate)
    (fibers : ∀ item, ListingFor (fiberPredicate item)) :
    (base.fiber fibers).card = sumOn base.values (fun item => (fibers item).card) := by
  change (base.values.flatMap (fun item => (fibers item).values.map (fun value => (item, value)))).length = _
  induction base.values with
  | nil => rfl
  | cons head tail inductionHypothesis =>
    simp [List.flatMap_cons, sumOn, ListingFor.card] at *

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.Normalization -/
section
namespace SumnerSSW
namespace Digraph

universe u
variable {B : Type u}

noncomputable def remaining (D : FiniteDigraph B) (e : B × B) : List B := by
  classical
  exact (D.vertices.erase e.1).erase e.2

theorem arc_frame (D : FiniteDigraph B) (e : B × B) (he : e ∈ D.arcs) :
    (e.1 :: e.2 :: remaining D e).Perm D.vertices := by
  classical
  have endpoints := D.endpoints e.1 e.2 he
  have different : e.2 ≠ e.1 := by
    intro eq
    exact D.loopless e.1 (by simpa only [eq] using (show (e.1, e.2) ∈ D.arcs from he))
  have second : e.2 ∈ D.vertices.erase e.1 :=
    (List.mem_erase_of_ne different).mpr endpoints.2
  exact ((List.perm_cons_erase second).symm.cons e.1).trans
    (List.perm_cons_erase endpoints.1).symm

theorem remaining_nodup (D : FiniteDigraph B) (e : B × B) : (remaining D e).Nodup := by
  classical
  exact (D.vertices_nodup.erase _).erase _

theorem remaining_length (D : FiniteDigraph B) (e : B × B) (he : e ∈ D.arcs) :
    (remaining D e).length + 2 = D.vertices.length := by
  have h := (arc_frame D e he).length_eq
  simp only [List.length_cons] at h
  omega

def arcListing (D : FiniteDigraph B) : ListingFor (fun e => e ∈ D.arcs) :=
  ⟨D.arcs, D.arcs_nodup, fun _ => Iff.rfl⟩

noncomputable def arcCuts (D : FiniteDigraph B) :=
  (arcListing D).fiber (fun e => cutUniverse (remaining D e))

noncomputable def populationEncode (D : FiniteDigraph B) (q : {q // Valid D .plus q}) :
    {p : (B × B) × Cut B // p.1 ∈ D.arcs ∧ p.2.word.Perm (remaining D p.1)} := by
  let e := (q.val.root, q.val.cut.marker)
  let cut : Cut B := ⟨q.val.cut.before, q.val.cut.after⟩
  have moved : (e.1 :: e.2 :: cut.word).Perm D.vertices :=
    (List.perm_middle.symm.cons q.val.root).trans q.property.1
  have compare := moved.trans (arc_frame D e q.property.2).symm
  exact ⟨(e, cut), q.property.2, compare.cons_inv.cons_inv⟩

def populationDecode (D : FiniteDigraph B)
    (p : {p : (B × B) × Cut B // p.1 ∈ D.arcs ∧ p.2.word.Perm (remaining D p.1)}) :
    {q // Valid D .plus q} := by
  let q : State B := ⟨p.val.1.1, ⟨p.val.2.leftPart, p.val.1.2, p.val.2.suffix⟩⟩
  refine ⟨q, ?_, p.property.1⟩
  exact (List.perm_middle.cons p.val.1.1).trans
    ((p.property.2.cons p.val.1.2).cons p.val.1.1 |>.trans (arc_frame D p.val.1 p.property.1))

theorem populationDecode_encode (D : FiniteDigraph B) (q : {q // Valid D .plus q}) :
    populationDecode D (populationEncode D q) = q := by
  apply Subtype.ext
  rfl

theorem populationEncode_decode (D : FiniteDigraph B)
    (p : {p : (B × B) × Cut B // p.1 ∈ D.arcs ∧ p.2.word.Perm (remaining D p.1)}) :
    populationEncode D (populationDecode D p) = p := by
  apply Subtype.ext
  rfl

theorem population_normalization (D : FiniteDigraph B) (s : Sign) :
    M D s = D.arcs.length * factorial (D.vertices.length - 1) := by
  have plus : M D .plus = D.arcs.length * factorial (D.vertices.length - 1) := by
    have eq := (validListing D .plus).card_eq_of_bijection (arcCuts D)
      (populationEncode D)
      (fun q t h => by
        have h' := congrArg (populationDecode D) h
        simpa only [populationDecode_encode] using h')
      (fun p => ⟨populationDecode D p, populationEncode_decode D p⟩)
    rw [arcCuts, ListingFor.fiber_card] at eq
    have count := sumOn_constant D.arcs
      (fun e => (cutUniverse (remaining D e)).card) (factorial (D.vertices.length - 1)) (by
        intro e he
        change (cutUniverse (remaining D e)).card = _
        rw [cutUniverse_card_factorial _ (remaining_nodup D e)]
        have h := remaining_length D e he
        congr 1
        omega)
    exact eq.trans count
  cases s with
  | plus => exact plus
  | minus => exact (signed_population_eq D .minus).trans plus

theorem order_normalization (D : FiniteDigraph B) : Q D = factorial D.vertices.length :=
  orderingUniverse_card_factorial D.vertices D.vertices_nodup

theorem population_density_cancel (D : FiniteDigraph B) (s : Sign) (k : Nat)
    (bound : M D s ≤ k * Q D) : D.arcs.length ≤ k * D.vertices.length := by
  by_cases empty : D.vertices.length = 0
  · have noArc : D.arcs = [] := by
      apply List.eq_nil_iff_forall_not_mem.mpr
      intro e he
      have present := (D.endpoints e.1 e.2 he).1
      have pos := List.length_pos_of_mem present
      omega
    simp [noArc]
  · have size : D.vertices.length = (D.vertices.length - 1) + 1 := by omega
    rw [population_normalization, order_normalization, size, factorial] at bound
    have bound' : D.arcs.length * factorial (D.vertices.length - 1) ≤
        (k * D.vertices.length) * factorial (D.vertices.length - 1) := by
      simpa only [Nat.add_sub_cancel, ← size, Nat.mul_assoc] using bound
    exact Nat.le_of_mul_le_mul_right bound' (factorial_positive (D.vertices.length - 1))

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.RootedTree -/
section
namespace SumnerSSW
namespace Digraph

universe u v
variable {A : Type u} {B : Type v}

structure SingleArc (T : FiniteDigraph A) (r p : A) (s : Sign) : Prop where
  different : r ≠ p
  vertices : ∀ a, a ∈ T.vertices ↔ a = r ∨ a = p
  arcs : ∀ a b, T.Arc a b ↔
    (s = .plus ∧ a = r ∧ b = p) ∨ (s = .minus ∧ a = p ∧ b = r)

theorem singleArc_good (T : FiniteDigraph A) (D : FiniteDigraph B)
    (r p : A) (s : Sign) (one : SingleArc T r p s)
    (q : State B) (valid : Valid D s q) : Good T D r s q := by
  classical
  let f := fun a => if a = r then q.root else q.cut.marker
  have atRoot : f r = q.root := by simp [f]
  have atOther : f p = q.cut.marker := by simp [f, Ne.symm one.different]
  have different : q.root ≠ q.cut.marker := by
    intro eq
    have h : D.Adj s q.root q.root := by simpa only [← eq] using valid.2
    cases s <;> exact D.loopless q.root h
  refine ⟨valid, { toFun := f, maps_vertices := ?_, injective := ?_, maps_arcs := ?_ }, atRoot, ?_⟩
  · intro a ha
    rcases (one.vertices a).mp ha with eq | eq
    · rw [eq, atRoot]; exact (adj_endpoints D s valid.2).1
    · rw [eq, atOther]; exact (adj_endpoints D s valid.2).2
  · intro a ha b hb eq
    rcases (one.vertices a).mp ha with ar | ap <;>
      rcases (one.vertices b).mp hb with br | bp
    · exact ar.trans br.symm
    · exact False.elim (different (by simpa only [ar, bp, atRoot, atOther] using eq))
    · exact False.elim (different (by simpa only [ap, br, atRoot, atOther] using eq.symm))
    · exact ap.trans bp.symm
  · intro a b hab
    rcases (one.arcs a b).mp hab with ⟨sign, ar, bp⟩ | ⟨sign, ap, br⟩
    · rw [ar, bp, atRoot, atOther]; simpa only [sign, FiniteDigraph.Adj] using valid.2
    · rw [ap, br, atOther, atRoot]; simpa only [sign, FiniteDigraph.Adj] using valid.2
  · intro a ha
    change f a ∈ q.root :: q.cut.prefixList
    rcases (one.vertices a).mp ha with eq | eq
    · simp [eq, atRoot]
    · simp [eq, atOther, MarkedCut.prefixList]

theorem singleArc_count (T : FiniteDigraph A) (D : FiniteDigraph B)
    (r p : A) (s : Sign) (one : SingleArc T r p s) : R T D r s = M D s :=
  ListingFor.card_eq_of_iff (goodListing T D r s) (validListing D s)
    (fun q => ⟨fun h => h.1, singleArc_good T D r p s one q⟩)

inductive RootedTree : FiniteDigraph A → A → Sign → Nat → Prop where
  | edge (T : FiniteDigraph A) (r p : A) (s : Sign) (one : SingleArc T r p s) :
      RootedTree T r s 0
  | leaf (S T : FiniteDigraph A) (p l : A) (s : Sign) (k : Nat)
      (built : RootedTree S p s.flip k) (ext : LeafExtension S T p l s) :
      RootedTree T l s (k + 1)
  | branch (S U T : FiniteDigraph A) (r : A) (s : Sign) (i j : Nat)
      (first : RootedTree S r s i) (second : RootedTree U r s j)
      (am : RootAmalgam S U T r) : RootedTree T r s (i + j + 1)

theorem length_eq_of_membership (a b : List A) (ha : a.Nodup) (hb : b.Nodup)
    (same : ∀ x, x ∈ a ↔ x ∈ b) : a.length = b.length :=
  Nat.le_antisymm (nodup_length_le_of_subset a b ha (fun x h => (same x).mp h))
    (nodup_length_le_of_subset b a hb (fun x h => (same x).mpr h))

theorem leaf_vertex_count (S T : FiniteDigraph A) (p l : A) (s : Sign)
    (ext : LeafExtension S T p l s) : T.vertices.length = S.vertices.length + 1 := by
  have h := length_eq_of_membership T.vertices (l :: S.vertices) T.vertices_nodup
    (List.nodup_cons.mpr ⟨ext.fresh, S.vertices_nodup⟩) (by
      intro a; simp only [ext.vertices a, List.mem_cons, or_comm])
  simpa using h

theorem branch_vertex_count (S U T : FiniteDigraph A) (r : A) (am : RootAmalgam S U T r) :
    T.vertices.length + 1 = S.vertices.length + U.vertices.length := by
  classical
  have nd : (S.vertices ++ U.vertices.erase r).Nodup := by
    apply List.pairwise_append.mpr
    refine ⟨S.vertices_nodup, U.vertices_nodup.erase r, ?_⟩
    intro a ha b hb eq
    have ub := U.vertices_nodup.mem_erase_iff.mp hb
    have root := (am.vertices_intersection b).mp ⟨eq ▸ ha, ub.2⟩
    exact ub.1 root
  have count := length_eq_of_membership T.vertices (S.vertices ++ U.vertices.erase r)
    T.vertices_nodup nd (by
      intro a
      rw [am.vertices_union, List.mem_append, U.vertices_nodup.mem_erase_iff]
      constructor
      · rintro (hs | hu)
        · exact Or.inl hs
        · by_cases h : a = r
          · exact Or.inl (h ▸ am.first_root)
          · exact Or.inr ⟨h, hu⟩
      · rintro (hs | ⟨_, hu⟩)
        · exact Or.inl hs
        · exact Or.inr hu)
  have erased := List.length_erase_of_mem am.second_root
  have positive := List.length_pos_of_mem am.second_root
  simp only [List.length_append] at count
  omega

theorem RootedTree.vertex_count {T : FiniteDigraph A} {r : A} {s : Sign} {k : Nat}
    (tree : RootedTree T r s k) : T.vertices.length = k + 2 := by
  induction tree with
  | edge T r p s one =>
    have h := length_eq_of_membership T.vertices [r, p] T.vertices_nodup
      (by simp [one.different]) (by intro a; simp [one.vertices])
    simpa using h
  | leaf S T p l s k built ext ih => rw [leaf_vertex_count S T p l s ext, ih]
  | branch S U T r s i j first second am ihs ihu =>
    have count := branch_vertex_count S U T r am
    omega

theorem rooted_master {T : FiniteDigraph A} {r : A} {s : Sign} {k : Nat}
    (tree : RootedTree T r s k) (D : FiniteDigraph B) : M D s ≤ R T D r s + k * Q D := by
  induction tree with
  | edge T r p s one => rw [singleArc_count T D r p s one]; simp
  | leaf S T p l s k built ext ih =>
    have transfer := signed_leaf_count S T D p l s ext
    have same := signed_population_eq D s
    rw [Nat.add_mul, Nat.one_mul]
    omega
  | branch S U T r s i j first second am ihs ihu =>
    have transfer := signed_branch_count S U T D r s am
    simp only [Nat.add_mul, Nat.one_mul]
    omega

theorem antidirected_density {T : FiniteDigraph A} {r : A} {s : Sign} {k : Nat}
    (tree : RootedTree T r s k) (D : FiniteDigraph B)
    (free : ¬ Nonempty (Embedding T D)) :
    D.arcs.length ≤ (T.vertices.length - 2) * D.vertices.length := by
  have bound := rooted_master tree D
  rw [free_support_empty T D r s free, Nat.zero_add] at bound
  have result := population_density_cancel D s k bound
  simpa only [tree.vertex_count, Nat.add_sub_cancel] using result

theorem antidirected_contains_tree {T : FiniteDigraph A} {r : A} {s : Sign} {k : Nat}
    (tree : RootedTree T r s k) (D : FiniteDigraph B)
    (dense : (T.vertices.length - 2) * D.vertices.length < D.arcs.length) :
    Nonempty (Embedding T D) := by
  classical
  by_cases existsCopy : Nonempty (Embedding T D)
  · exact existsCopy
  · have bound := antidirected_density tree D existsCopy
    omega

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.TreeSemantics -/
section
namespace SumnerSSW
namespace Digraph

universe u
variable {A : Type u}

theorem RootedTree.root_mem {T : FiniteDigraph A} {r : A} {s : Sign} {k : Nat}
    (tree : RootedTree T r s k) : r ∈ T.vertices := by
  cases tree with
  | edge T r p s one => exact (one.vertices r).mpr (Or.inl rfl)
  | leaf S T p l s k built ext => exact (ext.vertices _).mpr (Or.inr rfl)
  | branch S U T r s i j first second am =>
    exact (am.vertices_union r).mpr (Or.inl am.first_root)

theorem RootedTree.color {T : FiniteDigraph A} {r : A} {s : Sign} {k : Nat}
    (tree : RootedTree T r s k) :
    ∃ c : A → Sign, c r = s ∧ ∀ a b, T.Arc a b → c a = .plus ∧ c b = .minus := by
  classical
  induction tree with
  | edge T r p s one =>
    let c := fun a => if a = r then s else s.flip
    refine ⟨c, by simp [c], ?_⟩
    intro a b h
    rcases (one.arcs a b).mp h with ⟨sign, ar, bp⟩ | ⟨sign, ap, br⟩
    · simp [c, ar, bp, sign, Ne.symm one.different, Sign.flip]
    · simp [c, ap, br, sign, Ne.symm one.different, Sign.flip]
  | leaf S T p l s k built ext ih =>
    obtain ⟨old, atRoot, colored⟩ := ih
    let c := fun a => if a = l then s else old a
    have onOld : ∀ a, a ∈ S.vertices → c a = old a := by
      intro a ha
      have ne : a ≠ l := fun eq => ext.fresh (eq ▸ ha)
      simp [c, ne]
    have onNew : c l = s := by simp [c]
    refine ⟨c, onNew, ?_⟩
    intro a b h
    rcases (ext.arcs a b).mp h with oldArc | ⟨sign, al, bp⟩ | ⟨sign, ap, bl⟩
    · rw [onOld a (S.endpoints a b oldArc).1, onOld b (S.endpoints a b oldArc).2]
      exact colored a b oldArc
    · rw [al, bp, onNew, onOld p ext.old_root, atRoot, sign]
      decide
    · rw [ap, bl, onOld p ext.old_root, onNew, atRoot, sign]
      decide
  | branch S U T r s i j first second am ihs ihu =>
    obtain ⟨cs, sr, scolor⟩ := ihs
    obtain ⟨cu, ur, ucolor⟩ := ihu
    let c := fun a => if a ∈ S.vertices then cs a else cu a
    have onS : ∀ a, a ∈ S.vertices → c a = cs a := by
      intro a ha; simp [c, ha]
    have onU : ∀ a, a ∈ U.vertices → c a = cu a := by
      intro a ha
      by_cases hs : a ∈ S.vertices
      · have eq := (am.vertices_intersection a).mp ⟨hs, ha⟩
        simp [c, hs, eq, sr, ur]
      · simp [c, hs]
    refine ⟨c, (onS r am.first_root).trans sr, ?_⟩
    intro a b h
    rcases (am.arcs_union a b).mp h with sh | uh
    · rw [onS a (S.endpoints a b sh).1, onS b (S.endpoints a b sh).2]
      exact scolor a b sh
    · rw [onU a (U.endpoints a b uh).1, onU b (U.endpoints a b uh).2]
      exact ucolor a b uh

theorem RootedTree.antidirected {T : FiniteDigraph A} {r : A} {s : Sign} {k : Nat}
    (tree : RootedTree T r s k) : Antidirected T := by
  obtain ⟨c, _, colored⟩ := tree.color
  exact ⟨c, colored⟩

def IsAntidirectedTree (T : FiniteDigraph A) : Prop :=
  ∃ r s k, RootedTree T r s k

theorem isAntidirectedTree_antidirected (T : FiniteDigraph A) (h : IsAntidirectedTree T) :
    Antidirected T := by
  obtain ⟨r, s, k, tree⟩ := h
  exact tree.antidirected

theorem addarioBerry_bound {B : Type u} (T : FiniteDigraph A) (D : FiniteDigraph B)
    (tree : IsAntidirectedTree T) (free : ¬ Nonempty (Embedding T D)) :
    D.arcs.length ≤ (T.vertices.length - 2) * D.vertices.length := by
  obtain ⟨r, s, k, built⟩ := tree
  exact antidirected_density built D free

theorem addarioBerry_contains {B : Type u} (T : FiniteDigraph A) (D : FiniteDigraph B)
    (tree : IsAntidirectedTree T)
    (dense : (T.vertices.length - 2) * D.vertices.length < D.arcs.length) :
    Nonempty (Embedding T D) := by
  obtain ⟨r, s, k, built⟩ := tree
  exact antidirected_contains_tree built D dense

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.GraphStructure -/
section
namespace SumnerSSW
namespace Digraph
universe u
variable {A : Type u}

def FiniteDigraph.UAdj (G : FiniteDigraph A) (a b : A) : Prop :=
  G.Arc a b ∨ G.Arc b a
instance [DecidableEq A] (G : FiniteDigraph A) (a b : A) : Decidable (G.UAdj a b) :=
  inferInstanceAs (Decidable ((a,b) ∈ G.arcs ∨ (b,a) ∈ G.arcs))

theorem uadj_symm (G : FiniteDigraph A) {a b : A} (h : G.UAdj a b) : G.UAdj b a := h.elim Or.inr Or.inl

theorem uadj_mem (G : FiniteDigraph A) {a b : A} (h : G.UAdj a b) :
    a ∈ G.vertices ∧ b ∈ G.vertices := by
  rcases h with h | h
  · exact G.endpoints a b h
  · exact (G.endpoints b a h).symm

theorem uadj_ne (G : FiniteDigraph A) {a b : A} (h : G.UAdj a b) : a ≠ b := by
  intro eq; subst b; rcases h with h | h <;> exact G.loopless a h

inductive Reach (E : A → A → Prop) : A → A → Prop where
  | refl (a) : Reach E a a
  | tail {a b c} : Reach E a b → E b c → Reach E a c

theorem Reach.trans {E : A → A → Prop} {a b c : A}
    (h : Reach E a b) (g : Reach E b c) : Reach E a c := by
  induction g with
  | refl => exact h
  | tail _ edge ih => exact .tail ih edge

theorem Reach.mono {E F : A → A → Prop} {a b : A}
    (h : Reach E a b) (sub : ∀ x y, E x y → F x y) : Reach F a b := by
  induction h with
  | refl => exact .refl _
  | tail _ edge ih => exact .tail ih (sub _ _ edge)

theorem Reach.symm {E : A → A → Prop} (sym : ∀ x y, E x y → E y x)
    {a b : A} (h : Reach E a b) : Reach E b a := by
  induction h with
  | refl => exact .refl _
  | tail _ edge ih => exact (Reach.tail (.refl _) (sym _ _ edge)).trans ih

def WithoutEdge (G : FiniteDigraph A) (r p a b : A) : Prop :=
  G.UAdj a b ∧ ¬ ((a = r ∧ b = p) ∨ (a = p ∧ b = r))

theorem withoutEdge_symm (G : FiniteDigraph A) (r p a b : A)
    (h : WithoutEdge G r p a b) : WithoutEdge G r p b a := by
  refine ⟨uadj_symm G h.1, ?_⟩
  rintro (⟨h₁,h₂⟩ | ⟨h₁,h₂⟩)
  · exact h.2 (Or.inr ⟨h₂,h₁⟩)
  · exact h.2 (Or.inl ⟨h₂,h₁⟩)

def UnderlyingConnected (G : FiniteDigraph A) : Prop :=
  ∀ a, a ∈ G.vertices → ∀ b, b ∈ G.vertices → Reach G.UAdj a b

def UnderlyingAcyclic (G : FiniteDigraph A) : Prop :=
  ∀ a b, G.UAdj a b → ¬ Reach (WithoutEdge G a b) a b

structure ConventionalTree (G : FiniteDigraph A) : Prop where
  nontrivial : 2 ≤ G.vertices.length
  antidirected : Antidirected G
  connected : UnderlyingConnected G
  acyclic : UnderlyingAcyclic G

noncomputable def induced (G : FiniteDigraph A) (P : A → Prop) : FiniteDigraph A := by
  classical
  exact {
    vertices := G.vertices.filter (fun a => decide (P a))
    arcs := G.arcs.filter (fun ab => decide (P ab.1 ∧ P ab.2))
    vertices_nodup := G.vertices_nodup.filter _
    arcs_nodup := G.arcs_nodup.filter _
    endpoints := by
      intro a b h
      have z : (a,b) ∈ G.arcs ∧ P a ∧ P b := by simpa using h
      have m := G.endpoints a b z.1
      simpa using And.intro (And.intro m.1 z.2.1) (And.intro m.2 z.2.2)
    loopless := by intro a h; exact G.loopless a (List.mem_filter.mp h).1 }

@[simp] theorem induced_mem (G : FiniteDigraph A) (P : A → Prop) (a : A) :
    a ∈ (induced G P).vertices ↔ a ∈ G.vertices ∧ P a := by
  classical
  simp [induced]

@[simp] theorem induced_arc (G : FiniteDigraph A) (P : A → Prop) (a b : A) :
    (induced G P).Arc a b ↔ G.Arc a b ∧ P a ∧ P b := by
  classical
  simp [induced, FiniteDigraph.Arc]

@[simp] theorem induced_uadj (G : FiniteDigraph A) (P : A → Prop) (a b : A) :
    (induced G P).UAdj a b ↔ G.UAdj a b ∧ P a ∧ P b := by
  simp only [FiniteDigraph.UAdj, induced_arc]
  constructor
  · rintro (⟨h,ha,hb⟩ | ⟨h,hb,ha⟩)
    · exact ⟨Or.inl h,ha,hb⟩
    · exact ⟨Or.inr h,ha,hb⟩
  · rintro ⟨h,ha,hb⟩; exact h.elim (fun h => Or.inl ⟨h,ha,hb⟩) (fun h => Or.inr ⟨h,hb,ha⟩)

theorem induced_acyclic (G : FiniteDigraph A) (P : A → Prop)
    (acyclic : UnderlyingAcyclic G) : UnderlyingAcyclic (induced G P) := by
  intro a b hab path
  apply acyclic a b ((induced_uadj G P a b).mp hab).1
  exact path.mono (fun x y h => ⟨((induced_uadj G P x y).mp h.1).1, h.2⟩)

theorem induced_shorter (G : FiniteDigraph A) (P : A → Prop) (v : A)
    (mem : v ∈ G.vertices) (excluded : ¬ P v) : (induced G P).vertices.length < G.vertices.length := by
  classical
  have sub : List.Sublist (induced G P).vertices G.vertices := List.filter_sublist
  have le := sub.length_le
  by_cases lt : (induced G P).vertices.length < G.vertices.length
  · exact lt
  · have eq := sub.eq_of_length (by omega)
    have m : v ∈ (induced G P).vertices := eq.symm ▸ mem
    exact False.elim (excluded ((induced_mem G P v).mp m).2)

theorem cut_disjoint (G : FiniteDigraph A) (r p : A) (edge : G.UAdj r p)
    (acyclic : UnderlyingAcyclic G) (x : A)
    (left : Reach (WithoutEdge G r p) r x) (right : Reach (WithoutEdge G r p) p x) : False :=
  acyclic r p edge (left.trans (right.symm (withoutEdge_symm G r p)))

theorem cut_cover (G : FiniteDigraph A) (r p : A) {x : A}
    (path : Reach G.UAdj r x) :
    Reach (WithoutEdge G r p) r x ∨ Reach (WithoutEdge G r p) p x := by
  classical
  induction path with
  | refl => exact Or.inl (.refl _)
  | @tail b c h adj ih =>
    by_cases removed : (b = r ∧ c = p) ∨ (b = p ∧ c = r)
    · rcases removed with ⟨_,eq⟩ | ⟨_,eq⟩
      · subst c; exact Or.inr (.refl _)
      · subst c; exact Or.inl (.refl _)
    · exact ih.elim (fun z => Or.inl (.tail z ⟨adj,removed⟩)) (fun z => Or.inr (.tail z ⟨adj,removed⟩))

theorem component_path (G : FiniteDigraph A) (r p v : A) {x : A}
    (path : Reach (WithoutEdge G r p) v x) :
    Reach (induced G (Reach (WithoutEdge G r p) v)).UAdj v x := by
  induction path with
  | refl => exact .refl _
  | @tail b c h adj ih =>
    exact .tail ih ((induced_uadj _ _ _ _).mpr ⟨adj.1,h,.tail h adj⟩)

theorem component_connected (G : FiniteDigraph A) (r p v : A) :
    UnderlyingConnected (induced G (Reach (WithoutEdge G r p) v)) := by
  intro a ha b hb
  have pa := component_path G r p v ((induced_mem _ _ _).mp ha).2
  have pb := component_path G r p v ((induced_mem _ _ _).mp hb).2
  exact (pa.symm (fun _ _ h => uadj_symm _ h)).trans pb

theorem connected_neighbor (G : FiniteDigraph A) (conn : UnderlyingConnected G)
    (size : 2 ≤ G.vertices.length) (r : A) (hr : r ∈ G.vertices) : ∃ p, G.UAdj r p := by
  classical
  by_cases existsEdge : ∃ p, G.UAdj r p
  · exact existsEdge
  · have all : ∀ x, x ∈ G.vertices → x = r := by
      intro x hx
      have path := conn r hr x hx
      induction path with
      | refl => rfl
      | @tail b c h edge ih =>
        exact False.elim (existsEdge ⟨c, (ih (uadj_mem G edge).1) ▸ edge⟩)
    have bound := nodup_length_le_of_subset G.vertices [r] G.vertices_nodup
      (fun x hx => by simp [all x hx])
    simp only [List.length_singleton] at bound
    omega

theorem colored_edge (G : FiniteDigraph A) (c : A → Sign)
    (color : ∀ a b, G.Arc a b → c a = .plus ∧ c b = .minus)
    {a b : A} (h : G.UAdj a b) : G.Adj (c a) a b ∧ c b = (c a).flip := by
  rcases h with h | h
  · obtain ⟨ha,hb⟩ := color a b h
    simp only [ha, hb, FiniteDigraph.Adj, Sign.flip]
    exact ⟨h,True.intro⟩
  · obtain ⟨hb,ha⟩ := color b a h
    simp only [ha, hb, FiniteDigraph.Adj, Sign.flip]
    exact ⟨h,True.intro⟩

theorem single_of_two (G : FiniteDigraph A) (r p : A) (c : A → Sign)
    (color : ∀ a b, G.Arc a b → c a = .plus ∧ c b = .minus)
    (edge : G.UAdj r p) (vertices : ∀ a, a ∈ G.vertices ↔ a = r ∨ a = p) :
    SingleArc G r p (c r) := by
  have directed := (colored_edge G c color edge).1
  refine ⟨uadj_ne G edge, vertices, ?_⟩
  intro a b
  constructor
  · intro h
    rcases (vertices a).mp (G.endpoints a b h).1 with ar | ap <;>
      rcases (vertices b).mp (G.endpoints a b h).2 with br | bp
    · exact False.elim (G.loopless r (by simpa [FiniteDigraph.Arc, ar, br] using h))
    · exact Or.inl ⟨by simpa [ar] using (color a b h).1,ar,bp⟩
    · exact Or.inr ⟨by simpa [br] using (color a b h).2,ap,br⟩
    · exact False.elim (G.loopless p (by simpa [FiniteDigraph.Arc, ap, bp] using h))
  · rintro (⟨sign,rfl,rfl⟩ | ⟨sign,rfl,rfl⟩)
    · simpa [sign, FiniteDigraph.Adj] using directed
    · simpa [sign, FiniteDigraph.Adj] using directed

theorem RootedTree.transport {G : FiniteDigraph A} {r : A} {s : Sign} {k : Nat}
    (built : RootedTree G r s k) (H : FiniteDigraph A)
    (vertices : ∀ a, a ∈ H.vertices ↔ a ∈ G.vertices)
    (arcs : ∀ a b, H.Arc a b ↔ G.Arc a b) : RootedTree H r s k := by
  cases built with
  | edge G r p s one =>
    exact .edge H r p s ⟨one.different, fun a => (vertices a).trans (one.vertices a),
      fun a b => (arcs a b).trans (one.arcs a b)⟩
  | leaf S G p l s k old ext =>
    exact .leaf S H p _ s k old ⟨ext.old_root, ext.fresh,
      fun a => (vertices a).trans (ext.vertices a), fun a b => (arcs a b).trans (ext.arcs a b)⟩
  | branch S U G r s i j first second am =>
    exact .branch S U H r s i j first second ⟨am.first_root, am.second_root,
      fun a => (vertices a).trans (am.vertices_union a), am.vertices_intersection,
      fun a b => (arcs a b).trans (am.arcs_union a b)⟩

theorem cut_cross (G : FiniteDigraph A) (r p : A) (edge : G.UAdj r p)
    (acyclic : UnderlyingAcyclic G) {a b : A}
    (left : Reach (WithoutEdge G r p) r a) (right : Reach (WithoutEdge G r p) p b)
    (adj : G.UAdj a b) : a = r ∧ b = p := by
  classical
  by_cases removed : (a = r ∧ b = p) ∨ (a = p ∧ b = r)
  · rcases removed with h | ⟨eq,_⟩
    · exact h
    · exact False.elim (cut_disjoint G r p edge acyclic p (eq ▸ left) (.refl _))
  · exact False.elim (cut_disjoint G r p edge acyclic b (.tail left ⟨adj,removed⟩) right)

theorem cut_leaf_extension (G : FiniteDigraph A) (r p : A) (c : A → Sign)
    (color : ∀ a b, G.Arc a b → c a = .plus ∧ c b = .minus)
    (edge : G.UAdj r p) (acyclic : UnderlyingAcyclic G) :
    LeafExtension (induced G (Reach (WithoutEdge G r p) p))
      (induced G (fun x => x = r ∨ Reach (WithoutEdge G r p) p x)) p r (c r) := by
  have hr := (uadj_mem G edge).1
  have hp := (uadj_mem G edge).2
  have directed := (colored_edge G c color edge).1
  have notRight : ¬ Reach (WithoutEdge G r p) p r :=
    fun h => cut_disjoint G r p edge acyclic r (.refl _) h
  constructor
  · exact (induced_mem _ _ _).mpr ⟨hp,.refl _⟩
  · intro h; exact notRight ((induced_mem _ _ _).mp h).2
  · intro a
    simp only [induced_mem]
    constructor
    · rintro ⟨h,eq | right⟩
      · exact Or.inr eq
      · exact Or.inl ⟨h,right⟩
    · rintro (⟨h,right⟩ | rfl)
      · exact ⟨h,Or.inr right⟩
      · exact ⟨hr,Or.inl rfl⟩
  · intro a b
    simp only [induced_arc]
    constructor
    · rintro ⟨hab,(ar | ha),(br | hb)⟩
      · exact False.elim (G.loopless r (by simpa [FiniteDigraph.Arc, ar, br] using hab))
      · have eq := (cut_cross G r p edge acyclic (ar.symm ▸ Reach.refl r) hb (Or.inl hab)).2
        exact Or.inr (Or.inl ⟨by simpa [ar] using (color a b hab).1,ar,eq⟩)
      · have eq := (cut_cross G r p edge acyclic (br.symm ▸ Reach.refl r) ha (Or.inr hab)).2
        exact Or.inr (Or.inr ⟨by simpa [br] using (color a b hab).2,eq,br⟩)
      · exact Or.inl ⟨hab,ha,hb⟩
    · rintro (⟨hab,ha,hb⟩ | ⟨sign,rfl,rfl⟩ | ⟨sign,rfl,rfl⟩)
      · exact ⟨hab,Or.inr ha,Or.inr hb⟩
      · exact ⟨by simpa [sign, FiniteDigraph.Adj] using directed, Or.inl rfl, Or.inr (.refl _)⟩
      · exact ⟨by simpa [sign, FiniteDigraph.Adj] using directed, Or.inr (.refl _), Or.inl rfl⟩

theorem cut_amalgam (G : FiniteDigraph A) (r p : A) (edge : G.UAdj r p)
    (conn : UnderlyingConnected G) (acyclic : UnderlyingAcyclic G) :
    RootAmalgam (induced G (Reach (WithoutEdge G r p) r))
      (induced G (fun x => x = r ∨ Reach (WithoutEdge G r p) p x)) G r := by
  classical
  have hr := (uadj_mem G edge).1
  have cover : ∀ x, x ∈ G.vertices →
      Reach (WithoutEdge G r p) r x ∨ Reach (WithoutEdge G r p) p x :=
    fun x hx => cut_cover G r p (conn r hr x hx)
  constructor
  · exact (induced_mem _ _ _).mpr ⟨hr,.refl _⟩
  · exact (induced_mem _ _ _).mpr ⟨hr,Or.inl rfl⟩
  · intro a
    simp only [induced_mem]
    constructor
    · intro ha
      exact (cover a ha).elim (fun h => Or.inl ⟨ha,h⟩) (fun h => Or.inr ⟨ha,Or.inr h⟩)
    · rintro (h | h) <;> exact h.1
  · intro a
    simp only [induced_mem]
    constructor
    · rintro ⟨⟨_,left⟩,⟨_,eq | right⟩⟩
      · exact eq
      · exact False.elim (cut_disjoint G r p edge acyclic a left right)
    · rintro rfl; exact ⟨⟨hr,.refl _⟩,⟨hr,Or.inl rfl⟩⟩
  · intro a b
    simp only [induced_arc]
    constructor
    · intro hab
      rcases cover a (G.endpoints a b hab).1 with la | ra <;>
        rcases cover b (G.endpoints a b hab).2 with lb | rb
      · exact Or.inl ⟨hab,la,lb⟩
      · have eq := (cut_cross G r p edge acyclic la rb (Or.inl hab)).1
        exact Or.inr ⟨hab,Or.inl eq,Or.inr rb⟩
      · have eq := (cut_cross G r p edge acyclic lb ra (Or.inr hab)).1
        exact Or.inr ⟨hab,Or.inr ra,Or.inl eq⟩
      · exact Or.inr ⟨hab,Or.inr ra,Or.inr rb⟩
    · rintro (h | h) <;> exact h.1

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.SimpleCycles -/
section
namespace SumnerSSW
namespace Digraph
universe u
variable {A : Type u}

inductive SimplePath (E : A → A → Prop) : A → A → List A → Prop where
  | refl (a) : SimplePath E a a [a]
  | tail {a b c xs} : SimplePath E a b xs → E b c → c ∉ xs →
      SimplePath E a c (xs ++ [c])

theorem SimplePath.start_mem {E : A → A → Prop} {a b : A} {xs : List A}
    (h : SimplePath E a b xs) : a ∈ xs := by
  induction h with
  | refl => simp
  | tail _ _ _ ih => exact List.mem_append.mpr (Or.inl ih)

theorem SimplePath.end_mem {E : A → A → Prop} {a b : A} {xs : List A}
    (h : SimplePath E a b xs) : b ∈ xs := by
  cases h with
  | refl => simp
  | tail => simp

theorem SimplePath.nodup {E : A → A → Prop} {a b : A} {xs : List A}
    (h : SimplePath E a b xs) : xs.Nodup := by
  induction h with
  | refl => simp
  | @tail b c xs path edge fresh ih =>
    apply List.pairwise_append.mpr
    refine ⟨ih,by simp,?_⟩
    intro x hx y hy eq
    have yc : y = c := by simpa using hy
    exact fresh ((eq.trans yc) ▸ hx)

theorem SimplePath.mono {E F : A → A → Prop} {a b : A} {xs : List A}
    (h : SimplePath E a b xs) (sub : ∀ x y, E x y → F x y) : SimplePath F a b xs := by
  induction h with
  | refl => exact .refl _
  | tail _ edge fresh ih => exact .tail ih (sub _ _ edge) fresh

theorem SimplePath.pathPrefix {E : A → A → Prop} {a b : A} {xs : List A}
    (h : SimplePath E a b xs) {c : A} (hc : c ∈ xs) :
    ∃ ys, SimplePath E a c ys := by
  induction h with
  | refl =>
    have eq : c = a := by simpa using hc
    subst c
    exact ⟨[a],.refl _⟩
  | @tail b d xs path edge fresh ih =>
    rcases List.mem_append.mp hc with old | last
    · exact ih old
    · have eq : c = d := by simpa using last
      subst c
      exact ⟨xs ++ [d],.tail path edge fresh⟩

theorem Reach.simple {E : A → A → Prop} {a b : A} (h : Reach E a b) :
    ∃ xs, SimplePath E a b xs := by
  classical
  induction h with
  | refl => exact ⟨[_],.refl _⟩
  | @tail b c path edge ih =>
    obtain ⟨xs,p⟩ := ih
    by_cases hc : c ∈ xs
    · exact p.pathPrefix hc
    · exact ⟨xs ++ [c],.tail p edge hc⟩

theorem SimplePath.same_ends {E : A → A → Prop} {a : A} {xs : List A}
    (h : SimplePath E a a xs) : xs = [a] := by
  cases h with
  | refl => rfl
  | tail path _ fresh => exact False.elim (fresh path.start_mem)

theorem SimplePath.reach_inside {E : A → A → Prop} {a b : A} {xs : List A}
    (h : SimplePath E a b xs) : Reach (fun x y => E x y ∧ x ∈ xs ∧ y ∈ xs) a b := by
  induction h with
  | refl => exact .refl _
  | @tail b c xs path edge fresh ih =>
    have old : Reach (fun x y => E x y ∧ x ∈ xs ++ [c] ∧ y ∈ xs ++ [c]) a b :=
      ih.mono (fun x y h => ⟨h.1,List.mem_append.mpr (Or.inl h.2.1),
      List.mem_append.mpr (Or.inl h.2.2)⟩)
    exact .tail old ⟨edge,List.mem_append.mpr (Or.inl path.end_mem),by simp⟩

def HasSimpleCycle (G : FiniteDigraph A) : Prop :=
  ∃ a b xs, SimplePath G.UAdj a b xs ∧ 3 ≤ xs.length ∧ G.UAdj b a

def NoSimpleCycle (G : FiniteDigraph A) : Prop := ¬ HasSimpleCycle G

theorem acyclic_iff_no_simple_cycle (G : FiniteDigraph A) :
    UnderlyingAcyclic G ↔ NoSimpleCycle G := by
  constructor
  · intro acyclic
    rintro ⟨a,b,xs,path,size,closing⟩
    cases path with
    | refl => simp at size
    | @tail z b ys pathPrefix edge fresh =>
      have za : z ≠ a := by
        intro eq
        have same := (eq ▸ pathPrefix).same_ends
        simp [same] at size
      have walk : Reach (WithoutEdge G a b) a z := pathPrefix.reach_inside.mono (by
        intro x y h
        refine ⟨h.1,?_⟩
        rintro (⟨_,yb⟩ | ⟨xb,_⟩)
        · exact fresh (yb ▸ h.2.2)
        · exact fresh (xb ▸ h.2.1))
      have last : WithoutEdge G a b z b := by
        refine ⟨edge,?_⟩
        rintro (⟨eq,_⟩ | ⟨eq,_⟩)
        · exact za eq
        · exact fresh (eq ▸ pathPrefix.end_mem)
      exact acyclic a b (uadj_symm G closing) (.tail walk last)
  · intro no a b edge walk
    obtain ⟨xs,path⟩ := walk.simple
    have size : 3 ≤ xs.length := by
      cases path with
      | refl => exact False.elim (uadj_ne G edge rfl)
      | @tail z b ys pathPrefix last fresh =>
        cases pathPrefix with
        | refl => exact False.elim (last.2 (Or.inl ⟨rfl,rfl⟩))
        | @tail w z zs earlier step new =>
          have pos := List.length_pos_iff_exists_mem.mpr ⟨a,earlier.start_mem⟩
          simp only [List.length_append,List.length_singleton] at *
          omega
    exact no ⟨a,b,xs,path.mono (fun _ _ h => h.1),size,uadj_symm G edge⟩

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph.TreeBridge -/
section
namespace SumnerSSW
namespace Digraph
universe u v
variable {A : Type u} {B : Type v}

theorem unique_mem_of_short (xs : List A) (size : xs.length ≤ 1) (p : A) (hp : p ∈ xs)
    (a : A) (ha : a ∈ xs) : a = p := by
  cases xs with
  | nil => simp at hp
  | cons x rest =>
    cases rest with
    | nil => simp only [List.mem_singleton] at hp ha; exact ha.trans hp.symm
    | cons y rest => simp only [List.length_cons] at size; omega

theorem conventional_rooted (G : FiniteDigraph A) (c : A → Sign)
    (color : ∀ a b, G.Arc a b → c a = .plus ∧ c b = .minus)
    (conn : UnderlyingConnected G) (acyclic : UnderlyingAcyclic G)
    (size : 2 ≤ G.vertices.length) (r : A) (hr : r ∈ G.vertices) :
    ∃ k, RootedTree G r (c r) k := by
  have build : ∀ n, ∀ H : FiniteDigraph A, H.vertices.length = n →
      (∀ a b, H.Arc a b → c a = .plus ∧ c b = .minus) →
      UnderlyingConnected H → UnderlyingAcyclic H → 2 ≤ n →
      ∀ r, r ∈ H.vertices → ∃ k, RootedTree H r (c r) k := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro H hn colored connected acyc large r root
      obtain ⟨p,edge⟩ := connected_neighbor H connected (hn ▸ large) r root
      let L := induced H (Reach (WithoutEdge H r p) r)
      let R := induced H (Reach (WithoutEdge H r p) p)
      let U := induced H (fun x => x = r ∨ Reach (WithoutEdge H r p) p x)
      have am : RootAmalgam L U H r := cut_amalgam H r p edge connected acyc
      have ext : LeafExtension R U p r (c r) := cut_leaf_extension H r p c colored edge acyc
      have colorL : ∀ a b, L.Arc a b → c a = .plus ∧ c b = .minus :=
        fun a b h => colored a b ((induced_arc _ _ _ _).mp h).1
      have colorR : ∀ a b, R.Arc a b → c a = .plus ∧ c b = .minus :=
        fun a b h => colored a b ((induced_arc _ _ _ _).mp h).1
      have colorU : ∀ a b, U.Arc a b → c a = .plus ∧ c b = .minus :=
        fun a b h => colored a b ((induced_arc _ _ _ _).mp h).1
      have shorterL : L.vertices.length < n := by
        rw [← hn]
        exact induced_shorter H _ p (uadj_mem H edge).2 (acyc r p edge)
      have shorterR : R.vertices.length < n := by
        rw [← hn]
        exact induced_shorter H _ r root
          (fun h => cut_disjoint H r p edge acyc r (.refl _) h)
      have rootedU : ∃ k, RootedTree U r (c r) k := by
        by_cases bigR : 2 ≤ R.vertices.length
        · obtain ⟨j,old⟩ := ih R.vertices.length shorterR R rfl colorR
            (component_connected H r p p) (induced_acyclic H _ acyc) bigR p ext.old_root
          have flip := (colored_edge H c colored edge).2
          rw [flip] at old
          exact ⟨j+1, .leaf R U p r (c r) j old ext⟩
        · have singleton : ∀ a, a ∈ R.vertices → a = p :=
            unique_mem_of_short R.vertices (by omega) p ext.old_root
          have vertices : ∀ a, a ∈ U.vertices ↔ a = r ∨ a = p := by
            intro a; rw [ext.vertices]
            constructor
            · rintro (h | eq)
              · exact Or.inr (singleton a h)
              · exact Or.inl eq
            · rintro (rfl | rfl)
              · exact Or.inr rfl
              · exact Or.inl ext.old_root
          have edgeU : U.UAdj r p := (induced_uadj _ _ _ _).mpr
            ⟨edge,Or.inl rfl,Or.inr (.refl _)⟩
          exact ⟨0,.edge U r p (c r) (single_of_two U r p c colorU edgeU vertices)⟩
      obtain ⟨j,other⟩ := rootedU
      by_cases bigL : 2 ≤ L.vertices.length
      · obtain ⟨i,first⟩ := ih L.vertices.length shorterL L rfl colorL
          (component_connected H r p r) (induced_acyclic H _ acyc) bigL r am.first_root
        exact ⟨i+j+1,.branch L U H r (c r) i j first other am⟩
      · have singleton : ∀ a, a ∈ L.vertices → a = r :=
          unique_mem_of_short L.vertices (by omega) r am.first_root
        have vertices : ∀ a, a ∈ H.vertices ↔ a ∈ U.vertices := by
          intro a; rw [am.vertices_union]
          constructor
          · rintro (h | h)
            · exact (singleton a h).symm ▸ am.second_root
            · exact h
          · exact Or.inr
        have arcs : ∀ a b, H.Arc a b ↔ U.Arc a b := by
          intro a b; rw [am.arcs_union]
          constructor
          · rintro (h | h)
            · have ar := singleton a (L.endpoints a b h).1
              have br := singleton b (L.endpoints a b h).2
              exact False.elim (L.loopless r (by simpa [FiniteDigraph.Arc, ar, br] using h))
            · exact h
          · exact Or.inr
        exact ⟨j,other.transport H vertices arcs⟩
  exact build G.vertices.length G rfl color conn acyclic size r hr

theorem ConventionalTree.to_recursive {G : FiniteDigraph A} (tree : ConventionalTree G) :
    IsAntidirectedTree G := by
  obtain ⟨c,color⟩ := tree.antidirected
  obtain ⟨r,hr⟩ := List.exists_mem_of_length_pos (l := G.vertices) (by have h := tree.nontrivial; omega)
  obtain ⟨k,built⟩ := conventional_rooted G c color tree.connected tree.acyclic tree.nontrivial r hr
  exact ⟨r,c r,k,built⟩

theorem addarioBerry_bound_of_connected_acyclic (T : FiniteDigraph A) (D : FiniteDigraph B)
    (tree : ConventionalTree T) (free : ¬ Nonempty (Embedding T D)) :
    D.arcs.length ≤ (T.vertices.length - 2) * D.vertices.length := by
  obtain ⟨r,s,k,built⟩ := tree.to_recursive
  exact antidirected_density built D free

theorem addarioBerry_contains_of_connected_acyclic (T : FiniteDigraph A) (D : FiniteDigraph B)
    (tree : ConventionalTree T)
    (dense : (T.vertices.length - 2) * D.vertices.length < D.arcs.length) :
    Nonempty (Embedding T D) := by
  obtain ⟨r,s,k,built⟩ := tree.to_recursive
  exact antidirected_contains_tree built D dense

theorem conventionalTree_iff (T : FiniteDigraph A) :
    ConventionalTree T ↔ 2 ≤ T.vertices.length ∧ Antidirected T ∧
      UnderlyingConnected T ∧ NoSimpleCycle T := by
  constructor
  · intro h
    exact ⟨h.nontrivial,h.antidirected,h.connected,(acyclic_iff_no_simple_cycle T).mp h.acyclic⟩
  · rintro ⟨size,anti,conn,no⟩
    exact ⟨size,anti,conn,(acyclic_iff_no_simple_cycle T).mpr no⟩

theorem addarioBerry_bound_of_no_simple_cycle (T : FiniteDigraph A) (D : FiniteDigraph B)
    (size : 2 ≤ T.vertices.length) (anti : Antidirected T)
    (connected : UnderlyingConnected T) (acyclic : NoSimpleCycle T)
    (free : ¬ Nonempty (Embedding T D)) :
    D.arcs.length ≤ (T.vertices.length - 2) * D.vertices.length :=
  addarioBerry_bound_of_connected_acyclic T D
    ((conventionalTree_iff T).mpr ⟨size,anti,connected,acyclic⟩) free

theorem addarioBerry_contains_of_no_simple_cycle (T : FiniteDigraph A) (D : FiniteDigraph B)
    (size : 2 ≤ T.vertices.length) (anti : Antidirected T)
    (connected : UnderlyingConnected T) (acyclic : NoSimpleCycle T)
    (dense : (T.vertices.length - 2) * D.vertices.length < D.arcs.length) :
    Nonempty (Embedding T D) :=
  addarioBerry_contains_of_connected_acyclic T D
    ((conventionalTree_iff T).mpr ⟨size,anti,connected,acyclic⟩) dense

end Digraph
end SumnerSSW
end

/- Source component SumnerSSW.Digraph -/
section

end

/- Source component SumnerSSW.Statements -/
section
namespace SumnerSSW

namespace AntidirectedResults

open Digraph

universe u v

theorem density_bound {A : Type u} {B : Type v}
    (T : FiniteDigraph A) (D : FiniteDigraph B)
    (size : 2 ≤ T.vertices.length) (anti : Antidirected T)
    (connected : UnderlyingConnected T) (acyclic : NoSimpleCycle T)
    (free : ¬ Nonempty (Embedding T D)) :
    D.arcs.length ≤ (T.vertices.length - 2) * D.vertices.length :=
  addarioBerry_bound_of_no_simple_cycle T D size anti connected acyclic free

theorem contains_tree {A : Type u} {B : Type v}
    (T : FiniteDigraph A) (D : FiniteDigraph B)
    (size : 2 ≤ T.vertices.length) (anti : Antidirected T)
    (connected : UnderlyingConnected T) (acyclic : NoSimpleCycle T)
    (dense : (T.vertices.length - 2) * D.vertices.length < D.arcs.length) :
    Nonempty (Embedding T D) :=
  addarioBerry_contains_of_no_simple_cycle T D size anti connected acyclic dense

end AntidirectedResults
end SumnerSSW
end

/- Source component Scores -/
section
namespace SumnerFiniteScores
open Finset
variable {V : Type*} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj]

abbrev score (x : V) := (univ.filter (G.Adj x)).card

theorem twice_score_sum (hG : G.IsTournament) (S : Finset V) :
    2 * (∑ x ∈ S, (S.filter (G.Adj x)).card) + S.card = S.card*S.card := by
  classical
  have eqsum : (∑ y ∈ S, (S.filter (G.Adj y)).card) =
      ∑ y ∈ S, (S.filter (G.Adj · y)).card := by
    simp only [card_eq_sum_ones, sum_filter]
    exact sum_comm
  have point (y : V) (hy : y ∈ S) :
      (S.filter (G.Adj y)).card + (S.filter (G.Adj · y)).card + 1 = S.card := by
    have disj : Disjoint (S.filter (G.Adj y)) (S.filter (G.Adj · y)) := by
      apply disjoint_left.mpr
      intro z h₁ h₂
      have e := (mem_filter.mp h₁).2
      have hne : y ≠ z := fun h => hG.1 z (h ▸ e)
      exact (hG.2 _ _ hne).mp e (mem_filter.mp h₂).2
    have cover : S.filter (G.Adj y) ∪ S.filter (G.Adj · y) = S.erase y := by
      ext z
      simp only [mem_union,mem_filter,mem_erase]
      by_cases h : z = y
      · simp [h,hG.1]
      · have he : G.Adj y z ∨ G.Adj z y :=
          or_iff_not_imp_left.mpr (fun hn => (hG.2 z y h).mpr hn)
        grind
    rw [← card_union_of_disjoint disj, cover, card_erase_add_one hy]
  have agg := sum_congr rfl point
  simp only [sum_add_distrib, sum_const, smul_eq_mul, mul_one, ← eqsum] at agg
  omega

theorem no_four_fifteen (hG : G.IsTournament) (hN : Fintype.card V = 20)
    (h : ∀ v, score G v = 4 ∨ score G v = 15) : False := by
  classical
  let S : Finset V := univ.filter (score G · = 4)
  have a (v : V) (hv : v ∈ S) : score G v = 4 := (mem_filter.mp hv).2
  have b (v : V) (hv : v ∈ Sᶜ) : score G v = 15 :=
    (h v).resolve_left fun e => (mem_compl.mp hv) (mem_filter.mpr ⟨mem_univ _,e⟩)
  have e1 := sum_congr rfl a
  have e2 := sum_congr rfl b
  have e3 := S.sum_add_sum_compl (score G)
  have e4 := twice_score_sum G hG univ
  change 2*(∑ x, score G x) + univ.card = univ.card*univ.card at e4
  simp only [card_univ, hN] at e4
  simp only [sum_const, smul_eq_mul] at e1 e2
  have c := card_compl_add_card S
  rw [hN] at c
  rw [e1,e2] at e3
  have cs : S.card = 10 := by omega
  have le : ∑ y ∈ S, (S.filter (G.Adj y)).card ≤ ∑ y ∈ S, score G y :=
    sum_le_sum (fun y _ => card_le_card (filter_subset_filter _ (subset_univ S)))
  have d := twice_score_sum G hG S
  rw [e1, cs] at le
  rw [cs] at d
  omega

theorem twelve_at_most_twelve (hG : G.IsTournament) (hN : Fintype.card V = 24)
    (h : ∀ v, 10 ≤ score G v) : 12 ≤ (univ.filter (score G · ≤ 12)).card := by
  classical
  let S : Finset V := univ.filter (score G · ≤ 12)
  have a : ∑ _ ∈ S, 10 ≤ ∑ v ∈ S, score G v := sum_le_sum (fun v _ => h v)
  have b : ∑ _ ∈ Sᶜ, 13 ≤ ∑ v ∈ Sᶜ, score G v := by
    apply sum_le_sum
    intro v hv
    by_contra! small
    exact (mem_compl.mp hv) (mem_filter.mpr ⟨mem_univ _, by omega⟩)
  have e3 := S.sum_add_sum_compl (score G)
  have e4 := twice_score_sum G hG univ
  change 2*(∑ x, score G x) + univ.card = univ.card*univ.card at e4
  simp only [card_univ, hN] at e4
  simp only [sum_const,smul_eq_mul] at a b
  have c := card_compl_add_card S
  rw [hN] at c
  change 12 ≤ S.card
  omega

theorem many_exact_minimum {n : ℕ} (hn : 2 ≤ n) (hG : G.IsTournament)
    (hN : Fintype.card V = 2*n-2) (h : ∀ v, n-2 ≤ score G v)
    (high : ∃ z, n+2 ≤ score G z) : n+2 ≤ (univ.filter (score G · = n-2)).card := by
  classical
  obtain ⟨t, ht⟩ : ∃ t : ℕ, n = t+2 := ⟨n-2, by omega⟩
  subst n
  obtain ⟨z,hz⟩ := high
  simp only [Nat.add_sub_cancel] at h ⊢
  let S : Finset V := univ.filter (score G · = t)
  have hzS : z ∈ Sᶜ := by
    apply mem_compl.mpr
    intro ht
    have := (mem_filter.mp ht).2
    omega
  have a : (∑ _ ∈ S, t) ≤ ∑ v ∈ S, score G v := sum_le_sum (fun v _ => h v)
  have b : (∑ _ ∈ Sᶜ.erase z, (t+1)) ≤ ∑ v ∈ Sᶜ.erase z, score G v := by
    apply sum_le_sum
    intro v hv
    have hx := (mem_compl.mp (mem_erase.mp hv).2)
    have hvne : score G v ≠ t := fun e => hx (mem_filter.mpr ⟨mem_univ _,e⟩)
    have := h v
    omega
  have e2 := sum_erase_add _ (score G) hzS
  have e3 := S.sum_add_sum_compl (score G)
  have e4 := twice_score_sum G hG univ
  change 2*(∑ x, score G x) + univ.card = univ.card*univ.card at e4
  simp only [card_univ, hN] at e4
  simp only [sum_const,smul_eq_mul] at a b
  have c := card_compl_add_card S
  rw [hN] at c
  have d := card_erase_add_one hzS
  have total : 2*(t+2)-2=2*t+2 := by omega
  rw [total] at c e4
  have scomp : Sᶜ.card+S.card=2*t+2 := c
  change t+2+2 ≤ S.card
  nlinarith [congrArg (· * t) scomp,congrArg (· * t) d]

end SumnerFiniteScores
end

/- Source component AntidirectedSumner -/
section
namespace SumnerFinite.Antidirected
open Finset SimpleGraph Digraph SumnerUniversalTournamentConjecture

noncomputable def listed {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W)
    [DecidableRel D.Adj] (irr : ∀ x, ¬ D.Adj x x) : SumnerSSW.Digraph.FiniteDigraph W where
  vertices := (univ : Finset W).toList
  arcs := ((univ ×ˢ univ).filter (fun e : W × W => D.Adj e.1 e.2)).toList
  vertices_nodup := nodup_toList _
  arcs_nodup := nodup_toList _
  endpoints := by simp
  loopless := by intro x; simpa using irr x

theorem listed_arc {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W)
    [DecidableRel D.Adj] (irr : ∀ x, ¬ D.Adj x x) (x y : W) :
    (listed D irr).Arc x y ↔ D.Adj x y := by simp [listed,SumnerSSW.Digraph.FiniteDigraph.Arc]

theorem listed_arcs_length {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W)
    [DecidableRel D.Adj] (irr : ∀ x, ¬ D.Adj x x) :
    (listed D irr).arcs.length = ∑ x : W, SumnerFiniteScores.score D x := by
  simp only [listed,length_toList,SumnerFiniteScores.score,card_eq_sum_ones,sum_filter,sum_product]

theorem sumner_antidirected_all {n : ℕ} (hn : 2 ≤ n)
    {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    (D : Digraph W) [DecidableRel D.Adj] (hw : Fintype.card W = n) (ht : IsOrientedTree D)
    (pure : ∀ w, (∀ z, ¬D.Adj z w) ∨ (∀ z, ¬D.Adj w z))
    (G : Digraph V) [DecidableRel G.Adj] (hv : Fintype.card V = 2*n-2)
    (hg : G.IsTournament) : Embeds D G := by
  classical
  obtain ⟨Q,tree,dir⟩ := ht
  have irr (w : W) : ¬ D.Adj w w := fun edge => Q.loopless.irrefl w (dir.1 w w edge)
  let T := listed D irr
  let H := listed G hg.1
  have ed (x y : W) : T.UAdj x y ↔ Q.Adj x y := by
    change (T.Arc x y ∨ T.Arc y x) ↔ Q.Adj x y
    simp only [T,listed_arc]
    refine ⟨fun h => h.elim (dir.1 x y) (fun rev => (dir.1 y x rev).symm),?_⟩
    intro h
    by_cases arc : D.Adj y x
    · exact Or.inr arc
    · exact Or.inl ((dir.2 x y h).mpr arc)
  have fromWalk {a b : W} (w : Q.Walk a b) : SumnerSSW.Digraph.Reach T.UAdj a b := by
    induction w with
    | nil => exact .refl _
    | cons arc _ ih => exact (SumnerSSW.Digraph.Reach.tail (.refl _) ((ed _ _).mpr arc)).trans ih
  have toWalk {a b x y : W} (w : SumnerSSW.Digraph.Reach (SumnerSSW.Digraph.WithoutEdge T a b) x y) :
      (Q.deleteEdges {s(a,b)}).Reachable x y := by
    induction w with
    | refl => exact .refl _
    | tail _ arc ih =>
      apply ih.trans
      apply SimpleGraph.Adj.reachable
      exact SimpleGraph.deleteEdges_adj.mpr ⟨(ed _ _).mp arc.1,fun h =>
        arc.2 (Sym2.eq_iff.mp (Set.mem_singleton_iff.mp h))⟩
  have sizeT : T.vertices.length = n := by simp [T,listed,hw]
  have sizeH : H.vertices.length = Fintype.card V := by simp [H,listed]
  have conventional : SumnerSSW.Digraph.ConventionalTree T := by
    refine ⟨by omega,?_,?_,?_⟩
    · refine ⟨fun w => if ∀ v, ¬D.Adj v w then .plus else .minus,?_⟩
      intro x y arc
      have xy := (listed_arc D irr x y).mp arc
      have src := (pure x).resolve_right (fun h => h y xy)
      have sink : ¬ ∀ v, ¬D.Adj v y := fun h => h x xy
      simp [src,sink]
    · intro x _ y _
      obtain ⟨w⟩ := tree.connected x y
      exact fromWalk w
    · intro x y arc bypass
      have bridge := isAcyclic_iff_forall_adj_isBridge.mp tree.isAcyclic ((ed x y).mp arc)
      exact (isBridge_iff.mp bridge) (toWalk bypass)
  have dense : (T.vertices.length-2)*H.vertices.length < H.arcs.length := by
    rw [sizeT,sizeH]
    change _ < (listed G hg.1).arcs.length
    rw [listed_arcs_length]
    have count := SumnerFiniteScores.twice_score_sum G hg univ
    change 2*(∑ x : V, SumnerFiniteScores.score G x)+univ.card=univ.card*univ.card at count
    rw [card_univ] at count
    have eq : Fintype.card V = 2*(n-2)+2 := by omega
    rw [eq] at count ⊢
    nlinarith
  obtain ⟨f⟩ := SumnerSSW.Digraph.addarioBerry_contains_of_connected_acyclic T H conventional dense
  have all (x : W) : x ∈ T.vertices := by simp [T,listed]
  exact ⟨⟨f.toFun,fun {x y} arc => (listed_arc G hg.1 _ _).mp
    (f.maps_arcs x y ((listed_arc D irr x y).mpr arc))⟩,fun x y h =>
      f.injective x (all x) y (all y) h⟩

end SumnerFinite.Antidirected
end

/- Source component OMAReductions.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R1 -/
section
namespace OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R1
open SimpleGraph Digraph SumnerUniversalTournamentConjecture
lemma not_adj_rev_of_isOrientation {W : Type*} {D : Digraph W} {T : SimpleGraph W}
    (hO : D.IsOrientation T) {u v : W} (h : D.Adj u v) : ¬ D.Adj v u :=
  (hO.2 u v (hO.1 u v h)).mp h

lemma adj_or_rev_of_isOrientation {W : Type*} {D : Digraph W} {T : SimpleGraph W}
    (hO : D.IsOrientation T) {u v : W} (hT : T.Adj u v) : D.Adj u v ∨ D.Adj v u := by
  by_cases h : D.Adj u v
  · exact Or.inl h
  · exact Or.inr (not_not.mp ((hO.2 u v hT).not.mp h))

lemma adj_or_rev_of_isTournament {V : Type*} {G : Digraph V} (hG : G.IsTournament)
    {u v : V} (hne : u ≠ v) : G.Adj u v ∨ G.Adj v u := by
  by_cases h : G.Adj u v
  · exact Or.inl h
  · exact Or.inr (not_not.mp ((hG.2 u v hne).not.mp h))

lemma card_filter_add_card_filter_not_eq {α : Type*} [DecidableEq α] (s : Finset α)
    (p : α → Prop) [DecidablePred p] :
    (s.filter p).card + (s.filter (fun x => ¬ p x)).card = s.card := by
  rw [← Finset.card_union_of_disjoint]
  · congr 1; ext x; simp only [Finset.mem_union, Finset.mem_filter]; tauto
  · rw [Finset.disjoint_left]; intro x hx1 hx2
    simp only [Finset.mem_filter] at hx1 hx2; exact hx2.2 hx1.2

lemma isTree_induce_erase {W : Type*} [Fintype W] [DecidableEq W] {T : SimpleGraph W}
    [DecidableRel T.Adj] (hT : T.IsTree) {v : W} (hdeg : T.degree v = 1) :
    (T.induce ({v}ᶜ : Set W)).IsTree :=
  ⟨hT.connected.induce_compl_singleton_of_degree_eq_one hdeg, hT.isAcyclic.induce _⟩

lemma median_right_of_max {V : Type} [Fintype V] [DecidableEq V]
    (G : Digraph V) [DecidableRel G.Adj] (hG : G.IsTournament)
    (σ : Fin (Fintype.card V) ≃ V)
    (hmax : ∀ σ' : Fin (Fintype.card V) ≃ V,
      ((Finset.univ : Finset (Fin (Fintype.card V) × Fin (Fintype.card V))).filter
        (fun p => p.1 < p.2 ∧ G.Adj (σ' p.1) (σ' p.2))).card ≤
      ((Finset.univ : Finset (Fin (Fintype.card V) × Fin (Fintype.card V))).filter
        (fun p => p.1 < p.2 ∧ G.Adj (σ p.1) (σ p.2))).card)
    (i j : Fin (Fintype.card V)) (hij : i < j) :
    j.val - i.val ≤ 2 * (Finset.univ.filter (fun k : Fin (Fintype.card V) =>
      i < k ∧ k ≤ j ∧ G.Adj (σ i) (σ k))).card := by
  classical
  let m := Fintype.card V
  have hij_val : i.val < j.val := hij
  have hj_lt : j.val < m := j.isLt
  let toF : Fin m → Fin m := fun k =>
    if k.val < i.val then k
    else if hkj : k.val < j.val then ⟨k.val + 1, by omega⟩
    else if k.val = j.val then i
    else k
  let invF : Fin m → Fin m := fun k =>
    if k.val < i.val then k
    else if k.val = i.val then j
    else if k.val ≤ j.val then ⟨k.val - 1, by omega⟩
    else k
  have htoF_val : ∀ k : Fin m, (toF k).val =
      if k.val < i.val then k.val
      else if k.val < j.val then k.val + 1
      else if k.val = j.val then i.val
      else k.val := fun k => by dsimp [toF]; split_ifs <;> rfl
  have hinvF_val : ∀ k : Fin m, (invF k).val =
      if k.val < i.val then k.val
      else if k.val = i.val then j.val
      else if k.val ≤ j.val then k.val - 1
      else k.val := fun k => by dsimp [invF]; split_ifs <;> rfl
  have hleft : Function.LeftInverse invF toF := by
    intro k; apply Fin.ext
    rw [hinvF_val, htoF_val]
    split_ifs <;> omega
  have hright : Function.RightInverse invF toF := by
    intro k; apply Fin.ext
    rw [htoF_val, hinvF_val]
    split_ifs <;> omega
  let τ : Fin m ≃ Fin m := ⟨toF, invF, hleft, hright⟩
  let σ' : Fin m ≃ V := τ.trans σ
  have hle := hmax σ'
  let A := (Finset.univ : Finset (Fin m × Fin m)).filter (fun p => p.1 < p.2 ∧ G.Adj (σ p.1) (σ p.2))
  let A' := (Finset.univ : Finset (Fin m × Fin m)).filter (fun p => p.1 < p.2 ∧ G.Adj (σ' p.1) (σ' p.2))
  let F_i := (Finset.univ : Finset (Fin m)).filter (fun k => i < k ∧ k ≤ j ∧ G.Adj (σ i) (σ k))
  let B_i := (Finset.univ : Finset (Fin m)).filter (fun k => i < k ∧ k ≤ j ∧ G.Adj (σ k) (σ i))
  have hFB_sum : F_i.card + B_i.card = j.val - i.val := by
    have hdisj : Disjoint F_i B_i := by
      rw [Finset.disjoint_left]
      intro k hk1 hk2
      simp only [F_i, B_i, Finset.mem_filter, Finset.mem_univ, true_and] at hk1 hk2
      have hne_ik : σ i ≠ σ k := fun h => absurd (σ.injective h) (ne_of_lt hk1.1)
      exact (hG.2 _ _ hne_ik).mp hk1.2.2 hk2.2.2
    have hunion : F_i ∪ B_i = (Finset.univ : Finset (Fin m)).filter (fun k => i < k ∧ k ≤ j) := by
      ext k
      simp only [F_i, B_i, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · rintro (⟨h1, h2, _⟩ | ⟨h1, h2, _⟩) <;> exact ⟨h1, h2⟩
      · rintro ⟨h1, h2⟩
        have hne_ik : σ i ≠ σ k := fun h => absurd (σ.injective h) (ne_of_lt h1)
        rcases adj_or_rev_of_isTournament hG hne_ik with h | h
        · exact Or.inl ⟨h1, h2, h⟩
        · exact Or.inr ⟨h1, h2, h⟩
    rw [← Finset.card_union_of_disjoint hdisj, hunion]
    have hbij : ((Finset.univ : Finset (Fin m)).filter (fun k => i < k ∧ k ≤ j)).card =
        (Finset.Ioc i.val j.val).card := by
      refine Finset.card_bij (fun k _ => k.val) ?_ ?_ ?_
      · intro k hk
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
        exact Finset.mem_Ioc.mpr ⟨hk.1, hk.2⟩
      · intro a _ b _ h; exact Fin.ext h
      · intro n hn
        have ⟨h1, h2⟩ := Finset.mem_Ioc.mp hn
        refine ⟨⟨n, by omega⟩, ?_, rfl⟩
        simp only [Finset.mem_filter, Finset.mem_univ, true_and]
        exact ⟨h1, h2⟩
    rw [hbij, Nat.card_Ioc]
  let A_flip := A.filter (fun p => p.1 = i ∧ p.2 ≤ j)
  let A_keep := A.filter (fun p => ¬ (p.1 = i ∧ p.2 ≤ j))
  let A'_flip := A'.filter (fun p => p.2 = j ∧ i ≤ p.1)
  let A'_keep := A'.filter (fun p => ¬ (p.2 = j ∧ i ≤ p.1))
  have hA_split : A.card = A_flip.card + A_keep.card :=
    (card_filter_add_card_filter_not_eq A _).symm
  have hA'_split : A'.card = A'_flip.card + A'_keep.card :=
    (card_filter_add_card_filter_not_eq A' _).symm
  have hflip1 : A_flip.card = F_i.card := by
    refine Finset.card_bij (fun p _ => p.2) ?_ ?_ ?_
    · intro p hp
      simp only [A_flip, A, F_i, Finset.mem_filter, Finset.mem_univ, true_and] at hp ⊢
      rcases hp with ⟨⟨hlt, hadj⟩, rfl, hle_j⟩
      exact ⟨hlt, hle_j, hadj⟩
    · intro p hp q hq h
      simp only [A_flip, Finset.mem_filter] at hp hq
      exact Prod.ext (hp.2.1.trans hq.2.1.symm) h
    · intro k hk
      simp only [F_i, Finset.mem_filter, Finset.mem_univ, true_and] at hk
      exact ⟨(i, k), by simp [A_flip, A, hk.1, hk.2.1, hk.2.2], rfl⟩
  have hτj : τ j = i := by
    apply Fin.ext; change (toF j).val = i.val; rw [htoF_val]; split_ifs <;> omega
  have hflip2 : A'_flip.card = B_i.card := by
    refine Finset.card_bij (fun p _ => τ p.1) ?_ ?_ ?_
    · intro p hp
      simp only [A'_flip, A', B_i, Finset.mem_filter, Finset.mem_univ, true_and] at hp ⊢
      rcases hp with ⟨⟨hlt, hadj⟩, h2j, hi1⟩
      have h1_lt : p.1.val < j.val := h2j ▸ hlt
      have h1_ge : i.val ≤ p.1.val := hi1
      have hv : (τ p.1).val = (toF p.1).val := rfl
      rw [htoF_val] at hv
      have hτ1 : i < τ p.1 ∧ τ p.1 ≤ j := by
        constructor <;> (simp only [Fin.lt_def, Fin.le_def]; split_ifs at hv <;> omega)
      refine ⟨hτ1.1, hτ1.2, ?_⟩
      simpa [σ', Equiv.trans_apply, h2j, hτj] using hadj
    · intro p hp q hq h
      simp only [A'_flip, Finset.mem_filter] at hp hq
      exact Prod.ext (τ.injective h) (hp.2.1.trans hq.2.1.symm)
    · intro k hk
      simp only [B_i, Finset.mem_filter, Finset.mem_univ, true_and] at hk
      refine ⟨(τ.symm k, j), ?_, τ.apply_symm_apply k⟩
      have h1 : i.val < k.val := hk.1
      have h2 : k.val ≤ j.val := hk.2.1
      have hv : (τ.symm k).val = (invF k).val := rfl
      rw [hinvF_val] at hv
      have hsk1 : i ≤ τ.symm k := by
        change i.val ≤ (τ.symm k).val; split_ifs at hv <;> omega
      have hsk2 : τ.symm k < j := by
        change (τ.symm k).val < j.val; split_ifs at hv <;> omega
      simp only [A'_flip, A', Finset.mem_filter, Finset.mem_univ, true_and]
      refine ⟨⟨hsk2, ?_⟩, hsk1⟩
      simpa [σ', Equiv.trans_apply, hτj] using hk.2.2
  have hkeep : A_keep.card = A'_keep.card := by
    refine Finset.card_bij (fun p _ => (τ.symm p.1, τ.symm p.2)) ?_ ?_ ?_
    · intro p hp
      simp only [A_keep, A, A'_keep, A', Finset.mem_filter, Finset.mem_univ, true_and] at hp ⊢
      rcases hp with ⟨⟨hlt, hadj⟩, hnot⟩
      have hlt_val : p.1.val < p.2.val := hlt
      have hnot' : ¬ (p.1.val = i.val ∧ p.2.val ≤ j.val) := fun ⟨h1, h2⟩ =>
        hnot ⟨Fin.ext h1, h2⟩
      have hv1 : (τ.symm p.1).val = (invF p.1).val := rfl
      have hv2 : (τ.symm p.2).val = (invF p.2).val := rfl
      rw [hinvF_val] at hv1 hv2
      have hlt' : τ.symm p.1 < τ.symm p.2 := by
        change (τ.symm p.1).val < (τ.symm p.2).val
        split_ifs at hv1 <;> split_ifs at hv2 <;> omega
      have hnot2 : ¬ (τ.symm p.2 = j ∧ i ≤ τ.symm p.1) := by
        rintro ⟨h1, h2⟩
        have h1v : (τ.symm p.2).val = j.val := congrArg Fin.val h1
        have h2v : i.val ≤ (τ.symm p.1).val := h2
        split_ifs at hv1 <;> split_ifs at hv2 <;> omega
      exact ⟨⟨hlt', by simpa [σ', Equiv.trans_apply] using hadj⟩, hnot2⟩
    · intro p _ q _ h
      exact Prod.ext (τ.symm.injective (congrArg Prod.fst h))
        (τ.symm.injective (congrArg Prod.snd h))
    · intro q hq
      simp only [A'_keep, A', Finset.mem_filter, Finset.mem_univ, true_and] at hq
      rcases hq with ⟨⟨hlt, hadj⟩, hnot⟩
      refine ⟨(τ q.1, τ q.2), ?_, by simp⟩
      simp only [A_keep, A, Finset.mem_filter, Finset.mem_univ, true_and]
      have hlt_val : q.1.val < q.2.val := hlt
      have hnot' : ¬ (q.2.val = j.val ∧ i.val ≤ q.1.val) := fun ⟨h1, h2⟩ =>
        hnot ⟨Fin.ext h1, h2⟩
      have hv1 : (τ q.1).val = (toF q.1).val := rfl
      have hv2 : (τ q.2).val = (toF q.2).val := rfl
      rw [htoF_val] at hv1 hv2
      have hlt1 : τ q.1 < τ q.2 := by
        change (τ q.1).val < (τ q.2).val
        split_ifs at hv1 <;> split_ifs at hv2 <;> omega
      have hnot1 : ¬ (τ q.1 = i ∧ τ q.2 ≤ j) := by
        rintro ⟨h1, h2⟩
        have h1v : (τ q.1).val = i.val := congrArg Fin.val h1
        have h2v : (τ q.2).val ≤ j.val := h2
        split_ifs at hv1 <;> split_ifs at hv2 <;> omega
      exact ⟨⟨hlt1, by simpa [σ', Equiv.trans_apply] using hadj⟩, hnot1⟩
  change A'.card ≤ A.card at hle
  change j.val - i.val ≤ 2 * F_i.card
  omega

lemma exists_median_order {V : Type} [Fintype V] [DecidableEq V]
    (G : Digraph V) [DecidableRel G.Adj] (hG : G.IsTournament) :
    ∃ σ : Fin (Fintype.card V) ≃ V,
      (∀ i j : Fin (Fintype.card V), i < j →
        j.val - i.val ≤ 2 * (Finset.univ.filter (fun k : Fin (Fintype.card V) =>
          i < k ∧ k ≤ j ∧ G.Adj (σ i) (σ k))).card) ∧
      (∀ i j : Fin (Fintype.card V), i < j →
        j.val - i.val ≤ 2 * (Finset.univ.filter (fun k : Fin (Fintype.card V) =>
          i ≤ k ∧ k < j ∧ G.Adj (σ k) (σ j))).card) := by
  classical
  let m := Fintype.card V
  let fwd : (Fin m ≃ V) → ℕ := fun σ =>
    ((Finset.univ : Finset (Fin m × Fin m)).filter (fun p => p.1 < p.2 ∧ G.Adj (σ p.1) (σ p.2))).card
  have hne : (Finset.univ : Finset (Fin m ≃ V)).Nonempty :=
    ⟨(Fintype.equivFin V).symm, Finset.mem_univ _⟩
  obtain ⟨σ, _, hmax⟩ := Finset.exists_max_image (Finset.univ : Finset (Fin m ≃ V)) fwd hne
  refine ⟨σ, fun i j hij => median_right_of_max G hG σ (fun σ' => hmax σ' (Finset.mem_univ _)) i j hij, ?_⟩
  let Grev : Digraph V := ⟨fun u v => G.Adj v u⟩
  have hGrev : Grev.IsTournament := ⟨fun v => hG.1 v, fun u v huv => hG.2 v u huv.symm⟩
  let revFin : Fin m ≃ Fin m := Fin.revPerm
  let σrev : Fin m ≃ V := revFin.trans σ
  have hfwd_eq : ∀ τ : Fin m ≃ V,
      ((Finset.univ : Finset (Fin m × Fin m)).filter
        (fun p => p.1 < p.2 ∧ Grev.Adj (τ p.1) (τ p.2))).card =
      fwd (revFin.trans τ) := by
    intro τ
    refine Finset.card_bij (fun p _ => (revFin p.2, revFin p.1)) ?_ ?_ ?_
    · intro p hp
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hp ⊢
      refine ⟨Fin.rev_lt_rev.mpr hp.1, ?_⟩
      simpa [revFin, Grev, Equiv.trans_apply] using hp.2
    · intro p _ q _ h
      exact Prod.ext (revFin.injective (congrArg Prod.snd h))
        (revFin.injective (congrArg Prod.fst h))
    · intro q hq
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hq
      refine ⟨(revFin q.2, revFin q.1), ?_, by simp [revFin]⟩
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      refine ⟨Fin.rev_lt_rev.mpr hq.1, ?_⟩
      simpa [revFin, Grev, Equiv.trans_apply] using hq.2
  have hmax_rev : ∀ τ : Fin m ≃ V,
      ((Finset.univ : Finset (Fin m × Fin m)).filter
        (fun p => p.1 < p.2 ∧ Grev.Adj (τ p.1) (τ p.2))).card ≤
      ((Finset.univ : Finset (Fin m × Fin m)).filter
        (fun p => p.1 < p.2 ∧ Grev.Adj (σrev p.1) (σrev p.2))).card := by
    intro τ
    rw [hfwd_eq τ, hfwd_eq σrev]
    have hinv : revFin.trans σrev = σ := by
      ext k; simp [σrev, revFin, Equiv.trans_apply]
    rw [hinv]
    exact hmax (revFin.trans τ) (Finset.mem_univ _)
  intro i j hij
  have hij_rev : revFin j < revFin i := Fin.rev_lt_rev.mpr hij
  have hstep := median_right_of_max Grev hGrev σrev hmax_rev (revFin j) (revFin i) hij_rev
  have hdiff : (revFin i).val - (revFin j).val = j.val - i.val := by
    simp only [revFin, Fin.revPerm_apply, Fin.val_rev]
    have := i.isLt; have := j.isLt; have : i.val < j.val := hij; omega
  have hcard_eq : (Finset.univ.filter (fun k : Fin m =>
      revFin j < k ∧ k ≤ revFin i ∧ Grev.Adj (σrev (revFin j)) (σrev k))).card =
    (Finset.univ.filter (fun k : Fin m => i ≤ k ∧ k < j ∧ G.Adj (σ k) (σ j))).card := by
    refine Finset.card_bij (fun k _ => revFin k) ?_ ?_ ?_
    · intro k hk
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk ⊢
      refine ⟨Fin.rev_le_rev.mp (by simpa [revFin] using hk.2.1),
        Fin.rev_lt_rev.mp (by simpa [revFin] using hk.1), ?_⟩
      simpa [σrev, revFin, Grev, Equiv.trans_apply] using hk.2.2
    · intro a _ b _ h; exact revFin.injective h
    · intro k hk
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
      refine ⟨revFin k, ?_, by simp [revFin]⟩
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      refine ⟨Fin.rev_lt_rev.mpr hk.2.1, Fin.rev_le_rev.mpr hk.1, ?_⟩
      simpa [σrev, revFin, Grev, Equiv.trans_apply] using hk.2.2
  rw [hdiff, hcard_eq] at hstep
  exact hstep

lemma branching_ancestors_comparable {W : Type*} {D : Digraph W}
    (hInDeg : ∀ w u1 u2 : W, D.Adj u1 w → D.Adj u2 w → u1 = u2)
    {x1 x2 w : W} (h1 : Relation.ReflTransGen D.Adj x1 w)
    (h2 : Relation.ReflTransGen D.Adj x2 w) :
    Relation.ReflTransGen D.Adj x1 x2 ∨ Relation.ReflTransGen D.Adj x2 x1 := by
  induction h1 with
  | refl => exact Or.inr h2
  | @tail b c h1b hbc ih =>
    cases h2 with
    | refl => exact Or.inl (Relation.ReflTransGen.tail h1b hbc)
    | tail h2b' hb'c =>
      rename_i b'
      have hbb' : b = b' := hInDeg c b b' hbc hb'c
      subst hbb'
      exact ih h2b'

end OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R1
end

/- Source component RegisteredGamma -/
section
namespace ProofWork.DrossHavetStep

open SimpleGraph Digraph SumnerUniversalTournamentConjecture
open OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R1

lemma exists_smallest_subset {m : ℕ} (A : Finset (Fin m)) :
    ∀ (d : ℕ), d ≤ A.card →
      ∃ S ⊆ A, S.card = d ∧ ∀ x ∈ S, ∀ y ∈ A, y ∉ S → x < y := by
  intro d
  induction d with
  | zero =>
    intro _; exact ⟨∅, Finset.empty_subset A, rfl, fun _ hx => absurd hx (Finset.notMem_empty _)⟩
  | succ d' ih =>
    intro hle
    obtain ⟨S', hS'sub, hS'card, hS'min⟩ := ih (by omega)
    have hne : (A \ S').Nonempty := by
      refine Finset.card_pos.mp ?_
      rw [Finset.card_sdiff, Finset.inter_eq_left.mpr hS'sub]
      omega
    let z := (A \ S').min' hne
    have hz_mem : z ∈ A \ S' := Finset.min'_mem (A \ S') hne
    have hzA : z ∈ A := (Finset.mem_sdiff.mp hz_mem).1
    have hznot : z ∉ S' := (Finset.mem_sdiff.mp hz_mem).2
    refine ⟨insert z S', Finset.insert_subset_iff.mpr ⟨hzA, hS'sub⟩,
      by rw [Finset.card_insert_of_notMem hznot, hS'card], ?_⟩
    intro x hx y hyA hynot
    have hy_not_z : y ≠ z := fun h => hynot (h ▸ Finset.mem_insert_self z S')
    have hy_not_S' : y ∉ S' := fun h => hynot (Finset.mem_insert_of_mem h)
    rcases Finset.mem_insert.mp hx with rfl | hxS'
    · have hle_zy : z ≤ y := Finset.min'_le (A \ S') y (Finset.mem_sdiff.mpr ⟨hyA, hy_not_S'⟩)
      exact lt_of_le_of_ne hle_zy hy_not_z.symm
    · exact hS'min x hxS' y hyA hy_not_S'

lemma online_greedy_out_arborescence
    {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (hRank : ∃ rank : W → ℕ, ∀ u v, D.Adj u v → rank u < rank v)
    (hInDeg : ∀ w u1 u2 : W, D.Adj u1 w → D.Adj u2 w → u1 = u2)
    (r : W) (hroot : ∀ w : W, (∀ u, ¬ D.Adj u w) ↔ w = r)
    {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj]
    {σ : Fin (Fintype.card V) ≃ V}
    (hR : ∀ i j : Fin (Fintype.card V), i < j →
      j.val - i.val ≤ 2 * (Finset.univ.filter (fun k : Fin (Fintype.card V) =>
        i < k ∧ k ≤ j ∧ G.Adj (σ i) (σ k))).card)
    (hm : Fintype.card W + (Finset.univ.filter (fun w : W => ∀ u, ¬ D.Adj w u)).card ≤
      Fintype.card V + 1)
    (oracle : ∀ (a : W) (S : Finset (Fin (Fintype.card V))),
      S.card = (Finset.univ.filter (fun c : W => D.Adj a c)).card →
      ↥(Finset.univ.filter (fun c : W => D.Adj a c)) ≃ ↥S) :
    ∃ (f : W → Fin (Fintype.card V)),
      Function.Injective f ∧
      (∀ (hmpos : 0 < Fintype.card V), f r = ⟨0, hmpos⟩) ∧
      (∀ u v : W, D.Adj u v → G.Adj (σ (f u)) (σ (f v))) ∧
      (∀ (a : W), ∃ (S : Finset (Fin (Fintype.card V)))
        (hSc : S.card = (Finset.univ.filter (fun c : W => D.Adj a c)).card),
        ∀ (c : W) (hc : D.Adj a c),
          f c = (oracle a S hSc ⟨c, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc⟩⟩).1) := by
  classical
  let m := Fintype.card V
  obtain ⟨rank, hrank⟩ := hRank
  have hW_pos : 1 ≤ Fintype.card W := Fintype.card_pos_iff.mpr ⟨r⟩
  have hk_pos : 1 ≤ (Finset.univ.filter (fun w : W => ∀ u, ¬ D.Adj w u)).card := by
    obtain ⟨w, _, hwmax⟩ := Finset.exists_max_image (Finset.univ : Finset W) rank ⟨r, Finset.mem_univ _⟩
    refine Finset.one_le_card.mpr ⟨w, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun u hu => ?_⟩⟩
    have := hrank w u hu; have := hwmax u (Finset.mem_univ _); omega
  have hm_pos : 0 < m := by omega
  have hbuild : ∀ t : ℕ, t ≤ m →
      ∃ g : Fin m → Option W,
        g ⟨0, hm_pos⟩ = some r ∧
        (∀ i1 i2 : Fin m, ∀ w : W, g i1 = some w → g i2 = some w → i1 = i2) ∧
        (∀ j : Fin m, ∀ w : W, g j = some w →
          w = r ∨ ∃ i : Fin m, i.val < t ∧ i < j ∧ ∃ p : W, g i = some p ∧ D.Adj p w ∧ G.Adj (σ i) (σ j)) ∧
        (∀ i : Fin m, i.val < t → ∀ a : W, g i = some a →
          (∃ (S : Finset (Fin m)) (hSc : S.card = (Finset.univ.filter (fun c : W => D.Adj a c)).card),
            (∀ s ∈ S, i < s ∧ G.Adj (σ i) (σ s)) ∧
            (∀ (c : W) (hc : D.Adj a c),
              g (oracle a S hSc ⟨c, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc⟩⟩).1 = some c) ∧
            (∀ j : Fin m, i < j → G.Adj (σ i) (σ j) →
              (g j = none ∨ ∃ w : W, g j = some w ∧ ∃ i' : Fin m, i < i' ∧ i' < j ∧ ∃ p : W, g i' = some p ∧ D.Adj p w) →
              ∀ s ∈ S, s < j)) ∨
          ((∃ c : W, D.Adj a c ∧ ∀ j : Fin m, g j ≠ some c) ∧
            (∀ j : Fin m, i < j → G.Adj (σ i) (σ j) →
              ∃ w : W, g j = some w ∧
                (w = r ∨ ∃ i' : Fin m, i' ≤ i ∧ i' < j ∧ ∃ p : W, g i' = some p ∧ D.Adj p w)))) := by
    intro t
    induction t with
    | zero =>
      intro _
      let g0 : Fin m → Option W := fun i => if i.val = 0 then some r else none
      refine ⟨g0, by simp [g0], ?_, ?_, ?_⟩
      · intro i1 i2 w h1 h2
        dsimp only [g0] at h1 h2
        split_ifs at h1 h2
        all_goals simp_all [Fin.ext_iff]
      · intro j w hj
        dsimp only [g0] at hj
        split_ifs at hj
        all_goals simp_all
      · intro i hi; omega
    | succ t' ih =>
      intro ht
      obtain ⟨g, hroot0, hinj, hpar, hproc⟩ := ih (by omega)
      let it : Fin m := ⟨t', by omega⟩
      cases hgit : g it with
      | none =>
        refine ⟨g, hroot0, hinj, ?_, ?_⟩
        · intro j w hj
          rcases hpar j w hj with rfl | ⟨i, hit', hij, p, hgi, hDpw, hGij⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨i, by omega, hij, p, hgi, hDpw, hGij⟩
        · intro i hilt a hgia
          by_cases hieq : i.val = t'
          · have hiit : i = it := Fin.ext hieq
            rw [hiit, hgit] at hgia; cases hgia
          · exact hproc i (by omega) a hgia
      | some a =>
        let avail := Finset.univ.filter (fun j : Fin m => it < j ∧ g j = none ∧ G.Adj (σ it) (σ j))
        let Ch := Finset.univ.filter (fun c : W => D.Adj a c)
        have hCh_fresh : ∀ c ∈ Ch, ∀ j : Fin m, g j ≠ some c := by
          intro c hc j hgj
          have hDac : D.Adj a c := (Finset.mem_filter.mp hc).2
          rcases hpar j c hgj with hcr | ⟨i, hit', _, p, hgi, hDpc, _⟩
          · exact ((hroot c).mpr hcr) a hDac
          · have hpa : p = a := hInDeg c p a hDpc hDac
            subst hpa
            have hi_eq : i = it := hinj i it p hgi hgit
            have hv : i.val = t' := congrArg Fin.val hi_eq
            omega
        have hstep_lift : ∀ (S : Finset (Fin m)) (hSsub : S ⊆ avail)
            (assign : ↥S → W) (hassign_inj : Function.Injective assign)
            (hassign_Ch : ∀ s : ↥S, assign s ∈ Ch),
            let g' : Fin m → Option W := fun j => if hj : j ∈ S then some (assign ⟨j, hj⟩) else g j
            g' ⟨0, hm_pos⟩ = some r ∧
            (∀ i1 i2 : Fin m, ∀ w : W, g' i1 = some w → g' i2 = some w → i1 = i2) ∧
            (∀ j : Fin m, ∀ w : W, g' j = some w →
              w = r ∨ ∃ i : Fin m, i.val < t' + 1 ∧ i < j ∧ ∃ p : W, g' i = some p ∧ D.Adj p w ∧ G.Adj (σ i) (σ j)) ∧
            (∀ i : Fin m, i.val < t' → ∀ a0 : W, g' i = some a0 →
              (∃ (S0 : Finset (Fin m)) (hSc0 : S0.card = (Finset.univ.filter (fun c : W => D.Adj a0 c)).card),
                (∀ s ∈ S0, i < s ∧ G.Adj (σ i) (σ s)) ∧
                (∀ (c : W) (hc : D.Adj a0 c),
                  g' (oracle a0 S0 hSc0 ⟨c, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc⟩⟩).1 = some c) ∧
                (∀ j : Fin m, i < j → G.Adj (σ i) (σ j) →
                  (g' j = none ∨ ∃ w : W, g' j = some w ∧ ∃ i' : Fin m, i < i' ∧ i' < j ∧ ∃ p : W, g' i' = some p ∧ D.Adj p w) →
                  ∀ s ∈ S0, s < j)) ∨
              ((∃ c : W, D.Adj a0 c ∧ ∀ j : Fin m, g' j ≠ some c) ∧
                (∀ j : Fin m, i < j → G.Adj (σ i) (σ j) →
                  ∃ w : W, g' j = some w ∧
                    (w = r ∨ ∃ i' : Fin m, i' ≤ i ∧ i' < j ∧ ∃ p : W, g' i' = some p ∧ D.Adj p w)))) := by
          intro S hSsub assign hassign_inj hassign_Ch g'
          have hS_none : ∀ s ∈ S, g s = none := fun s hs => (Finset.mem_filter.mp (hSsub hs)).2.2.1
          have hS_gt : ∀ s ∈ S, it < s := fun s hs => (Finset.mem_filter.mp (hSsub hs)).2.1
          have hS_adj : ∀ s ∈ S, G.Adj (σ it) (σ s) := fun s hs => (Finset.mem_filter.mp (hSsub hs)).2.2.2
          have hg'_of_some : ∀ j w, g j = some w → g' j = some w := by
            intro j w hj
            have hnot : j ∉ S := fun h => by rw [hS_none j h] at hj; cases hj
            simp only [g', hnot, ↓reduceDIte, hj]
          have hg'_it : g' it = some a := hg'_of_some it a hgit
          have hg'_0 : g' ⟨0, hm_pos⟩ = some r := hg'_of_some ⟨0, hm_pos⟩ r hroot0
          have hg'_inj : ∀ i1 i2 : Fin m, ∀ w : W, g' i1 = some w → g' i2 = some w → i1 = i2 := by
            intro i1 i2 w h1 h2
            by_cases hs1 : i1 ∈ S <;> by_cases hs2 : i2 ∈ S
            · simp only [g', hs1, hs2, ↓reduceDIte] at h1 h2
              have heq := hassign_inj ((Option.some.inj h1).trans (Option.some.inj h2).symm)
              exact congrArg (fun z : ↥S => z.1) heq
            · simp only [g', hs1, hs2, ↓reduceDIte] at h1 h2
              have hw : w = assign ⟨i1, hs1⟩ := (Option.some.inj h1).symm
              exact absurd (hw ▸ h2) (hCh_fresh (assign ⟨i1, hs1⟩) (hassign_Ch ⟨i1, hs1⟩) i2)
            · simp only [g', hs1, hs2, ↓reduceDIte] at h1 h2
              have hw : w = assign ⟨i2, hs2⟩ := (Option.some.inj h2).symm
              exact absurd (hw ▸ h1) (hCh_fresh (assign ⟨i2, hs2⟩) (hassign_Ch ⟨i2, hs2⟩) i1)
            · simp only [g', hs1, hs2, ↓reduceDIte] at h1 h2
              exact hinj i1 i2 w h1 h2
          have hg'_par : ∀ j : Fin m, ∀ w : W, g' j = some w →
              w = r ∨ ∃ i : Fin m, i.val < t' + 1 ∧ i < j ∧ ∃ p : W, g' i = some p ∧ D.Adj p w ∧ G.Adj (σ i) (σ j) := by
            intro j w hj
            by_cases hs : j ∈ S
            · simp only [g', hs, ↓reduceDIte] at hj
              have hw : assign ⟨j, hs⟩ = w := Option.some.inj hj
              refine Or.inr ⟨it, by dsimp only [it]; omega, hS_gt j hs, a, hg'_it, ?_, hS_adj j hs⟩
              rw [← hw]; exact (Finset.mem_filter.mp (hassign_Ch ⟨j, hs⟩)).2
            · simp only [g', hs, ↓reduceDIte] at hj
              rcases hpar j w hj with rfl | ⟨i, hit', hij, p, hgi, hDpw, hGij⟩
              · exact Or.inl rfl
              · exact Or.inr ⟨i, by omega, hij, p, hg'_of_some i p hgi, hDpw, hGij⟩
          refine ⟨hg'_0, hg'_inj, hg'_par, ?_⟩
          intro i hit' a0 hgia0
          have hi_notS : i ∉ S := fun hs => by
            have := hS_gt i hs; have : t' < i.val := this; omega
          simp only [g', hi_notS, ↓reduceDIte] at hgia0
          rcases hproc i hit' a0 hgia0 with ⟨S0, hSc0, hS0_gt, hS0_or, hS0_min⟩ | ⟨⟨c0, hDc0, hc0_un⟩, hpart_cov⟩
          · left
            refine ⟨S0, hSc0, hS0_gt,
              fun c hc => hg'_of_some _ c (hS0_or c hc), ?_⟩
            intro j hij hGij hcond s0 hs0
            rcases hcond with hnone | ⟨w, hgjw, i', hii', hi'j, p, hgi'p, hDpw⟩
            · have hgj_none : g j = none := by
                by_cases hsj : j ∈ S
                · simp only [g', hsj, ↓reduceDIte] at hnone; cases hnone
                · simpa [g', hsj] using hnone
              exact hS0_min j hij hGij (Or.inl hgj_none) s0 hs0
            · by_cases hsj : j ∈ S
              · exact hS0_min j hij hGij (Or.inl (hS_none j hsj)) s0 hs0
              · simp only [g', hsj, ↓reduceDIte] at hgjw
                rcases hpar j w hgjw with rfl | ⟨i1, _, hi1j, p1, hgi1, hDp1w, _⟩
                · exact absurd hDpw ((hroot w).mpr rfl p)
                · have hp_eq : p1 = p := hInDeg w p1 p hDp1w hDpw
                  subst hp_eq
                  have hi1_eq : i1 = i' := hg'_inj i1 i' p1 (hg'_of_some i1 p1 hgi1) hgi'p
                  subst hi1_eq
                  exact hS0_min j hij hGij (Or.inr ⟨w, hgjw, i1, hii', hi1j, p1, hgi1, hDp1w⟩) s0 hs0
          · right
            refine ⟨⟨c0, hDc0, ?_⟩, ?_⟩
            · intro j hgj
              by_cases hsj : j ∈ S
              · simp only [g', hsj, ↓reduceDIte] at hgj
                have hc0_eq : assign ⟨j, hsj⟩ = c0 := Option.some.inj hgj
                have hDac0 : D.Adj a c0 := hc0_eq ▸ (Finset.mem_filter.mp (hassign_Ch ⟨j, hsj⟩)).2
                have ha_eq : a0 = a := hInDeg c0 a0 a hDc0 hDac0
                subst ha_eq
                have hi_eq : i = it := hinj i it a0 hgia0 hgit
                have hv : i.val = t' := congrArg Fin.val hi_eq
                omega
              · simp only [g', hsj, ↓reduceDIte] at hgj
                exact hc0_un j hgj
            · intro j hij hGij
              obtain ⟨w, hgj, hrest⟩ := hpart_cov j hij hGij
              refine ⟨w, hg'_of_some j w hgj, ?_⟩
              rcases hrest with rfl | ⟨i', hi'i, hi'j, p, hgi', hDpw⟩
              · exact Or.inl rfl
              · exact Or.inr ⟨i', hi'i, hi'j, p, hg'_of_some i' p hgi', hDpw⟩
        by_cases hfit : Ch.card ≤ avail.card
        · obtain ⟨S, hSsub, hScard, hSmin⟩ := exists_smallest_subset avail Ch.card hfit
          let e := oracle a S hScard
          let assign : ↥S → W := fun s => (e.symm s).1
          have hassign_inj : Function.Injective assign := fun s1 s2 h =>
            e.symm.injective (Subtype.ext h)
          have hassign_Ch : ∀ s : ↥S, assign s ∈ Ch := fun s => (e.symm s).2
          obtain ⟨h0', hinj', hpar', hproc_prev⟩ := hstep_lift S hSsub assign hassign_inj hassign_Ch
          let g' : Fin m → Option W := fun j => if hj : j ∈ S then some (assign ⟨j, hj⟩) else g j
          refine ⟨g', h0', hinj', hpar', ?_⟩
          intro i hilt a1 hgia1
          by_cases hilt' : i.val < t'
          · exact hproc_prev i hilt' a1 hgia1
          · have hi_eq : i = it := Fin.ext (by dsimp only [it]; omega)
            subst hi_eq
            have hit_notS : it ∉ S := fun hs => by
              have := (Finset.mem_filter.mp (hSsub hs)).2.1; exact lt_irrefl it this
            simp only [g', hit_notS, ↓reduceDIte, hgit] at hgia1
            have ha1 : a = a1 := Option.some.inj hgia1
            subst ha1
            left
            refine ⟨S, hScard,
              fun s hs => ⟨(Finset.mem_filter.mp (hSsub hs)).2.1, (Finset.mem_filter.mp (hSsub hs)).2.2.2⟩,
              ?_, ?_⟩
            · intro c hc
              have hs_mem : (oracle a S hScard ⟨c, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc⟩⟩).1 ∈ S :=
                (oracle a S hScard _).2
              dsimp only [g', assign]
              rw [dif_pos hs_mem]
              congr 1
              exact congrArg (fun z : ↥Ch => z.1)
                (e.symm_apply_apply ⟨c, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc⟩⟩)
            · intro j hitj hGij hcond s hs
              rcases hcond with hnone | ⟨w, hgjw, i', hiti', hi'j, p, hgi'p, hDpw⟩
              · have hgj_notS : j ∉ S := fun hjS => by simp only [g', hjS, ↓reduceDIte] at hnone; cases hnone
                have hgj_none : g j = none := by simpa [g', hgj_notS] using hnone
                exact hSmin s hs j (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hitj, hgj_none, hGij⟩) hgj_notS
              · exfalso
                rcases hpar' j w hgjw with rfl | ⟨i1, hi1t, _, p1, hgi1, hDp1w, _⟩
                · exact absurd hDpw ((hroot w).mpr rfl p)
                · have hp_eq : p1 = p := hInDeg w p1 p hDp1w hDpw
                  subst hp_eq
                  have hi1_eq : i1 = i' := hinj' i1 i' p1 hgi1 hgi'p
                  have hv1 : i1.val = i'.val := congrArg Fin.val hi1_eq
                  have hv2 : t' < i'.val := hiti'
                  omega
        · have hlt : avail.card ≤ Ch.card := by omega
          obtain ⟨Ch0, hCh0sub, hCh0card⟩ := Finset.exists_subset_card_eq hlt
          let e0 : avail ≃ Ch0 := Fintype.equivOfCardEq (by simp [hCh0card])
          let assign : ↥avail → W := fun s => (e0 s).1
          have hassign_inj : Function.Injective assign := fun s1 s2 h => e0.injective (Subtype.ext h)
          have hassign_Ch : ∀ s : ↥avail, assign s ∈ Ch := fun s => hCh0sub (e0 s).2
          obtain ⟨h0', hinj', hpar', hproc_prev⟩ :=
            hstep_lift avail (Finset.Subset.refl avail) assign hassign_inj hassign_Ch
          let g' : Fin m → Option W := fun j => if hj : j ∈ avail then some (assign ⟨j, hj⟩) else g j
          refine ⟨g', h0', hinj', hpar', ?_⟩
          intro i hilt a1 hgia1
          by_cases hilt' : i.val < t'
          · exact hproc_prev i hilt' a1 hgia1
          · have hi_eq : i = it := Fin.ext (by dsimp only [it]; omega)
            subst hi_eq
            have hit_notA : it ∉ avail := fun hs => lt_irrefl it (Finset.mem_filter.mp hs).2.1
            simp only [g', hit_notA, ↓reduceDIte, hgit] at hgia1
            have ha1 : a = a1 := Option.some.inj hgia1
            subst ha1
            right
            have hmiss : ∃ c ∈ Ch, c ∉ Ch0 := Finset.exists_mem_notMem_of_card_lt_card (by omega)
            obtain ⟨c0, hc0Ch, hc0not⟩ := hmiss
            refine ⟨⟨c0, (Finset.mem_filter.mp hc0Ch).2, ?_⟩, ?_⟩
            · intro j hgj
              by_cases hjA : j ∈ avail
              · simp only [g', hjA, ↓reduceDIte] at hgj
                have hEq : (e0 ⟨j, hjA⟩).1 = c0 := Option.some.inj hgj
                exact hc0not (hEq ▸ (e0 ⟨j, hjA⟩).2)
              · simp only [g', hjA, ↓reduceDIte] at hgj
                exact hCh_fresh c0 hc0Ch j hgj
            · intro j hitj hGij
              by_cases hjA : j ∈ avail
              · simp only [g', hjA, ↓reduceDIte]
                refine ⟨assign ⟨j, hjA⟩, rfl, Or.inr ⟨it, le_refl _, hitj, a, ?_,
                  (Finset.mem_filter.mp (hassign_Ch ⟨j, hjA⟩)).2⟩⟩
                simp only [hit_notA, ↓reduceDIte, hgit]
              · cases hgj : g j with
                | none =>
                  exact absurd (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hitj, hgj, hGij⟩) hjA
                | some w =>
                  refine ⟨w, by simp only [g', hjA, ↓reduceDIte, hgj], ?_⟩
                  rcases hpar j w hgj with rfl | ⟨i1, hi1t, hi1j, p1, hgi1, hDp1w, _⟩
                  · exact Or.inl rfl
                  · have hi1_notA : i1 ∉ avail := fun hs => by
                      have : t' < i1.val := (Finset.mem_filter.mp hs).2.1; omega
                    exact Or.inr ⟨i1, by change i1.val ≤ t'; omega, hi1j, p1,
                      by dsimp only [g']; rw [dif_neg hi1_notA]; exact hgi1, hDp1w⟩
  obtain ⟨g, hroot0, hinj, hpar, hproc⟩ := hbuild m (le_refl m)
  have hActive_cov : ∀ (ℓ k : Fin m) (a : W), ℓ < k → g ℓ = some a →
      (∃ c : W, D.Adj a c ∧ ∀ j : Fin m, j ≤ k → g j ≠ some c) →
      ∀ j : Fin m, ℓ < j → j ≤ k → G.Adj (σ ℓ) (σ j) →
      ∃ w : W, g j = some w ∧
        (w = r ∨ ∃ i' : Fin m, i' ≤ ℓ ∧ i' < j ∧ ∃ p : W, g i' = some p ∧ D.Adj p w) := by
    intro ℓ k a hℓk hgℓ ⟨c, hDac, hc_after⟩ j hℓj hjk hGℓj
    rcases hproc ℓ ℓ.isLt a hgℓ with ⟨S, hSc, hS_gt, hS_or, hS_min⟩ | ⟨_, hpart_cov⟩
    · let s0 := oracle a S hSc ⟨c, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hDac⟩⟩
      have hgs0 : g s0.1 = some c := hS_or c hDac
      have hs0_gt_k : k < s0.1 := by
        by_contra hle; push Not at hle
        exact hc_after s0.1 hle hgs0
      have hgj_not_none : g j ≠ none := fun hnone => by
        have hlt := hS_min j hℓj hGℓj (Or.inl hnone) s0.1 s0.2
        have h1 : s0.1.val < j.val := hlt
        have h2 : j.val ≤ k.val := hjk
        have h3 : k.val < s0.1.val := hs0_gt_k
        omega
      cases hgj : g j with
      | none => exact absurd hgj hgj_not_none
      | some w =>
        refine ⟨w, rfl, ?_⟩
        rcases hpar j w hgj with rfl | ⟨i', _, hi'j, p, hgi', hDpw, _⟩
        · exact Or.inl rfl
        · by_cases hi'le : i' ≤ ℓ
          · exact Or.inr ⟨i', hi'le, hi'j, p, hgi', hDpw⟩
          · exfalso
            push Not at hi'le
            have hlt := hS_min j hℓj hGℓj (Or.inr ⟨w, hgj, i', hi'le, hi'j, p, hgi', hDpw⟩) s0.1 s0.2
            have h1 : s0.1.val < j.val := hlt
            have h2 : j.val ≤ k.val := hjk
            have h3 : k.val < s0.1.val := hs0_gt_k
            omega
    · exact hpart_cov j hℓj hGℓj
  have hall_emb : ∀ w : W, ∃ j : Fin m, g j = some w := by
    by_contra hnot_all
    push Not at hnot_all
    let F := Finset.univ.filter (fun j : Fin m => g j = none)
    let Hit := Finset.univ.filter (fun j : Fin m => (g j).isSome)
    let Lout := Finset.univ.filter (fun w : W => ∀ u : W, ¬ D.Adj w u)
    let Lhit := Finset.univ.filter (fun j : Fin m => ∃ w ∈ Lout, g j = some w)
    have hLhit_lt : Lhit.card + 1 ≤ Lout.card := by
      have hex_unemb_leaf : ∃ w ∈ Lout, ∀ j : Fin m, g j ≠ some w := by
        obtain ⟨u0, hu0⟩ := hnot_all
        let Un := Finset.univ.filter (fun w : W => ∀ j : Fin m, g j ≠ some w)
        obtain ⟨w, hwUn, hwmax⟩ := Finset.exists_max_image Un rank
          ⟨u0, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hu0⟩⟩
        have hw_no_g : ∀ j : Fin m, g j ≠ some w := (Finset.mem_filter.mp hwUn).2
        refine ⟨w, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun u hu => ?_⟩, hw_no_g⟩
        have hu_un : u ∈ Un := by
          refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun j hju => ?_⟩
          rcases hpar j u hju with hur | ⟨i, _, _, p, hgi, hDpu, _⟩
          · exact ((hroot u).mpr hur) w hu
          · exact hw_no_g i (hInDeg u p w hDpu hu ▸ hgi)
        have := hrank w u hu; have := hwmax u hu_un; omega
      obtain ⟨w0, hw0L, hw0_no⟩ := hex_unemb_leaf
      have hcard_le : Lhit.card ≤ (Lout.erase w0).card := by
        refine Finset.card_le_card_of_injOn (fun j => (g j).getD w0) ?_ ?_
        · intro j hj
          dsimp only
          obtain ⟨w, hwL, hgj⟩ := (Finset.mem_filter.mp hj).2
          have hval : (g j).getD w0 = w := by simp [hgj]
          rw [hval]
          exact Finset.mem_coe.mpr (Finset.mem_erase.mpr ⟨fun heq => hw0_no j (heq ▸ hgj), hwL⟩)
        · intro j1 hj1 j2 hj2 hEq
          dsimp only at hEq
          obtain ⟨w1, _, hgj1⟩ := (Finset.mem_filter.mp hj1).2
          obtain ⟨w2, _, hgj2⟩ := (Finset.mem_filter.mp hj2).2
          have h1 : (g j1).getD w0 = w1 := by simp [hgj1]
          have h2 : (g j2).getD w0 = w2 := by simp [hgj2]
          rw [h1, h2] at hEq
          exact hinj j1 j2 w1 hgj1 (hEq.symm ▸ hgj2)
      rw [Finset.card_erase_of_mem hw0L] at hcard_le
      have hLout_pos : 1 ≤ Lout.card := hk_pos
      omega
    have hex_act : ∀ k ∈ F, ∃ ℓ : Fin m, ℓ < k ∧ ∃ a : W, g ℓ = some a ∧
        ∃ c : W, D.Adj a c ∧ ∀ j : Fin m, j ≤ k → g j ≠ some c := by
      intro k hk
      obtain ⟨u0, hu0⟩ := hnot_all
      let Unk := Finset.univ.filter (fun w : W => ∀ j : Fin m, j ≤ k → g j ≠ some w)
      obtain ⟨c, hcUnk, hcmin⟩ := Finset.exists_min_image Unk rank
        ⟨u0, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun j _ => hu0 j⟩⟩
      have hc_after : ∀ j : Fin m, j ≤ k → g j ≠ some c := (Finset.mem_filter.mp hcUnk).2
      have hcr : c ≠ r := fun h => hc_after ⟨0, hm_pos⟩ (Nat.zero_le k.val) (h ▸ hroot0)
      have hex_par : ∃ a : W, D.Adj a c := by
        by_contra hno; push Not at hno; exact hcr ((hroot c).mp hno)
      obtain ⟨a, hDac⟩ := hex_par
      have ha_not_Unk : a ∉ Unk := fun haU => by
        have := hrank a c hDac; have := hcmin a haU; omega
      have ha_emb : ∃ ℓ : Fin m, ℓ ≤ k ∧ g ℓ = some a := by
        by_contra hno; push Not at hno
        exact ha_not_Unk (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hno⟩)
      obtain ⟨ℓ, hℓle, hgℓ⟩ := ha_emb
      have hℓlt : ℓ < k := lt_of_le_of_ne hℓle (fun h => by
        have hgk : g k = none := (Finset.mem_filter.mp hk).2
        rw [h, hgk] at hgℓ; cases hgℓ)
      exact ⟨ℓ, hℓlt, a, hgℓ, c, hDac, hc_after⟩
    have hact_max : ∀ k : Fin m, k ∈ F →
        ∃ ℓ : Fin m, ℓ < k ∧
          (∃ a : W, g ℓ = some a ∧ ∃ c : W, D.Adj a c ∧ ∀ j : Fin m, j ≤ k → g j ≠ some c) ∧
          (∀ ℓ' : Fin m, ℓ' < k →
            (∃ a : W, g ℓ' = some a ∧ ∃ c : W, D.Adj a c ∧ ∀ j : Fin m, j ≤ k → g j ≠ some c) →
            ℓ' ≤ ℓ) := by
      intro k hk
      let S := Finset.univ.filter (fun ℓ : Fin m => ℓ < k ∧
        ∃ a : W, g ℓ = some a ∧ ∃ c : W, D.Adj a c ∧ ∀ j : Fin m, j ≤ k → g j ≠ some c)
      obtain ⟨ℓ0, hℓ0lt, hℓ0act⟩ := hex_act k hk
      have hSne : S.Nonempty := ⟨ℓ0, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hℓ0lt, hℓ0act⟩⟩
      let ℓ := S.max' hSne
      have hℓmem := Finset.mem_filter.mp (Finset.max'_mem S hSne)
      exact ⟨ℓ, hℓmem.2.1, hℓmem.2.2, fun ℓ' hℓ'lt hℓ'act =>
        Finset.le_max' S ℓ' (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hℓ'lt, hℓ'act⟩)⟩
    choose aF haF_lt haF_act haF_max using hact_max
    have hI_bound : ∀ (k : Fin m) (hk : k ∈ F),
        (F.filter (fun j : Fin m => aF k hk < j ∧ j ≤ k)).card ≤
        (Lhit.filter (fun j : Fin m => aF k hk < j ∧ j ≤ k)).card := by
      intro k hk
      let ℓ := aF k hk
      obtain ⟨a0, hgℓ, hact0⟩ := haF_act k hk
      let Np := Finset.univ.filter (fun j : Fin m => ℓ < j ∧ j ≤ k ∧ G.Adj (σ ℓ) (σ j))
      let Nm := Finset.univ.filter (fun j : Fin m => ℓ < j ∧ j ≤ k ∧ ¬ G.Adj (σ ℓ) (σ j))
      have hF_sub : F.filter (fun j : Fin m => ℓ < j ∧ j ≤ k) ⊆ Nm := by
        intro j hj
        simp only [F, Nm, Finset.mem_filter, Finset.mem_univ, true_and] at hj ⊢
        refine ⟨hj.2.1, hj.2.2, fun hGℓj => ?_⟩
        obtain ⟨w, hgjw, _⟩ := hActive_cov ℓ k a0 (haF_lt k hk) hgℓ hact0 j hj.2.1 hj.2.2 hGℓj
        rw [hj.1] at hgjw; cases hgjw
      have hM2 := hR ℓ k (haF_lt k hk)
      have hcard_int : (Finset.univ.filter (fun j : Fin m => ℓ < j ∧ j ≤ k)).card = k.val - ℓ.val := by
        have hbij : (Finset.univ.filter (fun j : Fin m => ℓ < j ∧ j ≤ k)).card =
            (Finset.Ioc ℓ.val k.val).card := by
          refine Finset.card_bij (fun j _ => j.val) ?_ ?_ ?_
          · intro j hj; simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj
            exact Finset.mem_Ioc.mpr ⟨hj.1, hj.2⟩
          · intro j1 _ j2 _ h; exact Fin.ext h
          · intro n hn
            have h1 := (Finset.mem_Ioc.mp hn).1
            have h2 := (Finset.mem_Ioc.mp hn).2
            refine ⟨⟨n, by have := k.isLt; omega⟩, ?_, rfl⟩
            simp only [Finset.mem_filter, Finset.mem_univ, true_and]
            exact ⟨by change ℓ.val < n; omega, by change n ≤ k.val; omega⟩
        rw [hbij, Nat.card_Ioc]
      have hsplit : Np.card + Nm.card = k.val - ℓ.val := by
        have h := card_filter_add_card_filter_not_eq
          (Finset.univ.filter (fun j : Fin m => ℓ < j ∧ j ≤ k)) (fun j => G.Adj (σ ℓ) (σ j))
        have heq1 : (Finset.univ.filter (fun j : Fin m => ℓ < j ∧ j ≤ k)).filter (fun j => G.Adj (σ ℓ) (σ j)) = Np := by
          ext j; simp only [Np, Finset.mem_filter, Finset.mem_univ, true_and]; tauto
        have heq2 : (Finset.univ.filter (fun j : Fin m => ℓ < j ∧ j ≤ k)).filter (fun j => ¬ G.Adj (σ ℓ) (σ j)) = Nm := by
          ext j; simp only [Nm, Finset.mem_filter, Finset.mem_univ, true_and]; tauto
        rw [heq1, heq2, hcard_int] at h; exact h
      change k.val - ℓ.val ≤ 2 * Np.card at hM2
      have hNm_le_Np : Nm.card ≤ Np.card := by omega
      have hreach_leaf : ∀ (d : ℕ) (j : Fin m) (w : W),
          (∀ u : W, rank u ≤ d + rank w) → ℓ < j → j ≤ k → g j = some w →
          ∃ jL : Fin m, ℓ < jL ∧ jL ≤ k ∧ ∃ wL ∈ Lout, g jL = some wL ∧ Relation.ReflTransGen D.Adj w wL := by
        intro d
        induction d with
        | zero =>
          intro j w hmax hℓj hjk hgj
          refine ⟨j, hℓj, hjk, w, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun u hu => ?_⟩, hgj, .refl⟩
          have := hrank w u hu; have := hmax u; omega
        | succ d' ih =>
          intro j w hmax hℓj hjk hgj
          by_cases hwL : ∀ u : W, ¬ D.Adj w u
          · exact ⟨j, hℓj, hjk, w, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hwL⟩, hgj, .refl⟩
          · push Not at hwL
            obtain ⟨c, hDwc⟩ := hwL
            have hc_in : ∃ jc : Fin m, jc ≤ k ∧ g jc = some c := by
              by_contra hno; push Not at hno
              have hjlt : j < k := lt_of_le_of_ne hjk (fun heq => by
                have hgk : g k = none := (Finset.mem_filter.mp hk).2
                rw [heq, hgk] at hgj; cases hgj)
              have hle := haF_max k hk j hjlt ⟨w, hgj, c, hDwc, hno⟩
              exact not_lt_of_ge hle hℓj
            obtain ⟨jc, hjck, hgjc⟩ := hc_in
            have hj_lt_jc : j < jc := by
              rcases hpar jc c hgjc with hcr | ⟨i1, _, hi1jc, p1, hgi1, hDp1c, _⟩
              · exact absurd hDwc ((hroot c).mpr hcr w)
              · have hp_eq : p1 = w := hInDeg c p1 w hDp1c hDwc
                subst hp_eq
                have hi1_eq : i1 = j := hinj i1 j p1 hgi1 hgj
                exact hi1_eq ▸ hi1jc
            obtain ⟨jL, hℓjL, hjLk, wL, hwLL, hgjL, hpath⟩ := ih jc c
              (fun u => by have := hrank w c hDwc; have := hmax u; omega)
              (lt_trans hℓj hj_lt_jc) hjck hgjc
            exact ⟨jL, hℓjL, hjLk, wL, hwLL, hgjL, .head hDwc hpath⟩
      have hex_max_rank : ∃ M : ℕ, ∀ u : W, rank u ≤ M := by
        obtain ⟨u, _, humax⟩ := Finset.exists_max_image (Finset.univ : Finset W) rank ⟨r, Finset.mem_univ _⟩
        exact ⟨rank u, fun v => humax v (Finset.mem_univ _)⟩
      obtain ⟨M, hM⟩ := hex_max_rank
      have hNp_map : ∀ j : Fin m, j ∈ Np →
          ∃ jL : Fin m, jL ∈ Lhit.filter (fun x : Fin m => ℓ < x ∧ x ≤ k) ∧
            ∃ w wL : W, g j = some w ∧ g jL = some wL ∧ Relation.ReflTransGen D.Adj w wL := by
        intro j hj
        have hj' := Finset.mem_filter.mp hj
        obtain ⟨w, hgjw, _⟩ := hActive_cov ℓ k a0 (haF_lt k hk) hgℓ hact0 j hj'.2.1 hj'.2.2.1 hj'.2.2.2
        obtain ⟨jL, hℓjL, hjLk, wL, hwLL, hgjL, hpath⟩ :=
          hreach_leaf M j w (fun u => by have := hM u; omega) hj'.2.1 hj'.2.2.1 hgjw
        exact ⟨jL, Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, wL, hwLL, hgjL⟩,
          hℓjL, hjLk⟩, w, wL, hgjw, hgjL, hpath⟩
      choose phiL hphiL_mem hphiL_rel using hNp_map
      have hNp_le_L : Np.card ≤ (Lhit.filter (fun j : Fin m => ℓ < j ∧ j ≤ k)).card := by
        refine Finset.card_le_card_of_injOn (fun j => if hj : j ∈ Np then phiL j hj else j) ?_ ?_
        · intro j hj
          have hj' : j ∈ Np := hj
          dsimp only; rw [dif_pos hj']
          exact Finset.mem_coe.mpr (hphiL_mem j hj')
        · intro j1 hj1 j2 hj2 hEq
          have hj1' : j1 ∈ Np := hj1
          have hj2' : j2 ∈ Np := hj2
          dsimp only at hEq; rw [dif_pos hj1', dif_pos hj2'] at hEq
          obtain ⟨w1, wL1, hgw1, hgwL1, hp1⟩ := hphiL_rel j1 hj1'
          obtain ⟨w2, wL2, hgw2, hgwL2, hp2⟩ := hphiL_rel j2 hj2'
          rw [hEq] at hgwL1
          have hwL_eq : wL1 = wL2 := Option.some.inj (hgwL1.symm.trans hgwL2)
          subst hwL_eq
          have hno_anc : ∀ (ja jb : Fin m) (hja : ja ∈ Np) (hjb : jb ∈ Np) (wa wb : W),
              g ja = some wa → g jb = some wb → wa ≠ wb → ¬ Relation.ReflTransGen D.Adj wa wb := by
            intro ja jb hja hjb wa wb hgwa hgwb hne hpath
            have hjb' := Finset.mem_filter.mp hjb
            obtain ⟨wb', hgwb', hpar_b⟩ :=
              hActive_cov ℓ k a0 (haF_lt k hk) hgℓ hact0 jb hjb'.2.1 hjb'.2.2.1 hjb'.2.2.2
            have hwb_eq : wb' = wb := Option.some.inj (hgwb'.symm.trans hgwb)
            subst hwb_eq
            cases hpath with
            | refl => exact hne rfl
            | tail hwa_u hu_wb =>
              rename_i u
              rcases hpar_b with hwbr | ⟨i', hi'ℓ, _, p', hgi', hDp'⟩
              · exact ((hroot wb').mpr hwbr) u hu_wb
              · have hp'_eq : p' = u := hInDeg wb' p' u hDp' hu_wb
                subst hp'_eq
                have hanc_le : ∀ (x y : W), Relation.ReflTransGen D.Adj x y →
                    ∀ (ix iy : Fin m), g ix = some x → g iy = some y → ix ≤ iy := by
                  intro x y hxy
                  induction hxy with
                  | refl => intro ix iy hx hy; exact (hinj ix iy x hx hy).le
                  | @tail z1 z2 _ hstep ihxy =>
                    intro ix iz2 hx hz2
                    rcases hpar iz2 z2 hz2 with hz2r | ⟨iz1, _, hlt12, pz, hgiz1, hDpz, _⟩
                    · exact absurd hstep ((hroot z2).mpr hz2r z1)
                    · have hpz : pz = z1 := hInDeg z2 pz z1 hDpz hstep
                      subst hpz
                      exact le_trans (ihxy ix iz1 hx hgiz1) hlt12.le
                have hja_le : ja ≤ i' := hanc_le wa p' hwa_u ja i' hgwa hgi'
                have hja_gt : ℓ < ja := (Finset.mem_filter.mp hja).2.1
                exact not_lt_of_ge (le_trans hja_le hi'ℓ) hja_gt
          rcases branching_ancestors_comparable hInDeg hp1 hp2 with h12 | h21
          · by_cases hw12 : w1 = w2
            · exact hinj j1 j2 w1 hgw1 (hw12 ▸ hgw2)
            · exact absurd h12 (hno_anc j1 j2 hj1' hj2' w1 w2 hgw1 hgw2 hw12)
          · by_cases hw21 : w2 = w1
            · exact hinj j1 j2 w1 hgw1 (hw21.symm ▸ hgw2)
            · exact absurd h21 (hno_anc j2 j1 hj2' hj1' w2 w1 hgw2 hgw1 hw21)
      have hF_le_Nm := Finset.card_le_card hF_sub
      change (F.filter (fun j : Fin m => ℓ < j ∧ j ≤ k)).card ≤
        (Lhit.filter (fun j : Fin m => ℓ < j ∧ j ≤ k)).card
      omega
    have hF_le_Lhit : ∀ (b : ℕ),
        (F.filter (fun j : Fin m => j.val < b)).card ≤
        (Lhit.filter (fun j : Fin m => j.val < b)).card := by
      intro b
      induction b using Nat.strong_induction_on with
      | h b ih =>
        by_cases hne : (F.filter (fun j : Fin m => j.val < b)).Nonempty
        · let k := (F.filter (fun j : Fin m => j.val < b)).max' hne
          have hk_mem := Finset.mem_filter.mp (Finset.max'_mem _ hne)
          have hkF : k ∈ F := hk_mem.1
          have hkb : k.val < b := hk_mem.2
          let ℓ := aF k hkF
          have hℓk : ℓ < k := haF_lt k hkF
          have hih := ih (ℓ.val + 1) (by have : ℓ.val < k.val := hℓk; omega)
          have hIb := hI_bound k hkF
          have hF_split : F.filter (fun j : Fin m => j.val < b) ⊆
              F.filter (fun j : Fin m => j.val < ℓ.val + 1) ∪
              F.filter (fun j : Fin m => ℓ < j ∧ j ≤ k) := by
            intro j hj
            have hj' := Finset.mem_filter.mp hj
            have hjk : j ≤ k := Finset.le_max' _ j hj
            by_cases hjℓ : j.val < ℓ.val + 1
            · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hj'.1, hjℓ⟩)
            · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hj'.1, by change ℓ.val < j.val; omega, hjk⟩)
          have hL_sub : Lhit.filter (fun j : Fin m => j.val < ℓ.val + 1) ∪
              Lhit.filter (fun j : Fin m => ℓ < j ∧ j ≤ k) ⊆
              Lhit.filter (fun j : Fin m => j.val < b) := by
            intro j hj
            rcases Finset.mem_union.mp hj with h1 | h2
            · have h1' := Finset.mem_filter.mp h1
              have : ℓ.val < k.val := hℓk
              exact Finset.mem_filter.mpr ⟨h1'.1, by omega⟩
            · have h2' := Finset.mem_filter.mp h2
              have : j.val ≤ k.val := h2'.2.2
              exact Finset.mem_filter.mpr ⟨h2'.1, by omega⟩
          have hL_disj : Disjoint (Lhit.filter (fun j : Fin m => j.val < ℓ.val + 1))
              (Lhit.filter (fun j : Fin m => ℓ < j ∧ j ≤ k)) :=
            Finset.disjoint_left.mpr (fun j h1 h2 => by
              have h1' := (Finset.mem_filter.mp h1).2
              have h2' : ℓ.val < j.val := (Finset.mem_filter.mp h2).2.1
              omega)
          have h1 := Finset.card_le_card hF_split
          have h2 := Finset.card_union_le (F.filter (fun j : Fin m => j.val < ℓ.val + 1))
            (F.filter (fun j : Fin m => ℓ < j ∧ j ≤ k))
          have h3 := Finset.card_le_card hL_sub
          rw [Finset.card_union_of_disjoint hL_disj] at h3
          change (F.filter (fun j : Fin m => ℓ < j ∧ j ≤ k)).card ≤
            (Lhit.filter (fun j : Fin m => ℓ < j ∧ j ≤ k)).card at hIb
          omega
        · rw [Finset.not_nonempty_iff_eq_empty.mp hne, Finset.card_empty]; exact Nat.zero_le _
    have hF_all := hF_le_Lhit m
    have hF_eq : F.filter (fun j : Fin m => j.val < m) = F := by
      ext j; simp only [Finset.mem_filter, and_iff_left_iff_imp]; intro _; exact j.isLt
    have hL_eq : Lhit.filter (fun j : Fin m => j.val < m) = Lhit := by
      ext j; simp only [Finset.mem_filter, and_iff_left_iff_imp]; intro _; exact j.isLt
    rw [hF_eq, hL_eq] at hF_all
    obtain ⟨u0, hu0⟩ := hnot_all
    have hHit_lt : Hit.card + 1 ≤ Fintype.card W := by
      have hle : Hit.card ≤ (Finset.univ.erase u0).card := by
        refine Finset.card_le_card_of_injOn (fun j => (g j).getD u0) ?_ ?_
        · intro j hj
          dsimp only
          have hsome := (Finset.mem_filter.mp hj).2
          cases hgj : g j with
          | none => simp [hgj] at hsome
          | some w =>
            dsimp only [Option.getD]
            exact Finset.mem_coe.mpr (Finset.mem_erase.mpr ⟨fun heq => hu0 j (heq ▸ hgj), Finset.mem_univ _⟩)
        · intro j1 hj1 j2 hj2 hEq
          dsimp only at hEq
          have hs1 := (Finset.mem_filter.mp hj1).2
          have hs2 := (Finset.mem_filter.mp hj2).2
          cases hgj1 : g j1 with
          | none => simp [hgj1] at hs1
          | some w1 =>
            cases hgj2 : g j2 with
            | none => simp [hgj2] at hs2
            | some w2 =>
              simp only [hgj1, hgj2, Option.getD_some] at hEq
              exact hinj j1 j2 w1 hgj1 (hEq.symm ▸ hgj2)
      rw [Finset.card_erase_of_mem (Finset.mem_univ u0), Finset.card_univ] at hle
      omega
    have hHit_F : Hit.card + F.card = m := by
      have h := card_filter_add_card_filter_not_eq (Finset.univ : Finset (Fin m)) (fun j => (g j).isSome)
      have heq : (Finset.univ : Finset (Fin m)).filter (fun j => ¬ (g j).isSome) = F := by
        ext j; simp only [F, Finset.mem_filter, Finset.mem_univ, true_and, Option.not_isSome_iff_eq_none]
      rw [heq, Finset.card_univ, Fintype.card_fin] at h; exact h
    change Fintype.card W + Lout.card ≤ m + 1 at hm
    omega
  choose f hf using hall_emb
  refine ⟨f, fun u v h => Option.some.inj ((hf u).symm.trans (h ▸ hf v)), ?_, ?_, ?_⟩
  · intro _; exact hinj (f r) ⟨0, hm_pos⟩ r (hf r) hroot0
  · intro u v hDuv
    rcases hpar (f v) v (hf v) with hvr | ⟨i, _, _, p, hgi, hDpv, hGiv⟩
    · exact absurd hDuv ((hroot v).mpr hvr u)
    · have hpu : p = u := hInDeg v p u hDpv hDuv
      subst hpu
      have hif : i = f p := hinj i (f p) p hgi (hf p)
      exact hif ▸ hGiv
  · intro a
    rcases hproc (f a) (f a).isLt a (hf a) with ⟨S, hSc, _, hS_or, _⟩ | ⟨⟨c, _, hc_un⟩, _⟩
    · refine ⟨S, hSc, fun c hc => ?_⟩
      exact hinj (f c) _ c (hf c) (hS_or c hc)
    · exact absurd (hf c) (hc_un (f c))

lemma tree_exists_unique_parent {W : Type*} [Fintype W] [DecidableEq W]
    {T : SimpleGraph W} (hT : T.IsTree) (r w : W) (hwr : w ≠ r) :
    ∃! p : W, T.Adj p w ∧ T.dist r p < T.dist r w := by
  classical
  have hex : ∃ p : W, T.Adj p w ∧ T.dist r p < T.dist r w := by
    obtain ⟨pwalk, _, hp_len⟩ := (hT.connected r w).exists_path_of_dist
    have hpos : 0 < T.dist r w := by
      by_contra h0
      have hdist0 : T.dist r w = 0 := by omega
      have hrw : r = w := (SimpleGraph.dist_eq_zero_iff_eq_or_not_reachable.mp hdist0).resolve_right
        (not_not.mpr (hT.connected r w))
      exact hwr hrw.symm
    have hrev_len : pwalk.reverse.length = T.dist r w := by simpa using hp_len
    generalize hq : pwalk.reverse = q at hrev_len
    cases q with
    | nil => simp only [SimpleGraph.dist_self] at hpos; omega
    | @cons _ p _ hTwp q' =>
      have hTpw : T.Adj p w := hTwp.symm
      have hqlen : q'.length + 1 = T.dist r w := by simp at hrev_len; omega
      have hle : T.dist r p ≤ q'.length := by
        have := SimpleGraph.dist_le q'.reverse; simpa using this
      exact ⟨p, hTpw, by omega⟩
  obtain ⟨p, hTpw, hdist_p⟩ := hex
  refine ⟨p, ⟨hTpw, hdist_p⟩, fun p' ⟨hTp'w, hdist_p'⟩ => ?_⟩
  
  obtain ⟨q1, hq1p, hq1len⟩ := (hT.connected r p).exists_path_of_dist
  obtain ⟨q2, hq2p, hq2len⟩ := (hT.connected r p').exists_path_of_dist
  have hw_not_q1 : w ∉ q1.support := fun hw => by
    have hle : T.dist r w ≤ (q1.takeUntil w hw).length := SimpleGraph.dist_le _
    have hlt : (q1.takeUntil w hw).length ≤ q1.length := SimpleGraph.Walk.length_takeUntil_le_length q1 hw
    omega
  have hw_not_q2 : w ∉ q2.support := fun hw => by
    have hle : T.dist r w ≤ (q2.takeUntil w hw).length := SimpleGraph.dist_le _
    have hlt : (q2.takeUntil w hw).length ≤ q2.length := SimpleGraph.Walk.length_takeUntil_le_length q2 hw
    omega
  let w1 : T.Walk w r := SimpleGraph.Walk.cons hTpw.symm q1.reverse
  let w2 : T.Walk w r := SimpleGraph.Walk.cons hTp'w.symm q2.reverse
  have hw1p : w1.IsPath := SimpleGraph.Walk.IsPath.cons hq1p.reverse (by simpa using hw_not_q1)
  have hw2p : w2.IsPath := SimpleGraph.Walk.IsPath.cons hq2p.reverse (by simpa using hw_not_q2)
  have heq : w1 = w2 := congrArg Subtype.val ((hT.isAcyclic.subsingleton_path w r).elim ⟨w1, hw1p⟩ ⟨w2, hw2p⟩)
  
  have hsnd := congrArg (fun q : T.Walk w r => q.support[1]?) heq
  simp only [w1, w2, SimpleGraph.Walk.support_cons, List.getElem?_cons_succ] at hsnd
  have h1 : q1.reverse.support[0]? = some p := by
    cases hq : q1.reverse <;> simp [SimpleGraph.Walk.support_nil, SimpleGraph.Walk.support_cons]
  have h2 : q2.reverse.support[0]? = some p' := by
    cases hq : q2.reverse <;> simp [SimpleGraph.Walk.support_nil, SimpleGraph.Walk.support_cons]
  rw [h1, h2] at hsnd
  exact (Option.some.inj hsnd).symm

lemma finset_partition_by_sizes {ι α : Type*} [DecidableEq ι] [DecidableEq α]
    (I : Finset ι) (sz : ι → ℕ) :
    ∀ (S : Finset α), (∑ i ∈ I, sz i) = S.card →
      ∃ P : ι → Finset α,
        (∀ i ∈ I, P i ⊆ S) ∧
        (∀ i ∈ I, (P i).card = sz i) ∧
        (∀ i ∈ I, ∀ j ∈ I, i ≠ j → Disjoint (P i) (P j)) ∧
        (∀ x ∈ S, ∃ i ∈ I, x ∈ P i) := by
  classical
  induction I using Finset.induction with
  | empty =>
    intro S hS
    simp only [Finset.sum_empty] at hS
    have hSe : S = ∅ := Finset.card_eq_zero.mp hS.symm
    exact ⟨fun _ => ∅, fun _ h => absurd h (Finset.notMem_empty _),
      fun _ h => absurd h (Finset.notMem_empty _),
      fun _ h => absurd h (Finset.notMem_empty _),
      fun x hx => absurd (hSe ▸ hx) (Finset.notMem_empty x)⟩
  | @insert a I' ha ih =>
    intro S hS
    rw [Finset.sum_insert ha] at hS
    obtain ⟨Pa, hPasub, hPacard⟩ := Finset.exists_subset_card_eq (by omega : sz a ≤ S.card)
    have hS'card : (∑ i ∈ I', sz i) = (S \ Pa).card := by
      rw [Finset.card_sdiff, Finset.inter_eq_left.mpr hPasub]; omega
    obtain ⟨P', hP'sub, hP'card, hP'disj, hP'cov⟩ := ih (S \ Pa) hS'card
    let P : ι → Finset α := fun i => if i = a then Pa else P' i
    refine ⟨P, ?_, ?_, ?_, ?_⟩
    · intro i hi
      rcases Finset.mem_insert.mp hi with rfl | hi'
      · simp only [P, ↓reduceIte]; exact hPasub
      · have hne : i ≠ a := fun h => ha (h ▸ hi')
        simp only [P, hne, ↓reduceIte]
        exact fun x hx => (Finset.mem_sdiff.mp (hP'sub i hi' hx)).1
    · intro i hi
      rcases Finset.mem_insert.mp hi with rfl | hi'
      · simp only [P, ↓reduceIte]; exact hPacard
      · have hne : i ≠ a := fun h => ha (h ▸ hi')
        simp only [P, hne, ↓reduceIte]; exact hP'card i hi'
    · intro i hi j hj hij
      rcases Finset.mem_insert.mp hi with rfl | hi' <;>
      rcases Finset.mem_insert.mp hj with rfl | hj'
      · exact absurd rfl hij
      · have hne : j ≠ i := fun h => ha (h ▸ hj')
        simp only [P, ↓reduceIte, hne]
        exact Finset.disjoint_left.mpr (fun x hxa hxj => (Finset.mem_sdiff.mp (hP'sub j hj' hxj)).2 hxa)
      · have hne : i ≠ j := fun h => ha (h ▸ hi')
        simp only [P, ↓reduceIte, hne]
        exact Finset.disjoint_right.mpr (fun x hxa hxi => (Finset.mem_sdiff.mp (hP'sub i hi' hxi)).2 hxa)
      · have hni : i ≠ a := fun h => ha (h ▸ hi')
        have hnj : j ≠ a := fun h => ha (h ▸ hj')
        simp only [P, hni, hnj, ↓reduceIte]
        exact hP'disj i hi' j hj' hij
    · intro x hx
      by_cases hxa : x ∈ Pa
      · exact ⟨a, Finset.mem_insert_self a I', by simp only [P, ↓reduceIte]; exact hxa⟩
      · obtain ⟨i, hi', hxi⟩ := hP'cov x (Finset.mem_sdiff.mpr ⟨hx, hxa⟩)
        have hni : i ≠ a := fun h => ha (h ▸ hi')
        exact ⟨i, Finset.mem_insert_of_mem hi', by simp only [P, hni, ↓reduceIte]; exact hxi⟩

lemma exists_step_of_reflTransGen_step {α : Type*} {R : α → α → Prop} {a b c : α}
    (hab : R a b) (hbc : Relation.ReflTransGen R b c) : ∃ x, R x c := by
  induction hbc with
  | refl => exact ⟨a, hab⟩
  | tail _ hlast _ => exact ⟨_, hlast⟩

section Stage2
open Classical

lemma down_forest_structure {W : Type*} [Fintype W] [DecidableEq W]
    {T : SimpleGraph W} (hT : T.IsTree) {D : Digraph W} [DecidableRel D.Adj]
    (hO : D.IsOrientation T) (r : W) :
    let DownAdj : W → W → Prop := fun x y => D.Adj x y ∧ T.dist r y < T.dist r x
    let DownRoots : Finset W := Finset.univ.filter (fun c : W =>
      (∃ x : W, DownAdj x c) ∧ (∀ p : W, ¬ DownAdj c p))
    let compDown : W → Finset W := fun c =>
      Finset.univ.filter (fun w : W => Relation.ReflTransGen DownAdj w c)
    
    (∀ x y1 y2 : W, DownAdj x y1 → DownAdj x y2 → y1 = y2) ∧
    
    (∀ x y : W, Relation.ReflTransGen DownAdj x y → T.dist r y ≤ T.dist r x ∧ (T.dist r y = T.dist r x → x = y)) ∧
    
    (∀ w : W, ∃! c : W, Relation.ReflTransGen DownAdj w c ∧ ∀ p : W, ¬ DownAdj c p) ∧
    
    (∀ c1 ∈ DownRoots, ∀ c2 ∈ DownRoots, c1 ≠ c2 → Disjoint (compDown c1) (compDown c2)) ∧
    
    (∀ c ∈ DownRoots, ∀ x ∈ compDown c, ∀ y ∈ compDown c, D.Adj x y → DownAdj x y) := by
  intro DownAdj DownRoots compDown
  have huniq_down : ∀ x y1 y2 : W, DownAdj x y1 → DownAdj x y2 → y1 = y2 := by
    intro x y1 y2 h1 h2
    have hxr : x ≠ r := fun h => by subst h; have := h1.2; simp only [SimpleGraph.dist_self] at this; omega
    obtain ⟨p, _, hpu⟩ := tree_exists_unique_parent hT r x hxr
    exact (hpu y1 ⟨(hO.1 x y1 h1.1).symm, h1.2⟩).trans (hpu y2 ⟨(hO.1 x y2 h2.1).symm, h2.2⟩).symm
  have hdist_le : ∀ x y : W, Relation.ReflTransGen DownAdj x y →
      T.dist r y ≤ T.dist r x ∧ (T.dist r y = T.dist r x → x = y) := by
    intro x y hxy
    induction hxy with
    | refl => exact ⟨le_refl _, fun _ => rfl⟩
    | @tail b c hxb hbc ih =>
      have hlt : T.dist r c < T.dist r b := hbc.2
      exact ⟨by omega, fun heq => by omega⟩
  have htop : ∀ w : W, ∃! c : W, Relation.ReflTransGen DownAdj w c ∧ ∀ p : W, ¬ DownAdj c p := by
    intro w
    have hex : ∀ d : ℕ, ∀ x : W, T.dist r x = d →
        ∃ c : W, Relation.ReflTransGen DownAdj x c ∧ ∀ p : W, ¬ DownAdj c p := by
      intro d
      induction d using Nat.strong_induction_on with
      | h d ih =>
        intro x hxd
        by_cases hstep : ∃ p : W, DownAdj x p
        · obtain ⟨p, hxp⟩ := hstep
          obtain ⟨c, hpc, hcn⟩ := ih (T.dist r p) (by omega) p rfl
          exact ⟨c, .head hxp hpc, hcn⟩
        · push Not at hstep
          exact ⟨x, .refl, hstep⟩
    obtain ⟨c, hwc, hcn⟩ := hex (T.dist r w) w rfl
    refine ⟨c, ⟨hwc, hcn⟩, fun c' ⟨hwc', hc'n⟩ => ?_⟩
    
    have hcomp : ∀ (a b1 b2 : W), Relation.ReflTransGen DownAdj a b1 → Relation.ReflTransGen DownAdj a b2 →
        Relation.ReflTransGen DownAdj b1 b2 ∨ Relation.ReflTransGen DownAdj b2 b1 := by
      intro a b1 b2 h1 h2
      induction h1 using Relation.ReflTransGen.head_induction_on with
      | refl => exact Or.inl h2
      | @head x y hxy _ ih =>
        rcases Relation.ReflTransGen.cases_head h2 with rfl | ⟨x', hxx', hx'b2⟩
        · exact Or.inr (.head hxy ‹_›)
        · have hyx' : y = x' := huniq_down x y x' hxy hxx'
          subst hyx'
          exact ih hx'b2
    rcases hcomp w c c' hwc hwc' with h12 | h21
    · rcases Relation.ReflTransGen.cases_head h12 with rfl | ⟨_, hstep, _⟩
      · rfl
      · exact absurd hstep (hcn _)
    · rcases Relation.ReflTransGen.cases_head h21 with rfl | ⟨_, hstep, _⟩
      · rfl
      · exact absurd hstep (hc'n _)
  have hdisj : ∀ c1 ∈ DownRoots, ∀ c2 ∈ DownRoots, c1 ≠ c2 → Disjoint (compDown c1) (compDown c2) := by
    intro c1 hc1 c2 hc2 hne
    refine Finset.disjoint_left.mpr (fun w hw1 hw2 => ?_)
    have h1 := (Finset.mem_filter.mp hw1).2
    have h2 := (Finset.mem_filter.mp hw2).2
    have hc1n := (Finset.mem_filter.mp hc1).2.2
    have hc2n := (Finset.mem_filter.mp hc2).2.2
    obtain ⟨c0, _, hc0u⟩ := htop w
    exact hne ((hc0u c1 ⟨h1, hc1n⟩).trans (hc0u c2 ⟨h2, hc2n⟩).symm)
  have hclosed : ∀ c ∈ DownRoots, ∀ x ∈ compDown c, ∀ y ∈ compDown c, D.Adj x y → DownAdj x y := by
    intro c _ x hx y hy hDxy
    have hTxy : T.Adj x y := hO.1 x y hDxy
    rcases hT.dist_eq_dist_add_one_of_adj r hTxy with h1 | h2
    · exact ⟨hDxy, by omega⟩
    · exfalso
      have hx_path : Relation.ReflTransGen DownAdj x c := (Finset.mem_filter.mp hx).2
      have hy_path : Relation.ReflTransGen DownAdj y c := (Finset.mem_filter.mp hy).2
      rcases Relation.ReflTransGen.cases_head hy_path with rfl | ⟨z, hyz, _⟩
      · have := (hdist_le x _ hx_path).1; omega
      · have hyr : y ≠ r := fun h => by subst h; simp only [SimpleGraph.dist_self] at h2; omega
        obtain ⟨p, _, hpu⟩ := tree_exists_unique_parent hT r y hyr
        have hz_eq : z = p := hpu z ⟨(hO.1 y z hyz.1).symm, hyz.2⟩
        have hx_eq : x = p := hpu x ⟨hTxy, by omega⟩
        rw [hx_eq, ← hz_eq] at hDxy
        exact not_adj_rev_of_isOrientation hO hyz.1 hDxy
  exact ⟨huniq_down, hdist_le, htop, hdisj, hclosed⟩

lemma dross_havet_rooted_source {n : ℕ} (hn : 2 ≤ n)
    {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (hW : Fintype.card W = n) {T : SimpleGraph W} (hT : T.IsTree) (hO : D.IsOrientation T)
    (r : W) (hr_src : ∀ x : W, ¬ D.Adj x r)
    {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj]
    (hG : G.IsTournament)
    (hm : n + (Finset.univ.filter (fun w : W =>
        (Finset.univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card = 1)).card +
      (∑ c ∈ Finset.univ.filter (fun c : W =>
          (∃ x : W, D.Adj x c ∧ T.dist r c < T.dist r x) ∧
          (∀ p : W, ¬ (D.Adj c p ∧ T.dist r p < T.dist r c))),
        ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r y < T.dist r x) w c)).card +
         ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r y < T.dist r x) w c)).filter
           (fun w => ∀ x : W, ¬ (D.Adj x w ∧ T.dist r w < T.dist r x))).card - 2)) ≤
      Fintype.card V + 1) :
    Embeds D G := by
  let DownAdj : W → W → Prop := fun x y => D.Adj x y ∧ T.dist r y < T.dist r x
  let UpAdj : W → W → Prop := fun x y => D.Adj x y ∧ T.dist r x < T.dist r y
  let DownRoots : Finset W := Finset.univ.filter (fun c : W =>
    (∃ x : W, DownAdj x c) ∧ (∀ p : W, ¬ DownAdj c p))
  let compDown : W → Finset W := fun c =>
    Finset.univ.filter (fun w : W => Relation.ReflTransGen DownAdj w c)
  let inLeavesDown : W → Finset W := fun c =>
    (compDown c).filter (fun w => ∀ x : W, ¬ DownAdj x w)
  obtain ⟨huniq_down, hdist_le, htop, hdisj_comp, hclosed_comp⟩ := down_forest_structure hT hO r
  
  have hc_ne_r : ∀ c ∈ DownRoots, c ≠ r := by
    intro c hc hcr; subst hcr
    obtain ⟨x, hx⟩ := (Finset.mem_filter.mp hc).2.1
    exact hr_src x hx.1
  have hup_uniq : ∀ v u1 u2 : W, UpAdj u1 v → UpAdj u2 v → u1 = u2 := by
    intro v u1 u2 h1 h2
    have hvr : v ≠ r := fun h => by subst h; have := h1.2; simp only [SimpleGraph.dist_self] at this; omega
    obtain ⟨p, _, hpu⟩ := tree_exists_unique_parent hT r v hvr
    exact (hpu u1 ⟨hO.1 u1 v h1.1, h1.2⟩).trans (hpu u2 ⟨hO.1 u2 v h2.1, h2.2⟩).symm
  have hc_up_par : ∀ c ∈ DownRoots, ∃! f : W, UpAdj f c := by
    intro c hc
    obtain ⟨f, ⟨hTfc, hdist_fc⟩, hfu⟩ := tree_exists_unique_parent hT r c (hc_ne_r c hc)
    have hDfc : D.Adj f c := by
      rcases adj_or_rev_of_isOrientation hO hTfc with h | h
      · exact h
      · exact absurd ⟨h, hdist_fc⟩ ((Finset.mem_filter.mp hc).2.2 f)
    exact ⟨f, ⟨hDfc, hdist_fc⟩, fun f' hf' => hfu f' ⟨hO.1 f' c hf'.1, hf'.2⟩⟩
  
  have hc_sizes : ∀ c ∈ DownRoots,
      2 ≤ (compDown c).card ∧ 1 ≤ (inLeavesDown c).card ∧ (inLeavesDown c).card < (compDown c).card := by
    intro c hc
    obtain ⟨x0, hx0⟩ := (Finset.mem_filter.mp hc).2.1
    have hc_mem : c ∈ compDown c := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .refl⟩
    have hx0_mem : x0 ∈ compDown c := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .single hx0⟩
    have hx0_ne : x0 ≠ c := fun h => by subst h; exact lt_irrefl _ hx0.2
    have hcard_ge2 : 2 ≤ (compDown c).card := by
      have hsub : ({x0, c} : Finset W) ⊆ compDown c := by
        intro w hw; simp only [Finset.mem_insert, Finset.mem_singleton] at hw
        rcases hw with rfl | rfl <;> assumption
      have := Finset.card_le_card hsub; rw [Finset.card_pair hx0_ne] at this; exact this
    obtain ⟨wmax, hwmax_mem, hwmax⟩ := Finset.exists_max_image (compDown c) (T.dist r) ⟨c, hc_mem⟩
    have h1 : 1 ≤ (inLeavesDown c).card := by
      refine Finset.one_le_card.mpr ⟨wmax, Finset.mem_filter.mpr ⟨hwmax_mem, fun y hy => ?_⟩⟩
      have hy_mem : y ∈ compDown c :=
        Finset.mem_filter.mpr ⟨Finset.mem_univ _, .head hy (Finset.mem_filter.mp hwmax_mem).2⟩
      have := hwmax y hy_mem; have := hy.2; omega
    have hlt : (inLeavesDown c).card < (compDown c).card := by
      have hsub : inLeavesDown c ⊆ (compDown c).erase c := by
        intro w hw; have hw' := Finset.mem_filter.mp hw
        refine Finset.mem_erase.mpr ⟨fun hwc => hw'.2 x0 (hwc ▸ hx0), hw'.1⟩
      have := Finset.card_le_card hsub
      rw [Finset.card_erase_of_mem hc_mem] at this; omega
    exact ⟨hcard_ge2, h1, hlt⟩
  
  let W' := W ⊕ Σ (c : ↥DownRoots), Fin ((inLeavesDown c.1).card - 1)
  let inAnyComp : W → Prop := fun w => ∃ c ∈ DownRoots, w ∈ compDown c
  have hcomp_uniq : ∀ w c1 c2, c1 ∈ DownRoots → w ∈ compDown c1 → c2 ∈ DownRoots → w ∈ compDown c2 → c1 = c2 := by
    intro w c1 c2 hc1 hw1 hc2 hw2
    by_contra hne
    exact Finset.disjoint_left.mp (hdisj_comp c1 hc1 c2 hc2 hne) hw1 hw2
  let D' : Digraph W' := ⟨fun a b =>
    match a, b with
    | Sum.inl u, Sum.inl v =>
        (¬ inAnyComp v ∧ UpAdj u v) ∨ (∃ c ∈ DownRoots, v ∈ compDown c ∧ UpAdj u c)
    | Sum.inl u, Sum.inr ⟨c, _⟩ => UpAdj u c.1
    | Sum.inr _, _ => False⟩
  
  let rk' : W' → ℕ := fun a => match a with
    | Sum.inl w => T.dist r w
    | Sum.inr ⟨c, _⟩ => T.dist r c.1
  have hRank' : ∀ a b : W', D'.Adj a b → rk' a < rk' b := by
    intro a b hab
    cases a with
    | inr p => exact False.elim hab
    | inl u =>
      cases b with
      | inr p => exact hab.2
      | inl v =>
        rcases hab with ⟨_, huv⟩ | ⟨c, _, hvc, huc⟩
        · exact huv.2
        · have hle := (hdist_le v c (Finset.mem_filter.mp hvc).2).1
          have hlt := huc.2; dsimp only [rk']; omega
  have hInDeg' : ∀ b a1 a2 : W', D'.Adj a1 b → D'.Adj a2 b → a1 = a2 := by
    intro b a1 a2 h1 h2
    cases a1 with
    | inr _ => exact False.elim h1
    | inl u1 =>
      cases a2 with
      | inr _ => exact False.elim h2
      | inl u2 =>
        congr 1
        cases b with
        | inr p => exact hup_uniq p.1.1 u1 u2 h1 h2
        | inl v =>
          rcases h1 with ⟨hno, huv1⟩ | ⟨c1, hc1, hvc1, huc1⟩ <;>
          rcases h2 with ⟨hno2, huv2⟩ | ⟨c2, hc2, hvc2, huc2⟩
          · exact hup_uniq v u1 u2 huv1 huv2
          · exact absurd ⟨c2, hc2, hvc2⟩ hno
          · exact absurd ⟨c1, hc1, hvc1⟩ hno2
          · have hc_eq := hcomp_uniq v c1 c2 hc1 hvc1 hc2 hvc2
            subst hc_eq; exact hup_uniq c1 u1 u2 huc1 huc2
  have hroot' : ∀ b : W', (∀ a : W', ¬ D'.Adj a b) ↔ b = Sum.inl r := by
    intro b
    constructor
    · intro hno
      cases b with
      | inr p =>
        obtain ⟨f, hfc, _⟩ := hc_up_par p.1.1 p.1.2
        exact absurd hfc (hno (Sum.inl f))
      | inl v =>
        by_contra hvr
        have hvr' : v ≠ r := fun h => hvr (congrArg Sum.inl h)
        by_cases hcomp : inAnyComp v
        · obtain ⟨c, hc, hvc⟩ := hcomp
          obtain ⟨f, hfc, _⟩ := hc_up_par c hc
          exact hno (Sum.inl f) (Or.inr ⟨c, hc, hvc, hfc⟩)
        · obtain ⟨p, ⟨hTpv, hdist_pv⟩, _⟩ := tree_exists_unique_parent hT r v hvr'
          rcases adj_or_rev_of_isOrientation hO hTpv with hDpv | hDvp
          · exact hno (Sum.inl p) (Or.inl ⟨hcomp, hDpv, hdist_pv⟩)
          · 
            obtain ⟨c, ⟨hvc, hcn⟩, _⟩ := htop v
            have hc_has_in : ∃ x : W, DownAdj x c := by
              cases hvc using Relation.ReflTransGen.head_induction_on with
              | refl => exact absurd ⟨hDvp, hdist_pv⟩ (hcn p)
              | head hstep hrest => exact exists_step_of_reflTransGen_step hstep hrest
            have hcDR : c ∈ DownRoots := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc_has_in, hcn⟩
            exact hcomp ⟨c, hcDR, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hvc⟩⟩
    · rintro rfl a ha
      cases a with
      | inr _ => exact ha
      | inl u =>
        rcases ha with ⟨_, hur⟩ | ⟨c, hc, hrc, _⟩
        · exact hr_src u hur.1
        · have hle := (hdist_le r c (Finset.mem_filter.mp hrc).2)
          have hrr0 : T.dist r r = 0 := SimpleGraph.dist_self
          have hcr : c = r := (hle.2 (by have := hle.1; omega)).symm
          exact hc_ne_r c hc hcr
  
  have hcardW' : Fintype.card W' = n + ∑ c ∈ DownRoots, ((inLeavesDown c).card - 1) := by
    rw [Fintype.card_sum, hW, Fintype.card_sigma]
    simp only [Fintype.card_fin]
    rw [← Finset.sum_coe_sort DownRoots]
  have hleavesD' : (Finset.univ.filter (fun a : W' => ∀ b : W', ¬ D'.Adj a b)).card ≤
      (Finset.univ.filter (fun w : W =>
        (Finset.univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card = 1)).card +
      (∑ c ∈ DownRoots, ((compDown c).card - (inLeavesDown c).card)) +
      (∑ c ∈ DownRoots, ((inLeavesDown c).card - 1)) := by
    let LeavesW := Finset.univ.filter (fun w : W =>
      (Finset.univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card = 1)
    let NonLeafDown := DownRoots.biUnion (fun c => compDown c \ inLeavesDown c)
    let Dummies : Finset W' := Finset.univ.filter (fun a : W' => match a with | Sum.inl _ => False | Sum.inr _ => True)
    have hsub : Finset.univ.filter (fun a : W' => ∀ b : W', ¬ D'.Adj a b) ⊆
        (LeavesW.image Sum.inl ∪ NonLeafDown.image Sum.inl) ∪ Dummies := by
      intro a ha
      have hno := (Finset.mem_filter.mp ha).2
      cases a with
      | inr p =>
        exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, trivial⟩)
      | inl u =>
        refine Finset.mem_union_left _ ?_
        by_cases huL : u ∈ LeavesW
        · exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ huL)
        · refine Finset.mem_union_right _ (Finset.mem_image_of_mem _ ?_)
          
          have hno_up : ∀ v : W, ¬ UpAdj u v := by
            intro v huv
            by_cases hvcomp : inAnyComp v
            · obtain ⟨c, hc, hvc⟩ := hvcomp
              
              have hvc_eq : v = c := by
                have hpath := (Finset.mem_filter.mp hvc).2
                rcases Relation.ReflTransGen.cases_head hpath with rfl | ⟨z, hvz, _⟩
                · rfl
                · have hvr : v ≠ r := fun h => by subst h; have := huv.2; simp only [SimpleGraph.dist_self] at this; omega
                  obtain ⟨p, _, hpu⟩ := tree_exists_unique_parent hT r v hvr
                  have hu_eq : u = p := hpu u ⟨hO.1 u v huv.1, huv.2⟩
                  have hz_eq : z = p := hpu z ⟨(hO.1 v z hvz.1).symm, hvz.2⟩
                  exact absurd (hu_eq ▸ hz_eq ▸ hvz.1) (not_adj_rev_of_isOrientation hO huv.1)
              subst hvc_eq
              exact hno (Sum.inl v) (Or.inr ⟨v, hc, hvc, huv⟩)
            · exact hno (Sum.inl v) (Or.inl ⟨hvcomp, huv⟩)
          
          have hex_child : ∃ x : W, T.Adj u x ∧ T.dist r u < T.dist r x := by
            have hdeg_ge2 : 2 ≤ (Finset.univ.filter (fun z : W => T.Adj u z)).card := by
              have hdeg_eq : (Finset.univ.filter (fun z : W => D.Adj u z ∨ D.Adj z u)).card =
                  (Finset.univ.filter (fun z : W => T.Adj u z)).card := by
                congr 1; ext z; simp only [Finset.mem_filter, Finset.mem_univ, true_and]
                exact ⟨fun h => by rcases h with h1 | h2; exact hO.1 u z h1; exact (hO.1 z u h2).symm,
                  fun h => adj_or_rev_of_isOrientation hO h⟩
              have hne1 : (Finset.univ.filter (fun z : W => T.Adj u z)).card ≠ 1 := fun h1 =>
                huL (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hdeg_eq.trans h1⟩)
              have hpos : 1 ≤ (Finset.univ.filter (fun z : W => T.Adj u z)).card := by
                obtain ⟨v1, v2, hv12⟩ := Fintype.one_lt_card_iff.mp (by omega : 1 < Fintype.card W)
                have hex_ne : ∃ v0 : W, v0 ≠ u := by
                  by_cases h1 : v1 = u; exact ⟨v2, fun h => hv12 (h1.trans h.symm)⟩; exact ⟨v1, h1⟩
                obtain ⟨v0, hv0⟩ := hex_ne
                obtain ⟨p⟩ := hT.connected u v0
                cases p with
                | nil => exact absurd rfl hv0
                | @cons _ w _ hadj _ => exact Finset.one_le_card.mpr ⟨w, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hadj⟩⟩
              omega
            by_cases hur : u = r
            · subst hur
              obtain ⟨x, hx⟩ := Finset.card_pos.mp (by omega : 0 < (Finset.univ.filter (fun z : W => T.Adj u z)).card)
              have hTux := (Finset.mem_filter.mp hx).2
              refine ⟨x, hTux, ?_⟩
              have huu0 : T.dist u u = 0 := SimpleGraph.dist_self
              rcases hT.dist_eq_dist_add_one_of_adj u hTux with h1 | h2 <;> omega
            · obtain ⟨p, ⟨hTpu, hdist_pu⟩, hpu⟩ := tree_exists_unique_parent hT r u hur
              have hne : ((Finset.univ.filter (fun z : W => T.Adj u z)).erase p).Nonempty := by
                refine Finset.card_pos.mp ?_
                have hp_mem : p ∈ Finset.univ.filter (fun z : W => T.Adj u z) :=
                  Finset.mem_filter.mpr ⟨Finset.mem_univ _, hTpu.symm⟩
                rw [Finset.card_erase_of_mem hp_mem]; omega
              obtain ⟨x, hx⟩ := hne
              have hxne : x ≠ p := (Finset.mem_erase.mp hx).1
              have hTux : T.Adj u x := (Finset.mem_filter.mp (Finset.mem_erase.mp hx).2).2
              rcases hT.dist_eq_dist_add_one_of_adj r hTux with h1 | h2
              · exact absurd (hpu x ⟨hTux.symm, by omega⟩) hxne
              · exact ⟨x, hTux, by omega⟩
          obtain ⟨x, hTux, hdist_ux⟩ := hex_child
          have hDxu : DownAdj x u := by
            rcases adj_or_rev_of_isOrientation hO hTux with h | h
            · exact absurd ⟨h, hdist_ux⟩ (hno_up x)
            · exact ⟨h, hdist_ux⟩
          obtain ⟨c, ⟨huc, hcn⟩, _⟩ := htop u
          have hc_has : ∃ y : W, DownAdj y c := by
            cases huc using Relation.ReflTransGen.head_induction_on with
            | refl => exact ⟨x, hDxu⟩
            | head hstep hrest => exact exists_step_of_reflTransGen_step hstep hrest
          have hcDR : c ∈ DownRoots := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc_has, hcn⟩
          refine Finset.mem_biUnion.mpr ⟨c, hcDR, Finset.mem_sdiff.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, huc⟩, ?_⟩⟩
          intro hu_inL; exact (Finset.mem_filter.mp hu_inL).2 x hDxu
    have hDummies_card : Dummies.card = ∑ c ∈ DownRoots, ((inLeavesDown c).card - 1) := by
      have hbij : Dummies.card = Fintype.card (Σ (c : ↥DownRoots), Fin ((inLeavesDown c.1).card - 1)) := by
        refine Finset.card_bij (fun a ha => match a, ha with
          | Sum.inr p, _ => p
          | Sum.inl _, ha => False.elim (Finset.mem_filter.mp ha).2) ?_ ?_ ?_
        · intro _ _; exact Finset.mem_univ _
        · intro a1 ha1 a2 ha2 h
          cases a1 with
          | inl _ => exact False.elim (Finset.mem_filter.mp ha1).2
          | inr p1 =>
            cases a2 with
            | inl _ => exact False.elim (Finset.mem_filter.mp ha2).2
            | inr p2 => exact congrArg Sum.inr h
        · intro p _; exact ⟨Sum.inr p, Finset.mem_filter.mpr ⟨Finset.mem_univ _, trivial⟩, rfl⟩
      rw [hbij, Fintype.card_sigma]
      simp only [Fintype.card_fin]
      rw [← Finset.sum_coe_sort DownRoots]
    have hNLD_card : NonLeafDown.card ≤ ∑ c ∈ DownRoots, ((compDown c).card - (inLeavesDown c).card) := by
      calc NonLeafDown.card ≤ ∑ c ∈ DownRoots, (compDown c \ inLeavesDown c).card := Finset.card_biUnion_le
        _ = ∑ c ∈ DownRoots, ((compDown c).card - (inLeavesDown c).card) := by
          refine Finset.sum_congr rfl (fun c _ => ?_)
          rw [Finset.card_sdiff, Finset.inter_eq_left.mpr (Finset.filter_subset _ _)]
    have hc1 := Finset.card_le_card hsub
    have hc2 := Finset.card_union_le (LeavesW.image (Sum.inl : W → W') ∪ NonLeafDown.image (Sum.inl : W → W')) Dummies
    have hc3 := Finset.card_union_le (LeavesW.image (Sum.inl : W → W')) (NonLeafDown.image (Sum.inl : W → W'))
    have hc4 := Finset.card_image_le (f := (Sum.inl : W → W')) (s := LeavesW)
    have hc5 := Finset.card_image_le (f := (Sum.inl : W → W')) (s := NonLeafDown)
    change (Finset.univ.filter (fun a : W' => ∀ b : W', ¬ D'.Adj a b)).card ≤
      LeavesW.card + (∑ c ∈ DownRoots, ((compDown c).card - (inLeavesDown c).card)) +
      (∑ c ∈ DownRoots, ((inLeavesDown c).card - 1))
    omega
  have hm' : Fintype.card W' + (Finset.univ.filter (fun a : W' => ∀ b : W', ¬ D'.Adj a b)).card ≤
      Fintype.card V + 1 := by
    have hsum_combine :
        (∑ c ∈ DownRoots, ((inLeavesDown c).card - 1)) +
        (∑ c ∈ DownRoots, ((compDown c).card - (inLeavesDown c).card)) +
        (∑ c ∈ DownRoots, ((inLeavesDown c).card - 1)) =
        ∑ c ∈ DownRoots, ((compDown c).card + (inLeavesDown c).card - 2) := by
      rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun c hc => ?_)
      have ⟨h1, h2, h3⟩ := hc_sizes c hc
      omega
    have hm_loc : n + (Finset.univ.filter (fun w : W =>
        (Finset.univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card = 1)).card +
        (∑ c ∈ DownRoots, ((compDown c).card + (inLeavesDown c).card - 2)) ≤ Fintype.card V + 1 := hm
    omega
  
  obtain ⟨σ, hR, _⟩ := exists_median_order G hG
  
  have hembed_comp : ∀ (c : W) (hc : c ∈ DownRoots) (Tc : Finset (Fin (Fintype.card V))),
      Tc.card = (compDown c).card + ((inLeavesDown c).card - 1) →
      ∃ fc : ↥(compDown c) → Fin (Fintype.card V),
        Function.Injective fc ∧ (∀ x, fc x ∈ Tc) ∧
        (∀ x y : ↥(compDown c), D.Adj x.1 y.1 → G.Adj (σ (fc x)) (σ (fc y))) := by
    intro c hc Tc hTccard
    let DcRev : Digraph ↥(compDown c) := ⟨fun x y => DownAdj y.1 x.1⟩
    let GTcRev : Digraph ↥Tc := ⟨fun i j => G.Adj (σ j.1) (σ i.1)⟩
    have hGTcRev_tourn : GTcRev.IsTournament :=
      ⟨fun i => hG.1 (σ i.1), fun i j hij =>
        hG.2 (σ j.1) (σ i.1) (fun h => hij (Subtype.ext (σ.injective h.symm)))⟩
    obtain ⟨σc, hRc, _⟩ := exists_median_order GTcRev hGTcRev_tourn
    have hRank_c : ∃ rk : ↥(compDown c) → ℕ, ∀ x y, DcRev.Adj x y → rk x < rk y :=
      ⟨fun x => T.dist r x.1, fun x y h => h.2⟩
    have hInDeg_c : ∀ y x1 x2 : ↥(compDown c), DcRev.Adj x1 y → DcRev.Adj x2 y → x1 = x2 :=
      fun y x1 x2 h1 h2 => Subtype.ext (huniq_down y.1 x1.1 x2.1 h1 h2)
    have hc_mem : c ∈ compDown c := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .refl⟩
    have hroot_c : ∀ x : ↥(compDown c), (∀ y : ↥(compDown c), ¬ DcRev.Adj y x) ↔ x = ⟨c, hc_mem⟩ := by
      intro x
      constructor
      · intro hno
        rcases x with ⟨x0, hx0⟩
        have hpath := (Finset.mem_filter.mp hx0).2
        rcases Relation.ReflTransGen.cases_head hpath with rfl | ⟨z, hxz, hzc⟩
        · rfl
        · exact absurd hxz (hno ⟨z, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hzc⟩⟩)
      · rintro rfl y hy
        exact (Finset.mem_filter.mp hc).2.2 y.1 hy
    have hleaves_c : (Finset.univ.filter (fun x : ↥(compDown c) => ∀ y : ↥(compDown c), ¬ DcRev.Adj x y)).card =
        (inLeavesDown c).card := by
      refine Finset.card_bij (fun x _ => x.1) ?_ ?_ ?_
      · intro x hx
        refine Finset.mem_filter.mpr ⟨x.2, fun y hy => ?_⟩
        have hy_mem : y ∈ compDown c :=
          Finset.mem_filter.mpr ⟨Finset.mem_univ _, .head hy (Finset.mem_filter.mp x.2).2⟩
        exact (Finset.mem_filter.mp hx).2 ⟨y, hy_mem⟩ hy
      · intro x1 _ x2 _ h; exact Subtype.ext h
      · intro w hw
        have hw' := Finset.mem_filter.mp hw
        exact ⟨⟨w, hw'.1⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun y hy => hw'.2 y.1 hy⟩, rfl⟩
    have hmc : Fintype.card ↥(compDown c) +
        (Finset.univ.filter (fun x : ↥(compDown c) => ∀ y : ↥(compDown c), ¬ DcRev.Adj x y)).card ≤
        Fintype.card ↥Tc + 1 := by
      rw [Fintype.card_coe, Fintype.card_coe, hleaves_c, hTccard]
      have ⟨_, h2, _⟩ := hc_sizes c hc
      omega
    obtain ⟨fc0, hfc0_inj, _, hfc0_adj, _⟩ := online_greedy_out_arborescence DcRev hRank_c hInDeg_c
      ⟨c, hc_mem⟩ hroot_c GTcRev hRc hmc
      (fun _ S hS => Fintype.equivOfCardEq (by rw [Fintype.card_coe, Fintype.card_coe, hS]))
    refine ⟨fun x => (σc (fc0 x)).1, fun x1 x2 h => hfc0_inj (σc.injective (Subtype.ext h)),
      fun x => (σc (fc0 x)).2, fun x y hDxy => ?_⟩
    exact hfc0_adj y x (hclosed_comp c hc x.1 x.2 y.1 y.2 hDxy)
  
  have horacle_ex : ∀ (a : W') (S : Finset (Fin (Fintype.card V))),
      S.card = (Finset.univ.filter (fun b : W' => D'.Adj a b)).card →
      ∃ e : ↥(Finset.univ.filter (fun b : W' => D'.Adj a b)) ≃ ↥S,
        ∀ (u : W) (ha : a = Sum.inl u),
          ∀ (c : W) (hc : c ∈ DownRoots) (huc : UpAdj u c),
            ∀ (x y : W) (hx : x ∈ compDown c) (hy : y ∈ compDown c),
              D.Adj x y →
              G.Adj (σ (e ⟨Sum.inl x, by subst ha; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, Or.inr ⟨c, hc, hx, huc⟩⟩⟩).1)
                    (σ (e ⟨Sum.inl y, by subst ha; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, Or.inr ⟨c, hc, hy, huc⟩⟩⟩).1) := by
    intro a S hSc
    cases a with
    | inr p =>
      exact ⟨Fintype.equivOfCardEq (by rw [Fintype.card_coe, Fintype.card_coe, hSc]), fun _ h => by cases h⟩
    | inl u =>
      let Ch := Finset.univ.filter (fun b : W' => D'.Adj (Sum.inl u) b)
      let Att := DownRoots.filter (fun c => UpAdj u c)
      let Singles := Finset.univ.filter (fun v : W => ¬ inAnyComp v ∧ UpAdj u v)
      
      let piece : Option ↥Att → Finset W' := fun o =>
        match o with
        | none => Singles.image Sum.inl
        | some ⟨c, hc⟩ =>
          (compDown c).image Sum.inl ∪
          (Finset.univ : Finset (Fin ((inLeavesDown c).card - 1))).image
            (fun j => Sum.inr ⟨⟨c, (Finset.mem_filter.mp hc).1⟩, j⟩)
      have hpiece_disj : ∀ o1 o2 : Option ↥Att, o1 ≠ o2 → Disjoint (piece o1) (piece o2) := by
        intro o1 o2 hne
        cases o1 with
        | none =>
          cases o2 with
          | none => exact absurd rfl hne
          | some c2 =>
            refine Finset.disjoint_left.mpr (fun b hb1 hb2 => ?_)
            obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hb1
            rcases Finset.mem_union.mp hb2 with hb2l | hb2r
            · obtain ⟨w, hw, hEq⟩ := Finset.mem_image.mp hb2l
              have hwv : w = v := Sum.inl.inj hEq
              exact (Finset.mem_filter.mp hv).2.1 ⟨c2.1, (Finset.mem_filter.mp c2.2).1, hwv ▸ hw⟩
            · obtain ⟨_, _, hEq⟩ := Finset.mem_image.mp hb2r; cases hEq
        | some c1 =>
          cases o2 with
          | none =>
            refine Finset.disjoint_right.mpr (fun b hb2 hb1 => ?_)
            obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hb2
            rcases Finset.mem_union.mp hb1 with hb1l | hb1r
            · obtain ⟨w, hw, hEq⟩ := Finset.mem_image.mp hb1l
              have hwv : w = v := Sum.inl.inj hEq
              exact (Finset.mem_filter.mp hv).2.1 ⟨c1.1, (Finset.mem_filter.mp c1.2).1, hwv ▸ hw⟩
            · obtain ⟨_, _, hEq⟩ := Finset.mem_image.mp hb1r; cases hEq
          | some c2 =>
            have hc12 : c1.1 ≠ c2.1 := fun h => hne (congrArg some (Subtype.ext h))
            refine Finset.disjoint_left.mpr (fun b hb1 hb2 => ?_)
            rcases Finset.mem_union.mp hb1 with hb1l | hb1r <;>
            rcases Finset.mem_union.mp hb2 with hb2l | hb2r
            · obtain ⟨w1, hw1, rfl⟩ := Finset.mem_image.mp hb1l
              obtain ⟨w2, hw2, hEq⟩ := Finset.mem_image.mp hb2l
              have hw : w2 = w1 := Sum.inl.inj hEq
              exact Finset.disjoint_left.mp
                (hdisj_comp c1.1 (Finset.mem_filter.mp c1.2).1 c2.1 (Finset.mem_filter.mp c2.2).1 hc12)
                hw1 (hw ▸ hw2)
            · obtain ⟨_, _, rfl⟩ := Finset.mem_image.mp hb1l
              obtain ⟨_, _, hEq⟩ := Finset.mem_image.mp hb2r; cases hEq
            · obtain ⟨_, _, rfl⟩ := Finset.mem_image.mp hb1r
              obtain ⟨_, _, hEq⟩ := Finset.mem_image.mp hb2l; cases hEq
            · obtain ⟨j1, _, rfl⟩ := Finset.mem_image.mp hb1r
              obtain ⟨j2, _, hEq⟩ := Finset.mem_image.mp hb2r
              have hsig := Sum.inr.inj hEq
              exact hc12 (congrArg (fun p : Σ c : ↥DownRoots, Fin ((inLeavesDown c.1).card - 1) => p.1.1) hsig).symm
      have hCh_eq : Ch = Finset.univ.biUnion piece := by
        ext b
        simp only [Ch, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_biUnion]
        cases b with
        | inl v =>
          constructor
          · intro h
            rcases h with ⟨hno, huv⟩ | ⟨c, hc, hvc, huc⟩
            · exact ⟨none, Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hno, huv⟩)⟩
            · exact ⟨some ⟨c, Finset.mem_filter.mpr ⟨hc, huc⟩⟩,
                Finset.mem_union_left _ (Finset.mem_image_of_mem _ hvc)⟩
          · rintro ⟨o, ho⟩
            cases o with
            | none =>
              obtain ⟨w, hw, hEq⟩ := Finset.mem_image.mp ho
              have hvw : w = v := Sum.inl.inj hEq
              subst hvw; exact Or.inl (Finset.mem_filter.mp hw).2
            | some c =>
              rcases Finset.mem_union.mp ho with hol | hor
              · obtain ⟨w, hw, hEq⟩ := Finset.mem_image.mp hol
                have hvw : w = v := Sum.inl.inj hEq
                subst hvw
                exact Or.inr ⟨c.1, (Finset.mem_filter.mp c.2).1, hw, (Finset.mem_filter.mp c.2).2⟩
              · obtain ⟨_, _, hEq⟩ := Finset.mem_image.mp hor; cases hEq
        | inr p =>
          constructor
          · intro hup
            refine ⟨some ⟨p.1.1, Finset.mem_filter.mpr ⟨p.1.2, hup⟩⟩,
              Finset.mem_union_right _ (Finset.mem_image.mpr ⟨p.2, Finset.mem_univ _, rfl⟩)⟩
          · rintro ⟨o, ho⟩
            cases o with
            | none => obtain ⟨_, _, hEq⟩ := Finset.mem_image.mp ho; cases hEq
            | some c =>
              rcases Finset.mem_union.mp ho with hol | hor
              · obtain ⟨_, _, hEq⟩ := Finset.mem_image.mp hol; cases hEq
              · obtain ⟨j, _, hEq⟩ := Finset.mem_image.mp hor
                have hc_eq : c.1 = p.1.1 :=
                  congrArg (fun q : Σ c : ↥DownRoots, Fin ((inLeavesDown c.1).card - 1) => q.1.1) (Sum.inr.inj hEq)
                change UpAdj u p.1.1
                exact hc_eq ▸ (Finset.mem_filter.mp c.2).2
      have hsum_sz : (∑ o : Option ↥Att, (piece o).card) = S.card := by
        rw [hSc, show (Finset.univ.filter (fun b : W' => D'.Adj (Sum.inl u) b)).card = Ch.card from rfl,
          hCh_eq, Finset.card_biUnion (fun o1 _ o2 _ h => hpiece_disj o1 o2 h)]
      obtain ⟨P, hPsub, hPcard, hPdisj, hPcov⟩ := finset_partition_by_sizes Finset.univ (fun o => (piece o).card) S hsum_sz
      
      have hpiece_bij : ∀ o : Option ↥Att,
          ∃ eo : ↥(piece o) ≃ ↥(P o),
            ∀ (c : ↥Att) (ho : o = some c),
              ∀ (x y : W) (hx : x ∈ compDown c.1) (hy : y ∈ compDown c.1), D.Adj x y →
                G.Adj (σ (eo ⟨Sum.inl x, by subst ho; exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ hx)⟩).1)
                      (σ (eo ⟨Sum.inl y, by subst ho; exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ hy)⟩).1) := by
        intro o
        cases o with
        | none =>
          exact ⟨Fintype.equivOfCardEq (by rw [Fintype.card_coe, Fintype.card_coe, hPcard none (Finset.mem_univ _)]), fun _ h => by cases h⟩
        | some c =>
          have hcDR : c.1 ∈ DownRoots := (Finset.mem_filter.mp c.2).1
          have hpiece_card : (piece (some c)).card = (compDown c.1).card + ((inLeavesDown c.1).card - 1) := by
            dsimp only [piece]
            rw [Finset.card_union_of_disjoint, Finset.card_image_of_injective _ (fun _ _ h => Sum.inl.inj h),
              Finset.card_image_of_injective _ (fun j1 j2 h => by
                have h1 := Sum.inr.inj h; exact eq_of_heq (Sigma.ext_iff.mp h1).2),
              Finset.card_univ, Fintype.card_fin]
            refine Finset.disjoint_left.mpr (fun b h1 h2 => ?_)
            obtain ⟨_, _, rfl⟩ := Finset.mem_image.mp h1
            obtain ⟨_, _, hEq⟩ := Finset.mem_image.mp h2; cases hEq
          have hPccard : (P (some c)).card = (compDown c.1).card + ((inLeavesDown c.1).card - 1) :=
            (hPcard (some c) (Finset.mem_univ _)).trans hpiece_card
          obtain ⟨fc, hfc_inj, hfc_mem, hfc_adj⟩ := hembed_comp c.1 hcDR (P (some c)) hPccard
          let imgc : Finset (Fin (Fintype.card V)) := Finset.univ.image fc
          have himgc_sub : imgc ⊆ P (some c) := fun j hj => by
            obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hj; exact hfc_mem x
          have himgc_card : imgc.card = (compDown c.1).card := by
            rw [Finset.card_image_of_injective _ hfc_inj, Finset.card_univ, Fintype.card_coe]
          have hrem_card : (P (some c) \ imgc).card = (inLeavesDown c.1).card - 1 := by
            rw [Finset.card_sdiff, Finset.inter_eq_left.mpr himgc_sub, hPccard, himgc_card]; omega
          let edum : Fin ((inLeavesDown c.1).card - 1) ≃ ↥(P (some c) \ imgc) :=
            Fintype.equivOfCardEq (by rw [Fintype.card_fin, Fintype.card_coe, hrem_card])
          let fwd : ↥(piece (some c)) → ↥(P (some c)) := fun b =>
            match b with
            | ⟨Sum.inl w, hm⟩ =>
              have hw : w ∈ compDown c.1 := by
                rcases Finset.mem_union.mp hm with hl | hr
                · obtain ⟨w', hw', hEq⟩ := Finset.mem_image.mp hl; exact Sum.inl.inj hEq ▸ hw'
                · obtain ⟨_, _, hEq⟩ := Finset.mem_image.mp hr; cases hEq
              ⟨fc ⟨w, hw⟩, hfc_mem ⟨w, hw⟩⟩
            | ⟨Sum.inr p, hm⟩ =>
              have hp : p.1.1 = c.1 := by
                rcases Finset.mem_union.mp hm with hl | hr
                · obtain ⟨_, _, hEq⟩ := Finset.mem_image.mp hl; cases hEq
                · obtain ⟨j, _, hEq⟩ := Finset.mem_image.mp hr
                  exact (congrArg (fun q : Σ c0 : ↥DownRoots, Fin ((inLeavesDown c0.1).card - 1) => q.1.1) (Sum.inr.inj hEq)).symm
              let j : Fin ((inLeavesDown c.1).card - 1) := hp ▸ p.2
              ⟨(edum j).1, (Finset.mem_sdiff.mp (edum j).2).1⟩
          have hfwd_inj : Function.Injective fwd := by
            rintro ⟨w1 | p1, hm1⟩ ⟨w2 | p2, hm2⟩ hEq
            · dsimp only [fwd] at hEq
              have hw := hfc_inj (congrArg Subtype.val hEq)
              exact Subtype.ext (congrArg (fun z : ↥(compDown c.1) => Sum.inl z.1) hw)
            · exfalso
              dsimp only [fwd] at hEq
              have hw1 : w1 ∈ compDown c.1 := by
                rcases Finset.mem_union.mp hm1 with hl | hr
                · obtain ⟨w', hw', hE⟩ := Finset.mem_image.mp hl; exact Sum.inl.inj hE ▸ hw'
                · obtain ⟨_, _, hE⟩ := Finset.mem_image.mp hr; cases hE
              have hv := congrArg (fun z : ↥(P (some c)) => z.1) hEq
              dsimp only at hv
              have hm_img : fc ⟨w1, hw1⟩ ∈ imgc := Finset.mem_image_of_mem fc (Finset.mem_univ (⟨w1, hw1⟩ : ↥(compDown c.1)))
              rw [hv] at hm_img
              exact (Finset.mem_sdiff.mp (edum _).2).2 hm_img
            · exfalso
              dsimp only [fwd] at hEq
              have hw2 : w2 ∈ compDown c.1 := by
                rcases Finset.mem_union.mp hm2 with hl | hr
                · obtain ⟨w', hw', hE⟩ := Finset.mem_image.mp hl; exact Sum.inl.inj hE ▸ hw'
                · obtain ⟨_, _, hE⟩ := Finset.mem_image.mp hr; cases hE
              have hv := congrArg (fun z : ↥(P (some c)) => z.1) hEq
              dsimp only at hv
              have hm_img : fc ⟨w2, hw2⟩ ∈ imgc := Finset.mem_image_of_mem fc (Finset.mem_univ (⟨w2, hw2⟩ : ↥(compDown c.1)))
              rw [← hv] at hm_img
              exact (Finset.mem_sdiff.mp (edum _).2).2 hm_img
            · dsimp only [fwd] at hEq
              have hj := edum.injective (Subtype.ext (congrArg (fun z : ↥(P (some c)) => z.1) hEq))
              have hp1 : p1.1 = ⟨c.1, hcDR⟩ := by
                rcases Finset.mem_union.mp hm1 with hl | hr
                · obtain ⟨_, _, hE⟩ := Finset.mem_image.mp hl; cases hE
                · obtain ⟨_, _, hE⟩ := Finset.mem_image.mp hr
                  exact Subtype.ext (congrArg (fun q : Σ c0 : ↥DownRoots, Fin ((inLeavesDown c0.1).card - 1) => q.1.1) (Sum.inr.inj hE)).symm
              have hp2 : p2.1 = ⟨c.1, hcDR⟩ := by
                rcases Finset.mem_union.mp hm2 with hl | hr
                · obtain ⟨_, _, hE⟩ := Finset.mem_image.mp hl; cases hE
                · obtain ⟨_, _, hE⟩ := Finset.mem_image.mp hr
                  exact Subtype.ext (congrArg (fun q : Σ c0 : ↥DownRoots, Fin ((inLeavesDown c0.1).card - 1) => q.1.1) (Sum.inr.inj hE)).symm
              rcases p1 with ⟨c1', j1'⟩; rcases p2 with ⟨c2', j2'⟩
              dsimp only at hp1 hp2
              subst hp1; subst hp2
              have hj' : j1' = j2' := hj
              subst hj'
              rfl
          let eo : ↥(piece (some c)) ≃ ↥(P (some c)) :=
            Equiv.ofBijective fwd ((Fintype.bijective_iff_injective_and_card fwd).mpr
              ⟨hfwd_inj, by rw [Fintype.card_coe, Fintype.card_coe, hPcard (some c) (Finset.mem_univ _)]⟩)
          refine ⟨eo, fun c' hc' x y hx hy hDxy => ?_⟩
          have hc_eq : c = c' := Option.some.inj hc'
          subst hc_eq
          exact hfc_adj ⟨x, hx⟩ ⟨y, hy⟩ hDxy
      choose eP heP_adj using hpiece_bij
      
      have hex_piece : ∀ b : ↥Ch, ∃! o : Option ↥Att, b.1 ∈ piece o := by
        intro b
        have hb : b.1 ∈ Finset.univ.biUnion piece := hCh_eq ▸ b.2
        obtain ⟨o, _, hbo⟩ := Finset.mem_biUnion.mp hb
        exact ⟨o, hbo, fun o' hbo' => by
          by_contra hne; exact Finset.disjoint_left.mp (hpiece_disj o' o hne) hbo' hbo⟩
      choose pieceOf hpieceOf_mem hpieceOf_uniq using hex_piece
      let fwdAll : ↥Ch → ↥S := fun b =>
        ⟨(eP (pieceOf b) ⟨b.1, hpieceOf_mem b⟩).1,
          hPsub (pieceOf b) (Finset.mem_univ _) (eP (pieceOf b) ⟨b.1, hpieceOf_mem b⟩).2⟩
      have hfwdAll_inj : Function.Injective fwdAll := by
        intro b1 b2 hEq
        have hv : (eP (pieceOf b1) ⟨b1.1, hpieceOf_mem b1⟩).1 =
            (eP (pieceOf b2) ⟨b2.1, hpieceOf_mem b2⟩).1 := congrArg Subtype.val hEq
        have ho_eq : pieceOf b1 = pieceOf b2 := by
          by_contra hne
          exact Finset.disjoint_left.mp (hPdisj (pieceOf b1) (Finset.mem_univ _) (pieceOf b2) (Finset.mem_univ _) hne)
            (eP (pieceOf b1) ⟨b1.1, hpieceOf_mem b1⟩).2 (hv ▸ (eP (pieceOf b2) ⟨b2.1, hpieceOf_mem b2⟩).2)
        have hcast : ∀ (o1 o2 : Option ↥Att) (h : o1 = o2) (x : W') (hx : x ∈ piece o2),
            (eP o2 ⟨x, hx⟩).1 = (eP o1 ⟨x, h ▸ hx⟩).1 := by rintro o _ rfl _ _; rfl
        have hb_eq : (⟨b1.1, hpieceOf_mem b1⟩ : ↥(piece (pieceOf b1))) =
            ⟨b2.1, ho_eq ▸ hpieceOf_mem b2⟩ := by
          apply (eP (pieceOf b1)).injective
          apply Subtype.ext
          rw [hv, hcast (pieceOf b1) (pieceOf b2) ho_eq b2.1 (hpieceOf_mem b2)]
        exact Subtype.ext (congrArg (fun z : ↥(piece (pieceOf b1)) => z.1) hb_eq)
      let eAll : ↥Ch ≃ ↥S := Equiv.ofBijective fwdAll ((Fintype.bijective_iff_injective_and_card fwdAll).mpr
        ⟨hfwdAll_inj, by rw [Fintype.card_coe, Fintype.card_coe, hSc]⟩)
      refine ⟨eAll, fun u' hu' c hc huc x y hx hy hDxy => ?_⟩
      have hu_eq : u = u' := Sum.inl.inj hu'
      subst hu_eq
      let cAtt : ↥Att := ⟨c, Finset.mem_filter.mpr ⟨hc, huc⟩⟩
      let bx : ↥Ch := ⟨Sum.inl x, Finset.mem_filter.mpr ⟨Finset.mem_univ _, Or.inr ⟨c, hc, hx, huc⟩⟩⟩
      let by_ : ↥Ch := ⟨Sum.inl y, Finset.mem_filter.mpr ⟨Finset.mem_univ _, Or.inr ⟨c, hc, hy, huc⟩⟩⟩
      have hpx : pieceOf bx = some cAtt :=
        (hpieceOf_uniq bx (some cAtt) (Finset.mem_union_left _ (Finset.mem_image_of_mem _ hx))).symm
      have hpy : pieceOf by_ = some cAtt :=
        (hpieceOf_uniq by_ (some cAtt) (Finset.mem_union_left _ (Finset.mem_image_of_mem _ hy))).symm
      have heqx : (eAll bx).1 = (eP (some cAtt) ⟨Sum.inl x, Finset.mem_union_left _ (Finset.mem_image_of_mem _ hx)⟩).1 := by
        change (eP (pieceOf bx) ⟨bx.1, hpieceOf_mem bx⟩).1 = _
        generalize_proofs hp1; revert hp1; rw [hpx]; intro; rfl
      have heqy : (eAll by_).1 = (eP (some cAtt) ⟨Sum.inl y, Finset.mem_union_left _ (Finset.mem_image_of_mem _ hy)⟩).1 := by
        change (eP (pieceOf by_) ⟨by_.1, hpieceOf_mem by_⟩).1 = _
        generalize_proofs hp2; revert hp2; rw [hpy]; intro; rfl
      rw [heqx, heqy]
      exact heP_adj (some cAtt) cAtt rfl x y hx hy hDxy
  choose oracle horacle_adj using horacle_ex
  
  obtain ⟨f', hf'_inj, _, hf'_adj, hf'_or⟩ := online_greedy_out_arborescence D' ⟨rk', hRank'⟩ hInDeg'
    (Sum.inl r) hroot' G hR hm' oracle
  refine ⟨⟨fun w => σ (f' (Sum.inl w)), ?_⟩, fun u v h => Sum.inl.inj (hf'_inj (σ.injective h))⟩
  intro x y hDxy
  have hTxy : T.Adj x y := hO.1 x y hDxy
  rcases hT.dist_eq_dist_add_one_of_adj r hTxy with hdown | hup
  · 
    have hDxy_down : DownAdj x y := ⟨hDxy, by omega⟩
    obtain ⟨c, ⟨hxc, hcn⟩, _⟩ := htop x
    have hc_has : ∃ z : W, DownAdj z c := by
      cases hxc using Relation.ReflTransGen.head_induction_on with
      | refl => exact absurd hDxy_down (hcn y)
      | head hstep hrest => exact exists_step_of_reflTransGen_step hstep hrest
    have hcDR : c ∈ DownRoots := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc_has, hcn⟩
    have hx_comp : x ∈ compDown c := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hxc⟩
    have hy_comp : y ∈ compDown c := by
      rcases Relation.ReflTransGen.cases_head hxc with rfl | ⟨z, hxz, hzc⟩
      · exact absurd hDxy_down (hcn y)
      · have hzy : z = y := huniq_down x z y hxz hDxy_down
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hzy ▸ hzc⟩
    obtain ⟨u, huc, _⟩ := hc_up_par c hcDR
    obtain ⟨S, hSc, hfor⟩ := hf'_or (Sum.inl u)
    have hfx := hfor (Sum.inl x) (Or.inr ⟨c, hcDR, hx_comp, huc⟩)
    have hfy := hfor (Sum.inl y) (Or.inr ⟨c, hcDR, hy_comp, huc⟩)
    rw [hfx, hfy]
    exact horacle_adj (Sum.inl u) S hSc u rfl c hcDR huc x y hx_comp hy_comp hDxy
  · 
    have hDxy_up : UpAdj x y := ⟨hDxy, by omega⟩
    by_cases hycomp : inAnyComp y
    · obtain ⟨c, hcDR, hyc⟩ := hycomp
      have hyc_eq : y = c := by
        have hpath := (Finset.mem_filter.mp hyc).2
        rcases Relation.ReflTransGen.cases_head hpath with rfl | ⟨z, hyz, _⟩
        · rfl
        · have hyr : y ≠ r := fun h => by subst h; have := hup; simp only [SimpleGraph.dist_self] at this; omega
          obtain ⟨p, _, hpu⟩ := tree_exists_unique_parent hT r y hyr
          have hx_eq : x = p := hpu x ⟨hTxy, by omega⟩
          have hz_eq : z = p := hpu z ⟨(hO.1 y z hyz.1).symm, hyz.2⟩
          exact absurd (hx_eq ▸ hz_eq ▸ hyz.1) (not_adj_rev_of_isOrientation hO hDxy)
      subst hyc_eq
      exact hf'_adj (Sum.inl x) (Sum.inl y) (Or.inr ⟨y, hcDR, hyc, hDxy_up⟩)
    · exact hf'_adj (Sum.inl x) (Sum.inl y) (Or.inl ⟨hycomp, hDxy_up⟩)

lemma tree_dist_lt_iff_of_adj_root {W : Type*} [Fintype W] [DecidableEq W]
    {T : SimpleGraph W} (hT : T.IsTree) {s r x y : W}
    (hTsr : T.Adj s r) (hTxy : T.Adj x y)
    (hne1 : ¬ (x = s ∧ y = r)) (hne2 : ¬ (x = r ∧ y = s)) :
    T.dist s y < T.dist s x ↔ T.dist r y < T.dist r x := by
  have himp : ∀ (a b u v : W), T.Adj a b → T.Adj u v → ¬ (u = a ∧ v = b) →
      T.dist b v < T.dist b u → T.dist a v < T.dist a u := by
    intro a b u v hTab hTuv hne hlt_b
    rcases hT.dist_eq_dist_add_one_of_adj a hTuv with h1 | h2
    · omega
    · exfalso
      have hbu : T.dist b u = T.dist b v + 1 := by
        rcases hT.dist_eq_dist_add_one_of_adj b hTuv with h3 | h4 <;> omega
      have hdu : T.dist u b = T.dist u a + 1 ∨ T.dist u a = T.dist u b + 1 :=
        hT.dist_eq_dist_add_one_of_adj u hTab.symm
      have hdv : T.dist v b = T.dist v a + 1 ∨ T.dist v a = T.dist v b + 1 :=
        hT.dist_eq_dist_add_one_of_adj v hTab.symm
      rw [SimpleGraph.dist_comm (u := u) (v := b), SimpleGraph.dist_comm (u := u) (v := a)] at hdu
      rw [SimpleGraph.dist_comm (u := v) (v := b), SimpleGraph.dist_comm (u := v) (v := a)] at hdv
      have h_eq : T.dist b v = T.dist a u ∧ T.dist a v = T.dist b v + 1 := by omega
      
      obtain ⟨q, hqp, hqlen⟩ := (hT.connected b v).exists_path_of_dist
      have ha_not_q : a ∉ q.support := fun ha => by
        have hle : T.dist a v ≤ (q.dropUntil a ha).length := SimpleGraph.dist_le _
        have hlt : (q.dropUntil a ha).length ≤ q.length := SimpleGraph.Walk.length_dropUntil_le_length q ha
        omega
      let w1 : T.Walk a v := SimpleGraph.Walk.cons hTab q
      have hw1p : w1.IsPath := SimpleGraph.Walk.IsPath.cons hqp ha_not_q
      obtain ⟨q2, hq2p, hq2len⟩ := (hT.connected a u).exists_path_of_dist
      have hv_not_q2 : v ∉ q2.support := fun hv => by
        have hle : T.dist a v ≤ (q2.takeUntil v hv).length := SimpleGraph.dist_le _
        have hlt : (q2.takeUntil v hv).length ≤ q2.length := SimpleGraph.Walk.length_takeUntil_le_length q2 hv
        omega
      let w2 : T.Walk v a := SimpleGraph.Walk.cons hTuv.symm q2.reverse
      have hw2p : w2.IsPath := SimpleGraph.Walk.IsPath.cons hq2p.reverse (by simpa using hv_not_q2)
      have heq : w1.reverse = w2 := congrArg Subtype.val
        ((hT.isAcyclic.subsingleton_path v a).elim ⟨w1.reverse, hw1p.reverse⟩ ⟨w2, hw2p⟩)
      have hsnd := congrArg (fun p : T.Walk v a => p.support[1]?) heq
      have h2_snd : w2.support[1]? = some u := by
        simp only [w2, SimpleGraph.Walk.support_cons, List.getElem?_cons_succ]
        cases hq2 : q2.reverse <;> simp [SimpleGraph.Walk.support_nil, SimpleGraph.Walk.support_cons]
      rw [h2_snd] at hsnd
      
      have hqrev_len : q.reverse.length = T.dist b v := by simpa using hqlen
      cases hqr : q.reverse with
      | nil =>
        
        have hqnil : q = SimpleGraph.Walk.nil := by
          have := congrArg SimpleGraph.Walk.reverse hqr
          simpa using this
        have hw1r : w1.reverse = SimpleGraph.Walk.cons hTab.symm SimpleGraph.Walk.nil := by
          simp only [w1, hqnil, SimpleGraph.Walk.reverse_cons, SimpleGraph.Walk.reverse_nil,
            SimpleGraph.Walk.nil_append]
        rw [hw1r] at hsnd
        simp only [SimpleGraph.Walk.support_cons, SimpleGraph.Walk.support_nil,
          List.getElem?_cons_succ, List.getElem?_cons_zero] at hsnd
        exact hne ⟨(Option.some.inj hsnd).symm, rfl⟩
      | @cons _ z _ hTvz q' =>
        have hw1r : w1.reverse = SimpleGraph.Walk.cons hTvz (q'.concat hTab.symm) := by
          simp only [w1, SimpleGraph.Walk.reverse_cons, hqr, SimpleGraph.Walk.cons_append,
            SimpleGraph.Walk.concat_eq_append]
        rw [hw1r] at hsnd
        simp only [SimpleGraph.Walk.support_cons, List.getElem?_cons_succ] at hsnd
        have hzu : z = u := by
          have h0 : (q'.concat hTab.symm).support[0]? = some z := by
            cases hqc : q'.concat hTab.symm <;> simp [SimpleGraph.Walk.support_nil, SimpleGraph.Walk.support_cons]
          rw [h0] at hsnd
          exact Option.some.inj hsnd
        subst hzu
        have hq'len : q'.length + 1 = T.dist b v := by
          rw [hqr, SimpleGraph.Walk.length_cons] at hqrev_len; omega
        have hdz : T.dist b z ≤ q'.length := by
          have := SimpleGraph.dist_le q'.reverse; simpa using this
        omega
  exact ⟨fun h => himp r s x y hTsr.symm hTxy hne2 h, fun h => himp s r x y hTsr hTxy hne1 h⟩

lemma dross_havet_gamma_sum_le_of_leaf_or_mixed {n : ℕ} (hn : 2 ≤ n)
    {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (hW : Fintype.card W = n) {T : SimpleGraph W} (hT : T.IsTree) (hO : D.IsOrientation T)
    (r : W)
    (hr_good : (Finset.univ.filter (fun z : W => D.Adj r z ∨ D.Adj z r)).card = 1 ∨
      ((∃ s : W, D.Adj s r) ∧ (∃ t : W, D.Adj r t))) :
    (∑ c ∈ Finset.univ.filter (fun c : W =>
        (∃ x : W, D.Adj x c ∧ T.dist r c < T.dist r x) ∧
        (∀ p : W, ¬ (D.Adj c p ∧ T.dist r p < T.dist r c))),
      ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r y < T.dist r x) w c)).card +
       ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r y < T.dist r x) w c)).filter
         (fun w => ∀ x : W, ¬ (D.Adj x w ∧ T.dist r w < T.dist r x))).card - 2)) +
    (∑ c ∈ Finset.univ.filter (fun c : W =>
        (∃ x : W, D.Adj c x ∧ T.dist r c < T.dist r x) ∧
        (∀ p : W, ¬ (D.Adj p c ∧ T.dist r p < T.dist r c))),
      ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj y x ∧ T.dist r y < T.dist r x) w c)).card +
       ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj y x ∧ T.dist r y < T.dist r x) w c)).filter
         (fun w => ∀ x : W, ¬ (D.Adj w x ∧ T.dist r w < T.dist r x))).card - 2)) ≤
      n + (Finset.univ.filter (fun w : W =>
        (Finset.univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card = 1)).card - 3 := by
  let Drev : Digraph W := ⟨fun x y => D.Adj y x⟩
  have hOrev : Drev.IsOrientation T :=
    ⟨fun x y h => (hO.1 y x h).symm, fun x y h => hO.2 y x h.symm⟩
  let DownAdj : W → W → Prop := fun x y => D.Adj x y ∧ T.dist r y < T.dist r x
  let UpAdj : W → W → Prop := fun x y => Drev.Adj x y ∧ T.dist r y < T.dist r x
  let DownRoots : Finset W := Finset.univ.filter (fun c : W => (∃ x, DownAdj x c) ∧ ∀ p, ¬ DownAdj c p)
  let UpRoots : Finset W := Finset.univ.filter (fun c : W => (∃ x, UpAdj x c) ∧ ∀ p, ¬ UpAdj c p)
  let compD : W → Finset W := fun c => Finset.univ.filter (fun w => Relation.ReflTransGen DownAdj w c)
  let compU : W → Finset W := fun c => Finset.univ.filter (fun w => Relation.ReflTransGen UpAdj w c)
  let leavesD : W → Finset W := fun c => (compD c).filter (fun w => ∀ x, ¬ DownAdj x w)
  let leavesU : W → Finset W := fun c => (compU c).filter (fun w => ∀ x, ¬ UpAdj x w)
  obtain ⟨huniqD, hdistD, _, hdisjD, _⟩ := down_forest_structure hT hO r
  obtain ⟨huniqU, hdistU, _, hdisjU, _⟩ := down_forest_structure hT hOrev r
  
  have hsz_gen : ∀ (D0 : Digraph W) [DecidableRel D0.Adj] (hO0 : D0.IsOrientation T),
      let adj0 : W → W → Prop := fun x y => D0.Adj x y ∧ T.dist r y < T.dist r x
      let roots0 := Finset.univ.filter (fun c : W => (∃ x, adj0 x c) ∧ ∀ p, ¬ adj0 c p)
      let comp0 : W → Finset W := fun c => Finset.univ.filter (fun w => Relation.ReflTransGen adj0 w c)
      let leaves0 : W → Finset W := fun c => (comp0 c).filter (fun w => ∀ x, ¬ adj0 x w)
      ∀ c ∈ roots0, c ∈ comp0 c ∧ 1 ≤ (comp0 c).card ∧ 1 ≤ (leaves0 c).card ∧ c ∉ leaves0 c := by
    intro D0 _ hO0 adj0 roots0 comp0 leaves0 c hc
    obtain ⟨x0, hx0⟩ := (Finset.mem_filter.mp hc).2.1
    have hcm : c ∈ comp0 c := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .refl⟩
    obtain ⟨wmax, hwmax, hmax⟩ := Finset.exists_max_image (comp0 c) (T.dist r) ⟨c, hcm⟩
    have hl1 : 1 ≤ (leaves0 c).card := by
      refine Finset.one_le_card.mpr ⟨wmax, Finset.mem_filter.mpr ⟨hwmax, fun y hy => ?_⟩⟩
      have hym : y ∈ comp0 c := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .head hy (Finset.mem_filter.mp hwmax).2⟩
      have := hmax y hym; have := hy.2; omega
    have hcnl : c ∉ leaves0 c := fun h => (Finset.mem_filter.mp h).2 x0 hx0
    exact ⟨hcm, Finset.one_le_card.mpr ⟨c, hcm⟩, hl1, hcnl⟩
  have hszD := hsz_gen D hO
  have hszU := hsz_gen Drev hOrev

  have hhas_step_D : ∀ c ∈ DownRoots, ∀ w ∈ (compD c).erase c, ∃ p, DownAdj w p := by
    intro c _ w hw
    have hne : w ≠ c := (Finset.mem_erase.mp hw).1
    have hp := (Finset.mem_filter.mp (Finset.mem_erase.mp hw).2).2
    rcases Relation.ReflTransGen.cases_head hp with rfl | ⟨p, hwp, _⟩
    · exact absurd rfl hne
    · exact ⟨p, hwp⟩
  have hhas_step_U : ∀ c ∈ UpRoots, ∀ w ∈ (compU c).erase c, ∃ p, UpAdj w p := by
    intro c _ w hw
    have hne : w ≠ c := (Finset.mem_erase.mp hw).1
    have hp := (Finset.mem_filter.mp (Finset.mem_erase.mp hw).2).2
    rcases Relation.ReflTransGen.cases_head hp with rfl | ⟨p, hwp, _⟩
    · exact absurd rfl hne
    · exact ⟨p, hwp⟩
  have hno_both_step : ∀ w p1 p2, DownAdj w p1 → UpAdj w p2 → False := by
    intro w p1 p2 h1 h2
    have hwr : w ≠ r := fun h => by subst h; have := h1.2; simp only [SimpleGraph.dist_self] at this; omega
    obtain ⟨p, _, hpu⟩ := tree_exists_unique_parent hT r w hwr
    have hp1 : p1 = p := hpu p1 ⟨(hO.1 w p1 h1.1).symm, h1.2⟩
    have hp2 : p2 = p := hpu p2 ⟨(hOrev.1 w p2 h2.1).symm, h2.2⟩
    exact not_adj_rev_of_isOrientation hO h1.1 (hp1 ▸ hp2 ▸ h2.1)
  
  let NonRootD := DownRoots.biUnion (fun c => (compD c).erase c)
  let NonRootU := UpRoots.biUnion (fun c => (compU c).erase c)
  have hPart1 : (∑ c ∈ DownRoots, ((compD c).card - 1)) + (∑ c ∈ UpRoots, ((compU c).card - 1)) ≤ n - 1 := by
    have hD_eq : NonRootD.card = ∑ c ∈ DownRoots, ((compD c).card - 1) := by
      rw [Finset.card_biUnion]
      · refine Finset.sum_congr rfl (fun c hc => Finset.card_erase_of_mem (hszD c hc).1)
      · intro c1 hc1 c2 hc2 hne
        exact (hdisjD c1 hc1 c2 hc2 hne).mono (Finset.erase_subset _ _) (Finset.erase_subset _ _)
    have hU_eq : NonRootU.card = ∑ c ∈ UpRoots, ((compU c).card - 1) := by
      rw [Finset.card_biUnion]
      · refine Finset.sum_congr rfl (fun c hc => Finset.card_erase_of_mem (hszU c hc).1)
      · intro c1 hc1 c2 hc2 hne
        exact (hdisjU c1 hc1 c2 hc2 hne).mono (Finset.erase_subset _ _) (Finset.erase_subset _ _)
    have hdisj_DU : Disjoint NonRootD NonRootU := by
      refine Finset.disjoint_left.mpr (fun w hw1 hw2 => ?_)
      obtain ⟨c1, hc1, hw1'⟩ := Finset.mem_biUnion.mp hw1
      obtain ⟨c2, hc2, hw2'⟩ := Finset.mem_biUnion.mp hw2
      obtain ⟨p1, hp1⟩ := hhas_step_D c1 hc1 w hw1'
      obtain ⟨p2, hp2⟩ := hhas_step_U c2 hc2 w hw2'
      exact hno_both_step w p1 p2 hp1 hp2
    have hsub : NonRootD ∪ NonRootU ⊆ Finset.univ.erase r := by
      intro w hw
      refine Finset.mem_erase.mpr ⟨?_, Finset.mem_univ _⟩
      intro hwr
      have hrr0 : T.dist r r = 0 := SimpleGraph.dist_self
      rcases Finset.mem_union.mp hw with h1 | h2
      · obtain ⟨c1, hc1, hw1'⟩ := Finset.mem_biUnion.mp h1
        obtain ⟨p1, hp1⟩ := hhas_step_D c1 hc1 w hw1'
        have := hp1.2; rw [hwr] at this; omega
      · obtain ⟨c2, hc2, hw2'⟩ := Finset.mem_biUnion.mp h2
        obtain ⟨p2, hp2⟩ := hhas_step_U c2 hc2 w hw2'
        have := hp2.2; rw [hwr] at this; omega
    have hcard := Finset.card_le_card hsub
    rw [Finset.card_union_of_disjoint hdisj_DU, hD_eq, hU_eq,
      Finset.card_erase_of_mem (Finset.mem_univ r), Finset.card_univ, hW] at hcard
    exact hcard
  
  let LeavesW := Finset.univ.filter (fun w : W =>
    (Finset.univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card = 1)
  let AllLD := DownRoots.biUnion leavesD
  let AllLU := UpRoots.biUnion leavesU
  have hPart2 : (∑ c ∈ DownRoots, ((leavesD c).card - 1)) + (∑ c ∈ UpRoots, ((leavesU c).card - 1)) + 2 ≤
      LeavesW.card := by
    have hLD_eq : AllLD.card = ∑ c ∈ DownRoots, (leavesD c).card := by
      rw [Finset.card_biUnion]
      intro c1 hc1 c2 hc2 hne
      exact (hdisjD c1 hc1 c2 hc2 hne).mono (Finset.filter_subset _ _) (Finset.filter_subset _ _)
    have hLU_eq : AllLU.card = ∑ c ∈ UpRoots, (leavesU c).card := by
      rw [Finset.card_biUnion]
      intro c1 hc1 c2 hc2 hne
      exact (hdisjU c1 hc1 c2 hc2 hne).mono (Finset.filter_subset _ _) (Finset.filter_subset _ _)
    have hdisj_L : Disjoint AllLD AllLU := by
      refine Finset.disjoint_left.mpr (fun w hw1 hw2 => ?_)
      obtain ⟨c1, hc1, hw1'⟩ := Finset.mem_biUnion.mp hw1
      obtain ⟨c2, hc2, hw2'⟩ := Finset.mem_biUnion.mp hw2
      have hne1 : w ≠ c1 := fun h => (hszD c1 hc1).2.2.2 (h ▸ hw1')
      have hne2 : w ≠ c2 := fun h => (hszU c2 hc2).2.2.2 (h ▸ hw2')
      obtain ⟨p1, hp1⟩ := hhas_step_D c1 hc1 w (Finset.mem_erase.mpr ⟨hne1, (Finset.mem_filter.mp hw1').1⟩)
      obtain ⟨p2, hp2⟩ := hhas_step_U c2 hc2 w (Finset.mem_erase.mpr ⟨hne2, (Finset.mem_filter.mp hw2').1⟩)
      exact hno_both_step w p1 p2 hp1 hp2
    
    have hsub_L : AllLD ∪ AllLU ⊆ LeavesW.erase r ∪ (DownRoots.erase r ∪ UpRoots.erase r) := by
      intro w hw
      have hwr : w ≠ r := by
        intro hweq
        have hrr0 : T.dist r r = 0 := SimpleGraph.dist_self
        rcases Finset.mem_union.mp hw with h1 | h2
        · obtain ⟨c1, hc1, hw1'⟩ := Finset.mem_biUnion.mp h1
          have hne1 : w ≠ c1 := fun h => (hszD c1 hc1).2.2.2 (h ▸ hw1')
          obtain ⟨p1, hp1⟩ := hhas_step_D c1 hc1 w (Finset.mem_erase.mpr ⟨hne1, (Finset.mem_filter.mp hw1').1⟩)
          have := hp1.2; rw [hweq] at this; omega
        · obtain ⟨c2, hc2, hw2'⟩ := Finset.mem_biUnion.mp h2
          have hne2 : w ≠ c2 := fun h => (hszU c2 hc2).2.2.2 (h ▸ hw2')
          obtain ⟨p2, hp2⟩ := hhas_step_U c2 hc2 w (Finset.mem_erase.mpr ⟨hne2, (Finset.mem_filter.mp hw2').1⟩)
          have := hp2.2; rw [hweq] at this; omega
      by_cases hwL : w ∈ LeavesW
      · exact Finset.mem_union_left _ (Finset.mem_erase.mpr ⟨hwr, hwL⟩)
      · refine Finset.mem_union_right _ ?_
        
        have hex_child : ∃ x : W, T.Adj w x ∧ T.dist r w < T.dist r x := by
          have hdeg_eq : (Finset.univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card =
              (Finset.univ.filter (fun z : W => T.Adj w z)).card := by
            congr 1; ext z; simp only [Finset.mem_filter, Finset.mem_univ, true_and]
            exact ⟨fun h => by rcases h with h1 | h2; exact hO.1 w z h1; exact (hO.1 z w h2).symm,
              fun h => adj_or_rev_of_isOrientation hO h⟩
          have hne1 : (Finset.univ.filter (fun z : W => T.Adj w z)).card ≠ 1 := fun h1 =>
            hwL (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hdeg_eq.trans h1⟩)
          obtain ⟨p, ⟨hTpw, hdist_pw⟩, hpu⟩ := tree_exists_unique_parent hT r w hwr
          have hp_mem : p ∈ Finset.univ.filter (fun z : W => T.Adj w z) :=
            Finset.mem_filter.mpr ⟨Finset.mem_univ _, hTpw.symm⟩
          have hpos : 1 ≤ (Finset.univ.filter (fun z : W => T.Adj w z)).card :=
            Finset.one_le_card.mpr ⟨p, hp_mem⟩
          have hrem : ((Finset.univ.filter (fun z : W => T.Adj w z)).erase p).Nonempty := by
            refine Finset.card_pos.mp ?_; rw [Finset.card_erase_of_mem hp_mem]; omega
          obtain ⟨x, hx⟩ := hrem
          have hxne : x ≠ p := (Finset.mem_erase.mp hx).1
          have hTwx : T.Adj w x := (Finset.mem_filter.mp (Finset.mem_erase.mp hx).2).2
          rcases hT.dist_eq_dist_add_one_of_adj r hTwx with h1 | h2
          · exact absurd (hpu x ⟨hTwx.symm, by omega⟩) hxne
          · exact ⟨x, hTwx, by omega⟩
        obtain ⟨x, hTwx, hdist_wx⟩ := hex_child
        rcases Finset.mem_union.mp hw with h1 | h2
        · 
          obtain ⟨c1, hc1, hw1'⟩ := Finset.mem_biUnion.mp h1
          have hne1 : w ≠ c1 := fun h => (hszD c1 hc1).2.2.2 (h ▸ hw1')
          obtain ⟨p1, hp1⟩ := hhas_step_D c1 hc1 w (Finset.mem_erase.mpr ⟨hne1, (Finset.mem_filter.mp hw1').1⟩)
          have hno_in_D : ∀ y, ¬ DownAdj y w := (Finset.mem_filter.mp hw1').2
          have hUxw : UpAdj x w := by
            rcases adj_or_rev_of_isOrientation hO hTwx with h | h
            · exact ⟨h, hdist_wx⟩
            · exact absurd ⟨h, hdist_wx⟩ (hno_in_D x)
          refine Finset.mem_union_right _ (Finset.mem_erase.mpr ⟨hwr, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ⟨x, hUxw⟩, ?_⟩⟩)
          intro p2 hp2; exact hno_both_step w p1 p2 hp1 hp2
        · 
          obtain ⟨c2, hc2, hw2'⟩ := Finset.mem_biUnion.mp h2
          have hne2 : w ≠ c2 := fun h => (hszU c2 hc2).2.2.2 (h ▸ hw2')
          obtain ⟨p2, hp2⟩ := hhas_step_U c2 hc2 w (Finset.mem_erase.mpr ⟨hne2, (Finset.mem_filter.mp hw2').1⟩)
          have hno_in_U : ∀ y, ¬ UpAdj y w := (Finset.mem_filter.mp hw2').2
          have hDxw : DownAdj x w := by
            rcases adj_or_rev_of_isOrientation hO hTwx with h | h
            · exact absurd ⟨h, hdist_wx⟩ (hno_in_U x)
            · exact ⟨h, hdist_wx⟩
          refine Finset.mem_union_left _ (Finset.mem_erase.mpr ⟨hwr, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ⟨x, hDxw⟩, ?_⟩⟩)
          intro p1 hp1; exact hno_both_step w p1 p2 hp1 hp2
    
    have hr_in_root : r ∈ DownRoots ∨ r ∈ UpRoots := by
      obtain ⟨v1, v2, hv12⟩ := Fintype.one_lt_card_iff.mp (by omega : 1 < Fintype.card W)
      have hex_ne : ∃ v0 : W, v0 ≠ r := by
        by_cases h1 : v1 = r; exact ⟨v2, fun h => hv12 (h1.trans h.symm)⟩; exact ⟨v1, h1⟩
      obtain ⟨v0, hv0⟩ := hex_ne
      obtain ⟨p⟩ := hT.connected r v0
      cases p with
      | nil => exact absurd rfl hv0
      | @cons _ x _ hTrx _ =>
        have hrr0 : T.dist r r = 0 := SimpleGraph.dist_self
        have hlt : T.dist r r < T.dist r x := by
          rcases hT.dist_eq_dist_add_one_of_adj r hTrx with h1 | h2 <;> omega
        rcases adj_or_rev_of_isOrientation hO hTrx with h | h
        · exact Or.inr (Finset.mem_filter.mpr ⟨Finset.mem_univ _, ⟨x, h, hlt⟩, fun q hq => by have := hq.2; omega⟩)
        · exact Or.inl (Finset.mem_filter.mpr ⟨Finset.mem_univ _, ⟨x, h, hlt⟩, fun q hq => by have := hq.2; omega⟩)
    have herase_le : (DownRoots.erase r).card + (UpRoots.erase r).card + 1 ≤ DownRoots.card + UpRoots.card := by
      rcases hr_in_root with hrD | hrU
      · rw [Finset.card_erase_of_mem hrD]
        have h1 : 1 ≤ DownRoots.card := Finset.one_le_card.mpr ⟨r, hrD⟩
        have h2 : (UpRoots.erase r).card ≤ UpRoots.card := Finset.card_erase_le
        omega
      · rw [Finset.card_erase_of_mem hrU]
        have h1 : 1 ≤ UpRoots.card := Finset.one_le_card.mpr ⟨r, hrU⟩
        have h2 : (DownRoots.erase r).card ≤ DownRoots.card := Finset.card_erase_le
        omega
    have hsumD_sub : (∑ c ∈ DownRoots, ((leavesD c).card - 1)) + DownRoots.card = ∑ c ∈ DownRoots, (leavesD c).card := by
      have h1 : DownRoots.card = ∑ _c ∈ DownRoots, (1 : ℕ) := by simp
      rw [h1, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun c hc => ?_)
      have hl : 1 ≤ (leavesD c).card := (hszD c hc).2.2.1
      exact Nat.sub_add_cancel hl
    have hsumU_sub : (∑ c ∈ UpRoots, ((leavesU c).card - 1)) + UpRoots.card = ∑ c ∈ UpRoots, (leavesU c).card := by
      have h1 : UpRoots.card = ∑ _c ∈ UpRoots, (1 : ℕ) := by simp
      rw [h1, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun c hc => ?_)
      have hl : 1 ≤ (leavesU c).card := (hszU c hc).2.2.1
      exact Nat.sub_add_cancel hl
    have hsave : (LeavesW.erase r).card + (DownRoots.erase r).card + (UpRoots.erase r).card + 2 ≤
        LeavesW.card + DownRoots.card + UpRoots.card := by
      rcases hr_good with hr_leaf | ⟨⟨s, hsr⟩, ⟨t, hrt⟩⟩
      · have hr_memL : r ∈ LeavesW := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hr_leaf⟩
        have hLer_card : (LeavesW.erase r).card + 1 = LeavesW.card := by
          rw [Finset.card_erase_of_mem hr_memL]
          exact Nat.sub_add_cancel (Finset.one_le_card.mpr ⟨r, hr_memL⟩)
        exact (by intros; omega : ∀ a b c d e f : ℕ, a + 1 = d → b + c + 1 ≤ e + f → a + b + c + 2 ≤ d + e + f)
          _ _ _ _ _ _ hLer_card herase_le
      · have hrr0 : T.dist r r = 0 := SimpleGraph.dist_self
        have hlt_s : T.dist r r < T.dist r s := by
          rcases hT.dist_eq_dist_add_one_of_adj r (hO.1 s r hsr).symm with h1 | h2 <;> omega
        have hlt_t : T.dist r r < T.dist r t := by
          rcases hT.dist_eq_dist_add_one_of_adj r (hO.1 r t hrt) with h1 | h2 <;> omega
        have hrD : r ∈ DownRoots :=
          Finset.mem_filter.mpr ⟨Finset.mem_univ _, ⟨s, hsr, hlt_s⟩, fun q hq => by have := hq.2; omega⟩
        have hrU : r ∈ UpRoots :=
          Finset.mem_filter.mpr ⟨Finset.mem_univ _, ⟨t, hrt, hlt_t⟩, fun q hq => by have := hq.2; omega⟩
        have hDer : (DownRoots.erase r).card + 1 = DownRoots.card := by
          rw [Finset.card_erase_of_mem hrD]; exact Nat.sub_add_cancel (Finset.one_le_card.mpr ⟨r, hrD⟩)
        have hUer : (UpRoots.erase r).card + 1 = UpRoots.card := by
          rw [Finset.card_erase_of_mem hrU]; exact Nat.sub_add_cancel (Finset.one_le_card.mpr ⟨r, hrU⟩)
        have hLer : (LeavesW.erase r).card ≤ LeavesW.card := Finset.card_erase_le
        exact (by intros; omega : ∀ a b c d e f : ℕ, a ≤ d → b + 1 = e → c + 1 = f → a + b + c + 2 ≤ d + e + f)
          _ _ _ _ _ _ hLer hDer hUer
    have hc1 := Finset.card_le_card hsub_L
    have hc2 := Finset.card_union_le (LeavesW.erase r) (DownRoots.erase r ∪ UpRoots.erase r)
    have hc3 := Finset.card_union_le (DownRoots.erase r) (UpRoots.erase r)
    rw [Finset.card_union_of_disjoint hdisj_L, hLD_eq, hLU_eq] at hc1
    have harith : ∀ a b c d e f g h i j k : ℕ,
        a + c = e → b + d = f → e + f ≤ g → g ≤ h + i → i ≤ j + k →
        h + j + k + 2 ≤ LeavesW.card + c + d → a + b + 2 ≤ LeavesW.card := by
      intros; omega
    exact harith _ _ _ _ _ _ _ _ _ _ _ hsumD_sub hsumU_sub hc1 hc2 hc3 hsave
  
  have hsplitD : (∑ c ∈ DownRoots, ((compD c).card + (leavesD c).card - 2)) =
      (∑ c ∈ DownRoots, ((compD c).card - 1)) + (∑ c ∈ DownRoots, ((leavesD c).card - 1)) := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun c hc => ?_)
    have h1 : 1 ≤ (compD c).card := (hszD c hc).2.1
    have h2 : 1 ≤ (leavesD c).card := (hszD c hc).2.2.1
    omega
  have hsplitU : (∑ c ∈ UpRoots, ((compU c).card + (leavesU c).card - 2)) =
      (∑ c ∈ UpRoots, ((compU c).card - 1)) + (∑ c ∈ UpRoots, ((leavesU c).card - 1)) := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun c hc => ?_)
    have h1 : 1 ≤ (compU c).card := (hszU c hc).2.1
    have h2 : 1 ≤ (leavesU c).card := (hszU c hc).2.2.1
    omega
  have hgoalD : (∑ c ∈ Finset.univ.filter (fun c : W =>
        (∃ x : W, D.Adj x c ∧ T.dist r c < T.dist r x) ∧
        (∀ p : W, ¬ (D.Adj c p ∧ T.dist r p < T.dist r c))),
      ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r y < T.dist r x) w c)).card +
       ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r y < T.dist r x) w c)).filter
         (fun w => ∀ x : W, ¬ (D.Adj x w ∧ T.dist r w < T.dist r x))).card - 2)) =
      ∑ c ∈ DownRoots, ((compD c).card + (leavesD c).card - 2) := by
    refine Finset.sum_congr (by ext c; simp only [DownRoots, DownAdj, Finset.mem_filter, Finset.mem_univ, true_and]) (fun c _ => ?_)
    congr 1
  have hgoalU : (∑ c ∈ Finset.univ.filter (fun c : W =>
        (∃ x : W, D.Adj c x ∧ T.dist r c < T.dist r x) ∧
        (∀ p : W, ¬ (D.Adj p c ∧ T.dist r p < T.dist r c))),
      ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj y x ∧ T.dist r y < T.dist r x) w c)).card +
       ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj y x ∧ T.dist r y < T.dist r x) w c)).filter
         (fun w => ∀ x : W, ¬ (D.Adj w x ∧ T.dist r w < T.dist r x))).card - 2)) =
      ∑ c ∈ UpRoots, ((compU c).card + (leavesU c).card - 2) := by
    refine Finset.sum_congr (by ext c; simp only [UpRoots, UpAdj, Drev, Finset.mem_filter, Finset.mem_univ, true_and]) (fun c _ => ?_)
    congr 1
  have hfin : ∀ a b c d k : ℕ, 2 ≤ n → a + b ≤ n - 1 → c + d + 2 ≤ k → (a + c) + (b + d) ≤ n + k - 3 := by
    intros; omega
  rw [hgoalD, hgoalU, hsplitD, hsplitU]
  exact hfin _ _ _ _ _ hn hPart1 hPart2

lemma dross_havet_gamma_lt_of_in_neighbor
    {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    {T : SimpleGraph W} (hT : T.IsTree) (hO : D.IsOrientation T)
    {s r : W} (hDsr : D.Adj s r) :
    let gammaAt : W → ℕ := fun r0 =>
      ∑ c ∈ Finset.univ.filter (fun c : W =>
          (∃ x : W, D.Adj x c ∧ T.dist r0 c < T.dist r0 x) ∧
          (∀ p : W, ¬ (D.Adj c p ∧ T.dist r0 p < T.dist r0 c))),
        ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r0 y < T.dist r0 x) w c)).card +
         ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r0 y < T.dist r0 x) w c)).filter
           (fun w => ∀ x : W, ¬ (D.Adj x w ∧ T.dist r0 w < T.dist r0 x))).card - 2)
    gammaAt s < gammaAt r := by
  intro gammaAt
  have hTsr : T.Adj s r := hO.1 s r hDsr
  have hsr_ne : s ≠ r := T.ne_of_adj hTsr
  let adjR : W → W → Prop := fun x y => D.Adj x y ∧ T.dist r y < T.dist r x
  let adjS : W → W → Prop := fun x y => D.Adj x y ∧ T.dist s y < T.dist s x
  let rootsR := Finset.univ.filter (fun c : W => (∃ x, adjR x c) ∧ ∀ p, ¬ adjR c p)
  let rootsS := Finset.univ.filter (fun c : W => (∃ x, adjS x c) ∧ ∀ p, ¬ adjS c p)
  let compR : W → Finset W := fun c => Finset.univ.filter (fun w => Relation.ReflTransGen adjR w c)
  let compS : W → Finset W := fun c => Finset.univ.filter (fun w => Relation.ReflTransGen adjS w c)
  let leavesR : W → Finset W := fun c => (compR c).filter (fun w => ∀ x, ¬ adjR x w)
  let leavesS : W → Finset W := fun c => (compS c).filter (fun w => ∀ x, ¬ adjS x w)
  obtain ⟨huniqR, _, _, hdisjR, _⟩ := down_forest_structure hT hO r
  obtain ⟨_, _, htopS, _, _⟩ := down_forest_structure hT hO s
  have hrr0 : T.dist r r = 0 := SimpleGraph.dist_self
  have hss0 : T.dist s s = 0 := SimpleGraph.dist_self
  have hadjR_sr : adjR s r := ⟨hDsr, by rcases hT.dist_eq_dist_add_one_of_adj r hTsr with h1 | h2 <;> omega⟩
  have hnot_adjS_sr : ¬ adjS s r := fun h => by have := h.2; omega
  
  have hadjS_iff : ∀ x y : W, adjS x y ↔ adjR x y ∧ ¬ (x = s ∧ y = r) := by
    intro x y
    by_cases h1 : x = s ∧ y = r
    · rcases h1 with ⟨rfl, rfl⟩; exact ⟨fun h => absurd h hnot_adjS_sr, fun h => absurd ⟨rfl, rfl⟩ h.2⟩
    · by_cases h2 : x = r ∧ y = s
      · rcases h2 with ⟨rfl, rfl⟩
        exact ⟨fun h => absurd h.1 (not_adj_rev_of_isOrientation hO hDsr),
          fun h => absurd h.1.1 (not_adj_rev_of_isOrientation hO hDsr)⟩
      · constructor
        · intro h; exact ⟨⟨h.1, (tree_dist_lt_iff_of_adj_root hT hTsr (hO.1 x y h.1) h1 h2).mp h.2⟩, h1⟩
        · intro h; exact ⟨h.1.1, (tree_dist_lt_iff_of_adj_root hT hTsr (hO.1 x y h.1.1) h1 h2).mpr h.1.2⟩
  have hr_rootR : r ∈ rootsR :=
    Finset.mem_filter.mpr ⟨Finset.mem_univ _, ⟨s, hadjR_sr⟩, fun p hp => by have := hp.2; omega⟩
  have hno_out_rS : ∀ p, ¬ adjS r p := fun p hp => by
    have := ((hadjS_iff r p).mp hp).1.2; omega
  have hno_out_sS : ∀ p, ¬ adjS s p := fun p hp => by
    have h1 := (hadjS_iff s p).mp hp
    exact h1.2 ⟨rfl, huniqR s p r h1.1 hadjR_sr⟩
  
  have hpath_imp : ∀ x y, Relation.ReflTransGen adjS x y → Relation.ReflTransGen adjR x y :=
    Relation.ReflTransGen.mono (fun x y h => ((hadjS_iff x y).mp h).1)
  have hother_eq : ∀ c ∈ rootsR.erase r,
      c ∈ rootsS ∧ compS c = compR c ∧ leavesS c = leavesR c := by
    intro c hc
    have hcr : c ≠ r := (Finset.mem_erase.mp hc).1
    have hcR : c ∈ rootsR := (Finset.mem_erase.mp hc).2
    have hdisj_cr : Disjoint (compR c) (compR r) := hdisjR c hcR r hr_rootR hcr
    have hs_in_r : s ∈ compR r := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .single hadjR_sr⟩
    have hr_in_r : r ∈ compR r := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .refl⟩
    have hnot_sr : ∀ w ∈ compR c, w ≠ s ∧ w ≠ r := fun w hw =>
      ⟨fun h => Finset.disjoint_left.mp hdisj_cr hw (h ▸ hs_in_r),
       fun h => Finset.disjoint_left.mp hdisj_cr hw (h ▸ hr_in_r)⟩
    have hcS : c ∈ rootsS := by
      obtain ⟨x, hxc⟩ := (Finset.mem_filter.mp hcR).2.1
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,
        ⟨x, (hadjS_iff x c).mpr ⟨hxc, fun h => hcr h.2⟩⟩,
        fun p hp => (Finset.mem_filter.mp hcR).2.2 p ((hadjS_iff c p).mp hp).1⟩
    have hcomp_eq : compS c = compR c := by
      ext w
      simp only [compS, compR, Finset.mem_filter, Finset.mem_univ, true_and]
      refine ⟨hpath_imp w c, fun hp => ?_⟩
      induction hp using Relation.ReflTransGen.head_induction_on with
      | refl => exact .refl
      | @head a b hab hbc ih =>
        have ha_mem : a ∈ compR c := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .head hab hbc⟩
        have ha_ne_s : a ≠ s := (hnot_sr a ha_mem).1
        exact .head ((hadjS_iff a b).mpr ⟨hab, fun h => ha_ne_s h.1⟩) ih
    have hleaves_eq : leavesS c = leavesR c := by
      ext w
      simp only [leavesS, leavesR, hcomp_eq, Finset.mem_filter]
      refine ⟨fun ⟨hw, hno⟩ => ⟨hw, fun x hxw => hno x ((hadjS_iff x w).mpr ⟨hxw, fun h => (hnot_sr w hw).2 h.2⟩)⟩,
        fun ⟨hw, hno⟩ => ⟨hw, fun x hxw => hno x ((hadjS_iff x w).mp hxw).1⟩⟩
    exact ⟨hcS, hcomp_eq, hleaves_eq⟩
  
  have hrootsS_sub : rootsS ⊆ rootsR.erase r ∪ ({r, s} : Finset W).filter (fun c => c ∈ rootsS) := by
    intro c hcS
    by_cases hcr : c = r
    · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨by simp [hcr], hcS⟩)
    · by_cases hcs : c = s
      · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨by simp [hcs], hcS⟩)
      · refine Finset.mem_union_left _ (Finset.mem_erase.mpr ⟨hcr, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_, ?_⟩⟩)
        · obtain ⟨x, hxc⟩ := (Finset.mem_filter.mp hcS).2.1
          exact ⟨x, ((hadjS_iff x c).mp hxc).1⟩
        · intro p hp
          exact (Finset.mem_filter.mp hcS).2.2 p ((hadjS_iff c p).mpr ⟨hp, fun h => hcs h.1⟩)
  have hrootsS_eq : rootsS = rootsR.erase r ∪ ({r, s} : Finset W).filter (fun c => c ∈ rootsS) := by
    refine Finset.Subset.antisymm hrootsS_sub (Finset.union_subset ?_ (fun c hc => (Finset.mem_filter.mp hc).2))
    intro c hc; exact (hother_eq c hc).1
  have hdisj_rs : Disjoint (rootsR.erase r) (({r, s} : Finset W).filter (fun c => c ∈ rootsS)) := by
    refine Finset.disjoint_left.mpr (fun c hc1 hc2 => ?_)
    have hcr : c ≠ r := (Finset.mem_erase.mp hc1).1
    have hmem := (Finset.mem_filter.mp hc2).1
    simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
    rcases hmem with rfl | rfl
    · exact hcr rfl
    · exact (Finset.mem_filter.mp (Finset.mem_erase.mp hc1).2).2.2 r hadjR_sr
  
  have hAr_sub : compS r ⊆ compR r := fun w hw =>
    Finset.mem_filter.mpr ⟨Finset.mem_univ _, hpath_imp w r (Finset.mem_filter.mp hw).2⟩
  have hAs_sub : compS s ⊆ compR r := fun w hw =>
    Finset.mem_filter.mpr ⟨Finset.mem_univ _, (hpath_imp w s (Finset.mem_filter.mp hw).2).tail hadjR_sr⟩
  have hdisj_ArAs : Disjoint (compS r) (compS s) := by
    refine Finset.disjoint_left.mpr (fun w hwr hws => ?_)
    obtain ⟨c0, _, hc0u⟩ := htopS w
    exact hsr_ne.symm ((hc0u r ⟨(Finset.mem_filter.mp hwr).2, hno_out_rS⟩).trans
      (hc0u s ⟨(Finset.mem_filter.mp hws).2, hno_out_sS⟩).symm)
  have hr_in_Ar : r ∈ compS r := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .refl⟩
  have hs_in_As : s ∈ compS s := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .refl⟩
  have hcard_ArAs : (compS r).card + (compS s).card ≤ (compR r).card := by
    rw [← Finset.card_union_of_disjoint hdisj_ArAs]
    exact Finset.card_le_card (Finset.union_subset hAr_sub hAs_sub)
  have hAr_pos : 1 ≤ (compS r).card := Finset.one_le_card.mpr ⟨r, hr_in_Ar⟩
  have hAs_pos : 1 ≤ (compS s).card := Finset.one_le_card.mpr ⟨s, hs_in_As⟩
  have hLr_sub : r ∈ rootsS → leavesS r ⊆ leavesR r := by
    intro hrS w hw
    have hw' := Finset.mem_filter.mp hw
    have hwr : w ≠ r := by
      rintro rfl; obtain ⟨x, hxr⟩ := (Finset.mem_filter.mp hrS).2.1; exact hw'.2 x hxr
    exact Finset.mem_filter.mpr ⟨hAr_sub hw'.1, fun x hxw => hw'.2 x ((hadjS_iff x w).mpr ⟨hxw, fun h => hwr h.2⟩)⟩
  have hLs_sub : leavesS s ⊆ leavesR r := by
    intro w hw
    have hw' := Finset.mem_filter.mp hw
    have hwr : w ≠ r := fun h => Finset.disjoint_left.mp hdisj_ArAs hr_in_Ar (h ▸ hw'.1)
    exact Finset.mem_filter.mpr ⟨hAs_sub hw'.1, fun x hxw => hw'.2 x ((hadjS_iff x w).mpr ⟨hxw, fun h => hwr h.2⟩)⟩
  have hdisj_LrLs : Disjoint (leavesS r) (leavesS s) :=
    hdisj_ArAs.mono (Finset.filter_subset _ _) (Finset.filter_subset _ _)
  have hA_ge2 : 2 ≤ (compR r).card := by omega
  have hL_ge1 : 1 ≤ (leavesR r).card := by
    obtain ⟨wmax, hwmax, hmax⟩ := Finset.exists_max_image (compR r) (T.dist r) ⟨r, hAr_sub hr_in_Ar⟩
    refine Finset.one_le_card.mpr ⟨wmax, Finset.mem_filter.mpr ⟨hwmax, fun y hy => ?_⟩⟩
    have hym : y ∈ compR r := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .head hy (Finset.mem_filter.mp hwmax).2⟩
    have := hmax y hym; have := hy.2; omega
  
  have hgammaR : gammaAt r = (∑ c ∈ rootsR.erase r, ((compR c).card + (leavesR c).card - 2)) +
      ((compR r).card + (leavesR r).card - 2) := by
    change (∑ c ∈ rootsR, ((compR c).card + (leavesR c).card - 2)) = _
    rw [← Finset.sum_erase_add _ _ hr_rootR]
  have hgammaS : gammaAt s = (∑ c ∈ rootsR.erase r, ((compR c).card + (leavesR c).card - 2)) +
      ∑ c ∈ ({r, s} : Finset W).filter (fun c => c ∈ rootsS), ((compS c).card + (leavesS c).card - 2) := by
    change (∑ c ∈ rootsS, ((compS c).card + (leavesS c).card - 2)) = _
    conv_lhs => rw [hrootsS_eq]
    rw [Finset.sum_union hdisj_rs]
    congr 1
    refine Finset.sum_congr rfl (fun c hc => ?_)
    have ⟨_, h1, h2⟩ := hother_eq c hc; rw [h1, h2]
  have htail_lt : (∑ c ∈ ({r, s} : Finset W).filter (fun c => c ∈ rootsS), ((compS c).card + (leavesS c).card - 2)) <
      (compR r).card + (leavesR r).card - 2 := by
    by_cases hrS : r ∈ rootsS <;> by_cases hsS : s ∈ rootsS
    · have hfilt : ({r, s} : Finset W).filter (fun c => c ∈ rootsS) = {r, s} := by
        ext c; simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
        exact ⟨fun h => h.1, fun h => ⟨h, by rcases h with rfl | rfl <;> assumption⟩⟩
      rw [hfilt, Finset.sum_pair hsr_ne.symm]
      have hLsum : (leavesS r).card + (leavesS s).card ≤ (leavesR r).card := by
        rw [← Finset.card_union_of_disjoint hdisj_LrLs]
        exact Finset.card_le_card (Finset.union_subset (hLr_sub hrS) hLs_sub)
      have hAr_ge2 : 2 ≤ (compS r).card := by
        obtain ⟨x, hxr⟩ := (Finset.mem_filter.mp hrS).2.1
        have hxr_ne : x ≠ r := fun h => by subst h; exact lt_irrefl _ hxr.2
        have hx_mem : x ∈ compS r := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .single hxr⟩
        have hsub : ({x, r} : Finset W) ⊆ compS r := by
          intro w hw; simp only [Finset.mem_insert, Finset.mem_singleton] at hw
          rcases hw with rfl | rfl <;> assumption
        have := Finset.card_le_card hsub; rw [Finset.card_pair hxr_ne] at this; exact this
      have hAs_ge2 : 2 ≤ (compS s).card := by
        obtain ⟨x, hxs⟩ := (Finset.mem_filter.mp hsS).2.1
        have hxs_ne : x ≠ s := fun h => by subst h; exact lt_irrefl _ hxs.2
        have hx_mem : x ∈ compS s := Finset.mem_filter.mpr ⟨Finset.mem_univ _, .single hxs⟩
        have hsub : ({x, s} : Finset W) ⊆ compS s := by
          intro w hw; simp only [Finset.mem_insert, Finset.mem_singleton] at hw
          rcases hw with rfl | rfl <;> assumption
        have := Finset.card_le_card hsub; rw [Finset.card_pair hxs_ne] at this; exact this
      omega
    · have hfilt : ({r, s} : Finset W).filter (fun c => c ∈ rootsS) = {r} := by
        ext c; simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
        exact ⟨fun ⟨h1, h2⟩ => h1.resolve_right (fun h => hsS (h ▸ h2)), fun h => ⟨Or.inl h, h ▸ hrS⟩⟩
      rw [hfilt, Finset.sum_singleton]
      have hLle := Finset.card_le_card (hLr_sub hrS)
      omega
    · have hfilt : ({r, s} : Finset W).filter (fun c => c ∈ rootsS) = {s} := by
        ext c; simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
        exact ⟨fun ⟨h1, h2⟩ => h1.resolve_left (fun h => hrS (h ▸ h2)), fun h => ⟨Or.inr h, h ▸ hsS⟩⟩
      rw [hfilt, Finset.sum_singleton]
      have hLle := Finset.card_le_card hLs_sub
      omega
    · have hfilt : ({r, s} : Finset W).filter (fun c => c ∈ rootsS) = ∅ := by
        ext c; simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton, Finset.notMem_empty, iff_false]
        rintro ⟨rfl | rfl, h2⟩ <;> contradiction
      rw [hfilt, Finset.sum_empty]; omega
  omega

lemma dross_havet_embed_of_exists_gamma_le {n : ℕ} (hn : 2 ≤ n)
    {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (hW : Fintype.card W = n) {T : SimpleGraph W} (hT : T.IsTree) (hO : D.IsOrientation T)
    {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj]
    (hG : G.IsTournament) (g : ℕ)
    (hm : n + (Finset.univ.filter (fun w : W =>
        (Finset.univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card = 1)).card + g ≤
      Fintype.card V + 1)
    (hex : ∃ r1 : W,
      (∑ c ∈ Finset.univ.filter (fun c : W =>
          (∃ x : W, D.Adj x c ∧ T.dist r1 c < T.dist r1 x) ∧
          (∀ p : W, ¬ (D.Adj c p ∧ T.dist r1 p < T.dist r1 c))),
        ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r1 y < T.dist r1 x) w c)).card +
         ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r1 y < T.dist r1 x) w c)).filter
           (fun w => ∀ x : W, ¬ (D.Adj x w ∧ T.dist r1 w < T.dist r1 x))).card - 2)) ≤ g ∨
      (∑ c ∈ Finset.univ.filter (fun c : W =>
          (∃ x : W, D.Adj c x ∧ T.dist r1 c < T.dist r1 x) ∧
          (∀ p : W, ¬ (D.Adj p c ∧ T.dist r1 p < T.dist r1 c))),
        ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj y x ∧ T.dist r1 y < T.dist r1 x) w c)).card +
         ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj y x ∧ T.dist r1 y < T.dist r1 x) w c)).filter
           (fun w => ∀ x : W, ¬ (D.Adj w x ∧ T.dist r1 w < T.dist r1 x))).card - 2)) ≤ g) :
    Embeds D G := by
  let Drev : Digraph W := ⟨fun x y => D.Adj y x⟩
  have hOrev : Drev.IsOrientation T :=
    ⟨fun x y h => (hO.1 y x h).symm, fun x y h => hO.2 y x h.symm⟩
  let gammaD : W → ℕ := fun r0 =>
    ∑ c ∈ Finset.univ.filter (fun c : W =>
        (∃ x : W, D.Adj x c ∧ T.dist r0 c < T.dist r0 x) ∧
        (∀ p : W, ¬ (D.Adj c p ∧ T.dist r0 p < T.dist r0 c))),
      ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r0 y < T.dist r0 x) w c)).card +
       ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj x y ∧ T.dist r0 y < T.dist r0 x) w c)).filter
         (fun w => ∀ x : W, ¬ (D.Adj x w ∧ T.dist r0 w < T.dist r0 x))).card - 2)
  let gammaU : W → ℕ := fun r0 =>
    ∑ c ∈ Finset.univ.filter (fun c : W =>
        (∃ x : W, Drev.Adj x c ∧ T.dist r0 c < T.dist r0 x) ∧
        (∀ p : W, ¬ (Drev.Adj c p ∧ T.dist r0 p < T.dist r0 c))),
      ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => Drev.Adj x y ∧ T.dist r0 y < T.dist r0 x) w c)).card +
       ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => Drev.Adj x y ∧ T.dist r0 y < T.dist r0 x) w c)).filter
         (fun w => ∀ x : W, ¬ (Drev.Adj x w ∧ T.dist r0 w < T.dist r0 x))).card - 2)
  have hW_ne : (Finset.univ : Finset W).Nonempty := Finset.card_pos.mp (by rw [Finset.card_univ, hW]; omega)
  obtain ⟨r0, _, hr0_min⟩ := Finset.exists_min_image Finset.univ (fun r => min (gammaD r) (gammaU r)) hW_ne
  obtain ⟨r1, hr1⟩ := hex
  have hmin_le : min (gammaD r0) (gammaU r0) ≤ g := by
    have h1 := hr0_min r1 (Finset.mem_univ r1)
    rcases hr1 with hD | hU
    · exact le_trans h1 (le_trans (min_le_left _ _) hD)
    · have hU_eq : gammaU r1 = (∑ c ∈ Finset.univ.filter (fun c : W =>
            (∃ x : W, D.Adj c x ∧ T.dist r1 c < T.dist r1 x) ∧
            (∀ p : W, ¬ (D.Adj p c ∧ T.dist r1 p < T.dist r1 c))),
          ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj y x ∧ T.dist r1 y < T.dist r1 x) w c)).card +
           ((Finset.univ.filter (fun w : W => Relation.ReflTransGen (fun x y => D.Adj y x ∧ T.dist r1 y < T.dist r1 x) w c)).filter
             (fun w => ∀ x : W, ¬ (D.Adj w x ∧ T.dist r1 w < T.dist r1 x))).card - 2)) := by
        refine Finset.sum_congr (by ext c; simp only [Drev, Finset.mem_filter, Finset.mem_univ, true_and]) (fun c _ => ?_)
        congr 1
      exact le_trans h1 (le_trans (min_le_right _ _) (hU_eq ▸ hU))
  let k := (Finset.univ.filter (fun w : W =>
      (Finset.univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card = 1)).card
  have hcontra : ∀ a b c : ℕ, a < b → b ≤ c → c ≤ a → False := by intros; omega
  by_cases hle : gammaD r0 ≤ gammaU r0
  · have hr0_src : ∀ x : W, ¬ D.Adj x r0 := by
      intro x hxr
      have hlt : gammaD x < gammaD r0 := dross_havet_gamma_lt_of_in_neighbor D hT hO hxr
      have hmin : min (gammaD r0) (gammaU r0) ≤ min (gammaD x) (gammaU x) := hr0_min x (Finset.mem_univ x)
      rw [min_eq_left hle] at hmin
      exact hcontra _ _ _ hlt hmin (min_le_left _ _)
    have hgr0 : gammaD r0 ≤ g := (min_eq_left hle) ▸ hmin_le
    exact dross_havet_rooted_source hn D hW hT hO r0 hr0_src G hG
      (le_trans (Nat.add_le_add_left hgr0 (n + k)) hm)
  · have hlt_rev : gammaU r0 ≤ gammaD r0 := Nat.le_of_not_ge hle
    have hr0_src : ∀ x : W, ¬ Drev.Adj x r0 := by
      intro x hxr
      have hlt : gammaU x < gammaU r0 := dross_havet_gamma_lt_of_in_neighbor Drev hT hOrev hxr
      have hmin : min (gammaD r0) (gammaU r0) ≤ min (gammaD x) (gammaU x) := hr0_min x (Finset.mem_univ x)
      rw [min_eq_right hlt_rev] at hmin
      exact hcontra _ _ _ hlt hmin (min_le_right _ _)
    let Grev : Digraph V := ⟨fun u v => G.Adj v u⟩
    have hGrev : Grev.IsTournament := ⟨fun v => hG.1 v, fun u v huv => hG.2 v u huv.symm⟩
    have hleaves_eq : (Finset.univ.filter (fun w : W =>
        (Finset.univ.filter (fun z : W => Drev.Adj w z ∨ Drev.Adj z w)).card = 1)).card = k := by
      congr 1; ext w; simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      have : (Finset.univ.filter (fun z : W => Drev.Adj w z ∨ Drev.Adj z w)) =
          (Finset.univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)) := by
        ext z; simp only [Drev, Finset.mem_filter, Finset.mem_univ, true_and]; exact or_comm
      rw [this]
    have hgr0 : gammaU r0 ≤ g := (min_eq_right hlt_rev) ▸ hmin_le
    have hm_rev : n + (Finset.univ.filter (fun w : W =>
        (Finset.univ.filter (fun z : W => Drev.Adj w z ∨ Drev.Adj z w)).card = 1)).card + gammaU r0 ≤
        Fintype.card V + 1 := by
      rw [hleaves_eq]; exact le_trans (Nat.add_le_add_left hgr0 (n + k)) hm
    obtain ⟨⟨fn, hfn⟩, hfinj⟩ := dross_havet_rooted_source hn Drev hW hT hOrev r0 hr0_src Grev hGrev hm_rev
    exact ⟨⟨fn, fun hxy => hfn hxy⟩, hfinj⟩

end Stage2
end ProofWork.DrossHavetStep
end

/- Source component PathGain -/
section
namespace SumnerRoundEleven
open SimpleGraph Digraph SumnerUniversalTournamentConjecture
open ProofWork.DrossHavetStep

def rev {W : Type} (D : Digraph W) : Digraph W := ⟨fun x y => D.Adj y x⟩

instance {W : Type} (D : Digraph W) [DecidableRel D.Adj] : DecidableRel (rev D).Adj :=
  fun x y => inferInstanceAs (Decidable (D.Adj y x))

noncomputable def gamma {W : Type} [Fintype W] [DecidableEq W]
    (D : Digraph W) [DecidableRel D.Adj] (T : SimpleGraph W) (r : W) : ℕ := by
  classical
  exact ∑ c ∈ Finset.univ.filter (fun c : W =>
      (∃ x : W, D.Adj x c ∧ T.dist r c < T.dist r x) ∧
      (∀ p : W, ¬ (D.Adj c p ∧ T.dist r p < T.dist r c))),
    ((Finset.univ.filter (fun w : W => Relation.ReflTransGen
      (fun x y => D.Adj x y ∧ T.dist r y < T.dist r x) w c)).card +
      ((Finset.univ.filter (fun w : W => Relation.ReflTransGen
        (fun x y => D.Adj x y ∧ T.dist r y < T.dist r x) w c)).filter
        (fun w => ∀ x : W, ¬ (D.Adj x w ∧ T.dist r w < T.dist r x))).card - 2)

def leafCount {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W)
    [DecidableRel D.Adj] : ℕ :=
  (Finset.univ.filter (fun w : W =>
    (Finset.univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card = 1)).card

private theorem gamma_lt {W : Type} [Fintype W] [DecidableEq W]
    (D : Digraph W) [DecidableRel D.Adj] {T : SimpleGraph W}
    (hT : T.IsTree) (hO : D.IsOrientation T) {x y : W} (hxy : D.Adj x y) :
    gamma D T x < gamma D T y := by
  classical
  simpa only [gamma] using dross_havet_gamma_lt_of_in_neighbor D hT hO hxy

theorem gamma_pair_along_path {n d : ℕ} (hn : 2 ≤ n) (hd : 2 ≤ d)
    {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (hW : Fintype.card W = n) {T : SimpleGraph W} (hT : T.IsTree) (hO : D.IsOrientation T)
    (v : ℕ → W) (p : ∀ i < d, D.Adj (v i) (v (i + 1))) :
    gamma D T (v 0) + gamma (rev D) T (v d) + d ≤ n + leafCount D - 3 := by
  classical
  have hOr : (rev D).IsOrientation T :=
    ⟨fun x y h => (hO.1 y x h).symm, fun x y h => hO.2 y x h.symm⟩
  have hsum : gamma D T (v 1) + gamma (rev D) T (v 1) ≤ n + leafCount D - 3 := by
    have hx := dross_havet_gamma_sum_le_of_leaf_or_mixed hn D hW hT hO (v 1)
      (Or.inr ⟨⟨v 0, p 0 (by omega)⟩, v 2, p 1 (by omega)⟩)
    change gamma D T (v 1) + gamma (rev D) T (v 1) ≤ n + leafCount D - 3 at hx
    exact hx
  have hf : gamma D T (v 0) < gamma D T (v 1) := gamma_lt D hT hO (p 0 (by omega))
  have hb : ∀ j, j + 1 ≤ d → gamma (rev D) T (v (j + 1)) + j ≤ gamma (rev D) T (v 1) := by
    intro j hj
    induction j with
    | zero => simp
    | succ j ih =>
      have hstep : (rev D).Adj (v (j+2)) (v (j+1)) := p (j+1) (by omega)
      have h := gamma_lt (rev D) hT hOr hstep
      have hh := ih (by omega)
      change gamma (rev D) T (v (j+2)) + (j+1) ≤ gamma (rev D) T (v 1)
      omega
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (n:=d) (by omega)
  have hh := hb j (by omega)
  change gamma D T (v 0) + gamma (rev D) T (v (j+1)) + (j+1) ≤ n + leafCount D - 3
  omega

theorem embeds_path_bound {n d : ℕ} (hn : 2 ≤ n) (hd : 2 ≤ d)
    {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (hW : Fintype.card W = n) (hTree : IsOrientedTree D)
    (v : ℕ → W) (p : ∀ i < d, D.Adj (v i) (v (i+1)))
    {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj]
    (hG : G.IsTournament)
    (hV : n + leafCount D - 1 + (n + leafCount D - 3 - d)/2 ≤ Fintype.card V) :
    Embeds D G := by
  classical
  obtain ⟨T,hT,hO⟩ := hTree
  have hpair := gamma_pair_along_path hn hd D hW hT hO v p
  let g := min (gamma D T (v 0)) (gamma (rev D) T (v d))
  have hlo := min_le_left (gamma D T (v 0)) (gamma (rev D) T (v d))
  have hhi := min_le_right (gamma D T (v 0)) (gamma (rev D) T (v d))
  apply dross_havet_embed_of_exists_gamma_le hn D hW hT hO G hG g
  · change n + leafCount D + g ≤ Fintype.card V + 1
    dsimp [g]
    omega
  · by_cases h : gamma D T (v 0) ≤ gamma (rev D) T (v d)
    · refine ⟨v 0, Or.inl ?_⟩
      change gamma D T (v 0) ≤ g
      exact (min_eq_left h).ge
    · refine ⟨v d, Or.inr ?_⟩
      change gamma (rev D) T (v d) ≤ g
      exact (min_eq_right (le_of_not_ge h)).ge

theorem embeds_of_directed_path {n d : ℕ} (hn : 2 ≤ n) (hd : 2 ≤ d)
    {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (hW : Fintype.card W = n) (hTree : IsOrientedTree D)
    (v : ℕ → W) (p : ∀ i < d, D.Adj (v i) (v (i+1)))
    (hbound : 3 * leafCount D ≤ n + d + 2)
    {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj]
    (hG : G.IsTournament)
    (hV : Fintype.card V = 2*n-2) :
    Embeds D G := by
  apply embeds_path_bound hn hd D hW hTree v p G hG
  obtain ⟨T,hT,hO⟩ := hTree
  have hpair := gamma_pair_along_path hn hd D hW hT hO v p
  omega

end SumnerRoundEleven
end

/- Source component LeafBoundary -/
section
namespace SumnerFinite
open Finset Digraph SumnerUniversalTournamentConjecture SumnerRoundEleven

theorem sumner_of_three_leaves_le_add_four {n : ℕ} (hn : 2 ≤ n)
    {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    (D : Digraph W) [DecidableRel D.Adj] (hw : Fintype.card W = n) (ht : IsOrientedTree D)
    (bound : 3 * leafCount D ≤ n+4) (G : Digraph V) [DecidableRel G.Adj]
    (hv : Fintype.card V = 2*n-2) (hg : G.IsTournament) : Embeds D G := by
  classical
  by_cases p : ∃ v : ℕ → W, ∀ i < 2, D.Adj (v i) (v (i+1))
  · obtain ⟨v,edges⟩ := p
    exact embeds_of_directed_path hn (by decide : 2 ≤ 2) D hw ht v edges (by omega) G hg hv
  apply Antidirected.sumner_antidirected_all hn D hw ht _ G hv hg
  intro w
  by_cases src : ∀ a, ¬D.Adj a w
  · exact Or.inl src
  · push_neg at src
    obtain ⟨a,incoming⟩ := src
    refine Or.inr (fun b outgoing => p ⟨fun j => if j=0 then a else if j=1 then w else b,?_⟩)
    intro i hi
    rcases (show i=0 ∨ i=1 by omega) with rfl | rfl
    · simpa using incoming
    · simpa using outgoing

theorem fourteen_six_unrestricted {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    (D : Digraph W) [DecidableRel D.Adj] (hw : Fintype.card W = 14) (ht : IsOrientedTree D)
    (six : leafCount D = 6) (G : Digraph V) [DecidableRel G.Adj] (hv : Fintype.card V = 26)
    (hg : G.IsTournament) : Embeds D G :=
  sumner_of_three_leaves_le_add_four (by decide : 2 ≤ 14) D hw ht (by omega) G hv hg

end SumnerFinite
end

/- Source component Expanded -/
section
namespace SumnerFinite.Expanded

def coreParent (c i : ℕ) : ℕ :=
  ((List.range i).find? (fun j => c.testBit (8*i+j))).getD 0

def parents (m c : ℕ) (ps : List ℕ) : List ℕ := ((List.range m).map (coreParent c)) ++ ps

def par (p : List ℕ) (i : ℕ) : ℕ := p[i]?.getD 0

def adj (p : List ℕ) (b x y : ℕ) : Bool :=
  (decide (0 < y) && (par p y == x) && b.testBit (y-1)) ||
  (decide (0 < x) && (par p x == y) && !(b.testBit (x-1)))

def shape (p : List ℕ) (x y : ℕ) : Bool :=
  (decide (0 < y) && (par p y == x)) || (decide (0 < x) && (par p x == y))

def chain (p : List ℕ) : ℕ → ℕ → List ℕ
  | 0, i => [i]
  | h+1, i => if i = 0 then [0] else i :: chain p h (par p i)

def level (p : List ℕ) (r i : ℕ) : ℕ :=
  let a := chain p p.length r
  let b := chain p p.length i
  (a.filter (fun v => !b.contains v)).length + (b.filter (fun v => !a.contains v)).length

end SumnerFinite.Expanded
end

/- Source component GenericCatalog -/
section
namespace SumnerFinite.Catalog
open SimpleGraph Finset

def arc {n : ℕ} (c : ℕ) (i j : Fin n) : Prop := c.testBit (8 * i.val + j.val) = true

def attached {n : ℕ} (c : ℕ) (p : Fin n) : Option (Fin n) → Option (Fin n) → Prop
  | none, none => False
  | none, some j => j = p
  | some i, none => i = p
  | some i, some j => arc c i j

def Growth (catalogue : ℕ → Finset ℕ) (limit : ℕ) : Prop :=
  ∀ k, 1 ≤ k → k < limit → ∀ c ∈ catalogue k, ∀ p : Fin k,
    ∃ c' ∈ catalogue (k+1), ∃ f : Fin (k+1) ≃ Option (Fin k),
      ∀ i j, arc c' i j ↔ attached c p (f i) (f j)

theorem covers_of_growth {catalogue : ℕ → Finset ℕ} {limit : ℕ}
    (start : 0 ∈ catalogue 1) (grow : Growth catalogue limit) :
    ∀ n, 1 ≤ n → n ≤ limit → ∀ {W : Type} [Fintype W] [DecidableEq W]
      (T : SimpleGraph W), T.IsTree → Fintype.card W = n →
      ∃ c ∈ catalogue n, ∃ e : Fin n ≃ W, ∀ i j, arc c i j ↔ T.Adj (e i) (e j) := by
  intro n
  induction n with
  | zero => omega
  | succ k ih =>
    intro hn hm W _ _ T hT hW
    classical
    by_cases hk : k = 0
    · subst k
      let e := (Fintype.equivFinOfCardEq hW).symm
      refine ⟨0, start, e, ?_⟩
      intro i j
      have he : i = j := Fin.ext (by omega)
      subst j
      simp [arc]
    have hpos : 1 ≤ k := by omega
    have hntr : Nontrivial W := Fintype.one_lt_card_iff_nontrivial.mp (by omega)
    obtain ⟨v, hv⟩ := hT.exists_vert_degree_one_of_nontrivial
    obtain ⟨u, hvu, huniq⟩ := SimpleGraph.degree_eq_one_iff_existsUnique_adj.mp hv
    let W' := {w : W // w ≠ v}
    let T' : SimpleGraph W' := T.induce ({v}ᶜ : Set W)
    have hT' : T'.IsTree :=
      OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R1.isTree_induce_erase hT hv
    have hW' : Fintype.card W' = k := by
      have hh : Fintype.card W' = Fintype.card W - 1 := by
        simp [W', Fintype.card_subtype_compl]
      omega
    obtain ⟨c, hc, e, he⟩ := ih hpos (by omega) T' hT' hW'
    let p := e.symm ⟨u, hvu.ne.symm⟩
    let g : Option (Fin k) ≃ W := (Equiv.optionCongr e).trans (Equiv.optionSubtypeNe v)
    have hp : (e p).val = u := by simp [p]
    have og (i : Fin k) : g (some i) = (e i).val := rfl
    have atg (a b : Option (Fin k)) : attached c p a b ↔ T.Adj (g a) (g b) := by
      have adjParent (i : Fin k) : i = p ↔ T.Adj v (e i).val := by
        constructor
        · rintro rfl
          simpa [hp] using hvu
        · intro h
          apply e.injective
          apply Subtype.ext
          exact (huniq _ h).trans hp.symm
      cases a <;> cases b
      · exact ⟨False.elim, T.irrefl⟩
      · exact adjParent _
      · exact (adjParent _).trans (T.adj_comm _ _)
      · exact he _ _
    obtain ⟨d, hd, f, hf⟩ := grow k hpos (by omega) c hc p
    exact ⟨d, hd, f.trans g, fun i j => (hf i j).trans (atg (f i) (f j))⟩

end SumnerFinite.Catalog
end

/- Source component ShapeData -/
section
namespace SumnerFinite.Catalog.Data
def codes : Nat → List Nat
  | 0 => []
  | 1 => [0]
  | 2 => [258]
  | 3 => [65798]
  | 4 => [33622278, 16843022]
  | 5 => [17214540038, 4328589590, 4311810334]
  | 6 => [8813844433158, 2216237803782, 1116726167846, 1103840217398, 2203351853334, 1103823438142]
  | 7 => [4512688349710598, 1134713755470086, 290288821143878, 565166191241478, 283691214514502, 1128116148840710, 9078684725086502, 282591702878566, 282578816928118, 564053793655094, 282578800148862]
  | 8 => [2310496435051759878, 580973442800617734, 148627876425599238, 76570282387638662, 289365089915570438, 73192307793398150, 145249901831358726, 577595468206377222, 4648005104267495750, 72347882859071942, 144405476897032518, 144680354267130118, 72622760229169542, 288795542351341830, 4647998506660866374, 72341285252442566, 288514067374614854, 81136278763014566, 72340185740806630, 72340172854856182, 144397766892816758, 144679241869543734, 72340172838076926]
  | _ => []

def rows : Nat → List (Nat × Nat × Nat)
  | 1 => [(0, 16, 16)]
  | 2 => [(0, 528, 528), (0, 513, 513)]
  | 3 => [(1, 12816, 12816), (0, 12816, 12816), (0, 12576, 12576)]
  | 4 => [(1, 274960, 274960), (1, 271105, 271105), (0, 274960, 274960), (0, 271105, 271105), (2, 274960, 274960), (1, 213520, 213520), (1, 213280, 213280), (1, 147760, 201760)]
  | 5 => [(2, 5517840, 5517840), (1, 5517840, 5517840), (1, 5456160, 5456160), (0, 5517840, 5517840), (0, 5456160, 5456160), (3, 5517840, 5517840), (4, 5517840, 5517840), (2, 4534800, 4534800), (1, 4530945, 4530945), (2, 2438160, 4338960), (5, 5517840, 5517840), (3, 4411920, 3490320), (3, 4411680, 3490080), (3, 4346160, 3478560), (3, 3297600, 3232800)]
  | 6 => [(2, 106181136, 106181136), (2, 105194241, 105194241), (1, 106181136, 106181136), (1, 105194241, 105194241), (0, 106181136, 106181136), (0, 105194241, 105194241), (4, 106181136, 106181136), (3, 106181136, 106181136), (5, 106181136, 106181136), (2, 88482561, 73736961), (1, 90390816, 90390816), (2, 54928641, 69559041), (7, 106181136, 106181136), (4, 90452496, 90452496), (4, 90390816, 90390816), (2, 90452496, 90452496), (2, 90390816, 90390816), (6, 106181136, 106181136), (8, 106181136, 106181136), (9, 106181136, 106181136), (7, 88486416, 73740816), (3, 88482561, 73736961), (7, 86389776, 73544976), (7, 69612816, 69612816), (9, 90452496, 90452496), (9, 73736961, 88482561), (4, 72757776, 72757776), (4, 88482561, 73736961), (4, 39203856, 72496656), (4, 54928641, 69559041), (10, 106181136, 106181136), (8, 88302096, 56967696), (8, 88301856, 56967456), (8, 88236336, 56955936), (8, 87187776, 56710176), (8, 70410576, 51794976)]
  | 7 => [(3, 1985229328, 1985229328), (2, 1985229328, 1985229328), (2, 1969439008, 1969439008), (1, 1985229328, 1985229328), (1, 1969439008, 1969439008), (0, 1985229328, 1985229328), (0, 1969439008, 1969439008), (5, 1985229328, 1985229328), (6, 1985229328, 1985229328), (4, 1985229328, 1985229328), (7, 1985229328, 1985229328), (2, 1702052128, 1466122528), (1, 1732584193, 1732584193), (2, 1165189408, 1399275808), (9, 1985229328, 1985229328), (10, 1985229328, 1985229328), (5, 1733571088, 1733571088), (6, 1732584193, 1732584193), (3, 1733571088, 1733571088), (2, 1732584193, 1732584193), (8, 1985229328, 1985229328), (12, 1985229328, 1985229328), (11, 1985229328, 1985229328), (13, 1985229328, 1985229328), (9, 1699160833, 1197810433), (4, 1702052128, 1466122528), (9, 1665606913, 1193632513), (9, 1397171713, 1114989313), (15, 1985229328, 1985229328), (12, 1733571088, 1733571088), (16, 1985229328, 1985229328), (10, 1450455568, 1450455568), (5, 1702052128, 1466122528), (10, 913592848, 1446277648), (14, 1985229328, 1985229328), (16, 1733571088, 1733571088), (13, 1733571088, 1733571088), (13, 1466122528, 1702052128), (6, 1450455568, 1450455568), (6, 1702052128, 1466122528), (6, 913592848, 1446277648), (6, 1165189408, 1399275808), (17, 1985229328, 1985229328), (14, 1702113808, 1466184208), (14, 1702052128, 1466122528), (8, 1702113808, 1466184208), (8, 1702052128, 1466122528), (14, 1114857808, 1394034208), (8, 1114857808, 1394034208), (18, 1985229328, 1985229328), (15, 1702113808, 1466184208), (15, 1702052128, 1466122528), (9, 1702113808, 1466184208), (9, 1702052128, 1466122528), (17, 1733571088, 1733571088), (17, 1466184208, 1702113808), (19, 1985229328, 1985229328), (20, 1985229328, 1985229328), (18, 1699164688, 1197814288), (11, 1699160833, 1197810433), (18, 1697068048, 1197618448), (18, 1680291088, 1193686288), (18, 1411855888, 1115043088), (20, 1733571088, 1733571088), (21, 1985229328, 1985229328), (15, 1416049168, 1165373968), (12, 1699160833, 1197810433), (15, 1382495248, 1165112848), (15, 1114060048, 1160197648), (12, 893855233, 1113944833), (22, 1985229328, 1985229328), (19, 1698918928, 929382928), (19, 1698918688, 929382688), (19, 1698853168, 929371168), (19, 1697804608, 929125408), (19, 1681027408, 924210208), (19, 1412591968, 829838368)]
  | _ => []
end SumnerFinite.Catalog.Data
end

/- Source component ShapeGrowth -/
section
namespace SumnerFinite.Catalog
open Data

def actualCatalogue (k : ℕ) : Finset ℕ := (codes k).toFinset

private def forth (k word : ℕ) (i : Fin (k+1)) : Option (Fin k) :=
  let x := (word >>> (4*i.val)) % 16
  if h : x < k then some ⟨x,h⟩ else none

private def back (k word : ℕ) (x : Option (Fin k)) : Fin (k+1) :=
  let i := match x with | none => k | some z => z.val
  ⟨((word >>> (4*i)) % 16) % (k+1), Nat.mod_lt _ (by omega)⟩

private def arcB (c i j : ℕ) := c.testBit (8*i+j)

private def attachedB {k : ℕ} (c : ℕ) (p : Fin k) : Option (Fin k) → Option (Fin k) → Bool
  | none, none => false
  | none, some j => j == p
  | some i, none => i == p
  | some i, some j => arcB c i j

private theorem attachedB_iff {k c : ℕ} (p : Fin k) (i j : Option (Fin k)) :
    attachedB c p i j = true ↔ attached c p i j := by
  cases i <;> cases j <;> simp [attachedB, attached, arcB, arc]

private def rowGood (k : ℕ) (i : Fin (codes k).length) (p : Fin k) : Bool :=
  let (q,w,iw) := (rows k)[i.val*k+p.val]?.getD (0,0,0)
  let c := (codes k)[i.val]
  let c' := (codes (k+1))[q]?.getD 0
  decide (q < (codes (k+1)).length) &&
    decide (∀ v : Fin (k+1), back k iw (forth k w v) = v) &&
    decide (∀ x : Option (Fin k), forth k w (back k iw x) = x) &&
    decide (∀ v u : Fin (k+1), arcB c' v u = attachedB c p (forth k w v) (forth k w u))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
private theorem verified : ∀ k : Fin 8, ∀ i p, rowGood k i p = true := by
  decide +kernel

theorem actualCatalogue_growth : Growth actualCatalogue 8 := by
  intro k _ hk c hc p
  obtain ⟨i,hi,hc'⟩ := List.mem_iff_getElem.mp (List.mem_toFinset.mp hc)
  subst c
  let r := (rows k)[i*k+p.val]?.getD (0,0,0)
  obtain ⟨⟨⟨hq,h1⟩,h2⟩,h3⟩ := (show
      (((r.1 < (codes (k+1)).length) ∧
         (∀ v : Fin (k+1), back k r.2.2 (forth k r.2.1 v) = v)) ∧
         (∀ x : Option (Fin k), forth k r.2.1 (back k r.2.2 x) = x)) ∧
         (∀ v u : Fin (k+1), arcB ((codes (k+1))[r.1]?.getD 0) v u =
            attachedB (codes k)[i] p (forth k r.2.1 v) (forth k r.2.1 u)) from by
    have vr := verified ⟨k,hk⟩ ⟨i,hi⟩ p
    simpa [rowGood, r] using vr)
  let e : Fin (k+1) ≃ Option (Fin k) := ⟨forth k r.2.1,back k r.2.2,h1,h2⟩
  refine ⟨(codes (k+1))[r.1], List.mem_toFinset.mpr (List.getElem_mem hq), e, ?_⟩
  intro v u
  have hh := h3 v u
  simp only [List.getElem?_eq_getElem hq,Option.getD_some] at hh
  change arcB _ _ _ = true ↔ attached _ _ _ _
  rw [hh]
  exact attachedB_iff p _ _

theorem actualCatalogue_start : 0 ∈ actualCatalogue 1 := by decide

theorem actualCatalogue_covers {W : Type} [Fintype W] [DecidableEq W]
    (T : SimpleGraph W) (hT : T.IsTree) {n : ℕ} (hw : Fintype.card W = n)
    (lo : 1 ≤ n) (hi : n ≤ 8) :
    ∃ c ∈ actualCatalogue n, ∃ e : Fin n ≃ W, ∀ i j, arc c i j ↔ T.Adj (e i) (e j) :=
  covers_of_growth actualCatalogue_start actualCatalogue_growth n lo hi T hT hw

end SumnerFinite.Catalog
end

/- Source component CoreNormal -/
section
namespace SumnerFinite.Catalog
open Finset SimpleGraph Digraph SumnerUniversalTournamentConjecture

theorem core_normal {catalogue : ℕ → Finset ℕ} {limit : ℕ}
    (start : 0 ∈ catalogue 1) (grow : Growth catalogue limit)
    {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (hD : IsOrientedTree D) (L : Finset W)
    (leaves : ∀ w, w ∈ L ↔ (univ.filter (fun z => D.Adj w z ∨ D.Adj z w)).card = 1)
    {m : ℕ} (hm : 1 ≤ m) (bound : m ≤ limit) (count : (Lᶜ : Finset W).card = m) :
    ∃ c ∈ catalogue m, ∃ core : Fin m ≃ (Lᶜ : Finset W),
      ∃ parent : L → Fin m, ∃ sign : L → Bool,
        (∀ i j, arc c i j ↔ D.Adj (core i).val (core j).val ∨ D.Adj (core j).val (core i).val) ∧
        (∀ l : L, ∀ i,
          (D.Adj (core i).val l.val ↔ i = parent l ∧ sign l = true) ∧
          (D.Adj l.val (core i).val ↔ i = parent l ∧ sign l = false)) ∧
        (∀ l l' : L, ¬ D.Adj l.val l'.val) := by
  classical
  obtain ⟨T, hT, hO⟩ := hD
  have adj (a b : W) : T.Adj a b ↔ D.Adj a b ∨ D.Adj b a := by
    constructor
    · intro h
      by_cases hab : D.Adj a b
      · exact Or.inl hab
      · exact Or.inr (not_not.mp ((hO.2 a b h).not.mp hab))
    · intro h
      exact h.elim (hO.1 a b) (fun hb => (hO.1 b a hb).symm)
  have unique (l : L) : ∃! p, T.Adj l.val p := by
    have card := (leaves l).mp l.property
    obtain ⟨p, hp⟩ := Finset.card_eq_one.mp card
    have iffP (w : W) : T.Adj l.val w ↔ w = p := by
      have hset : w ∈ univ.filter (fun z => D.Adj l.val z ∨ D.Adj z l.val) ↔ w = p := by
        rw [hp, mem_singleton]
      simpa only [mem_filter, mem_univ, true_and, ← adj] using hset
    exact ⟨p, (iffP p).mpr rfl, fun w hw => (iffP w).mp hw⟩
  have hneK : (Lᶜ : Finset W).Nonempty := Finset.card_pos.mp (by omega)
  let K := (Lᶜ : Finset W)
  let TK := T.induce (K : Set W)
  have : Nonempty K := ⟨⟨hneK.choose, hneK.choose_spec⟩⟩
  have hTK : TK.IsTree := by
    refine ⟨⟨hT.preconnected.induce_of_degree_eq_one ?_⟩, hT.isAcyclic.induce _⟩
    intro x hx a hxa b hxb
    have hxL : x ∈ L := by simpa [K] using hx
    obtain ⟨p, _, hp⟩ := unique ⟨x,hxL⟩
    exact (hp a hxa).trans (hp b hxb).symm
  obtain ⟨c, hc, core, hcore⟩ := covers_of_growth start grow m hm bound TK hTK
    ((Fintype.card_coe K).trans count)
  choose par hpar hun using unique
  have noLeaves {u v : W} (hu : u ∈ L) (hv : v ∈ L) (huv : T.Adj u v) : False := by
    obtain ⟨x, hx⟩ := hneK
    have walk {a b : W} (p : T.Walk a b) : a = u ∨ a = v → b = u ∨ b = v := by
      induction p with
      | nil => exact id
      | @cons a b c hab p ih =>
        intro ha
        apply ih
        rcases ha with rfl | rfl
        · exact Or.inr ((hun ⟨a,hu⟩ b hab).trans (hun ⟨a,hu⟩ v huv).symm)
        · exact Or.inl ((hun ⟨a,hv⟩ b hab).trans (hun ⟨a,hv⟩ u huv.symm).symm)
    obtain ⟨p⟩ := hT.connected.preconnected u x
    exact (mem_compl.mp hx) ((walk p (Or.inl rfl)).elim (fun e => e.symm ▸ hu) (fun e => e.symm ▸ hv))
  have pk (l : L) : par l ∈ K := mem_compl.mpr (fun h => noLeaves l.property h (hpar l))
  let parent (l : L) := core.symm ⟨par l, pk l⟩
  let sign (l : L) := decide (D.Adj (par l) l.val)
  have hp (l : L) : (core (parent l)).val = par l := by simp [parent]
  have ip (l : L) (i : Fin m) (h : T.Adj l.val (core i).val) : i = parent l := by
    apply core.injective
    exact Subtype.ext ((hun l _ h).trans (hp l).symm)
  refine ⟨c, hc, core, parent, sign, fun i j => (hcore i j).trans (adj _ _), ?_, ?_⟩
  · intro l i
    have one := hO.2 (par l) l.val (hpar l).symm
    constructor
    · constructor
      · intro h
        have eqi := ip l i (hO.1 _ _ h).symm
        subst i
        exact ⟨rfl, by simpa [sign, ← hp l] using h⟩
      · rintro ⟨rfl, h⟩
        rw [hp l]
        simpa [sign] using h
    · constructor
      · intro h
        have eqi := ip l i (hO.1 _ _ h)
        subst i
        rw [hp l] at h
        exact ⟨rfl, by simp [sign, one.not.mpr (not_not.mpr h)]⟩
      · rintro ⟨rfl, h⟩
        rw [hp l]
        exact not_not.mp (one.not.mp (by simpa [sign] using h))
  · exact fun l l' h => noLeaves l.property l'.property (hO.1 _ _ h)

end SumnerFinite.Catalog
end

/- Source component PackBits -/
section
namespace SumnerFinite.Spokes
theorem pack {n : ℕ} (f : Fin n → Bool) :
    ∃ b : Fin (2^n), ∀ i : Fin n, b.val.testBit i.val = f i := by
  let v := BitVec.ofBoolListLE (List.ofFn f)
  have small : v.toNat < 2^n := by
    have hv := v.isLt
    simpa [v] using hv
  refine ⟨⟨v.toNat,small⟩, fun i => ?_⟩
  change v.getLsbD i.val = f i
  rw [show v.getLsbD i.val = (List.ofFn f).getD i.val false from BitVec.getLsbD_ofBoolListLE]
  simp [List.getD_eq_getElem?_getD, List.getElem?_ofFn, i.isLt]

end SumnerFinite.Spokes
end

/- Source component ModelParent -/
section
namespace SumnerFinite.Expanded
open Finset SimpleGraph Digraph SumnerUniversalTournamentConjecture
open SumnerFinite.Catalog

private def catalogueRow (m c : ℕ) : Bool :=
  decide (∀ i : Fin m, coreParent c i.val < m ∧
    (∀ j : Fin m, c.testBit (8*i.val+j.val) = true ↔
      (0 < j.val ∧ coreParent c j.val = i.val) ∨
      (0 < i.val ∧ coreParent c i.val = j.val)) ∧
    (((List.range m).filter (fun j => c.testBit (8*i.val+j))).length = 1 →
      ∃ j : Fin m, ∀ a : Fin m, c.testBit (8*i.val+a.val) = true ↔ a = j))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 4000000 in
private theorem catalogueRows : ∀ m : Fin 9, ∀ i : Fin (Catalog.Data.codes m).length,
    catalogueRow m ((Catalog.Data.codes m)[i]) = true := by decide +kernel

theorem parent_info {m c : ℕ} (hm : m ≤ 8) (hc : c ∈ actualCatalogue m) (i : Fin m) :
    coreParent c i.val < m ∧
    (∀ j : Fin m, arc c i j ↔ (0 < j.val ∧ coreParent c j.val = i.val) ∨
      (0 < i.val ∧ coreParent c i.val = j.val)) ∧
    (((List.range m).filter (fun j => c.testBit (8*i.val+j))).length = 1 →
      ∃! j : Fin m, arc c i j) := by
  obtain ⟨a,ha,eq⟩ := List.mem_iff_getElem.mp (List.mem_toFinset.mp hc)
  subst c
  have h := catalogueRows ⟨m,by omega⟩ ⟨a,ha⟩
  simp only [catalogueRow, decide_eq_true_eq] at h
  obtain ⟨h1,h2,h3⟩ := h i
  refine ⟨h1,h2,fun z => ?_⟩
  obtain ⟨j,hj⟩ := h3 z
  exact ⟨j,(hj j).mpr rfl,fun a ha => (hj a).mp ha⟩

theorem par_core (m c : ℕ) (ps : List ℕ) (i : Fin m) :
    par (parents m c ps) i.val = coreParent c i.val := by
  simp [par, parents, List.getElem?_append_left (by simpa using i.isLt :
    i.val < ((List.range m).map (coreParent c)).length), i.isLt]

theorem par_leaf {m c k : ℕ} (p : Fin k → Fin m) (j : Fin k) :
    par (parents m c (List.ofFn (fun a => (p a).val))) (m+j.val) = (p j).val := by
  simp [par, parents, List.getElem?_append_right, List.getElem?_ofFn, j.isLt]

noncomputable def partitionEquiv {W : Type} [Fintype W] [DecidableEq W] (L : Finset W)
    {m k : ℕ} (core : Fin m ≃ (Lᶜ : Finset W)) (leaf : Fin k ≃ L) :
    Fin (m+k) ≃ W :=
  let core' : Fin m ≃ {x : W // x ∉ L} :=
    core.trans (Equiv.subtypeEquivRight (fun _ => Finset.mem_compl))
  finSumFinEquiv.symm.trans ((core'.sumCongr leaf).trans
    ((Equiv.sumComm _ _).trans (Equiv.sumCompl (· ∈ L))))

@[simp] theorem partition_core {W : Type} [Fintype W] [DecidableEq W] (L : Finset W)
    {m k : ℕ} (core : Fin m ≃ (Lᶜ : Finset W)) (leaf : Fin k ≃ L) (i : Fin m) :
    partitionEquiv L core leaf (i.castAdd k) = (core i).val := by
  simp [partitionEquiv]

@[simp] theorem partition_leaf {W : Type} [Fintype W] [DecidableEq W] (L : Finset W)
    {m k : ℕ} (core : Fin m ≃ (Lᶜ : Finset W)) (leaf : Fin k ≃ L) (j : Fin k) :
    partitionEquiv L core leaf (j.natAdd m) = (leaf j).val := by
  simp [partitionEquiv]

end SumnerFinite.Expanded
end

/- Source component Encode -/
section
namespace SumnerFinite.Expanded
open SumnerUniversalTournamentConjecture

def graph {n : ℕ} (p : List ℕ) (bits : ℕ) : Digraph (Fin n) :=
  ⟨fun x y => adj p bits x.val y.val = true⟩
instance {n : ℕ} (p : List ℕ) (b : ℕ) : DecidableRel (graph (n:=n) p b).Adj :=
  fun x y => inferInstanceAs (Decidable (adj p b x.val y.val = true))

theorem pack_orientation {n : ℕ} (hn : 0 < n) (p : List ℕ)
    (hp : ∀ j : Fin n, par p j.val < n)
    {W : Type} [Fintype W] [DecidableEq W] (E : Digraph W) [DecidableRel E.Adj]
    (e : Fin n ≃ W) (asym : ∀ x y, E.Adj x y → ¬ E.Adj y x)
    (skel : ∀ x y : Fin n, shape p x.val y.val = true ↔ E.Adj (e x) (e y) ∨ E.Adj (e y) (e x)) :
    ∃ b : Fin (2^(n-1)), ∀ x y : Fin n, (graph p b).Adj x y ↔ E.Adj (e x) (e y) := by
  let child (i : Fin (n-1)) : Fin n := ⟨i.val+1, by omega⟩
  let father (j : Fin n) : Fin n := ⟨par p j.val, hp j⟩
  obtain ⟨b, bits⟩ := Spokes.pack (fun i : Fin (n-1) =>
    decide (E.Adj (e (father (child i))) (e (child i))))
  have bit (x y : Fin n) (hy : 0 < y.val) (hxy : par p y.val = x.val) :
      b.val.testBit (y.val-1) = decide (E.Adj (e x) (e y)) := by
    let i : Fin (n-1) := ⟨y.val-1, by omega⟩
    have hi : child i = y := Fin.ext (by change y.val-1+1=y.val; omega)
    have hf : father y = x := Fin.ext hxy
    simpa only [hi,hf] using bits i
  refine ⟨b, ?_⟩
  intro x y
  change adj p b.val x.val y.val = true ↔ _
  simp only [adj, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq,
    Bool.not_eq_true'] 
  constructor
  · rintro (⟨⟨hy,hyx⟩,h⟩ | ⟨⟨hx,hxy⟩,h⟩)
    · rw [bit x y hy hyx] at h
      exact of_decide_eq_true h
    · rw [bit y x hx hxy] at h
      have und := (skel x y).mp (show shape p x.val y.val = true by simp [shape,hx,hxy])
      exact und.resolve_right (of_decide_eq_false h)
  · intro h
    have und := (skel x y).mpr (.inl h)
    simp only [shape, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at und
    rcases und with ⟨hy,hyx⟩ | ⟨hx,hxy⟩
    · exact .inl ⟨⟨hy,hyx⟩, by simp [bit x y hy hyx,h]⟩
    · exact .inr ⟨⟨hx,hxy⟩, by simp [bit y x hx hxy, asym _ _ h]⟩

theorem embed_transport {n : ℕ} {W V : Type} [Fintype W] [DecidableEq W]
    [Fintype V] [DecidableEq V] (D : Digraph W) (G : Digraph V)
    (p : List ℕ) (bits : ℕ) (e : Fin n ≃ W)
    (repr : ∀ x y, (graph p bits).Adj x y ↔ D.Adj (e x) (e y))
    (h : Embeds (graph (n:=n) p bits) G) : Embeds D G := by
  obtain ⟨f, hf⟩ := h
  refine ⟨⟨fun v => f (e.symm v), ?_⟩, hf.comp e.symm.injective⟩
  intro v w hvw
  exact f.map_adj' ((repr _ _).mpr (by simpa using hvw))

end SumnerFinite.Expanded
end

/- Source component ExpandedTree -/
section
namespace SumnerFinite.Expanded
open Finset Digraph SimpleGraph SumnerUniversalTournamentConjecture
open SumnerFinite.Catalog

theorem model_tree {W : Type} [Fintype W] [DecidableEq W]
    (D : Digraph W) [DecidableRel D.Adj] (hD : IsOrientedTree D) (L : Finset W)
    (leaves : ∀ w, w ∈ L ↔ (univ.filter (fun z => D.Adj w z ∨ D.Adj z w)).card = 1)
    {m k : ℕ} (hm : 1 ≤ m) (hm' : m ≤ 8) (hc : (Lᶜ : Finset W).card = m) (hk : L.card = k) :
    ∃ c ∈ actualCatalogue m, ∃ ps : List ℕ,
      ps.Pairwise (· ≤ ·) ∧ ps.length = k ∧ (∀ i ∈ ps, i < m) ∧
      (∀ i < m, ((List.range m).filter (fun j => c.testBit (8*i+j))).length = 1 → i ∈ ps) ∧
      ∃ b : Fin (2^(m+k-1)), ∃ e : Fin (m+k) ≃ W, ∀ x y,
        (graph (parents m c ps) b).Adj x y ↔ D.Adj (e x) (e y) := by
  classical
  obtain ⟨c, hcat, core, parent, sign, hcore, hinc, hll⟩ :=
    core_normal actualCatalogue_start actualCatalogue_growth D hD L leaves hm hm' hc
  let lab : Fin k ≃ L := (Fintype.equivFinOfCardEq (by simpa using hk : Fintype.card L = k)).symm
  let orig : Fin k → Fin m := fun j => parent (lab j)
  let leaf := (Tuple.sort orig).trans lab
  let p : Fin k → Fin m := fun j => parent (leaf j)
  let ps := List.ofFn (fun j => (p j).val)
  let e := partitionEquiv L core leaf
  have mixed (j : Fin k) (i : Fin m) :
      (D.Adj (core i).val (leaf j).val ∨ D.Adj (leaf j).val (core i).val) ↔ i = p j := by
    rw [(hinc (leaf j) i).1, (hinc (leaf j) i).2]
    cases sign (leaf j) <;> simp [p]
  refine ⟨c,hcat,ps,?_,by simp [ps],?_,?_,?_⟩
  · apply List.pairwise_ofFn.mpr
    intro i j hij
    exact Tuple.monotone_sort orig hij.le
  · intro i hi
    obtain ⟨j,rfl⟩ := List.mem_ofFn.mp hi
    exact (p j).isLt
  · intro i hi hrow
    let a : Fin m := ⟨i,hi⟩
    obtain ⟨j,hj,unique⟩ := (parent_info hm' hcat a).2.2 hrow
    by_contra hn
    have noleaf (l : L) : parent l ≠ a := by
      intro eq
      apply hn
      apply List.mem_ofFn.mpr
      exact ⟨leaf.symm l, by simp [p,eq,a]⟩
    have sole : univ.filter (fun z => D.Adj (core a).val z ∨ D.Adj z (core a).val) =
        {(core j).val} := by
      ext v
      simp only [mem_filter,mem_univ,true_and,mem_singleton]
      by_cases hv : v ∈ L
      · have ne : v ≠ (core j).val := fun eq => (mem_compl.mp (core j).property) (eq ▸ hv)
        rw [iff_false_intro ne]
        apply iff_false_intro
        let l : L := ⟨v,hv⟩
        change ¬ (D.Adj (core a).val l.val ∨ D.Adj l.val (core a).val)
        rw [(hinc l a).1, (hinc l a).2]
        exact fun h => noleaf l ((h.elim And.left And.left).symm)
      · let v' : (Lᶜ : Finset W) := ⟨v, mem_compl.mpr hv⟩
        let u := core.symm v'
        have huv : (core u).val = v := congrArg Subtype.val (core.apply_symm_apply v')
        rw [← huv, ← hcore]
        exact ⟨fun h => congrArg (fun x => (core x).val) (unique u h), fun eq => by
          have hu : u = j := core.injective (Subtype.ext eq)
          simpa [hu] using hj⟩
    have inL := (leaves (core a).val).mpr (by rw [sole,card_singleton])
    exact (mem_compl.mp (core a).property) inL
  · have corePar (i : Fin m) : par (parents m c ps) i.val = coreParent c i.val := par_core m c ps i
    have leafPar (j : Fin k) : par (parents m c ps) (m+j.val) = (p j).val := par_leaf p j
    have hpar (j : Fin (m+k)) : par (parents m c ps) j.val < m+k := by
      induction j using Fin.addCases with
      | left j =>
        change par (parents m c ps) j.val < m+k
        rw [corePar]
        exact Nat.lt_of_lt_of_le (parent_info hm' hcat j).1 (Nat.le_add_right _ _)
      | right j =>
        change par (parents m c ps) (m+j.val) < m+k
        rw [leafPar]
        exact Nat.lt_of_lt_of_le (p j).isLt (Nat.le_add_right _ _)
    have skel (x y : Fin (m+k)) : shape (parents m c ps) x.val y.val = true ↔
        D.Adj (e x) (e y) ∨ D.Adj (e y) (e x) := by
      induction x using Fin.addCases with
      | left x =>
        induction y using Fin.addCases with
        | left y =>
          simpa only [e, partition_core, shape, Fin.val_castAdd, corePar, Bool.or_eq_true,
            Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] using
            ((parent_info hm' hcat x).2.1 y).symm.trans (hcore x y)
        | right y =>
          have hl := (parent_info hm' hcat x).1
          have hne : coreParent c x.val ≠ m+y.val := by omega
          have hy : 0 < m+y.val := by omega
          simp only [e, partition_core, partition_leaf, shape, Fin.val_castAdd, Fin.val_natAdd,
            Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, corePar,leafPar]
          rw [mixed]
          constructor
          · rintro (⟨_,h⟩ | ⟨_,h⟩)
            · exact Fin.ext h.symm
            · exact (hne h).elim
          · intro heq
            exact .inl ⟨hy,congrArg Fin.val heq.symm⟩
      | right x =>
        induction y using Fin.addCases with
        | left y =>
          have hl := (parent_info hm' hcat y).1
          have hne : coreParent c y.val ≠ m+x.val := by omega
          have hx : 0 < m+x.val := by omega
          simp only [e, partition_core, partition_leaf, shape, Fin.val_castAdd, Fin.val_natAdd,
            Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, corePar,leafPar]
          rw [@or_comm (D.Adj (leaf x).val (core y).val) (D.Adj (core y).val (leaf x).val), mixed]
          constructor
          · rintro (⟨_,h⟩ | ⟨_,h⟩)
            · exact (hne h).elim
            · exact Fin.ext h.symm
          · intro heq
            exact .inr ⟨hx,congrArg Fin.val heq.symm⟩
        | right y =>
          have h1 := (p y).isLt
          have h2 := (p x).isLt
          have hne1 : (p y).val ≠ m+x.val := by omega
          have hne2 : (p x).val ≠ m+y.val := by omega
          simp [shape, e, leafPar, hne1, hne2, hll]
    obtain ⟨T,hT,hO⟩ := hD
    have asy (x y : W) (h : D.Adj x y) := (hO.2 x y (hO.1 x y h)).mp h
    obtain ⟨b,hb⟩ := pack_orientation (by omega : 0 < m+k) _ hpar D e asy skel
    exact ⟨b,e,hb⟩

end SumnerFinite.Expanded
end

/- Source component Criteria -/
section
namespace SumnerFinite.Expanded

abbrev Literal := ℕ

def arcLit (p : List ℕ) (x y : ℕ) : Literal :=
  if 0 < y ∧ par p y = x then 2*(y-1)+1 else 2*(x-1)

def lit (bits : ℕ) (l : Literal) : Bool := bits.testBit (l/2) == (l%2 == 1)

abbrev GammaRow := List (List Literal)
abbrev SplitRow := List (ℕ × Literal)

def gammaRow (p : List ℕ) (r : ℕ) : GammaRow :=
  let vertices := List.range p.length
  let heights := vertices.map (level p r)
  (vertices.map (fun v =>
    (vertices.filter (fun w => shape p v w &&
      decide (heights[v]! < heights[w]!))).map (fun w => arcLit p w v))).filter (!·.isEmpty)

def gammaValue (row : GammaRow) (bits : ℕ) (rev : Bool) : ℕ :=
  (row.map (fun group =>
    let h := (group.filter (fun l => (lit bits l) != rev)).length
    h+(h-1))).sum

def heartRow (p : List ℕ) (m x : ℕ) : Option (List Literal) :=
  match (List.range m).filter (fun y => shape p x y) with
  | [y] => some (arcLit p y x :: (((List.range p.length).drop m).filter
      (fun u => par p u == x)).map (fun u => arcLit p x u))
  | _ => none

def heartFits (row : Option (List Literal)) (bits : ℕ) (rev : Bool) : Bool :=
  match row with
  | none => false
  | some ls => ls.all (fun l => lit bits l != rev)

def insertBranch (a : ℕ × Literal) : SplitRow → SplitRow
  | [] => [a]
  | h :: t => if a.1 ≥ h.1 then a :: h :: t else h :: insertBranch a t

def sortBranches : SplitRow → SplitRow
  | [] => []
  | a :: as => insertBranch a (sortBranches as)

def splitRow (p : List ℕ) (r : ℕ) : SplitRow :=
  let vertices := List.range p.length
  sortBranches ((vertices.filter (fun w => shape p r w)).map (fun w =>
    ((vertices.filter (fun v => level p r v == level p w v + 1)).length,
      arcLit p r w)))

def capacity (ls : List ℕ) : ℕ :=
  (ls.foldl (fun (st : ℕ × ℕ) w =>
    (st.1+w, max st.2 (st.1+max w (2*w-2)))) (0,0)).2

def splitFits (row : SplitRow) (bits N d : ℕ) : Bool :=
  let pos := (row.filter (fun w => lit bits w.2)).map Prod.fst
  let neg := (row.filter (fun w => !(lit bits w.2))).map Prod.fst
  decide (capacity pos ≤ d ∧ capacity neg ≤ N-1-d)

structure Features where
  gamma : List GammaRow
  heart : List (Option (List Literal))
  split : List SplitRow
deriving DecidableEq, Repr

def features (p : List ℕ) (m : ℕ) : Features :=
  ⟨(List.range p.length).map (gammaRow p), (List.range m).map (heartRow p m),
     (List.range m).map (splitRow p)⟩

def accepts (n m : ℕ) (f : Features) (bits tag : ℕ) : Bool :=
  if tag < 2*n then
    decide (gammaValue (f.gamma[tag/2]?.getD []) bits (tag%2 == 1) < m)
  else if tag < 2*n+2*m then
    (m == 5) && heartFits (f.heart[(tag-2*n)/2]?.getD none) bits (tag%2 == 1)
  else
    let N := 2*n-2
    let ds := if tag = 2*n+2*m then (List.range (n-3)).map (·+2)
      else (List.range (n-6)).map (·+(n+2))
    ds.all (fun d => f.split.any (fun row => splitFits row bits N d))

end SumnerFinite.Expanded
end

/- Source component Geometry -/
section
namespace SumnerFinite.Expanded

def geoCheck (p : List ℕ) (n : ℕ) : Bool :=
  (List.range n).all (fun v => (v == 0) || decide (par p v < v)) &&
  (List.range n).all (fun r =>
    let heights := (List.range n).map (level p r)
    (heights[r]! == 0) && (List.range n).all (fun x =>
      let near := (List.range n).filter (fun y => shape p x y)
      near.all (fun y => decide (heights[y]! ≤ heights[x]!+1)) &&
      ((x == r) || near.any (fun y => heights[x]! == heights[y]!+1))))

end SumnerFinite.Expanded
end

/- Source component Relabel -/
section
namespace SumnerFinite.Expanded
open Finset Digraph SimpleGraph SumnerUniversalTournamentConjecture

theorem oriented_relabel {X W : Type} (e : X ≃ W) (Q : Digraph X) (D : Digraph W)
    (same : ∀ x y, Q.Adj x y ↔ D.Adj (e x) (e y)) (hD : IsOrientedTree D) :
    IsOrientedTree Q := by
  obtain ⟨T,hT,hO⟩ := hD
  refine ⟨T.comap e, (SimpleGraph.Iso.comap e T).isTree_iff.mpr hT, ?_, ?_⟩
  · exact fun x y h => hO.1 _ _ ((same x y).mp h)
  · intro x y h
    simpa only [same] using hO.2 (e x) (e y) h

private theorem filter_card_equiv {X W : Type} [Fintype X] [Fintype W]
    (e : X ≃ W) (P : W → Prop) [DecidablePred P] :
    (univ.filter (fun x => P (e x))).card = (univ.filter P).card := by
  conv_rhs => rw [← map_univ_equiv e, filter_map, card_map]
  rfl

theorem leaf_count_relabel {X W : Type} [Fintype X] [Fintype W]
    (e : X ≃ W) (Q : Digraph X) [DecidableRel Q.Adj] (D : Digraph W) [DecidableRel D.Adj]
    (same : ∀ x y, Q.Adj x y ↔ D.Adj (e x) (e y)) (L : Finset W)
    (leaves : ∀ w, w ∈ L ↔ (univ.filter (fun z => D.Adj w z ∨ D.Adj z w)).card = 1) :
    (univ.filter (fun x : X => (univ.filter (fun y => Q.Adj x y ∨ Q.Adj y x)).card = 1)).card
        = L.card := by
  classical
  have one (x : X) : (univ.filter (fun y => Q.Adj x y ∨ Q.Adj y x)).card =
      (univ.filter (fun y => D.Adj (e x) y ∨ D.Adj y (e x))).card := by
    simp only [same]
    exact filter_card_equiv e (fun y => D.Adj (e x) y ∨ D.Adj y (e x))
  simp only [one, ← leaves]
  simpa using filter_card_equiv e (fun y => y ∈ L)

end SumnerFinite.Expanded
end

/- Source component GammaUnified -/
section
namespace SumnerFinite
open Finset SimpleGraph Digraph SumnerUniversalTournamentConjecture

variable {W : Type} [Fintype W] [DecidableEq W]

set_option maxHeartbeats 2400000 in
noncomputable def componentGamma (P : W → W → Prop) [DecidableRel P] : ℕ := by
  classical
  let roots := univ.filter (fun c : W => (∃ x, P x c) ∧ (∀ p, ¬ P c p))
  let component := fun c => univ.filter (fun w => Relation.ReflTransGen P w c)
  exact ∑ c ∈ roots, ((component c).card +
    ((component c).filter (fun w => ∀ x, ¬ P x w)).card - 2)

set_option maxHeartbeats 2400000 in
def childPenalty (h : ℕ) := h + (h - 1)

set_option maxHeartbeats 2400000 in
def localGamma (P : W → W → Prop) [DecidableRel P] : ℕ :=
  ∑ v : W, childPenalty ((univ.filter (fun w => P w v)).card)

set_option maxHeartbeats 2400000 in
theorem componentGamma_eq_localGamma (P : W → W → Prop) [DecidableRel P]
    (hparent : ∀ x y z, P x y → P x z → y = z)
    (htop : ∀ w, ∃! c, Relation.ReflTransGen P w c ∧ (∀ p, ¬ P c p)) :
    componentGamma P = localGamma P := by
  classical
  let roots := univ.filter (fun c : W => (∃ x, P x c) ∧ (∀ p, ¬ P c p))
  let C := fun c => univ.filter (fun x => Relation.ReflTransGen P x c)
  let kids := fun v => univ.filter (fun x => P x v)
  let weight := fun v => childPenalty (kids v).card
  have hdisj : (roots : Set W).PairwiseDisjoint C := by
    intro i hi j hj hij
    refine Finset.disjoint_left.mpr (fun w hwi hwj => ?_)
    obtain ⟨c, _, hc⟩ := htop w
    have hi' := hc i ⟨(mem_filter.mp hwi).2, (mem_filter.mp hi).2.2⟩
    have hj' := hc j ⟨(mem_filter.mp hwj).2, (mem_filter.mp hj).2.2⟩
    exact hij (hi'.trans hj'.symm)
  have component_cost (c : W) (hc : c ∈ roots) :
      (C c).card + ((C c).filter (fun w => ∀ x, ¬ P x w)).card - 2 =
        ∑ w ∈ C c, weight w := by
    have hcC : c ∈ C c := mem_filter.mpr ⟨mem_univ _, .refl⟩
    have hp := (mem_filter.mp hc).2.2
    have hcover : (C c).biUnion kids = (C c).erase c := by
      ext x
      constructor
      · intro hx
        obtain ⟨v, hv, hxv⟩ := mem_biUnion.mp hx
        have hxv' : P x v := (mem_filter.mp hxv).2
        exact mem_erase.mpr ⟨fun e => hp v (e ▸ hxv'),
          mem_filter.mpr ⟨mem_univ _, .head hxv' (mem_filter.mp hv).2⟩⟩
      · intro hx
        obtain ⟨hne, hxc⟩ := mem_erase.mp hx
        rcases Relation.ReflTransGen.cases_head (mem_filter.mp hxc).2 with he | ⟨v, hxv, hvc⟩
        · exact (hne he).elim
        · exact mem_biUnion.mpr ⟨v, mem_filter.mpr ⟨mem_univ _, hvc⟩,
            mem_filter.mpr ⟨mem_univ _, hxv⟩⟩
    have hkdisj : ((C c : Finset W) : Set W).PairwiseDisjoint kids := by
      intro i hi j hj hij
      exact Finset.disjoint_left.mpr (fun x hxi hxj =>
        hij (hparent x i j (mem_filter.mp hxi).2 (mem_filter.mp hxj).2))
    have count := congrArg Finset.card hcover
    rw [Finset.card_biUnion hkdisj, Finset.card_erase_of_mem hcC] at count
    have tariff (w : W) :
        weight w + 1 = 2 * (kids w).card + (if ∀ x, ¬ P x w then 1 else 0) := by
      by_cases h : ∀ x, ¬ P x w
      · have hk : kids w = ∅ := eq_empty_iff_forall_notMem.mpr (fun x hx => h x (mem_filter.mp hx).2)
        simp [weight, childPenalty, hk, h]
      · obtain ⟨x, hx⟩ := Classical.not_forall.mp h
        have hk : 0 < (kids w).card := card_pos.mpr ⟨x, mem_filter.mpr ⟨mem_univ _, not_not.mp hx⟩⟩
        simp only [weight, childPenalty, if_neg h, Nat.add_zero]
        omega
    have summed := Finset.sum_congr (rfl : C c = C c) (fun w _ => tariff w)
    simp only [Finset.sum_add_distrib, Finset.sum_const, smul_eq_mul, mul_one,
      ← Finset.mul_sum, Finset.sum_boole, Nat.cast_id] at summed
    have positive := Finset.card_pos.mpr (show (C c).Nonempty from ⟨c, hcC⟩)
    omega
  calc
    componentGamma P = ∑ c ∈ roots, ∑ w ∈ C c, weight w :=
      Finset.sum_congr rfl component_cost
    _ = ∑ w ∈ roots.biUnion C, weight w := (Finset.sum_biUnion hdisj).symm
    _ = ∑ w : W, weight w := by
      apply Finset.sum_subset (Finset.subset_univ _)
      intro w _ hw
      have empty : kids w = ∅ := by
        apply Finset.eq_empty_iff_forall_notMem.mpr
        intro x hx
        obtain ⟨t, ⟨hwt, ht⟩, _⟩ := htop w
        have hr : t ∈ roots := Finset.mem_filter.mpr ⟨Finset.mem_univ _,
          ProofWork.DrossHavetStep.exists_step_of_reflTransGen_step (Finset.mem_filter.mp hx).2 hwt, ht⟩
        exact hw (Finset.mem_biUnion.mpr ⟨t, hr, Finset.mem_filter.mpr ⟨Finset.mem_univ _,hwt⟩⟩)
      simp [weight, childPenalty, empty]
    _ = localGamma P := rfl

set_option maxHeartbeats 2400000 in
theorem componentGamma_le_localGamma (P : W → W → Prop) [DecidableRel P]
    (hparent : ∀ x y z, P x y → P x z → y = z)
    (htop : ∀ w, ∃! c, Relation.ReflTransGen P w c ∧ (∀ p, ¬ P c p)) :
    componentGamma P ≤ localGamma P := (componentGamma_eq_localGamma P hparent htop).le

set_option maxHeartbeats 2400000 in
structure DepthCertificate (T : SimpleGraph W) (r : W) (level : W → ℕ) : Prop where
  zero : level r = 0
  step : ∀ x y, T.Adj x y → level y ≤ level x + 1
  parent : ∀ x, x ≠ r → ∃ y, T.Adj y x ∧ level x = level y + 1

omit [Fintype W] [DecidableEq W] in
set_option maxHeartbeats 2400000 in
theorem DepthCertificate.level_eq_dist {T : SimpleGraph W} {r : W} {level : W → ℕ}
    (cert : DepthCertificate T r level) (hT : T.IsTree) (x : W) :
    level x = T.dist r x := by
  have lip {a b : W} (p : T.Walk a b) : level b ≤ level a + p.length := by
    induction p with
    | nil => simp
    | @cons a b c hab p ih =>
      have := cert.step a b hab
      simp only [SimpleGraph.Walk.length_cons]
      omega
  obtain ⟨p, _, plen⟩ := (hT.connected r x).exists_path_of_dist
  have lo := lip p
  rw [cert.zero, Nat.zero_add, plen] at lo
  apply Nat.le_antisymm lo
  suffices upper : ∀ i y, level y = i → T.dist r y ≤ i from upper _ x rfl
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro y hy
    rcases eq_or_ne y r with rfl | hne
    · simp
    obtain ⟨z, hzy, hlevel⟩ := cert.parent y hne
    have hz := ih (level z) (by omega) z rfl
    have ht := hzy.reachable.dist_triangle_right r
    rw [SimpleGraph.dist_eq_one_iff_adj.mpr hzy] at ht
    omega

set_option maxHeartbeats 2400000 in
def signed (D : Digraph W) (reverse : Bool) : Digraph W :=
  if reverse then ⟨fun x y => D.Adj y x⟩ else D

set_option maxHeartbeats 2400000 in
instance signedDecidable (D : Digraph W) [DecidableRel D.Adj] (rev : Bool) :
    DecidableRel (signed D rev).Adj := by cases rev <;> dsimp [signed] <;> infer_instance

set_option maxHeartbeats 2400000 in
def down (D : Digraph W) (reverse : Bool) (level : W → ℕ) (x y : W) : Prop :=
  (signed D reverse).Adj x y ∧ level y < level x

set_option maxHeartbeats 2400000 in
instance downDecidable (D : Digraph W) [DecidableRel D.Adj] (rev : Bool) (level : W → ℕ) :
    DecidableRel (down D rev level) := fun _ _ => instDecidableAnd

set_option maxHeartbeats 2400000 in
theorem embeds_of_localGamma {n : ℕ} (hn : 2 ≤ n)
    (D : Digraph W) [DecidableRel D.Adj] (hW : Fintype.card W = n)
    {T : SimpleGraph W} (hT : T.IsTree) (hO : D.IsOrientation T)
    {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj] (hG : G.IsTournament)
    (r : W) (rev : Bool) (level : W → ℕ) (cert : DepthCertificate T r level)
    (budget : n + (univ.filter (fun w : W =>
        (univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card = 1)).card +
        localGamma (down D rev level) ≤ Fintype.card V + 1) : Embeds D G := by
  classical
  let g := localGamma (down D rev level)
  apply ProofWork.DrossHavetStep.dross_havet_embed_of_exists_gamma_le hn D hW hT hO G hG g budget
  refine ⟨r, ?_⟩
  have hlevel : level = T.dist r := funext (cert.level_eq_dist hT)
  subst level
  have ho : (signed D rev).IsOrientation T := by
    cases rev
    · exact hO
    · exact ⟨fun x y h => (hO.1 y x h).symm, fun x y h => hO.2 y x h.symm⟩
  obtain ⟨hu, _, ht, _, _⟩ := ProofWork.DrossHavetStep.down_forest_structure hT ho r
  have h := componentGamma_le_localGamma (down D rev (T.dist r)) hu ht
  cases rev
  · exact Or.inl h
  · exact Or.inr h

set_option maxHeartbeats 2400000 in
def checkDepth (D : Digraph W) [DecidableRel D.Adj] (r : W) (level : W → ℕ) : Bool :=
  decide (level r = 0 ∧
    (∀ x y, D.Adj x y ∨ D.Adj y x → level y ≤ level x + 1) ∧
    (∀ x, x ≠ r → ∃ y, (D.Adj y x ∨ D.Adj x y) ∧ level x = level y + 1))

set_option maxHeartbeats 2400000 in
theorem checkDepth_sound (D : Digraph W) [DecidableRel D.Adj] {T : SimpleGraph W}
    (hO : D.IsOrientation T) {r : W} {level : W → ℕ} (ok : checkDepth D r level = true) :
    DepthCertificate T r level := by
  have hh := of_decide_eq_true ok
  refine ⟨hh.1, fun x y h => hh.2.1 x y (OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R1.adj_or_rev_of_isOrientation hO h), ?_⟩
  intro x hx
  obtain ⟨y, hy, hy'⟩ := hh.2.2 x hx
  exact ⟨y, hy.elim (hO.1 y x) (fun h => (hO.1 x y h).symm), hy'⟩

set_option maxHeartbeats 2400000 in
theorem embeds_of_checked_localGamma {n : ℕ} (hn : 2 ≤ n)
    (D : Digraph W) [DecidableRel D.Adj] (hW : Fintype.card W = n) (hD : IsOrientedTree D)
    {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj] (hG : G.IsTournament)
    (r : W) (rev : Bool) (level : W → ℕ) (ok : checkDepth D r level = true)
    (budget : n + (univ.filter (fun w : W =>
        (univ.filter (fun z : W => D.Adj w z ∨ D.Adj z w)).card = 1)).card +
        localGamma (down D rev level) ≤ Fintype.card V + 1) : Embeds D G := by
  obtain ⟨T, hT, hO⟩ := hD
  exact embeds_of_localGamma hn D hW hT hO G hG r rev level (checkDepth_sound D hO ok) budget

end SumnerFinite

namespace SumnerFinite.Expanded
open Finset Digraph

set_option maxHeartbeats 2400000 in
private theorem map_fin_range (n : ℕ) : (List.finRange n).map Fin.val = List.range n := by
  apply List.ext_getElem
  · simp
  · intro i hl hr
    simp [List.finRange]

set_option maxHeartbeats 2400000 in
private theorem range_sum (n : ℕ) (f : ℕ → ℕ) :
    ((List.range n).map f).sum = ∑ i : Fin n, f i.val := by
  rw [← map_fin_range, List.map_map, ← List.toFinset_finRange n,
    List.sum_toFinset _ (List.nodup_finRange _)]
  rfl

set_option maxHeartbeats 2400000 in
private theorem range_count (n : ℕ) (f : ℕ → Bool) :
    ((List.range n).filter f).length = (univ.filter (fun i : Fin n => f i.val)).card := by
  rw [← map_fin_range, List.filter_map, List.length_map]
  rw [← List.toFinset_finRange n, List.filter_toFinset, List.toFinset_card_of_nodup]
  · simp [Function.comp_def]
  · exact (List.nodup_finRange _).filter _

set_option maxHeartbeats 2400000 in
def orderedParents (p : List ℕ) : Prop :=
  ∀ i < p.length, 0 < i → par p i < i

set_option maxHeartbeats 2400000 in
private theorem reverse_excluded {p : List ℕ} (ord : orderedParents p)
    {x y : ℕ} (hx : x < p.length) (hy : y < p.length) :
    (0 < y ∧ par p y = x) → ¬(0 < x ∧ par p x = y) := by
  rintro ⟨yp, yx⟩ ⟨xp,xy⟩
  have ay := ord y hy yp
  have ax := ord x hx xp
  omega

set_option maxHeartbeats 2400000 in
private theorem lit_iff {p : List ℕ} (ord : orderedParents p) (b x y : ℕ)
    (hx : x < p.length) (hy : y < p.length) (hs : shape p x y = true) :
    (lit b (arcLit p x y) = true ↔ adj p b x y = true) ∧
    (lit b (arcLit p x y) = false ↔ adj p b y x = true) := by
  have ex := reverse_excluded ord hx hy
  simp only [shape, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hs
  have odd (v : ℕ) : (2*v+1)/2 = v ∧ (2*v+1)%2 = 1 := by omega
  have even (v : ℕ) : (2*v)/2 = v ∧ (2*v)%2 = 0 := by omega
  rcases hs with a | a
  · have hnot := ex a
    simp only [arcLit, if_pos a, lit, (odd _).1, (odd _).2, adj, Bool.or_eq_true,
      Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Bool.not_eq_true']
    simp_all
  · have hnot : ¬(0 < y ∧ par p y = x) := fun h => ex h a
    simp only [arcLit, if_neg hnot, lit, (even _).1, (even _).2, adj, Bool.or_eq_true,
      Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Bool.not_eq_true']
    simp_all

set_option maxHeartbeats 2400000 in
private theorem gamma_filter_empty (row : GammaRow) (b : ℕ) (rev : Bool) :
    gammaValue (row.filter (!·.isEmpty)) b rev = gammaValue row b rev := by
  induction row with
  | nil => rfl
  | cons g tail ih =>
    cases g with
    | nil => simpa [gammaValue] using ih
    | cons a g =>
      change _ + gammaValue (tail.filter (!·.isEmpty)) b rev = _ + gammaValue tail b rev
      rw [ih]

set_option maxHeartbeats 2400000 in
private theorem heights_at (p : List ℕ) (r i : ℕ) (hi : i < p.length) :
    ((List.range p.length).map (level p r))[i]! = level p r i := by
  simp [List.getElem!_eq_getElem?_getD, List.getElem?_map, hi]

set_option maxHeartbeats 2400000 in
theorem gamma_public {p : List ℕ} (ord : orderedParents p) (b r : ℕ) (rev : Bool)
    (D : Digraph (Fin p.length)) [DecidableRel D.Adj]
    (arcs : ∀ x y : Fin p.length, D.Adj x y ↔ adj p b x.val y.val = true) :
    gammaValue (gammaRow p r) b rev =
      localGamma (down D rev (fun z => level p r z.val)) := by
  let vtx := List.range p.length
  let hts := vtx.map (level p r)
  let subset (v w : ℕ) := shape p v w && decide (hts[v]! < hts[w]!)
  let count (v : ℕ) := ((vtx.filter (fun w => (lit b (arcLit p w v) != rev) && subset v w))).length
  have per (v : Fin p.length) :
      count v = (univ.filter (fun w => down D rev (fun z => level p r z.val) w v)).card := by
    rw [show count v = ((vtx.filter (fun w => (lit b (arcLit p w v) != rev) && subset v w))).length from rfl,
      show vtx = List.range p.length from rfl, range_count]
    congr 1
    ext w
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, subset,
      Bool.and_eq_true, decide_eq_true_eq]
    have hw := heights_at p r w.val w.isLt
    have hv := heights_at p r v.val v.isLt
    change ((lit b (arcLit p w v) != rev) = true ∧ shape p v w = true ∧
        hts[v.val]! < hts[w.val]!) ↔ _
    rw [show hts[v.val]! = _ from hv, show hts[w.val]! = _ from hw]
    have symm : shape p v w = shape p w v := by simp [shape,Bool.or_comm]
    rw [symm]
    have shape_of {i j : Fin p.length} (a : D.Adj i j) : shape p i j = true := by
      have h := (arcs _ _).mp a
      simp_all [adj, shape, Bool.or_eq_true, Bool.and_eq_true]
      tauto
    cases rev with
    | false =>
      simp only [down, signed, Bool.false_eq_true, if_false, Bool.bne_false]
      constructor
      · rintro ⟨a, sh, ht⟩
        exact ⟨(arcs _ _).mpr ((lit_iff ord b _ _ w.isLt v.isLt sh).1.mp a), ht⟩
      · rintro ⟨a,ht⟩
        have sh := shape_of a
        exact ⟨(lit_iff ord b _ _ w.isLt v.isLt sh).1.mpr ((arcs _ _).mp a),sh,ht⟩
    | true =>
      simp only [down, signed, if_true, Bool.bne_true, Bool.not_eq_true']
      constructor
      · rintro ⟨a,sh,ht⟩
        exact ⟨(arcs _ _).mpr ((lit_iff ord b _ _ w.isLt v.isLt sh).2.mp a),ht⟩
      · rintro ⟨a,ht⟩
        have sh : shape p w v = true := symm ▸ shape_of a
        exact ⟨(lit_iff ord b _ _ w.isLt v.isLt sh).2.mpr ((arcs _ _).mp a),sh,ht⟩
  unfold gammaRow
  rw [gamma_filter_empty]
  simp only [gammaValue, List.map_map, Function.comp_def, List.filter_map, List.filter_filter, List.length_map]
  change ((List.range p.length).map (fun v => childPenalty (count v))).sum = _
  rw [range_sum]
  unfold localGamma
  exact Finset.sum_congr rfl (fun v _ => congrArg childPenalty (per v))

set_option maxHeartbeats 2400000 in
theorem gamma_of_tag {p : List ℕ} {n m b t : ℕ} (length_ok : p.length = n)
    (small : t < 2*n) (ok : accepts n m (features p m) b t = true) :
    gammaValue (gammaRow p (t/2)) b (t%2 == 1) < m := by
  have ht : t/2 < p.length := by omega
  simpa [accepts, small, features, List.getElem?_map, List.getElem?_range, ht] using ok

set_option maxHeartbeats 2400000 in
theorem gamma_public_n {p : List ℕ} {n : ℕ} (length_ok : p.length = n)
    (ord : orderedParents p) (b r : ℕ) (rev : Bool) (D : Digraph (Fin n)) [DecidableRel D.Adj]
    (arcs : ∀ x y : Fin n, D.Adj x y ↔ adj p b x.val y.val = true) :
    gammaValue (gammaRow p r) b rev = localGamma (down D rev (fun z => level p r z.val)) := by
  subst n
  exact gamma_public ord b r rev D arcs

end SumnerFinite.Expanded

namespace SumnerFinite.Expanded

set_option maxHeartbeats 2400000 in
private theorem geo_height (p : List ℕ) (n r i : ℕ) (hi : i < n) :
    ((List.range n).map (level p r))[i]! = level p r i := by
  simp [List.getElem!_eq_getElem?_getD, List.getElem?_map, hi]

set_option maxHeartbeats 2400000 in
theorem geoCheck_ordered (p : List ℕ) (h : geoCheck p p.length = true) : orderedParents p := by
  simp only [geoCheck, Bool.and_eq_true] at h
  intro i hi ip
  have hi' := List.all_eq_true.mp h.1 i (List.mem_range.mpr hi)
  have hn : i ≠ 0 := by omega
  simpa [hn] using hi'

set_option maxHeartbeats 2400000 in
theorem geoCheck_depth (p : List ℕ) (n : ℕ) (h : geoCheck p n = true)
    (T : SimpleGraph (Fin n)) (exactShape : ∀ x y, T.Adj x y ↔ shape p x y = true)
    (r : Fin n) : DepthCertificate T r (fun i => level p r i) := by
  simp only [geoCheck, Bool.and_eq_true] at h
  have := List.all_eq_true.mp h.2 r.val (List.mem_range.mpr r.isLt)
  simp only [Bool.and_eq_true] at this
  obtain ⟨hz,ht⟩ := this
  constructor
  · simpa [geo_height p n r r r.isLt] using hz
  · intro x y hxy
    have hx := List.all_eq_true.mp ht x.val (List.mem_range.mpr x.isLt)
    simp only [Bool.and_eq_true] at hx
    have hy := List.all_eq_true.mp hx.1 y.val
      (List.mem_filter.mpr ⟨List.mem_range.mpr y.isLt, (exactShape x y).mp hxy⟩)
    simpa [geo_height p n r x x.isLt, geo_height p n r y y.isLt] using hy
  · intro x hx
    have hv := List.all_eq_true.mp ht x.val (List.mem_range.mpr x.isLt)
    have hx' : x.val ≠ r.val := fun e => hx (Fin.ext e)
    simp only [Bool.and_eq_true] at hv
    have hv' := hv.2
    simp only [beq_eq_false_iff_ne.mpr hx', Bool.false_or, List.any_eq_true,
      List.mem_filter, List.mem_range, beq_iff_eq] at hv'
    obtain ⟨y,⟨hy,hsy⟩,he⟩ := hv'
    exact ⟨⟨y,hy⟩,((exactShape x ⟨y,hy⟩).mpr hsy).symm,by
      simpa [geo_height p n r x x.isLt, geo_height p n r y hy] using he⟩

end SumnerFinite.Expanded

namespace SumnerFinite.Expanded
open Finset SimpleGraph Digraph SumnerUniversalTournamentConjecture

set_option maxHeartbeats 2400000 in
private theorem diagram_undirected (p : List ℕ) (b x y : ℕ) :
    shape p x y = true ↔ adj p b x y = true ∨ adj p b y x = true := by
  simp only [shape,adj,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,
    Bool.not_eq_true']
  cases b.testBit (x-1) <;> cases b.testBit (y-1) <;> simp <;> tauto

set_option maxHeartbeats 2400000 in
theorem embeds_of_gamma_witness {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    {n m b : ℕ} (hn : 2 ≤ n) (D : Digraph W) [DecidableRel D.Adj]
    (hD : IsOrientedTree D) (L : Finset W)
    (leaves : ∀ w, w ∈ L ↔ (univ.filter (fun z => D.Adj w z ∨ D.Adj z w)).card = 1)
    (hm : L.card + m = n) (G : Digraph V) [DecidableRel G.Adj] (hg : G.IsTournament)
    (hv : Fintype.card V = 2*n-2) (p : List ℕ) (len : p.length = n)
    (geo : geoCheck p n = true) (r : Fin n) (rev : Bool)
    (cost : gammaValue (gammaRow p r.val) b rev < m) (e : Fin n ≃ W)
    (same : ∀ x y, (graph p b).Adj x y ↔ D.Adj (e x) (e y)) : Embeds D G := by
  let Q := graph (n:=n) p b
  have ord : orderedParents p := geoCheck_ordered p (by simpa only [len] using geo)
  let lev := fun i : Fin n => level p r.val i.val
  have smallCost : localGamma (down Q rev lev) < m := by
    rw [← gamma_public_n len ord b r.val rev Q (fun _ _ => Iff.rfl)]
    exact cost
  have counted := leaf_count_relabel e Q D same L leaves
  obtain ⟨T,tree,orient⟩ := oriented_relabel e Q D same hD
  have shapeOK (x y : Fin n) : T.Adj x y ↔ shape p x.val y.val = true := by
    rw [diagram_undirected p b]
    exact ⟨fun xy => OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R1.adj_or_rev_of_isOrientation orient xy,
      fun h => h.elim (orient.1 x y) (fun hy => (orient.1 y x hy).symm)⟩
  have embedded := embeds_of_localGamma hn Q (Fintype.card_fin n) tree orient G hg r rev lev
    (geoCheck_depth p n geo T shapeOK r) (by rw [counted,hv]; omega)
  exact embed_transport D G p b e same embedded

set_option maxHeartbeats 2400000 in
theorem gamma_from_model {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    {n m b tag : ℕ} (hn : 2 ≤ n) (D : Digraph W) [DecidableRel D.Adj]
    (hD : IsOrientedTree D) (L : Finset W)
    (leaves : ∀ w, w ∈ L ↔ (univ.filter (fun z => D.Adj w z ∨ D.Adj z w)).card = 1)
    (hm : L.card + m = n) (G : Digraph V) [DecidableRel G.Adj] (hg : G.IsTournament)
    (hv : Fintype.card V = 2*n-2) (p : List ℕ) (len : p.length = n)
    (geo : geoCheck p n = true) (small : tag < 2*n)
    (ok : accepts n m (features p m) b tag = true) (e : Fin n ≃ W)
    (same : ∀ x y, (graph p b).Adj x y ↔ D.Adj (e x) (e y)) : Embeds D G := by
  exact embeds_of_gamma_witness hn D hD L leaves hm G hg hv p len geo
    ⟨tag/2, by omega⟩ (tag%2 == 1) (gamma_of_tag len small ok) e same

end SumnerFinite.Expanded
end

/- Source component FiniteSplit -/
section
namespace SumnerFinite
open Finset

variable {W : Type*} [Fintype W]

def labelBudgets (ρ : W → ℤ) (outdeg indeg : ℕ) : Bool :=
  decide ((univ.filter (fun w => 0 < ρ w)).card ≤ outdeg ∧
    (univ.filter (fun w => ρ w < 0)).card ≤ indeg ∧
    ∀ u, (0 < ρ u →
      (univ.filter (fun w => 0 < ρ w ∧ ρ w < ρ u)).card +
        2 * (univ.filter (fun w => ρ w = ρ u)).card ≤ outdeg + 2) ∧
      (ρ u < 0 →
      (univ.filter (fun w => ρ u < ρ w ∧ ρ w < 0)).card +
        2 * (univ.filter (fun w => ρ w = ρ u)).card ≤ indeg + 2))

theorem labelBudgets_sound {ρ : W → ℤ} {o i : ℕ} (ok : labelBudgets ρ o i = true) :
    ∀ j : ℤ, (0 < j →
      (univ.filter (fun w => 0 < ρ w ∧ ρ w < j)).card +
        2 * (univ.filter (fun w => ρ w = j)).card ≤ o + 2 ∧
      (univ.filter (fun w => 0 < ρ w ∧ ρ w ≤ j)).card ≤ o) ∧
      (j < 0 → (univ.filter (fun w => j < ρ w ∧ ρ w < 0)).card +
        2 * (univ.filter (fun w => ρ w = j)).card ≤ i + 2 ∧
      (univ.filter (fun w => j ≤ ρ w ∧ ρ w < 0)).card ≤ i) := by
  obtain ⟨hout, hin, hw⟩ := of_decide_eq_true ok
  intro j
  have hp (P : W → Prop) [DecidablePred P] :
      (univ.filter (fun w => 0 < ρ w ∧ P w)).card ≤ o :=
    le_trans (Finset.card_le_card (Finset.monotone_filter_right _ (fun _ _ h => h.1))) hout
  have hm (P : W → Prop) [DecidablePred P] :
      (univ.filter (fun w => P w ∧ ρ w < 0)).card ≤ i :=
    le_trans (Finset.card_le_card (Finset.monotone_filter_right _ (fun _ _ h => h.2))) hin
  by_cases hex : ∃ w, ρ w = j
  · obtain ⟨w, rfl⟩ := hex
    exact ⟨fun h => ⟨(hw w).1 h, hp _⟩, fun h => ⟨(hw w).2 h, hm _⟩⟩
  · have he : (univ.filter (fun w => ρ w = j)) = ∅ :=
      Finset.eq_empty_iff_forall_notMem.mpr (fun x hx => hex ⟨x, (mem_filter.mp hx).2⟩)
    simp only [he, card_empty, Nat.mul_zero, Nat.add_zero]
    exact ⟨fun _ => ⟨le_trans (hp _) (by omega), hp _⟩,
      fun _ => ⟨le_trans (hm _) (by omega), hm _⟩⟩

end SumnerFinite
end

/- Source component RootSplit -/
section
namespace SumnerFinite.RootSplit
open Finset Digraph SimpleGraph SumnerUniversalTournamentConjecture
variable {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]

abbrev Smaller (n : ℕ) := ∀ m, 2 ≤ m → m < n →
  ∀ {X : Type} [Fintype X] [DecidableEq X] (D : Digraph X) [DecidableRel D.Adj],
    Fintype.card X = m → IsOrientedTree D →
    ∀ {Y : Type} [Fintype Y] [DecidableEq Y] (G : Digraph Y) [DecidableRel G.Adj],
      Fintype.card Y = 2*m-2 → G.IsTournament → Embeds D G

def valid (D : Digraph W) [DecidableRel D.Adj] (r : W) (ρ : W → ℤ) : Bool :=
  decide ((∀ w, ρ w = 0 ↔ w = r) ∧ ∀ x y, D.Adj x y →
    (x = r → 0 < ρ y) ∧ (y = r → ρ x < 0) ∧ (x ≠ r → y ≠ r → ρ x = ρ y))

def quota (ρ : W → ℤ) : ℕ :=
  max (univ.filter (fun w => 0 < ρ w)).card (univ.sup fun x =>
    if 0 < ρ x then ((univ.filter (fun w => 0 < ρ w ∧ ρ w < ρ x)).card +
      2 * (univ.filter (fun w => ρ w = ρ x)).card - 2) else 0)

omit [DecidableEq W] in
private theorem quota_spec (ρ : W → ℤ) :
    (univ.filter (fun w => 0 < ρ w)).card ≤ quota ρ ∧
    ∀ x, 0 < ρ x →
      (univ.filter (fun w => 0 < ρ w ∧ ρ w < ρ x)).card +
        2 * (univ.filter (fun w => ρ w = ρ x)).card ≤ quota ρ + 2 := by
  refine ⟨le_max_left _ _, fun x h => ?_⟩
  have le := Finset.le_sup (f := fun y => if 0 < ρ y then
      ((univ.filter (fun w => 0 < ρ w ∧ ρ w < ρ y)).card +
      2 * (univ.filter (fun w => ρ w = ρ y)).card - 2) else 0) (mem_univ x)
  rw [if_pos h] at le
  exact Nat.sub_le_iff_le_add.mp (le.trans (le_max_right _ _))

theorem budget_of_quotas (ρ : W → ℤ) {outD inD : ℕ}
    (ho : quota ρ ≤ outD) (hi : quota (fun w => -ρ w) ≤ inD) :
    SumnerFinite.labelBudgets ρ outD inD = true := by
  obtain ⟨totalO, branchO⟩ := quota_spec ρ
  obtain ⟨totalI, branchI⟩ := quota_spec (fun w => -ρ w)
  simp only [Left.neg_pos_iff, neg_lt_neg_iff, neg_inj] at totalI branchI
  apply decide_eq_true
  refine ⟨totalO.trans ho, totalI.trans hi, fun x => ⟨fun h => (branchO x h).trans (by omega), ?_⟩⟩
  intro h
  have bound := branchI x h
  have eq : univ.filter (fun w => ρ w < 0 ∧ ρ x < ρ w) =
      univ.filter (fun w => ρ x < ρ w ∧ ρ w < 0) :=
    Finset.filter_congr fun _ _ => and_comm
  rw [eq] at bound
  exact bound.trans (Nat.add_le_add_right hi _)

def covers (D : Digraph W) [DecidableRel D.Adj] (r : W) (ρ : W → ℤ)
    (N score : ℕ) : Bool := valid D r ρ &&
  decide (quota ρ ≤ score ∧ score + quota (fun w => -ρ w) ≤ N - 1)

theorem embeds_of_covers {n : ℕ} (ih : Smaller n) (D : Digraph W) [DecidableRel D.Adj]
    (hW : Fintype.card W = n) (hD : IsOrientedTree D)
    (G : Digraph V) [DecidableRel G.Adj] (hG : G.IsTournament)
    (r : W) (ρ : W → ℤ) (v : V)
    (ok : covers D r ρ (Fintype.card V) ((univ.filter (G.Adj v)).card) = true) :
    Embeds D G := by
  obtain ⟨valid', cost'⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨zero, edge⟩ := of_decide_eq_true valid'
  obtain ⟨outB, inB⟩ := of_decide_eq_true cost'
  have degrees := OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1.out_add_in hG v
  have incoming : quota (fun w => -ρ w) ≤ (univ.filter (G.Adj · v)).card :=
    Nat.le_of_add_le_add_left (inB.trans_eq degrees.symm)
  exact OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1.embeds_of_split
    ih hW hD hG r v ρ zero edge
    (SumnerFinite.labelBudgets_sound (budget_of_quotas ρ outB incoming))

theorem embeds_of_canonical {X : Type} [Fintype X] [DecidableEq X]
    {n : ℕ} (ih : Smaller n) (D : Digraph W) [DecidableRel D.Adj]
    (hW : Fintype.card W = n) (hD : IsOrientedTree D)
    (Q : Digraph X) [DecidableRel Q.Adj] (e : X ≃ W)
    (adj : ∀ x y, Q.Adj x y ↔ D.Adj (e x) (e y))
    (G : Digraph V) [DecidableRel G.Adj] (hG : G.IsTournament)
    (r : X) (ρ : X → ℤ) (v : V)
    (ok : covers Q r ρ (Fintype.card V) ((univ.filter (G.Adj v)).card) = true) :
    Embeds D G := by
  obtain ⟨T, hT, hO⟩ := hD
  let S := T.comap e
  let iso : S ≃g T := ⟨e, Iff.rfl⟩
  have hQ : IsOrientedTree Q := by
    refine ⟨S, iso.isTree_iff.mpr hT, fun x y h => hO.1 _ _ ((adj x y).mp h), ?_⟩
    intro x y h
    rw [adj, adj]
    exact hO.2 _ _ h
  obtain ⟨f,hf⟩ := embeds_of_covers ih Q ((Fintype.card_congr e).trans hW) hQ G hG r ρ v ok
  refine ⟨⟨fun w => f (e.symm w), ?_⟩, hf.comp e.symm.injective⟩
  intro w w' h
  apply f.map_adj'
  apply (adj _ _).mpr
  simpa using h

end SumnerFinite.RootSplit
end

/- Source component ScoreGaps -/
section
namespace SumnerFinite.ScoreGaps
open Finset Digraph SumnerUniversalTournamentConjecture
open OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1_H2_R1
variable {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj]

abbrev score (v : V) := (univ.filter (G.Adj v)).card

theorem low_count (hg : G.IsTournament) (X : Finset V) (a : ℕ)
    (small : ∀ v ∈ X, score G v ≤ a) : X.card ≤ 2*a+1 := by
  apply dom_count hg X a (.inr ?_)
  intro v hv
  exact (Finset.card_le_card (Finset.filter_subset_filter _ (Finset.subset_univ X))).trans (small v hv)

theorem high_count (hg : G.IsTournament) (X : Finset V) (b : ℕ)
    (large : ∀ v ∈ X, b ≤ score G v) : X.card ≤ 2*(Fintype.card V-1-b)+1 := by
  apply dom_count hg X _ (.inl ?_)
  intro v hv
  have total := OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1.out_add_in hg v
  have high := large v hv
  change b ≤ (univ.filter (G.Adj v)).card at high
  have lower (o i N threshold : ℕ) (eq : o+i=N-1) (le : threshold ≤ o) :
      i ≤ N-1-threshold := Nat.le_sub_of_add_le' ((Nat.add_le_add_right le i).trans eq.le)
  exact (Finset.card_le_card (Finset.filter_subset_filter _ (Finset.subset_univ X))).trans
    (lower _ _ _ _ total high)

theorem exists_in_score_gap (hg : G.IsTournament) (a b : ℕ) (hb : b < Fintype.card V)
    (wide : Fintype.card V < 2*(b-a)) : ∃ v : V, a < score G v ∧ score G v < b := by
  classical
  by_contra missing
  let X := univ.filter (fun v => score G v ≤ a)
  have lo := low_count G hg X a (fun v hv => (mem_filter.mp hv).2)
  have hi := high_count G hg Xᶜ b (fun v hv => by
    by_contra! small
    exact missing ⟨v,lt_of_not_ge (fun h => (mem_compl.mp hv) (mem_filter.mpr ⟨mem_univ _,h⟩)),small⟩)
  have count := Finset.card_compl_add_card X
  omega

theorem embeds_of_leaf_allowance {n b : ℕ} {W : Type} [Fintype W] [DecidableEq W]
    (ih : RootSplit.Smaller n) (D : Digraph W) [DecidableRel D.Adj]
    (hw : Fintype.card W = n) (ht : IsOrientedTree D) (L : Finset W)
    (leaves : ∀ w, w ∈ L ↔ (univ.filter (fun z => D.Adj w z ∨ D.Adj z w)).card = 1)
    (hpos : 1 ≤ L.card) (range : L.card+2 ≤ n) (hb : b ≤ L.card)
    (sink : (L.filter (fun l => ∃ z, D.Adj z l)).card ≤ L.card-b)
    (hv : Fintype.card V = 2*n-2) (hg : G.IsTournament)
    (many : 2*(n-L.card) ≤ (univ.filter (fun v => score G v ≤ n-2)).card+2)
    (minimum : ∀ v, n ≤ score G v+1+b) : Embeds D G := by
  classical
  have subset : univ.filter (fun v : V => score G v ≤ n-2) ⊆
      univ.filter (fun v : V => n ≤ (univ.filter (fun u => G.Adj u v)).card+1+0) := by
    intro v h
    have low := (mem_filter.mp h).2
    change (univ.filter (G.Adj v)).card ≤ n-2 at low
    have total := OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1.out_add_in hg v
    rw [hv] at total
    have arithmetic (o i N : ℕ) (hn : 2 ≤ N) (eq : o+i=2*N-2-1) (le : o ≤ N-2) :
        N ≤ i+1+0 := by omega
    exact mem_filter.mpr ⟨mem_univ _,arithmetic _ _ n (by omega) total low⟩
  apply cad_embed ih D hw ht G hv hg L leaves hpos range 0 b L.card L.card 0
  · exact many.trans (Nat.add_le_add_right (Finset.card_le_card subset) _)
  · exact minimum
  · intro w; exact ⟨card_le_card (filter_subset _ _),card_le_card (filter_subset _ _)⟩
  · decide
  · simp
  · intro F small
    have zero : F+0+1-L.card=0 := by omega
    rw [zero]
    by_cases enough : L.card-b ≤ F
    · have bound (t : ℕ) : min (L.filter (fun l => ∃ z, D.Adj z l)).card t ≤ F :=
        (min_le_left _ _).trans (sink.trans enough)
      simpa using bound (L.card * (2 * (F+b+1-L.card)-1))
    · have z : F+b+1-L.card=0 := by omega
      simp [z]

theorem embeds_twelve_8_9_19 {W : Type} [Fintype W] [DecidableEq W]
    (ih : RootSplit.Smaller 12) (D : Digraph W) [DecidableRel D.Adj]
    (hw : Fintype.card W = 12) (ht : IsOrientedTree D) (L : Finset W)
    (leaves : ∀ w, w ∈ L ↔ (univ.filter (fun z => D.Adj w z ∨ D.Adj z w)).card = 1)
    (hk : L.card = 7) (sinks : (L.filter (fun l => ∃ z, D.Adj z l)).card ≤ 4)
    (hv : Fintype.card V = 22) (hg : G.IsTournament)
    (band : ∀ v, score G v = 8 ∨ score G v = 9 ∨ score G v = 19) : Embeds D G := by
  let X := univ.filter (fun v => score G v ≤ 10)
  have top := high_count G hg Xᶜ 19 (fun v hv => by
    have notlow : ¬ score G v ≤ 10 := fun h => (mem_compl.mp hv) (mem_filter.mpr ⟨mem_univ _,h⟩)
    rcases band v with eq | eq | eq <;> omega)
  have size := Finset.card_compl_add_card X
  rw [hv] at top size
  apply embeds_of_leaf_allowance G (b:=3) ih D hw ht L leaves (by omega) (by omega) (by omega)
    (by omega) hv hg
  · change 2*(12-L.card) ≤ X.card+2
    omega
  · intro v; rcases band v with eq | eq | eq <;> omega

end SumnerFinite.ScoreGaps
end

/- Source component SplitTen -/
section
namespace SumnerFinite.Expanded
open Finset Digraph SimpleGraph SumnerUniversalTournamentConjecture
open SumnerFinite.RootSplit

def diagram (n : ℕ) (p : List ℕ) (bits : ℕ) : Digraph (Fin n) :=
  ⟨fun x y => adj p bits x y = true⟩
instance (n : ℕ) (p : List ℕ) (bits : ℕ) : DecidableRel (diagram n p bits).Adj :=
  fun x y => inferInstanceAs (Decidable (adj p bits x y = true))

def branch (p : List ℕ) (r : ℕ) : ℕ → ℕ → ℕ
  | 0, _ => par p r
  | h+1, x => if x = 0 then par p r else
      if par p x = r then x else branch p r h (par p x)

def branchLabels (n : ℕ) (p : List ℕ) (bits r : ℕ) : Fin n → ℤ :=
  let ns := List.range n
  let first := (ns.map fun i => if i = r then n else branch p r n i).toArray
  let size := (ns.map fun a => first.toList.count a).toArray
  let labels := (ns.map fun x =>
    let a := first[x]?.getD n
    let z : ℤ := ↑((n - size[a]?.getD 0) * (n+1) + a+1)
    if x = r then 0 else if adj p bits r a then z else -z).toArray
  fun i => labels[i.val]?.getD 0

def splitPairs (n : ℕ) (p : List ℕ) (bits : ℕ) : List (ℕ × ℕ) :=
  (List.finRange n).filterMap fun (r : Fin n) =>
    let ρ := branchLabels n p bits r
    if valid (diagram n p bits) r ρ then
      some (quota ρ, quota fun w => -ρ w)
    else none

def hit (pairs : List (ℕ × ℕ)) (N d : ℕ) : Bool :=
  pairs.any fun pair => decide (pair.1 ≤ d ∧ d + pair.2 ≤ N - 1)

theorem hit_sound {n : ℕ} (p : List ℕ) (bits : ℕ) {N d : ℕ}
    (h : hit (splitPairs n p bits) N d = true) :
    ∃ r : Fin n, covers (diagram n p bits) r (branchLabels n p bits r) N d = true := by
  obtain ⟨pair,hpair,hcost⟩ := List.any_eq_true.mp h
  obtain ⟨r,_,hr⟩ := List.mem_filterMap.mp hpair
  by_cases good : valid (diagram n p bits) r (branchLabels n p bits r) = true
  · simp only [good, if_true, Option.some.injEq] at hr
    subst pair
    exact ⟨r, Bool.and_eq_true_iff.mpr ⟨good,hcost⟩⟩
  · simp [good] at hr

theorem embeds_of_hit {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    {n : ℕ} (ih : Smaller n) (D : Digraph W) [DecidableRel D.Adj]
    (hW : Fintype.card W = n) (hD : IsOrientedTree D) (p : List ℕ) (bits : ℕ)
    (e : Fin n ≃ W) (adj' : ∀ x y : Fin n, adj p bits x y = true ↔ D.Adj (e x) (e y))
    (G : Digraph V) [DecidableRel G.Adj] (hG : G.IsTournament) (v : V)
    (h : hit (splitPairs n p bits) (Fintype.card V) ((univ.filter (G.Adj v)).card) = true) :
    Embeds D G := by
  obtain ⟨r,cert⟩ := hit_sound p bits h
  exact embeds_of_canonical ih D hW hD (diagram n p bits) e adj' G hG r _ v cert

end SumnerFinite.Expanded

namespace SumnerFinite.RootSplit
open Finset Digraph SumnerUniversalTournamentConjecture
variable {V : Type} [Fintype V] [DecidableEq V] {G : Digraph V} [DecidableRel G.Adj]

abbrev OneDeletionStrong (G : Digraph V) :=
  ∀ S : Finset V, S.card ≤ 1 → ∀ U : Finset V, Disjoint S U → U.Nonempty →
    S ∪ U ≠ univ → ∃ u ∈ U, ∃ v, v ∉ S ∧ v ∉ U ∧ G.Adj v u

theorem semidegree_two (strong : OneDeletionStrong G) (order : 3 ≤ Fintype.card V)
    (hG : G.IsTournament) (v : V) :
    2 ≤ (univ.filter (G.Adj v)).card ∧ 2 ≤ (univ.filter (G.Adj · v)).card := by
  classical
  have small (S : Finset V) (hs : S.card ≤ 1) : S ∪ {v} ≠ univ := by
    intro eq
    have bound := card_union_le S {v}
    rw [eq, card_univ, card_singleton] at bound
    omega
  constructor
  · let S := univ.filter (G.Adj v)
    by_contra! few
    have one : S.card ≤ 1 := by dsimp [S]; omega
    let U := (S ∪ {v})ᶜ
    have hU : U.Nonempty := Finset.nonempty_iff_ne_empty.mpr (by
      change (S ∪ {v})ᶜ ≠ ∅
      exact fun h => small S one ((compl_eq_empty_iff _).mp h))
    have hd : Disjoint S U := disjoint_left.mpr (fun a ha hu =>
      (mem_compl.mp hu) (mem_union_left _ ha))
    have vS : v ∉ S := fun h => (hG.1 v) (mem_filter.mp h).2
    have vu : v ∉ U := fun h => (mem_compl.mp h) (mem_union_right _ (mem_singleton_self v))
    have proper : S ∪ U ≠ univ := by
      intro eq
      have hv : v ∈ S ∪ U := by rw [eq]; exact mem_univ _
      exact (mem_union.mp hv).elim vS vu
    obtain ⟨u,hu,w,hwS,hwU,e⟩ := strong S one U hd hU proper
    have hmem : w ∈ S ∪ {v} := not_not.mp (fun h => hwU (mem_compl.mpr h))
    have ew := mem_singleton.mp ((mem_union.mp hmem).resolve_left hwS)
    subst w
    exact (mem_compl.mp hu) (mem_union_left _ (mem_filter.mpr ⟨mem_univ _,e⟩))
  · let S := univ.filter (G.Adj · v)
    by_contra! few
    have one : S.card ≤ 1 := by dsimp [S]; omega
    have hd : Disjoint S {v} := disjoint_singleton_right.mpr fun h =>
      (hG.1 v) (mem_filter.mp h).2
    obtain ⟨u,hu,w,hw,_,e⟩ := strong S one {v} hd (singleton_nonempty v) (small _ one)
    rw [mem_singleton.mp hu] at e
    exact hw (mem_filter.mpr ⟨mem_univ _,e⟩)

theorem exists_low_score {n : ℕ} (hn : 2 ≤ n) (hG : G.IsTournament)
    (order : Fintype.card V = 2*n-2) :
    ∃ v : V, (univ.filter (G.Adj v)).card ≤ n-2 := by
  classical
  by_contra! hall
  have all' : ∀ v : V, n-1 ≤ (univ.filter (G.Adj v)).card := fun v => by
    have := hall v; omega
  have cons := Finset.sum_le_sum (s := (univ : Finset V)) (fun x _ => all' x)
  have tot := SumnerFiniteScores.twice_score_sum G hG univ
  simp only [sum_const, card_univ, smul_eq_mul] at cons tot
  obtain ⟨a, rfl⟩ : ∃ a, n = a+2 := ⟨n-2, by omega⟩
  have ord : Fintype.card V = 2*a+2 := by omega
  rw [ord] at cons tot
  rw [show a+2-1 = a+1 by omega] at cons
  nlinarith

end SumnerFinite.RootSplit

namespace SumnerFinite.Expanded
open Finset Digraph SumnerUniversalTournamentConjecture SumnerFinite.RootSplit
def requestedScores (n m tag : ℕ) : List ℕ :=
  if tag = 2*n+2*m then (List.range (n-3)).map (·+2)
  else (List.range (n-6)).map (·+(n+2))

theorem exists_requestedScore {V : Type} [Fintype V] [DecidableEq V]
    {G : Digraph V} [DecidableRel G.Adj] {n m tag : ℕ} (hn : 10 ≤ n)
    (hg : G.IsTournament) (hv : Fintype.card V = 2*n-2) (strong : OneDeletionStrong G)
    (high : ∃ v : V, n+1 < (univ.filter (G.Adj v)).card) :
    ∃ v : V, (univ.filter (G.Adj v)).card ∈ requestedScores n m tag := by
  by_cases eq : tag = 2*n+2*m
  · obtain ⟨v,lo⟩ := exists_low_score (by omega) hg hv
    have lb := (semidegree_two strong (by omega) hg v).1
    refine ⟨v, ?_⟩
    rw [requestedScores, if_pos eq, List.mem_map]
    exact ⟨(univ.filter (G.Adj v)).card - 2, List.mem_range.mpr (by omega), by omega⟩
  · obtain ⟨v,hi⟩ := high
    have lb := (semidegree_two strong (by omega) hg v).2
    have sum := OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1.out_add_in hg v
    change (univ.filter (G.Adj v)).card + (univ.filter (G.Adj · v)).card = Fintype.card V - 1 at sum
    rw [hv] at sum
    have upper : (univ.filter (G.Adj v)).card ≤ 2*n-5 := by omega
    refine ⟨v, ?_⟩
    rw [requestedScores, if_neg eq, List.mem_map]
    exact ⟨(univ.filter (G.Adj v)).card - (n+2), List.mem_range.mpr (by omega), by omega⟩

end SumnerFinite.Expanded

namespace SumnerFinite.Expanded
open Finset Digraph SumnerUniversalTournamentConjecture SumnerFinite.RootSplit
abbrev Wire (n : ℕ) := Fin n × List ℤ × ℕ × ℕ

def wireLabel {n : ℕ} (w : Wire n) (i : Fin n) : ℤ := w.2.1[i.val]?.getD 0

def wireOK (n : ℕ) (p : List ℕ) (bits : ℕ) (w : Wire n) : Bool :=
  valid (diagram n p bits) w.1 (wireLabel w) &&
  decide (quota (wireLabel w) ≤ w.2.2.1 ∧ quota (fun i => -wireLabel w i) ≤ w.2.2.2)

def bankOK (n m : ℕ) (p : List ℕ) (bits tag : ℕ) (bank : List (Wire n)) : Bool :=
  bank.all (wireOK n p bits) && (requestedScores n m tag).all fun d =>
    hit (bank.map fun w => w.2.2) (2*n-2) d

theorem embeds_of_bank {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    {n m bits tag : ℕ} (hn : 10 ≤ n) (ih : Smaller n) (D : Digraph W) [DecidableRel D.Adj]
    (hw : Fintype.card W = n) (ht : IsOrientedTree D) (p : List ℕ) (e : Fin n ≃ W)
    (arcs : ∀ x y : Fin n, adj p bits x y = true ↔ D.Adj (e x) (e y))
    (G : Digraph V) [DecidableRel G.Adj] (hg : G.IsTournament)
    (hv : Fintype.card V = 2*n-2) (strong : OneDeletionStrong G)
    (high : ∃ v : V, n+1 < (univ.filter (G.Adj v)).card)
    (bank : List (Wire n)) (ok : bankOK n m p bits tag bank = true) : Embeds D G := by
  obtain ⟨v,hd⟩ := exists_requestedScore (m := m) (tag := tag) hn hg hv strong high
  obtain ⟨checkW, checkD⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨o,ho,fit⟩ := List.any_eq_true.mp (List.all_eq_true.mp checkD _ hd)
  obtain ⟨w,hw',rfl⟩ := List.mem_map.mp ho
  obtain ⟨structureOK,quotaOK⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp checkW _ hw')
  obtain ⟨q1,q2⟩ := of_decide_eq_true quotaOK
  obtain ⟨f1,f2⟩ := of_decide_eq_true fit
  apply embeds_of_canonical ih D hw ht (diagram n p bits) e arcs G hg w.1 (wireLabel w) v
  apply Bool.and_eq_true_iff.mpr
  refine ⟨structureOK, decide_eq_true ?_⟩
  rw [hv]
  exact ⟨q1.trans f1, (Nat.add_le_add_left q2 _).trans f2⟩

end SumnerFinite.Expanded
end

/- Source component StrongScoreGap -/
section
namespace SumnerFinite.ScoreGaps
open Finset Digraph SumnerUniversalTournamentConjecture RootSplit
variable {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj]

theorem low_count_with_exit (hg : G.IsTournament) (X : Finset V) (a : ℕ)
    (bound : ∀ v ∈ X, score G v ≤ a)
    (arc : ∃ v ∈ X, ∃ y ∉ X, G.Adj v y) : X.card ≤ 2*a := by
  classical
  obtain ⟨v,hv,y,hy,edge⟩ := arc
  have mono (x : V) : (X.filter (G.Adj x)).card ≤ score G x :=
    card_le_card (filter_subset_filter _ (subset_univ X))
  have strict : (X.filter (G.Adj v)).card < score G v := by
    apply Finset.card_lt_card
    refine Finset.ssubset_iff_subset_ne.mpr ⟨filter_subset_filter _ (subset_univ X),?_⟩
    intro eq
    have yes : y ∈ univ.filter (G.Adj v) := mem_filter.mpr ⟨mem_univ _,edge⟩
    rw [← eq] at yes
    exact hy (mem_filter.mp yes).1
  have upper : (∑ x ∈ X, (X.filter (G.Adj x)).card) < ∑ _ ∈ X, a :=
    sum_lt_sum (fun x hx => (mono x).trans (bound x hx)) ⟨v,hv,strict.trans_le (bound v hv)⟩
  simp only [sum_const,smul_eq_mul] at upper
  have total := SumnerFiniteScores.twice_score_sum G hg X
  have weak := low_count G hg X a bound
  by_contra! large
  have size : X.card = 2*a+1 := by omega
  rw [size] at total upper
  nlinarith

theorem exists_in_closed_score_gap (hg : G.IsTournament) (a b : ℕ) (hb : b < Fintype.card V)
    (wide : Fintype.card V ≤ 2*(b-a))
    (into : ∀ U : Finset V, U.Nonempty → U ≠ univ → ∃ u ∈ U, ∃ v ∉ U, G.Adj v u) :
    ∃ v : V, a < score G v ∧ score G v < b := by
  classical
  by_contra missing
  let X := univ.filter (fun v => score G v ≤ a)
  have small (x : V) (hx : x ∈ X) : score G x ≤ a := (mem_filter.mp hx).2
  have lo := low_count G hg X a small
  have hi := high_count G hg Xᶜ b (fun v hv => by
    by_contra! under
    exact missing ⟨v,lt_of_not_ge (fun h => (mem_compl.mp hv) (mem_filter.mpr ⟨mem_univ _,h⟩)),under⟩)
  have count := card_compl_add_card X
  have e1 : X.card = 2*a+1 := by omega
  have e2 : 0 < Xᶜ.card := by omega
  have proper : Xᶜ ≠ univ := by
    intro eq
    rw [eq,card_univ] at count
    omega
  obtain ⟨u,hu,v,hv,edge⟩ := into Xᶜ (card_pos.mp e2) proper
  have exitEdge : ∃ v ∈ X, ∃ u ∉ X, G.Adj v u :=
    ⟨v,by simpa using hv,u,mem_compl.mp hu,edge⟩
  have := low_count_with_exit G hg X a small exitEdge
  omega

theorem embeds_of_quota_sum {n : ℕ} (hn : 2 ≤ n) {W : Type} [Fintype W] [DecidableEq W]
    (ih : Smaller n) (D : Digraph W) [DecidableRel D.Adj] (hw : Fintype.card W = n)
    (ht : IsOrientedTree D) (hg : G.IsTournament) (hv : Fintype.card V = 2*n-2)
    (into : ∀ U : Finset V, U.Nonempty → U ≠ univ → ∃ u ∈ U, ∃ v ∉ U, G.Adj v u)
    (r : W) (ρ : W → ℤ) (good : valid D r ρ = true)
    (pos : 0 < quota ρ) (neg : 0 < quota (fun x => -ρ x))
    (slack : quota ρ + quota (fun x => -ρ x) ≤ n) : Embeds D G := by
  obtain ⟨x,lo,hi⟩ := exists_in_closed_score_gap G hg (quota ρ-1)
    (2*n-2-quota (fun x => -ρ x)) (by omega) (by omega) into
  apply embeds_of_covers ih D hw ht G hg r ρ x
  apply Bool.and_eq_true_iff.mpr
  refine ⟨good,decide_eq_true ?_⟩
  rw [hv]
  change quota ρ ≤ score G x ∧ score G x + quota (fun x => -ρ x) ≤ 2*n-2-1
  omega

end SumnerFinite.ScoreGaps
end

/- Source component ThirteenBoard -/
section
namespace SumnerFinite.Expanded.Thirteen
open Finset Digraph SumnerUniversalTournamentConjecture SumnerFiniteScores
open OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1_H2_R1
variable {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]

def hall (D : Digraph W) [DecidableRel D.Adj] (L : Finset W) (jp jm a b : ℕ) : Prop :=
  ∀ F : Fin 6, min (L.filter (fun l => ∃ z, D.Adj z l)).card (jp * (2*(F.val+b+1-6)-1)) +
    min (L.filter (fun l => ∃ z, D.Adj l z)).card (jm * (2*(F.val+a+1-6)-1)) ≤ F.val

def localCounts (D : Digraph W) [DecidableRel D.Adj] (L : Finset W) (jp jm : ℕ) : Prop :=
  ∀ w, (L.filter (D.Adj w)).card ≤ jp ∧ (L.filter (D.Adj · w)).card ≤ jm

theorem embeds_of_window (ih : RootSplit.Smaller 13)
    (D : Digraph W) [DecidableRel D.Adj] (hw : Fintype.card W = 13) (ht : IsOrientedTree D)
    (L : Finset W) (leaves : ∀ w, w ∈ L ↔ (univ.filter (fun z => D.Adj w z ∨ D.Adj z w)).card = 1)
    (hk : L.card = 6) (jp jm : ℕ) (counts : localCounts D L jp jm)
    (G : Digraph V) [DecidableRel G.Adj] (hv : Fintype.card V = 24) (hg : G.IsTournament)
    (high : ∃ x : V, 14 < score G x)
    (usable : ((∀ x, 11 ≤ score G x) ∧ hall D L jp jm 0 1) ∨
      ((∀ x, 10 ≤ score G x ∧ score G x ≤ 15) ∧
      (hall D L jp jm 1 2 ∨ (hall D L jp jm 0 2 ∧ hall D L jp jm 4 0)))) : Embeds D G := by
  classical
  let inc (x : V) := (univ.filter (fun y => G.Adj y x)).card
  have total (x : V) : score G x + inc x = 23 := by
    have h := OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1.out_add_in hg x
    rw [hv] at h
    exact h
  have lowSide (a b : ℕ) (enough : 12 ≤ (univ.filter (fun x => 13 ≤ inc x+1+a)).card)
      (allScores : ∀ x, 13 ≤ score G x+1+b) (fits : hall D L jp jm a b) : Embeds D G := by
    apply cad_embed ih D hw ht G hv hg L leaves (by omega) (by omega) a b jp jm 0
    · rw [hk]
      change 14 ≤ (univ.filter (fun x => 13 ≤ inc x+1+a)).card+2
      omega
    · exact allScores
    · exact counts
    · decide
    · omega
    · intro F hh
      rw [hk]
      exact fits ⟨F, by omega⟩
  rcases usable with ⟨lo,fit⟩ | ⟨win,fit | ⟨fitLo,fitHi⟩⟩
  · have many := many_exact_minimum G (n:=13) (by decide) hg hv lo high
    change 15 ≤ (univ.filter (fun x => score G x = 11)).card at many
    apply lowSide 0 1 _ (fun x => by have := lo x; omega) fit
    apply (show 12 ≤ (univ.filter (fun x => score G x = 11)).card by omega).trans
    apply card_le_card
    exact monotone_filter_right univ (fun x _ hx => by have := total x; omega)
  · have many := twelve_at_most_twelve G hg hv (fun x => (win x).1)
    apply lowSide 1 2 _ (fun x => by have := (win x).1; omega) fit
    apply many.trans
    exact card_le_card (monotone_filter_right univ (fun x _ hx => by have := total x; omega))
  · let A := univ.filter (fun x : V => score G x ≤ 11)
    by_cases many : 12 ≤ A.card
    · apply lowSide 0 2 _ (fun x => by have := (win x).1; omega) fitLo
      apply many.trans
      exact card_le_card (monotone_filter_right univ (fun x _ hx => by have := total x; omega))
    · apply cad_embed_dual ih D hw ht G hv hg L leaves (by omega) (by omega) 0 4 jp jm 0
      · have c := card_compl_add_card A
        rw [hv] at c
        have subset : Aᶜ ⊆ univ.filter (fun x => 13 ≤ score G x+1+0) := by
          intro x hx
          have notlow : ¬ score G x ≤ 11 := fun h =>
            (mem_compl.mp hx) (mem_filter.mpr ⟨mem_univ _,h⟩)
          exact mem_filter.mpr ⟨mem_univ _, by omega⟩
        have cap := card_le_card subset
        rw [hk]
        change 14 ≤ (univ.filter (fun x => 13 ≤ score G x+1+0)).card+2
        omega
      · intro x
        change 13 ≤ inc x+1+4
        have := total x
        have := (win x).2
        omega
      · exact counts
      · decide
      · omega
      · intro F hh
        rw [hk]
        exact fitHi ⟨F,by omega⟩

end SumnerFinite.Expanded.Thirteen
end

/- Source component ThirteenExceptions -/
section
namespace SumnerFinite.Expanded.Thirteen
open Finset Digraph SumnerUniversalTournamentConjecture SumnerFiniteScores RootSplit

abbrev Leaves := (univ : Finset (Fin 13)).filter (fun i => 7 ≤ i.val)

structure BoardRecord where
  parents : List ℕ
  bits : ℕ
  kind : ℕ
  jp : ℕ
  jm : ℕ
  wires : List (Wire 13)

def outside (kind d : ℕ) : Bool :=
  decide (2 ≤ d ∧ d ≤ 21 ∧ (if kind = 42 then d < 11 else d < 10 ∨ 15 < d))

def geometryOK (r : BoardRecord) : Bool :=
  let Q := diagram 13 r.parents r.bits
  decide (∀ x, x ∈ Leaves ↔ (univ.filter (fun z => Q.Adj x z ∨ Q.Adj z x)).card = 1)

instance {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (L : Finset W) (jp jm a b : ℕ) : Decidable (hall D L jp jm a b) := by unfold hall; infer_instance
instance {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (L : Finset W) (jp jm : ℕ) : Decidable (localCounts D L jp jm) := by unfold localCounts; infer_instance

def recordOK (r : BoardRecord) : Bool :=
  let Q := diagram 13 r.parents r.bits
  geometryOK r && decide (localCounts Q Leaves r.jp r.jm) &&
    (if r.kind = 42 then decide (hall Q Leaves r.jp r.jm 0 1)
      else decide (hall Q Leaves r.jp r.jm 1 2 ∨
        (hall Q Leaves r.jp r.jm 0 2 ∧ hall Q Leaves r.jp r.jm 4 0))) &&
    r.wires.all (wireOK 13 r.parents r.bits) &&
    ((List.range 24).filter (outside r.kind)).all (hit (r.wires.map fun w => w.2.2) 24)

theorem boardRecord_embedding {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    (r : BoardRecord) (ok : recordOK r = true) (ih : Smaller 13)
    (D : Digraph W) [DecidableRel D.Adj] (hD : IsOrientedTree D)
    (e : Fin 13 ≃ W) (same : ∀ i j : Fin 13, adj r.parents r.bits i.val j.val = true ↔ D.Adj (e i) (e j))
    (G : Digraph V) [DecidableRel G.Adj] (hv : Fintype.card V = 24) (hg : G.IsTournament)
    (cut : OneDeletionStrong G) (high : ∃ x : V, 14 < score G x) : Embeds D G := by
  classical
  let Q := diagram 13 r.parents r.bits
  have tree := oriented_relabel e Q D same hD
  have leavesCount : Leaves.card = 6 := by decide
  simp only [recordOK,Bool.and_eq_true] at ok
  obtain ⟨⟨⟨⟨geo,counts⟩,fits⟩,wires⟩,scores⟩ := ok
  have leaves := of_decide_eq_true (show geometryOK r = true from geo)
  apply embed_transport D G r.parents r.bits e same
  change Embeds Q G
  by_contra bad
  have avoid (x : V) : ¬ outside r.kind (score G x) = true := by
    intro outsideScore
    have range := of_decide_eq_true (show outside r.kind (score G x) = true from outsideScore)
    have lt : score G x < 24 := by
      change 2 ≤ score G x ∧ score G x ≤ 21 ∧ _ at range
      omega
    obtain ⟨pair,hpair,fit⟩ := List.any_eq_true.mp (List.all_eq_true.mp scores (score G x)
      (List.mem_filter.mpr ⟨List.mem_range.mpr lt,outsideScore⟩))
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hpair
    obtain ⟨valid,quota⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp wires w hw)
    obtain ⟨q1,q2⟩ := of_decide_eq_true quota
    obtain ⟨f1,f2⟩ := of_decide_eq_true fit
    apply bad
    apply embeds_of_covers ih Q (Fintype.card_fin _) tree G hg w.1 (wireLabel w) x
    apply Bool.and_eq_true_iff.mpr
    refine ⟨valid,decide_eq_true ?_⟩
    rw [hv]
    exact ⟨q1.trans f1,(Nat.add_le_add_left q2 _).trans f2⟩
  have limits (x : V) : 2 ≤ score G x ∧ score G x ≤ 21 := by
    have q := semidegree_two cut (by omega) hg x
    have eq := OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1.out_add_in hg x
    rw [hv] at eq
    change score G x + (univ.filter (fun u => G.Adj u x)).card = 23 at eq
    exact ⟨q.1,by have hh := q.2; omega⟩
  apply bad
  apply embeds_of_window ih Q (Fintype.card_fin _) tree Leaves leaves leavesCount r.jp r.jm
    (of_decide_eq_true counts) G hv hg high
  by_cases single : r.kind = 42
  · refine .inl ⟨?_,of_decide_eq_true (by simpa only [if_pos single] using fits)⟩
    intro x
    have h := avoid x
    simpa [outside,single,(limits x).1,(limits x).2] using h
  · refine .inr ⟨?_,of_decide_eq_true (by simpa only [if_neg single] using fits)⟩
    intro x
    have h := avoid x
    simpa [outside,single,(limits x).1,(limits x).2,not_or] using h

end SumnerFinite.Expanded.Thirteen
end

/- Source component ThirteenBoards -/
section
namespace SumnerFinite.Expanded.Thirteen
open Finset Digraph SumnerUniversalTournamentConjecture SumnerFiniteScores RootSplit
abbrev BKey := ℕ × List ℕ × ℕ × ℕ
abbrev BEntry := BKey × ℕ × ℕ × List (Wire 13)
private def mkWire (v : Fin 13) (labels : List ℤ) (a b : ℕ) : Wire 13 := (v,labels,a,b)
private def mkEntry (c : ℕ) (ps : List ℕ) (b t jp jm : ℕ) (ws : List (Wire 13)) : BEntry :=
  ((c,ps,b,t),jp,jm,ws)
private def br0 : BEntry := mkEntry 4512688349710598 [0,3,5,5,5,6] 1804 42 3 1 [mkWire 0 [0,-1,-2,-1,-2,-1,-2,-3,-1,-1,-1,-1,-2] 0 13]
private def br1 : BEntry := mkEntry 4512688349710598 [0,3,5,5,5,6] 1828 42 3 1 [mkWire 0 [0,-1,-2,-1,-2,-1,-2,-3,-1,-1,-1,-1,-2] 0 13]
private def br2 : BEntry := mkEntry 4512688349710598 [0,3,5,5,5,6] 1836 42 3 1 [mkWire 0 [0,-1,-2,-1,-2,-1,-2,-3,-1,-1,-1,-1,-2] 0 13]
private def br3 : BEntry := mkEntry 4512688349710598 [0,3,5,5,5,6] 3852 42 3 1 [mkWire 0 [0,-1,-2,-1,-2,-1,-2,-3,-1,-1,-1,-1,-2] 0 13]
private def br4 : BEntry := mkEntry 4512688349710598 [0,4,5,6,6,6] 3596 42 3 1 [mkWire 0 [0,-2,-1,-2,-1,-2,-1,-3,-1,-2,-1,-1,-1] 0 13]
private def br5 : BEntry := mkEntry 4512688349710598 [0,4,5,6,6,6] 3608 42 3 1 [mkWire 0 [0,-2,-1,-2,-1,-2,-1,-3,-1,-2,-1,-1,-1] 0 13]
private def br6 : BEntry := mkEntry 4512688349710598 [0,4,5,6,6,6] 3612 42 3 1 [mkWire 0 [0,-2,-1,-2,-1,-2,-1,-3,-1,-2,-1,-1,-1] 0 13]
private def br7 : BEntry := mkEntry 4512688349710598 [0,4,5,6,6,6] 3852 42 3 1 [mkWire 0 [0,-2,-1,-2,-1,-2,-1,-3,-1,-2,-1,-1,-1] 0 13]
private def br8 : BEntry := mkEntry 4512688349710598 [1,2,3,4,5,6] 819 42 1 1 [mkWire 1 [-1,0,-1,-2,-1,-2,-1,-3,-1,-2,-1,-2,-1] 0 13]
private def br9 : BEntry := mkEntry 4512688349710598 [1,2,3,4,5,6] 1843 42 1 1 [mkWire 1 [-1,0,-1,-2,-1,-2,-1,-3,-1,-2,-1,-2,-1] 0 13]
private def br10 : BEntry := mkEntry 4512688349710598 [1,2,3,4,5,6] 2867 42 1 1 [mkWire 1 [-1,0,-1,-2,-1,-2,-1,-3,-1,-2,-1,-2,-1] 0 13]
private def br11 : BEntry := mkEntry 4512688349710598 [1,2,3,5,6,6] 3347 42 2 1 [mkWire 1 [-1,0,-1,-2,-1,-2,-1,-3,-1,-2,-2,-1,-1] 0 13]
private def br12 : BEntry := mkEntry 4512688349710598 [1,2,4,5,5,6] 1827 42 2 1 [mkWire 1 [-1,0,-1,-2,-1,-2,-1,-3,-1,-1,-2,-2,-1] 0 13]
private def br13 : BEntry := mkEntry 4512688349710598 [1,2,5,5,6,6] 3843 42 2 1 [mkWire 1 [-1,0,-1,-2,-1,-2,-1,-3,-1,-2,-2,-1,-1] 0 13]
private def br14 : BEntry := mkEntry 290288821143878 [4,4,5,6,6,6] 3596 43 3 2 [mkWire 0 [0,-1,-2,-1,-2,-1,-3,-2,-2,-1,-3,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,2,1,1,1,2,1,1,1] 16 0]
private def br15 : BEntry := mkEntry 290288821143878 [4,4,5,6,6,6] 3608 43 3 2 [mkWire 0 [0,-1,-2,-1,-2,-1,-3,-2,-2,-1,-3,-3,-3] 0 14,mkWire 2 [1,1,0,1,2,1,1,2,2,1,1,1,1] 16 0]
private def br16 : BEntry := mkEntry 290288821143878 [4,4,5,6,6,6] 3612 43 3 2 [mkWire 0 [0,-1,-2,-1,-2,-1,-3,-2,-2,-1,-3,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,2,1,1,1,2,1,1,1] 16 0]
private def br17 : BEntry := mkEntry 290288821143878 [4,4,5,6,6,6] 3852 44 3 2 [mkWire 0 [0,-1,-2,-1,-2,-1,-3,-2,-2,-1,-3,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,2,1,1,1,2,1,1,1] 16 0]
private def br18 : BEntry := mkEntry 9078684725086502 [1,2,3,4,6,6] 236 43 1 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-2,-1,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,3,1,2,1,1,1] 16 0]
private def br19 : BEntry := mkEntry 9078684725086502 [1,2,3,4,6,6] 492 43 1 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-2,-1,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,3,1,2,1,1,1] 16 0]
private def br20 : BEntry := mkEntry 9078684725086502 [1,2,3,4,6,6] 748 43 1 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-2,-1,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,3,1,2,1,1,1] 16 0]
private def br21 : BEntry := mkEntry 9078684725086502 [1,3,4,4,5,6] 1132 43 1 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-1,-2,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,3,2,1,1,1,1] 16 0]
private def br22 : BEntry := mkEntry 9078684725086502 [1,3,4,4,5,6] 1260 43 1 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-1,-2,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,3,2,1,1,1,1] 16 0]
private def br23 : BEntry := mkEntry 9078684725086502 [1,3,4,4,5,6] 3180 43 1 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-1,-2,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,3,2,1,1,1,1] 16 0]
private def br24 : BEntry := mkEntry 9078684725086502 [1,3,4,4,6,6] 868 43 2 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-1,-2,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,3,2,1,1,1,1] 16 0]
private def br25 : BEntry := mkEntry 9078684725086502 [1,3,4,4,6,6] 3148 43 2 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-1,-2,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,3,2,1,1,1,1] 16 0]
private def br26 : BEntry := mkEntry 9078684725086502 [2,3,3,4,5,6] 1132 43 1 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-2,-1,-1,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,1,2,2,1,1,1] 16 0]
private def br27 : BEntry := mkEntry 9078684725086502 [2,3,3,4,5,6] 1644 43 1 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-2,-1,-1,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,1,2,2,1,1,1] 16 0]
private def br28 : BEntry := mkEntry 9078684725086502 [2,3,3,4,5,6] 3180 43 1 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-2,-1,-1,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,1,2,2,1,1,1] 16 0]
private def br29 : BEntry := mkEntry 9078684725086502 [2,3,3,4,6,6] 488 43 2 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-2,-1,-1,-2,-3,-3] 0 14,mkWire 2 [1,1,0,1,2,1,1,3,1,1,2,1,1] 16 0]
private def br30 : BEntry := mkEntry 9078684725086502 [2,3,3,4,6,6] 3148 43 2 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-2,-1,-1,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,1,2,2,1,1,1] 16 0]
private def br31 : BEntry := mkEntry 9078684725086502 [3,3,4,4,5,6] 1256 43 2 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-1,-2,-2,-3,-3] 0 14,mkWire 2 [1,1,0,1,2,1,1,1,1,2,2,1,1] 16 0]
private def br32 : BEntry := mkEntry 9078684725086502 [3,3,4,4,5,6] 1828 43 2 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-1,-2,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,2,2,1,1,1,1] 16 0]
private def br33 : BEntry := mkEntry 9078684725086502 [3,3,4,4,6,6] 992 44 2 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-1,-2,-2,-3,-3] 0 14,mkWire 5 [1,1,1,1,1,0,2,1,1,1,1,2,2] 16 0]
private def br34 : BEntry := mkEntry 9078684725086502 [3,3,4,4,6,6] 3272 44 2 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-1,-2,-2,-3,-3] 0 14,mkWire 2 [1,1,0,1,2,1,1,1,1,2,2,1,1] 16 0]
private def br35 : BEntry := mkEntry 9078684725086502 [3,3,4,4,6,6] 3844 44 2 2 [mkWire 0 [0,-1,-2,-1,-2,-3,-3,-1,-1,-2,-2,-3,-3] 0 14,mkWire 1 [1,0,1,2,1,1,1,2,2,1,1,1,1] 16 0]
private def br36 : BEntry := mkEntry 282591702878566 [3,4,5,5,6,6] 3852 42 2 1 [mkWire 0 [0,-1,-2,-1,-2,-3,-4,-1,-2,-3,-3,-4,-4] 0 13]
def boardEntries : List BEntry := [br0,br1,br2,br3,br4,br5,br6,br7,br8,br9,br10,br11,br12,br13,br14,br15,br16,br17,br18,br19,br20,br21,br22,br23,br24,br25,br26,br27,br28,br29,br30,br31,br32,br33,br34,br35,br36]
def asRecord (v : BEntry) : BoardRecord :=
  let (⟨c,ps,b,t⟩,jp,jm,ws) := v
  ⟨parents 7 c ps,b,t,jp,jm,ws⟩
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem boardChecks : boardEntries.all (fun x => recordOK (asRecord x)) = true := by decide +kernel

theorem semantic {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    {c b t : ℕ} {ps : List ℕ} (mem : (c,ps,b,t) ∈ boardEntries.map Prod.fst)
    (ih : Smaller 13) (D : Digraph W) [DecidableRel D.Adj] (hD : IsOrientedTree D)
    (e : Fin 13 ≃ W) (same : ∀ i j : Fin 13, adj (parents 7 c ps) b i.val j.val = true ↔ D.Adj (e i) (e j))
    (G : Digraph V) [DecidableRel G.Adj] (hg : G.IsTournament) (hv : Fintype.card V = 24)
    (cut : OneDeletionStrong G) (high : ∃ x : V, 14 < score G x) : Embeds D G := by
  obtain ⟨⟨key,jp,jm,ws⟩,hm,hkey⟩ := List.mem_map.mp mem
  change key = (c,ps,b,t) at hkey
  subst key
  exact boardRecord_embedding (asRecord ((c,ps,b,t),jp,jm,ws))
    (List.all_eq_true.mp boardChecks _ hm) ih D hD e same G hv hg cut high

end SumnerFinite.Expanded.Thirteen
end

/- Source component GammaBits -/
section
namespace SumnerFinite.Expanded.BitGamma

def membershipMask (positions : List ℕ) : ℕ :=
  positions.foldr (fun i w => 2^i ||| w) 0

theorem bit_membershipMask (positions : List ℕ) (b : ℕ) :
    (membershipMask positions).testBit b = decide (b ∈ positions) := by
  induction positions with
  | nil => simp [membershipMask]
  | cons x xs ih =>
    change (2^x ||| membershipMask xs).testBit b = _
    by_cases h : x = b
    · subst x
      simp [Nat.testBit_or,Nat.testBit_two_pow_self]
    · simpa [Nat.testBit_or,Nat.testBit_two_pow_of_ne h, Ne.symm h] using ih

def column (cap i : ℕ) : ℕ :=
  membershipMask ((List.range cap).filter (fun b => b.testBit i))

theorem bit_column {cap i b : ℕ} (hb : b < cap) :
    (column cap i).testBit b = b.testBit i := by
  simp [column,bit_membershipMask,List.mem_filter,hb]

def boardBits (cap : ℕ) : ℕ := 2^cap-1

theorem bit_boardBits {cap b : ℕ} (hb : b < cap) :
    (boardBits cap).testBit b = true := by
  simp [boardBits,Nat.testBit_two_pow_sub_one,hb]

def eventCount (b : ℕ) (events : List ℕ) : ℕ :=
  (events.filter (fun e => e.testBit b)).length

def groupEvents : List ℕ → ℕ → List ℕ
  | [], _ => []
  | m :: ms, seen => m :: (m &&& seen) :: groupEvents ms (m ||| seen)

theorem group_count (b seen : ℕ) (masks : List ℕ) :
    eventCount b (groupEvents masks seen) =
      eventCount b masks + (if seen.testBit b then eventCount b masks else eventCount b masks - 1) := by
  induction masks generalizing seen with
  | nil => simp [groupEvents,eventCount]
  | cons m ms ih =>
    have step := ih (m ||| seen)
    cases hm : m.testBit b <;> cases hs : seen.testBit b <;>
      simp [groupEvents,eventCount,Nat.testBit_and,Nat.testBit_or,hm,hs] at step ⊢ <;> omega

def badMask (cap : ℕ) (cols : List ℕ) (rev : Bool) (l : Literal) : ℕ :=
  let col := cols[l/2]?.getD 0
  if (l % 2 == 1) != rev then col else boardBits cap ^^^ col

def safeRow (cols : List ℕ) (row : GammaRow) : Bool :=
  row.all (fun group => group.all (fun l => decide (l/2 < cols.length)))

def rowEvents (cap : ℕ) (cols : List ℕ) (rev : Bool) (row : GammaRow) : List ℕ :=
  row.flatMap (fun group => groupEvents (group.map (badMask cap cols rev)) 0)

theorem badMask_spec {cap b : ℕ} (hb : b < cap) (cols : List ℕ)
    (columns : ∀ i < cols.length, (cols[i]?.getD 0).testBit b = b.testBit i)
    (rev : Bool) (l : Literal) (hl : l/2 < cols.length) :
    (badMask cap cols rev l).testBit b = (lit b l != rev) := by
  specialize columns (l/2) hl
  cases rev <;> cases he : (l%2 == 1) <;> cases hc : b.testBit (l/2) <;>
    simp_all [badMask,lit,Nat.testBit_xor,bit_boardBits hb]

private theorem filter_count_map {α β : Type} (xs : List α) (f : α → β) (P : α → Bool)
    (Q : β → Bool) (h : ∀ x ∈ xs, Q (f x) = P x) :
    ((xs.map f).filter Q).length = (xs.filter P).length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have first := h x (by simp)
    have next := ih (fun y hy => h y (by simp [hy]))
    cases p : P x <;> simp [first,p,next]

theorem countedRow {cap b : ℕ} (hb : b < cap) (cols : List ℕ)
    (columns : ∀ i < cols.length, (cols[i]?.getD 0).testBit b = b.testBit i)
    (row : GammaRow) (safe : safeRow cols row = true) (rev : Bool) :
    eventCount b (rowEvents cap cols rev row) = gammaValue row b rev := by
  induction row with
  | nil => rfl
  | cons group tail ih =>
    obtain ⟨front,rest⟩ := Bool.and_eq_true_iff.mp safe
    have eq : eventCount b (group.map (badMask cap cols rev)) =
        (group.filter (fun l => lit b l != rev)).length := by
      apply filter_count_map
      intro l hl
      exact badMask_spec hb cols columns rev l (of_decide_eq_true (List.all_eq_true.mp front l hl))
    have first := group_count b 0 (group.map (badMask cap cols rev))
    have remaining := ih rest
    change eventCount b (groupEvents (group.map _) 0 ++ rowEvents cap cols rev tail) = _
    have app (a d : List ℕ) : eventCount b (a ++ d) = eventCount b a + eventCount b d := by
      simp [eventCount]
    rw [app,first,remaining,eq]
    simp [gammaValue]

def slot (xs : List ℕ) (i : ℕ) : ℕ := xs[i]?.getD 0

def advance (whole flag : ℕ) (xs : List ℕ) : List ℕ :=
  (List.range xs.length).map (fun i =>
    (slot xs i &&& (whole ^^^ flag)) |||
      (if i = 0 then 0 else slot xs (i-1) &&& flag))

theorem advance_spec {whole b : ℕ} (hw : whole.testBit b = true) (flag count : ℕ)
    (xs : List ℕ) (prev : ∀ i < xs.length, (slot xs i).testBit b = true → count ≤ i) :
    ∀ i < (advance whole flag xs).length, (slot (advance whole flag xs) i).testBit b = true →
      count + (if flag.testBit b then 1 else 0) ≤ i := by
  intro i hi h
  have ix : i < xs.length := by simpa [advance] using hi
  simp only [advance,slot,List.getElem?_map,List.getElem?_range ix,Option.map_some,Option.getD_some] at h
  by_cases zero : i = 0
  · subst i
    cases bit : flag.testBit b <;> simp_all [Nat.testBit_or,Nat.testBit_and,Nat.testBit_xor,slot]
  · cases bit : flag.testBit b <;>
      simp [Nat.testBit_or,Nat.testBit_and,Nat.testBit_xor,hw,bit,zero] at h ⊢
    · apply prev i ix h
    · have z := prev (i-1) (by omega) h
      omega

def costs (whole degree : ℕ) (events : List ℕ) : List ℕ :=
  events.foldl (fun table flag => advance whole flag table) (List.replicate (degree+1) whole)

theorem fold_spec {whole b : ℕ} (hw : whole.testBit b = true) (events xs : List ℕ)
    (count : ℕ) (prev : ∀ i < xs.length, (slot xs i).testBit b = true → count ≤ i) :
    ∀ i < (events.foldl (fun table flag => advance whole flag table) xs).length,
      (slot (events.foldl (fun table flag => advance whole flag table) xs) i).testBit b = true →
        count + eventCount b events ≤ i := by
  induction events generalizing xs count with
  | nil => simpa [eventCount] using prev
  | cons e es ih =>
    intro i hi h
    have hh := ih (advance whole e xs) (count + (if e.testBit b then 1 else 0))
      (advance_spec hw e count xs prev) i hi h
    cases be : e.testBit b <;> simp [eventCount,be] at hh ⊢ <;> omega

def rootMask (cap degree : ℕ) (cols : List ℕ) (row : GammaRow) (rev : Bool) : ℕ :=
  if safeRow cols row then
    slot (costs (boardBits cap) degree (rowEvents cap cols rev row)) degree
  else 0

theorem rootMask_sound {cap b : ℕ} (hb : b < cap) (degree : ℕ) (cols : List ℕ)
    (columns : ∀ i < cols.length, (cols[i]?.getD 0).testBit b = b.testBit i)
    (row : GammaRow) (rev : Bool) (hit : (rootMask cap degree cols row rev).testBit b = true) :
    gammaValue row b rev ≤ degree := by
  by_cases safe : safeRow cols row = true
  · simp only [rootMask,safe,if_true] at hit
    let es := rowEvents cap cols rev row
    let xs := List.replicate (degree+1) (boardBits cap)
    have size : ∀ (es tab : List ℕ),
        (es.foldl (fun t f => advance (boardBits cap) f t) tab).length = tab.length := by
      intro ev
      induction ev with
      | nil => simp
      | cons e tail ih =>
        intro tab
        rw [List.foldl_cons,ih]
        simp [advance]
    have bound := fold_spec (bit_boardBits hb) es xs 0 (fun _ _ _ => Nat.zero_le _)
      degree (by simp [size,xs]) hit
    simpa [es,countedRow hb cols columns row safe rev] using bound
  · simp [rootMask,safe] at hit

end SumnerFinite.Expanded.BitGamma

namespace SumnerFinite.Expanded.BitGamma

def columnList (cap width : ℕ) : List ℕ :=
  (List.range width).map (column cap)

theorem columnList_spec {cap b : ℕ} (hb : b < cap) (width : ℕ) (i : ℕ)
    (hi : i < (columnList cap width).length) :
    ((columnList cap width)[i]?.getD 0).testBit b = b.testBit i := by
  have small : i < width := by simpa [columnList] using hi
  simpa [columnList,List.getElem?_map,List.getElem?_range small] using
    (bit_column (i := i) hb)

def orMasks (masks : List ℕ) : ℕ := masks.foldr (fun x y => x ||| y) 0

theorem src_orMasks (masks : List ℕ) (b : ℕ) (hit : (orMasks masks).testBit b = true) :
    ∃ z ∈ masks, z.testBit b = true := by
  induction masks with
  | nil => simp [orMasks] at hit
  | cons e es ih =>
    change (e ||| orMasks es).testBit b = true at hit
    rw [Nat.testBit_or,Bool.or_eq_true] at hit
    rcases hit with first | second
    · exact ⟨e,by simp,first⟩
    · obtain ⟨z,hz,yes⟩ := ih second
      exact ⟨z,by simp [hz],yes⟩

def unionCheck (cap degree : ℕ) (cols : List ℕ) (rows : List GammaRow) (rare : List ℕ) : Bool :=
  (membershipMask rare ||| orMasks (rows.map (fun row =>
    rootMask cap degree cols row false ||| rootMask cap degree cols row true))) == boardBits cap

theorem union_sound {cap b : ℕ} (hb : b < cap) (degree : ℕ) (cols : List ℕ)
    (columns : ∀ i < cols.length, (cols[i]?.getD 0).testBit b = b.testBit i)
    (rows : List GammaRow) (rare : List ℕ) (checked : unionCheck cap degree cols rows rare = true) :
    b ∈ rare ∨ ∃ row ∈ rows, ∃ rev, gammaValue row b rev ≤ degree := by
  have val := congrArg (fun x : ℕ => x.testBit b) (eq_of_beq checked)
  simp only [Nat.testBit_or,bit_boardBits hb,Bool.or_eq_true] at val
  rcases val with h | h
  · exact Or.inl (of_decide_eq_true (bit_membershipMask rare b ▸ h))
  · obtain ⟨mask,hm,hh⟩ := src_orMasks _ b h
    obtain ⟨row,hr,rfl⟩ := List.mem_map.mp hm
    rw [Nat.testBit_or,Bool.or_eq_true] at hh
    obtain hf | ht := hh
    · exact Or.inr ⟨row,hr,false,rootMask_sound hb degree cols columns row false hf⟩
    · exact Or.inr ⟨row,hr,true,rootMask_sound hb degree cols columns row true ht⟩

end SumnerFinite.Expanded.BitGamma
end

/- Source component GammaPackedBits -/
section
namespace SumnerFinite.Expanded.BitGamma

def amount (b word : ℕ) : ℕ := if word.testBit b then 1 else 0

def represented (b : ℕ) : List ℕ → ℕ
  | [] => 0
  | w :: words => amount b w + 2 * represented b words

def addWord : ℕ → List ℕ → List ℕ
  | flag, [] => if flag = 0 then [] else [flag]
  | flag, w :: tail =>
    if flag = 0 then w :: tail else (flag ^^^ w) :: addWord (flag &&& w) tail

theorem addWord_spec (b flag : ℕ) (words : List ℕ) :
    represented b (addWord flag words) = represented b words + amount b flag := by
  induction words generalizing flag with
  | nil =>
    by_cases hf : flag = 0 <;> simp [addWord,hf,represented,amount]
  | cons w tail ih =>
    by_cases hf : flag = 0
    · simp [addWord,hf,amount]
    · cases a : flag.testBit b <;> cases c : w.testBit b <;>
        simp [addWord,hf,represented,ih,amount,Nat.testBit_xor,Nat.testBit_and,a,c] <;> omega

def digits (events : List ℕ) : List ℕ :=
  events.foldl (fun words flag => addWord flag words) []

theorem digits_spec (b : ℕ) (es : List ℕ) :
    represented b (digits es) = eventCount b es := by
  have general (events words : List ℕ) :
      represented b (events.foldl (fun ws flag => addWord flag ws) words) =
        represented b words + eventCount b events := by
    induction events generalizing words with
    | nil => simp [eventCount]
    | cons e tail ih =>
      rw [List.foldl_cons,ih,addWord_spec]
      cases h : e.testBit b <;> simp [eventCount,amount,h] <;> omega
  simpa [digits,represented] using general es []

def exceed : List ℕ → ℕ → ℕ → ℕ
  | [], q, borrow => if q = 0 then borrow else 0
  | w :: tail, q, borrow =>
    exceed tail (q/2) (if q%2 = 0 then w ||| borrow else w &&& borrow)

theorem exceed_spec (b : ℕ) (words : List ℕ) (q borrow : ℕ) :
    (exceed words q borrow).testBit b = true ↔ q < represented b words + amount b borrow := by
  induction words generalizing borrow q with
  | nil =>
    by_cases hq : q = 0 <;> cases hb : borrow.testBit b <;>
      simp [exceed,hq,represented,amount,hb] <;> omega
  | cons w tail ih =>
    rw [exceed,ih,represented]
    by_cases even : q%2 = 0 <;> cases hb : borrow.testBit b <;> cases hw : w.testBit b <;>
      simp [even,amount,Nat.testBit_and,Nat.testBit_or,hb,hw] <;> omega

def parallelRoot (cap degree : ℕ) (cols : List ℕ) (row : GammaRow) (rev : Bool) : ℕ :=
  if safeRow cols row then
    boardBits cap ^^^ exceed (digits (rowEvents cap cols rev row)) degree 0
  else 0

theorem parallelRoot_sound {cap b : ℕ} (hb : b < cap) (degree : ℕ) (cols : List ℕ)
    (columns : ∀ i < cols.length, (cols[i]?.getD 0).testBit b = b.testBit i)
    (row : GammaRow) (rev : Bool) (hit : (parallelRoot cap degree cols row rev).testBit b = true) :
    gammaValue row b rev ≤ degree := by
  by_cases safe : safeRow cols row = true
  · by_contra hg
    have big : degree < represented b (digits (rowEvents cap cols rev row)) + amount b 0 := by
      simpa [digits_spec,countedRow hb cols columns row safe rev,amount] using Nat.lt_of_not_ge hg
    have marked := (exceed_spec b (digits (rowEvents cap cols rev row)) degree 0).mpr big
    simp [parallelRoot,safe,Nat.testBit_xor,bit_boardBits hb,marked] at hit
  · simp [parallelRoot,safe] at hit

def parallelCheck (cap degree : ℕ) (cols : List ℕ) (rows : List GammaRow) (rare : List ℕ) : Bool :=
  (membershipMask rare ||| orMasks (rows.map (fun row =>
    parallelRoot cap degree cols row false ||| parallelRoot cap degree cols row true))) == boardBits cap

theorem parallel_sound {cap b : ℕ} (hb : b < cap) (degree : ℕ) (cols : List ℕ)
    (columns : ∀ i < cols.length, (cols[i]?.getD 0).testBit b = b.testBit i)
    (rows : List GammaRow) (rare : List ℕ) (checked : parallelCheck cap degree cols rows rare = true) :
    b ∈ rare ∨ ∃ row ∈ rows, ∃ rev, gammaValue row b rev ≤ degree := by
  have val := congrArg (fun x : ℕ => x.testBit b) (eq_of_beq checked)
  simp only [Nat.testBit_or,bit_boardBits hb,Bool.or_eq_true] at val
  rcases val with h | h
  · exact Or.inl (of_decide_eq_true (bit_membershipMask rare b ▸ h))
  · obtain ⟨mask,hm,hh⟩ := src_orMasks _ b h
    obtain ⟨row,hr,rfl⟩ := List.mem_map.mp hm
    rw [Nat.testBit_or,Bool.or_eq_true] at hh
    obtain hf | ht := hh
    · exact Or.inr ⟨row,hr,false,parallelRoot_sound hb degree cols columns row false hf⟩
    · exact Or.inr ⟨row,hr,true,parallelRoot_sound hb degree cols columns row true ht⟩

end SumnerFinite.Expanded.BitGamma
end

/- Source component PeriodicColumns -/
section
namespace SumnerFinite.Expanded.BitGamma

def periodicColumns (cap width : ℕ) : List ℕ := (List.range width).map (fun i =>
  let block := 2^(2^i); (2^cap-1)/(block+1)*block)


set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem periodic_512 : columnList 512 9 = periodicColumns 512 9 := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem periodic_1024 : columnList 1024 10 = periodicColumns 1024 10 := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem periodic_2048 : columnList 2048 11 = periodicColumns 2048 11 := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem periodic_4096 : columnList 4096 12 = periodicColumns 4096 12 := by decide +kernel

end SumnerFinite.Expanded.BitGamma
end

/- Source component RadialReflect -/
section
namespace SumnerFinite.Expanded.Radial
open BitGamma

abbrev Bucket := List ℕ × List ℕ × ℕ
abbrev Interval := ℕ × ℕ × ℕ

def outgoing (row : SplitRow) (b : ℕ) := (row.filter (fun w => lit b w.2)).map Prod.fst
def incoming (row : SplitRow) (b : ℕ) := (row.filter (fun w => !(lit b w.2))).map Prod.fst

end SumnerFinite.Expanded.Radial
end

/- Source component RadialBands -/
section
namespace SumnerFinite.Expanded.Radial
open BitGamma

def guaranteedBands (n : ℕ) : List (List ℕ) :=
  (List.range (n-3)).map (·+2) :: (List.range (n-6)).map (·+(n+2)) ::
    (List.range (n-1)).map (fun a => (List.range (n-2)).map (fun i => a+1+i))

end SumnerFinite.Expanded.Radial
end

/- Source component SparseRadial -/
section
namespace SumnerFinite.Expanded.Radial
open BitGamma

def scoreWindow (N outDemand inDemand : ℕ) := boardBits (N-outDemand-inDemand) <<< outDemand

private theorem window_hit (N outDemand inDemand d : ℕ)
    (hit : (scoreWindow N outDemand inDemand).testBit d = true) : outDemand ≤ d ∧ inDemand ≤ N-1-d := by
  simp only [scoreWindow,boardBits,Nat.testBit_shiftLeft,Nat.testBit_two_pow_sub_one,
    Bool.and_eq_true,decide_eq_true_eq] at hit
  omega

def attainable (N b : ℕ) (rows : List SplitRow) : ℕ := orMasks (rows.map fun row =>
  scoreWindow N (capacity (outgoing row b)) (capacity (incoming row b)))

theorem attainable_sound (N b d : ℕ) (rows : List SplitRow) (hit : (attainable N b rows).testBit d = true) :
    ∃ row ∈ rows, splitFits row b N d = true := by
  obtain ⟨w,hw,on⟩ := src_orMasks _ d hit
  obtain ⟨row,mem,rfl⟩ := List.mem_map.mp hw
  exact ⟨row,mem,decide_eq_true (window_hit _ _ _ _ on)⟩

def sparseBands (N b : ℕ) (rows : List SplitRow) (bands : List (List ℕ)) : Bool :=
  let scores := attainable N b rows
  bands.any (fun band => let target := membershipMask band; (scores &&& target) == target)

theorem sparseBands_sound (N b : ℕ) (rows : List SplitRow) (bands : List (List ℕ))
    (ok : sparseBands N b rows bands = true) :
    ∃ band ∈ bands, ∀ d ∈ band, ∃ row ∈ rows, splitFits row b N d = true := by
  obtain ⟨band,mem,h⟩ := List.any_eq_true.mp ok
  refine ⟨band,mem,?_⟩
  intro d hd
  apply attainable_sound N b d rows
  have eq := congrArg (fun v : ℕ => v.testBit d) (eq_of_beq h)
  have entry : (membershipMask band).testBit d = true := by simp [bit_membershipMask,hd]
  change ((attainable N b rows &&& membershipMask band).testBit d) = (membershipMask band).testBit d at eq
  simpa only [Nat.testBit_and,entry,Bool.and_true] using eq

end SumnerFinite.Expanded.Radial
end

/- Source component GFPrimitives -/
section
namespace SumnerFinite.Expanded.GammaFirst
open BitGamma Radial

abbrev Record := ℕ × List ℕ × ℕ × List ℕ
abbrev BoardKey := ℕ × List ℕ × ℕ × ℕ

def orderPair (n k : ℕ) : Prop :=
  (n=10 ∧ k=5) ∨ (n=11 ∧ k=6) ∨ (n=12 ∧ k=6) ∨ (n=13 ∧ k=6)

def supported (n k : ℕ) : Bool := decide ((n=10 ∧ k=5) ∨ (n=11 ∧ k=6) ∨ (n=12 ∧ k=6) ∨ (n=13 ∧ k=6))

def knownBoards : List BoardKey := [(4512688349710598,[0,3,5,5,5,6],1804,42),(4512688349710598,[0,3,5,5,5,6],1828,42),(4512688349710598,[0,3,5,5,5,6],1836,42),(4512688349710598,[0,3,5,5,5,6],3852,42),(4512688349710598,[0,4,5,6,6,6],3596,42),(4512688349710598,[0,4,5,6,6,6],3608,42),(4512688349710598,[0,4,5,6,6,6],3612,42),(4512688349710598,[0,4,5,6,6,6],3852,42),(4512688349710598,[1,2,3,4,5,6],819,42),(4512688349710598,[1,2,3,4,5,6],1843,42),(4512688349710598,[1,2,3,4,5,6],2867,42),(4512688349710598,[1,2,3,5,6,6],3347,42),(4512688349710598,[1,2,4,5,5,6],1827,42),(4512688349710598,[1,2,5,5,6,6],3843,42),(290288821143878,[4,4,5,6,6,6],3596,43),(290288821143878,[4,4,5,6,6,6],3608,43),(290288821143878,[4,4,5,6,6,6],3612,43),(290288821143878,[4,4,5,6,6,6],3852,44),(9078684725086502,[1,2,3,4,6,6],236,43),(9078684725086502,[1,2,3,4,6,6],492,43),(9078684725086502,[1,2,3,4,6,6],748,43),(9078684725086502,[1,3,4,4,5,6],1132,43),(9078684725086502,[1,3,4,4,5,6],1260,43),(9078684725086502,[1,3,4,4,5,6],3180,43),(9078684725086502,[1,3,4,4,6,6],868,43),(9078684725086502,[1,3,4,4,6,6],3148,43),(9078684725086502,[2,3,3,4,5,6],1132,43),(9078684725086502,[2,3,3,4,5,6],1644,43),(9078684725086502,[2,3,3,4,5,6],3180,43),(9078684725086502,[2,3,3,4,6,6],488,43),(9078684725086502,[2,3,3,4,6,6],3148,43),(9078684725086502,[3,3,4,4,5,6],1256,43),(9078684725086502,[3,3,4,4,5,6],1828,43),(9078684725086502,[3,3,4,4,6,6],992,44),(9078684725086502,[3,3,4,4,6,6],3272,44),(9078684725086502,[3,3,4,4,6,6],3844,44),(282591702878566,[3,4,5,5,6,6],3852,42)]

def boardTest (n k c : ℕ) (ps : List ℕ) (b : ℕ) : Bool :=
  (n == 13) && (k == 6) && knownBoards.any (fun e =>
    e.1 == c && e.2.1 == ps && e.2.2.1 == b)

def rowsAt (n k c : ℕ) (ps : List ℕ) := (List.range (n-k)).map (splitRow (parents (n-k) c ps))

def gammaOK (n k : ℕ) (v : Record) : Bool :=
  let cap := 2^(n-1)
  let refined := ((List.range n).filter (fun r => v.2.2.1.testBit r)).map
    (gammaRow (parents (n-k) v.1 v.2.1))
  parallelCheck cap (n-k-1) (periodicColumns cap (n-1)) refined v.2.2.2

def secondaryOK (n k : ℕ) (v : Record) : Bool :=
  let rows := rowsAt n k v.1 v.2.1
  v.2.2.2.all fun b => sparseBands (2*n-2) b rows (guaranteedBands n) || boardTest n k v.1 v.2.1 b

def accepts (n k : ℕ) (v : Record) : Bool := gammaOK n k v && secondaryOK n k v
end SumnerFinite.Expanded.GammaFirst
end

/- Source component HighDispatch -/
section
namespace SumnerFinite.Expanded.GammaFirst
open Finset SumnerUniversalTournamentConjecture RootSplit

def RowHolds (n k : ℕ) : Prop :=
  ∀ (ih : Smaller n), ∀ {W : Type} [Fintype W] [DecidableEq W]
    (D : Digraph W) [DecidableRel D.Adj], Fintype.card W = n → IsOrientedTree D →
    ∀ L : Finset W, (∀ w, w ∈ L ↔ (univ.filter (fun z => D.Adj w z ∨ D.Adj z w)).card = 1) →
    L.card = k → ∀ {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj],
    G.IsTournament → Fintype.card V = 2*n-2 → OneDeletionStrong G →
    (∃ v : V, n+1 < (univ.filter (G.Adj v)).card) → Embeds D G

theorem high_all_of_four_rows (rows : ∀ n k, orderPair n k → RowHolds n k)
    (n k : ℕ) (hn : 10 ≤ n) (more : 4 < k) (lower : n+4 ≤ 3*k)
    (core : 5 ≤ n-k) (few : k ≤ 6) : RowHolds n k := by
  classical
  intro ih W _ _ D _ hw ht L leaves lk V _ _ G _ hg hv cut high
  by_cases small : 3*k ≤ n+4
  · have eqL : univ.filter (fun w => (univ.filter (fun z => D.Adj w z ∨ D.Adj z w)).card = 1) = L := by
      ext w
      exact ⟨fun h => (leaves w).2 (mem_filter.mp h).2,
        fun h => mem_filter.mpr ⟨mem_univ _,(leaves w).1 h⟩⟩
    apply sumner_of_three_leaves_le_add_four (by omega) D hw ht _ G hv hg
    simpa [SumnerRoundEleven.leafCount,eqL,lk] using small
  · have pair : orderPair n k := by unfold orderPair; omega
    exact rows n k pair ih D hw ht L leaves lk G hg hv cut high

end SumnerFinite.Expanded.GammaFirst
end

/- Source component GFData -/
section
namespace SumnerFinite.Expanded.GammaFirst

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def unpackParents : ℕ → ℕ → List ℕ
  | 0, _ => []
  | k+1, w => w%8 :: unpackParents k (w/8)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def groupRecords (k cap c : ℕ) (items : List (ℕ × ℕ × List ℕ)) : List Record :=
  items.map (fun (w,roots,left) =>
    (c, unpackParents k w, roots, left ++ left.reverse.map (fun b => cap-1-b)))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part0 : List Record := groupRecords 5 512 17214540038 [(17920,866,[]),(17984,992,[51]),(18112,681,[]),(17992,760,[108]),(18056,888,[108]),(18120,1017,[]),(18632,1009,[]),(18136,761,[]),(18648,377,[]),(17993,802,[]),(18057,807,[54]),(18121,753,[54,60]),(18633,427,[60]),(18129,247,[60]),(18137,1012,[]),(18649,1020,[])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part1 : List Record := groupRecords 5 512 17214540038 [(18713,1008,[]),(18139,736,[]),(18651,377,[])] ++ groupRecords 5 512 4328589590 [(18048,738,[]),(18056,372,[27,155]),(18064,370,[27,31,155]),(18128,233,[31]),(18057,992,[52]),(18065,1014,[]),(18129,756,[203]),(18066,1016,[]),(18130,447,[203]),(18642,894,[]),(18138,617,[224])] ++ groupRecords 5 512 4311810334 [(18056,248,[]),(18057,188,[15,79,143,240])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part2 : List Record := groupRecords 6 1024 17214540038 [(143360,1274,[51,83,99,124,147,163,188,195,220,236,310,313,342,345,358,361,406,409,422,425,454,457]),(143872,2032,[51,59,83,91,99,107,115,121,188,220,236,307,313,339,345,355,361,406,412,422,428,454,460]),(144896,1529,[51,55,83,87,99,103,118,124,406,409,422,425,454,457]),(143936,2044,[51,55,59,63,115,179,196,198,204,206,220,236,307,313,315,452,454,456,460]),(144448,2040,[51,55,59,115,118,179,185,204,220,236,307,315,342,358,409,425,456,460]),(144960,2045,[51,55,59,63,118,124,179,185,220,236,307,313,348,364,403,409,419,425,454,456,460]),(149056,2041,[51,59,63,124,179,185,187,214,220,230,236,307,313,348,364,403,419,454,460]),(145088,1529,[51,55,59,63,118,182,310,448,450,454,456,457,460]),(149184,2041,[51,55,59,63,121,185,214,217,230,233,310,457]),(143944,2040,[63,95,100,108,159,164,172,196,204,224,236,315,347,360,411,424,456]),(144456,2044,[100,102,108,118,159,172,204,236,315,347,358,360,409,411,424,456]),(144968,2041,[63,95,100,102,108,110,118,124,236,364,403,409,411,424,456]),(149064,2045,[63,95,100,102,108,110,124,187,219,230,232,236,364,403]),(145032,2045,[63,95,108,124,182,217,236,310,345,364,403,411,422,424,456,457]),(145096,2041,[63,118,124,182,188,211,217,236,310,316,339,345,364,403,409,428,448,451,456,457]),(149192,2045,[63,124,188,211,217,219,230,232,236,310,316,339,364,403,428,451,457])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part3 : List Record := groupRecords 6 1024 17214540038 [(149704,2033,[63,118,123,124,126,127,188,211,230,236,316,339,358,364,403,409,428,451]),(145112,2041,[118,182,214,224,236,310,342,352,364,406,416,428,448,460]),(149208,2041,[121,185,217,224,226,230,232,233,236]),(143945,1765,[52,63,84,95,100,111,148,159,164,175,196,207,312,344,360,408,424,456]),(144457,1788,[54,86,102,118,159,175,207,408,424,456]),(144969,1525,[52,54,60,63,84,86,92,95,100,102,108,111,118,124,408,411,424,427,456,459]),(149065,1005,[54,60,63,86,92,95,102,108,111,124,184,216,232]),(144521,2030,[52,54,62,63,118,182,200,201,205,207,217,233,310,456,457,459]),(145033,1535,[52,54,60,62,63,92,95,108,111,118,124,182,310,411,427,456,457,459]),(149129,2031,[54,60,62,63,92,95,108,111,124,182,184,216,232,310,457]),(145097,2033,[52,54,60,62,63,118,124,182,188,310,316,448,449,450,451,456,457,459]),(149193,2045,[52,54,60,62,63,124,188,216,219,232,235,310,316,451,457]),(149705,2045,[52,54,60,62,63,118,120,124,126,127,188,316,451]),(145105,2041,[60,63,124,188,214,233,316,342,361,406,425,448,450,451,459]),(149201,2047,[60,63,124,188,214,216,219,232,233,235,316,342,361,406,425,451]),(145113,2032,[118,124,182,188,214,220,227,233,310,316,342,348,355,361,406,412,419,425,451,457])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part4 : List Record := groupRecords 6 1024 17214540038 [(149209,2040,[124,188,220,224,226,227,232,233,235,310,316,342,348,355,361,406,412,419,425,451,457]),(149721,2045,[118,120,123,124,126,188,220,227,233,316,348,355,361,406,412,419,451]),(149785,2033,[118,124,182,188,220,227,310,316,348,355,412,419,451,457]),(145115,1521,[118,124,182,188,214,220,230,236,310,316,342,348,358,364,406,412,422,428,454,460]),(149211,1017,[121,124,185,188,217,220,233,236]),(149723,1017,[112,114,115,118,120,121,122,123,124,126,127,185,217,233,313,345,361,406,422,454])] ++ groupRecords 6 1024 4328589590 [(144384,2024,[27,43,75,188,220,236,286,302,334,409,425,457]),(144448,2036,[27,43,51,57,59,155,171,185,220,236,283,299,315,334,409,425,460,468,484]),(144512,1786,[27,31,43,47,51,59,62,63,220,236,283,286,299,302,315,457,460,468,484]),(145024,1532,[27,31,43,47,51,57,62,63,124,398,457]),(144456,2044,[27,31,59,91,100,102,108,116,155,159,228,236,283,287,315,347,356,409,411,480,484]),(144520,2046,[27,31,59,62,63,91,155,217,228,236,283,287,302,315,347,411,457,480,484]),(145032,2044,[27,31,62,63,91,95,124,155,217,236,283,345,364,395,411,457,480,484]),(144528,2042,[27,31,59,63,91,95,155,159,224,225,228,236,283,286,287,315,347,411,480,484]),(145040,2046,[27,31,63,95,124,155,158,159,236,283,286,287,364,395,398,411,480,484]),(149136,2046,[27,31,59,63,91,95,121,124,155,158,159,187,219,233,236,283,287,356,411,480,484])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part5 : List Record := groupRecords 6 1024 4328589590 [(145104,2024,[27,31,59,63,94,95,158,159,286,287,448,449,450,456,464,480,484]),(144457,2016,[52,84,100,112,116,159,175,180,207,212,228,308,315,340,347,356,363,368,411,427,432,459,464,480]),(144521,2046,[52,54,62,63,116,180,207,212,228,308,315,347,363,368,411,427,432,457,459,464,480]),(145033,2036,[52,54,60,62,63,95,111,116,124,180,308,395,411,427,432,457,459,464,480]),(144529,2022,[63,95,116,159,180,212,224,225,228,233,286,315,347,363,368,411,427,432,459,464,480]),(145041,2046,[63,95,111,116,124,158,233,286,361,395,411,427,432,459,464,480]),(149137,2046,[63,95,111,116,124,158,187,219,233,235,240,287,308,340,356,411,427,459,480]),(145105,2036,[63,94,124,158,188,203,233,286,316,331,361,395,425,448,449,459,464,480]),(144530,2016,[63,95,111,112,116,159,175,176,180,207,208,212,224,228,315,347,363,368,411,427,432,459,464,480]),(145042,2038,[63,95,111,112,113,116,124,395,398,411,427,432,459,464,480]),(149138,2044,[63,95,111,112,116,121,124,187,219,235,240,287,303,308,335,340,356,411,427,432,459,464,480]),(145106,2042,[63,124,188,203,206,316,331,334,395,398,448,450,459,464,480]),(149202,2046,[63,121,124,185,188,203,206,219,235,240,287,303,308,459,464,480]),(145114,2016,[110,174,206,224,302,334,352,398,416,448,480])] ++ groupRecords 6 1024 4311810334 [(144448,2026,[15,220,236,346,362,409,425]),(144456,1918,[15,23,27,29,31,143,157,159,236,271,283,287,362,409,480,488,496])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part6 : List Record := groupRecords 6 1024 4311810334 [(144457,2044,[15,31,47,79,112,114,116,120,143,159,175,207,240,271,287,303,335,368,399,432,464,480,496]),(144521,2046,[15,31,47,62,63,79,143,205,207,240,271,287,303,314,335,368,399,432,457,464,480,496])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part7 : List Record := groupRecords 6 2048 8813844433158 [(180224,2501,[]),(180736,4032,[115,179,211,828,860,924]),(181248,4040,[115,179,211,828,860,924]),(181760,3560,[]),(182272,3008,[]),(186368,1992,[115,179,211]),(180800,3580,[111,115,123,396,406,412,611,615,627,633,635,900,908,916,924]),(181312,3564,[115,123,396,412,611,615,627,908,924]),(181824,4040,[111,115,307,339,615,924]),(182336,4048,[111,115,123,900,916,924]),(186432,4040,[111,115,123,359,371,377,379,444,476]),(181376,3562,[111,115,123,396,408,409,412,611,615,627,630,631,905,908,920,924]),(181888,4040,[111,115,307,339,408,409,615,920,924]),(182400,4074,[111,115,123,924]),(186496,4074,[115,123,359,371,374,375,444,476]),(181952,3549,[111,408,409,615,623,912,920,924])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part8 : List Record := groupRecords 6 2048 8813844433158 [(182464,4057,[111,912,924]),(186560,1993,[111,115,179,211,359]),(182528,3035,[111,115,123,127,900,912,916,924]),(186624,4056,[111,115,123,127]),(187136,2041,[111,115,123,127,231,243,246,247,249,251]),(181384,4066,[204,332,396,408,409,630,905]),(181896,4052,[204,220,307,315,408,409,716,819]),(182408,4034,[204,220,803,807,819,836]),(186504,4070,[204,220,374,441,476]),(182536,4082,[900,912]),(186632,4084,[423,435,441,452,468,476]),(181392,4064,[204,216,332,344,396,408]),(181904,4058,[204,220,307,315,344,408,716,819,822]),(182416,2526,[204,216,217,220,803,807,819,822,823]),(186512,4074,[204,216,217,220,472,476]),(181968,4045,[179,307,403,408,912])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part9 : List Record := groupRecords 6 2048 8813844433158 [(182480,4049,[179,187,216,217,807,912]),(186576,4043,[179,187,216,217,435,438,472,476]),(182544,4065,[127,900,912]),(186640,4064,[127,423,435,438,439,476]),(187152,4073,[127,249,252]),(181976,4033,[]),(182488,4045,[216,217,807]),(186584,4053,[115,179,211,216,217,464,472,476]),(182552,4050,[115,123,900]),(186648,2009,[115,123,423,464,476]),(187160,1017,[115,123,243,246,249,251]),(182560,4032,[]),(186656,2034,[452,464,468,476]),(187168,4045,[231,243,246,247,249]),(187232,4032,[]),(181394,2512,[])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part10 : List Record := groupRecords 6 2048 8813844433158 [(181906,3520,[108,172,204]),(182418,3042,[108,120,172,184,204,216]),(186514,1984,[120,184,216]),(181970,3551,[108,124,403,411,620,621,912,914,915,918]),(182482,4043,[108,121,124,184,216,912,914,915,918]),(186578,4057,[108,121,124,184,216,365]),(182546,3051,[108,120,121,124,127,899,900,902,903,912,914,915,918,919]),(186642,3566,[108,120,121,124,127]),(187154,2031,[108,120,121,124,127,237,248,249,252]),(182554,4034,[120,121,900,902,903]),(186650,4066,[120,121,429,464,466,467,470]),(182562,4032,[]),(186658,2018,[452,455,464,466,467,470,471]),(187170,3812,[237,249,252]),(187234,4032,[]),(182564,970,[])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part11 : List Record := groupRecords 6 2048 8813844433158 [(186660,1984,[]),(187172,2015,[228,231,237,240,241,242,243,244,246,247,249,252])] ++ groupRecords 6 2048 2216237803782 [(181760,2001,[227,233,355,419,451,611,675,707,828,860,924]),(181824,3964,[156,188,220,355,363,406,412,611,660,662,668,867,873,916,924]),(181888,4088,[118,156,188,220,233,355,412,611,668,867,924]),(181952,3577,[118,227,355,419,451,611,924]),(182464,3033,[227,235,355,611,788,790,803,835,916,924]),(181832,4088,[92,156,220,596,660]),(181896,4092,[92,118,156,220,342,596,598,937]),(181960,3581,[92,118,124,220,348,419,427,596,598,604,931,937]),(182472,4093,[92,124,214,220,348,604,788,803,931,937]),(181904,4090,[92,156,220,233,457,713,822]),(181968,4041,[92,124,220,348,419,457,604,931]),(182480,3065,[92,124,220,348,604,788,790,803,931]),(181976,3577,[227,355,419,451,457,575]),(182488,3033,[227,235,788,790,803])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part12 : List Record := groupRecords 6 2048 2216237803782 [(186584,1993,[227,319,476]),(182552,4059,[419,675,803,899]),(181833,1761,[]),(181897,3836,[118]),(181961,3573,[60,92,118,124,564,596]),(182473,3053,[60,92,124]),(181905,4094,[310,457,564,566,713,822,969]),(181969,3581,[60,92,124,182,310,457,564,566,969]),(182481,3069,[60,92,124,182,310,566,969]),(181977,3317,[60,118,124,182,188,310,316,451,457,459,564,566,572,575,961,963,969]),(182489,3837,[60,124,188,310,316,566,572,788,961,963,969]),(186585,767,[60,118,124,182,188,308,310,316,319,566,572,963,969]),(182553,4055,[60,118,124,126,188,316,572,899,961,963,969]),(181906,2010,[233]),(181970,3579,[60,92,124,233,361,617,918]),(182482,3067,[60,92,124,233,361,617,788,790,918])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part13 : List Record := groupRecords 6 2048 2216237803782 [(181978,4041,[60,124,188,233,316,361,425,451,572,963]),(182490,3065,[60,124,188,233,316,572,788,790,963]),(186586,4072,[60,124,188,233,316,470,572,963]),(182554,4051,[60,124,188,316,406,572,662,790,899,963]),(181979,3568,[227,233,355,361,419,425,451,457]),(182491,3033,[227,233,235,788,790]),(186587,2024,[227,233,481]),(182555,3923,[126,406,662,790,899]),(186651,2009,[126,404,406,481]),(182563,2000,[451,707,835,899])] ++ groupRecords 6 2048 1116726167846 [(181760,1762,[]),(181824,4080,[115,121,307,339,563,595,924]),(181952,3528,[118]),(186560,2008,[115,118,121,179,211,307,339]),(181832,4060,[63,204,220,307,315,460,563,567,708,716,819,825,827,964]),(181896,4088,[118,185,204,220,307,315,460,563,567,716,819])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part14 : List Record := groupRecords 6 2048 1116726167846 [(181960,4056,[63,118,179,307,403,563,567]),(182472,4052,[63,179,187,307,563,787,836,964]),(186568,4088,[63,118,179,187,307,311,435,441,443,476]),(181976,3549,[63,456,563,567,575,960,968]),(182488,4057,[63,960]),(186584,2009,[63,115,179,211,307,311,319]),(187160,4056,[63,115,123,127,179,183,191,243,246,247,249,251]),(181833,4032,[108,172,204,612,676,708]),(181897,4038,[108,118,172,204,612,921]),(181961,3548,[108,118,124,403,411,612,620,915,921,923]),(182473,4044,[108,124,236,787,791,804,836,915,921]),(186569,4056,[108,118,124,356]),(181969,4068,[108,124,403,411,456,620,915]),(186577,4070,[108,124,438,473]),(181977,4037,[211,339,403,456,575,960]),(182489,4056,[211,219,787,791,804,960])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part15 : List Record := groupRecords 6 2048 1116726167846 [(186585,4064,[211,219,319,467,473,475]),(182553,4055,[403,659,787,900,960]),(186649,4052,[403,407,420,467,473]),(187161,4052,[191,246,252]),(181979,4033,[]),(182491,4045,[232,787,791]),(186587,1993,[115,179,211,232,480]),(186651,2008,[115,123,403,407,480]),(187163,3928,[115,123,243,246,249,251]),(187235,4032,[])] ++ groupRecords 6 2048 1103840217398 [(181888,1008,[]),(181896,4084,[59,185,283,315,563,980]),(181904,3834,[59,62,63,283,315,563,980]),(181968,1532,[62,63]),(181897,4092,[159,228,283,315,347,411,484,543,612,667,740,795,868,923,992]),(181905,4046,[62,63,217,228,283,315,347,411,484,543,740,795,992])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part16 : List Record := groupRecords 6 2048 1103840217398 [(181969,4092,[62,63,95,155,283,411,543,992]),(181906,4074,[63,95,159,228,283,315,347,411,480,484,543,736,740,795,799,992]),(181970,3966,[63,95,155,283,411,480,543,992]),(182482,4094,[63,95,121,155,187,219,287,411,543,667,787,864,868,992]),(181978,4093,[63,480,543,575,960,992])] ++ groupRecords 6 2048 2203351853334 [(181888,4036,[107,233,299,331,611,948,980]),(181896,4092,[212,220,299,315,427,468,596,598,683,724,811,852,976,980]),(181904,4088,[62,63,212,220,233,299,315,468,724,811,976,980]),(181968,4044,[62,63,171,299,395,976,980]),(181906,4046,[116,180,212,233,737]),(181970,4068,[116,124,395,411,628,907]),(182482,4076,[116,124,788,790,865])] ++ groupRecords 6 2048 1103823438142 [(181896,504,[]),(181897,1918,[31,157,159,283,287,535,543,992,1008])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part17 : List Record := groupRecords 6 4096 4512688349710598 [(217088,2964,[]),(217600,6048,[]),(218624,3024,[]),(219648,2032,[]),(217664,2812,[243,828,1243,1251,1267,1804,1828,1836]),(218176,4856,[243,828,1251,1267,1804,1836]),(218688,4056,[]),(219200,6064,[1243,1828]),(219712,5372,[243,1804,1828,1836]),(223808,2812,[243,739,755]),(218816,6857,[1231,1255,1816,1840]),(219328,6329,[1231,1840]),(219840,6104,[]),(223936,4041,[743]),(219968,4861,[243,1804,1828,1836]),(224064,2809,[243])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part18 : List Record := groupRecords 6 4096 4512688349710598 [(217672,6536,[]),(218184,7308,[]),(218696,4596,[627,1420,1444,1452,1627,1651]),(219208,6313,[627,1420,1635,1651]),(219720,5297,[444,1635]),(223816,3305,[444,932,940]),(218760,4564,[627,1420,1452,1651]),(219784,5300,[444,1635]),(218824,6129,[]),(219336,7833,[1371,1700]),(219848,4828,[371,1676,1700,1708]),(223944,3321,[371,883]),(219400,6065,[]),(219912,5368,[371,1676]),(224008,3305,[371,867,883,932]),(219976,4769,[])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part19 : List Record := groupRecords 6 4096 4512688349710598 [(224072,2744,[867,932,940]),(224584,2019,[]),(218840,7041,[]),(219352,6553,[1432,1639]),(219864,6081,[1615,1639]),(223960,4041,[944]),(219928,6041,[1615,1828]),(219992,4821,[243,1804,1828,1836]),(224088,3033,[243,871]),(224600,1745,[243,499]),(220008,4512,[]),(224104,2473,[932,940]),(217673,5029,[]),(218185,4582,[]),(218697,6016,[]),(219209,4016,[])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part20 : List Record := groupRecords 6 4096 4512688349710598 [(219721,1462,[]),(223817,2982,[]),(218249,4838,[246,825,1254,1833]),(218761,7876,[825,1254]),(219273,7335,[]),(219785,5346,[246,1833]),(223881,2270,[246,742]),(218825,4823,[819,825,1228,1252,1254,1260,1819,1843]),(219337,4821,[819,1228,1843]),(219849,5761,[]),(223945,3797,[740,742,748]),(219401,4863,[819,1228,1827,1843]),(219913,5810,[1827]),(224009,3984,[]),(219977,4790,[246,252,1827,1833]),(224073,2804,[246,252])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part21 : List Record := groupRecords 6 4096 4512688349710598 [(224585,1783,[246,252,484,486,492]),(218833,4821,[819,1228,1260,1843]),(219345,7825,[819,1228,1638,1843]),(219857,5782,[441,1638]),(223953,3781,[441,748]),(219985,4834,[252,1827]),(224081,2784,[252,870,937]),(218841,6132,[]),(219353,6066,[1435,1636,1638]),(219865,4565,[435,441,1612,1636,1638,1644]),(223961,2517,[435,441,947]),(219417,8074,[]),(219929,6035,[435,1612]),(224025,1703,[435,868,870,947]),(219993,4482,[]),(224089,2963,[868,870,876])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part22 : List Record := groupRecords 6 4096 4512688349710598 [(224601,964,[]),(219425,6048,[]),(219937,5563,[435,1612]),(224033,1471,[435,931,947]),(220001,5042,[246]),(224097,2994,[246,931]),(224609,930,[246,484,486]),(220009,4320,[]),(224105,2486,[931,937]),(224617,1525,[484,486,492]),(224681,966,[]),(218843,2949,[]),(219355,7040,[]),(219867,2000,[]),(223963,3968,[]),(219419,6815,[1240,1243,1828,1830,1831])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part23 : List Record := groupRecords 6 4096 4512688349710598 [(219931,6039,[1828,1830,1831]),(224027,3985,[]),(219995,4311,[243,249,1804,1807,1828,1830,1831,1836]),(224091,2769,[243,249]),(224603,1757,[243,249,496,499]),(220003,4499,[243,1804,1807]),(224099,2447,[243,932,934,935]),(220011,4224,[]),(224107,2199,[932,934,935,940]),(224619,460,[]),(224683,452,[]),(220013,4323,[]),(224109,2211,[]),(224621,1247,[483,484,486,487,489,492])] ++ groupRecords 6 4096 1134713755470086 [(219136,7314,[]),(219200,7856,[723,828,1324,1731,1836])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part24 : List Record := groupRecords 6 4096 1134713755470086 [(219264,7850,[723,828,1324,1336,1731,1836]),(219328,7832,[1336]),(219392,6785,[]),(219904,1722,[467,1580,1836]),(219208,4068,[]),(219272,4066,[]),(219336,7600,[851,1196,1708]),(219400,6370,[851,1196,1859]),(219912,7606,[444,1859]),(219280,3024,[]),(219344,7610,[851,1196,1708]),(219408,6315,[851,1196,1208,1859]),(219920,8096,[444,1859]),(219352,7322,[]),(219416,6840,[1208]),(219928,5818,[467,1580,1836])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part25 : List Record := groupRecords 6 4096 1134713755470086 [(219424,6288,[]),(219936,5530,[467,1580]),(224032,3472,[]),(220000,8084,[]),(219209,4000,[]),(219273,7350,[726,825,1734,1833]),(219337,4036,[825,1734]),(219401,7076,[]),(219913,1702,[470,1833]),(219281,7554,[]),(219345,8066,[]),(219409,3046,[854,1862]),(219921,6022,[441,1862]),(219353,7329,[915,1132,1644]),(219417,6832,[915,1132,1862]),(219929,4070,[441,1862])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part26 : List Record := groupRecords 6 4096 1134713755470086 [(219425,6306,[915,1132,1923]),(219937,3558,[470,1923]),(224033,3490,[620]),(220001,1958,[252,1923]),(219282,7552,[]),(219346,4032,[]),(219410,3008,[]),(219922,6016,[]),(219354,7598,[915,1132,1644]),(219418,6827,[915,1132]),(219930,4072,[]),(219426,6570,[915,918,1132,1144,1923,1926]),(219938,7592,[1923,1926]),(224034,3490,[620,632]),(220002,6062,[249,252,1923,1926]),(219355,3968,[])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part27 : List Record := groupRecords 6 4096 1134713755470086 [(219419,7044,[]),(219931,1687,[467,1580,1836]),(219427,6300,[1144,1926]),(219939,5278,[467,1580,1926]),(224035,3472,[632]),(220003,8069,[249,1926]),(219428,6273,[]),(219940,5274,[467,470,1580]),(224036,3200,[]),(220004,7830,[]),(224100,2706,[812]),(220012,4000,[])] ++ groupRecords 6 4096 290288821143878 [(219136,7552,[]),(219200,4064,[]),(219264,4032,[]),(219328,7552,[])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part28 : List Record := groupRecords 6 4096 290288821143878 [(219392,7040,[]),(219904,6016,[]),(224000,3968,[]),(219208,7608,[627,1147,1420,1635,1651,1924]),(219272,7608,[627,1420,1635,1651]),(219336,4056,[]),(219400,4080,[1147,1924]),(219912,5818,[371,1676,1924]),(224008,1944,[371,635,867,883]),(219280,7610,[627,1420,1432,1635,1639,1651]),(219344,4040,[1432,1639]),(219408,4088,[]),(219920,6074,[371,1676]),(224016,1978,[371,867,871,883]),(219352,7577,[1135,1432,1639,1936]),(219416,6809,[1135,1936])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part29 : List Record := groupRecords 6 4096 290288821143878 [(219928,6024,[]),(224024,3976,[623,871]),(219424,7089,[1135,1147,1924,1936]),(219936,6065,[1924]),(224032,4016,[623,635]),(220000,5049,[243,1804,1924]),(224096,3002,[243]),(224608,1978,[243,367,379,483,487,499]),(219209,4004,[]),(219273,7842,[]),(219337,7824,[819,1228,1339,1732,1843]),(219401,6824,[819,1228,1827,1843]),(219913,5810,[1827]),(224009,3720,[]),(219281,7331,[]),(219345,7824,[819,1228,1843])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part30 : List Record := groupRecords 6 4096 290288821143878 [(219409,4856,[819,1228,1827,1843]),(219921,5810,[1827]),(224017,3730,[]),(219353,6049,[]),(219417,6073,[1211,1860]),(219929,4787,[435,1612,1860]),(224025,3760,[435,699,947]),(219425,2033,[]),(219937,5562,[435,1612]),(224033,3466,[435,931,947]),(220001,4515,[]),(224097,2962,[931]),(224609,1922,[]),(219282,3970,[]),(219346,7824,[819,1228,1843]),(219410,2730,[819,1228,1240,1827,1831,1843])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part31 : List Record := groupRecords 6 4096 290288821143878 [(219922,5794,[1827,1831]),(224018,3714,[]),(219354,8065,[]),(219418,4057,[1240,1831]),(219930,5018,[435,1612,1831]),(224026,3984,[435,947]),(219426,4033,[]),(219938,1451,[435,1612]),(224034,1450,[435,931,935,947]),(220002,5027,[]),(224098,2962,[931,935]),(224610,898,[]),(219355,7553,[]),(219419,6809,[1240,1831]),(219931,6019,[1583,1831]),(224027,3969,[])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part32 : List Record := groupRecords 6 4096 290288821143878 [(219427,5017,[1147,1924]),(219939,6043,[1583,1924]),(224035,3993,[635,935]),(220003,4497,[243,1804,1924]),(224099,2962,[243,815,935]),(224611,1936,[243,379,499]),(219428,5049,[]),(219940,6067,[1583]),(224036,3969,[]),(220004,4777,[243,1804]),(224100,2747,[243,815]),(224612,682,[243,483,487,499]),(220012,4258,[]),(224108,2467,[]),(224620,465,[431,483,487]),(224684,384,[])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part33 : List Record := groupRecords 6 4096 565166191241478 [(219328,8081,[828,963,1340,1475,1596,1731]),(219336,2040,[188]),(219344,2044,[188]),(219352,8121,[963,1475,1596]),(219416,8093,[963,1212,1859]),(219337,3776,[]),(219345,1703,[118]),(219353,1521,[118,124]),(219417,1001,[124]),(219346,3782,[822,969,1334,1481,1590,1737]),(219354,1527,[124,969,1481,1590]),(219418,3053,[124]),(219355,8085,[963,969,1475,1481,1590,1596]),(219419,8093,[963]),(219931,8125,[1731,1737]),(219427,8088,[963,1148,1923])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part34 : List Record := groupRecords 6 4096 283691214514502 [(219328,1992,[227]),(219336,8148,[867,1379,1387,1635,1891]),(219344,8136,[867,1379,1635,1891]),(219352,7552,[]),(219416,7057,[1259]),(224024,2972,[483,739,747,867,995]),(219337,6052,[]),(219345,8068,[]),(219353,7636,[931,1443,1451,1955]),(219417,7125,[931,1827,1955]),(224025,7152,[]),(219346,6054,[]),(219354,7624,[931,1443,1955]),(219418,7112,[931,1827,1955]),(224026,7638,[]),(219355,7331,[])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part35 : List Record := groupRecords 6 4096 283691214514502 [(219419,6808,[1259]),(219931,5769,[]),(224027,2740,[483,739,747,995]),(219427,6554,[]),(224035,2460,[483,931,995]),(224611,7606,[])] ++ groupRecords 6 4096 1128116148840710 [(219328,8088,[828,963,1340,1475,1596,1731]),(219336,2044,[188]),(219352,8089,[963,1475,1596]),(219337,5796,[214]),(219345,8064,[854,937,1366,1449,1622,1705]),(219353,3573,[124,937,1449,1622]),(219417,5101,[124]),(219355,8085,[963,1475,1596]),(219419,8152,[963,1257,1814]),(219931,8120,[1731])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part36 : List Record := groupRecords 6 4096 9078684725086502 [(214528,2008,[]),(214592,7044,[211]),(214720,2729,[]),(214600,3580,[428,635,940,1444,1452,1619,1651]),(214664,6640,[428,940,1452,1619,1651]),(214728,7040,[]),(215240,6032,[379,1700]),(214744,3033,[127,936,1143,1952]),(215256,1497,[127,1952]),(214601,7132,[]),(214665,8068,[]),(214729,2804,[236,827,1252,1260,1811,1843]),(215241,5364,[236,492,1811,1843]),(214737,5088,[236,1260,1811,1843]),(219345,7598,[]),(223441,3048,[236,492,748])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part37 : List Record := groupRecords 6 4096 9078684725086502 [(214745,6277,[]),(215257,5525,[443,1636]),(215321,5011,[]),(223513,3024,[868,947]),(214747,6297,[]),(215259,5321,[488,1591]),(223515,2712,[251,823,992])] ++ groupRecords 6 4096 282591702878566 [(219328,6790,[]),(219336,2016,[115]),(219352,3520,[]),(219928,1986,[115]),(219337,7834,[819,1228,1339,1732,1843]),(219345,7838,[819,1228,1843]),(219353,6072,[]),(219417,6064,[1211,1860]),(219929,5020,[435,1612,1860])]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def part38 : List Record := groupRecords 6 4096 282591702878566 [(219355,7577,[1087,1480,1591,1984]),(219419,6809,[1087,1984]),(219931,6024,[1736,1984]),(220003,4507,[243,1804,1864,1924,1984]),(224099,987,[243])] ++ groupRecords 6 4096 282578816928118 [(219344,3522,[]),(219345,1780,[59,315]),(219346,1786,[59,63,315]),(219354,1449,[63])] ++ groupRecords 6 4096 564053793655094 [(219344,5048,[91]),(219345,8136,[740,1252,1636,1764]),(219346,7886,[740,1252,1764]),(219354,6056,[])] ++ groupRecords 6 4096 282578800148862 [(219345,1764,[])]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def pieces : ℕ → ℕ → List (List Record)
  | 10, 5 => [part0,part1]
  | 11, 6 => [part2,part3,part4,part5,part6]
  | 12, 6 => [part7,part8,part9,part10,part11,part12,part13,part14,part15,part16]
  | 13, 6 => [part17,part18,part19,part20,part21,part22,part23,part24,part25,part26,part27,part28,part29,part30,part31,part32,part33,part34,part35,part36,part37,part38]
  | _, _ => []

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def population (n k : ℕ) := (pieces n k).flatten
end SumnerFinite.Expanded.GammaFirst
end

/- Source component GFPart17 -/
section
namespace SumnerFinite.Expanded.GammaFirst
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem part17_checked : part17.all (accepts 13 6) = true := by decide +kernel
end SumnerFinite.Expanded.GammaFirst
end

/- Source component GFChecks -/
section
namespace SumnerFinite.Expanded.GammaFirst
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK0 : part0.all (accepts 10 5) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK1 : part1.all (accepts 10 5) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK2 : part2.all (accepts 11 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK3 : part3.all (accepts 11 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK4 : part4.all (accepts 11 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK5 : part5.all (accepts 11 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK6 : part6.all (accepts 11 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK7 : part7.all (accepts 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK8 : part8.all (accepts 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK9 : part9.all (accepts 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK10 : part10.all (accepts 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK11 : part11.all (accepts 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK12 : part12.all (accepts 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK13 : part13.all (accepts 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK14 : part14.all (accepts 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK15 : part15.all (accepts 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK16 : part16.all (accepts 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK18 : part18.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK19 : part19.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK20 : part20.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK21 : part21.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK22 : part22.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK23 : part23.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK24 : part24.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK25 : part25.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK26 : part26.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK27 : part27.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK28 : part28.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK29 : part29.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK30 : part30.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK31 : part31.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK32 : part32.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK33 : part33.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK34 : part34.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK35 : part35.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK36 : part36.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK37 : part37.all (accepts 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOK38 : part38.all (accepts 13 6) = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchOKAll (n k : ℕ) (h : orderPair n k) : (pieces n k).all (fun xs => xs.all (accepts n k)) = true := by
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · simp only [pieces,List.all_cons,List.all_nil,batchOK0,batchOK1,Bool.true_and]
  · simp only [pieces,List.all_cons,List.all_nil,batchOK2,batchOK3,batchOK4,batchOK5,batchOK6,Bool.true_and]
  · simp only [pieces,List.all_cons,List.all_nil,batchOK7,batchOK8,batchOK9,batchOK10,batchOK11,batchOK12,batchOK13,batchOK14,batchOK15,batchOK16,Bool.true_and]
  · simp only [pieces,List.all_cons,List.all_nil,part17_checked,batchOK18,batchOK19,batchOK20,batchOK21,batchOK22,batchOK23,batchOK24,batchOK25,batchOK26,batchOK27,batchOK28,batchOK29,batchOK30,batchOK31,batchOK32,batchOK33,batchOK34,batchOK35,batchOK36,batchOK37,batchOK38,Bool.true_and]

end SumnerFinite.Expanded.GammaFirst
end

/- Source component GammaFirst -/
section
namespace SumnerFinite.Expanded.GammaFirst
open BitGamma Radial

def Verdict (n k : ℕ) (v : Record) (b : ℕ) : Prop :=
  let c := v.1
  let ps := v.2.1
  (∃ r < n, ∃ rev, gammaValue (gammaRow (parents (n-k) c ps) r) b rev ≤ n-k-1) ∨
  (b ∈ v.2.2.2 ∧ ∃ band ∈ guaranteedBands n, ∀ d ∈ band, ∃ row ∈ rowsAt n k c ps,
    splitFits row b (2*n-2) d = true) ∨
  (n = 13 ∧ k = 6 ∧ ∃ t, (c,ps,b,t) ∈ knownBoards)

private theorem columns_eq (n k : ℕ) (hk : orderPair n k) :
    columnList (2^(n-1)) (n-1) = periodicColumns (2^(n-1)) (n-1) := by
  rcases hk with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact periodic_512
  · exact periodic_1024
  · exact periodic_2048
  · exact periodic_4096

theorem verdict_of_accepts (n k : ℕ) (v : Record) (b : Fin (2^(n-1)))
    (pair : orderPair n k) (ok : accepts n k v = true) : Verdict n k v b.val := by
  obtain ⟨g,s⟩ := Bool.and_eq_true_iff.mp ok
  have col (i : ℕ) (hi : i < (periodicColumns (2^(n-1)) (n-1)).length) :
      ((periodicColumns (2^(n-1)) (n-1))[i]?.getD 0).testBit b.val = b.val.testBit i := by
    rw [← columns_eq n k pair] at hi ⊢
    exact columnList_spec b.isLt (n-1) i hi
  rcases parallel_sound b.isLt _ _ col _ _ g with missing | ⟨row,hrow,rev,small⟩
  · have test := List.all_eq_true.mp s b.val missing
    rcases Bool.or_eq_true_iff.mp test with score | board
    · exact Or.inr (Or.inl ⟨missing,sparseBands_sound _ _ _ _ score⟩)
    · obtain ⟨first,yes⟩ := Bool.and_eq_true_iff.mp board
      obtain ⟨hn,hk⟩ := Bool.and_eq_true_iff.mp first
      obtain ⟨⟨c,ps,bb,t⟩,member,matchkey⟩ := List.any_eq_true.mp yes
      simp only [Bool.and_eq_true,beq_iff_eq] at matchkey
      obtain ⟨⟨rfl,rfl⟩,rfl⟩ := matchkey
      exact Or.inr (Or.inr ⟨eq_of_beq hn,eq_of_beq hk,t,member⟩)
  · obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hrow
    exact Or.inl ⟨r,List.mem_range.mp (List.mem_filter.mp hr).1,rev,small⟩
end SumnerFinite.Expanded.GammaFirst
end

/- Source component GFVerified -/
section
namespace SumnerFinite.Expanded.GammaFirst

theorem check_of_mem (n k : ℕ) (v : Record) (pair : orderPair n k) (member : v ∈ population n k) :
    accepts n k v = true := by
  obtain ⟨xs,found,here⟩ := List.mem_flatten.mp member
  exact List.all_eq_true.mp (List.all_eq_true.mp (batchOKAll n k pair) xs found) v here

theorem verdict_of_mem (n k : ℕ) (v : Record) (b : Fin (2^(n-1)))
    (pair : orderPair n k) (member : v ∈ population n k) : Verdict n k v b.val :=
  verdict_of_accepts n k v b pair (check_of_mem n k v pair member)
end SumnerFinite.Expanded.GammaFirst
end

/- Source component BranchCoordinates -/
section
namespace SumnerFinite.Expanded.BranchCoordinates
open Finset Digraph SumnerUniversalTournamentConjecture SumnerFinite.RootSplit

def geometric {n : ℕ} (p : List ℕ) (r : Fin n) (first : Fin n → Fin n) : Bool :=
  decide (∀ x y : Fin n, shape p x y = true →
    (x = r → first y = y) ∧ (y = r → first x = x) ∧
    (x ≠ r → y ≠ r → first x = first y))

def signed {n : ℕ} (p : List ℕ) (bits : ℕ) (r : Fin n)
    (first : Fin n → Fin n) (rank : Fin n → ℕ) (x : Fin n) : ℤ :=
  if x = r then 0
  else if adj p bits r (first x) then (rank (first x) : ℤ)+1 else -((rank (first x) : ℤ)+1)

theorem signed_valid {n : ℕ} (p : List ℕ) (bits : ℕ) (r : Fin n)
    (first : Fin n → Fin n) (rank : Fin n → ℕ) (ok : geometric p r first = true)
    (antisymm : ∀ x y, (diagram n p bits).Adj x y → ¬(diagram n p bits).Adj y x) :
    valid (diagram n p bits) r (signed p bits r first rank) = true := by
  have geo := of_decide_eq_true (show geometric p r first = true from ok)
  simp only [valid,decide_eq_true_eq]
  constructor
  · intro x
    by_cases eq : x = r
    · simp [signed,eq]
    · constructor
      · intro zero
        unfold signed at zero
        rw [if_neg eq] at zero
        split at zero <;> omega
      · exact fun same => (eq same).elim
  · intro x y xy
    have on : adj p bits x y = true := xy
    have ed : shape p x y = true := by
      simp only [adj,Bool.or_eq_true,Bool.and_eq_true] at on
      simp only [shape,Bool.or_eq_true,Bool.and_eq_true]
      exact on.elim (fun h => Or.inl h.1) (fun h => Or.inr h.1)
    obtain ⟨left,right,internal⟩ := geo x y ed
    have ne : x ≠ y := fun h => antisymm x y xy (by simpa only [h] using xy)
    refine ⟨?_,?_,?_⟩
    · rintro rfl
      simp [signed,ne.symm,left rfl,on]
    · rintro rfl
      have back : adj p bits y x = false := Bool.eq_false_iff.mpr (antisymm x y xy)
      simp [signed,ne,right rfl,back] <;> omega
    · intro hx hy
      simp only [signed,if_neg hx,if_neg hy,internal hx hy]

end SumnerFinite.Expanded.BranchCoordinates
end

/- Source component BranchWeights -/
section
namespace SumnerFinite.Expanded.BranchWeights

def atoms (i : ℕ) : SplitRow → List (ℕ × ℕ)
  | [] => []
  | (w,l) :: rest => List.replicate w (i,l) ++ atoms (i+1) rest

def code (positive : ℕ → Bool) (e : ℕ × ℕ) : ℤ :=
  if positive e.2 then e.1 else -(e.1 : ℤ)

def sizes (positive : ℕ → Bool) (row : SplitRow) : List ℕ :=
  (row.filter (fun e => positive e.2)).map Prod.fst

private def need : List ℕ → ℕ
  | [] => 0
  | w :: rest => max (2*w-2) (w+need rest)

private theorem budget_fold (ws : List ℕ) (used hi : ℕ) (h : used ≤ hi) :
    (ws.foldl (fun (st : ℕ × ℕ) w =>
      (st.1+w, max st.2 (st.1+max w (2*w-2)))) (used,hi)).2 =
      max hi (used + need ws) := by
  induction ws generalizing used hi with
  | nil => simpa [need] using (Nat.max_eq_left h).symm
  | cons w ws ih =>
    rw [List.foldl_cons]
    have bound : used + w ≤ max hi (used + max w (2*w-2)) := by omega
    rw [ih _ _ bound]
    simp only [need]
    omega

private theorem need_eq (ws : List ℕ) : capacity ws = need ws := by
  simpa only [capacity,Nat.zero_add,Nat.zero_max] using budget_fold ws 0 0 (by omega)

structure Bound (xs : List ℤ) (start budget : ℕ) : Prop where
  lower : ∀ x ∈ xs, 0 < x → (start : ℤ) ≤ x
  total : xs.countP (fun z => 0 < z) ≤ budget
  each : ∀ x ∈ xs, 0 < x →
    xs.countP (fun z => 0 < z ∧ z < x) + 2 * xs.countP (· = x) ≤ budget+2

private theorem skip (xs : List ℤ) (i cost w : ℕ) (a : ℤ) (ha : a ≤ 0)
    (ok : Bound xs (i+1) cost) : Bound (List.replicate w a ++ xs) i cost := by
  constructor
  · intro x hx hp
    rcases List.mem_append.mp hx with mem | mem
    · have eq := (List.mem_replicate.mp mem).2
      omega
    · have := ok.lower x mem hp
      omega
  · simpa [List.countP_replicate,show ¬0<a by omega] using ok.total
  · intro x hx hp
    have ne : a ≠ x := by omega
    have ht : x ∈ xs := (List.mem_append.mp hx).resolve_left (fun h =>
      ne (List.mem_replicate.mp h).2.symm)
    simpa [List.countP_replicate,show ¬0<a by omega,ne] using ok.each x ht hp

private theorem take_block (xs : List ℤ) (i cost w : ℕ) (hi : 0 < i)
    (ok : Bound xs (i+1) cost) :
    Bound (List.replicate w (i : ℤ) ++ xs) i (max (2*w-2) (w+cost)) := by
  have pos : (0 : ℤ) < i := by omega
  constructor
  · intro x hx hp
    rcases List.mem_append.mp hx with mem | mem
    · exact le_of_eq (List.mem_replicate.mp mem).2.symm
    · have := ok.lower x mem hp
      omega
  · simp only [List.countP_append,List.countP_replicate,decide_eq_true_eq,if_pos pos]
    have := ok.total
    omega
  · intro x hx hp
    by_cases eq : x = (i : ℤ)
    · subst x
      have less : xs.countP (fun z => 0 < z ∧ z < (i : ℤ)) = 0 := by
        apply List.countP_eq_zero.mpr
        intro z hz h
        obtain ⟨p,lt⟩ := of_decide_eq_true h
        have := ok.lower z hz p
        omega
      have atI : xs.countP (· = (i : ℤ)) = 0 := by
        apply List.countP_eq_zero.mpr
        intro z hz h
        obtain rfl := of_decide_eq_true h
        have := ok.lower _ hz pos
        omega
      have noLess : ¬ (0 < (i : ℤ) ∧ (i : ℤ) < i) := by omega
      simp only [List.countP_append,List.countP_replicate,less,atI,decide_eq_true_eq,
        if_neg noLess,if_true,Nat.zero_add,Nat.add_zero]
      omega
    · have ht : x ∈ xs := (List.mem_append.mp hx).resolve_left (fun h =>
        eq (List.mem_replicate.mp h).2)
      have lb := ok.lower x ht hp
      have lt : (i : ℤ) < x := by omega
      have bound := ok.each x ht hp
      simp only [List.countP_append,List.countP_replicate,decide_eq_true_eq,
        if_pos (And.intro pos lt),if_neg (Ne.symm eq),Nat.zero_add]
      omega

private theorem bounded (positive : ℕ → Bool) (row : SplitRow) (i : ℕ) (hi : 0 < i) :
    Bound ((atoms i row).map (code positive)) i (need (sizes positive row)) := by
  induction row generalizing i with
  | nil => simp [atoms,sizes,need]; exact ⟨by simp,by simp,by simp⟩
  | cons e rest ih =>
    obtain ⟨w,l⟩ := e
    have tail := ih (i+1) (by omega)
    cases h : positive l
    · simpa [atoms,code,sizes,h] using
        skip _ i _ w (-(i : ℤ)) (by omega) tail
    · simpa [atoms,code,sizes,h,need] using take_block _ i _ w hi tail

theorem signed_budget (positive : ℕ → Bool) (row : SplitRow) :
    Bound (0 :: (atoms 1 row).map (code positive)) 0 (capacity (sizes positive row)) := by
  rw [need_eq]
  simpa using skip _ 0 _ 1 0 (by omega) (bounded positive row 1 (by omega))

end SumnerFinite.Expanded.BranchWeights
end

/- Source component UnsignedSplit -/
section
namespace SumnerFinite.Expanded.BranchWeights
open Finset SumnerFinite.RootSplit BranchCoordinates

def coordinates {n : ℕ} (p : List ℕ) (r : Fin n) (first : Fin n → Fin n)
    (rank : Fin n → ℕ) (x : Fin n) : ℕ × ℕ :=
  if x = r then (0,0) else (rank (first x)+1, arcLit p r (first x))

def layoutOK {n : ℕ} (p : List ℕ) (r : Fin n) (first : Fin n → Fin n)
    (rank : Fin n → ℕ) (row : SplitRow) : Bool :=
  geometric p r first &&
  decide (∀ x : Fin n, x ≠ r → shape p r (first x) = true) &&
  decide (((List.finRange n).map (coordinates p r first rank)).Perm ((0,0)::atoms 1 row))

private theorem quota_from_order {n : ℕ} (ρ : Fin n → ℤ) (positive : ℕ → Bool) (row : SplitRow)
    (perm : ((List.finRange n).map ρ).Perm (0 :: (atoms 1 row).map (code positive))) :
    quota ρ ≤ capacity (sizes positive row) := by
  have bound := signed_budget positive row
  have ct (P : ℤ → Prop) [DecidablePred P] :
      (univ.filter (fun x => P (ρ x))).card =
        (0 :: (atoms 1 row).map (code positive)).countP (fun z => P z) := by
    rw [← perm.countP_eq (fun z => P z)]
    have allV : (List.finRange n).toFinset = univ := by ext x; simp
    have h := (List.nodup_finRange n).card_eq_countP (P := fun i => P (ρ i))
    rw [allV] at h
    simpa only [List.countP_map,Function.comp_def] using h
  rw [quota,max_le_iff]
  constructor
  · rw [ct]
    exact bound.total
  · apply Finset.sup_le
    intro x _
    split_ifs with hp
    · rw [ct (fun z => 0 < z ∧ z < ρ x), ct (fun z => z = ρ x)]
      have mem : ρ x ∈ (List.finRange n).map ρ := List.mem_map.mpr ⟨x,List.mem_finRange x,rfl⟩
      exact Nat.sub_le_iff_le_add.mpr (bound.each _ (perm.mem_iff.mp mem) hp)
    · exact Nat.zero_le _

private theorem root_edge {p : List ℕ} (ord : ∀ i < p.length, 0 < i → par p i < i)
    (b x y : ℕ) (hx : x < p.length) (hy : y < p.length) (edge : shape p x y = true) :
    lit b (arcLit p x y) = adj p b x y := by
  have no (a : 0 < y ∧ par p y = x) : ¬(0 < x ∧ par p x = y) := by
    intro h
    have := ord y hy a.1
    have := ord x hx h.1
    omega
  have odd (v : ℕ) : (2*v+1)/2 = v ∧ (2*v+1)%2 = 1 := by omega
  have even (v : ℕ) : (2*v)/2 = v ∧ (2*v)%2 = 0 := by omega
  simp only [shape,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at edge
  apply Bool.eq_iff_iff.mpr
  rcases edge with h | h
  · have h' := no h
    simp only [arcLit,if_pos h,lit,(odd _).1,(odd _).2,adj,Bool.or_eq_true,Bool.and_eq_true,
      decide_eq_true_eq,beq_iff_eq,Bool.not_eq_true']
    simp_all
  · have h' : ¬(0 < y ∧ par p y = x) := fun hh => no hh h
    simp only [arcLit,if_neg h',lit,(even _).1,(even _).2,adj,Bool.or_eq_true,Bool.and_eq_true,
      decide_eq_true_eq,beq_iff_eq,Bool.not_eq_true']
    simp_all

theorem covers_of_layout {n N score : ℕ} (p : List ℕ) (b : ℕ) (r : Fin n)
    (first : Fin n → Fin n) (rank : Fin n → ℕ) (row : SplitRow)
    (length_eq : p.length = n) (ord : ∀ i < p.length, 0 < i → par p i < i)
    (anti : ∀ x y, (diagram n p b).Adj x y → ¬(diagram n p b).Adj y x)
    (layout : layoutOK p r first rank row = true) (less : score < N)
    (fits : splitFits row b N score = true) :
    covers (diagram n p b) r (BranchCoordinates.signed p b r first rank) N score = true := by
  simp only [layoutOK,Bool.and_eq_true,decide_eq_true_eq] at layout
  obtain ⟨⟨geo,edges⟩,rearrange⟩ := layout
  have value (x : Fin n) : code (lit b) (coordinates p r first rank x) = BranchCoordinates.signed p b r first rank x := by
    by_cases eq : x = r
    · simp [coordinates,BranchCoordinates.signed,eq,code]
    · have arc := root_edge ord b r (first x) (by simpa only [length_eq] using r.isLt)
          (by simpa only [length_eq] using (first x).isLt) (edges x eq)
      simp [coordinates,BranchCoordinates.signed,code,eq,arc]
  have rearrange' := rearrange.map (code (lit b))
  have zeroCode : code (lit b) (0,0) = 0 := by simp [code]
  have pos : ((List.finRange n).map (BranchCoordinates.signed p b r first rank)).Perm
      (0 :: (atoms 1 row).map (code (lit b))) := by
    simpa only [List.map_cons,List.map_map,Function.comp_def,value,zeroCode] using rearrange'
  have negcode (e : ℕ × ℕ) : -code (lit b) e = code (fun i => !(lit b i)) e := by
    cases h : lit b e.2 <;> simp [code,h]
  have neg := pos.map (fun z => -z)
  have neg' : ((List.finRange n).map (fun x => -BranchCoordinates.signed p b r first rank x)).Perm
      (0 :: (atoms 1 row).map (code (fun i => !(lit b i)))) := by
    simpa [List.map_map,Function.comp_def,negcode] using neg
  have ph := quota_from_order _ _ _ pos
  have nh := quota_from_order _ _ _ neg'
  obtain ⟨outF,inF⟩ := of_decide_eq_true fits
  change capacity (sizes (lit b) row) ≤ score at outF
  change capacity (sizes (fun i => !(lit b i)) row) ≤ N-1-score at inF
  exact Bool.and_eq_true_iff.mpr ⟨signed_valid p b r first rank geo anti,
    decide_eq_true ⟨ph.trans outF, by omega⟩⟩

end SumnerFinite.Expanded.BranchWeights
end

/- Source component UnsignedLayouts -/
section
namespace SumnerFinite.Expanded.BranchWeights
open RootSplit BranchCoordinates

def firstAt {n : ℕ} (p : List ℕ) (r x : Fin n) : Fin n :=
  let a := branch p r n x
  if h : a < n then ⟨a,h⟩ else r

def rankAt {n : ℕ} (p : List ℕ) (r : Fin n) (row : SplitRow) (a : Fin n) : ℕ :=
  row.findIdx fun e => e.2 == arcLit p r a

def layoutsOK (n m : ℕ) (p : List ℕ) : Bool :=
  (List.finRange n).all fun r =>
    if r.val < m then
      let row := splitRow p r
      layoutOK p r (firstAt p r) (rankAt p r row) row
    else true

theorem exists_covers_of_layouts {n m N score : ℕ} (p : List ℕ) (b : ℕ) (row : SplitRow)
    (length_eq : p.length = n) (core_le : m ≤ n)
    (ord : ∀ i < p.length, 0 < i → par p i < i)
    (anti : ∀ x y, (diagram n p b).Adj x y → ¬(diagram n p b).Adj y x)
    (ok : layoutsOK n m p = true)
    (member : row ∈ (List.range m).map (splitRow p))
    (less : score < N) (fits : splitFits row b N score = true) :
    ∃ r : Fin n, ∃ ρ : Fin n → ℤ, covers (diagram n p b) r ρ N score = true := by
  obtain ⟨j,hj,rfl⟩ := List.mem_map.mp member
  have jm := List.mem_range.mp hj
  let r : Fin n := ⟨j,by omega⟩
  have layout := List.all_eq_true.mp ok r (List.mem_finRange r)
  simp only [r,if_pos jm] at layout
  exact ⟨r,_,covers_of_layout p b r (firstAt p r) (rankAt p r _) _
    length_eq ord anti layout less fits⟩

example : layoutsOK 5 3 [0,0,0,1,1] = true := by decide +kernel

end SumnerFinite.Expanded.BranchWeights
end

/- Source component GFShape -/
section
namespace SumnerFinite.Expanded.GammaFirst

def shapeOK (n k : ℕ) (v : Record) : Bool :=
  (v.2.1.length == k && v.2.1.all (fun i => decide (i < n-k))) &&
    (v.2.2.2.isEmpty || BranchWeights.layoutsOK n (n-k) (parents (n-k) v.1 v.2.1))

end SumnerFinite.Expanded.GammaFirst
end

/- Source component GFLayoutPilot -/
section
namespace SumnerFinite.Expanded.GammaFirst
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem shapePart17 : part17.all (shapeOK 13 6) = true := by decide +kernel
end SumnerFinite.Expanded.GammaFirst
end

/- Source component GFLayoutChecks -/
section
namespace SumnerFinite.Expanded.GammaFirst
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape0 : part0.all (shapeOK 10 5) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape1 : part1.all (shapeOK 10 5) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape2 : part2.all (shapeOK 11 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape3 : part3.all (shapeOK 11 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape4 : part4.all (shapeOK 11 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape5 : part5.all (shapeOK 11 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape6 : part6.all (shapeOK 11 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape7 : part7.all (shapeOK 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape8 : part8.all (shapeOK 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape9 : part9.all (shapeOK 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape10 : part10.all (shapeOK 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape11 : part11.all (shapeOK 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape12 : part12.all (shapeOK 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape13 : part13.all (shapeOK 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape14 : part14.all (shapeOK 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape15 : part15.all (shapeOK 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape16 : part16.all (shapeOK 12 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape18 : part18.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape19 : part19.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape20 : part20.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape21 : part21.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape22 : part22.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape23 : part23.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape24 : part24.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape25 : part25.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape26 : part26.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape27 : part27.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape28 : part28.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape29 : part29.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape30 : part30.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape31 : part31.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape32 : part32.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape33 : part33.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape34 : part34.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape35 : part35.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape36 : part36.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape37 : part37.all (shapeOK 13 6) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShape38 : part38.all (shapeOK 13 6) = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batchShapeAll (n k : ℕ) (h : orderPair n k) : (pieces n k).all (fun xs => xs.all (shapeOK n k)) = true := by
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · simp only [pieces,List.all_cons,List.all_nil,batchShape0,batchShape1,Bool.true_and]
  · simp only [pieces,List.all_cons,List.all_nil,batchShape2,batchShape3,batchShape4,batchShape5,batchShape6,Bool.true_and]
  · simp only [pieces,List.all_cons,List.all_nil,batchShape7,batchShape8,batchShape9,batchShape10,batchShape11,batchShape12,batchShape13,batchShape14,batchShape15,batchShape16,Bool.true_and]
  · simp only [pieces,List.all_cons,List.all_nil,shapePart17,batchShape18,batchShape19,batchShape20,batchShape21,batchShape22,batchShape23,batchShape24,batchShape25,batchShape26,batchShape27,batchShape28,batchShape29,batchShape30,batchShape31,batchShape32,batchShape33,batchShape34,batchShape35,batchShape36,batchShape37,batchShape38,Bool.true_and]

end SumnerFinite.Expanded.GammaFirst
end

/- Source component AncestorDistance -/
section
namespace SumnerFinite.Expanded
open Finset

def ancestorSet (p : List ℕ) (x : ℕ) : Finset ℕ := (chain p p.length x).toFinset

private theorem length_outside (a b : List ℕ) (ha : a.Nodup) :
    (a.filter (fun v => !b.contains v)).length = (a.toFinset \ b.toFinset).card := by
  rw [← List.toFinset_card_of_nodup (ha.filter _)]
  congr 1
  ext v
  simp

theorem level_as_card (p : List ℕ) (r x : ℕ)
    (hr : (chain p p.length r).Nodup) (hx : (chain p p.length x).Nodup) :
    level p r x = (ancestorSet p r \ ancestorSet p x).card +
      (ancestorSet p x \ ancestorSet p r).card := by
  exact congrArg₂ (· + ·) (length_outside _ _ hr) (length_outside _ _ hx)

theorem ancestor_insert_distance (a b : Finset ℕ) (x : ℕ) (fresh : x ∉ b) :
    (if x ∈ a then (a \ b).card + (b \ a).card =
        (a \ insert x b).card + (insert x b \ a).card + 1
     else (a \ insert x b).card + (insert x b \ a).card =
        (a \ b).card + (b \ a).card + 1) := by
  by_cases h : x ∈ a
  · rw [if_pos h,insert_sdiff_of_mem _ h]
    have same : a \ b = insert x (a \ insert x b) := by ext y; by_cases y = x <;> grind
    have ne : x ∉ a \ insert x b := by simp
    rw [same,card_insert_of_notMem ne]
    omega
  · rw [if_neg h,insert_sdiff_of_notMem _ h]
    have same : a \ insert x b = a \ b := by ext y; by_cases y = x <;> grind
    have ne : x ∉ b \ a := by simp [fresh]
    rw [same,card_insert_of_notMem ne]
    omega

theorem normalized_parents_ordered (m c : ℕ) (ps : List ℕ)
    (bounds : ∀ i ∈ ps, i < m) : orderedParents (parents m c ps) := by
  intro i hi hpos
  have len : i < m + ps.length := by simpa [parents] using hi
  by_cases hm : i < m
  · have eq : par (parents m c ps) i = coreParent c i := by
      simp [par, parents, List.getElem?_append_left (by simpa using hm :
        i < ((List.range m).map (coreParent c)).length),hm]
    rw [eq]
    unfold coreParent
    generalize h : (List.range i).find? _ = o
    cases o with
    | none => exact hpos
    | some j => exact List.mem_range.mp (List.mem_of_find?_eq_some h)
  · have inps : i-m < ps.length := by omega
    have atI : par (parents m c ps) i = ps[i-m] := by
      have hle : ((List.range m).map (coreParent c)).length ≤ i := by simpa using Nat.le_of_not_gt hm
      simp [par, parents, List.getElem?_append_right hle, inps]
    rw [atI]
    have := bounds _ (List.getElem_mem inps)
    omega

end SumnerFinite.Expanded
end

/- Source component OrderedChains -/
section
namespace SumnerFinite.Expanded

private theorem chain_from_zero (p : List ℕ) (k : ℕ) : chain p k 0 = [0] := by
  cases k <;> simp [chain]

private theorem chain_fuel_eq (p : List ℕ) (ord : ∀ i < p.length, 0 < i → par p i < i)
    {x : ℕ} (hx : x < p.length) {a b : ℕ} (ha : x ≤ a) (hb : x ≤ b) :
    chain p a x = chain p b x := by
  induction x using Nat.strong_induction_on generalizing a b with
  | h x ih =>
    by_cases z : x = 0
    · subst x; simp [chain_from_zero]
    · have xp : 0 < x := by omega
      have lt := ord x hx xp
      cases a with
      | zero => omega
      | succ a =>
        cases b with
        | zero => omega
        | succ b =>
          simp only [chain,if_neg z]
          exact congrArg (List.cons x) (ih (par p x) lt (lt_trans lt hx) (by omega) (by omega))

theorem chain_parent_eq (p : List ℕ) (ord : ∀ i < p.length, 0 < i → par p i < i)
    {x : ℕ} (hx : x < p.length) (xp : 0 < x) :
    chain p p.length x = x :: chain p p.length (par p x) := by
  have lt := ord x hx xp
  calc
    chain p p.length x = chain p (x+1) x := chain_fuel_eq p ord hx (by omega) (by omega)
    _ = x :: chain p x (par p x) := by simp [chain, Nat.ne_of_gt xp]
    _ = _ := congrArg (List.cons x) (chain_fuel_eq p ord (lt_trans lt hx) (by omega) (by omega))

theorem chain_self_mem (p : List ℕ) (x : ℕ) : x ∈ chain p p.length x := by
  generalize p.length = k
  cases k with
  | zero => simp [chain]
  | succ k => by_cases z : x = 0 <;> simp [chain,z]

theorem chain_mem_le (p : List ℕ) (ord : ∀ i < p.length, 0 < i → par p i < i)
    {x z : ℕ} (hx : x < p.length) (member : z ∈ chain p p.length x) : z ≤ x := by
  induction x using Nat.strong_induction_on with
  | h x ih =>
    by_cases zero : x = 0
    · subst x; simpa [chain_from_zero] using member
    · have xp : 0 < x := by omega
      have lt := ord x hx xp
      rw [chain_parent_eq p ord hx xp, List.mem_cons] at member
      rcases member with rfl | hm
      · exact le_rfl
      · exact (ih _ lt (lt_trans lt hx) hm).trans lt.le

theorem chain_nodup (p : List ℕ) (ord : ∀ i < p.length, 0 < i → par p i < i)
    {x : ℕ} (hx : x < p.length) : (chain p p.length x).Nodup := by
  induction x using Nat.strong_induction_on with
  | h x ih =>
    by_cases zero : x = 0
    · subst x; simp [chain_from_zero]
    · have xp : 0 < x := by omega
      have lt := ord x hx xp
      rw [chain_parent_eq p ord hx xp,List.nodup_cons]
      exact ⟨fun member => (not_le_of_gt lt) (chain_mem_le p ord (lt_trans lt hx) member),
        ih _ lt (lt_trans lt hx)⟩

theorem chain_zero_mem (p : List ℕ) (ord : ∀ i < p.length, 0 < i → par p i < i)
    {x : ℕ} (hx : x < p.length) : 0 ∈ chain p p.length x := by
  induction x using Nat.strong_induction_on with
  | h x ih =>
    by_cases zero : x = 0
    · subst x; simp [chain_from_zero]
    · have xp : 0 < x := by omega
      have lt := ord x hx xp
      rw [chain_parent_eq p ord hx xp]
      exact List.mem_cons_of_mem x (ih _ lt (lt_trans lt hx))

theorem chain_step_to (p : List ℕ) (ord : ∀ i < p.length, 0 < i → par p i < i)
    {r x : ℕ} (hr : r < p.length) (member : x ∈ chain p p.length r) (ne : x ≠ r) :
    ∃ y ∈ chain p p.length r, 0 < y ∧ par p y = x := by
  induction r using Nat.strong_induction_on with
  | h r ih =>
    by_cases zero : r = 0
    · subst r
      have x0 : x = 0 := by simpa [chain_from_zero] using member
      exact (ne x0).elim
    · have rp : 0 < r := by omega
      have lt := ord r hr rp
      rw [chain_parent_eq p ord hr rp, List.mem_cons] at member
      have below := member.resolve_left ne
      by_cases child : x = par p r
      · exact ⟨r,chain_self_mem p r,rp,child.symm⟩
      · obtain ⟨y,hy,yp,edge⟩ := ih (par p r) lt (lt_trans lt hr) below child
        rw [chain_parent_eq p ord hr rp]
        exact ⟨y,List.mem_cons_of_mem _ hy,yp,edge⟩

end SumnerFinite.Expanded
end

/- Source component OrderedGeometry -/
section
namespace SumnerFinite.Expanded
open Finset

private theorem level_step (p : List ℕ) (ord : orderedParents p) {r x : ℕ}
    (hr : r < p.length) (hx : x < p.length) (xp : 0 < x) :
    if x ∈ ancestorSet p r then level p r (par p x) = level p r x + 1
    else level p r x = level p r (par p x) + 1 := by
  have lt := ord x hx xp
  have hp := lt.trans hx
  have fresh : x ∉ ancestorSet p (par p x) := by
    intro mem
    exact (Nat.not_le_of_lt lt) (chain_mem_le p ord hp (List.mem_toFinset.mp mem))
  have grow : ancestorSet p x = insert x (ancestorSet p (par p x)) := by
    simp only [ancestorSet,chain_parent_eq p ord hx xp,List.toFinset_cons]
  rw [level_as_card p r _ (chain_nodup p ord hr) (chain_nodup p ord hp),
    level_as_card p r _ (chain_nodup p ord hr) (chain_nodup p ord hx),grow]
  exact ancestor_insert_distance _ _ x fresh

private theorem level_neighbour (p : List ℕ) (ord : orderedParents p) {r x y : ℕ}
    (hr : r < p.length) (hx : x < p.length) (hy : y < p.length)
    (edge : shape p x y = true) : level p r y ≤ level p r x + 1 := by
  simp only [shape,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at edge
  rcases edge with ⟨yp,rfl⟩ | ⟨xp,rfl⟩
  · have h := level_step p ord hr hy yp
    split at h <;> omega
  · have h := level_step p ord hr hx xp
    split at h <;> omega

private theorem level_toward (p : List ℕ) (ord : orderedParents p) {r x : ℕ}
    (hr : r < p.length) (hx : x < p.length) (ne : x ≠ r) :
    ∃ y < p.length, shape p x y = true ∧ level p r x = level p r y + 1 := by
  by_cases mem : x ∈ chain p p.length r
  · obtain ⟨y,hy,yp,parEq⟩ := chain_step_to p ord hr mem ne
    have ly := (chain_mem_le p ord hr hy).trans_lt hr
    have step := level_step p ord hr ly yp
    simp only [ancestorSet,List.mem_toFinset,if_pos hy,parEq] at step
    exact ⟨y,ly,by simp [shape,yp,parEq],step⟩
  · have xp : 0 < x := by
      by_contra! hz
      exact mem ((Nat.eq_zero_of_le_zero hz).symm ▸ chain_zero_mem p ord hr)
    have step := level_step p ord hr hx xp
    simp only [ancestorSet,List.mem_toFinset,if_neg mem] at step
    exact ⟨par p x,(ord x hx xp).trans hx,by simp [shape,xp],step⟩

theorem geo_of_ordered (p : List ℕ) (ord : orderedParents p) :
    geoCheck p p.length = true := by
  have atHeight (r i : ℕ) (hi : i < p.length) :
      ((List.range p.length).map (level p r))[i]! = level p r i := by
    simp [hi]
  apply Bool.and_eq_true_iff.mpr
  constructor
  · apply List.all_eq_true.mpr
    intro v hv
    by_cases z : v = 0
    · simp [z]
    · have := ord v (List.mem_range.mp hv) (Nat.pos_of_ne_zero z)
      simp [this]
  · apply List.all_eq_true.mpr
    intro r hr'
    have hr := List.mem_range.mp hr'
    apply Bool.and_eq_true_iff.mpr
    constructor
    · rw [atHeight r r hr,level_as_card p r r (chain_nodup p ord hr) (chain_nodup p ord hr)]
      simp
    · apply List.all_eq_true.mpr
      intro x hx'
      have hx := List.mem_range.mp hx'
      apply Bool.and_eq_true_iff.mpr
      constructor
      · apply List.all_eq_true.mpr
        intro y hy'
        obtain ⟨h,edge⟩ := List.mem_filter.mp hy'
        have hy := List.mem_range.mp h
        simpa only [atHeight r x hx,atHeight r y hy,decide_eq_true_eq] using
          (level_neighbour p ord hr hx hy edge)
      · by_cases ne : x = r
        · simp [ne]
        · obtain ⟨y,hy,edge,drop⟩ := level_toward p ord hr hx ne
          rw [Bool.or_eq_true]
          right
          apply List.any_eq_true.mpr
          exact ⟨y,List.mem_filter.mpr ⟨List.mem_range.mpr hy,edge⟩,by
            rw [atHeight r x hx,atHeight r y hy,drop]; simp⟩

theorem normalized_geometry (m c : ℕ) (ps : List ℕ) (bounds : ∀ i ∈ ps, i < m) :
    geoCheck (parents m c ps) (m+ps.length) = true := by
  simpa only [parents,List.length_append,List.length_map,List.length_range] using
    geo_of_ordered (parents m c ps) (normalized_parents_ordered m c ps bounds)

end SumnerFinite.Expanded
end

/- Source component GFPopulation -/
section
namespace SumnerFinite.Expanded.GammaFirst

private theorem shape_of_mem (n k : ℕ) (v : Record) (pair : orderPair n k) (member : v ∈ population n k) :
    shapeOK n k v = true := by
  obtain ⟨xs,found,here⟩ := List.mem_flatten.mp member
  exact List.all_eq_true.mp (List.all_eq_true.mp (batchShapeAll n k pair) xs found) v here

theorem length_of_mem (n k : ℕ) (v : Record) (pair : orderPair n k) (member : v ∈ population n k) :
    v.2.1.length = k := by
  have first := (Bool.and_eq_true_iff.mp (shape_of_mem n k v pair member)).1
  exact eq_of_beq (Bool.and_eq_true_iff.mp first).1

theorem bounds_of_mem (n k : ℕ) (v : Record) (pair : orderPair n k) (member : v ∈ population n k) :
    ∀ i ∈ v.2.1, i < n-k := by
  have first := (Bool.and_eq_true_iff.mp (shape_of_mem n k v pair member)).1
  intro i hi
  exact of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true_iff.mp first).2 i hi)

theorem geo_of_mem (n k : ℕ) (v : Record) (pair : orderPair n k) (member : v ∈ population n k) :
    geoCheck (parents (n-k) v.1 v.2.1) n = true := by
  have geom := normalized_geometry (n-k) v.1 v.2.1 (bounds_of_mem n k v pair member)
  have lk : k ≤ n := by rcases pair with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> decide
  rw [length_of_mem n k v pair member,Nat.sub_add_cancel lk] at geom
  exact geom

theorem layouts_of_mem (n k : ℕ) (v : Record) (pair : orderPair n k) (member : v ∈ population n k)
    {b : ℕ} (needed : b ∈ v.2.2.2) : BranchWeights.layoutsOK n (n-k) (parents (n-k) v.1 v.2.1) = true := by
  have both := (Bool.and_eq_true_iff.mp (shape_of_mem n k v pair member)).2
  rcases Bool.or_eq_true_iff.mp both with empty|ok
  · have gone := List.isEmpty_iff.mp empty
    simp [gone] at needed
  · exact ok

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem knownBoards_eq : knownBoards = Thirteen.boardEntries.map Prod.fst := by
  apply eq_of_beq
  decide +kernel

end SumnerFinite.Expanded.GammaFirst
end

/- Source component GuaranteedBand -/
section
namespace SumnerFinite.Expanded.Radial
open Finset RootSplit

theorem score_in_band {n : ℕ} (hn : 10 ≤ n) {V : Type} [Fintype V] [DecidableEq V]
    (G : Digraph V) [DecidableRel G.Adj] (hg : G.IsTournament) (hv : Fintype.card V = 2*n-2)
    (strong : OneDeletionStrong G) (high : ∃ v : V, n+1 < (univ.filter (G.Adj v)).card)
    {band : List ℕ} (hb : band ∈ guaranteedBands n) :
    ∃ v : V, (univ.filter (G.Adj v)).card ∈ band := by
  simp only [guaranteedBands,List.mem_cons,List.mem_map,List.mem_range] at hb
  rcases hb with rfl | rfl | ⟨a,ha,rfl⟩
  · have h := exists_requestedScore (m:=0) (tag:=2*n) hn hg hv strong high
    simpa [requestedScores] using h
  · have h := exists_requestedScore (m:=0) (tag:=2*n+1) hn hg hv strong high
    simpa [requestedScores] using h
  · have into (U : Finset V) (yes : U.Nonempty) (proper : U ≠ univ) :
        ∃ u ∈ U, ∃ v ∉ U, G.Adj v u := by
      obtain ⟨u,hu,v,_,h,edge⟩ := strong ∅ (by simp) U (by simp) yes (by simpa using proper)
      exact ⟨u,hu,v,h,edge⟩
    obtain ⟨v,lo,hi⟩ := ScoreGaps.exists_in_closed_score_gap G hg a (a+n-1) (by omega) (by omega) into
    refine ⟨v,List.mem_map.mpr ⟨ScoreGaps.score G v-a-1,List.mem_range.mpr (by omega),?_⟩⟩
    change a+1+(ScoreGaps.score G v-a-1) = ScoreGaps.score G v
    omega

end SumnerFinite.Expanded.Radial
end

/- Source component RowSemantics -/
section
namespace SumnerFinite.Expanded.GammaFirst
open Finset Digraph SumnerUniversalTournamentConjecture RootSplit Radial

private theorem known_boards_positive (x : BoardKey) (hx : x ∈ knownBoards) :
    x ∈ Thirteen.boardEntries.map Prod.fst := by
  have checked : knownBoards.all (fun z => decide (z ∈ Thirteen.boardEntries.map Prod.fst)) = true := by
    decide +kernel
  exact of_decide_eq_true (List.all_eq_true.mp checked x hx)

theorem score_row_embed {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    {n k c b : ℕ} {ps : List ℕ} (hn : 10 ≤ n) (ih : Smaller n)
    (D : Digraph W) [DecidableRel D.Adj] (hw : Fintype.card W = n) (ht : IsOrientedTree D)
    (e : Fin n ≃ W) (same : ∀ x y : Fin n,
      (graph (parents (n-k) c ps) b).Adj x y ↔ D.Adj (e x) (e y))
    (G : Digraph V) [DecidableRel G.Adj] (hg : G.IsTournament) (hv : Fintype.card V = 2*n-2)
    (cut : OneDeletionStrong G) (high : ∃ v : V, n+1 < (univ.filter (G.Adj v)).card)
    (len : (parents (n-k) c ps).length = n)
    (geo : geoCheck (parents (n-k) c ps) n = true)
    (layout : BranchWeights.layoutsOK n (n-k) (parents (n-k) c ps) = true)
    (hit : ∃ band ∈ guaranteedBands n, ∀ d ∈ band, ∃ row ∈ rowsAt n k c ps,
      splitFits row b (2*n-2) d = true) : Embeds D G := by
  let p := parents (n-k) c ps
  let Q := diagram n p b
  have eqQ : ∀ x y : Fin n, Q.Adj x y ↔ D.Adj (e x) (e y) := same
  obtain ⟨band,member,hit⟩ := hit
  obtain ⟨v,score⟩ := score_in_band hn G hg hv cut high member
  obtain ⟨row,member,fit⟩ := hit _ score
  have ant (x y : Fin n) (a : Q.Adj x y) : ¬Q.Adj y x := by
    obtain ⟨_,_,o⟩ := oriented_relabel e Q D eqQ ht
    exact OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R1.not_adj_rev_of_isOrientation o a
  have ord : orderedParents p := geoCheck_ordered p (by simpa only [p,len] using geo)
  have outin := OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1.out_add_in hg v
  change (univ.filter (G.Adj v)).card + (univ.filter (G.Adj · v)).card = Fintype.card V - 1 at outin
  have ltN : (univ.filter (G.Adj v)).card < 2*n-2 := by omega
  obtain ⟨r,ρ,work⟩ := BranchWeights.exists_covers_of_layouts p b row len (m:=n-k) (by omega)
    ord ant layout member ltN fit
  exact embeds_of_canonical ih D hw ht Q e eqQ G hg r ρ v (by simpa only [hv] using work)

theorem board_row_embed {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    {c b t : ℕ} {ps : List ℕ} (ih : Smaller 13)
    (D : Digraph W) [DecidableRel D.Adj] (ht : IsOrientedTree D)
    (e : Fin 13 ≃ W) (same : ∀ x y : Fin 13,
      (graph (parents 7 c ps) b).Adj x y ↔ D.Adj (e x) (e y))
    (G : Digraph V) [DecidableRel G.Adj] (hg : G.IsTournament) (hv : Fintype.card V = 24)
    (cut : OneDeletionStrong G) (high : ∃ v : V, 14 < (univ.filter (G.Adj v)).card)
    (mem : (c,ps,b,t) ∈ knownBoards) : Embeds D G :=
  Thirteen.semantic (known_boards_positive _ mem) ih D ht e same G hg hv cut high

end SumnerFinite.Expanded.GammaFirst
end

/- Source component RepresentativeEmbedding -/
section
namespace SumnerFinite.Expanded.GammaFirst
open Finset SumnerUniversalTournamentConjecture RootSplit
theorem embed_representative {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
    {n k b : ℕ} (pair : orderPair n k) (v : Record) (verdict : Verdict n k v b)
    (ih : Smaller n) (D : Digraph W) [DecidableRel D.Adj] (hw : Fintype.card W = n) (ht : IsOrientedTree D)
    (L : Finset W) (leaves : ∀ w, w ∈ L ↔ (univ.filter (fun z => D.Adj w z ∨ D.Adj z w)).card = 1)
    (leaf_count : L.card = k) (e : Fin n ≃ W)
    (same : ∀ x y : Fin n, (graph (parents (n-k) v.1 v.2.1) b).Adj x y ↔ D.Adj (e x) (e y))
    (G : Digraph V) [DecidableRel G.Adj] (hg : G.IsTournament) (hv : Fintype.card V = 2*n-2)
    (cut : OneDeletionStrong G) (high : ∃ y : V, n+1 < (univ.filter (G.Adj y)).card)
    (len : v.2.1.length = k) (geo : geoCheck (parents (n-k) v.1 v.2.1) n = true)
    (layout : b ∈ v.2.2.2 → BranchWeights.layoutsOK n (n-k) (parents (n-k) v.1 v.2.1) = true) :
    Embeds D G := by
  have hnk : 10 ≤ n ∧ k < n := by unfold orderPair at pair; omega
  have full : (parents (n-k) v.1 v.2.1).length = n := by
    simp only [parents,List.length_append,List.length_map,List.length_range,len]
    omega
  rcases verdict with ⟨r,hr,rev,cost⟩ | ⟨exceptional,scores⟩ | ⟨rfl,rfl,t,mem⟩
  · exact embeds_of_gamma_witness (by omega) D ht L leaves (m:=n-k) (by omega) G hg hv
      (parents (n-k) v.1 v.2.1) full geo ⟨r,hr⟩ rev (by
        change gammaValue (gammaRow (parents (n-k) v.1 v.2.1) r) b rev < n-k
        omega) e same
  · exact score_row_embed (n:=n) (k:=k) (c:=v.1) (ps:=v.2.1) (b:=b) hnk.1 ih D hw ht e same
      G hg hv cut high full geo (layout exceptional) scores
  · exact board_row_embed ih D ht e same G hg hv cut high mem

end SumnerFinite.Expanded.GammaFirst
end

/- Source component OrbitPlanData -/
section
namespace SumnerFinite.Expanded.OrbitPlans
def plan10 : List ℕ := [0,1,0x225d94d048001,2,0x1e6194d048002,3,4,5,6,0x225d94d048003,0x21e594d048006,0x1e6194d048005,7,8,0x1a61d4d048007,9,10,11,12,0x2255d8d04800a,13,0x1e6158d04800d,14,15,16,0x225d94d048009,0x21e594d04800c,0x1e6194d04800b,0x21da54d048010,0x1da614d04800f,0x1a61d4d04800e,17,18,0x19661cd048012,0x1661d8d048011,19,20,21,22,0x19e6148d04015,23,24,25,0x19e6148d04018,26,27,28,29,0x15da608d0401b,0x15a61c8d0401a,30,31,0x2615d90c4801f,0x25961d084c01f,0x1d9660c85001f]
def plan11 : List ℕ := [0,1,0x26a1d94d048001,2,0x22a5d94d048002,3,4,5,6,0x26a1d94d048003,0x2629d94d048006,0x22a5d94d048005,7,8,0x1ea6194d048007,9,10,11,12,0x269a1d4d04800a,13,0x22a59d4d04800d,14,15,16,0x26a1d94d048009,0x2629d94d04800c,0x22a5d94d04800b,0x261e994d048010,0x21ea594d04800f,0x1ea6194d04800e,17,18,0x1daa614d048012,0x1aa61d4d048011,19,20,21,22,23,24,25,26,27,28,0x26961d8d048014,0x26295d8d048019,0x22a55d8d048018,29,30,0x1ea6158d04801d,31,32,33,34,0x26a1d94d048013,0x2629d94d048016,0x22a5d94d048015,0x261e994d04801c,0x21ea594d04801b,0x1ea6194d04801a,0x261da94d048022,0x21daa54d048021,0x1daa614d048020,0x1aa61d4d04801f,35,36,37,0x196a61cd048024,0x16a61d8d048023,38,39,40,41,0x1e2a5948d04028,42,43,44,0x1e2a5948d0402b,45,46,47,48,0x1a1ea548d0402e,0x19ea6148d0402d,49,50,51,0x1e2a5948d04032,52,53,54,55,0x1a1ea548d04035,0x19ea6148d04034,56,57,58,59,60,0x195ea608d0403a,61,0x161daa48d0403b,0x15daa608d04039,0x15aa61c8d04038,62,63,0x2a5a1d50c4803f,0x29da615084c03f,0x21daa54c85003f,64,65,0x29e619508c4041,0x21ea594c904041,0x2a561d90c48040,0x29661d904c8041,0x216a5d8c508041,0x299661d084c040,0x196a61c850c041,0x1d96a60c850040]
def plan12 : List ℕ := [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,0x2ada61d148c0401,0x2ae5a1d148c0408,0x2ae5a1d148c0407,0x2a6da1d148c040a,0x26e9a1d148c0409,21,22,23,24,0x2ae619d148c0415,0x2a6e19d148c0418,0x26ea19d148c0417,25,26,0x22ea59d148c0419,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,0x2ae61d9148c0400,0x2ae61d9148c0403,0x2ae61d9148c0402,0x2a6e1d9148c0405,0x26ea1d9148c0404,0x2ae61d9148c040f,0x2ae25d9148c040c,0x2a6e1d9148c0411,0x26ea1d9148c0410,0x2ae61d9148c040b,0x2a6e1d9148c040e,0x26ea1d9148c040d,0x2a62dd9148c0414,0x262e9d9148c0413,0x22ea5d9148c0412,0x2ae61d9148c0425,0x2ae1e59148c041f,0x2a6e1d9148c0427,0x26ea1d9148c0426,0x2ade619148c041c,0x2a6de19148c0421,0x26e9e19148c0420,0x2a62dd9148c042a,0x262e9d9148c0429,0x22ea5d9148c0428,0x2ae61d9148c041b,0x2a6e1d9148c041e,0x26ea1d9148c041d,0x2a62dd9148c0424,0x262e9d9148c0423,0x22ea5d9148c0422,0x2a61ed9148c042e,0x261ee99148c042d,0x21eea59148c042c,0x1eea619148c042b,47,48,49,50,51,52,53,54,55,56,0x2ada61d148c0430,0x2a6da1d148c0435,0x26e9a1d148c0434,57,58,0x22ea59d148c0439,59,60,61,62,0x2ae61d9148c042f,0x2a6e1d9148c0432,0x26ea1d9148c0431,0x2a62dd9148c0438,0x262e9d9148c0437,0x22ea5d9148c0436,0x2a61ed9148c043e,0x261ee99148c043d,0x21eea59148c043c,0x1eea619148c043b,63,64,65,0x1daea61148c0440,0x1aea61d148c043f,66,67,68,69,70,0x226e9d8d1484045,71,72,73,74,0x226e9d8d1484049,75,76,77,0x226e9d8d148404c,78,79,80,81,0x1e62e98d148404f,0x1e2ea58d148404e,82,83,84,85,0x226e9d8d1484054,86,87,88,0x226e9d8d1484057,89,90,91,92,0x1e62e98d148405a,0x1e2ea58d1484059,93,94,95,0x226e9d8d148405e,96,97,98,99,0x1e62e98d1484061,0x1e2ea58d1484060,100,101,102,103,104,0x1da2ea4d1484066,105,0x1a61ee8d1484067,0x1a1eea4d1484065,0x19eea60d1484064,106,107,0x2e6a1d94d04806b,108,0x2e2a5d94d04806c,109,110,111,112,113,114,0x2e6a1d94d04806e,0x2e629d94d048071,0x2e2a5d94d048070,0x2ea25d94d048072,115,116,117,0x2dea6194d048073,0x2e9e6194d048075,118,119,120,121,122,123,0x2e69a1d4d048078,124,0x2e2a59d4d04807c,125,126,127,128,129,130,131,0x2e6a1d94d048077,0x2e629d94d04807a,0x2e2a5d94d048079,0x2ea25d94d04807b,0x2e61e994d048081,0x2e1ea594d04807f,0x2ea1e594d048082,0x2dea6194d04807e,0x2e9e6194d048080,0x2ea5e194d048083,132,133,134,0x2ddaa614d048085,135,136,0x2daa61d4d048084,0x2e9a61d4d048086,0x2ea5a1d4d048088,137,138,139,140,141,0x2de2a5948d0408c,0x25e2e9908d4408c,142,143,144,0x2de2a5948d0408f,0x25e2e9908d4408f,145,146,147,0x26ea1d914c84093,148,0x2da1ea548d04092,0x25a1ee908d44092,0x2d9ea6148d04091,0x1ae9e6094d04093,0x219eea508d44091,149,150,151,152,0x2de2a5948d04097,0x226e9d8d1484098,0x2ae25d9148c0495,0x2ae1e59148c0498,0x2ade619148c0497,0x1eea618950c0498,0x261ee990c940497,153,154,155,0x226e9d8d148409a,0x2ada61d148c0499,0x2da1ea548d0409a,0x26e9a1d148c049b,0x2d9ea6148d04099,0x1daea60c950409a,0x21daea50c940499,156,157,0x2ea5a1d50c4809d,0x2e9da615084c09d,0x2e1daa54c85009d,0x261dae90c85409d]
def plan13 : List ℕ := [0,1,0x2f2a61d58d048001,2,0x2f2a61d58d048002,3,0x2b2e61d58d048003,4,5,6,7,8,9,0x2f2a61d58d048004,0x2f2a61d58d048007,0x2f2a61d58d048006,0x2eb261d58d048009,0x2b2e61d58d048008,10,11,12,13,0x2f2a61d58d04800a,0x2eb261d58d04800d,0x2b2e61d58d04800c,14,15,0x272ea1d58d04800e,16,17,18,19,20,21,0x2f22a5d58d048011,22,0x2f2a25d58d048016,23,0x2b2e25d58d048017,24,25,26,27,28,29,30,31,32,33,0x2f2a61d58d048010,0x2f2a61d58d048013,0x2f2a61d58d048012,0x2eb261d58d048015,0x2b2e61d58d048014,0x2f2a61d58d04801c,0x2f26a1d58d048019,0x2eb261d58d04801e,0x2b2e61d58d04801d,0x2f2a61d58d048018,0x2eb261d58d04801b,0x2b2e61d58d04801a,0x2ea721d58d048021,0x2a72e1d58d048020,0x272ea1d58d04801f,34,35,36,37,0x2f22a5d58d048023,38,0x2b2e25d58d048026,39,40,41,0x2f2a61d58d048022,0x2eb261d58d048025,0x2b2e61d58d048024,0x2ea721d58d048029,0x2a72e1d58d048028,0x272ea1d58d048027,42,43,0x2632e9d58d04802b,0x232ea5d58d04802a,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,0x2f1ea6158d04802d,0x2f29e6158d048034,0x2f29e6158d048033,0x2eb1e6158d048036,0x2b2de6158d048035,65,66,67,68,0x2f2a5e158d048041,0x2eb25e158d048044,0x2b2e5e158d048043,69,70,0x272e9e158d048045,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,0x2f2a61d58d04802c,0x2f2a61d58d04802f,0x2f2a61d58d04802e,0x2eb261d58d048031,0x2b2e61d58d048030,0x2f2a61d58d04803b,0x2f26a1d58d048038,0x2eb261d58d04803d,0x2b2e61d58d04803c,0x2f2a61d58d048037,0x2eb261d58d04803a,0x2b2e61d58d048039,0x2ea721d58d048040,0x2a72e1d58d04803f,0x272ea1d58d04803e,0x2f2a61d58d048051,0x2f2629d58d04804b,0x2eb261d58d048053,0x2b2e61d58d048052,0x2f22a5d58d048048,0x2eb225d58d04804d,0x2b2e25d58d04804c,0x2ea721d58d048056,0x2a72e1d58d048055,0x272ea1d58d048054,0x2f2a61d58d048047,0x2eb261d58d04804a,0x2b2e61d58d048049,0x2ea721d58d048050,0x2a72e1d58d04804f,0x272ea1d58d04804e,0x2ea631d58d04805a,0x2a632dd58d048059,0x2632e9d58d048058,0x232ea5d58d048057,91,92,93,94,95,96,97,98,99,100,0x2f1ea6158d04805c,0x2eb1e6158d048061,0x2b2de6158d048060,101,102,0x272e9e158d048065,103,104,105,106,0x2f2a61d58d04805b,0x2eb261d58d04805e,0x2b2e61d58d04805d,0x2ea721d58d048064,0x2a72e1d58d048063,0x272ea1d58d048062,0x2ea631d58d04806a,0x2a632dd58d048069,0x2632e9d58d048068,0x232ea5d58d048067,107,108,109,0x21f2ea558d04806c,0x1f2ea6158d04806b,110,111,112,113,114,115,0x26b2e1d158c84072,116,117,118,119,120,0x26b2e1d158c84077,121,122,123,124,0x26b2e1d158c8407b,125,126,127,0x26b2e1d158c8407e,128,129,130,131,0x22a72dd158c84081,0x2272e9d158c84080,132,133,134,135,136,0x26b2e1d158c84087,137,138,139,140,0x26b2e1d158c8408b,141,142,143,0x26b2e1d158c8408e,144,145,146,147,0x22a72dd158c84091,0x2272e9d158c84090,148,149,150,151,0x26b2e1d158c84096,152,153,154,0x26b2e1d158c84099,155,156,157,158,0x22a72dd158c8409c,0x2272e9d158c8409b,159,160,161,0x26b2e1d158c840a0,162,163,164,165,0x22a72dd158c840a3,0x2272e9d158c840a2,166,167,168,169,170,0x21e72e9158c840a8,171,0x1ea632d158c840a9,0x1e632e9158c840a7,0x1e32ea5158c840a6,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,255,256,257,258,259,260,0x3226e9d8d1484103,0x2a272dd4d1884103,261,262,263,264,0x3226e9d8d1484107,0x2a272dd4d1884107,265,266,267,0x3226e9d8d148410a,0x2a272dd4d188410a,268,269,270,0x2b2e61d590c8410e,271,0x31e62e98d148410d,0x29e632d4d188410d,0x31e2ea58d148410c,0x1f2e2a4d9148410e,0x25e32e94d188410c,272,273,274,275,276,0x3226e9d8d1484113,277,278,279,280,281,0x3226e9d8d1484118,282,283,284,285,0x3226e9d8d148411c,286,287,288,289,290,291,0x31e62e98d1484120,292,0x31e2ea58d148411f,0x32de2a58d1484122,293,294,295,0x2f26a1d58d048127,296,0x2f22a5d58d048128,0x3226e9d8d1484128,0x2a632dd50d848128,297,298,299,300,0x3226e9d8d148412b,0x26b2e1d158c8412c,0x2f26a1d58d048129,0x2f2629d58d04812c,0x2f22a5d58d04812b,0x232ea5cd9504812c,0x2a632dd50d84812b,301,302,303,0x26b2e1d158c8412e,0x2f1ea6158d04812d,0x31e62e98d148412e,0x2b2de6158d04812f,0x31e2ea58d148412d,0x21f2ea50d948412e,0x261f2e950d84812d,304,305,0x32ae61d94d048131,306,0x326ea1d94d048132,0x2a72e1d08d854131,0x2a72e1d08d854132,307,308,309,310,0x2b26e1d098d44134,0x2b2e61d098d44136,0x32ae61d94d048133,0x32a6e1d94d048136,0x326ea1d94d048135,0x272ae1cc59148134,0x272ea1cc59148136,311,312,0x2a632dd08d854136,0x2b2e61d098d44138,0x322ea5d94d048137,0x22a72dcc51894136,0x232ea5cc59148138,0x2632e9d08d854133,0x2632e9d08d854135,0x2632e9d08d854137,313,314,315,316,0x2b26e1d098d4413a,0x2b2e61d098d4413c,0x32ade6194d04813a,317,0x326e9e194d04813d,318,319,320,321,0x2b262dd098d4413d,0x2b2e61d098d44141,322,0x2a722dd098d4413f,323,0x2631ee908d85413a,0x2632de908d85413d,0x272ea1d098d44142,0x32ae61d94d048139,0x32a6e1d94d04813c,0x326ea1d94d04813b,0x272ae1cc5914813a,0x272ea1cc5914813c,0x32a62dd94d048142,0x3262e9d94d048141,0x2632adcc5914813f,0x32e629d94d048143,0x322ea5d94d048140,0x232a6dcc5914813d,0x232ea5cc59148141,0x2271ee8c5189413a,0x2272de8c5189413d,0x232ea5cc59148142,324,325,0x2a61f2d08d854142,0x2b2e61d098d44145,0x321eea594d048145,0x2a61f2d08d854143,326,0x261f2e908d85413c,0x261f2e908d854141,0x261f2e908d854145,0x31eea6194d048144,0x1ea632cc51894142,0x1f2ea60c59148145,0x1e632e8c5189413c,0x1e632e8c51894141,0x1e632e8c51894145,0x21f2ea508d854139,0x21f2ea508d85413b,0x21f2ea508d854140,0x21f2ea508d854144,327,328,0x32e6a1d94d048148,329,0x32e2a5d94d048149,330,0x2b2e61d590c8414a,331,332,333,334,335,0x2b2e61d590c8414f,0x32e6a1d94d04814b,0x32e629d94d04814e,0x32e2a5d94d04814d,0x32ea25d94d04814f,0x2b2e25d58d04814f,336,337,338,0x2b2e61d590c84152,0x32dea6194d048150,0x32e9e6194d048152,0x2b2de6158d048152,339,340,0x272ea1d590c84153,341,342,343,344,0x32de2a5948d04157,0x325e2e9908d44157,0x2a5e32d508d84157,345,346,347,348,0x32de2a5948d0415b,0x325e2e9908d4415b,0x22a72dcd5188415c,349]
def plan (n : ℕ) : List ℕ := match n with
  | 10 => plan10
  | 11 => plan11
  | 12 => plan12
  | 13 => plan13
  | _ => []
end SumnerFinite.Expanded.OrbitPlans
end

/- Source component PlacementOrbit -/
section
namespace SumnerFinite.Expanded.PlacementOrbit
open SumnerUniversalTournamentConjecture

def atSite (perm : List ℕ) (i : ℕ) := perm[i]?.getD 0

def matchesShape (n : ℕ) (p q perm : List ℕ) : Bool :=
  decide (∀ i : Fin n, atSite perm i < n) &&
  decide (∀ i j : Fin n, atSite perm i = atSite perm j → i=j) &&
  decide (∀ i j : Fin n, shape q i j = shape p (atSite perm i) (atSite perm j)) &&
  decide (∀ i : Fin n, par q i < n)

theorem transfer {n b : ℕ} (hn : 0 < n) (p q perm : List ℕ) (pass : matchesShape n p q perm = true)
    {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (tree : IsOrientedTree D) (e : Fin n ≃ W)
    (same : ∀ x y, (graph p b).Adj x y ↔ D.Adj (e x) (e y)) :
    ∃ bits : Fin (2^(n-1)), ∃ f : Fin n ≃ W,
      ∀ x y, (graph q bits).Adj x y ↔ D.Adj (f x) (f y) := by
  simp only [matchesShape,Bool.and_eq_true,decide_eq_true_eq] at pass
  obtain ⟨⟨⟨bound,one⟩,edges⟩,parents⟩ := pass
  let g (i : Fin n) : Fin n := ⟨atSite perm i,bound i⟩
  have inj : Function.Injective g := fun _ _ eq => one _ _ (congrArg Fin.val eq)
  let f := (Equiv.ofBijective g ((Finite.injective_iff_bijective).mp inj)).trans e
  obtain ⟨Q,_,ori⟩ := tree
  have asym (x y : W) (xy : D.Adj x y) := (ori.2 x y (ori.1 x y xy)).mp xy
  have und (x y : Fin n) :
      shape p x y = true ↔ (graph p b).Adj x y ∨ (graph p b).Adj y x := by
    change shape p x y = true ↔ adj p b x y = true ∨ adj p b y x = true
    simp only [shape,adj,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,Bool.not_eq_true']
    cases b.testBit (x.val-1) <;> cases b.testBit (y.val-1) <;> simp <;> tauto
  obtain ⟨z,rep⟩ := pack_orientation hn q parents D f asym (fun x y => by
    rw [edges]
    exact (und (g x) (g y)).trans (or_congr (same _ _) (same _ _)))
  exact ⟨z,f,rep⟩

end SumnerFinite.Expanded.PlacementOrbit
end

/- Source component Placements -/
section
namespace SumnerFinite.Expanded

def extensions (m : ℕ) : ℕ → ℕ → List (List ℕ)
  | 0, _ => [[]]
  | k + 1, lo => (List.range m).flatMap (fun i =>
    if lo ≤ i then (extensions m k i).map (i :: ·) else [])

theorem mem_extensions (m : ℕ) (ps : List ℕ) (lo : ℕ)
    (ordered : ps.Pairwise (· ≤ ·)) (bounds : ∀ i ∈ ps, lo ≤ i ∧ i < m) :
    ps ∈ extensions m ps.length lo := by
  induction ps generalizing lo with
  | nil => simp [extensions]
  | cons a tail ih =>
    rw [List.pairwise_cons] at ordered
    have ba := bounds a (by simp)
    simp only [List.length_cons, extensions, List.mem_flatMap, List.mem_range]
    refine ⟨a, ba.2, ?_⟩
    rw [if_pos ba.1, List.mem_map]
    exact ⟨tail, ih a ordered.2 (fun x hx => ⟨ordered.1 x hx,
      (bounds x (List.mem_cons_of_mem a hx)).2⟩), rfl⟩

def coreDegree (m c i : ℕ) := ((List.range m).filter (fun j => c.testBit (8*i+j))).length

def coversEnds (m c : ℕ) (ps : List ℕ) : Bool :=
  (List.range m).all (fun i => coreDegree m c i != 1 || ps.contains i)

def allPlacements (m k : ℕ) : List (ℕ × List ℕ) :=
  (Catalog.Data.codes m).flatMap (fun c => ((extensions m k 0).filter
    (coversEnds m c)).map (fun ps => (c,ps)))

theorem mem_allPlacements (m k c : ℕ) (ps : List ℕ)
    (shapeMem : c ∈ Catalog.Data.codes m)
    (ordered : ps.Pairwise (· ≤ ·)) (length_ok : ps.length = k)
    (bounds : ∀ i ∈ ps, i < m)
    (ends : ∀ i < m, coreDegree m c i = 1 → i ∈ ps) :
    (c,ps) ∈ allPlacements m k := by
  apply List.mem_flatMap.mpr
  refine ⟨c,shapeMem,List.mem_map.mpr ⟨ps,List.mem_filter.mpr ⟨?_,?_⟩,rfl⟩⟩
  · rw [← length_ok]
    exact mem_extensions m ps 0 ordered (fun i hi => ⟨Nat.zero_le _,bounds i hi⟩)
  · simp only [coversEnds, List.all_eq_true, List.mem_range, Bool.or_eq_true, bne_iff_ne]
    intro i hi
    by_cases h : coreDegree m c i = 1
    · exact Or.inr (by simpa using (ends i hi h))
    · exact Or.inl h

end SumnerFinite.Expanded
end

/- Source component OrbitRoute -/
section
namespace SumnerFinite.Expanded.OrbitPlans
open GammaFirst SumnerUniversalTournamentConjecture
abbrev Key := ℕ × List ℕ

def decodePerm (n code : ℕ) := (List.range n).map (fun i => (code >>> (4*i)) % 16)

def routeOK (n k : ℕ) (a : Key) (word : ℕ) : Bool :=
  match (population n k)[word%1024]? with
  | none => false
  | some v =>
    (v.2.1.length == k && v.2.1.all (fun j => decide (j < n-k))) &&
      (if word/1024 = 0 then a == (v.1,v.2.1) else
        PlacementOrbit.matchesShape n (parents (n-k) a.1 a.2) (parents (n-k) v.1 v.2.1)
          (decodePerm n (word/1024)))

def allRoutes (n k : ℕ) : Bool :=
  ((allPlacements (n-k) k).zipIdx).all (fun z => routeOK n k z.1 ((plan n)[z.2]?.getD 0))

theorem use_route {n k : ℕ} (hn : 0 < n) (allOK : allRoutes n k = true)
    {c : ℕ} {ps : List ℕ} (mem : (c,ps) ∈ allPlacements (n-k) k)
    (b : Fin (2^(n-1))) {W : Type} [Fintype W] [DecidableEq W]
    (D : Digraph W) [DecidableRel D.Adj] (tree : IsOrientedTree D) (e : Fin n ≃ W)
    (same : ∀ x y, (graph (parents (n-k) c ps) b).Adj x y ↔ D.Adj (e x) (e y)) :
    ∃ v ∈ population n k, v.2.1.length = k ∧ (∀ i ∈ v.2.1, i < n-k) ∧
      ∃ z : Fin (2^(n-1)), ∃ f : Fin n ≃ W,
        ∀ x y, (graph (parents (n-k) v.1 v.2.1) z).Adj x y ↔ D.Adj (f x) (f y) := by
  obtain ⟨i,hi⟩ := List.getElem?_of_mem mem
  have ok := List.all_eq_true.mp allOK ((c,ps),i) (List.mk_mem_zipIdx_iff_getElem?.mpr hi)
  let word := (plan n)[i]?.getD 0
  change routeOK n k (c,ps) word = true at ok
  cases hv : (population n k)[word%1024]? with
  | none => simp [routeOK,hv] at ok
  | some v =>
    simp only [routeOK,hv,Bool.and_eq_true,beq_iff_eq,List.all_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨len,bounds⟩,check⟩ := ok
    refine ⟨v,List.mem_of_getElem? hv,len,bounds,?_⟩
    by_cases eq : word/1024 = 0
    · have align : (c,ps) = (v.1,v.2.1) := by simpa [eq] using check
      obtain ⟨rfl,rfl⟩ := Prod.mk.inj align
      exact ⟨b,e,same⟩
    · rw [if_neg eq] at check
      exact PlacementOrbit.transfer hn _ _ _ check D tree e same

end SumnerFinite.Expanded.OrbitPlans
end

/- Source component OrbitPlans -/
section
namespace SumnerFinite.Expanded.OrbitPlans
open GammaFirst SumnerUniversalTournamentConjecture

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem all10 : allRoutes 10 5 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem all11 : allRoutes 11 6 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem all12 : allRoutes 12 6 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem all13 : allRoutes 13 6 = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem model_representative {n k : ℕ} (pair : orderPair n k)
    (c : ℕ) (ps : List ℕ) (hc : c ∈ Catalog.actualCatalogue (n-k))
    (ordered : ps.Pairwise (· ≤ ·)) (len : ps.length = k) (bound : ∀ i ∈ ps, i < n-k)
    (ends : ∀ i < n-k, coreDegree (n-k) c i = 1 → i ∈ ps)
    (b : Fin (2^(n-1))) {W : Type} [Fintype W] [DecidableEq W]
    (D : Digraph W) [DecidableRel D.Adj] (tree : IsOrientedTree D) (e : Fin n ≃ W)
    (same : ∀ x y, (graph (parents (n-k) c ps) b).Adj x y ↔ D.Adj (e x) (e y)) :
    ∃ v ∈ population n k, v.2.1.length = k ∧ (∀ i ∈ v.2.1, i < n-k) ∧
      ∃ z : Fin (2^(n-1)), ∃ f : Fin n ≃ W,
        ∀ x y, (graph (parents (n-k) v.1 v.2.1) z).Adj x y ↔ D.Adj (f x) (f y) := by
  have member := mem_allPlacements (n-k) k c ps (by simpa [Catalog.actualCatalogue] using hc)
    ordered len bound ends
  rcases pair with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact use_route (by decide) all10 member b D tree e same
  · exact use_route (by decide) all11 member b D tree e same
  · exact use_route (by decide) all12 member b D tree e same
  · exact use_route (by decide) all13 member b D tree e same

end SumnerFinite.Expanded.OrbitPlans
end

/- Source component HighRowSolution -/
section
namespace SumnerFinite.Expanded.GammaFirst
open Finset Digraph SumnerUniversalTournamentConjecture RootSplit

theorem four_rows_verified (n k : ℕ) (pair : orderPair n k) : RowHolds n k := by
  intro ih W _ _ D _ hw ht L leaves lk V _ _ G _ hg hv cut high
  have sizes : k ≤ n ∧ 1 ≤ n-k ∧ n-k ≤ 8 := by unfold orderPair at pair; omega
  have core : (Lᶜ : Finset W).card = n-k := by
    have := card_compl_add_card L
    omega
  have normal := model_tree D ht L leaves sizes.2.1 sizes.2.2 core lk
  rw [Nat.sub_add_cancel sizes.1] at normal
  obtain ⟨c,cat,ps,ordered,len,bounds,ends,b,e,same⟩ := normal
  obtain ⟨v,mem,pslen,_,z,f,actual⟩ :=
    OrbitPlans.model_representative pair c ps cat ordered len bounds ends b D ht e same
  exact embed_representative pair v (verdict_of_mem n k v z pair mem) ih D hw ht L leaves lk f actual
    G hg hv cut high pslen (geo_of_mem n k v pair mem) (layouts_of_mem n k v pair mem)

end SumnerFinite.Expanded.GammaFirst

end

section

/-! Robust entering-cut and leaving-cut conditions are equivalent by complementation. -/

namespace SumnerRoundTen
open Finset

/-- If every proper nonempty side outside a small deletion has an entering arc,
it also has a leaving arc. This works for any directed graph and deletion bound. -/
theorem robust_cut_reverse {V : Type*} [Fintype V] [DecidableEq V]
    (G : Digraph V) (k : ℕ)
    (hin : ∀ S : Finset V, S.card ≤ k → ∀ P : Finset V, Disjoint S P → P.Nonempty →
      S ∪ P ≠ univ → ∃ u ∈ P, ∃ v, v ∉ S ∧ v ∉ P ∧ G.Adj v u)
    (S : Finset V) (hs : S.card ≤ k) (P : Finset V) (hdis : Disjoint S P)
    (hp : P.Nonempty) (hrest : S ∪ P ≠ univ) :
    ∃ u ∈ P, ∃ v, v ∉ S ∧ v ∉ P ∧ G.Adj u v := by
  classical
  let Q := (S ∪ P)ᶜ
  have hq (v : V) : v ∈ Q ↔ v ∉ S ∧ v ∉ P := by simp [Q]
  have hne : Q.Nonempty := by
    by_contra! hempty
    apply hrest
    apply Finset.eq_univ_of_forall
    intro x
    by_contra hx
    have hxq : x ∈ Q := Finset.mem_compl.mpr hx
    simpa only [hempty, Finset.notMem_empty] using hxq
  have hsq : Disjoint S Q := Finset.disjoint_left.mpr (fun x hx h => (hq x |>.mp h).1 hx)
  have hproper : S ∪ Q ≠ univ := by
    obtain ⟨p,hp⟩ := hp
    intro h
    have he : p ∈ S ∪ Q := h.symm ▸ Finset.mem_univ p
    exact (mem_union.mp he).elim (fun hs => disjoint_left.mp hdis hs hp)
      (fun he => ((hq p).mp he).2 hp)
  obtain ⟨v,hv,u,hus,huq,huv⟩ := hin S hs Q hsq hne hproper
  have hup : u ∈ P := by by_contra hup; exact huq ((hq u).mpr ⟨hus,hup⟩)
  exact ⟨u,hup,v,((hq v).mp hv).1,((hq v).mp hv).2,huv⟩

end SumnerRoundTen
end

section

namespace SumnerFinite.Expanded.GammaFirst
open Finset Digraph SumnerUniversalTournamentConjecture RootSplit
open OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4

theorem low_of_four_rows (rows : ∀ n k, orderPair n k → RowHolds n k) :
    OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1_H2_R1.H2 := by
  classical
  intro n hn ih W _ _ D _ hw ht L leaves more lower core few V _ _ G _ hv hg cut _ _ _ low
  let D' : Digraph W := ⟨fun u v => D.Adj v u⟩
  let G' : Digraph V := ⟨fun u v => G.Adj v u⟩
  letI : DecidableRel D'.Adj := fun u v => inferInstanceAs (Decidable (D.Adj v u))
  letI : DecidableRel G'.Adj := fun u v => inferInstanceAs (Decidable (G.Adj v u))
  obtain ⟨T,hT,hO⟩ := ht
  have ht' : IsOrientedTree D' :=
    ⟨T,hT,fun u v h => (hO.1 v u h).symm,fun u v h => hO.2 v u h.symm⟩
  have hg' : G'.IsTournament := ⟨hg.1,fun u v h => hg.2 v u h.symm⟩
  apply embeds_rev
  refine high_all_of_four_rows rows n L.card hn more lower core few ih D' hw ht' L ?_ rfl G' hg' hv
    (SumnerRoundTen.robust_cut_reverse G 1 cut) ?_
  · intro w
    simpa only [D', or_comm] using leaves w
  · obtain ⟨x,hx⟩ := low
    have total := OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1.out_add_in hg x
    rw [hv] at total
    refine ⟨x,?_⟩
    change n + 1 < (univ.filter (fun u => G.Adj u x)).card
    omega

end SumnerFinite.Expanded.GammaFirst
end

theorem OMA.solution : OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R1_H2_R1.H2 :=
  SumnerFinite.Expanded.GammaFirst.low_of_four_rows SumnerFinite.Expanded.GammaFirst.four_rows_verified
