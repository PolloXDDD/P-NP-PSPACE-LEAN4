import Audit.Cook.Hard
import Audit.Cook.Verifier
import Audit.QBF.MatrixSpace

/-! Completitud de SAT para la codificación binaria elegida en la auditoría. -/
namespace Audit.Cook
open Machine Compiler QBF

def parse : Word → Nat → Word × Nat
  | false :: w, i => parse w (i+1)
  | w,i => (w,i)

theorem parse_unary (n : Nat) (w : Word) (i : Nat) :
    parse (unary n w) i = (true :: w,i+n) := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    rw [unary,parse,ih]
    congr 1
    omega

theorem parse_inv (w u : Word) (n i : Nat) (he : parse w i = (true :: u,n)) :
    ∃ j, w = unary j u ∧ n = i+j := by
  induction w generalizing i with
  | nil => simp [parse] at he
  | cons b w ih =>
    cases b with
    | true =>
      obtain ⟨rfl,rfl⟩ : w = u ∧ i = n := by simpa [parse] using he
      exact ⟨0,rfl,rfl⟩
    | false =>
      obtain ⟨j,rfl,h⟩ := ih _ he
      exact ⟨j+1,rfl,by omega⟩

theorem unary_length (n : Nat) (w : Word) : (unary n w).length = n+1+w.length := by
  induction n with
  | zero => simp [unary,Nat.add_comm]
  | succ i ih => simp only [unary, List.length_cons, ih]; omega

def parsing (z : Word × Nat) : Bool := !z.1.isEmpty && !z.1.headD false
def advance (z : Word × Nat) : Word × Nat := (z.1.tail,z.2+1)

theorem parse_trace (w : Word) (i N : Nat) (h : width (w,i) ≤ N) :
    ∃ k ≤ w.length, Trace parsing advance N (w,i) (parse w i) k := by
  induction w generalizing i with
  | nil => exact ⟨0,Nat.zero_le _,Trace.done rfl h⟩
  | cons b w ih =>
    cases b
    · obtain ⟨k,hk,tr⟩ := ih (i+1) (by
        simp only [width_pair,width_nat,width_word,List.length_cons] at h ⊢
        omega)
      exact ⟨k+1,Nat.succ_le_succ hk,Trace.more rfl h tr⟩
    · exact ⟨0,Nat.zero_le _,Trace.done rfl h⟩

theorem can_parse : Can .time empty (fun x => parse x 0) := by
  refine (can_id.pair (can_const 0)).loop (test := parsing) (step := advance)
    (can_fst.isEmpty.not.and can_fst.head.not) (can_fst.tail.pair can_snd.succ)
    (2 * arg + 1) arg ?_
  intro w
  obtain ⟨k,hk,tr⟩ := parse_trace w 0 (2*w.length+1) (by simp)
  exact ⟨k,fun _ => hk,tr⟩

noncomputable def verify (z : Word × Word) : Bool :=
  let a := parse z.1 0
  a.1.headD false && Reader.check (a.1.tail,z.2.take a.2)

theorem can_verify : Can .time empty verify := by
  have hp : Can .time empty (fun z : Word × Word => parse z.1 0) := can_parse.comp can_fst
  exact hp.fst.head.and (Reader.can_check.comp (hp.fst.tail.pair (can_snd.take hp.snd)))

theorem verify_spec (x : Word) :
    (∃ y : Word, y.length = x.length ∧ verify (x,y) = true) ↔ SAT x := by
  constructor
  · rintro ⟨y,hy,h⟩
    unfold verify at h
    cases e : parse x 0 with
    | mk w n =>
      change (List.headD (parse x 0).1 false &&
        Reader.check ((parse x 0).1.tail, y.take (parse x 0).2)) = true at h
      rw [e,Bool.and_eq_true] at h
      rcases w with _ | ⟨_ | _,w⟩
      · exact (Bool.false_ne_true h.1).elim
      · exact (Bool.false_ne_true h.1).elim
      obtain ⟨j,hx,hn⟩ := parse_inv x w n 0 e
      rw [Nat.zero_add] at hn
      subst n
      have hle : j ≤ y.length := by rw [hy,hx,unary_length]; omega
      obtain ⟨m,hw,hs,hm⟩ := (Reader.check_spec w (y.take j)).mp h.2
      have hl : (y.take j).length = j := by simp [List.length_take, Nat.min_eq_left hle]
      rw [hl] at hs
      exact ⟨j,m,by rw [hx,hw]; rfl,hs,y.take j,hl,hm⟩
  · rintro ⟨n,m,rfl,hs,v,hv,hm⟩
    let w := write m []
    let y := v ++ List.replicate (1+w.length) false
    have hy : y.length = (encodeSAT n m).length := by
      simp only [y,w,encodeSAT,unary_length,List.length_append,List.length_replicate,hv]
      omega
    have ht : y.take n = v := by simp [y,← hv]
    refine ⟨y,hy,?_⟩
    simp only [verify,encodeSAT,parse_unary,Nat.zero_add,List.headD_cons,List.tail_cons,
      Bool.true_and,ht]
    exact (Reader.check_spec ..).mpr ⟨m,rfl,by rw [hv]; exact hs,hm⟩

theorem sat_in_NP : NP SAT := certificate_NP can_verify verify_spec

theorem sat_complete : CompleteFor NP SAT := ⟨sat_in_NP,sat_hard⟩

theorem hard_to_P {C : Class} {K : Language} (h : HardFor C K) (hK : P K) : Included C P := by
  classical
  let O : Oracle := fun w => decide (K w)
  have he : language O = K := by funext x; simp [language,O]
  rw [← he] at h hK
  have hi := hard_lower h
  rw [oracle_time_eq hK] at hi
  exact hi

theorem ordinary_iff_sat : P = NP ↔ P SAT := by
  constructor
  · intro h
    rw [h]
    exact sat_in_NP
  · intro h
    exact included_antisymm ordinary_chain.1 (hard_to_P sat_hard h)

end Audit.Cook
