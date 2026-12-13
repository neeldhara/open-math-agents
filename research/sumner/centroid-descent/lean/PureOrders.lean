import FourNinths
import PureThird

/-!
Order restrictions at a source centroid.  These results concern the numerical
consequences of failed placements.  The graph constructions yielding the
alternatives in FirstFailure, NinthData and ThirdData remain paper arguments.
All cardinalities are integers, so subtractions in the score tests are exact.
-/
namespace PureOrders

structure Branch where
  b : ℤ
  p : ℤ
  a : ℤ
  f : ℤ
  orders : 0 ≤ a ∧ 0 ≤ f ∧ a+f = b-1
  quota : 0 ≤ p ∧ p ≤ max 0 (b-2)

def Branch.D (X : Branch) := max X.a X.f
def Branch.s (X : Branch) := min X.a X.f

theorem Branch.groups (X : Branch) :
    X.D + X.s = X.b-1 ∧ 0 ≤ X.s ∧ X.s ≤ X.D ∧ X.b-1 ≤ 2*X.D := by
  have := X.orders
  unfold Branch.D Branch.s
  omega

theorem Branch.upper (X : Branch) {p : ℤ} (pos : 0 < p) (h : p ≤ X.p) :
    X.p ≤ X.b-2 ∧ p+2 ≤ X.b := by
  have := X.quota
  omega

/-- Ways in which one branch could fail to save min(D,p-u) predecessors.
For the second alternative the source can have moved, in which case the
target is p-v at its new image instead. -/
inductive FirstFailure (N p u : ℤ) (B : Branch) : Prop
  | balanced (t : p-u ≤ B.s) (ok : 2*B.b+u-N ≤ 2*B.s)
      (fail : N-u-2 < 2*B.D ∨ N-1-u < B.b-1+(p-u))
  | change (few : 2*B.f < 2*B.b+u-N) (A l v d bad : ℤ)
      (term : B.p+1-B.f ≤ A) (short : N+u-2*(B.b-A) < l)
      (avg : l-1 ≤ 2*(p+v)) (cap : v ≤ u) (room : l-1-u-p ≤ d)
      (arcs : bad*(d-(p-v)+1) ≤ d*(p-u-1))
      (fail : A < p-v ∨ N-p-bad < 2*(B.b-A) ∨ N-1-u < B.b)
  | inward (good : 2*B.b+u-N ≤ 2*B.f) (small : 2*B.f ≤ B.b-1)
      (few : B.f < p-u) (T l m : ℤ)
      (target : T = if p-u-B.f ≤ N-B.b-p+1 then p-u-B.f else p-u)
      (size : m ≤ B.b-p-1) (num : 0 ≤ l)
      (count : l*(N+u-2*B.f+1) ≤ N*(2*u+1))
      (fail : min (N-3*u-2*T-1) (N+u-4*B.f+1) < 2*m)
      (again : N-3*u-2*T-1-l < 2*m)
  | outward (more : B.a < B.f) (A m g : ℤ)
      (term : B.p+1-B.a ≤ A) (size : m ≤ B.b-p-1)
      (arcs : (N-u)*(N-1-u) ≤ 2*(N+u)*(p-u)+2*g*B.b+(B.b-(p-u))^2)
      (fail : g < min B.b (2*m) ∨ N-1-u-m < 2*B.a ∨ B.a < p-u-A ∨
          N-u-2*B.f < B.a+p-u-A ∨ N-1-u < B.b+(B.b-p-1))

theorem single {N p u : ℤ} {B : Branch} (size : 9*B.b ≤ 4*N)
    (third : 3*p+6 ≤ N) (low : 0 ≤ u) (pos : u < p) (enough : p ≤ B.p) :
    ¬ FirstFailure N p u B := by
  have bounds := B.upper (by omega : 0 < p) enough
  have tot := B.orders
  intro fail
  cases fail with
  | balanced t ok fail =>
    have := B.groups
    omega
  | change few A l v d bad term short avg cap room arcs fail =>
    have hi := FourNinths.switching N B.b p B.p u B.f A l v d
      size enough third few pos tot.2.1 term short avg room
    have ht := FourNinths.transfer (p-u) (p-v) d bad (by omega) (by omega) hi.2.2.2 arcs
    omega
  | inward good small few T l m target sz num count fail again =>
    have := FourNinths.negative N B.b p u B.f T size third good low few small target
    have := FourNinths.low N B.b u B.f l size (by omega) small low num count
    omega
  | outward more A m g term sz arcs fail =>
    have := FourNinths.finish N B.b p u B.a A m size low pos tot.1 (by omega) sz (by omega)
    have h : g < min B.b (2*m) := by omega
    have gpos := FourNinths.gap N B.b p u (g+1) size (by omega) low pos (by omega) (by omega)
    nlinarith only [gpos,arcs]

/-- The degree and predecessor capacities needed to plant branch Y after
a first branch of order b occupying w predecessors of the source. -/
def PairFail (N u b w δ : ℤ) (Y : Branch) : Prop :=
  N-b-u-2 < 2*Y.D ∨ N-2*b+u-1+2*w < 2*Y.D ∨
  Y.s < δ ∨ (0 < δ ∧ N-1-u-w < Y.b-1+2*δ)

/-- In a remaining set of h successors, the critical outward placement
needs 2m sites with enough free successors.  The last inequality expresses
the degree-sum obstruction if that test fails. -/
def CriticalFail (N M q u w : ℤ) (X Y : Branch) : Prop :=
  let m := X.b-X.p-1
  let h := N+u-Y.b+w
  let L := 2*N-1-Y.b
  N-Y.b-u-2 < M+m ∨ h < 2*(m+min X.a X.f) ∨
    2*h*(q-u)+(2*h-L)*(Y.b+2*u+2) ≤ 4*m*(N+u-X.b+2)

theorem critical {N M q p u w : ℤ} {X Y : Branch}
    (size : 9*M ≤ 4*N) (first : X.b ≤ M) (second : Y.b ≤ M)
    (low : 0 ≤ u) (pos : u < p) (hi : p ≤ X.p) (big : p+q ≤ X.p)
    (sum : N = X.b+Y.b+q) (short : X.D < p-u)
    (hard : N < max X.b Y.b+2*p+2)
    (gain : min Y.D (p-u) ≤ w) : ¬ CriticalFail N M q u w X Y := by
  have hx := X.upper (by omega : 0 < p) hi
  have hg := X.groups
  have hy := Y.groups
  let m := X.b-X.p-1
  let h := N+u-Y.b+w
  let L := 2*N-1-Y.b
  let v := h+M-X.b
  have hb := FourNinths.critical N M X.b Y.b q p X.p u w m h L
    size first second low pos (by omega) big hx.1 sum (by omega) hard (by omega) rfl rfl rfl
  have he := FourNinths.excess M q u Y.b v L low hb.2.1 second (by omega)
    (by dsimp [L]; omega) hb.2.2.2.2.1 (by omega) (by dsimp [m] at *; omega)
  have hn := mul_le_mul_of_nonneg_right hb.2.2.2.2.2
    (show 0 ≤ q+u+Y.b+2 by omega)
  intro failed
  change N-Y.b-u-2 < M+m ∨ h < 2*(m+min X.a X.f) ∨
    2*h*(q-u)+(2*h-L)*(Y.b+2*u+2) ≤ 4*m*(N+u-X.b+2) at failed
  have ha := X.orders
  obtain _|_|hbad := failed
  · omega
  · omega
  dsimp [v] at he
  have heq : N+u-X.b+2 = q+u+Y.b+2 := by omega
  rw [heq] at hbad
  nlinarith only [he,hn,hbad]

/-- One tries the two orders separately.  The first branch either saves
its target or one of its numerical placement tests fails. -/
def Attempt (N u p : ℤ) (X : Branch) (block : ℤ → Prop) : Prop :=
  FirstFailure N p u X ∨ ∃ w : ℤ, min X.D (p-u) ≤ w ∧ w ≤ X.b ∧ block w

theorem normal {N M p u : ℤ} {X Y : Branch} (size : 9*M ≤ 4*N)
    (first : X.b ≤ M) (ordinary : max X.b Y.b+2*p+2 ≤ N)
    (third : 3*p+6 ≤ N) (low : 0 ≤ u) (pos : u < p) (hi : p ≤ X.p)
    (short : Y.D < p-u) (order : p-u ≤ X.D ∨ X.s ≤ Y.s) :
    ¬ Attempt N u p X (fun w => PairFail N u X.b w (p-u-w) Y) := by
  rintro (failed | ⟨w, gain, _, blocked⟩)
  · exact single (by omega) third low pos hi failed
  have hx := X.upper (by omega : 0 < p) hi
  have hg := X.groups
  have hy := Y.groups
  have hr := FourNinths.normal N M X.b Y.b p u w size first low pos hx.2 ordinary (by omega)
  unfold PairFail at blocked
  omega

/-- Abstract obstruction data when 9M ≤ 4N.  X,Y are the two branches
with largest quotas, not necessarily largest orders.  Q is the third
quota. The convention on trying Y by itself is explicit. -/
def NinthData (N M u : ℤ) : Prop :=
  ∃ (X Y : Branch) (Q q p : ℤ),
    X.b ≤ M ∧ Y.b ≤ M ∧ q = N-X.b-Y.b ∧
    0 ≤ Q ∧ Q ≤ Y.p ∧ Y.p ≤ X.p ∧ (Q=0 ∨ Q+2 ≤ q) ∧
    p = min Y.p (max Q (X.p-q)) ∧ u < p ∧
    (p-u ≤ X.D → FirstFailure N p u X) ∧
    (p-u ≤ Y.D → X.p-q ≤ Y.p → FirstFailure N p u Y) ∧
    (∀ A B : Branch, ((A = X ∧ B = Y) ∨ (A = Y ∧ B = X)) →
       B.D < p-u → 2*A.b+u-N ≤ 2*A.f →
       max X.b Y.b+2*p+2 ≤ N →
       Attempt N u p A (fun w => PairFail N u A.b w (p-u-w) B)) ∧
    (X.D < p-u → 2*Y.b+u-N ≤ 2*Y.f → N < max X.b Y.b+2*p+2 →
       Attempt N u p Y (fun w => CriticalFail N M q u w X Y))

theorem ninth {N M u : ℤ} (low : 0 ≤ u)
    (data : 9*M ≤ 4*N → NinthData N M u) : 4*N < 9*M := by
  by_contra! size
  obtain ⟨X,Y,Q,q,p,bx,byy,defq,hQ,hY,hX,h3,choice,pos,one,two,both,last⟩ := data size
  have hpy : p ≤ Y.p := by omega
  have hpx : p ≤ X.p := by omega
  have hx := X.upper (by omega : 0 < p) hpx
  have hy := Y.upper (by omega : 0 < p) hpy
  have hg := X.groups
  have hk := Y.groups
  have h₁ := X.orders
  have h₂ := Y.orders
  obtain ⟨third,limit⟩ := FourNinths.pair N M q X.b Y.b X.p Y.p Q p size defq bx byy
    hx.1 (by omega) h3 choice (by omega)
  have short : X.D < p-u := by
    by_contra! no
    exact single (by omega) third low pos hpx (one no)
  have yh : p-u ≤ Y.D → Y.p < X.p-q := by
    intro tall
    by_contra! bad
    exact single (by omega) third low pos hpy (two tall bad)
  have f₁ : 2*X.b+u-N ≤ 2*X.f := by
    unfold Branch.D at short
    omega
  have f₂ : 2*Y.b+u-N ≤ 2*Y.f := by
    by_cases tall : p-u ≤ Y.D
    · have := yh tall
      omega
    · unfold Branch.D at tall
      omega
  by_cases hard : N < max X.b Y.b+2*p+2
  · rcases last short f₂ hard with failed|⟨w,gain,_,bad⟩
    · exact single (by omega) third low pos hpy failed
    · exact critical size bx byy low pos hpx (limit hard) (by omega) short hard gain bad
  · have ok := le_of_not_gt hard
    by_cases order : Y.D < p-u ∧ X.s ≤ Y.s
    · exact normal size bx ok third low pos hpx order.1 (Or.inr order.2)
        (both X Y (.inl ⟨rfl,rfl⟩) order.1 f₁ ok)
    · exact normal size byy (by omega) third low pos hpy short (by omega)
        (both Y X (.inr ⟨rfl,rfl⟩) short f₂ ok)

/-- For the second order restriction, X is a largest branch. B and C
have the two largest quotas among the remaining branches. S=N-M. -/
structure Setting (M S K u : ℤ) where
  X : Branch
  B : Branch
  C : Branch
  p : ℤ
  largest : X.b = M
  orders : B.b ≤ K ∧ C.b ≤ K ∧ B.b+C.b ≤ S ∧ (B.b = K ∨ B.b+K ≤ S)
  sorted : C.p ≤ B.p
  target : p = max C.p (B.p - (S-B.b))
  blocked : u < p

variable {M S K u : ℤ}

/-- The branch with larger group D goes first when it saves all
p-u predecessors.  In the other case both orders can be attempted. -/
def Before (z : Setting M S K u) : Prop :=
  (z.p-u ≤ z.B.D →
    Attempt (M+S) u z.p z.B (fun w => S-z.B.b+u+w < z.X.p)) ∧
  (z.B.D < z.p-u → ∀ i j : Branch,
      ((i=z.B ∧ j=z.C) ∨ (i=z.C ∧ j=z.B)) → j.D < z.p-u →
      Attempt (M+S) u z.p i (fun w =>
        PairFail (M+S) u i.b w j.s j ∨ S-z.B.b-z.C.b+u+w+j.s < z.X.p))

def Reduced (z : Setting M S K u) : Prop :=
  z.B.D < z.p-u ∧ z.p=z.C.p ∧ 2*u+3 ≤ z.p ∧ z.p+2 ≤ z.C.b ∧
    (S ≤ 2*z.X.p ∨ S-z.C.b+u+1 ≤ z.X.p)

def Full (z : Setting M S K u) : Prop :=
  z.p-u ≤ z.B.D ∧ S-z.B.b+z.p < z.X.p

def Sizes (z : Setting M S K u) : Prop :=
  z.p ≤ z.B.p ∧ z.p+2 ≤ z.B.b ∧ z.p+2 ≤ S-z.B.b ∧ 2*z.p+4 ≤ S ∧
    z.B.b+2*z.p+2 ≤ M+S ∧ 9*K ≤ 4*(M+S) ∧ 2*K+u < M+S ∧
    3*z.p+6 ≤ M+S ∧ (z.B.D < z.p-u → z.p=z.C.p ∧ z.p+2 ≤ z.C.b ∧ 2*u+3 ≤ z.p)

theorem sizes (large : 4*S < 5*M) (small : 3*K ≤ 2*S)
    (low : 0 ≤ u) (z : Setting M S K u) : Sizes z := by
  obtain ⟨b,c,h,bc⟩ := z.orders
  have hC := z.C.quota
  have hB := z.B.quota
  have ht := z.target
  have hs := z.sorted
  have hp := z.blocked
  have hn := z.C.orders
  have hb := z.B.upper (show 0 < z.B.p by omega) (le_refl _)
  have := PureThird.target M S K z.B.b z.C.b z.p z.B.p z.C.p z.B.D u large small
    b bc h hs hC.1 hb.1 (by omega) z.B.groups.2.2.2 ht low hp
  unfold Sizes
  omega

theorem before (cent : M ≤ S+1) (large : 4*S < 5*M) (small : 3*K ≤ 2*S)
    (low : 0 ≤ u) {z : Setting M S K u} (sz : Sizes z) (facts : Before z) :
    Full z ∨ Reduced z := by
  obtain ⟨b,c,sum,bc⟩ := z.orders
  have hp := z.blocked
  obtain ⟨pb,hb,_,_,_,sk,_,third,option⟩ := sz
  by_cases tall : z.p-u ≤ z.B.D
  · left
    rcases facts.1 tall with bad | ⟨w,gain,_,fail⟩
    · exact (single (by omega) third low hp pb bad).elim
    · exact ⟨tall,by omega⟩
  right
  have sh := lt_of_not_ge tall
  obtain ⟨pc,hc,lo⟩ := option sh
  refine ⟨sh,pc,lo,hc,?_⟩
  apply PureThird.ordering M S z.B.b z.C.b z.p z.X.p u cent sum low hb hc
  have pick : ∃ i j : Branch, ((i=z.B ∧ j=z.C) ∨ (i=z.C ∧ j=z.B)) ∧
      j.D < z.p-u ∧ min ((z.B.b+z.C.b-1)/2) z.B.b ≤ min i.D (z.p-u)+j.s := by
    have hg := z.B.groups
    have hj := z.C.groups
    by_cases first : z.p-u ≤ z.C.D ∨ z.B.D+z.C.s ≤ z.C.D+z.B.s
    · exact ⟨z.C,z.B,.inr ⟨rfl,rfl⟩,sh,by omega⟩
    · exact ⟨z.B,z.C,.inl ⟨rfl,rfl⟩,by omega,by omega⟩
  obtain ⟨i,j,hij,jshort,win⟩ := pick
  have pair : i.b ≤ K ∧ j.b ≤ K ∧ i.b+j.b ≤ S ∧ z.p+2 ≤ i.b ∧
      z.p+2 ≤ j.b ∧ z.p ≤ i.p := by
    rcases hij with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> omega
  rcases facts.2 sh i j hij jshort with bad|⟨w,gain,upper,blocked⟩
  · exact (single (by omega) third low hp pair.2.2.2.2.2 bad).elim
  have hi := i.groups
  have hj := j.groups
  have := PureThird.pair M S K i.b j.b z.p u w j.D j.s large small pair.1 pair.2.2.1
    pair.2.1 low lo pair.2.2.2.1 pair.2.2.2.2.1 (by omega) upper jshort hj.1 hj.2.2.1
  unfold PairFail at blocked
  omega

/-- In a reduced attempt first try X, then B. The first two tests
record the parameter bounds for the improved average free degree. -/
def AfterFail (M S p u w : ℤ) (B : Branch) : Prop :=
  3*(S+u+w) < 2*(M+2*u+2) ∨
  4*(S-u-2-2*B.D) < 3*max 0 (M-1-2*u-2*w) ∨
  B.s < p-u-w ∨ M+S-1-u-w < B.b-1+2*(p-u-w)

/-- Arc count obstruction in the outward-majority case. X has order M,
m is the shortened outward reach, g and l count good and low sites. -/
def OutwardFail (M S u T m f : ℤ) : Prop :=
  let F := (M+S-u)*(M+S-u-1)-2*(M+S+u)*T-(M-T)^2
  ∃ g l : ℤ, 0 ≤ g ∧ 0 ≤ l ∧ g < min (2*m) M ∧
    F+2*l*(S+1) ≤ 2*g*f ∧
    (m ≤ M-1-f ∨ F+2*l*(S+1) ≤ 2*g*(max (2*m) S + l-T))

/-- Failure of all placement choices for X. For the last four
constructors the reductions have already selected a single group. -/
inductive FinalBlock (M S u p T : ℤ) (X B : Branch) : Prop
  | reduced (w : ℤ) (used : T ≤ w ∧ w < p-u) (miss : AfterFail M S p u w B)
  | early (minor : X.D < T)
      (fail : Attempt (M+S) u p B (fun w => PairFail (M+S) u B.b w (p-u-w) X))
  | balanced (room : T ≤ X.s) (margin : M+u-S ≤ 2*X.s)
      (fail : M+S-u-2 < 2*X.D ∨ M+S-1-u < M-1+2*T)
  | largeIn (small : 2*X.f < M+u-S) (A m : ℤ)
      (term : X.p+1-X.f ≤ A) (left : m = M-X.f-A)
      (fail : A < T ∨ min (M+S-3*u-2*T-1) (M+S+u-4*X.f+1) < 2*m ∨
        2*(M+S)-1-4*(u+T)-(2*X.f+m) < 2*m ∨ M+S-1-u < M)
  | inward (minor : X.f < T) (margin : M+u-S ≤ 2*X.f)
      (groups : X.f ≤ X.a) (A m : ℤ)
      (term : X.p+1-X.f ≤ A) (left : m = M-X.f-A)
      (fail : A < T-X.f ∨ M+S-1-u < M ∨ 2*(M+S)-1-4*(u+T-X.f) < 3*m-2 ∨
        max m (T-X.f) > S-p+1 ∨
        (min (M+S-3*u-2*(T-X.f)-1) (M+S+u-4*X.f+1) < min (2*m) (M-X.f) ∧
          M+S-3*u-2*(T-X.f)-1-(4*u+2) < 2*m))
  | outward (more : X.a < X.f) (A m : ℤ) (term : X.p+1-X.a ≤ A)
      (size : m ≤ M-X.a-A) (positive : 1 ≤ m)
      (fail : OutwardFail M S u T m X.f ∨ M+S-1-u-m < 2*X.a ∨ T-A > X.a ∨
        M+S-u-2*X.f < X.a+T-A ∨ M+S-1-u < M+(M-X.p-1))

def Targets (z : Setting M S K u) (T : ℤ) : Prop :=
  (Full z ∧ T=z.p-u) ∨ (Reduced z ∧ T=z.p-u-(2*u)/3)

theorem short_core (cent : M ≤ S+1) (large : 4*S < 5*M) (small : 3*K ≤ 2*S)
    (low : 0 ≤ u) {z : Setting M S K u} (sz : Sizes z)
    {T m : ℤ} (target : Targets z T) (order : m ≤ M-z.X.p-1) :
    z.p+2 ≤ z.X.p ∧ m ≤ S-1-z.p ∧ 3*m ≤ 2*M ∧
    2*m ≤ M+S-3*u-2*T-1 ∧ 3*m+u ≤ 2*M+7 ∧
    (S-z.B.b+z.p < z.X.p → 3*m ≤ 3*M-S-3*z.p-6) := by
  obtain ⟨b,c,sum,_⟩ := z.orders
  obtain ⟨_,hb,tail,many,_⟩ := sz
  apply PureThird.sizes M S K z.B.b z.C.b z.X.p z.p u T m cent large small b c
    tail low z.blocked many order _ sum hb
  rcases target with ⟨⟨_,h⟩,eq⟩|⟨⟨_,_,l,h,f⟩,eq⟩
  · exact .inl ⟨eq,h⟩
  · exact .inr ⟨eq,h,l,f⟩

theorem outward (cent : M ≤ S+1) (large : 4*S < 5*M) (small : 3*K ≤ 2*S)
    (low : 0 ≤ u) {z : Setting M S K u} (sz : Sizes z)
    {T m f : ℤ} (target : Targets z T) (order : m ≤ M-z.X.p-1)
    (pos : 1 ≤ m) (hf : 0 ≤ f) (cap : f ≤ M-1) : ¬ OutwardFail M S u T m f := by
  intro fail
  obtain ⟨g,l,hg,hl,short,upper,other⟩ := show ∃ g l : ℤ, 0 ≤ g ∧ 0 ≤ l ∧
      g < min (2*m) M ∧
      (M+S-u)*(M+S-u-1)-2*(M+S+u)*T-(M-T)^2+2*l*(S+1) ≤ 2*g*f ∧
      (m ≤ M-1-f ∨
      (M+S-u)*(M+S-u-1)-2*(M+S+u)*T-(M-T)^2+2*l*(S+1) ≤
        2*g*(max (2*m) S + l-T)) from fail
  have count : 2*g*f < 4*m*f + 1 := by
    have := mul_le_mul_of_nonneg_right (by omega : g ≤ 2*m) hf
    nlinarith only [this]
  have lev : 0 ≤ l*(S+1) := mul_nonneg hl (by omega)
  have ms := short_core cent large small low sz target order
  have hp := z.blocked
  have many : 2*z.p+4 ≤ S := sz.2.2.2.1
  rcases target with ⟨full,rfl⟩|⟨red,rfl⟩
  · have gap := PureThird.fullGap M S z.p u m cent large hp low many
      (ms.2.2.2.2.2 full.2)
    have mul := mul_le_mul_of_nonneg_left (by omega : f ≤ M) (by omega : 0 ≤ m)
    nlinarith only [gap,upper,lev,count,mul]
  · let T := z.p-u-2*u/3
    have win := red.2.2.1
    have gap := PureThird.reducedGap M S z.p u T cent large low many win rfl
    have hT : 0 ≤ T ∧ T+u ≤ z.p ∧ 2*T+M ≤ 2*S := by dsimp [T]; omega
    have capM := mul_le_mul_of_nonneg_left hT.2.2 (by omega : 0 ≤ M)
    rcases other with little | blocked
    · have hlit := mul_le_mul_of_nonneg_right (by omega : m ≤ M-f) hf
      have sq := sq_nonneg (M-2*f)
      dsimp [T] at gap
      nlinarith only [gap,upper,lev,count,capM,hlit,sq]
    · let U := max (2*m) S
      have strong : 2*M*(U-T) <
          (M+S-u)*(M+S-u-1)-2*(M+S+u)*T-(M-T)^2 := by
        by_cases easy : 2*m ≤ S
        · simpa [U,max_eq_right easy] using gap
        · have fc := red.2.2.2.2
          have hb := z.orders
          have bound := PureThird.exceptionalGap M S z.p u T m cent large
            (by omega) low many hT.2.1 hT.1 (by omega)
          simpa [U,max_eq_left (le_of_not_ge easy)] using bound
      have hU : S ≤ U := le_max_right _ _
      have a := mul_le_mul_of_nonneg_right (by omega : g ≤ M) (by omega : 0 ≤ U-T)
      have b := mul_le_mul_of_nonneg_right (by omega : g ≤ S+1) hl
      dsimp [U,T] at a strong
      nlinarith only [a,b,strong,blocked]

theorem eliminate (cent : M ≤ S+1) (large : 4*S < 5*M) (small : 3*K ≤ 2*S)
    (low : 0 ≤ u) {z : Setting M S K u} (sz : Sizes z)
    {T : ℤ} (target : Targets z T) :
    ¬ FinalBlock M S u z.p T z.X z.B := by
  have hb := z.blocked
  have hi := z.X.orders
  have hg := z.X.groups
  have hx := z.largest
  have ho := z.orders
  obtain ⟨hp,hh,tail,many,bb,bk,ku,third,_⟩ := show Sizes z from sz
  have ht : 0 < T ∧ T ≤ z.p-u := by
    rcases target with ⟨_,h⟩|⟨h,g⟩
    · omega
    · have := h.2.2.1
      omega
  intro fail
  cases fail with
  | reduced w used miss =>
    have hz := z.B.groups
    have hred : Reduced z := by
      rcases target with ⟨_,e⟩|⟨r,_⟩
      · omega
      · exact r
    have hsh := hred.1
    have hw := hred.2.2.1
    have eq : T = z.p-u-2*u/3 := by rcases target with ⟨_,e⟩|⟨_,e⟩ <;> omega
    unfold AfterFail at miss
    omega
  | early minor fail =>
    rcases fail with bad|⟨w,gain,cap,blocked⟩
    · exact single (by omega) third low hb hp bad
    · have hs := z.B.groups
      have := PureThird.balanced M S K z.p z.B.b u z.X.D z.X.s w large small low hb hh
        ho.1 tail (by omega) hg.2.2.1 (by omega) cap (by omega)
      unfold PairFail at blocked
      omega
  | balanced room margin miss => omega
  | largeIn smallf A m term left miss =>
    have bound := short_core cent large small low sz target (m:=m) (by omega)
    omega
  | inward minor margin groups A m term left miss =>
    have bound := short_core cent large small low sz target (m:=m) (by omega)
    have hin := PureThird.inward M S z.p z.X.p u T z.X.f m cent low many bound.1
      (by omega) ht.2 minor margin (by omega)
    have h₁ : T-z.X.f ≤ A := by omega
    have h₂ : M ≤ M+S-1-u := by omega
    have h₃ : 3*m-2 ≤ 2*(M+S)-1-4*(u+T-z.X.f) := by omega
    have h₄ : max m (T-z.X.f) ≤ S-z.p+1 := by omega
    rcases miss with e|e|e|e|⟨a,b⟩
    · exact (not_lt.mpr h₁) e
    · exact (not_lt.mpr h₂) e
    · exact (not_lt.mpr h₃) e
    · exact (not_lt.mpr h₄) e
    · by_cases cond : 3*z.X.f ≤ S+u
      · exact (not_lt.mpr (min_le_min hin.1 (hin.2.1 cond))) a
      · exact (not_lt.mpr (hin.2.2.1 (lt_of_not_ge cond))) b
  | outward more A m term size positive miss =>
    have core : m ≤ M-z.X.p-1 := by omega
    have bound := short_core cent large small low sz target core
    have res := PureThird.restore M S z.X.p z.p u T z.X.a z.X.f A m cent low hb
      bound.1 core ht.2 more (by omega) term
    have arc := outward cent large small low sz target core positive hi.2.1 (by omega)
    rcases miss with impossible|numeric
    · exact arc impossible
    · rcases numeric with e|e|e|e
      · exact (not_lt.mpr res.1) e
      · exact (not_lt.mpr res.2.1) e
      · exact (not_lt.mpr res.2.2.1) e
      · exact (not_lt.mpr (by omega : M+(M-z.X.p-1) ≤ M+S-1-u)) e

/-- Failed tests at a source with putatively small second branch.
Before X both branch orders can be tried. After choosing a target for X
there must be some reason the corresponding placement does not finish. -/
def ThirdData (M S K u : ℤ) : Prop :=
  ∃ z : Setting M S K u, Before z ∧
    ∀ T : ℤ, Targets z T → FinalBlock M S u z.p T z.X z.B

theorem thirds (cent : M ≤ S+1) (large : 4*S < 5*M) (low : 0 ≤ u)
    (data : 3*K ≤ 2*S → ThirdData M S K u) : 2*S < 3*K := by
  by_contra! small
  obtain ⟨z,first,last⟩ := data small
  have sz := sizes large small low z
  rcases before cent large small low sz first with full | red
  · have ht : Targets z (z.p-u) := .inl ⟨full,rfl⟩
    exact eliminate cent large small low sz ht (last _ ht)
  · have ht : Targets z (z.p-u-2*u/3) := .inr ⟨red,rfl⟩
    exact eliminate cent large small low sz ht (last _ ht)

/-- Numerical consequences of being unable to carry out any of the
source placements. The last premise is the elementary ordered list test
with the largest two branches first, followed by all the other branches. -/
theorem orders {N s : ℤ}
    (sum : N = M+K+s) (centroid : 2*M ≤ N+1) (rest : 0 ≤ s)
    (low : 0 ≤ u)
    (first : 9*M ≤ 4*N → NinthData N M u)
    (second : 3*K ≤ 2*(N-M) → ThirdData M (N-M) K u)
    (list : u < max 0 (max (M-2-(K+s)) (max (K-2-s) (s-2)))) :
    4*N < 9*M ∧ 2*s < K ∧ 3 ≤ K ∧ M ≤ K+s+1 ∧
      22*N < 27*(M+K) ∧ u ≤ K-s-3 := by
  have big := ninth low first
  have next := thirds (by omega) (by omega) low second
  omega

#print axioms single
#print axioms critical
#print axioms normal
#print axioms ninth
#print axioms sizes
#print axioms before
#print axioms short_core
#print axioms outward
#print axioms eliminate
#print axioms thirds
#print axioms orders

end PureOrders
