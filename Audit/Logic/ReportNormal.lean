import Audit.Logic.Completeness
import Audit.Modal.Reports

/-!
Tableaux para la semántica de recepción. El literal del punto ordinario
se desarrolla como una disyunción de literales del mismo signo. La regla
es uniforme en los átomos, no menciona el artículo ni sus comparaciones.
-/
namespace Audit.Modal

variable {W α L : Type}

def Normal.replace (f : L → Normal L) : Normal L → Normal L
  | .top => .top
  | .bot => .bot
  | .lit l => f l
  | .both p q => .both (p.replace f) (q.replace f)
  | .either p q => .either (p.replace f) (q.replace f)

theorem Normal.replace_spec {f : L → Normal L} {r s : L → Prop}
    (h : ∀ l, (f l).read r ↔ s l) (p : Normal L) : (p.replace f).read r ↔ p.read s := by
  induction p with
  | top | bot => rfl
  | lit l => exact h l
  | both _ _ ih ik => exact and_congr ih ik
  | either _ _ ih ik => exact or_congr ih ik

namespace Reports

variable [DecidableEq W] (D : Diagram W)

def expand (l : Literal W α) : Normal (Literal W α) :=
  if l.point = D.name .ordinary then
    .any (fun w => .lit ⟨w,l.atom,l.sign⟩) (D.next l.point)
  else .lit l

theorem expand_spec (hu : Universal D.frame) (v : Valuation W α) (l : Literal W α) :
    (expand D l).read (readLiteral v) ↔
      readLiteral (summary ⟨D.frame,v⟩).val l := by
  let M : Model W α := ⟨D.frame,v⟩
  rcases l with ⟨w,a,b⟩
  by_cases h : w = D.name .ordinary
  · subst w
    simp only [expand,ite_true,Normal.any_spec,Normal.read,readLiteral]
    have he := at_summary (M := M) hu a
    change (∃ u ∈ D.next (D.name .ordinary), support b (v u a)) ↔
      support b ((summary M).val (M.name .ordinary) a)
    rw [he]
    cases b
    · exact ⟨fun ⟨u,_,h⟩ => ⟨u,h⟩,fun ⟨u,h⟩ => ⟨u,hu _ _,h⟩⟩
    · exact ⟨fun ⟨u,_,h⟩ => ⟨u,h⟩,fun ⟨u,h⟩ => ⟨u,hu _ _,h⟩⟩
  · simp only [expand,h,ite_false,Normal.read,readLiteral]
    rw [other (M := M) h]

def unroll (w : W) (p : Formula α) : Normal (Literal W α) :=
  (normalize D p w true).replace (expand D)

theorem unroll_spec (hu : Universal D.frame) (v : Valuation W α) (w : W) (p : Formula α) :
    (unroll D w p).read (readLiteral v) ↔ Holds (summary ⟨D.frame,v⟩) w p :=
  (Normal.replace_spec (expand_spec D hu v) _).trans (normalize_positive ..)

def ProofAt (w : W) (Γ : List (Formula α)) (p : Formula α) : Prop :=
  Closed [] [] (Γ.map (unroll D w)) [unroll D w p]

theorem local_adequacy (hu : Universal D.frame) (hd : Pool.Distinct D.frame)
    (w : W) (Γ : List (Formula α)) (p : Formula α) :
    ProofAt D w Γ p ↔ ∀ v : Valuation W α, generated ⟨D.frame,v⟩ →
      Models ⟨D.frame,v⟩ w Γ → Holds ⟨D.frame,v⟩ w p := by
  have hΓ (v : Valuation W α) :
      All (Normal.read (readLiteral v)) (Γ.map (unroll D w)) ↔
        Models (summary ⟨D.frame,v⟩) w Γ := by
    simp [All,Models,unroll_spec D hu]
  constructor
  · rintro h _ ⟨_,_,v,hv⟩ hm
    change _ = gather D.frame v at hv
    subst_vars
    apply (unroll_spec D hu v w p).mp
    apply Classical.byContradiction
    intro hn
    exact Closed.sound h _ all_nil all_nil ((hΓ v).mpr hm) (all_cons.mpr ⟨hn,all_nil⟩)
  · intro h
    apply tableaux_complete
    intro r _ _ hp hn
    obtain ⟨v,rfl⟩ := read_surjective r
    have ha := h (gather D.frame v) ⟨hu,hd,v,rfl⟩ ((hΓ v).mp hp)
    exact (all_cons.mp hn).1 ((unroll_spec D hu v w p).mpr ha)

end Reports
end Audit.Modal
