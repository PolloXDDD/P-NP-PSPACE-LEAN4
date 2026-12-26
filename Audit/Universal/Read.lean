import Audit.Universal.Encoding
import Audit.Universal.Uniform

/-! Lectura de la tabla de instrucciones en tiempo polinómico en su
longitud y el índice unario. No se especializa el código del lector. -/
namespace Audit.Universal
open Machine Compiler

theorem can_first : Can .time empty firstField := QBF.can_strip.snd.reverse
theorem can_rest : Can .time empty rest := QBF.can_strip.fst.tail

theorem can_readRow : Can .time empty readRow := by
  let a := can_rest
  have b := can_rest.comp a
  have c := can_rest.comp b
  exact can_first.length.pair (((can_first.comp a).length).pair
    (((can_first.comp b).length).pair
    (((can_first.comp c).length).pair (can_rest.comp c).head)))

theorem can_scan : Can .time empty (fun z : Word × Nat => scan z.1 z.2) := by
  refine can_recurse scan can_id (can_rest.comp can_snd.snd) (fun _ _ => rfl) arg ?_
  intro w i
  exact Nat.le_trans (scan_length w i) (Nat.le_add_right ..)

theorem can_lookup : Can .time empty (fun z : Word × Nat => lookup z.1 z.2) := by
  have hi : Can .time empty (fun z : Word × Nat => row (.jump z.2)) :=
    (can_const (0 : Nat)).pair (can_snd.pair (can_const ((0 : Nat),(0 : Nat),false)))
  exact can_scan.isEmpty.cond hi (can_readRow.comp (can_first.comp can_scan))

/-- La unidad de control recibe el registro de la instrucción, el bit de
elección y la configuración. El bit de respuesta se calcula por separado. -/
abbrev Control := Row × Bool × Config

def needs (z : Control) : Bool :=
  !z.2.2.out.isSome && (z.1.1 == 5 || z.1.1 == 8)

def request (O : Oracle) (z : Control) : Bool := if needs z then O z.2.2.x else false

theorem can_needs : Can .time empty needs :=
  can_snd.snd.stopped.not.and
    ((can_fst.fst.eqNat (can_const 5)).or (can_fst.fst.eqNat (can_const 8)))

theorem uniform_request : Uniform request :=
  conditional can_needs (query.pre can_snd.snd.x) (lift (can_const false))

theorem needs_spec (i : Instr) (b : Bool) (c : Config) :
    needs (row i,b,c) = (!c.out.isSome && usesOracle i) := by
  cases i <;> rfl

def popPC (w : Word) (i j k : Nat) : Nat :=
  if w.isEmpty then i else if w.headD false then k else j

def update (z : Control) (answer : Bool) : Config :=
  let r := z.1
  let c := z.2.2
  let i := r.2.1
  let j := r.2.2.1
  let k := r.2.2.2.1
  let b := r.2.2.2.2
  if c.out.isSome then c else
  if r.1 == 0 then ⟨i,c.x,c.y,none⟩ else
  if r.1 == 1 then ⟨i,b::c.x,c.y,none⟩ else
  if r.1 == 2 then ⟨i,c.x,b::c.y,none⟩ else
  if r.1 == 3 then ⟨popPC c.x i j k,c.x.tail,c.y,none⟩ else
  if r.1 == 4 then ⟨popPC c.y i j k,c.x,c.y.tail,none⟩ else
  if r.1 == 5 then ⟨if answer then j else i,c.x,c.y,none⟩ else
  if r.1 == 6 then ⟨if z.2.1 then j else i,c.x,c.y,none⟩ else
  if r.1 == 7 then ⟨c.pc,c.x,c.y,some b⟩ else
    ⟨c.pc,c.x,c.y,some answer⟩

theorem can_update : Can .time empty (fun z : Control × Bool => update z.1 z.2) := by
  have hc : Can .time empty (fun z : Control × Bool => z.1.2.2) := can_fst.snd.snd
  have hr : Can .time empty (fun z : Control × Bool => z.1.1) := can_fst.fst
  have i := hr.snd.fst
  have j := hr.snd.snd.fst
  have k := hr.snd.snd.snd.fst
  have b := hr.snd.snd.snd.snd
  have op (n : Nat) := hr.fst.eqNat (can_const n)
  have xp := hc.x.isEmpty.cond i (hc.x.head.cond k j)
  have yp := hc.y.isEmpty.cond i (hc.y.head.cond k j)
  exact hc.stopped.cond hc
    ((op 0).cond (can_running i hc.x hc.y)
    ((op 1).cond (can_running i (b.cons hc.x) hc.y)
    ((op 2).cond (can_running i hc.x (b.cons hc.y))
    ((op 3).cond (can_running xp hc.x.tail hc.y)
    ((op 4).cond (can_running yp hc.x hc.y.tail)
    ((op 5).cond (can_running (can_snd.cond j i) hc.x hc.y)
    ((op 6).cond (can_running (can_fst.snd.fst.cond j i) hc.x hc.y)
    ((op 7).cond (can_stopped hc.pc hc.x hc.y b)
      (can_stopped hc.pc hc.x hc.y can_snd)))))))))

def dispatch (O : Oracle) (z : Control) : Config := update z (request O z)

theorem uniform_dispatch : Uniform dispatch :=
  ((lift can_id).pair uniform_request).map can_update

theorem dispatch_step (O : Oracle) (M : Program) (b : Bool) (c : Config) :
    dispatch O (lookup (code M) c.pc,b,c) = step M O b c := by
  rw [lookup_code]
  rcases c with ⟨pc,x,y,_|d⟩
  · simp only [step]
    cases fetch M pc <;> first | rfl | (cases x <;> rfl) | (cases y <;> rfl)
  · rfl

end Audit.Universal
