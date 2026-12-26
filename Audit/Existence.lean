import Audit.OracleWorlds

/-!
«Al menos un sistema», incluso fuera de una lista de lógicas conocidas.
Las variables R recorren todas las relaciones de consecuencia sobre este
lenguaje. Se separa expresamente la corrección matemática de la no explosión.
-/
namespace Audit.Existence
open Machine QBF Argument Modal Article Results Separation

abbrev Logic := Relation Comparison

def DerivesArticle (R : Logic) : Prop := R premises goal

def Connects (R : Logic) (i j : World) : Prop :=
  ∀ p, R [.atW i p] (.atW j p)

def Faithful (R : Logic) : Prop := SoundIn R concrete

/-- La tesis existencial literal. No se requiere una enumeración de sistemas. -/
def SomeSystem : Prop := ∃ R : Logic, Paraconsistent R ∧ DerivesArticle R

/-- Fortalecimiento estructural que además preserva el significado de las
igualdades en el modelo matemático de todos los oráculos. -/
def SomeFaithfulSystem : Prop := ∃ R : Logic,
  System R ∧ DistinguishesPossibility R ∧ Faithful R ∧ DerivesArticle R

variable {R : Logic} {g : Pool.Grouping}

theorem steps_iff (h : System R) :
    DerivesArticle R ↔ ∀ c, R premises (equality .ordinary c) := by
  constructor
  · intro hgoal c
    have hc : R [goal] (equality .ordinary c) := by
      apply h.extension
      intro W M w hm
      have k := (holds_conj ..).mp (hm goal (.head _))
      cases c
      · exact k.1
      · exact k.2
    apply h.consequence.cut _ hc
    simpa [DerivesArticle] using hgoal
  · intro k
    let Δ := [equality .ordinary .np,equality .ordinary .space]
    have hd : R Δ goal := by
      apply h.extension
      intro W M w hm
      exact (holds_conj ..).mpr ⟨hm _ (.head _),hm _ (.tail _ (.head _))⟩
    apply h.consequence.cut _ hd
    simp only [Δ,List.mem_cons,List.not_mem_nil,or_false]
    rintro _ (rfl | rfl)
    · exact k .np
    · exact k .space

theorem combined_derivation (hg : g .A = g .ordinary) :
    DerivesArticle (Pool.consequence g) := by
  apply (steps_iff (Pool.is_system g .np)).mpr
  intro c
  apply Pool.transfer_in hg
  cases c <;> simp [premises,barrier,equality]

/-- Este testigo admite el transporte en ambos sentidos para *todas* las
fórmulas. No se agrega la igualdad de clases a las premisas del argumento. -/
theorem positive_witness :
    ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧ DerivesArticle R ∧
      (∀ i j, Connects R i j) ∧ R premises (separation .ordinary .np) := by
  refine ⟨Pool.consequence Pool.all,Pool.is_system _ .np,Pool.genuinely_modal _ .np,
    combined_derivation rfl,fun i j p => Pool.transfer (g := Pool.all) (i := i) (j := j) rfl p,?_⟩
  intro U N hN w hm
  have k := hm _ (.tail _ (.tail _ (.head _)))
  change (eval N (N.name .ordinary) (.atom Comparison.np)).neg
  rw [Pool.same_eval (i := .ordinary) (j := .B) hN rfl]
  exact k

theorem some_system : SomeSystem := by
  obtain ⟨R,hs,_,hd,_⟩ := positive_witness
  exact ⟨R,hs.nonexplosive,hd⟩

/-- En el sentido opuesto, también hay un sistema estructural paraconsistente
que es correcto en los oráculos y en el que falla la inferencia. -/
theorem negative_witness :
    ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧ Faithful R ∧ ¬ DerivesArticle R := by
  refine ⟨Entails,entailment_system .np .space (by decide),?_,fun _ _ h => h concrete,
    joint_conclusion_fails⟩
  refine ⟨.atom .np,fun h => ?_⟩
  apply B_separates
  exact h concrete B ((models_cons ..).mpr ⟨(OracleWorlds.two_possibilities .np B).1,
    models_nil _ _⟩)

theorem all_sources_unsound : ¬ Faithful (Pool.consequence Pool.all) := by
  intro h
  have k : Pool.consequence Pool.all [equality .A .np] (equality .B .np) :=
    Pool.transfer (g := Pool.all) (i := .A) (j := .B) rfl (.atom Comparison.np)
  exact B_separates (h k empty ((models_cons ..).mpr ⟨positive_A .np,models_nil _ _⟩))

theorem no_faithful_all_names : ¬ ∃ R : Logic, Faithful R ∧ ∀ i j, Connects R i j := by
  rintro ⟨_,hs,h⟩
  exact B_separates (hs (h .A .B (.atom .np)) empty
    ((models_cons ..).mpr ⟨positive_A .np,models_nil _ _⟩))

/-- Para cualquier sistema, incluso uno desconocido, la corrección en esta
interpretación y una derivación bastarían para el resultado matemático. -/
theorem sound_derivation (hs : Faithful R) (hd : DerivesArticle R) : ordinaryConclusion :=
  conclusion_spec.mp (hs hd empty (all_premises empty))

/-- Criterio independiente de las reglas de inferencia que se empleen. -/
theorem faithful_pool_iff (g : Pool.Grouping) :
    Faithful (Pool.consequence g) ↔
    ∀ i j, g i = g j → ∀ c, comparisonAt (oracle i) c ↔ comparisonAt (oracle j) c := by
  constructor
  · intro hs i j he c
    have forward : Pool.consequence g [equality i c] (equality j c) := Pool.transfer he _
    have reverse : Pool.consequence g [equality j c] (equality i c) := Pool.transfer he.symm _
    exact ⟨fun hi => hs forward empty ((models_cons ..).mpr ⟨hi,models_nil _ _⟩),
      fun hj => hs reverse empty ((models_cons ..).mpr ⟨hj,models_nil _ _⟩)⟩
  · intro h
    have hg : Pool.generated g concrete := by
      apply (Pool.generated_iff concrete_universal OracleWorlds.distinct).mpr
      intro i j he c
      exact congrArg Value.classical (propext (h i j he c))
    exact fun _ _ hd => hd concrete hg

/-- Agrupar solo A con el punto ordinario permite aislar exactamente la
obligación de corrección. No hay exigencia de que B coincida con A. -/
theorem left_iff : Faithful (Pool.consequence Pool.left) ↔ ordinaryConclusion := by
  constructor
  · exact fun hs => sound_derivation hs (combined_derivation rfl)
  · intro h
    have he (c : Comparison) : comparisonAt A c ↔ comparisonAt empty c := by
      apply (fixed_bridge_iff c).mpr
      cases c
      · exact h.1
      · exact h.2
    apply (faithful_pool_iff _).mpr
    intro i j hij c
    cases i <;> cases j <;> first | exact Iff.rfl | exact he c | exact (he c).symm |
      (simp [Pool.left] at hij)

/-- La existencia fiel tiene exactamente la fuerza de la afirmación ordinaria.
Se comprueban las dos implicaciones y no se afirma ninguno de los lados. -/
theorem faithful_existence_iff : SomeFaithfulSystem ↔ ordinaryConclusion := by
  constructor
  · rintro ⟨_,_,_,hs,hd⟩
    exact sound_derivation hs hd
  · intro h
    exact ⟨Pool.consequence Pool.left,Pool.is_system _ .np,Pool.genuinely_modal _ .np,
      left_iff.mpr h,combined_derivation rfl⟩

theorem minimal_faithful_iff :
    (∃ R : Logic, Paraconsistent R ∧ Faithful R ∧ DerivesArticle R) ↔ ordinaryConclusion := by
  constructor
  · rintro ⟨_,_,hs,hd⟩
    exact sound_derivation hs hd
  · intro h
    obtain ⟨R,hs,_,hf,hd⟩ := faithful_existence_iff.mpr h
    exact ⟨R,hs.nonexplosive,hf,hd⟩

theorem faithful_iff_tqbf : SomeFaithfulSystem ↔ P TQBF :=
  faithful_existence_iff.trans ordinary_iff_tqbf

end Audit.Existence
