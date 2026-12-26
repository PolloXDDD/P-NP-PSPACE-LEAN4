import Audit.QBF.Reader

/-! Lectura del prefijo de cuantificadores y detección de delimitador ausente. -/
namespace Audit.QBF
open Machine Compiler

def quantBit : Quant → Bool
  | .ex => false
  | .all => true

def ofBit : Bool → Quant
  | false => .ex
  | true => .all

theorem bits_roundtrip (bs : Word) : (bs.map ofBit).map quantBit = bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih => cases b <;> simp [quantBit, ofBit, ih]

theorem put_eq_pack (qs : List Quant) (m : Word) : put qs m = pack (qs.map quantBit) m := by
  induction qs with
  | nil => rfl
  | cons q qs ih => cases q <;> simp [put, pack, quantBit, ih]

def strip : Word → Word → Word × Word
  | false :: b :: w, y => strip w (b :: y)
  | w, y => (w,y)

theorem strip_pack (q w y : Word) :
    strip (pack q w) y = (true :: w, q.reverse ++ y) := by
  induction q generalizing y with
  | nil => rfl
  | cons b q ih =>
    rw [pack, strip, ih, List.reverse_cons, List.append_assoc]
    rfl

theorem strip_inv (w y z a : Word) (h : strip w y = (true :: z,a)) :
    ∃ q, w = pack q z ∧ a = q.reverse ++ y := by
  match w with
  | [] => simp [strip] at h
  | true :: w =>
    obtain ⟨rfl,rfl⟩ : w = z ∧ y = a := by simpa [strip] using h
    exact ⟨[],rfl,rfl⟩
  | [false] => simp [strip] at h
  | false :: b :: w =>
    obtain ⟨q,rfl,he⟩ := strip_inv w (b::y) z a h
    exact ⟨b::q,rfl,by rw [List.reverse_cons, List.append_assoc]; exact he⟩

def reading (s : Word × Word) : Bool := !s.1.headD false && !s.1.tail.isEmpty
def consume (s : Word × Word) : Word × Word :=
  (s.1.tail.tail, s.1.tail.headD false :: s.2)

theorem strip_trace (w y : Word) (N : Nat) (h : 2 * w.length + 1 + y.length ≤ N) :
    ∃ k ≤ w.length, Trace reading consume N (w,y) (strip w y) k := by
  have hw : width (w,y) ≤ N := by simpa using h
  match w with
  | [] | [false] | true :: _ => exact ⟨0,Nat.zero_le _,Trace.done rfl hw⟩
  | false :: b :: w =>
    simp only [List.length_cons] at h
    obtain ⟨k,hk,ht⟩ := strip_trace w (b :: y) N (by rw [List.length_cons]; omega)
    exact ⟨k+1, by simp; omega, Trace.more rfl hw ht⟩

theorem can_strip {r : Resource} {O : Oracle} : Can r O (fun w : Word => strip w []) := by
  refine (can_id.pair (can_const [])).loop (test := reading) (step := consume)
    (can_fst.head.not.and can_fst.tail.isEmpty.not)
    (can_fst.tail.tail.pair (can_fst.tail.head.cons can_snd)) (2 * arg + 1) arg ?_
  intro w
  obtain ⟨k,hk,ht⟩ := strip_trace w [] (2*w.length+1) (Nat.le_refl _)
  exact ⟨k,fun _ => hk,ht⟩

def validPrefix (w : Word) := (strip w []).1.headD false
def matrixPart (w : Word) := (strip w []).1.tail
def quantPart (w : Word) := (strip w []).2.reverse

theorem prefix_valid (qs : List Quant) (m : Word) :
    validPrefix (put qs m) = true ∧ matrixPart (put qs m) = m ∧
      quantPart (put qs m) = qs.map quantBit := by
  simp [validPrefix, matrixPart, quantPart, put_eq_pack, strip_pack]

theorem prefix_recover {w : Word} (h : validPrefix w = true) :
    w = put ((quantPart w).map ofBit) (matrixPart w) := by
  rw [put_eq_pack, bits_roundtrip]
  unfold validPrefix at h
  unfold quantPart matrixPart
  cases he : strip w [] with
  | mk u v =>
    rw [he] at h
    rcases u with _ | ⟨_ | _,u⟩
    · contradiction
    · contradiction
    · obtain ⟨q,hq,hv⟩ := strip_inv w [] u v he
      simpa [hv] using hq

end Audit.QBF
