import Audit.Hierarchy.Linear

/-! Lectura, escritura y repetición en espacio lineal. -/
namespace Audit.Hierarchy
open Machine Compiler

variable {α β : Type} [Data α] [Data β] {O : Oracle}

theorem lin_cons (b : Bool) : Linear O (fun w : Word => b :: w) := by
  apply fromTime (.push .x b) 1
  exact fun w y => (push_exec O ⟨w,y⟩ .x b).weaken (by simp [Resource.cost])

theorem Linear.cons {f : α → Bool} {g : α → Word} (h : Linear O f) (k : Linear O g) :
    Linear O (fun x => f x :: g x) :=
  (h.cond ((lin_cons true).comp k) ((lin_cons false).comp k)).congr
    (by intro x; cases f x <;> rfl)

theorem lin_tail : Linear O (fun w : Word => w.tail) := by
  apply fromTime (popX (fun _ => .skip)) 2
  rintro (_ | ⟨b,w⟩) y
  · exact popX_nil (f := fun _ => .skip) (skip_exec ..)
  · exact (popX_exec (b := b) (f := fun _ => .skip) (skip_exec ..)).weaken
      (by simp only [Resource.cost,Resource.join]; omega)

theorem lin_head (f : Option Bool → Bool) : Linear O (fun w : Word => f w.head?) := by
  let k := fun o => Cmd.seq (clear .x) (.push .x (f o))
  apply fromTime (popX k) 4
  rintro (_ | ⟨b,w⟩) y
  · exact popX_nil (f := k) ((clear_exec O .x [] y).seq (push_exec O _ .x (f none)))
  · apply (popX_exec (b := b) (f := k)
      ((clear_exec O .x w y).seq (push_exec O _ .x (f (some b))))).weaken
    simp only [Resource.cost,Resource.join,width_word,List.length_cons]
    omega

theorem Linear.tail {f : α → Word} (h : Linear O f) : Linear O (fun x => (f x).tail) :=
  lin_tail.comp h

theorem Linear.head {f : α → Word} (h : Linear O f) :
    Linear O (fun x => (f x).headD false) :=
  ((lin_head (fun o => o.getD false)).comp h).congr (by intro x; cases f x <;> rfl)

theorem Linear.isEmpty {f : α → Word} (h : Linear O f) : Linear O (fun x => (f x).isEmpty) :=
  ((lin_head Option.isNone).comp h).congr (by intro x; cases f x <;> rfl)

theorem lin_query : Linear O O := by
  let k := fun (o : Option Bool) => Cmd.seq (clear .x) (.push .x (o.getD false))
  apply fromTime (.branch .query never k) 4
  intro w y
  have he : Test.read O .query ⟨w,y⟩ = (some (O w),⟨w,y⟩) := rfl
  apply (exit_exec (again := never) (f := k) he rfl
    ((clear_exec O .x w y).seq (push_exec O _ .x (O w)))).weaken
  simp only [Resource.cost,Resource.join,width_word]
  omega

theorem Linear.succ {f : α → Nat} (h : Linear O f) : Linear O (fun x => f x + 1) :=
  ((lin_cons false).comp (lin_bits.comp h)).decode (fun _ => (List.replicate_succ ..).symm)

theorem Linear.pred {f : α → Nat} (h : Linear O f) : Linear O (fun x => f x - 1) :=
  (lin_bits.comp h).tail.decode (by
    intro x
    change (List.replicate (f x) false).tail = List.replicate (f x - 1) false
    cases f x <;> simp [List.replicate_succ])

theorem Linear.isZero {f : α → Nat} (h : Linear O f) : Linear O (fun x => f x == 0) :=
  (lin_bits.comp h).isEmpty.congr (by
    intro x
    change (List.replicate (f x) false).isEmpty = _
    cases f x <;> simp [List.replicate_succ])

/-- Esta versión permite que la cota sobre el estado dependa de un
presupuesto externo, por ejemplo el espacio construible T(|x|). -/
theorem bounded_loop {init finish : α → β} {test : β → Bool} {step : β → β}
    (hi : Linear O init) (ht : Linear O test) (hs : Linear O step) (size : α → Nat)
    (proof : ∀ a, ∃ n, Trace test step (size a) (init a) (finish a) n) :
    ∃ c : Cmd, ∃ k : Nat, ∀ a,
      Works .space O c a (finish a) (k * (width a + size a + 1)) := by
  have hb : Linear O (loopBody test step) :=
    ht.cond ((lin_cons true).comp (lin_bits.comp hs)) ((lin_cons false).comp lin_bits)
  obtain ⟨c,i,hc⟩ := hb
  obtain ⟨d,j,hd⟩ := hi
  refine ⟨.seq d (.seq (.push .x true) (Compiler.loop c)),i+j+4,?_⟩
  intro a y
  obtain ⟨n,tr⟩ := proof a
  have he := loop_exec (p := num i * (arg+1)) hc tr y
  have hh := (push_exec O ⟨bits (init a),y⟩ .x true).from_time .space
  apply ((hd a y).seq (hh.seq he)).weaken
  have hsize : (bits (init a)).length ≤ size a := tr.initial
  have h1 := Nat.mul_le_mul_left i (show size a+1 ≤ width a + size a+1 by omega)
  have h2 := Nat.mul_le_mul_left j (show width a+1 ≤ width a + size a+1 by omega)
  change max (y.length + j * (width a+1)) (max ((bits (init a)).length + y.length + 1)
    (y.length + (size a + i * (size a + 1) + 3))) ≤
      y.length + (i+j+4) * (width a + size a + 1)
  rw [Nat.add_mul (i+j) 4,Nat.add_mul i j]
  omega

theorem Linear.loop {init finish : α → β} {test : β → Bool} {step : β → β}
    (hi : Linear O init) (ht : Linear O test) (hs : Linear O step) (K : Nat)
    (proof : ∀ a, ∃ n, Trace test step (K*(width a+1)) (init a) (finish a) n) :
    Linear O finish := by
  obtain ⟨c,k,hk⟩ := bounded_loop hi ht hs (fun a => K*(width a+1)) proof
  refine ⟨c,k*(K+1),fun a => (hk a).weaken ?_⟩
  rw [Nat.mul_assoc,Nat.succ_mul K]
  apply Nat.mul_le_mul_left
  omega

end Audit.Hierarchy
