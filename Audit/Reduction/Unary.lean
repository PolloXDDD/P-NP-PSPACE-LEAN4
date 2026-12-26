import Audit.Separation.Diagonal

/-! Versión literal del lenguaje unario del argumento. Fuera de 1* la
máquina rechaza sin consultar. La palabra vacía representa 1⁰. -/
namespace Audit.Reduction
open Machine Separation

def U (O : Oracle) : Language := fun x =>
  ∃ n, x = ones n ∧ ∃ w : Word, w.length = n ∧ O w = true

theorem unary_spec (O : Oracle) (x : Word) :
    U O x ↔ x = ones x.length ∧ ExistsLength O x := by
  constructor
  · rintro ⟨n,rfl,h⟩
    rw [ones_length]
    exact ⟨rfl,by simpa only [ExistsLength,ones_length] using h⟩
  · exact fun h => ⟨x.length,h.1,h.2⟩

theorem unary_ones (O : Oracle) (n : Nat) :
    U O (ones n) ↔ ∃ w : Word, w.length = n ∧ O w = true := by
  rw [unary_spec,ones_length,ExistsLength,ones_length,and_iff_right rfl]

theorem unary_empty (O : Oracle) : U O [] ↔ O [] = true := by
  change U O (ones 0) ↔ _
  simp [unary_ones]

def unaryProgram : Program :=
  [ .popX 4 8 1, .coin 2 3, .pushY false 0, .pushY true 0,
    .popY 7 5 6, .pushX false 4, .pushX true 4, .reply, .halt false ]

theorem unary_take (O : Oracle) (x y : Word) (r : Path) :
    run unaryProgram O r ⟨0,true::x,y,none⟩ 3 = ⟨0,x,r 1::y,none⟩ := by
  change run unaryProgram O (drop 2 r) ⟨if r 1 then 3 else 2,x,y,none⟩ 1 = _
  cases r 1 <;> rfl

theorem unary_collect (O : Oracle) (n : Nat) (y : Word) (r : Path) :
    run unaryProgram O r ⟨0,ones n,y,none⟩ (3*n+1) =
      ⟨4,[],(guesses (ones n) r).reverse ++ y,none⟩ := by
  induction n generalizing y r with
  | zero => rfl
  | succ n ih =>
    rw [show ones (n+1) = true :: ones n from List.replicate_succ,
      show 3*(n+1)+1 = 3+(3*n+1) by omega,run_add,unary_take,ih,
      guesses,List.reverse_cons,List.append_assoc]
    rfl

theorem unary_restore (O : Oracle) (x y : Word) (r : Path) :
    run unaryProgram O r ⟨4,x,y,none⟩ (2*y.length+1) =
      ⟨7,y.reverse ++ x,[],none⟩ := by
  induction y generalizing x r with
  | nil => rfl
  | cons b y ih =>
    rw [List.length_cons,Nat.mul_succ,List.reverse_cons,List.append_assoc]
    cases b <;> exact ih (_ :: x) (drop 2 r)

theorem unary_query (O : Oracle) (n : Nat) (r : Path) :
    run unaryProgram O r (start (ones n)) (5*n+2) =
      ⟨7,guesses (ones n) r,[],none⟩ := by
  rw [show 5*n+2 = (3*n+1)+(2*n+1) by omega,run_add,start,unary_collect,List.append_nil]
  have he := unary_restore O [] (guesses (ones n) r).reverse (drop (3*n+1) r)
  rw [List.length_reverse,guesses_length,ones_length,List.reverse_reverse,List.append_nil] at he
  exact he

theorem unary_output (O : Oracle) (n : Nat) (r : Path) :
    (run unaryProgram O r (start (ones n)) (5*n+3)).out =
      some (O (guesses (ones n) r)) := by
  rw [run_succ,unary_query]
  rfl

/-- La instrucción 7 es la única consulta del programa. Toda ejecución
sobre 1ⁿ la alcanza por primera vez en el instante 5n+2. -/
theorem unary_only_query (O : Oracle) (n : Nat) (r : Path) (t : Nat) :
    let c := run unaryProgram O r (start (ones n)) t
    (c.out = none ∧ usesOracle (fetch unaryProgram c.pc) = true) ↔ t = 5*n+2 := by
  constructor
  · rintro ⟨ho,hq⟩
    have hy : (run unaryProgram O r (start (ones n)) (t+1)).out =
        some (O (run unaryProgram O r (start (ones n)) t).x) := by
      let c := run unaryProgram O r (start (ones n)) t
      have hpc : fetch unaryProgram c.pc = .reply := by
        have hm : fetch unaryProgram c.pc ∈ unaryProgram := by
          unfold fetch at hq ⊢
          cases he : unaryProgram[c.pc]? with
          | none =>
            change usesOracle (unaryProgram[c.pc]?.getD _) = true at hq
            rw [he] at hq
            contradiction
          | some i => exact List.mem_of_getElem? he
        change usesOracle (fetch unaryProgram c.pc) = true at hq
        unfold unaryProgram at hq ⊢
        simp only [unaryProgram,List.mem_cons,List.not_mem_nil,or_false] at hm
        rcases hm with he|he|he|he|he|he|he|he|he <;> rw [he] at hq ⊢ <;>
          first | rfl | contradiction
      rw [run_succ]
      change (step unaryProgram O _ c).out = some (O c.x)
      change c.out = none at ho
      rw [step,ho,hpc]
      rfl
    by_cases hl : t < 5*n+2
    · have he := run_stable _ _ _ _ _ _ hy hl
      rw [unary_query] at he
      rw [← he] at hy
      contradiction
    · by_cases hg : 5*n+2 < t
      · rw [run_stable _ _ _ _ _ _ (unary_output O n r) hg,unary_output] at ho
        contradiction
      · omega
  · rintro rfl
    rw [unary_query]
    exact ⟨rfl,rfl⟩

theorem reject_nonunary (O : Oracle) (x y : Word) (r : Path) (h : x ≠ ones x.length) :
    ∃ t ≤ 3*x.length, (run unaryProgram O r ⟨0,x,y,none⟩ t).out = some false := by
  induction x generalizing y r with
  | nil => exact (h rfl).elim
  | cons b x ih =>
    cases b with
    | false => exact ⟨2,by simp; omega,rfl⟩
    | true =>
      have hx : x ≠ ones x.length := by
        intro he
        apply h
        rw [List.length_cons,show ones (x.length+1) = true :: ones x.length from
          List.replicate_succ]
        exact congrArg (List.cons true) he
      obtain ⟨t,ht,he⟩ := ih (r 1::y) (drop 3 r) hx
      exact ⟨3+t,by simp; omega,by rw [run_add,unary_take]; exact he⟩

def unaryClock : Poly := ⟨5,1⟩

theorem unary_clock (O : Oracle) (x : Word) (r : Path) :
    (run unaryProgram O r (start x) (unaryClock.eval x.length)).out =
      some (if x = ones x.length then O (guesses x r) else false) := by
  by_cases h : x = ones x.length
  · rw [ite_eq_left h]
    have he := unary_output O x.length r
    rw [← h] at he
    rw [run_stable _ _ _ _ _ _ he (by simp only [unaryClock,Poly.eval,Nat.pow_one]; omega)]
    exact he
  · obtain ⟨t,ht,he⟩ := reject_nonunary O x [] r h
    rw [ite_eq_right h,start,run_stable _ _ _ _ _ _ he
      (by simp only [unaryClock,Poly.eval,Nat.pow_one]; omega)]
    exact he

theorem unary_machine (O : Oracle) : NTime O (U O) unaryProgram unaryClock := by
  intro x
  refine ⟨fun r => ⟨_,unary_clock O x r⟩,?_⟩
  rw [unary_spec]
  constructor
  · rintro ⟨r,hr⟩
    rw [unary_clock,Option.some.injEq] at hr
    split at hr
    · exact ⟨by assumption,_,guesses_length x r,hr⟩
    · contradiction
  · rintro ⟨hx,w,hw,ha⟩
    obtain ⟨r,rfl⟩ := guesses_surj x w hw
    exact ⟨r,by rw [unary_clock,ite_eq_left hx,ha]⟩

theorem unary_in_NP (O : Oracle) : NPWith O (U O) :=
  ⟨unaryProgram,unaryClock,unary_machine O⟩

theorem unary_stage (i : Nat) :
    let p := enumerate i
    let n := challenge i
    (stage i).limit < n ∧ p.clock.eval n < 2^n ∧
      ¬ ((det p.program B (ones n) (p.clock.eval n)).out = some true ↔ U B (ones n)) := by
  obtain ⟨hn,hs,hf⟩ := stage_failure i
  refine ⟨hn,hs,fun h => hf ?_⟩
  exact h.trans ((unary_ones B _).trans (by rw [ExistsLength,ones_length]))

theorem unary_not_in_P : ¬ PWith B (U B) := by
  rintro ⟨M,p,h⟩
  let i := index ⟨M,p⟩
  have hi : enumerate i = ⟨M,p⟩ := enumerate_index _
  have ht := (unary_stage i).2.2
  rw [hi] at ht
  apply ht
  simpa only [ones_length] using (h (ones (challenge i))).2

theorem unary_separation : NPWith B (U B) ∧ ¬ PWith B (U B) ∧ PWith B ≠ NPWith B :=
  ⟨unary_in_NP B,unary_not_in_P,fun e => unary_not_in_P (e.symm ▸ unary_in_NP B)⟩

end Audit.Reduction
