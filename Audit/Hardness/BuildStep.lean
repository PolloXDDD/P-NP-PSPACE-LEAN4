import Audit.Hardness.Build
import Audit.Hardness.Transition

/-! Construcción uniforme de la fórmula de transición.
El programa M es fijo y el tamaño de los bloques es variable. -/
namespace Audit.Hardness
open Machine Compiler QBF

variable {α : Type} [Data α] {n s t : α → Nat}

theorem build_assign {f : α × Nat → Matrix} (hn : Builds n) (ht : Builds t) (hf : Builds f) :
    Builds (fun a => assign (n a) (t a) (fun i => f (a,i))) :=
  build_every (build_equalBit (build_var ((ht.comp can_fst).add can_snd)) hf) hn

theorem build_copy (hn : Builds n) (hs : Builds s) (ht : Builds t) :
    Builds (fun a => copy (n a) (s a) (t a)) :=
  build_assign hn ht (build_var ((hs.comp can_fst).add can_snd))

theorem build_setBits {f : α × Nat → Bool} (hn : Builds n) (ht : Builds t) (hf : Builds f) :
    Builds (fun a => setBits (n a) (t a) (fun i => f (a,i))) :=
  build_assign hn ht (build_literal hf)

theorem build_shift (act : Action) (mask : Bool) (hn : Builds n) (hs : Builds s) :
    Builds (fun z : α × Nat => shifted act mask (n z.1) (s z.1) z.2) := by
  cases act with
  | keep => exact build_var ((hs.comp can_fst).add can_snd)
  | push b =>
    exact can_snd.isZero.cond (can_const (literal (mask || b)))
      (build_var ((hs.comp can_fst).add can_snd.pred))
  | pop =>
    apply ((can_snd.succ.lt (hn.comp can_fst)).cond
      (build_var ((hs.comp can_fst).add can_snd.succ)) (can_const (literal false))).congr
    intro z
    simp [shifted]

theorem build_action (act : Action) (hn : Builds n) (hs : Builds s) (ht : Builds t) :
    Builds (fun a => action act (n a) (s a) (t a)) :=
  build_conj (build_assign hn ht (build_shift act true hn hs))
    (build_assign hn (ht.add hn) (build_shift act false hn (hs.add hn)))

theorem build_control (pc : Nat) (out : Option Bool) :
    Builds (fun i => control pc out i) := by
  have hi : Builds (fun i : Nat => i) := can_id
  apply (hi.isZero.cond (can_const out.isSome)
    ((hi.eqNat (can_const 1)).cond (can_const (out.getD false))
      ((hi.sub (can_const 2)).eqNat (can_const pc)))).congr
  rintro (_ | _ | i)
  all_goals rfl

theorem build_update (M : Program) (hn : Builds n) (hs : Builds s) (ht : Builds t)
    (pc : Nat) (out : Option Bool) (ax ay : Action) :
    Builds (fun a => update M (n a) (s a) (t a) pc out ax ay) := by
  have hx := hs.add (can_const (headerSize M))
  have hx' := ht.add (can_const (headerSize M))
  have h2 := hn.add hn
  exact build_conj
    (build_setBits (can_const (headerSize M)) ht ((build_control pc out).comp can_snd))
    (build_conj (build_action ax hn hx hx') (build_action ay hn (hx.add h2) (hx'.add h2)))

theorem build_pop {a b d : α → Matrix} (hn : Builds n) (hs : Builds s) (ha : Builds a)
    (hb : Builds b) (hd : Builds d) :
    Builds (fun x => popTest (n x) (s x) (a x) (b x) (d x)) :=
  build_mux (build_var hs) (build_mux (build_var (hs.add hn)) hd hb) ha

theorem build_instruction (M : Program) (hn : Builds n) (hs : Builds s) (ht : Builds t)
    (pc : Nat) (i : Instr) :
    Builds (fun a => instruction M (n a) (s a) (t a) pc i) := by
  have hu := build_update M hn hs ht
  have hx := hs.add (can_const (headerSize M))
  cases i with
  | popX => exact build_pop hn hx (hu ..) (hu ..) (hu ..)
  | popY => exact build_pop hn (hx.add (hn.add hn)) (hu ..) (hu ..) (hu ..)
  | _ => exact hu ..

theorem build_blockSize (M : Program) (hn : Builds n) :
    Builds (fun a => blockSize M (n a)) :=
  (can_const (headerSize M)).add ((can_const 4).mul hn)

theorem build_dispatch (M : Program) (hn : Builds n) (hs : Builds s) (ht : Builds t)
    (pc : Nat) (l : Program) :
    Builds (fun a => dispatch M (n a) (s a) (t a) pc l) := by
  induction l generalizing pc with
  | nil => exact build_copy (build_blockSize M hn) hs ht
  | cons i l ih =>
    exact build_mux (build_var (hs.add (can_const (pc+2))))
      (build_instruction M hn hs ht pc i) (ih _)

theorem build_transition (M : Program) (hn : Builds n) (hs : Builds s) (ht : Builds t) :
    Builds (fun a => transition M (n a) (s a) (t a)) :=
  build_mux (build_var hs) (build_copy (build_blockSize M hn) hs ht)
    (build_dispatch M hn hs ht 0 M)

end Audit.Hardness
