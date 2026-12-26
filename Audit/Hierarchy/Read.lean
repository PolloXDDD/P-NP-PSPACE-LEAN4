import Audit.Hierarchy.Words
import Audit.Universal.Read

/-! Lectura de la instrucción y simulación de un paso en espacio lineal.
El código de la máquina simulada forma parte de los datos. -/
namespace Audit.Hierarchy
open Machine Compiler Universal

variable {α : Type} [Data α] {O : Oracle}

theorem lin_strip : Linear O (fun w : Word => QBF.strip w []) := by
  refine (lin_id.pair (lin_const [])).loop (test := QBF.reading) (step := QBF.consume)
    (lin_fst.head.not.and lin_fst.tail.isEmpty.not)
    (lin_fst.tail.tail.pair (lin_fst.tail.head.cons lin_snd)) 2 ?_
  intro w
  obtain ⟨k,_,ht⟩ := QBF.strip_trace w [] (2*(width w + 1)) (by simp; omega)
  exact ⟨k,ht⟩

theorem lin_first : Linear O firstField := lin_strip.snd.reverse
theorem lin_rest : Linear O rest := lin_strip.fst.tail

theorem lin_readRow : Linear O readRow := by
  let a := lin_rest (O := O)
  have b := lin_rest.comp a
  have c := lin_rest.comp b
  exact lin_first.length.pair (((lin_first.comp a).length).pair
    (((lin_first.comp b).length).pair
    (((lin_first.comp c).length).pair (lin_rest.comp c).head)))

theorem lin_scan : Linear O (fun z : Word × Nat => scan z.1 z.2) := by
  refine lin_recurse scan lin_id (lin_rest.comp lin_snd.snd) (fun _ _ => rfl) ?_
  intro w i
  exact Nat.le_trans (scan_length w i) (Nat.le_add_right ..)

theorem lin_lookup : Linear O (fun z : Word × Nat => lookup z.1 z.2) := by
  have hi : Linear O (fun z : Word × Nat => row (.jump z.2)) :=
    (lin_const (0 : Nat)).pair (lin_snd.pair (lin_const ((0 : Nat),(0 : Nat),false)))
  exact lin_scan.isEmpty.cond hi (lin_readRow.comp (lin_first.comp lin_scan))

theorem Linear.fieldsOf {f : α → Config} (h : Linear O f) : Linear O (fun a => fields (f a)) :=
  h.recode (i := id) (fun _ => rfl) (fun _ => rfl)

theorem Linear.config {f : α → Config} (h : Linear O (fun a => fields (f a))) :
    Linear O f := h.recode (i := id) (fun _ => rfl) (fun _ => rfl)

theorem Linear.pc {f : α → Config} (h : Linear O f) : Linear O (fun a => (f a).pc) :=
  h.fieldsOf.fst

theorem Linear.x {f : α → Config} (h : Linear O f) : Linear O (fun a => (f a).x) :=
  h.fieldsOf.snd.fst

theorem Linear.y {f : α → Config} (h : Linear O f) : Linear O (fun a => (f a).y) :=
  h.fieldsOf.snd.snd.fst

theorem Linear.stopped {f : α → Config} (h : Linear O f) :
    Linear O (fun a => (f a).out.isSome) := h.fieldsOf.snd.snd.snd.fst

theorem Linear.result {f : α → Config} (h : Linear O f) :
    Linear O (fun a => (f a).out.getD false) := h.fieldsOf.snd.snd.snd.snd

theorem lin_running {pc : α → Nat} {x y : α → Word} (hp : Linear O pc)
    (hx : Linear O x) (hy : Linear O y) :
    Linear O (fun a => (⟨pc a, x a, y a, none⟩ : Config)) :=
  Linear.config (hp.pair (hx.pair (hy.pair (lin_const (false, false)))))

theorem lin_stopped {pc : α → Nat} {x y : α → Word} {b : α → Bool} (hp : Linear O pc)
    (hx : Linear O x) (hy : Linear O y) (hb : Linear O b) :
    Linear O (fun a => (⟨pc a, x a, y a, some (b a)⟩ : Config)) :=
  Linear.config (hp.pair (hx.pair (hy.pair ((lin_const true).pair hb))))

theorem lin_start : Linear O start := lin_running (lin_const 0) lin_id (lin_const [])

theorem lin_needs : Linear O needs :=
  lin_snd.snd.stopped.not.and
    ((lin_fst.fst.eqNat (lin_const 5)).or (lin_fst.fst.eqNat (lin_const 8)))

theorem lin_request : Linear O (request O) :=
  lin_needs.cond (lin_query.comp lin_snd.snd.x) (lin_const false)

theorem lin_update : Linear O (fun z : Control × Bool => update z.1 z.2) := by
  have hc : Linear O (fun z : Control × Bool => z.1.2.2) := lin_fst.snd.snd
  have hr : Linear O (fun z : Control × Bool => z.1.1) := lin_fst.fst
  have i := hr.snd.fst
  have j := hr.snd.snd.fst
  have k := hr.snd.snd.snd.fst
  have b := hr.snd.snd.snd.snd
  have op (n : Nat) := hr.fst.eqNat (lin_const n)
  have xp := hc.x.isEmpty.cond i (hc.x.head.cond k j)
  have yp := hc.y.isEmpty.cond i (hc.y.head.cond k j)
  exact hc.stopped.cond hc
    ((op 0).cond (lin_running i hc.x hc.y)
    ((op 1).cond (lin_running i (b.cons hc.x) hc.y)
    ((op 2).cond (lin_running i hc.x (b.cons hc.y))
    ((op 3).cond (lin_running xp hc.x.tail hc.y)
    ((op 4).cond (lin_running yp hc.x hc.y.tail)
    ((op 5).cond (lin_running (lin_snd.cond j i) hc.x hc.y)
    ((op 6).cond (lin_running (lin_fst.snd.fst.cond j i) hc.x hc.y)
    ((op 7).cond (lin_stopped hc.pc hc.x hc.y b)
      (lin_stopped hc.pc hc.x hc.y lin_snd)))))))))

theorem lin_dispatch : Linear O (Universal.dispatch O) :=
  lin_update.comp (lin_id.pair lin_request)

end Audit.Hierarchy
