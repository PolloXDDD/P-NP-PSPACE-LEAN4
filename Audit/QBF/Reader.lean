import Audit.QBF
import Audit.Compiler.Words

/-!
Analizador de matrices en notación prefija. Los marcos registran operadores
pendientes. El invariante expresa qué texto restante da una matriz verdadera.
-/
namespace Audit.QBF.Reader
open Machine

inductive Frame where
  | neg
  | left (isOr : Bool)
  | right (isOr saved : Bool)
  deriving Repr

inductive Cursor where
  | need (w : Word) (s : List Frame)
  | index (w : Word) (s : List Frame) (i : Nat)
  | give (w : Word) (s : List Frame) (b : Bool)
  | bad
  deriving Repr

def combine (isOr a b : Bool) : Bool := if isOr then a || b else a && b

def active : Cursor → Bool
  | .need .. | .index .. => true
  | .give _ s _ => !s.isEmpty
  | .bad => false

def result : Cursor → Bool
  | .give w s b => w.isEmpty && s.isEmpty && b
  | _ => false

def next (v : Word) : Cursor → Cursor
  | .need (false :: false :: w) s => .index w s 0
  | .need (false :: true :: w) s => .need w (.neg :: s)
  | .need (true :: d :: w) s => .need w (.left d :: s)
  | .need _ _ => .bad
  | .index [] _ _ => .bad
  | .index (false :: w) s i => .index w s (i + 1)
  | .index (true :: w) s i =>
    if i < v.length then .give w s (v[i]?.getD false) else .bad
  | .give w (.neg :: s) b => .give w s (!b)
  | .give w (.left d :: s) b => .need w (.right d b :: s)
  | .give w (.right d a :: s) b => .give w s (combine d a b)
  | .give w [] b => .give w [] b
  | .bad => .bad

def closes (v : Word) : List Frame → Word → Bool → Prop
  | [], w, b => w = [] ∧ b = true
  | .neg :: s, w, b => closes v s w (!b)
  | .left d :: s, w, b => ∃ q u, w = write q u ∧ wellScoped v.length q ∧
      closes v s u (combine d b (eval v q))
  | .right d a :: s, w, b => closes v s w (combine d a b)

def good (v : Word) : Cursor → Prop
  | .need w s => ∃ p u, w = write p u ∧ wellScoped v.length p ∧ closes v s u (eval v p)
  | .index w s i => ∃ j u, w = unary j u ∧ i+j < v.length ∧ closes v s u (v[i+j]?.getD false)
  | .give w s b => closes v s w b
  | .bad => False

def MatrixTrue (w v : Word) : Prop :=
  ∃ m, w = write m [] ∧ wellScoped v.length m ∧ eval v m = true

theorem initial (w v : Word) : good v (.need w []) ↔ MatrixTrue w v := by
  constructor
  · rintro ⟨m,u,hw,hs,hu,h⟩
    subst u
    exact ⟨m,hw,hs,h⟩
  · rintro ⟨m,hw,hs,h⟩
    exact ⟨m,[],hw,hs,rfl,h⟩

theorem terminal {c : Cursor} (v : Word) (h : active c = false) :
    good v c ↔ result c = true := by
  cases c with
  | give w s b => cases s <;> simp_all [active, good, closes, result]
  | _ => simp_all [active, good, result]

theorem need_var (v w : Word) (s : List Frame) :
    good v (.index w s 0) ↔ good v (.need (false :: false :: w) s) := by
  constructor
  · rintro ⟨j,u,rfl,h,hc⟩
    rw [Nat.zero_add] at h hc
    exact ⟨.var j,u,rfl,h,hc⟩
  · rintro ⟨p,u,h,hs,hc⟩
    cases p <;> simp [write] at h
    exact ⟨_,u,h,by simpa [wellScoped] using hs,by simpa [eval] using hc⟩

theorem need_neg (v w : Word) (s : List Frame) :
    good v (.need w (.neg :: s)) ↔ good v (.need (false :: true :: w) s) := by
  constructor
  · rintro ⟨p,u,rfl,h,hc⟩
    exact ⟨.neg p,u,rfl,h,hc⟩
  · rintro ⟨p,u,h,hs,hc⟩
    cases p <;> simp [write] at h
    exact ⟨_,u,h,hs,hc⟩

theorem need_binary (v w : Word) (s : List Frame) (d : Bool) :
    good v (.need w (.left d :: s)) ↔ good v (.need (true :: d :: w) s) := by
  constructor
  · rintro ⟨p,_,rfl,hp,q,u,rfl,hq,hc⟩
    cases d
    · exact ⟨.conj p q,u,rfl,⟨hp,hq⟩,hc⟩
    · exact ⟨.disj p q,u,rfl,⟨hp,hq⟩,hc⟩
  · rintro ⟨p,u,h,hs,hc⟩
    cases d <;> cases p <;> simp [write] at h
    all_goals
      exact ⟨_,_,h,hs.1,_,u,rfl,hs.2,hc⟩

theorem index_more (v w : Word) (s : List Frame) (i : Nat) :
    good v (.index w s (i+1)) ↔ good v (.index (false :: w) s i) := by
  constructor
  · rintro ⟨j,u,rfl,h,hc⟩
    rw [show i + 1 + j = i + (j + 1) by omega] at h hc
    exact ⟨j+1,u,rfl,h,hc⟩
  · rintro ⟨_ | j,u,h,hs,hc⟩
    · simp [unary] at h
    · rw [show i + (j+1) = i + 1 + j by omega] at hs hc
      exact ⟨j,u,(List.cons.inj h).2,hs,hc⟩

theorem index_end (v w : Word) (s : List Frame) (i : Nat) :
    good v (next v (.index (true :: w) s i)) ↔ good v (.index (true :: w) s i) := by
  rw [next]
  constructor
  · split
    · intro h
      exact ⟨0,w,rfl,by assumption,h⟩
    · exact False.elim
  · rintro ⟨_ | j,u,h,hs,hc⟩
    · have he : w = u := (List.cons.inj h).2
      subst u
      rw [ite_eq_left (show i < v.length from hs)]
      exact hc
    · simp [unary] at h

theorem invariant (v : Word) (c : Cursor) : good v (next v c) ↔ good v c := by
  cases c with
  | bad => exact Iff.rfl
  | give w s b =>
    cases s with
    | nil => exact Iff.rfl
    | cons f s => cases f <;> rfl
  | index w s i =>
    rcases w with _ | ⟨_ | _,w⟩
    · change False ↔ _
      refine ⟨False.elim, ?_⟩
      rintro ⟨_ | j,u,h,_⟩ <;> contradiction
    · exact index_more ..
    · exact index_end ..
  | need w s =>
    rcases w with _ | ⟨b,_ | ⟨d,w⟩⟩
    · change False ↔ _
      refine ⟨False.elim, ?_⟩
      rintro ⟨p,u,h,_⟩
      cases p <;> contradiction
    · cases b <;> change False ↔ _
      all_goals
        refine ⟨False.elim, ?_⟩
        rintro ⟨p,u,h,_⟩
        cases p <;> simp [write] at h
    · cases b <;> cases d
      · exact need_var ..
      · exact need_neg ..
      · exact need_binary _ _ _ false
      · exact need_binary _ _ _ true

end Audit.QBF.Reader
