import Audit.Cook.Guess
import Audit.Compiler.Realization

/-! Composición de la fase no determinista con un verificador determinista.
Una vez en el verificador, ningún salto regresa a las elecciones. -/
namespace Audit.Cook
open Machine Compiler

def Safe (p : Nat) : Instr → Prop
  | .jump k | .pushX _ k | .pushY _ k => p ≤ k
  | .popX i j k | .popY i j k => p ≤ i ∧ p ≤ j ∧ p ≤ k
  | .ask i j => p ≤ i ∧ p ≤ j
  | .coin _ _ => False
  | .halt _ | .reply => True

def Clean (p : Nat) (M : Program) : Prop := ∀ i ∈ M, Safe p i

theorem safe_test {p : Nat} (t : Test) (k : Option Bool → Nat) (h : ∀ o, p ≤ k o) :
    Safe p (t.instr k) := by
  cases t
  · exact ⟨h _,h _,h _⟩
  · exact ⟨h _,h _,h _⟩
  · exact ⟨h _,h _⟩
  · exact h _

theorem Clean.append {p : Nat} {M D : Program} (h : Clean p M) (k : Clean p D) :
    Clean p (M++D) := by
  intro i hi
  exact (List.mem_append.mp hi).elim (h i) (k i)

theorem clean_emit (c : Cmd) {p i k : Nat} (hi : p ≤ i) (hk : p ≤ k) :
    Clean p (c.emit i k) := by
  induction c generalizing i k with
  | skip =>
    intro a ha
    simp [Cmd.emit] at ha
    subst a
    exact hk
  | push s b =>
    intro a ha
    simp [Cmd.emit] at ha
    subst a
    cases s <;> exact hk
  | seq a b ha hb => exact (ha hi (by omega)).append (hb (by omega) hk)
  | branch t r f ih =>
    have he (o : Option Bool) : p ≤ Cmd.addr f i o := by
      rcases o with _ | (_ | _) <;> simp only [Cmd.addr] <;> omega
    have h (o : Option Bool) := ih o (he o)
      (show p ≤ if r o then i else k by split <;> assumption)
    intro a ha
    rw [Cmd.emit] at ha
    cases ha with
    | head => exact safe_test t _ he
    | tail _ ha => exact ((h none).append ((h (some false)).append (h (some true)))) _ ha

theorem safe_execute {p : Nat} {i : Instr} {c : Config} (hi : Safe p i) (hc : p ≤ c.pc)
    (O : Oracle) (b : Bool) :
    p ≤ (execute O false c i).pc ∧ execute O false c i = execute O b c i := by
  cases i <;> simp only [Safe, execute, and_true] at *
  all_goals first | contradiction | omega | (split <;> (try simp only) <;> first | omega | (split <;> omega))

theorem safe_step {D : Program} {c : Config} (h : Clean 9 D) (hc : 9 ≤ c.pc)
    (O : Oracle) (b : Bool) :
    9 ≤ (step (guess ++ D) O false c).pc ∧
      step (guess ++ D) O false c = step (guess ++ D) O b c := by
  have hi : Safe 9 (fetch (guess ++ D) c.pc) := by
    rw [fetch, List.getElem?_append_right (show guess.length ≤ c.pc from hc)]
    cases he : D[c.pc - guess.length]? with
    | none => exact hc
    | some i => exact h i (List.mem_of_getElem? he)
  unfold step
  cases c.out
  · exact safe_execute hi hc O b
  · exact ⟨hc,rfl⟩

theorem safe_run {D : Program} {c : Config} (h : Clean 9 D) (hc : 9 ≤ c.pc)
    (O : Oracle) (r : Path) (n : Nat) :
    run (guess ++ D) O r c n = run (guess ++ D) O zeros c n := by
  induction n generalizing r c with
  | zero => rfl
  | succ n ih =>
    obtain ⟨hle,he⟩ := safe_step h hc O (r 0)
    rw [run,run,← he,ih hle]
    rfl

def verifier (c : Cmd) : Program := c.emit 9 (9+c.size) ++ returns (9+c.size)

theorem clean_verifier (c : Cmd) : Clean 9 (verifier c) := by
  apply (clean_emit c (Nat.le_refl 9) (by omega)).append
  intro i hi
  simp [returns] at hi
  rcases hi with rfl | rfl | rfl <;> simp [Safe] <;> omega

theorem verify_moves {O : Oracle} {c : Cmd} {w : Word} {b : Bool} {m : Nat}
    (h : Works .time O c w b m) :
    ∃ t ≤ m+3, (run (guess ++ verifier c) O zeros ⟨9,w,[],none⟩ t).out = some b := by
  have ha : At (guess ++ verifier c) 9 (verifier c) :=
    (at_self (guess ++ verifier c)).right
  unfold verifier at ha
  obtain ⟨t,ht,hb,_⟩ := (h [] ha.left).thenDo (return_moves .time O ha.right_emit b)
  exact ⟨t,hb rfl,congrArg Config.out ht⟩

theorem guess_verify {O : Oracle} {c : Cmd} {f : Word × Word → Bool} {p : Bound}
    (h : ∀ z : Word, Works .time O c z (f (splitWord z)) (p (width z)))
    (x : Word) (r : Path) (N : Nat) (hle : 8*x.length+2 + (p (2*x.length)+3) ≤ N) :
    (run (guess ++ verifier c) O r (start x) N).out = some (f (x,choices x r)) := by
  have he := h (weave x (choices x r))
  rw [split_weave (choices_length ..),width_word,weave_length (choices_length ..)] at he
  obtain ⟨t,ht,ho⟩ := verify_moves he
  have hh : (run (guess ++ verifier c) O r (start x) (8*x.length+2+t)).out =
      some (f (x,choices x r)) := by
    rw [run_add,after_guess,safe_run (clean_verifier c) (Nat.le_refl 9)]
    exact ho
  rw [run_stable _ _ _ _ _ _ hh (by omega)]
  exact hh

theorem certificate_NP {O : Oracle} {L : Language} {f : Word × Word → Bool}
    (hf : Can .time O f)
    (he : ∀ x : Word, (∃ y : Word, y.length = x.length ∧ f (x,y) = true) ↔ L x) :
    NPWith O L := by
  obtain ⟨c,p,h⟩ := hf.comp can_splitWord
  obtain ⟨q,hq⟩ := (8 * arg + 2 + (p.after (2 * arg) + 3)).poly
  refine ⟨guess ++ verifier c,q,fun x => ?_⟩
  have out (r : Path) := guess_verify (f := f) h x r (q.eval x.length) (hq _)
  refine ⟨fun r => ⟨_,out r⟩,?_⟩
  rw [← he x]
  constructor
  · rintro ⟨r,hr⟩
    rw [out,Option.some.injEq] at hr
    exact ⟨_,choices_length x r,hr⟩
  · rintro ⟨y,hy,hf⟩
    obtain ⟨r,rfl⟩ := choices_cover hy
    exact ⟨r,by rw [out,hf]⟩

end Audit.Cook
