import Audit.Reduction.Invariant

/-!
Qué exige la contraposición en la lógica objeto. La consistencia en
el testigo y la presencia de al menos un signo en la base son locales.
No se exige bivalencia de todo el universo.
-/
namespace Audit.Reduction
open Modal Argument Article Results Machine

variable {W α : Type} {M : Model W α} {u z : W} {p : Formula α}

def Consistent (M : Model W α) (u : W) (p : Formula α) : Prop :=
  ¬ (Holds M u p ∧ Against M u p)

def Total (M : Model W α) (u : W) (p : Formula α) : Prop :=
  Holds M u p ∨ Against M u p

/-- Un paso de contraposición válido bajo dos condiciones locales. -/
theorem signed_contra (forward : Holds M z p → Holds M u p)
    (source : Consistent M u p) (base : Total M z p) (hn : Against M u p) :
    Against M z p :=
  base.resolve_left fun hp => source ⟨forward hp,hn⟩

theorem signed_dual (forward : Against M z p → Against M u p)
    (source : Consistent M u p) (base : Total M z p) (hp : Holds M u p) :
    Holds M z p :=
  base.resolve_right fun hn => source ⟨hp,forward hn⟩

theorem repair_from_B {N : Model W Comparison} (c : Comparison)
    (hu : Universal N.toFrame)
    (law : Holds N (N.name .ordinary) (.atom c) → Holds N (N.name .ordinary) (.box (.atom c)))
    (hb : Consistent N (N.name .B) (.atom c))
    (hz : Total N (N.name .ordinary) (.atom c)) (w : W) :
    Holds N w (separation .B c) → Holds N w (separation .ordinary c) :=
  signed_contra (fun h => law h _ (hu _ _)) hb hz

theorem repair_from_A {N : Model W Comparison} (c : Comparison)
    (hu : Universal N.toFrame)
    (law : Holds N (N.name .ordinary) (.neg (.atom c)) →
      Holds N (N.name .ordinary) (.box (.neg (.atom c))))
    (ha : Consistent N (N.name .A) (.atom c))
    (hz : Total N (N.name .ordinary) (.atom c)) (w : W) :
    Holds N w (equality .A c) → Holds N w (equality .ordinary c) :=
  signed_dual (fun h => law h _ (hu _ _)) ha hz

/-- Con las premisas del artículo, ambos testigos consistentes y ambos
sentidos de propagación desde 0 dejan la base sin signo alguno. -/
theorem forced_gap {N : Model W Comparison} (hu : Universal N.toFrame)
    (law : BoxSupport N) (ha : Consistent N (N.name .A) (.atom .np))
    (hb : Consistent N (N.name .B) (.atom .np)) {w : W} (hp : Models N w premises) :
    eval N (N.name .ordinary) (.atom .np) = .neither := by
  have ha' := choose_equality .np N w hp
  have hb' := hp (separation .B .np) (.tail _ (.tail _ (.head _)))
  apply (Value.neither_iff _).mpr
  exact ⟨fun h => hb ⟨(law (.atom .np)).mp h _ (hu _ _),hb'⟩,
    fun h => ha ⟨ha',(law (.neg (.atom .np))).mp h _ (hu _ _)⟩⟩

def gapModel : Model World Comparison := exampleModel (fun _ => .neither) .yes

theorem gap_possible :
    BoxSupport gapModel ∧ Models gapModel .ordinary premises ∧
    Consistent gapModel .A (.atom .np) ∧ Consistent gapModel .B (.atom .np) ∧
    eval gapModel .ordinary (.atom .np) = .neither := by
  refine ⟨?_,free_ground _ _ trivial _,fun h => h.2,fun h => h.1,rfl⟩
  exact (box_support_iff (M := gapModel) triangle_universal).mpr
    fun _ _ => ⟨False.elim,False.elim⟩

/-- Designar una equivalencia material en un mundo es una condición
adicional que tampoco garantiza el paso a partir de un solo testigo. -/
def materialLaw (p : Formula α) : Formula α :=
  .atW .ordinary (bicond p (.box p))

theorem designated_laws (b : Bool) (w : World) (c : Comparison) :
    Holds (oneSided b) w (materialLaw (.atom c)) ∧
      Holds (oneSided b) w (materialLaw (.neg (.atom c))) := by
  have aux (p : Statement) (ht : Total (oneSided b) .ordinary p) :
      Holds (oneSided b) w (materialLaw p) := by
    have hh : Holds (oneSided b) .ordinary p ↔ Holds (oneSided b) .ordinary (.box p) :=
      oneSided_box b p
    rcases ht with hp|hn
    · exact ⟨Or.inr (hh.mp hp),Or.inr hp⟩
    · exact ⟨Or.inl hn,Or.inl ⟨.ordinary,trivial,hn⟩⟩
  have ht := oneSided_total b .ordinary c
  exact ⟨aux _ ht,aux _ ht.symm⟩

theorem material_no_transfer (c : Comparison) :
    ¬ Entails (materialLaw (.atom c) :: materialLaw (.neg (.atom c)) :: premises)
      (separation .ordinary .np) := by
  intro h
  have hc := designated_laws true .ordinary c
  exact h (oneSided true) .ordinary ((models_cons ..).mpr ⟨hc.1,
    (models_cons ..).mpr ⟨hc.2,oneSided_premises true .ordinary⟩⟩)

end Audit.Reduction
