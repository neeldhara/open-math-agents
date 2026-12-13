import Mathlib.Tactic.Linarith

namespace FourNinths

theorem pair (N M q b c P Q U p : ℤ)
    (many : 9*M ≤ 4*N) (sum : q = N-b-c) (size : b ≤ M)
    (order : c ≤ M) (upper : P ≤ b-2) (second : U+2 ≤ b ∧ U+2 ≤ c)
    (third : U = 0 ∨ U+2 ≤ q)
    (choice : p = min Q (max U (P-q))) (pos : 0 < p) :
    3*p+6 ≤ N ∧ (N < max b c + 2*p + 2 → p+q ≤ P) := by omega

theorem switch (N b p P u f A l : ℤ)
    (size : 9*b ≤ 4*N) (quota : p ≤ P) (third : 3*p+6 ≤ N)
    (weak : 2*f < 2*b+u-N) (few : u < p) (_nonneg : 0 ≤ f)
    (leaves : P+1-f ≤ A) (short : N+u-2*(b-A) < l) :
    f ≤ N-2*b ∧ N-2*b ≤ (l-1)/2-p ∧
    p-u + (p-((l-1)/2-p)) ≤ l-1-u-p := by omega

theorem switching (N b p P u f A l v d : ℤ)
    (size : 9*b ≤ 4*N) (quota : p ≤ P) (third : 3*p+6 ≤ N)
    (weak : 2*f < 2*b+u-N) (few : u < p) (_nonneg : 0 ≤ f)
    (leaves : P+1-f ≤ A) (short : N+u-2*(b-A) < l)
    (av : l-1 ≤ 2*(p+v)) (root : l-1-u-p ≤ d) :
    p-v ≤ A ∧ N-2*b ≤ v ∧
    p-u+(p-v) ≤ N-p-2*(b-A) ∧ p-u+(p-v) ≤ d := by omega

theorem transfer (t T d bad : ℤ)
    (pos : 0 < t) (more : 0 < T) (room : t+T ≤ d)
    (count : bad*(d-T+1) ≤ d*(t-1)) : bad ≤ t+T := by
  by_contra! h
  have a : 0 < (bad-t-T)*(d-T+1) := mul_pos (by omega) (by omega)
  have b : 0 ≤ (d-t-T)*T := mul_nonneg (by omega) (by omega)
  nlinarith only [a,b,pos,more,room,count,sq_nonneg t]

theorem negative (N b p u f T : ℤ)
    (size : 9*b ≤ 4*N) (third : 3*p+6 ≤ N)
    (good : 2*b+u-N ≤ 2*f) (_pos : 0 ≤ u) (few : f < p-u) (_small : 2*f ≤ b-1)
    (choice : T = if p-u-f ≤ N-b-p+1 then p-u-f else p-u) :
    2*(b-p-1) ≤ N+u-2*(2*u+T)-1 ∧
    (N+u-4*f+1 < 2*(b-p-1) →
       2*(b-p-1) ≤ N+u-2*(2*u+T)-1-(4*u+2)) := by
  split at choice <;> omega

theorem low (N b u f l : ℤ)
    (many : 9*b ≤ 4*N) (positive : 0 < b) (small : 2*f ≤ b-1) (low : 0 ≤ u)
    (num : 0 ≤ l) (count : l*(N+u-2*f+1) ≤ N*(2*u+1)) :
    l ≤ 4*u+2 := by
  by_contra! h
  have a : 0 < N*(l-4*u-2) := mul_pos (by omega) (by omega)
  have d : 0 ≤ l*(N+2*u-4*f+2) := mul_nonneg num (by omega)
  nlinarith only [a,d,count]

theorem gap (N b p u e : ℤ)
    (many : 9*b ≤ 4*N) (lim : p ≤ b-2)
    (low : 0 ≤ u) (pos : u < p) (first : e ≤ b) (second : e ≤ 2*(b-p)) :
    0 < (N-u)^2 - (N-u) - 2*(N+u)*(p-u) - 2*(e-1)*b - (b-p+u)^2 := by
  have c : 0 ≤ (4*N-9*b)*(4*N+9*b-8*p-4) := mul_nonneg (by omega) (by omega)
  by_cases s : 2*p ≤ b
  · have a : 0 ≤ (b-e)*b := mul_nonneg (by omega) (by omega)
    have d : 0 < (p-u)*(b-p-u) := mul_pos (by omega) (by omega)
    have d₁ : 1 ≤ (p-u)*(b-p-u) := by omega
    have f : 0 ≤ (b-2*p)*(4*b-p) := mul_nonneg (by omega) (by omega)
    nlinarith only [a, d₁, c, f, low, sq_nonneg (b-2)]
  · have a : 0 ≤ (2*(b-p)-e)*b := mul_nonneg (by omega) (by omega)
    have d : 0 ≤ (b-p)*(2*p-b) := mul_nonneg (by omega) (by omega)
    have j : 0 < b*(b-4) := mul_pos (by omega) (by omega)
    nlinarith only [a, d, c, j, low, sq_nonneg (2*u-b)]

theorem finish (N b p u a A m : ℤ)
    (size : 9*b ≤ 4*N) (low : 0 ≤ u) (pos : u < p)
    (positive : 0 ≤ a) (small : 2*a ≤ b-1) (order : m ≤ b-p-1) (leaves : p+1-a ≤ A) :
    2*a ≤ N-1-u-m ∧ p-u-A ≤ a ∧ a+p-u-A ≤ N-u-2*(b-1-a) ∧
    b+(b-p-1) ≤ N-1-u := by omega

theorem normal (N M b c p u w : ℤ)
    (size : 9*M ≤ 4*N) (first : b ≤ M) (nonneg : 0 ≤ u) (pos : u < p)
    (low : p+2 ≤ b) (ordinary : max b c+2*p+2 ≤ N)
    (gain : b-1 ≤ 2*w ∨ p-u ≤ w) :
    2*(p-u) ≤ N-b-u-2-max 0 (b-1-2*u-2*w) ∧
    2*(N+u)-(2*N-1-b)+1 ≤ 2*(N+u-b+w) ∧
    c-1+2*(p-u-w) ≤ N-1-u-w := by omega

theorem critical (N M b c q p P u w m h L : ℤ)
    (size : 9*M ≤ 4*N) (first : b ≤ M) (second : c ≤ M)
    (nonneg : 0 ≤ u) (_pos : u < p) (_positive : 3 ≤ M)
    (big : p+q ≤ P) (quota : P ≤ b-2) (sum : N = b+c+q)
    (short : b+1 ≤ 2*(p-u)) (hard : N < max b c+2*p+2)
    (gain : c-1 ≤ 2*w ∨ p-u ≤ w) (order : m = b-P-1)
    (rem : h = N+u-c+w) (free : L = 2*N-1-c) :
    q ≤ w ∧ 4*u ≤ M ∧ M+m ≤ N-c-u-2 ∧ 2*m+b ≤ h ∧
    2*(h+M-b) ≥ L+2*u ∧ 4*(2*m+M-b) ≤ 3*M-8*q-4 := by
  have hl : 4*q ≥ M := by omega
  have hp : 8*p ≥ 5*M-4 := by omega
  have hb : 4*b ≥ 5*M-4*q := by omega
  have k₁ : q ≤ w := by omega
  have k₂ : 4*u ≤ M := by omega
  have bn : M+1+u ≤ q+P := by omega
  have k₃ : M+m ≤ N-c-u-2 := by omega
  have k₄ : 2*m+b ≤ h := by omega
  have k₅ : 2*(h+M-b) ≥ L+2*u := by omega
  exact ⟨k₁,k₂,k₃,k₄,k₅,by omega⟩

theorem excess (M q u c v L : ℤ)
    (pos : 0 ≤ u) (low : 4*u ≤ M) (small : c ≤ M)
    (room : 5*M ≤ 4*(c+q))
    (free : 7*M ≤ 2*(L+1)) (offset : L+2*u ≤ 2*v)
    (nonneg : 0 ≤ c) (high : 0 ≤ 3*M-8*q-4) :
    (3*M-8*q-4)*(q+u+c+2) < 4*v*(q-u)+2*(2*v-L)*(c+2*u+2) := by
  have a : 0 ≤ (4*v-7*M-4*u+2)*(q-u) := mul_nonneg (by omega) (by omega)
  have d : 0 ≤ (2*v-L-2*u)*(c+2*u+2) := mul_nonneg (by omega) (by omega)
  have e : 0 ≤ u*(4*c+4*q-5*M) := mul_nonneg (by omega) (by omega)
  have f : 0 ≤ (M-c)*(3*M-8*q-4) := mul_nonneg (by omega) (by omega)
  have g : 0 ≤ (4*q-M)*(7*M+8*q+8*u+20) := mul_nonneg (by omega) (by omega)
  have j : 0 ≤ (4*q-M)*(7*M-2) := mul_nonneg (by omega) (by omega)
  have k : 0 ≤ (M-4*u)*(M-2*u) := mul_nonneg (by omega) (by omega)
  nlinarith only [a,d,e,f,g,j,k,pos,low]

#print axioms pair
#print axioms switch
#print axioms switching
#print axioms transfer
#print axioms negative
#print axioms low
#print axioms gap
#print axioms finish
#print axioms normal
#print axioms critical
#print axioms excess

end FourNinths
