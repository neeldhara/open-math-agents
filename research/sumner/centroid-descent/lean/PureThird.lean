import Mathlib.Tactic.Linarith

namespace PureThird

theorem target (M S K b c p B C D u : ℤ)
    (large : 4*S < 5*M) (small : 3*K ≤ 2*S)
    (lim : b ≤ K) (branch : b=K ∨ b+K ≤ S) (sum : b+c ≤ S) (order : C ≤ B) (nonneg : 0 ≤ C)
    (first : B ≤ b-2) (second : C = 0 ∨ C ≤ c-2)
    (groups : b-1 ≤ 2*D) (quota : p = max C (B-(S-b)))
    (pos : 0 ≤ u) (need : u < p) :
    p ≤ B ∧ p+2 ≤ S-b ∧ 2*p+4 ≤ S ∧ b+2*p+2 ≤ M+S ∧
    9*K ≤ 4*(M+S) ∧ 2*K+u < M+S ∧ 3*p+6 ≤ M+S ∧
    (D < p-u → p=C ∧ p+2 ≤ c ∧ 2*u+3 ≤ p) := by omega

theorem pair (M S K b c p u w D s : ℤ)
    (large : 4*S < 5*M) (small : 3*K ≤ 2*S)
    (size : b ≤ K) (sum : b+c ≤ S) (other : c ≤ K)
    (pos : 0 ≤ u) (low : 2*u+3 ≤ p) (first : p+2 ≤ b) (second : p+2 ≤ c)
    (gain : b-1 ≤ 2*w ∨ p-u ≤ w) (upper : w ≤ b)
    (short : D < p-u) (groups : D+s=c-1) (minor : s ≤ D) :
    2*D ≤ M+S-b-u-2 ∧ 2*D ≤ M+S-2*b+u-1+2*w ∧
    c-1+2*s ≤ M+S-1-u-w := by omega

theorem ordering (M S b c p P u : ℤ)
    (_cent : M ≤ S+1) (sum : b+c ≤ S) (low : 0 ≤ u)
    (_one : p+2 ≤ b) (_two : p+2 ≤ c)
    (force : S-b-c+u+min ((b+c-1)/2) b < P) :
    S ≤ 2*P ∨ S-c+u+1 ≤ P := by omega

theorem balanced (M S K p b u D s w : ℤ)
    (large : 4*S < 5*M) (small : 3*K ≤ 2*S)
    (low : 0 ≤ u) (need : u < p) (size : p+2 ≤ b) (lim : b ≤ K) 
    (tail : p+2 ≤ S-b) (groups : D+s=M-1) (first : s ≤ D) (short : D < p-u)
    (used : w ≤ b) (gain : b-1 ≤ 2*w ∨ p-u ≤ w) :
    p-u-w ≤ s ∧ 2*D ≤ M+S-2*b+u-1+2*w ∧ 2*D ≤ M+S-b-u-2 ∧
    M-1+2*(p-u-w) ≤ M+S-1-u-w ∧ b-1+2*(p-u-w) ≤ M+S-1-u-w := by omega

theorem sizes (M S K b c P p u T m : ℤ)
    (cent : M ≤ S+1) (large : 4*S < 5*M) (small : 3*K ≤ 2*S)
    (first : b ≤ K) (second : c ≤ K) (tail : p+2 ≤ S-b)
    (pos : 0 ≤ u) (need : u < p) (size : 2*p+4 ≤ S)
    (order : m ≤ M-P-1)
    (choice : (T=p-u ∧ S-b+p < P) ∨
       (T=p-u-(2*u)/3 ∧ p+2 ≤ c ∧ 2*u+3 ≤ p ∧ (S ≤ 2*P ∨ S-c+u+1 ≤ P)))
    (sum : b+c ≤ S) (lower : p+2 ≤ b) :
    p+2 ≤ P ∧ m ≤ S-1-p ∧ 3*m ≤ 2*M ∧
    2*m ≤ M+S-3*u-2*T-1 ∧ 3*m+u ≤ 2*M+7 ∧
    (S-b+p < P → 3*m ≤ 3*M-S-3*p-6) := by omega

theorem inward (M S p P u T f m : ℤ)
    (cent : M ≤ S+1) (low : 0 ≤ u)
    (size : 2*p+4 ≤ S) (quota : p+2 ≤ P)
    (order : m ≤ M-P-1) (target : T ≤ p-u) (few : f < T)
    (inward : M+u-S ≤ 2*f) (group : 2*f ≤ M-1) :
    2*m ≤ M+S-3*u-2*(T-f)-1 ∧
    (3*f ≤ S+u → M-f ≤ M+S+u-4*f+1) ∧
    (S+u < 3*f → 2*m ≤ M+S-3*u-2*(T-f)-1-(4*u+2)) ∧
    4*f ≤ M+S := by omega

theorem fullGap (M S p u m : ℤ)
    (cent : M ≤ S+1) (large : 4*S < 5*M)
    (pos : u < p) (low : 0 ≤ u) (size : 2*p+4 ≤ S)
    (order : 3*m ≤ 3*M-S-3*p-6) :
    4*m*M < (M+S-u)*(M+S-u-1)-2*(M+S+u)*(p-u)-(M-p+u)^2 := by
  have a : 0 ≤ M*(3*M-S-3*p-6-3*m) := mul_nonneg (by omega) (by omega)
  have b : 0 ≤ M*(S-M+1) := mul_nonneg (by omega) (by omega)
  have c : 0 ≤ S*(S-M+1) := mul_nonneg (by omega) (by omega)
  have d : 0 ≤ (p-u)*(5*M-10*p+S) := mul_nonneg (by omega) (by omega)
  have e : 0 ≤ (S-5*(S-M))*(S+5*(S-M)) := mul_nonneg (by omega) (by omega)
  nlinarith only [a,b,c,d,e,large,size,pos,low,sq_nonneg (10*(p-u)-S),sq_nonneg S,
    sq_nonneg (p+M-S)]

theorem reducedGap (M S p u T : ℤ)
    (cent : M ≤ S+1) (large : 4*S < 5*M)
    (low : 0 ≤ u) (size : 2*p+4 ≤ S) (need : 2*u+3 ≤ p)
    (target : T = p-u-(2*u)/3) :
    2*M*(S-T) < (M+S-u)*(M+S-u-1)-2*(M+S+u)*T-(M-T)^2 := by
  have a : 0 ≤ (3*S-10*u-8-6*T)*(3*S-10*u-8+6*T+12*u-12*(M-S)) :=
    mul_nonneg (by omega) (by omega)
  have b : 0 ≤ (S-4*u-10)*(S-4*u+10) := mul_nonneg (by omega) (by omega)
  have c : 0 ≤ (S-4*u-10)*u := mul_nonneg (by omega) low
  have d : 0 ≤ S-4*u-10 := by omega
  have e : 0 ≤ (S-4*u-10)*(S-4*u-10) := mul_self_nonneg _
  have f : -3*S*(S-4*u)-5*(4*u+11) ≤ 5*(M-S)*(3*S-16*u-11) := by
    by_cases g : 0 ≤ 3*S-16*u-11
    · have j : 0 ≤ (5*M-4*S)*(3*S-16*u-11) := mul_nonneg (by omega) g
      have k : 0 ≤ S*(4*u+11) := mul_nonneg (by omega) (by omega)
      nlinarith only [j,k,low]
    · have j : 0 ≤ (S+1-M)*(16*u+11-3*S) := mul_nonneg (by omega) (by omega)
      have k : 0 ≤ S*(S-4*u) := mul_nonneg (by omega) (by omega)
      nlinarith only [j,k,d]
  nlinarith only [a,b,c,d,e,f,low,sq_nonneg u]

theorem exceptionalGap (M S p u T m : ℤ)
    (cent : M ≤ S+1) (large : 4*S < 5*M)
    (pos : 0 < p) (low : 0 ≤ u) (size : 2*p+4 ≤ S) (target : T+u ≤ p)
    (nonneg : 0 ≤ T) (order : 3*m ≤ 3*M-S-3*u-6) :
    2*M*(2*m-T) < (M+S-u)*(M+S-u-1)-2*(M+S+u)*T-(M-T)^2 := by
  have a : 0 ≤ M*(3*M-S-3*u-6-3*m) := mul_nonneg (by omega) (by omega)
  have b : 0 ≤ (S-M+1)*(4*M-2*u-2*T) := mul_nonneg (by omega) (by omega)
  have c : 0 ≤ S*(S-M+1) := mul_nonneg (by omega) (by omega)
  have d : 0 ≤ (S-2*u-2*T)*(S+2*u+2*T) := mul_nonneg (by omega) (by omega)
  nlinarith only [a,b,c,d,large,low,pos,size,nonneg,sq_nonneg S,sq_nonneg u]

theorem restore (M S P p u T a f A m : ℤ)
    (cent : M ≤ S+1) (low : 0 ≤ u) (need : u < p)
    (quota : p+2 ≤ P) (order : m ≤ M-P-1) (target : T ≤ p-u)
    (outward : a < f) (sum : a+f = M-1) (leaves : P+1-a ≤ A) :
    2*a ≤ M+S-1-u-m ∧ T-A ≤ a ∧ a+T-A ≤ M+S-u-2*f ∧ M+m ≤ M+S-1-u := by omega

#print axioms target
#print axioms pair
#print axioms ordering
#print axioms balanced
#print axioms sizes
#print axioms inward
#print axioms fullGap
#print axioms reducedGap
#print axioms exceptionalGap
#print axioms restore

end PureThird
