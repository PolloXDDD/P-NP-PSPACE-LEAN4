import Audit.Transfer.Transcript

/-!
Compilación de la comprobación de transcripciones y criterio exacto
para la sustitución de NP relativa. Aquí el complemento es el complemento
clásico de un lenguaje, independiente de la negación de la lógica objeto.
-/
namespace Audit.Transfer.Transcript
open Machine Compiler

variable {O R : Oracle} {M : Program} {p : Clocks} {v : Tests} {q : Poly} {L : Language}

theorem can_bit : Can .time R bit := can_snd.fst.tail.head
theorem can_coin : Can .time R coin := can_snd.fst.head
theorem can_payload : Can .time R payload := can_snd.fst.tail.tail

theorem can_need (p : Clocks) : Can .time R (need p) := by
  have hl : Can .time R (fun s : State => s.1.x.length) := can_fst.x.length
  apply (can_bit.cond (hl.evalPoly (p true)) (hl.evalPoly (p false))).congr
  intro s
  unfold need
  cases bit s <;> rfl

theorem can_valid (p : Clocks) (hv : ∀ b, Can .time R (v b)) : Can .time R (valid p v) := by
  have hw : Can .time R (proofWord p) := can_payload.take (can_need p)
  have he : Can .time R (fun s : State => v (bit s) (s.1.x,proofWord p s)) := by
    have hq : Can .time R (fun s : State => (s.1.x,proofWord p s)) := can_fst.x.pair hw
    apply (can_bit.cond ((hv true).comp hq) ((hv false).comp hq)).congr
    intro s
    cases bit s <;> rfl
  exact (can_snd.snd.and (hw.length.eqNat (can_need p))).and he

theorem can_tick (M : Program) (p : Clocks) (hv : ∀ b, Can .time R (v b)) :
    Can .time R (tick M p v) := by
  have h (b : Bool) : Can .time R (fun s : State => step M (fun _ => b) (coin s) s.1) :=
    can_step (can_const b) M can_coin can_fst
  have ht : Can .time R (fun s : State => step M (fun _ => bit s) (coin s) s.1) := by
    apply (can_bit.cond (h true) (h false)).congr
    intro s
    cases bit s <;> rfl
  exact ht.pair ((can_payload.drop (can_need p)).pair (can_valid p hv))

def replay (M : Program) (p : Clocks) (v : Tests) (z : Word × Word) (t : Nat) :=
  play M p v (start z.1,z.2,true) t

theorem replay_size (M : Program) (p : Clocks) (v : Tests) (z : Word × Word) (t : Nat) :
    let s := replay M p v z t
    s.1.pc ≤ cap M ∧ space s.1 ≤ z.1.length + t ∧ s.2.1.length ≤ z.2.length := by
  induction t with
  | zero => exact ⟨Nat.zero_le _,Nat.le_refl _,Nat.le_refl _⟩
  | succ t ih =>
    let s := replay M p v z t
    obtain ⟨hp,hs,hw⟩ := ih
    change s.1.pc ≤ cap M at hp
    change space s.1 ≤ z.1.length+t at hs
    change s.2.1.length ≤ z.2.length at hw
    have he := step_pc M (fun _ => bit s) s.1 (coin s)
    have hl := space_step M (fun _ => bit s) s.1 (coin s)
    change (step M (fun _ => bit s) (coin s) s.1).pc ≤ cap M ∧
      space (step M (fun _ => bit s) (coin s) s.1) ≤ z.1.length + (t+1) ∧
      ((payload s).drop (need p s)).length ≤ z.2.length
    simp only [payload,List.length_drop,List.length_tail]
    omega

theorem can_replay (M : Program) (p : Clocks) (hv : ∀ b, Can .time R (v b)) :
    Can .time R (fun z : (Word × Word) × Nat => replay M p v z.1 z.2) := by
  have h0 : Can .time R (fun z : Word × Word => (start z.1,z.2,true)) :=
    (can_start.comp can_fst).pair (can_snd.pair (can_const true))
  refine can_recurse (replay M p v) h0 ((can_tick M p hv).comp can_snd.snd)
    (fun _ _ => rfl) (num (4*cap M) + 4*arg + 17) ?_
  rintro ⟨x,w⟩ t
  obtain ⟨hp,hs,hw⟩ := replay_size M p v (x,w) t
  let z := replay M p v (x,w) t
  change width z ≤ 4*cap M + 4*(width (x,w)+t) + 17
  rw [show z = (z.1,z.2.1,z.2.2) from rfl,width_pair,width_pair z.2.1,width_config,
    width_word,width_bool,width_pair,width_word,width_word]
  change z.1.pc ≤ _ at hp
  change space z.1 ≤ x.length+t at hs
  change z.2.1.length ≤ w.length at hw
  omega

def cost (p : Clocks) (q : Poly) (x : Word) :=
  q.eval x.length * block p (x.length+q.eval x.length)

def check (M : Program) (p : Clocks) (v : Tests) (q : Poly) (z : Word × Word) : Bool :=
  let s := replay M p v z (q.eval z.1.length)
  s.2.2 && s.1.out.getD false

theorem can_cost (p : Clocks) (q : Poly) : Can .time R (cost p q) := by
  have ht : Can .time R (fun x : Word => q.eval x.length) := can_length.evalPoly q
  have h := can_length.add ht
  exact ht.mul (((can_const (2 : Nat)).add (h.evalPoly (p false))).add (h.evalPoly (p true)))

theorem can_check (M : Program) (p : Clocks) (q : Poly) (hv : ∀ b, Can .time R (v b)) :
    Can .time R (check M p v q) := by
  have h := (can_replay M p hv).comp (can_id.pair (can_fst.length.evalPoly q))
  exact h.snd.snd.and h.fst.result

theorem check_spec (h : Correct O p v) (hm : NTime O L M q) :
    Certificates L (cost p q) (check M p v q) := by
  intro x
  rw [← (hm x).2]
  simp only [check,replay,Bool.and_eq_true]
  constructor
  · rintro ⟨y,_,hv,ho⟩
    obtain ⟨_,r,he⟩ := sound h _ _ hv
    rw [he] at ho
    exact ⟨r,(bool_out ((hm x).1 r)).mp ho⟩
  · rintro ⟨r,hr⟩
    let t := q.eval x.length
    obtain ⟨w,hw,hh⟩ := complete h M (start x) r (x.length+t) t (Nat.le_refl _)
    let z := List.replicate (cost p q x - w.length) false
    refine ⟨w++z,?_,?_⟩
    · change w.length ≤ cost p q x at hw
      rw [List.length_append,show z.length = cost p q x - w.length from List.length_replicate]
      omega
    · rw [hh z]
      exact ⟨rfl,(bool_out ((hm x).1 r)).mpr hr⟩

theorem substitute (h : Correct O p v) (hv : ∀ b, Can .time R (v b)) :
    Included (NPWith O) (NPWith R) := by
  rintro L ⟨M,q,hm⟩
  exact certificate_length (can_cost p q) (can_check M p q hv) (check_spec h hm)

end Audit.Transfer.Transcript

namespace Audit.Transfer
open Machine Compiler Transcript

def negative (O : Oracle) : Language := fun x => O x = false

theorem negative_iff (O : Oracle) (x : Word) : negative O x ↔ ¬ language O x := by
  unfold language negative
  cases O x <;> simp

theorem NP_inclusion_iff (O R : Oracle) :
    Included (NPWith O) (NPWith R) ↔ NPWith R (language O) ∧ NPWith R (negative O) := by
  constructor
  · intro h
    have hn : PWith O (negative O) := can_query.not.time_decides
      (fun x => by unfold negative; simp)
    exact ⟨h (P_subset_NP O (oracle_in_P O)),h (P_subset_NP O hn)⟩
  · rintro ⟨hy,hn⟩
    obtain ⟨a,f,hf,he⟩ := NP_certificates.mp hy
    obtain ⟨b,g,hg,hk⟩ := NP_certificates.mp hn
    let p := fun i : Bool => if i then a else b
    let v := fun i : Bool => if i then f else g
    exact substitute (O := O) (p := p) (v := v)
      (fun i => by cases i; exact hk; exact he) (fun i => by cases i; exact hg; exact hf)

theorem NP_zero_iff (O : Oracle) :
    NPWith O = NP ↔ NP (language O) ∧ NP (negative O) := by
  unfold NP
  rw [← NP_inclusion_iff O empty]
  refine ⟨fun e => by rw [e]; exact fun _ h => h,fun h => included_antisymm h ?_⟩
  intro L hL
  obtain ⟨M,p,_,hM⟩ := NP_lift O hL
  exact ⟨M,p,hM⟩

end Audit.Transfer
