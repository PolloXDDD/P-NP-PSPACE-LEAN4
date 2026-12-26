import Audit.Universal.Erase
import Audit.Compiler.Nondeterminism

/-!
Realizabilidad uniforme con programa, direcciones y polinomio anteriores
a la cuantificación sobre O. La elección de O solo afecta a la ejecución.
-/
namespace Audit.Universal
open Machine Compiler

variable {α β γ : Type} [Data α] [Data β] [Data γ]

def Uniform (f : Oracle → α → β) : Prop :=
  ∃ c : Cmd, ∃ p : Bound, ∀ O a, Works .time O c a (f O a) (p (width a))

theorem lift {f : α → β} (h : Can .time empty f) : Uniform (fun _ => f) := by
  obtain ⟨c,p,hp⟩ := h
  exact ⟨pureCode c,p,fun O a y => pure_exec (hp a y) O⟩

theorem query : Uniform (fun O w => O w) := by
  let k := fun (o : Option Bool) => Cmd.seq (clear .x) (.push .x (o.getD false))
  refine ⟨.branch .query never k,2 * arg + 4,fun O w y => ?_⟩
  have he : Test.read O .query ⟨w, y⟩ = (some (O w), ⟨w, y⟩) := rfl
  exact exit_exec (again := never) (f := k) he rfl
    ((clear_exec O .x w y).seq (push_exec O _ .x (O w))) |>.weaken
      (by change 1 + (2 * w.length + 2 + 1) ≤ 2 * w.length + 4; omega)

theorem Uniform.comp {f : Oracle → α → β} {g : Oracle → β → γ}
    (hg : Uniform g) (hf : Uniform f) : Uniform (fun O x => g O (f O x)) := by
  obtain ⟨c,p,hp⟩ := hf
  obtain ⟨d,q,hq⟩ := hg
  exact ⟨.seq c d,p + q.after (arg+p),fun O a =>
    (hp O a).seq ((hq O _).weaken (q.mono (hp O a).output))⟩

theorem Uniform.map {f : Oracle → α → β} {g : β → γ}
    (hf : Uniform f) (hg : Can .time empty g) : Uniform (fun O x => g (f O x)) :=
  (lift hg).comp hf

theorem Uniform.pre {f : α → β} {g : Oracle → β → γ}
    (hg : Uniform g) (hf : Can .time empty f) : Uniform (fun O x => g O (f x)) :=
  hg.comp (lift hf)

theorem Uniform.pair {f : Oracle → α → β} {g : Oracle → α → γ}
    (hf : Uniform f) (hg : Uniform g) : Uniform (fun O a => (f O a,g O a)) := by
  obtain ⟨c,p,hp⟩ := hf
  obtain ⟨d,q,hq⟩ := hg
  let u := arg + p
  let v := arg + q
  refine ⟨pairCmd c d,copyBound + copyBound.after (u+arg) + 12 * (arg+u+v) + p+q+10,?_⟩
  intro O a
  apply ((hp O a).pair (hq O a)).weaken
  have hu : width (f O a) ≤ u (width a) := (hp O a).output
  have hv : width (g O a) ≤ v (width a) := (hq O a).output
  have hc : copyCost (width (f O a) + width a) ≤ copyBound (u (width a) + width a) :=
    copyBound.mono (Nat.add_le_add_right hu _)
  change _ ≤ copyCost (width a) + copyBound (u (width a) + width a) +
    12 * (width a + u (width a) + v (width a)) + p (width a) + q (width a) + 10
  omega

theorem select {f g : Oracle → α → β} (hf : Uniform f) (hg : Uniform g) :
    Uniform (fun O (z : Bool × α) => if z.1 then f O z.2 else g O z.2) := by
  obtain ⟨c,p,hp⟩ := hf
  obtain ⟨d,q,hq⟩ := hg
  refine ⟨selectCmd c d, arg + (p+q) + 4,?_⟩
  rintro O ⟨b,a⟩ y
  have hl : width a ≤ width (b,a) := by simp
  have h : Exec .time O (if b then c else d) ⟨bits a,y⟩
      ⟨bits (if b then f O a else g O a),y⟩ ((p+q).val (width (b,a))) := by
    cases b
    · exact ((hq O a).weaken (Nat.le_trans (q.mono hl) (Nat.le_add_left _ (p (width (false,a)))))) y
    · exact ((hp O a).weaken (Nat.le_trans (p.mono hl) (Nat.le_add_right _ (q (width (true,a)))))) y
  apply (select_exec (r := .time) (n := (p+q).val (width (b,a))) h).weaken
  change width a + _ + 4 ≤ width (b,a) + _ + 4
  omega

theorem conditional {test : α → Bool} {f g : Oracle → α → β}
    (ht : Can .time empty test) (hf : Uniform f) (hg : Uniform g) :
    Uniform (fun O a => if test a then f O a else g O a) :=
  (select hf hg).pre (ht.pair can_id)

theorem iterate {init : α → β} {test : β → Bool}
    {step : Oracle → β → β} {finish : Oracle → α → β}
    (hi : Can .time empty init) (ht : Can .time empty test) (hs : Uniform step)
    (size time : Bound)
    (h : ∀ O a, ∃ n ≤ time (width a),
      Trace test (step O) (size (width a)) (init a) (finish O a) n) : Uniform finish := by
  have hb : Uniform (fun O => loopBody test (step O)) :=
    conditional ht (hs.map ((can_cons true).comp can_bits))
      (lift ((can_cons false).comp can_bits))
  obtain ⟨c,p,hp⟩ := hb
  obtain ⟨d,q,hq⟩ := lift hi
  let budget := q + (p.after size + 1) * (time + 1) + 3
  refine ⟨.seq d (.seq (.push .x true) (Compiler.loop c)),budget,?_⟩
  intro O a y
  obtain ⟨n,hn,tr⟩ := h O a
  have he := loop_exec (hp O) tr y
  have hh := push_exec O ⟨bits (init a),y⟩ .x true
  apply ((hq O a y).seq (hh.seq he)).weaken
  change q (width a) + (1 + ((p (size (width a)) + 1) * (n + 1) + 2)) ≤
    q (width a) + (p (size (width a)) + 1) * (time (width a) + 1) + 3
  have hm := Nat.mul_le_mul_left (p (size (width a)) + 1) (Nat.add_le_add_right hn 1)
  omega

end Audit.Universal
