import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Linarith

/-!
An abstract form of mixed-vertex descent. The combinatorial assumptions are
an empty-prefix obstruction, the existence of traces from smaller placements,
the quota for a sink and the branch data at the next vertex. We do not
formalize the graph-theoretic construction of these data here.
-/
namespace Descent

/-- Nonempty outgoing prefixes of a placement with j leaves withheld.
At the end the lower test succeeds. Whenever it succeeds, the obstruction
forces the upper test to fail. The parameters T and G bound the suffix
quotas and the increases in used predecessors after the first branch. -/
def Trace (N d A z j first T G : ℤ) : Prop :=
  ∃ (k : ℕ) (w t : ℕ → ℤ),
    1 ≤ k ∧ w 1 ≤ first ∧ d-j+t k ≤ z+w k ∧
    (∀ i : ℕ, 1 ≤ i → i < k → t i ≤ T ∧ w (i+1) ≤ w i + G) ∧
    (∀ i : ℕ, 1 ≤ i → i ≤ k → d-j+t i ≤ z+w i → N+d-A ≤ z+w i)

theorem force_first {N d A z j first T G : ℤ}
    (tr : Trace N d A z j first T G) (small : T+G ≤ N-A+j) :
    N+d-A ≤ z+first := by
  obtain ⟨k,w,t,hk,h1,hend,step,block⟩ := tr
  have back : ∀ r : ℕ, r+1 ≤ k → d-j+t (r+1) ≤ z+w (r+1) →
      N+d-A ≤ z+w 1 := by
    intro r
    induction r with
    | zero => exact block 1 (by omega)
    | succ r ih =>
      intro hr hl
      have hi := block (r+1+1) (by omega) hr hl
      obtain ⟨ht,hw⟩ := step (r+1) (by omega) (by omega)
      apply ih (by omega)
      omega
  have hh := back (k-1) (by omega) (by rw [Nat.sub_add_cancel hk]; exact hend)
  omega

theorem two_lists {N d A D z B : ℤ}
    (gap : z ≤ d+D-1) (tr : Trace N d A z 0 (B-1) D (B-1)) :
    N+1 < B+A+D := by
  by_cases h : D+(B-1) ≤ N-A+0
  · have := force_first tr h
    omega
  · omega

/-- Data at a mixed vertex with outgoing branch orders at most (N+1)/2.
A is the incoming list quota, D is the outgoing list quota, p the quota
of the first (largest) outgoing branch. -/
structure Stage (N : ℤ) where
  d : ℤ
  m : ℤ
  A : ℤ
  D : ℤ
  p : ℤ
  j : ℤ
  sink : Prop
  sizes : 1 ≤ m ∧ m ≤ d ∧ d < N ∧ 2*m ≤ N+1
  incoming : 0 ≤ A ∧ A < N-d
  outgoing : D ≤ max (p-(d-m)) (d-m)
  elementary : p ≤ max 0 (m-2)
  leaves : 0 ≤ j
  marked : sink → 2 ≤ m → p ≤ j

variable {N : ℤ}

theorem first_branch (v : Stage N) {z j : ℤ} (hj : 0 ≤ j)
    (gap : z ≤ v.d+v.D-1)
    (tr : Trace N v.d v.A z j (v.m-j-1) v.m (v.d-v.m-1)) :
    2 ≤ v.m ∧ v.D ≤ v.p-(v.d-v.m) ∧
    N-v.d-v.A+2*(v.d-v.m)+j+2 ≤ v.p := by
  have hs := v.sizes
  have ha := v.incoming
  have ho := v.outgoing
  have he := v.elementary
  have := force_first tr (by omega)
  omega

variable {Site : Type*} (H : Finset Site) (score : Site → ℤ)

/-- Low outdegree sites, equivalently sites passing the incoming test. -/
def low (v : Stage N) := H.filter fun x => score x ≤ N+v.d-v.A-1

def Eligible (v : Stage N) : Prop := 2*v.d ≤ ((low H score v).card : ℤ)

/-- Local placement facts at an eligible vertex. -/
def PlacementFacts (v : Stage N) : Prop :=
  (∀ x ∈ low H score v, score x ≤ v.d+v.D-1) ∧
  (∀ j : ℤ, (j = 0 ∨
     (v.sink ∧ 2 ≤ v.m ∧ j = v.j ∧ ∀ x ∈ low H score v, score x ≤ N-1)) →
   ∃ x ∈ low H score v, Trace N v.d v.A (score x) j (v.m-j-1) v.m (v.d-v.m-1))

theorem sink_excluded (v : Stage N) (facts : PlacementFacts H score v) :
    (¬v.sink) ∧ (∀ x ∈ low H score v, score x ≤ 2*v.m-3) := by
  obtain ⟨gap,produce⟩ := facts
  obtain ⟨x,hx,tr⟩ := produce 0 (Or.inl rfl)
  obtain ⟨hm,hD,_⟩ := first_branch v (by omega) (gap x hx) tr
  have hs := v.sizes
  have ha := v.incoming
  have he := v.elementary
  have hj := v.leaves
  have cap : ∀ y ∈ low H score v, score y ≤ 2*v.m-3 := by
    intro y hy
    have := gap y hy
    omega
  refine ⟨?_,cap⟩
  intro sink
  have ready : ∀ y ∈ low H score v, score y ≤ N-1 := by
    intro y hy
    have := cap y hy
    omega
  obtain ⟨y,hy,ty⟩ := produce v.j (Or.inr ⟨sink,hm,rfl,ready⟩)
  have := first_branch v hj (gap y hy) ty
  have := v.marked sink hm
  omega

/-- The branch orders and traces for the two-list argument at a mixed child.
Either direction may furnish the trace. -/
def Child (v w : Stage N) : Prop :=
  ∃ a D R : ℤ, 0 ≤ a ∧ a+w.d = v.m-1 ∧ D ≤ w.d ∧ 0 ≤ R ∧ R ≤ a ∧
    w.A = max (N+1-v.m-2-a) R ∧
    (∃ d A' D' z : ℤ, A'+D' = w.A+D ∧ z ≤ d+D'-1 ∧
        Trace N d A' z 0 (N+1-v.m-1) D' (N+1-v.m-1))

theorem child_threshold (v w : Stage N) (child : Child v w) :
    w.d < v.d ∧ N+w.d-w.A-1 = 2*v.m-1 := by
  obtain ⟨a,D,R,ha,hs,hD,hR0,hR,hA,d,A',D',z,hsum,gap,tr⟩ := child
  have := two_lists (B := N+1-v.m) gap tr
  have := v.sizes
  omega

theorem inherit_sites (v w : Stage N) (child : Child v w)
    (hv : Eligible H score v) (cap : ∀ x ∈ low H score v, score x ≤ 2*v.m-3) :
    w.d < v.d ∧ Eligible H score w := by
  obtain ⟨lt,he⟩ := child_threshold v w child
  have sub : low H score v ⊆ low H score w := by
    intro x hx
    have := cap x hx
    exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hx).1, by omega⟩
  have hc := Finset.card_le_card sub
  unfold Eligible at *
  exact ⟨lt, by omega⟩

variable {V : Type*} (data : V → Stage N)

def LocalSteps : Prop :=
  ∀ u : V, Eligible H score (data u) →
    PlacementFacts H score (data u) ∧
    (¬(data u).sink → ∃ u' : V, Child (data u) (data u'))

theorem no_large_set (steps : LocalSteps H score data) (u : V) :
    ((low H score (data u)).card : ℤ) < 2*(data u).d := by
  have go : ∀ k : ℕ, ∀ v : V, (data v).d ≤ (k : ℤ) →
      Eligible H score (data v) → False := by
    intro k
    induction k with
    | zero =>
      intro v hv _
      have := (data v).sizes
      omega
    | succ k ih =>
      intro v hv eligible
      obtain ⟨place,move⟩ := steps v eligible
      obtain ⟨mixed,cap⟩ := sink_excluded H score (data v) place
      obtain ⟨w,child⟩ := move mixed
      obtain ⟨lt,eligible'⟩ := inherit_sites H score (data v) (data w) child eligible cap
      exact ih w (by omega) eligible'
  have := go (data u).d.toNat u (by omega)
  exact lt_of_not_ge this

theorem no_mixed_centroid {W : Type*} (rev : W → Stage N) (u : V) (w : W)
    (size : (H.card : ℤ) = 2*N) (split : (data u).d+(rev w).d = N)
    (steps : LocalSteps H score data)
    (back : LocalSteps H (fun x => 2*N-1-score x) rev) : False := by
  classical
  let U := low H score (data u)
  let R := low H (fun x => 2*N-1-score x) (rev w)
  have cover : H ⊆ U ∪ R := by
    intro x hx
    apply Finset.mem_union.mpr
    simp only [U, R, low, Finset.mem_filter, hx, true_and]
    have := (data u).incoming
    have := (rev w).incoming
    omega
  have h1 := (Finset.card_le_card cover).trans (Finset.card_union_le U R)
  have h2 : (U.card : ℤ) < 2*(data u).d := no_large_set H score data steps u
  have h3 : (R.card : ℤ) < 2*(rev w).d := no_large_set H _ rev back w
  omega

/- Numerical parts of the placement arguments. -/

theorem completion (N a d A t z w j B : ℤ)
    (sizes : a+d=N ∧ 0 ≤ B ∧ 0 ≤ j)
    (tests : d-j+t ≤ z+w ∧ z+w ≤ N+d-A-1) :
    a+A ≤ 2*N-1-z-w ∧ d-j-B+t ≤ z-B+w ∧
    (2*a ≤ 2*N-1-z-w ∨ 2*(d-j-B) ≤ z-B+w) ∧
    (N+1)+a-2 ≤ 2*N-1-B-(d-j-B) ∧
    (N+1)+(d-j-B)-2 ≤ 2*N-1-B-a := by omega

theorem reach_budget (b o i L K c : ℤ)
    (sizes : o+i=b-c+1 ∧ L+K ≤ b-c) :
    (o+L-1)+(i+K-1)-1 ≤ b+max 0 (L+K-c-2) ∧
    max 0 (L+K-c-2) ≤ max 0 (b-2-2*c) := by omega

theorem reach_restore (n b f p h : ℤ)
    (deg : b-1+p ≤ h) :
    f+p ≤ h-(b-f-1) ∧ n+f-2 ≤ n+b-2-(b-f) := by omega

theorem reach_deep (n b x y p q : ℤ)
    (bounds : 2*b ≤ n ∧ x < b ∧ q ≤ y ∧ 0 ≤ y)
    (missed : p ≤ x-2-2*y) : p+q ≤ n-b := by omega

theorem reach_repack (n b x z i a d p q : ℤ)
    (orders : 2*b ≤ n ∧ x < b ∧ 0 ≤ i ∧ z=b-x ∧ a+d=x-1 ∧ 0 ≤ a ∧ q ≤ a)
    (room : a+q ≤ n-b+x-1+i-p) :
    a+q ≤ n-1-p-(z-i) ∧ 2*d ≤ n-1-q-(z-i) := by omega

theorem reach_leaves (n b x a i L I c M K r t s J H : ℤ)
    (sizes : 2*b ≤ n ∧ 0 ≤ i)
    (outer : I ≤ J+t ∧ L ≤ x-a ∧ t+M-1 ≤ c)
    (inner : K ≤ H+s ∧ H ≤ J ∧ s-1 ≤ r)
    (large : n-b+x+i ≤ a+(L+I-c-2)+(M+K-r-2)) :
    (L+I-c-2)+(M+K-r-2) ≤ x-a+2*J-2 ∧
    n-b+i+2 ≤ 2*J ∧ 2*(b-i-J)-2+(2*i+1)-1 ≤ b := by omega

theorem reach_sink (L c j : ℤ) (counts : L ≤ c+j ∧ 0 ≤ j) :
    max 0 (1+L-c-2) ≤ j := by omega

end Descent
#print axioms Descent.force_first
#print axioms Descent.two_lists
#print axioms Descent.first_branch
#print axioms Descent.sink_excluded
#print axioms Descent.child_threshold
#print axioms Descent.inherit_sites
#print axioms Descent.no_large_set
#print axioms Descent.no_mixed_centroid
#print axioms Descent.completion
#print axioms Descent.reach_budget
#print axioms Descent.reach_restore
#print axioms Descent.reach_deep
#print axioms Descent.reach_repack
#print axioms Descent.reach_leaves
#print axioms Descent.reach_sink
