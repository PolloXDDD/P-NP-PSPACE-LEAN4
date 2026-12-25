import Audit.Classes

/-!
Reducción muchos-a-uno en tiempo polinómico. Una máquina ordinaria debe
escribir la imagen en x. Se carga el coste de calcularla y el de consultar.
-/
namespace Audit.Machine

def Transduces (M : Program) (p : Poly) (f : Word → Word) : Prop :=
  ∀ x, Halts (det M empty x (p.eval x.length)) ∧
       (det M empty x (p.eval x.length)).x = f x

def Reduces (L K : Language) : Prop :=
  ∃ (M : Program) (p : Poly) (f : Word → Word),
    noOracle M ∧ Transduces M p f ∧ ∀ x, L x ↔ K (f x)

def HardFor (C : Class) (K : Language) : Prop := ∀ ⦃L⦄, C L → Reduces L K

def CompleteFor (C : Class) (K : Language) : Prop := C K ∧ HardFor C K

/-- Se sustituye la parada del transductor por una parada con consulta.
La instrucción ask ordinaria equivale a seguir la rama negativa. -/
def endQuery : Instr → Instr
  | .ask j _ => .jump j
  | .halt _ => .reply
  | i => i

def answerAtEnd (O : Oracle) (c : Config) : Config :=
  { c with out := c.out.map (fun _ => O c.x) }

theorem execute_endQuery (O : Oracle) (b : Bool) (pc : Nat) (x y : Word) (i : Instr) :
    execute O b ⟨pc, x, y, none⟩ (endQuery i) =
    answerAtEnd O (execute empty b ⟨pc, x, y, none⟩ i) := by
  cases i <;> first | rfl | (cases x <;> rfl) | (cases y <;> rfl)

theorem step_endQuery (M : Program) (O : Oracle) (b : Bool) (c : Config) :
    step (M.map endQuery) O b (answerAtEnd O c) =
    answerAtEnd O (step M empty b c) := by
  rcases c with ⟨pc, x, y, _ | a⟩
  · change execute O b ⟨pc, x, y, none⟩ (fetch (M.map endQuery) pc) = _
    rw [fetch_map _ _ _ (fun _ => rfl), execute_endQuery]
    rfl
  · rfl

theorem run_endQuery (M : Program) (O : Oracle) (r : Path) (c : Config) (t : Nat) :
    run (M.map endQuery) O r (answerAtEnd O c) t =
    answerAtEnd O (run M empty r c t) := by
  induction t with
  | zero => rfl
  | succ t ih => rw [run_succ, run_succ, ih, step_endQuery]

theorem det_endQuery (M : Program) (O : Oracle) (x : Word) (t : Nat) :
    det (M.map endQuery) O x t = answerAtEnd O (det M empty x t) :=
  run_endQuery M O zeros (start x) t

theorem transducer_query {M : Program} {p : Poly} {f : Word → Word}
    (h : Transduces M p f) (O : Oracle) (x : Word) :
    (det (M.map endQuery) O x (p.eval x.length)).out = some (O (f x)) := by
  obtain ⟨⟨b, hb⟩, hx⟩ := h x
  rw [det_endQuery]
  simp only [answerAtEnd, hb, Option.map_some, hx]

theorem reduction_in_P {O : Oracle} {L : Language} (h : Reduces L (language O)) :
    PWith O L := by
  obtain ⟨M, p, f, _, ht, hr⟩ := h
  refine ⟨M.map endQuery, p, fun x => ?_⟩
  have hq := transducer_query ht O x
  refine ⟨⟨_, hq⟩, ?_⟩
  rw [hq, Option.some.injEq]
  exact (hr x).symm

theorem hard_lower {C : Class} {O : Oracle} (h : HardFor C (language O)) :
    Included C (PWith O) := fun _ hL => reduction_in_P (h hL)

/-- De la dureza se obtiene esta dirección. La simulación en sentido inverso
no está incluida en la definición de completitud. -/
theorem complete_lower {O : Oracle} (h : CompleteFor PSPACE (language O)) :
    Included PSPACE (PWith O) := hard_lower h.2

end Audit.Machine
