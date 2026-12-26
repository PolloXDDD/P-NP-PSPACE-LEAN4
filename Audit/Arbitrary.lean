import Audit.Positive

/-!
Interfaz mínima para un sistema, incluso si usa una sintaxis desconocida.
No exige mundos de Kripke, tablas de verdad, extensiones de la lógica
modal base, sustitución uniforme ni una enumeración de teorías.
-/
namespace Audit.Arbitrary
open Machine Argument Modal Article Results QBF Existence

universe u

/-- La interfaz expone dos familias de letras, conectivos y una consecuencia.
El sistema externo puede implementar cada operación como prefiera. -/
structure Language (L : Type u) where
  eqAt : World → Comparison → L
  neg : L → L
  conj : L → L → L
  derives : List L → L → Prop

variable {L : Type u} (S : Language L)

def context : List L := [S.eqAt .A .space,S.eqAt .A .np,S.neg (S.eqAt .B .np)]

def result : L := S.conj (S.eqAt .ordinary .np) (S.eqAt .ordinary .space)

def NonExplosive : Prop := ∃ p q, ¬ S.derives [p,S.neg p] q

/-- d interpreta la designación. Se exige que conserve el significado de
las igualdades y pueda expresar las separaciones reales. Queda libre la
objeción adicional a una igualdad verdadera. -/
structure Reading (d : L → Prop) : Prop where
  equality : ∀ i c, d (S.eqAt i c) ↔ comparisonAt (oracle i) c
  objection : ∀ i c, ¬ comparisonAt (oracle i) c → d (S.neg (S.eqAt i c))
  project : ∀ p q, d (S.conj p q) → d p ∧ d q
  correct : ∀ ⦃Γ p⦄, S.derives Γ p → (∀ q ∈ Γ, d q) → d p

variable {S} {d : L → Prop}

/-- Las premisas se justifican con los resultados sobre máquinas. -/
theorem designated_context (h : Reading S d) : ∀ q ∈ context S, d q := by
  intro q hq
  simp only [context,List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl
  · exact (h.equality ..).mpr (positive_A .space)
  · exact (h.equality ..).mpr (positive_A .np)
  · exact h.objection _ _ (negative_B .np)

theorem sound_result (h : Reading S d) (proof : S.derives (context S) (result S)) :
    ordinaryConclusion := by
  have hj := h.project _ _ (h.correct proof (designated_context h))
  exact ⟨(h.equality ..).mp hj.1,(h.equality ..).mp hj.2⟩

/-- Se incluyen lenguajes de cualquier universo de tipos. -/
def ExistsBare : Prop :=
  ∃ (L : Type u) (S : Language L), NonExplosive S ∧ S.derives (context S) (result S)

def ExistsFaithful : Prop :=
  ∃ (L : Type u) (S : Language L) (d : L → Prop),
    NonExplosive S ∧ Reading S d ∧ S.derives (context S) (result S)

/-- Implementación testigo en la dirección recíproca de la equivalencia. -/
def instanceOf (R : Logic) : Language (ULift.{u} Statement) where
  eqAt i c := ⟨equality i c⟩
  neg p := ⟨.neg p.down⟩
  conj p q := ⟨.conj p.down q.down⟩
  derives Γ p := R (Γ.map ULift.down) p.down

theorem instance_nonexplosive {R : Logic} (h : Paraconsistent R) :
    NonExplosive (instanceOf.{u} R) := by
  obtain ⟨p,q,hp⟩ := h
  exact ⟨⟨p⟩,⟨q⟩,hp⟩

theorem unknown_exists : ExistsBare.{u} := by
  obtain ⟨R,h,hd⟩ := some_system
  exact ⟨_,instanceOf R,instance_nonexplosive h,hd⟩

theorem instance_reading {R : Logic} (h : Faithful R) :
    Reading (instanceOf.{u} R) (fun p => Holds concrete empty p.down) where
  equality := fun _ _ => Iff.rfl
  objection := fun _ _ hn => hn
  project := fun _ _ hp => hp
  correct := by
    intro Γ p hp hg
    apply h hp empty
    intro q hq
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hq
    exact hg y hy

theorem unknown_iff : ExistsFaithful.{u} ↔ ordinaryConclusion := by
  constructor
  · rintro ⟨_,_,_,_,hr,hd⟩
    exact sound_result hr hd
  · intro h
    obtain ⟨R,hs,hf,hd⟩ := minimal_faithful_iff.mpr h
    exact ⟨_,instanceOf R,_,instance_nonexplosive hs,instance_reading hf,hd⟩

theorem unknown_iff_tqbf : ExistsFaithful.{u} ↔ P TQBF :=
  unknown_iff.trans ordinary_iff_tqbf

end Audit.Arbitrary
