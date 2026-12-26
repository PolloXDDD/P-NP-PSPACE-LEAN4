import Audit.Reduction.Repair
import Audit.OracleWorlds

/-!
Tres lecturas de «sin barrera». Ausencia externa de un par de resultados
opuestos, negación interna de la coexistencia y homogeneidad del valor.
Se prueba qué se obtiene en cada caso sin incorporar ninguna igualdad de
complejidad a la definición del sistema.
-/
namespace Audit.Reduction.Barrier
open Modal Argument Article Results Machine

def Mixed {I : Type} (F : I → Prop) := ∃ i j, F i ∧ ¬ F j

theorem external_iff {I : Type} (z : I) (F : I → Prop) :
    (¬ Mixed F) ↔ Invariant z F := by
  constructor
  · intro h i
    exact ⟨fun hi => Classical.byContradiction fun hz => h ⟨i,z,hi,hz⟩,
      fun hz => Classical.byContradiction fun hi => h ⟨z,i,hz,hi⟩⟩
  · rintro h ⟨i,j,hi,hj⟩
    exact hj ((h j).mpr ((h i).mp hi))

theorem actual_mixed (c : Comparison) : Mixed (EqualAt c) :=
  ⟨QBF.A,Separation.B,positive_A c,negative_B c⟩

variable {W α : Type} {M : Model W α}

def coexist (p : Formula α) : Formula α := .conj (.dia p) (.dia (.neg p))
def absence (p : Formula α) : Formula α := .neg (coexist p)

theorem coexist_iff (h : Universal M.toFrame) (w : W) (p : Formula α) :
    Holds M w (coexist p) ↔ (∃ v, Holds M v p) ∧ (∃ u, Against M u p) := by
  rw [coexist,holds_conj,dia_as_exists h,dia_as_exists h]
  rfl

theorem absence_iff (h : Universal M.toFrame) (w : W) (p : Formula α) :
    Holds M w (absence p) ↔ (∀ v, Against M v p) ∨ (∀ u, Holds M u p) := by
  constructor
  · rintro (hn|hp)
    · exact Or.inl fun v => hn v (h w v)
    · exact Or.inr fun u => hp u (h w u)
  · rintro (hn|hp)
    · exact Or.inl fun v _ => hn v
    · exact Or.inr fun u _ => hp u

theorem actual (c : Comparison) (O : Oracle) :
    Holds concrete O (coexist (.atom c)) ∧ ¬ Holds concrete O (absence (.atom c)) := by
  have h : Holds concrete O (coexist (.atom c)) := OracleWorlds.two_possibilities c O
  exact ⟨h,fun hn => no_glut concrete_bivalent O _ ⟨h,hn⟩⟩

/-- Las premisas ya obligan a designar la coexistencia. Impedir ese
apoyo en un marco universal excluiría los datos de partida. -/
theorem forced {N : Model W Comparison} (hu : Universal N.toFrame) (w : W)
    (h : Models N w premises) : Holds N w (coexist (.atom .np)) :=
  (coexist_iff hu w _).mpr
    ⟨⟨N.name .A,choose_equality .np N w h⟩,
      ⟨N.name .B,h (separation .B .np) (.tail _ (.tail _ (.head _)))⟩⟩

theorem total_formula (h : ∀ w a, Total M w (.atom a)) (w : W) (p : Formula α) :
    Total M w p := by
  induction p generalizing w with
  | atom => exact h w _
  | neg p ih => exact (ih w).symm
  | atW i p ih => exact ih (M.name i)
  | conj p q ih ik =>
    rcases ih w with hp|hn
    · rcases ik w with hq|hm
      · exact Or.inl ⟨hp,hq⟩
      · exact Or.inr (Or.inr hm)
    · exact Or.inr (Or.inl hn)
  | disj p q ih ik =>
    rcases ih w with hp|hn
    · exact Or.inl (Or.inl hp)
    · rcases ik w with hq|hm
      · exact Or.inl (Or.inr hq)
      · exact Or.inr ⟨hn,hm⟩
  | box p ih =>
    by_cases he : ∃ v, M.rel w v ∧ Against M v p
    · exact Or.inr he
    · exact Or.inl fun v hv => (ih v).resolve_right fun hn => he ⟨v,hv,hn⟩
  | dia p ih =>
    by_cases he : ∃ v, M.rel w v ∧ Holds M v p
    · exact Or.inl he
    · exact Or.inr fun v hv => (ih v).resolve_left fun hp => he ⟨v,hv,hp⟩

/-- Sobre marcos universales con BoxSupport, designar la ausencia para
todo el lenguaje equivale exactamente a que no haya lagunas en 0. -/
theorem absence_scheme (hu : Universal M.toFrame) (hb : BoxSupport M) :
    (∀ w p, Holds M w (absence p)) ↔ ∀ a, Total M (M.name .ordinary) (.atom a) := by
  constructor
  · intro h a
    rcases (absence_iff hu _ _).mp (h (M.name .ordinary) (.atom a)) with hn|hp
    · exact Or.inr (hn _)
    · exact Or.inl (hp _)
  · intro h w p
    have ht (u : W) (a : α) : Total M u (.atom a) := by
      rcases h a with hp|hn
      · exact Or.inl ((hb (.atom a)).mp hp u (hu _ _))
      · exact Or.inr ((hb (.neg (.atom a))).mp hn u (hu _ _))
    apply (absence_iff hu ..).mpr
    rcases total_formula ht (M.name .ordinary) p with hp|hn
    · exact Or.inr fun u => (hb p).mp hp u (hu _ _)
    · exact Or.inl fun u => (hb (.neg p)).mp hn u (hu _ _)

/-- La conjunción de ambos sentidos de transporte ya fuerza la
homogeneidad. El de recepción solo lleva testimonios hacia 0. -/
theorem both_directions (hu : Universal M.toFrame) (hd : Pool.Distinct M.toFrame) :
    BoxValue M ↔ BoxSupport M ∧ Reports.generated M := by
  rw [box_value_iff hu,homogeneous_iff_atoms hu,box_support_iff hu,Reports.generated_iff hu hd]
  constructor
  · intro he
    exact ⟨fun a u => by rw [he a _ u]; exact Reports.below_refl _,
      fun u a => by rw [he a u (M.name .ordinary)]; exact Reports.below_refl _⟩
  · rintro ⟨hf,hg⟩ a u v
    have he (i : W) : M.val i a = M.val (M.name .ordinary) a :=
      Value.ext ⟨(hg i a).1,(hf a i).1⟩ ⟨(hg i a).2,(hf a i).2⟩
    exact (he u).trans (he v).symm

end Audit.Reduction.Barrier
