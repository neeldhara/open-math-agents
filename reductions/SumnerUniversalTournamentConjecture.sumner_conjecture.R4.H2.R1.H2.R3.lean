import OMAReductions.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1

import Mathlib.Tactic
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected

/-!
# High-score residuals after matching opposite siblings

Credit: @neeldhara. The Hall proof below adapts Stefano299's merged
R4.H2.R1.H2.R1.H1.R1 (theorem cad_embed), itself using the forest embedding
lemma from the merged R4 and elementary tournament lemmas from R1.H2.
The new joint core board allows *both* score bounds to fail anywhere outside it.
Independent pairs of opposite sibling leaves give an arbitrary Hall omission credit.
Reversal simultaneously preserves all partition restrictions and reduces both
score polarities to a single high-outdegree witness. This witness entails the
original exclusion of near-regular tournaments. All other original restrictions
remain explicit in H1 and H2. The two ranges are 5–6 leaves and at least 7 leaves.

H1 only concerns orders at most 14, since n+4 <= 3k and k <= 6. Its mathematical
conclusion follows from Ahmet Tahir Mat, Computer-assisted verification of
Sumner's conjecture through order sixteen, Theorem 1 (Zenodo 24663659),
together with the cited through-thirteen paper (Zenodo 24636399).
This reduction leaves H1 to be formalized and H2 to be proved.
-/

namespace OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R3

open Finset SimpleGraph Digraph SumnerUniversalTournamentConjecture
open OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4

def H1 : Prop :=
  ∀ n, 10 ≤ n → (∀ m, 2 ≤ m → m < n →
  ∀ {X : Type} [Fintype X] [DecidableEq X] (T : Digraph X) [DecidableRel T.Adj],
  Fintype.card X = m → IsOrientedTree T → ∀ {Y : Type} [Fintype Y] [DecidableEq Y]
  (H : Digraph Y) [DecidableRel H.Adj], Fintype.card Y = 2*m-2 → H.IsTournament → Embeds T H) →
  ∀ {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
  (D : Digraph W) [DecidableRel D.Adj] (G : Digraph V) [DecidableRel G.Adj],
  Fintype.card W = n → IsOrientedTree D → Fintype.card V = 2*n-2 → G.IsTournament →
  let L : Finset W := {w | #{z | D.Adj w z ∨ D.Adj z w} = 1}
  let k := L.card
  let o := fun v => #{u | G.Adj v u}
  let i := fun v => #{u | G.Adj u v}
  (5 ≤ k ∧ k ≤ 6) → n+4 ≤ 3*k → 5 ≤ n-k →
  (¬ ∃ u : Fin 4 → W, Function.Injective u ∧ (∀ j : Fin 4, j.val ≠ 0 → ∃ l : Fin 4, l.val < j.val ∧
  (D.Adj (u l) (u j) ∨ D.Adj (u j) (u l))) ∧ ∃ A : Finset W, (∀ j, u j ∉ A) ∧
  (∀ x ∈ A, #{z | D.Adj z x} = 1) ∧ (∀ y, (∀ j, y ≠ u j) → y ∉ A → #{z | D.Adj y z} = 1) ∧
  ∀ x ∈ A, ∀ y, (∀ j, y ≠ u j) → y ∉ A → ¬ D.Adj x y ∧ ¬ D.Adj y x) →
  (∀ S P : Finset V, S.card ≤ 1 → Disjoint S P → P.Nonempty → S ∪ P ≠ univ →
  ∃ y ∈ P, ∃ v, v ∉ S ∧ v ∉ P ∧ G.Adj v y) → (∃ v, n+1 < o v) →
  (¬ ∃ t : W, ∃ v : V, ∃ ρ : W → ℤ, (∀ w, ρ w=0 ↔ w=t) ∧ (∀ x y, D.Adj x y →
  (x=t → 0<ρ y) ∧ (y=t → ρ x<0) ∧ (x≠t → y≠t → ρ x=ρ y)) ∧ ∀ j,
  (0<j → #{w | 0<ρ w ∧ ρ w<j}+2*#{w | ρ w=j} ≤ o v+2 ∧ #{w | 0<ρ w ∧ ρ w≤j} ≤ o v) ∧
  (j<0 → #{w | j<ρ w ∧ ρ w<0}+2*#{w | ρ w=j} ≤ i v+2 ∧ #{w | j≤ρ w ∧ ρ w<0} ≤ i v)) →
  (¬ ∃ a b jp jm μ : ℕ, ∃ f : (Fin μ × Bool) ↪ L,
  (∀ t, ∃ w, D.Adj w (f (t,true)).val ∧ D.Adj (f (t,false)).val w) ∧
  (∀ w, #{l ∈ L | D.Adj w l} ≤ jp ∧ #{l ∈ L | D.Adj l w} ≤ jm) ∧
  2*(n-k) ≤ #{v | n ≤ i v+1+a ∧ n ≤ o v+1+b}+2 ∧
  ∀ F, F+μ < k → min #{l ∈ L | ∃ z, D.Adj z l} (jp*(2*(F+b+1-k)-1)) +
  min #{l ∈ L | ∃ z, D.Adj l z} (jm*(2*(F+a+1-k)-1)) ≤ F) → Embeds D G

def H2 : Prop :=
  ∀ n, 10 ≤ n → (∀ m, 2 ≤ m → m < n →
  ∀ {X : Type} [Fintype X] [DecidableEq X] (T : Digraph X) [DecidableRel T.Adj],
  Fintype.card X = m → IsOrientedTree T → ∀ {Y : Type} [Fintype Y] [DecidableEq Y]
  (H : Digraph Y) [DecidableRel H.Adj], Fintype.card Y = 2*m-2 → H.IsTournament → Embeds T H) →
  ∀ {W V : Type} [Fintype W] [DecidableEq W] [Fintype V] [DecidableEq V]
  (D : Digraph W) [DecidableRel D.Adj] (G : Digraph V) [DecidableRel G.Adj],
  Fintype.card W = n → IsOrientedTree D → Fintype.card V = 2*n-2 → G.IsTournament →
  let L : Finset W := {w | #{z | D.Adj w z ∨ D.Adj z w} = 1}
  let k := L.card
  let o := fun v => #{u | G.Adj v u}
  let i := fun v => #{u | G.Adj u v}
  7 ≤ k → n+4 ≤ 3*k → 5 ≤ n-k →
  (¬ ∃ u : Fin 4 → W, Function.Injective u ∧ (∀ j : Fin 4, j.val ≠ 0 → ∃ l : Fin 4, l.val < j.val ∧
  (D.Adj (u l) (u j) ∨ D.Adj (u j) (u l))) ∧ ∃ A : Finset W, (∀ j, u j ∉ A) ∧
  (∀ x ∈ A, #{z | D.Adj z x} = 1) ∧ (∀ y, (∀ j, y ≠ u j) → y ∉ A → #{z | D.Adj y z} = 1) ∧
  ∀ x ∈ A, ∀ y, (∀ j, y ≠ u j) → y ∉ A → ¬ D.Adj x y ∧ ¬ D.Adj y x) →
  (∀ S P : Finset V, S.card ≤ 1 → Disjoint S P → P.Nonempty → S ∪ P ≠ univ →
  ∃ y ∈ P, ∃ v, v ∉ S ∧ v ∉ P ∧ G.Adj v y) → (∃ v, n+1 < o v) →
  (¬ ∃ t : W, ∃ v : V, ∃ ρ : W → ℤ, (∀ w, ρ w=0 ↔ w=t) ∧ (∀ x y, D.Adj x y →
  (x=t → 0<ρ y) ∧ (y=t → ρ x<0) ∧ (x≠t → y≠t → ρ x=ρ y)) ∧ ∀ j,
  (0<j → #{w | 0<ρ w ∧ ρ w<j}+2*#{w | ρ w=j} ≤ o v+2 ∧ #{w | 0<ρ w ∧ ρ w≤j} ≤ o v) ∧
  (j<0 → #{w | j<ρ w ∧ ρ w<0}+2*#{w | ρ w=j} ≤ i v+2 ∧ #{w | j≤ρ w ∧ ρ w<0} ≤ i v)) →
  (¬ ∃ a b jp jm μ : ℕ, ∃ f : (Fin μ × Bool) ↪ L,
  (∀ t, ∃ w, D.Adj w (f (t,true)).val ∧ D.Adj (f (t,false)).val w) ∧
  (∀ w, #{l ∈ L | D.Adj w l} ≤ jp ∧ #{l ∈ L | D.Adj l w} ≤ jm) ∧
  2*(n-k) ≤ #{v | n ≤ i v+1+a ∧ n ≤ o v+1+b}+2 ∧
  ∀ F, F+μ < k → min #{l ∈ L | ∃ z, D.Adj z l} (jp*(2*(F+b+1-k)-1)) +
  min #{l ∈ L | ∃ z, D.Adj l z} (jm*(2*(F+a+1-k)-1)) ≤ F) → Embeds D G

lemma ne_of_adj_tourn {V : Type*} {G : Digraph V} (hG : G.IsTournament)
    {u v : V} (h : G.Adj u v) : u ≠ v :=
  fun heq => hG.1 u (heq ▸ h)

lemma not_adj_rev_tourn {V : Type*} {G : Digraph V} (hG : G.IsTournament)
    {u v : V} (h : G.Adj u v) : ¬ G.Adj v u :=
  (hG.2 u v (ne_of_adj_tourn hG h)).mp h

lemma adj_or_rev_tourn {V : Type*} {G : Digraph V} (hG : G.IsTournament)
    {u v : V} (hne : u ≠ v) : G.Adj u v ∨ G.Adj v u := by
  by_cases h : G.Adj u v
  · exact Or.inl h
  · exact Or.inr (not_not.mp ((hG.2 u v hne).not.mp h))

lemma leaf_nbr_not_leaf {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (hD : IsOrientedTree D) (hn : 3 ≤ Fintype.card W) (l p : W)
    (hl : #{z | D.Adj l z ∨ D.Adj z l} = 1) (hlp : D.Adj l p ∨ D.Adj p l) :
    #{z | D.Adj p z ∨ D.Adj z p} ≠ 1 := by
  classical
  obtain ⟨T, hT, hO⟩ := hD
  intro hp
  have hTadj : ∀ u v, T.Adj u v → (D.Adj u v ∨ D.Adj v u) := by
    intro u v h
    by_cases h' : D.Adj u v
    · exact Or.inl h'
    · exact Or.inr (not_not.mp ((hO.2 u v h).not.mp h'))
  have huniq : ∀ a b, #{z | D.Adj a z ∨ D.Adj z a} = 1 → (D.Adj a b ∨ D.Adj b a) →
      ∀ z, (D.Adj a z ∨ D.Adj z a) → z = b := by
    intro a b ha hab z hz
    obtain ⟨c, hc⟩ := card_eq_one.mp ha
    have h1 : z ∈ ({c} : Finset W) := hc ▸ mem_filter.mpr ⟨mem_univ _, hz⟩
    have h2 : b ∈ ({c} : Finset W) := hc ▸ mem_filter.mpr ⟨mem_univ _, hab⟩
    rw [mem_singleton] at h1 h2; rw [h1, h2]
  have hclosed : ∀ u v (w : T.Walk u v), (u = l ∨ u = p) → (v = l ∨ v = p) := by
    intro u v w
    induction w with
    | nil => exact id
    | @cons a b c h w ih =>
      intro hu; apply ih
      rcases hu with rfl | rfl
      · exact Or.inr (huniq a p hl hlp b (hTadj _ _ h))
      · exact Or.inl (huniq a l hp hlp.symm b (hTadj _ _ h))
  have hne : ((univ : Finset W) \ {l, p}).Nonempty := by
    rw [← card_pos]
    have := card_le_two (a := l) (b := p)
    have h3 := le_card_sdiff ({l, p} : Finset W) (univ : Finset W)
    rw [card_univ] at h3
    omega
  obtain ⟨w, hw⟩ := hne
  obtain ⟨wk⟩ := hT.connected.preconnected l w
  have := hclosed l w wk (Or.inl rfl)
  simp only [mem_sdiff, mem_univ, mem_insert, mem_singleton, true_and] at hw
  exact hw this


lemma dom_count {V : Type} [Fintype V] [DecidableEq V] {G : Digraph V} [DecidableRel G.Adj]
    (hG : G.IsTournament) (X : Finset V) (r : ℕ)
    (h : (∀ y ∈ X, #{u ∈ X | G.Adj u y} ≤ r) ∨ (∀ y ∈ X, #{u ∈ X | G.Adj y u} ≤ r)) :
    X.card ≤ 2 * r + 1 := by
  classical
  have htot : ∀ y ∈ X, #{u ∈ X | G.Adj u y} + #{u ∈ X | G.Adj y u} = X.card - 1 := by
    intro y hy
    have hdisj : Disjoint (X.filter (fun u => G.Adj u y)) (X.filter (fun u => G.Adj y u)) := by
      rw [Finset.disjoint_left]; intro u h1 h2
      exact not_adj_rev_tourn hG (mem_filter.mp h1).2 (mem_filter.mp h2).2
    have hun : X.filter (fun u => G.Adj u y) ∪ X.filter (fun u => G.Adj y u) = X.erase y := by
      ext u; simp only [mem_union, mem_filter, mem_erase]
      constructor
      · rintro (⟨hu, h⟩ | ⟨hu, h⟩)
        · exact ⟨ne_of_adj_tourn hG h, hu⟩
        · exact ⟨(ne_of_adj_tourn hG h).symm, hu⟩
      · rintro ⟨hne, hu⟩
        rcases adj_or_rev_tourn hG hne with h | h
        · exact Or.inl ⟨hu, h⟩
        · exact Or.inr ⟨hu, h⟩
    rw [← card_union_of_disjoint hdisj, hun, card_erase_of_mem hy]
  have hsum : ∑ y ∈ X, #{u ∈ X | G.Adj u y} = ∑ y ∈ X, #{u ∈ X | G.Adj y u} := by
    simp only [card_filter]; exact Finset.sum_comm
  have hS : ∑ y ∈ X, (#{u ∈ X | G.Adj u y} + #{u ∈ X | G.Adj y u}) = X.card * (X.card - 1) := by
    rw [sum_congr rfl htot, sum_const, smul_eq_mul]
  rw [sum_add_distrib] at hS
  have hle : ∑ y ∈ X, #{u ∈ X | G.Adj u y} ≤ X.card * r := by
    rcases h with h | h
    · calc _ ≤ ∑ _y ∈ X, r := sum_le_sum h
        _ = X.card * r := by rw [sum_const, smul_eq_mul]
    · rw [hsum]
      calc _ ≤ ∑ _y ∈ X, r := sum_le_sum h
        _ = X.card * r := by rw [sum_const, smul_eq_mul]
  rcases X.eq_empty_or_nonempty with rfl | hne
  · simp
  have hpos : 0 < X.card := card_pos.mpr hne
  have h2 : X.card * (X.card - 1) ≤ X.card * (2 * r) := by
    rw [← hsum] at hS
    have : X.card * (2 * r) = 2 * (X.card * r) := by ring
    rw [this]; omega
  have := Nat.le_of_mul_le_mul_left h2 hpos
  omega

lemma out_add_in {V : Type} [Fintype V] [DecidableEq V] {G : Digraph V} [DecidableRel G.Adj]
    (hG : G.IsTournament) (x : V) :
    #{u | G.Adj x u} + #{u | G.Adj u x} = Fintype.card V - 1 := by
  classical
  have hdisj : Disjoint ({u | G.Adj x u} : Finset V) ({u | G.Adj u x} : Finset V) := by
    rw [Finset.disjoint_left]; intro u h1 h2
    simp only [mem_filter, mem_univ, true_and] at h1 h2
    exact not_adj_rev_tourn hG h1 h2
  have hun : ({u | G.Adj x u} : Finset V) ∪ ({u | G.Adj u x} : Finset V) = univ.erase x := by
    ext u; simp only [mem_union, mem_filter, mem_univ, true_and, mem_erase, and_true]
    constructor
    · rintro (h | h)
      · exact (ne_of_adj_tourn hG h).symm
      · exact ne_of_adj_tourn hG h
    · intro hne; exact adj_or_rev_tourn hG (Ne.symm hne)
  rw [← card_union_of_disjoint hdisj, hun, card_erase_of_mem (mem_univ _), card_univ]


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

/-- Each vertex-disjoint pair with an endpoint outside a set charges one distinct omission. -/
theorem disjoint_pairs_force_omissions {X : Type*} [Fintype X] [DecidableEq X]
    (S : Finset X) {m : ℕ} (pair : (Fin m × Bool) ↪ X)
    (missing : ∀ i, ¬ (pair (i,true) ∈ S ∧ pair (i,false) ∈ S)) :
    S.card + m ≤ Fintype.card X := by
  classical
  let chooseSide (i : Fin m) : Bool := decide (pair (i,true) ∉ S)
  have outside (i : Fin m) : pair (i,chooseSide i) ∉ S := by
    by_cases h : pair (i,true) ∉ S
    · simpa [chooseSide,h] using h
    · have ht : pair (i,true) ∈ S := not_not.mp h
      simpa [chooseSide,ht] using fun hf => missing i ⟨ht,hf⟩
  let f (i : Fin m) : ↥(Sᶜ) := ⟨_,mem_compl.mpr (outside i)⟩
  have hinj : Function.Injective f := fun i j h =>
    congrArg Prod.fst (pair.injective (congrArg Subtype.val h))
  have bound := Fintype.card_le_of_injective f hinj
  rw [Fintype.card_fin, Fintype.card_coe] at bound
  have total := card_compl_add_card S
  omega

theorem paired_core_embed {n : ℕ}
    (ih : ∀ m, 2 ≤ m → m < n →
      ∀ {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj],
        Fintype.card W = m → IsOrientedTree D →
        ∀ {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj],
          Fintype.card V = 2 * m - 2 → G.IsTournament → Embeds D G)
    {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj]
    (hW : Fintype.card W = n) (hD : IsOrientedTree D)
    {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj]
    (hV : Fintype.card V = 2 * n - 2) (hG : G.IsTournament)
    (L : Finset W) (hL : ∀ w, w ∈ L ↔ #{z | D.Adj w z ∨ D.Adj z w} = 1)
    (hk1 : 1 ≤ L.card) (hk2 : L.card + 2 ≤ n)
    (a b jp jm μ : ℕ) (Lo : Finset V) (hLo : 2 * (n - L.card) ≤ Lo.card + 2)
    (hmemLo : ∀ v ∈ Lo, n ≤ #{u | G.Adj u v} + 1 + a)
    (hb : ∀ v ∈ Lo, n ≤ #{u | G.Adj v u} + 1 + b)
    (hj : ∀ w, #{l ∈ L | D.Adj w l} ≤ jp ∧ #{l ∈ L | D.Adj l w} ≤ jm)
    (pair : (Fin μ × Bool) ↪ L)
    (opposite : ∀ i, ∃ w : W,
      D.Adj w (pair (i,true)).val ∧ D.Adj (pair (i,false)).val w)
    (hF : ∀ F, F + μ < L.card → min #{l ∈ L | ∃ z, D.Adj z l} (jp * (2 * (F + b + 1 - L.card) - 1)) +
      min #{l ∈ L | ∃ z, D.Adj l z} (jm * (2 * (F + a + 1 - L.card) - 1)) ≤ F) :
    Embeds D G := by
  classical
  have hleaf : ∀ l ∈ L, ∃ p, (D.Adj l p ∨ D.Adj p l) ∧ p ∉ L ∧
      ∀ z, (D.Adj l z ∨ D.Adj z l) → z = p := by
    intro l hl
    have hl' := (hL l).mp hl
    obtain ⟨a, ha⟩ := card_eq_one.mp hl'
    have hamem : a ∈ ({z | D.Adj l z ∨ D.Adj z l} : Finset W) := by rw [ha]; exact mem_singleton_self a
    have hadj : D.Adj l a ∨ D.Adj a l := (mem_filter.mp hamem).2
    refine ⟨a, hadj, fun haL => leaf_nbr_not_leaf D hD (by omega) l a hl' hadj ((hL a).mp haL), ?_⟩
    intro z hz
    have : z ∈ ({z | D.Adj l z ∨ D.Adj z l} : Finset W) := mem_filter.mpr ⟨mem_univ _, hz⟩
    rw [ha, mem_singleton] at this; exact this
  choose! par hpar using hleaf
  obtain ⟨T, hT, hO⟩ := id hD
  have hnotboth : ∀ u v, D.Adj u v → ¬ D.Adj v u := fun u v h => (hO.2 u v (hO.1 u v h)).mp h
  obtain ⟨A, hAdef⟩ : ∃ A : Finset W, A = Lᶜ := ⟨_, rfl⟩
  have hmemA : ∀ w, w ∈ A ↔ w ∉ L := by intro w; rw [hAdef, mem_compl]
  have hAL : A.card + L.card = n := by
    rw [hAdef, card_compl, hW]; have := card_le_univ L; rw [hW] at this; omega
  obtain ⟨f0, hf0⟩ := embeds_induced_forest_of_ih ih hD (A := A) (by omega) (by omega) hG
    (U := Lo) (by omega) (by omega)
  let f : A → V := fun a => (f0 a).1
  have hfinj : Function.Injective f := fun a b h => hf0 (Subtype.ext h)
  have hfLo : ∀ a, f a ∈ Lo := fun a => (f0 a).2
  have fadj : ∀ a b : A, D.Adj a.1 b.1 → G.Adj (f a) (f b) := fun a b h => f0.map_adj' h
  obtain ⟨P, hPdef⟩ : ∃ P : Finset V, P = univ.filter (fun y => ∀ a : A, f a ≠ y) := ⟨_, rfl⟩
  obtain ⟨Im, hImdef⟩ : ∃ Im : Finset V, Im = univ.image (fun a : A => f a) := ⟨_, rfl⟩
  have hImc : Im.card = A.card := by
    rw [hImdef, card_image_of_injective _ hfinj, card_univ, Fintype.card_coe]
  have hmemIm : ∀ a : A, f a ∈ Im := fun a => by rw [hImdef]; exact mem_image.mpr ⟨a, mem_univ _, rfl⟩
  have hmemP : ∀ y, y ∈ P ↔ ∀ a : A, f a ≠ y := by intro y; rw [hPdef]; simp
  have hcover_out : ∀ a : A, ({y | G.Adj (f a) y} : Finset V) ⊆
      P.filter (fun y => G.Adj (f a) y) ∪ Im.erase (f a) := by
    intro a y hy
    simp only [mem_filter, mem_univ, true_and] at hy
    by_cases hP : ∀ b : A, f b ≠ y
    · exact mem_union_left _ (mem_filter.mpr ⟨(hmemP y).mpr hP, hy⟩)
    · push Not at hP; obtain ⟨b, hb'⟩ := hP
      refine mem_union_right _ (mem_erase.mpr ⟨?_, ?_⟩)
      · intro e; rw [e] at hy; exact hG.1 _ hy
      · rw [← hb']; exact hmemIm b
  have hcover_in : ∀ a : A, ({y | G.Adj y (f a)} : Finset V) ⊆
      P.filter (fun y => G.Adj y (f a)) ∪ Im.erase (f a) := by
    intro a y hy
    simp only [mem_filter, mem_univ, true_and] at hy
    by_cases hP : ∀ b : A, f b ≠ y
    · exact mem_union_left _ (mem_filter.mpr ⟨(hmemP y).mpr hP, hy⟩)
    · push Not at hP; obtain ⟨b, hb'⟩ := hP
      refine mem_union_right _ (mem_erase.mpr ⟨?_, ?_⟩)
      · intro e; rw [e] at hy; exact hG.1 _ hy
      · rw [← hb']; exact hmemIm b
  have hbound_out : ∀ a : A, #{y | G.Adj (f a) y} ≤ (P.filter (fun y => G.Adj (f a) y)).card + (A.card - 1) := by
    intro a
    have h1 := card_le_card (hcover_out a)
    have h2 := card_union_le (P.filter (fun y => G.Adj (f a) y)) (Im.erase (f a))
    rw [card_erase_of_mem (hmemIm a), hImc] at h2
    omega
  have hbound_in : ∀ a : A, #{y | G.Adj y (f a)} ≤ (P.filter (fun y => G.Adj y (f a))).card + (A.card - 1) := by
    intro a
    have h1 := card_le_card (hcover_in a)
    have h2 := card_union_le (P.filter (fun y => G.Adj y (f a))) (Im.erase (f a))
    rw [card_erase_of_mem (hmemIm a), hImc] at h2
    omega
  have hsplit_out : ∀ a : A, #{y | G.Adj (f a) y} ≤
      (P.filter (fun y => G.Adj (f a) y)).card + (Im.filter (fun y => G.Adj (f a) y)).card := by
    intro a
    have hsub : ({y | G.Adj (f a) y} : Finset V) ⊆
        P.filter (fun y => G.Adj (f a) y) ∪ Im.filter (fun y => G.Adj (f a) y) := by
      intro y hy
      simp only [mem_filter, mem_univ, true_and] at hy
      by_cases hP : ∀ b : A, f b ≠ y
      · exact mem_union_left _ (mem_filter.mpr ⟨(hmemP y).mpr hP, hy⟩)
      · push Not at hP; obtain ⟨b, hb'⟩ := hP
        exact mem_union_right _ (mem_filter.mpr ⟨hb' ▸ hmemIm b, hy⟩)
    exact (card_le_card hsub).trans (card_union_le _ _)
  have hsplit_in : ∀ a : A, #{y | G.Adj y (f a)} ≤
      (P.filter (fun y => G.Adj y (f a))).card + (Im.filter (fun y => G.Adj y (f a))).card := by
    intro a
    have hsub : ({y | G.Adj y (f a)} : Finset V) ⊆
        P.filter (fun y => G.Adj y (f a)) ∪ Im.filter (fun y => G.Adj y (f a)) := by
      intro y hy
      simp only [mem_filter, mem_univ, true_and] at hy
      by_cases hP : ∀ b : A, f b ≠ y
      · exact mem_union_left _ (mem_filter.mpr ⟨(hmemP y).mpr hP, hy⟩)
      · push Not at hP; obtain ⟨b, hb'⟩ := hP
        exact mem_union_right _ (mem_filter.mpr ⟨hb' ▸ hmemIm b, hy⟩)
    exact (card_le_card hsub).trans (card_union_le _ _)
  have hImtot : ∀ a : A, (Im.filter (fun y => G.Adj (f a) y)).card +
      (Im.filter (fun y => G.Adj y (f a))).card + 1 = A.card := by
    intro a
    have hdisj : Disjoint (Im.filter (fun y => G.Adj (f a) y)) (Im.filter (fun y => G.Adj y (f a))) := by
      rw [Finset.disjoint_left]; intro u h1 h2
      exact not_adj_rev_tourn hG (mem_filter.mp h1).2 (mem_filter.mp h2).2
    have hun : Im.filter (fun y => G.Adj (f a) y) ∪ Im.filter (fun y => G.Adj y (f a)) =
        Im.erase (f a) := by
      ext u; simp only [mem_union, mem_filter, mem_erase]
      constructor
      · rintro (⟨hu, h⟩ | ⟨hu, h⟩)
        · exact ⟨(ne_of_adj_tourn hG h).symm, hu⟩
        · exact ⟨ne_of_adj_tourn hG h, hu⟩
      · rintro ⟨hne, hu⟩
        rcases adj_or_rev_tourn hG (Ne.symm hne) with h | h
        · exact Or.inl ⟨hu, h⟩
        · exact Or.inr ⟨hu, h⟩
    rw [← card_union_of_disjoint hdisj, hun, card_erase_of_mem (hmemIm a), hImc]
    omega
  have hsplitk : #{l ∈ L | ∃ z, D.Adj z l} + #{l ∈ L | ∃ z, D.Adj l z} = L.card := by
    have e := card_filter_add_card_filter_not (s := L) (fun l => ∃ z, D.Adj z l)
    have : L.filter (fun l => ¬ ∃ z, D.Adj z l) = L.filter (fun l => ∃ z, D.Adj l z) := by
      apply filter_congr; intro l hl
      constructor
      · intro h
        rcases (hpar l hl).1 with h1 | h1
        · exact ⟨_, h1⟩
        · exact absurd ⟨_, h1⟩ h
      · rintro ⟨z, hz⟩ ⟨z', hz'⟩
        have e1 := (hpar l hl).2.2 z (Or.inl hz)
        have e2 := (hpar l hl).2.2 z' (Or.inr hz')
        rw [e1] at hz; rw [e2] at hz'
        exact hnotboth _ _ hz hz'
    rw [this] at e; exact e
  have hparA : ∀ l : L, par l.1 ∈ A := fun l => (hmemA _).mpr (hpar l.1 l.2).2.1
  let pa : L → A := fun l => ⟨par l.1, hparA l⟩
  let t : L → Finset V := fun l => if D.Adj (par l.1) l.1 then P.filter (fun y => G.Adj (f (pa l)) y)
    else P.filter (fun y => G.Adj y (f (pa l)))
  have hcardsub : ∀ (s : Finset L) (p : W → Prop) [DecidablePred p], (∀ l ∈ s, p l.1) →
      s.card ≤ (L.filter p).card := by
    intro s p _ hp
    have := card_le_card (show s.map (Function.Embedding.subtype _) ⊆ L.filter p from by
      intro w hw
      obtain ⟨l, hl, rfl⟩ := mem_map.mp hw
      exact mem_filter.mpr ⟨l.2, hp l hl⟩)
    rwa [card_map] at this
  have hPc : P.card + A.card = 2 * n - 2 := by
    have e := card_filter_add_card_filter_not (s := (univ : Finset V)) (fun y => ∀ a : A, f a ≠ y)
    have e2 : (univ : Finset V).filter (fun y => ¬ ∀ a : A, f a ≠ y) = Im := by
      ext y; simp only [mem_filter, mem_univ, true_and, hImdef, mem_image]; push Not
      exact ⟨fun ⟨a, h⟩ => ⟨a, h⟩, fun ⟨a, h⟩ => ⟨a, h⟩⟩
    rw [e2, hImc, ← hPdef, card_univ, hV] at e; omega
  obtain ⟨g, hg_inj, hg_mem⟩ := (Finset.all_card_le_biUnion_card_iff_exists_injective t).mp (by
    intro s
    rcases s.eq_empty_or_nonempty with rfl | ⟨l, hl⟩
    · simp
    have hsL : s.card ≤ L.card := by have := card_le_univ s; rwa [Fintype.card_coe] at this
    by_contra hlt
    push Not at hlt
    obtain ⟨NF, hNF⟩ : ∃ NF, NF = (s.biUnion t).card := ⟨_, rfl⟩
    rw [← hNF] at hlt
    -- a parent with an out-leaf and an in-leaf in s sees every free vertex
    have hnomix : ∀ l1 ∈ s, ∀ l2 ∈ s, D.Adj (par l1.1) l1.1 → ¬ D.Adj (par l2.1) l2.1 →
        par l1.1 ≠ par l2.1 := by
      intro l1 hl1 l2 hl2 ho hi he
      have hpa : pa l1 = pa l2 := Subtype.ext he
      have h1 := card_le_card (subset_biUnion_of_mem t hl1)
      have h2 := card_le_card (subset_biUnion_of_mem t hl2)
      have ht1 : t l1 = P.filter (fun y => G.Adj (f (pa l1)) y) := if_pos ho
      have ht2 : t l2 = P.filter (fun y => G.Adj y (f (pa l2))) := if_neg hi
      have hsub : P ⊆ t l1 ∪ t l2 := by
        intro y hy
        rw [ht1, ht2, hpa, mem_union, mem_filter, mem_filter]
        have hne : f (pa l2) ≠ y := (hmemP y).mp hy (pa l2)
        rcases adj_or_rev_tourn hG hne with h | h
        · exact Or.inl ⟨hy, h⟩
        · exact Or.inr ⟨hy, h⟩
      have hu : t l1 ∪ t l2 ⊆ s.biUnion t := union_subset (subset_biUnion_of_mem t hl1)
        (subset_biUnion_of_mem t hl2)
      have := card_le_card (hsub.trans hu)
      rw [← hNF] at this
      omega
    have hsμ : s.card + μ ≤ L.card := by
      have missing (i : Fin μ) : ¬ (pair (i,true) ∈ s ∧ pair (i,false) ∈ s) := by
        obtain ⟨w,hout,hin⟩ := opposite i
        let l₁ := pair (i,true)
        let l₂ := pair (i,false)
        have p₁ : par l₁.val = w := ((hpar _ l₁.property).2.2 w (Or.inr hout)).symm
        have p₂ : par l₂.val = w := ((hpar _ l₂.property).2.2 w (Or.inl hin)).symm
        intro ⟨h₁,h₂⟩
        exact hnomix l₁ h₁ l₂ h₂ (p₁.symm ▸ hout) (p₂.symm ▸ hnotboth _ _ hin)
          (p₁.trans p₂.symm)
      simpa only [Fintype.card_coe] using disjoint_pairs_force_omissions s pair missing
    obtain ⟨so, hso⟩ : ∃ so : Finset L, so = s.filter (fun l => D.Adj (par l.1) l.1) := ⟨_, rfl⟩
    obtain ⟨si, hsi⟩ : ∃ si : Finset L, si = s.filter (fun l => ¬ D.Adj (par l.1) l.1) := ⟨_, rfl⟩
    have hsosi : so.card + si.card = s.card := by
      rw [hso, hsi]; exact card_filter_add_card_filter_not _
    obtain ⟨Ps, hPs⟩ : ∃ Ps : Finset V, Ps = so.image (fun l => f (pa l)) := ⟨_, rfl⟩
    obtain ⟨Qs, hQs⟩ : ∃ Qs : Finset V, Qs = si.image (fun l => f (pa l)) := ⟨_, rfl⟩
    have hPsIm : Ps ⊆ Im := by
      rw [hPs]; intro y hy; obtain ⟨l, -, rfl⟩ := mem_image.mp hy; exact hmemIm _
    have hQsIm : Qs ⊆ Im := by
      rw [hQs]; intro y hy; obtain ⟨l, -, rfl⟩ := mem_image.mp hy; exact hmemIm _
    have hPin : ∀ y ∈ Ps, #{u ∈ Ps | G.Adj u y} + L.card ≤ NF + b := by
      intro y hy
      rw [hPs] at hy
      obtain ⟨l1, hl1, rfl⟩ := mem_image.mp hy
      rw [hso, mem_filter] at hl1
      have ht : t l1 = P.filter (fun y => G.Adj (f (pa l1)) y) := if_pos hl1.2
      have h1 := card_le_card (subset_biUnion_of_mem t hl1.1)
      rw [ht, ← hNF] at h1
      have h2 := hsplit_out (pa l1)
      have h3 := hImtot (pa l1)
      have h4 : #{u ∈ Ps | G.Adj u (f (pa l1))} ≤ (Im.filter (fun u => G.Adj u (f (pa l1)))).card :=
        card_le_card (filter_subset_filter _ hPsIm)
      have h5 := hb _ (hfLo (pa l1))
      omega
    have hQout : ∀ y ∈ Qs, #{u ∈ Qs | G.Adj y u} + L.card ≤ NF + a := by
      intro y hy
      rw [hQs] at hy
      obtain ⟨l1, hl1, rfl⟩ := mem_image.mp hy
      rw [hsi, mem_filter] at hl1
      have ht : t l1 = P.filter (fun y => G.Adj y (f (pa l1))) := if_neg hl1.2
      have h1 := card_le_card (subset_biUnion_of_mem t hl1.1)
      rw [ht, ← hNF] at h1
      have h2 := hsplit_in (pa l1)
      have h3 := hImtot (pa l1)
      have h4 : #{u ∈ Qs | G.Adj (f (pa l1)) u} ≤ (Im.filter (fun u => G.Adj (f (pa l1)) u)).card :=
        card_le_card (filter_subset_filter _ hQsIm)
      have h5 := hmemLo _ (hfLo (pa l1))
      omega
    have hsoJ : so.card ≤ jp * Ps.card := by
      rw [hPs]
      apply card_le_mul_card_image
      intro y hy
      obtain ⟨l1, -, rfl⟩ := mem_image.mp hy
      calc #{x ∈ so | f (pa x) = f (pa l1)} ≤ #{l ∈ L | D.Adj (par l1.1) l} :=
            hcardsub _ _ (fun l hl => by
              rw [mem_filter] at hl
              obtain ⟨hlso, heq⟩ := hl
              have hpaeq : par l.1 = par l1.1 := congrArg Subtype.val (hfinj heq)
              rw [hso, mem_filter] at hlso
              rw [← hpaeq]; exact hlso.2)
        _ ≤ jp := (hj _).1
    have hsiJ : si.card ≤ jm * Qs.card := by
      rw [hQs]
      apply card_le_mul_card_image
      intro y hy
      obtain ⟨l1, -, rfl⟩ := mem_image.mp hy
      calc #{x ∈ si | f (pa x) = f (pa l1)} ≤ #{l ∈ L | D.Adj l (par l1.1)} :=
            hcardsub _ _ (fun l hl => by
              rw [mem_filter] at hl
              obtain ⟨hlsi, heq⟩ := hl
              have hpaeq : par l.1 = par l1.1 := congrArg Subtype.val (hfinj heq)
              rw [hsi, mem_filter] at hlsi
              rw [← hpaeq]; exact (hpar l.1 l.2).1.resolve_right hlsi.2)
        _ ≤ jm := (hj _).2
    have hso2 : so.card ≤ #{l ∈ L | ∃ z, D.Adj z l} :=
      hcardsub so _ (fun l hl => by rw [hso, mem_filter] at hl; exact ⟨_, hl.2⟩)
    have hsi2 : si.card ≤ #{l ∈ L | ∃ z, D.Adj l z} :=
      hcardsub si _ (fun l hl => by
        rw [hsi, mem_filter] at hl; exact ⟨_, (hpar l.1 l.2).1.resolve_right hl.2⟩)
    have hA : so.card ≤ min #{l ∈ L | ∃ z, D.Adj z l} (jp * (2 * (NF + b + 1 - L.card) - 1)) := by
      rcases so.eq_empty_or_nonempty with h | ⟨l1, hl1⟩
      · rw [h, card_empty]; exact Nat.zero_le _
      · have hy : f (pa l1) ∈ Ps := by rw [hPs]; exact mem_image_of_mem _ hl1
        have h0 := hPin _ hy
        have hd := dom_count hG Ps (NF + b - L.card) (Or.inl fun y hy => by have := hPin y hy; omega)
        refine le_min hso2 (hsoJ.trans (Nat.mul_le_mul_left jp ?_))
        omega
    have hB : si.card ≤ min #{l ∈ L | ∃ z, D.Adj l z} (jm * (2 * (NF + a + 1 - L.card) - 1)) := by
      rcases si.eq_empty_or_nonempty with h | ⟨l1, hl1⟩
      · rw [h, card_empty]; exact Nat.zero_le _
      · have hy : f (pa l1) ∈ Qs := by rw [hQs]; exact mem_image_of_mem _ hl1
        have h0 := hQout _ hy
        have hd := dom_count hG Qs (NF + a - L.card) (Or.inr fun y hy => by have := hQout y hy; omega)
        refine le_min hsi2 (hsiJ.trans (Nat.mul_le_mul_left jm ?_))
        omega
    have := hF NF (by omega)
    omega)
  have hgP : ∀ l, g l ∈ P := by
    intro l; have := hg_mem l
    by_cases ho : D.Adj (par l.1) l.1
    · have ht : t l = P.filter (fun y => G.Adj (f (pa l)) y) := if_pos ho
      rw [ht] at this; exact (mem_filter.mp this).1
    · have ht : t l = P.filter (fun y => G.Adj y (f (pa l))) := if_neg ho
      rw [ht] at this; exact (mem_filter.mp this).1
  have hgadj : ∀ l : L, (D.Adj (par l.1) l.1 → G.Adj (f (pa l)) (g l)) ∧
      (¬ D.Adj (par l.1) l.1 → G.Adj (g l) (f (pa l))) := by
    intro l
    have := hg_mem l
    by_cases ho : D.Adj (par l.1) l.1
    · have ht : t l = P.filter (fun y => G.Adj (f (pa l)) y) := if_pos ho
      rw [ht] at this
      exact ⟨fun _ => (mem_filter.mp this).2, fun h => absurd ho h⟩
    · have ht : t l = P.filter (fun y => G.Adj y (f (pa l))) := if_neg ho
      rw [ht] at this
      exact ⟨fun h => absurd h ho, fun _ => (mem_filter.mp this).2⟩
  let F : W → V := fun w => if hw : w ∈ L then g ⟨w, hw⟩ else f ⟨w, (hmemA w).mpr hw⟩
  refine ⟨⟨F, fun {u v} huv => ?_⟩, fun u v huv => ?_⟩
  · by_cases hu : u ∈ L
    · have hv : v = par u := (hpar u hu).2.2 v (Or.inl huv)
      have hvL : v ∉ L := hv ▸ (hpar u hu).2.1
      have hno : ¬ D.Adj (par u) u := by rw [← hv]; exact hnotboth u v huv
      have hpa : (⟨v, (hmemA v).mpr hvL⟩ : A) = pa ⟨u, hu⟩ := Subtype.ext hv
      simp only [F, hu, hvL, dif_pos, dif_neg, not_false_eq_true]
      rw [hpa]
      exact (hgadj ⟨u, hu⟩).2 hno
    · by_cases hv : v ∈ L
      · have hu' : u = par v := (hpar v hv).2.2 u (Or.inr huv)
        have hyes : D.Adj (par v) v := by rw [← hu']; exact huv
        have hpa : (⟨u, (hmemA u).mpr hu⟩ : A) = pa ⟨v, hv⟩ := Subtype.ext hu'
        simp only [F, hu, hv, dif_pos, dif_neg, not_false_eq_true]
        rw [hpa]
        exact (hgadj ⟨v, hv⟩).1 hyes
      · simp only [F, hu, hv, dif_neg, not_false_eq_true]
        exact fadj ⟨u, (hmemA u).mpr hu⟩ ⟨v, (hmemA v).mpr hv⟩ huv
  · change F u = F v at huv
    by_cases hu : u ∈ L <;> by_cases hv : v ∈ L
    · simp only [F, hu, hv, dif_pos] at huv
      exact congrArg Subtype.val (hg_inj huv)
    · exfalso; simp only [F, hu, hv, dif_pos, dif_neg, not_false_eq_true] at huv
      exact (hmemP _).mp (hgP ⟨u, hu⟩) ⟨v, (hmemA v).mpr hv⟩ huv.symm
    · exfalso; simp only [F, hu, hv, dif_pos, dif_neg, not_false_eq_true] at huv
      exact (hmemP _).mp (hgP ⟨v, hv⟩) ⟨u, (hmemA u).mpr hu⟩ huv
    · simp only [F, hu, hv, dif_neg, not_false_eq_true] at huv
      exact congrArg Subtype.val (hfinj huv)

private theorem high_case (few : H1) (many : H2) :
    ∀ (n : ℕ), 10 ≤ n →
    (∀ m, 2 ≤ m → m < n →
      ∀ {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj],
        Fintype.card W = m → IsOrientedTree D →
        ∀ {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj],
          Fintype.card V = 2 * m - 2 → G.IsTournament → Embeds D G) →
    ∀ {W : Type} [Fintype W] [DecidableEq W] (D : Digraph W) [DecidableRel D.Adj],
      Fintype.card W = n → IsOrientedTree D →
      (¬ ∃ (u : Fin 4 → W), Function.Injective u ∧
        (∀ i : Fin 4, i.val ≠ 0 → ∃ j : Fin 4, j.val < i.val ∧ (D.Adj (u j) (u i) ∨ D.Adj (u i) (u j))) ∧
        ∃ A : Finset W, (∀ i : Fin 4, u i ∉ A) ∧
          (∀ x ∈ A, #{z | D.Adj z x} = 1) ∧
          (∀ y : W, (∀ i : Fin 4, y ≠ u i) → y ∉ A → #{z | D.Adj y z} = 1) ∧
          (∀ x ∈ A, ∀ y : W, (∀ i : Fin 4, y ≠ u i) → y ∉ A → ¬ D.Adj x y ∧ ¬ D.Adj y x)) →
      4 < #{w | #{z | D.Adj w z ∨ D.Adj z w} = 1} →
      n + 4 ≤ 3 * #{w | #{z | D.Adj w z ∨ D.Adj z w} = 1} →
      5 ≤ n - #{w | #{z | D.Adj w z ∨ D.Adj z w} = 1} →
      ∀ {V : Type} [Fintype V] [DecidableEq V] (G : Digraph V) [DecidableRel G.Adj],
        Fintype.card V = 2 * n - 2 → G.IsTournament →
        (∀ S : Finset V, S.card ≤ 1 → ∀ V1 : Finset V, Disjoint S V1 → V1.Nonempty →
          (S ∪ V1) ≠ Finset.univ → ∃ u ∈ V1, ∃ v, v ∉ S ∧ v ∉ V1 ∧ G.Adj v u) →
        (∃ v : V, #{u | G.Adj v u} ≠ n - 1 ∧ #{u | G.Adj v u} ≠ n - 2) →
        (¬ ∃ t : W, ∃ v : V, ∃ ρ : W → ℤ, (∀ w, ρ w = 0 ↔ w = t) ∧
          (∀ x y, D.Adj x y → (x = t → 0 < ρ y) ∧ (y = t → ρ x < 0) ∧ (x ≠ t → y ≠ t → ρ x = ρ y)) ∧
          ∀ i : ℤ, (0 < i → #{w | 0 < ρ w ∧ ρ w < i} + 2 * #{w | ρ w = i} ≤ #{u | G.Adj v u} + 2 ∧
          #{w | 0 < ρ w ∧ ρ w ≤ i} ≤ #{u | G.Adj v u}) ∧
          (i < 0 → #{w | i < ρ w ∧ ρ w < 0} + 2 * #{w | ρ w = i} ≤ #{u | G.Adj u v} + 2 ∧
          #{w | i ≤ ρ w ∧ ρ w < 0} ≤ #{u | G.Adj u v})) →
        (∃ x : V, n + 1 < #{u | G.Adj x u}) →
        Embeds D G := by
  classical
  intro n hn ih W _ _ D _ hW hD hheart hk h3 hcore V _ _ G _ hV hG hc _ hsplit high
  let L : Finset W := {w | #{z | D.Adj w z ∨ D.Adj z w} = 1}
  have hL : ∀ w : W, w ∈ L ↔ #{z | D.Adj w z ∨ D.Adj z w} = 1 := by simp [L]
  change 4 < L.card at hk
  change n+4 ≤ 3*L.card at h3
  change 5 ≤ n-L.card at hcore
  by_contra fail
  apply fail
  by_cases small : L.card ≤ 6
  · apply few n hn ih D G hW hD hV hG ⟨hk,small⟩ h3 hcore hheart
      (fun S P hs => hc S hs P) high hsplit
    rintro ⟨a,b,jp,jm,μ,pair,hop,hj,hsize,hF⟩
    exact fail (paired_core_embed ih D hW hD G hV hG L hL (by omega) (by omega)
      a b jp jm μ _ hsize (fun v hv => (mem_filter.mp hv).2.1)
      (fun v hv => (mem_filter.mp hv).2.2) hj pair hop hF)
  · apply many n hn ih D G hW hD hV hG (show 7 ≤ L.card by omega) h3 hcore hheart
      (fun S P hs => hc S hs P) high hsplit
    rintro ⟨a,b,jp,jm,μ,pair,hop,hj,hsize,hF⟩
    exact fail (paired_core_embed ih D hW hD G hV hG L hL (by omega) (by omega)
      a b jp jm μ _ hsize (fun v hv => (mem_filter.mp hv).2.1)
      (fun v hv => (mem_filter.mp hv).2.2) hj pair hop hF)

theorem main : H1 → H2 → OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1.H2 := by
  classical
  intro few many n hn ih W _ _ D _ hW hD hheart hk h3 hcore V _ _ G _ hV hG hc hnr hsplit hext
  obtain ⟨x, hlow | hhigh⟩ := hext
  · let D' : Digraph W := ⟨fun x y => D.Adj y x⟩
    let G' : Digraph V := ⟨fun x y => G.Adj y x⟩
    letI : DecidableRel D'.Adj := fun u v => inferInstanceAs (Decidable (D.Adj v u))
    letI : DecidableRel G'.Adj := fun u v => inferInstanceAs (Decidable (G.Adj v u))
    obtain ⟨T,hT,hO⟩ := hD
    have ht : IsOrientedTree D' :=
      ⟨T,hT,fun u v h => (hO.1 v u h).symm,fun u v h => hO.2 v u h.symm⟩
    have hg : G'.IsTournament := ⟨hG.1,fun u v h => hG.2 v u h.symm⟩
    have hd := out_add_in hG x
    rw [hV] at hd
    have hh : n+1 < (univ.filter (G'.Adj x)).card := by
      change n+1 < (univ.filter (fun v => G.Adj v x)).card
      omega
    have nr : ∃ v : V, (univ.filter (G'.Adj v)).card ≠ n-1 ∧
        (univ.filter (G'.Adj v)).card ≠ n-2 := by refine ⟨x,?_,?_⟩ <;> omega
    apply embeds_rev
    by_contra fail
    apply fail
    refine high_case few many n hn ih D' hW ht ?_ ?_ ?_ ?_ G' hV hg
      (robust_cut_reverse G 1 hc) nr ?_ ⟨x,hh⟩
    · rintro ⟨u,hinj,horder,A,hoff,hin,hout,hab⟩
      apply hheart
      let B := univ.filter (fun y : W => (∀ j, y ≠ u j) ∧ y ∉ A)
      have memB (y : W) : y ∈ B ↔ (∀ j, y ≠ u j) ∧ y ∉ A := by simp [B]
      refine ⟨u,hinj,?_,B,?_,?_,?_,?_⟩
      · intro j hj
        obtain ⟨l,hl,h⟩ := horder j hj
        exact ⟨l,hl,h.symm⟩
      · intro j hj
        exact ((memB _).mp hj).1 j rfl
      · intro y hy
        exact hout y ((memB _).mp hy).1 ((memB _).mp hy).2
      · intro y hy hyB
        have hyA : y ∈ A := by by_contra ha; exact hyB ((memB y).mpr ⟨hy,ha⟩)
        exact hin y hyA
      · intro x hx y hy hyB
        have hyA : y ∈ A := by by_contra ha; exact hyB ((memB y).mpr ⟨hy,ha⟩)
        exact hab y hyA x ((memB _).mp hx).1 ((memB _).mp hx).2
    · simpa only [D',or_comm] using hk
    · simpa only [D',or_comm] using h3
    · simpa only [D',or_comm] using hcore
    · rintro ⟨t,v,ρ,hz,he,hd⟩
      exact fail (OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1.embeds_of_split
        ih hW ht hg t v ρ hz he hd)
  · exact high_case few many n hn ih D hW hD hheart hk h3 hcore G hV hG hc hnr hsplit ⟨x,hhigh⟩

end OMA.R_SumnerUniversalTournamentConjecture_sumner_conjecture_R4_H2_R1_H2_R3
