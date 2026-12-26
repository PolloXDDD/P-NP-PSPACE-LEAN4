import Audit.Universal.Read

/-! Un intérprete universal de tiempo acotado. La entrada incluye un
reloj unario y el prefijo de la rama. La salida es la configuración
completa del programa interpretado en el instante elegido. -/
namespace Audit.Universal
open Machine Compiler

abbrev Job := Program × Word × Word
abbrev State := Counter Job Config

def snapshot (O : Oracle) (a : Job) (i : Nat) :=
  run a.1 O (pathOf a.2.2) (start a.2.1) i

def instruction (a : Job × Nat × Config) : Control :=
  (lookup (code a.1.1) a.2.2.pc,pathOf a.1.2.2 a.2.1,a.2.2)

def tick (O : Oracle) (a : Job × Nat × Config) : Config :=
  dispatch O (instruction a)

theorem can_instruction : Can .time empty instruction :=
  (can_lookup.comp ((can_bits.comp can_fst.fst).pair can_snd.snd.pc)).pair
    ((can_fst.snd.snd.atD can_snd.fst).pair can_snd.snd)

theorem uniform_tick : Uniform tick := uniform_dispatch.pre can_instruction

theorem snapshot_step (O : Oracle) (a : Job) (i : Nat) :
    snapshot O a (i+1) = tick O (a,i,snapshot O a i) := by
  unfold snapshot
  rw [run_succ]
  exact (dispatch_step ..).symm

theorem snapshot_width (O : Oracle) (a : Job) (i : Nat) :
    width (snapshot O a i) ≤ 2 * (width a + i) + 7 := by
  rcases a with ⟨M,x,w⟩
  change width (run M O (pathOf w) (start x) i) ≤ 2 * (width (M,x,w) + i) + 7
  rw [width_config,width_pair,width_pair,width_program,width_word,width_word]
  have h1 := run_pc M O x (pathOf w) i
  have h2 : space (run M O (pathOf w) (start x) i) ≤ x.length + i := space_run ..
  have h3 := code_bound M
  omega

def init (z : Job × Nat) : State := (z.1,z.2,0,start z.1.2.1)

def finish (O : Oracle) (z : Job × Nat) : State := (z.1,0,z.2,snapshot O z.1 z.2)

theorem can_init : Can .time empty init :=
  can_fst.pair (can_snd.pair ((can_const 0).pair (can_start.comp can_fst.snd.fst)))

theorem uniform_advance : Uniform (fun O => advance (tick O)) := by
  have ha : Can .time empty (fun s : State => (s.1,s.2.2)) := can_fst.pair can_snd.snd
  have hb : Can .time empty (fun s : State => s.2.1-1) := can_snd.fst.pred
  have hc : Can .time empty (fun s : State => s.2.2.1+1) := can_snd.snd.fst.succ
  exact (lift can_fst).pair ((lift hb).pair ((lift hc).pair (uniform_tick.pre ha)))

theorem uniform_finish : Uniform finish := by
  refine iterate can_init can_snd.fst.isZero.not uniform_advance (4 * arg + 10) arg ?_
  rintro O ⟨a,n⟩
  have he : width (a,n) = 2 * width a + 1 + n := by simp
  let K := 4 * width (a,n) + 10 - (2 * width a + 2*n+3)
  have hb : ∀ i ≤ 0+n, width (snapshot O a i) ≤ K := by
    intro i hi
    exact Nat.le_trans (snapshot_width O a i) (by unfold K; omega)
  have tr := recursion_trace (snapshot O) (tick O) (snapshot_step O) a 0 n K hb
  rw [show 2 * width a + 2*(0+n)+3+K = 4*width (a,n)+10 by unfold K; omega,Nat.zero_add] at tr
  exact ⟨n,show n ≤ width (a,n) by omega,tr⟩

theorem uniform_snapshot : Uniform (fun O (z : Job × Nat) => snapshot O z.1 z.2) :=
  uniform_finish.map can_snd.snd.snd

/-- Conversión de un fragmento en una máquina con salida en la pila x.
El polinomio y el programa dependen solo del fragmento y de su cota. -/
theorem realize (c : Cmd) (b : Bound) :
    ∃ (D : Program) (p : Poly), ∀ {α β : Type} [Data α] [Data β] (O : Oracle) (a : α) (v : β),
      Works .time O c a v (b (width a)) →
      let y := det D O (bits a) (p.eval (width a))
      Halts y ∧ y.x = bits v := by
  obtain ⟨p,hp⟩ := (b+1).poly
  refine ⟨transduce c,p,?_⟩
  intro α β _ _ O a v hv
  have hm := at_self (transduce c)
  unfold transduce at hm
  have hr := hm.right_emit.head
  rw [Nat.zero_add] at hr
  obtain ⟨t,he,ht,_⟩ := hv [] hm.left
  have ho : run (transduce c) O zeros (start (bits a)) (t+1) =
      ⟨c.size,bits v,[],some false⟩ := by
    rw [run_succ]
    unfold transduce start
    rw [show (⟨0,bits a,[],none⟩ : Config) = (Tapes.atPC ⟨bits a,[]⟩ 0) from rfl,he]
    change execute O false _ (fetch _ c.size) = _
    rw [hr]
    rfl
  have hle : t+1 ≤ p.eval (width a) := Nat.le_trans (Nat.add_le_add_right (ht rfl) 1) (hp _)
  have hh : (det (transduce c) O (bits a) (t+1)).out = some false := congrArg Config.out ho
  dsimp only [det]
  rw [run_stable _ _ _ _ _ _ hh hle,ho]
  exact ⟨⟨false,rfl⟩,rfl⟩

/-- La misma máquina produce los datos codificados para cualquier O. -/
theorem transducer {α β : Type} [Data α] [Data β] {f : Oracle → α → β} (h : Uniform f) :
    ∃ (D : Program) (p : Poly), ∀ O a,
      let y := det D O (bits a) (p.eval (width a))
      Halts y ∧ y.x = bits (f O a) := by
  obtain ⟨c,b,hb⟩ := h
  obtain ⟨D,p,hd⟩ := realize c b
  exact ⟨D,p,fun O a => hd O a _ (hb O a)⟩

def input (M : Program) (x : Word) (r : Path) (t : Nat) : Word :=
  bits (((M,x,pathPrefix r t) : Job),t)

theorem input_size (M : Program) (x : Word) (r : Path) (t : Nat) :
    (input M x r t).length = 4*(code M).length + 4*x.length + 3*t + 5 := by
  change width (((M,x,pathPrefix r t) : Job),t) = _
  simp only [width_pair,width_word,width_program,width_nat,pathPrefix_length]
  omega

def Simulates (D : Program) (p : Poly) (R O : Oracle) : Prop :=
  ∀ M x r t, let z := input M x r t
    let y := det D R z (p.eval z.length)
    Halts y ∧ y.x = bits (run M O r (start x) t)

theorem universal_simulator : ∃ (D : Program) (p : Poly), ∀ O, Simulates D p O O := by
  obtain ⟨D,p,h⟩ := transducer uniform_snapshot
  refine ⟨D,p,fun O M x r t => ?_⟩
  have he := h O ((M,x,pathPrefix r t),t)
  have hr : snapshot O (M,x,pathPrefix r t) t = run M O r (start x) t :=
    run_paths M O x _ r t (fun _ hi => prefix_agrees r hi)
  rw [hr] at he
  exact he

end Audit.Universal
