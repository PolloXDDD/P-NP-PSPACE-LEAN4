import Audit.SAT

/-! La ejecución de SAT emite exactamente una consulta. Se comprueba su
contenido para cualquier oráculo, independientemente de su respuesta. -/
namespace Audit.QBF
open Machine

def Asks (O : Oracle) (x : Word) (i : Nat) : Prop :=
  let c := det satProgram O x i
  c.out = none ∧ usesOracle (fetch satProgram c.pc) = true

theorem query_code : satProgram =
    [.popX 3 1 2, .pushY false 0, .pushX true 3, .popY 6 4 4,
      .pushX false 5, .pushX false 3, .reply] := rfl

theorem fetched (pc : Nat) : fetch satProgram pc ∈ satProgram ∨
    fetch satProgram pc = .jump pc := by
  rw [fetch]
  cases h : satProgram[pc]? with
  | none => exact Or.inr rfl
  | some i => exact Or.inl (List.mem_of_getElem? h)

theorem instruction_cases (O : Oracle) (c : Config) (h : c.out = none) :
    let i := fetch satProgram c.pc
    (usesOracle i = true ∧ i = .reply) ∨
      (usesOracle i = false ∧ (execute O false c i).out = none) := by
  dsimp only
  cases fetched c.pc with
  | inr he =>
    rw [he]
    exact Or.inr ⟨rfl,h⟩
  | inl hi =>
    rw [query_code] at hi ⊢
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hi
    rcases hi with e | e | e | e | e | e | e <;> rw [e]
    all_goals first | exact Or.inl ⟨rfl,rfl⟩ | exact Or.inr ⟨rfl,h⟩ |
      (right; constructor; · rfl
       simp only [execute]; split <;> exact h)

variable {O : Oracle} {x : Word} {i j : Nat}

theorem query_stops (h : Asks O x i) :
    det satProgram O x (i+1) =
      {det satProgram O x i with out := some (O (det satProgram O x i).x)} := by
  let c := det satProgram O x i
  have hr : c.out = none := h.1
  have hi : fetch satProgram c.pc = .reply := by
    rcases instruction_cases O c hr with ⟨_,he⟩ | ⟨he,_⟩
    · exact he
    · exact (Bool.false_ne_true (he.symm.trans h.2)).elim
  rw [det,run_succ]
  change step satProgram O false c = _
  rw [step,hr]
  change execute O false c (fetch satProgram c.pc) = _
  rw [hi]
  rfl

theorem query_before_halt {t : Nat} (h : Halts (det satProgram O x t)) :
    ∃ i < t, Asks O x i := by
  induction t with
  | zero =>
    obtain ⟨b,hb⟩ := h
    contradiction
  | succ t ih =>
    cases he : (det satProgram O x t).out with
    | some b =>
      obtain ⟨i,hi,ha⟩ := ih ⟨b,he⟩
      exact ⟨i,Nat.lt_succ_of_lt hi,ha⟩
    | none =>
      rcases instruction_cases O _ he with ⟨ha,_⟩ | ⟨_,hn⟩
      · exact ⟨t,Nat.lt_succ_self _,he,ha⟩
      · obtain ⟨b,hb⟩ := h
        rw [det,run_succ] at hb
        change (step satProgram O false (det satProgram O x t)).out = some b at hb
        rw [step,he] at hb
        cases hn.symm.trans hb

theorem no_second_query (h : Asks O x i) (hl : i < j) : ¬ Asks O x j := by
  intro h'
  have he : (det satProgram O x (i+1)).out = some (O (det satProgram O x i).x) :=
    congrArg Config.out (query_stops h)
  have hj : (det satProgram O x j).out = none := h'.1
  unfold det at hj
  rw [run_stable _ _ _ _ _ _ he hl] at hj
  cases hj.symm.trans he

theorem exactly_one_query (O : Oracle) (x : Word) :
    ∃ i < budget.eval x.length, Asks O x i ∧ (det satProgram O x i).x = expand x ∧
      ∀ j, Asks O x j → j = i := by
  obtain ⟨i,hi,ha⟩ := query_before_halt (O := O) (x := x) ⟨_,program_output O x⟩
  refine ⟨i,hi,ha,?_,?_⟩
  · have he : (det satProgram O x (i+1)).out = some (O (det satProgram O x i).x) :=
      congrArg Config.out (query_stops ha)
    have hx : (det satProgram O x (budget.eval x.length)).x = expand x := by
      rw [satProgram,det_endQuery,transducer_run]
      rfl
    have ht : det satProgram O x (budget.eval x.length) = det satProgram O x (i+1) :=
      run_stable _ _ _ _ _ _ he hi
    rw [ht,query_stops ha] at hx
    exact hx
  · intro j hj
    exact Nat.le_antisymm (Nat.le_of_not_lt (fun h => no_second_query ha h hj))
      (Nat.le_of_not_lt (fun h => no_second_query hj h ha))

end Audit.QBF
