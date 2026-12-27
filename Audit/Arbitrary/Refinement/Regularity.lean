import Audit.Arbitrary.Refinement.Realizers

/-!
# Removing regularity while keeping every closed designation

Block the two outer connective shapes at context length three when the
corresponding output is unwanted. A repeated premise restores every
sequent for purposes of closure. The resulting relation still admits
every map of letters. It need not admit cut or weakening.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence Probes

universe u

def allowedShape (G H : Prop) : Statement → Prop
  | .conj _ _ => G
  | .neg _ => H
  | _ => True

def restrict (R : Logic) (G H : Prop) : Logic :=
  fun Γ p => R Γ p ∧ (Γ.length = 3 → allowedShape G H p)

variable {R : Logic} {G H : Prop}

theorem restrict_letters (h : AtomSubstitution R) (G H : Prop) :
    AtomSubstitution (restrict R G H) := by
  intro σ Γ p hp
  refine ⟨h σ hp.1,?_⟩
  rw [List.length_map]
  intro e
  cases p <;> exact hp.2 e

theorem restrict_nonexplosive (h : Paraconsistent R) (G H : Prop) :
    Paraconsistent (restrict R G H) := by
  obtain ⟨p,q,k⟩ := h
  exact ⟨p,q,fun a => k a.1⟩

theorem restrict_closed (ht : Tarski R) (d : ULift.{u} Statement → Prop) :
    Closed (instanceOf (restrict R G H)) d ↔ Closed (instanceOf R) d := by
  refine ⟨fun h => ⟨h.1,?_⟩,fun h => ⟨h.1,fun _ _ hp => h.2 hp.1⟩⟩
  intro Γ p hp hg
  by_cases e : Γ.length = 3
  · cases Γ with
    | nil => cases e
    | cons x xs =>
      apply h.2 (Γ := x :: x :: xs)
      · refine ⟨ht.weakening ?_ hp,?_⟩
        · exact fun _ hm => List.mem_cons_of_mem _ hm
        · simp [List.length_map] at e ⊢
          omega
      · intro q hq
        apply hg
        simpa only [List.mem_cons,or_self_left] using hq
  · exact h.2 (Γ := Γ) (p := p) ⟨hp,fun k => (e (by simpa using k)).elim⟩ hg

theorem restrict_admits (ht : Tarski R) (T K : Table) :
    Admits (instanceOf.{u} (restrict R G H)) T K ↔ Admits (instanceOf.{u} R) T K := by
  apply exists_congr
  intro d
  exact and_congr (restrict_closed ht d) Iff.rfl

theorem restrict_plan (ht : Tarski R) (G H : Prop) :
    plan (instanceOf.{u} (restrict R G H)) = plan (instanceOf.{u} R) := by
  rw [plan_eq_iff (normal _),← plan_spec]
  exact fun _ => restrict_admits ht _ _

theorem restrict_outputs (hd : Requests.Demands (instanceOf.{u} R) G H) :
    Requests.Outputs (instanceOf.{u} (restrict R G H)) G H :=
  ⟨⟨fun h => h.2 rfl,fun g => ⟨hd.1 g,fun _ => g⟩⟩,
   ⟨fun h => h.2 rfl,fun k => ⟨hd.2 k,fun _ => k⟩⟩⟩

theorem atomic_exact (x : Plan) (G H : Prop) :
    (∃ (L : Type u) (S : Language L), NonExplosive S ∧ Reindexes S ∧
      Exact S x G H) ↔ Atomic x ∧ Demanded allMaps x G H := by
  constructor
  · rintro ⟨_,S,_,hr,rfl,h⟩
    exact ⟨atomic_plan hr,demanded (all_maps hr) h.demands⟩
  · rintro ⟨hx,hd⟩
    let C := rows allMaps x G H False
    have hm : Paraconsistent (canonical C) := (modal_rows _ _ _ _ _).1
    refine ⟨_,_,instance_nonexplosive (restrict_nonexplosive hm G H),
      instance_reindexes (restrict_letters (rows_substitution _ _ _ _) _ _),?_,
      restrict_outputs (rows_demand hd)⟩
    rw [restrict_plan (R := canonical C) (semantic_tarski _) G H]
    exact rows_plan trivial (atomic_shape hx) (fun e => e.elim)

theorem answers_iff (a : Answer) :
    arbitrary.{u} a ↔ ∃ x : Plan, Plain x ∧ a = x.accepts := by
  constructor
  · rintro ⟨_,S,_,rfl⟩
    exact ⟨_,plain_plan S,plan_spec S⟩
  · rintro ⟨x,hx,rfl⟩
    exact quiet_arbitrary (quiet_plain hx)

theorem quiet_iff (a : Answer) :
    quietRegular.{u} a ↔ arbitrary.{u} a := by
  refine ⟨quiet_arbitrary,?_⟩
  rw [answers_iff]
  rintro ⟨x,hx,rfl⟩
  exact quiet_plain hx

/-- Both ordinary objections are forced in the only live scenario.
The A entries remain certifiable. -/
def upperOnly : Plan :=
  ⟨fun s => s = .both,fun s i _ => s = .both ∧ i = .A⟩

theorem upperOnly_atomic : Atomic upperOnly := by
  refine ⟨?_,(fun h => by cases h),?_⟩
  · rintro s i c ⟨e,rfl⟩
    exact ⟨e,trivial⟩
  · exact fun _ _ _ _ _ ht _ _ _ k => ⟨ht,k.2⟩

theorem regularity_gap :
    (∃ (L : Type u) (S : Language L), NonExplosive S ∧ Reindexes S ∧
      Exact S upperOnly True False) ∧
    ¬ (∃ (L : Type u) (S : Language L), NonExplosive S ∧ Reindexes S ∧ Regular S ∧
      Exact S upperOnly True False) := by
  rw [atomic_exact,atomic_regular_exact]
  exact ⟨⟨upperOnly_atomic,fun _ _ => id,fun e => e.elim⟩,
    fun h => by cases (h.2.2 trivial id rfl .np).2⟩

end Audit.Arbitrary.Refinement
