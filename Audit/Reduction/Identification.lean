import Audit.Reduction.Equivalence

/-!
Lectura fuerte del artículo. Se identifica el contenido de A y 0 para
toda fórmula, además de permitir la recepción. Se conservan tres nombres
distintos. El cálculo se define por una traducción sintáctica sin mencionar
ninguna afirmación sobre clases. Se prueba su alcance por duplicación de
un punto del modelo.
-/
namespace Audit.Reduction.Identification
open Modal Argument

variable {W α : Type}

/-- Reemplazo del nombre A. No se altera el vocabulario proposicional. -/
def index : World → World
  | .A | .ordinary => .ordinary
  | .B => .B

def rename : Formula α → Formula α
  | .atom a => .atom a
  | .neg p => .neg (rename p)
  | .conj p q => .conj (rename p) (rename q)
  | .disj p q => .disj (rename p) (rename q)
  | .dia p => .dia (rename p)
  | .box p => .box (rename p)
  | .atW i p => .atW (index i) (rename p)

def Derives : Relation Comparison :=
  fun Γ p => Inbox.Derives (Γ.map rename) (rename p)

def models : Family α :=
  fun N => Inbox.models N ∧ ∀ p, eval N (N.name .A) p = eval N (N.name .ordinary) p

variable {M : Model W α}

theorem stable : Stable (models (α := α)) := by
  intro V N h σ
  refine ⟨Inbox.stable N h.1 σ,?_⟩
  intro p
  change eval (revalue N σ) (N.name .A) p = eval (revalue N σ) (N.name .ordinary) p
  rw [← eval_subst,← eval_subst]
  exact h.2 _

theorem rename_spec (h : models M) (w : W) (p : Formula α) :
    eval M w (rename p) = eval M w p := by
  induction p generalizing w with
  | atom => rfl
  | neg p ih => rw [rename,eval,eval,ih]
  | conj p q ih ik | disj p q ih ik => rw [rename,eval,eval,ih,ik]
  | box p ih | dia p ih => simp only [rename,eval,ih]
  | atW i p ih =>
    rw [rename,eval,eval,ih]
    cases i
    · rfl
    · exact (h.2 p).symm
    · rfl

/-- Un punto nuevo con el contenido de 0 recibe el nombre A. El
antiguo punto A sigue disponible para las modalidades sin nombre. -/
def forget (M : Model W α) (v : Option W) : W := v.getD (M.name .ordinary)

def duplicate (M : Model W α) : Model (Option W) α :=
  ⟨⟨fun _ _ => True,fun i => match i with
    | .A => none
    | .ordinary => some (M.name .ordinary)
    | .B => some (M.name .B)⟩,fun v => M.val (forget M v)⟩

theorem duplicate_distinct (hd : Pool.Distinct M.toFrame) :
    Pool.Distinct (duplicate M).toFrame := by
  intro i j he
  cases i <;> cases j <;> first | rfl | exact hd _ _ (Option.some.inj he) | contradiction

theorem duplicate_eval (hu : Universal M.toFrame) (v : Option W) (p : Formula α) :
    eval (duplicate M) v p = eval M (forget M v) (rename p) := by
  induction p generalizing v with
  | atom => rfl
  | neg p ih => rw [rename,eval,eval,ih]
  | conj p q ih ik | disj p q ih ik => rw [rename,eval,eval,ih,ik]
  | atW i p ih => rw [rename,eval,eval,ih]; cases i <;> rfl
  | box p ih =>
    rw [rename,eval,eval]
    apply Value.ext
    · exact ⟨fun h w _ => ih (some w) ▸ h (some w) trivial,
        fun h u _ => (ih u).symm ▸ h (forget M u) (hu _ _)⟩
    · constructor
      · rintro ⟨u,_,h⟩
        exact ⟨_,hu _ _,ih u ▸ h⟩
      · rintro ⟨w,_,h⟩
        exact ⟨some w,trivial,(ih (some w)).symm ▸ h⟩
  | dia p ih =>
    rw [rename,eval,eval]
    apply Value.ext
    · constructor
      · rintro ⟨u,_,h⟩
        exact ⟨_,hu _ _,ih u ▸ h⟩
      · rintro ⟨w,_,h⟩
        exact ⟨some w,trivial,(ih (some w)).symm ▸ h⟩
    · exact ⟨fun h w _ => ih (some w) ▸ h (some w) trivial,
        fun h u _ => (ih u).symm ▸ h (forget M u) (hu _ _)⟩

theorem duplicate_models (h : Inbox.models M) : models (duplicate M) := by
  have hu : Universal (duplicate M).toFrame := fun _ _ => trivial
  refine ⟨⟨(Reports.generated_iff hu (duplicate_distinct h.1.2.1)).mpr ?_,?_⟩,?_⟩
  · exact fun u a => (Reports.generated_iff h.1.1 h.1.2.1).mp h.1 (forget M u) a
  · intro u p
    unfold Holds
    rw [duplicate_eval h.1.1]
    exact h.2 _ (rename p)
  · intro p
    rw [duplicate_eval h.1.1,duplicate_eval h.1.1]
    rfl

theorem adequacy (Γ : List Statement) (p : Statement) :
    Derives Γ p ↔ Consequence models Γ p := by
  rw [Derives,Inbox.adequacy]
  constructor
  · intro h V N hn w hm
    unfold Holds
    rw [← rename_spec hn]
    apply h N hn.1 w
    intro q hq
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hq
    unfold Holds
    rw [rename_spec hn]
    exact hm _ hu
  · intro h V N hn w hm
    change (eval N (forget N (some w)) (rename p)).pos
    rw [← duplicate_eval hn.1.1]
    apply h _ (duplicate_models hn) (some w)
    intro q hq
    unfold Holds
    rw [duplicate_eval hn.1.1]
    exact hm _ (List.mem_map_of_mem hq)

theorem calculus_eq : Derives = Consequence models :=
  funext fun Γ => funext fun p => propext (adequacy Γ p)

theorem example_models : models Inbox.exampleFrame := by
  refine ⟨Inbox.example_models,?_⟩
  have hg : Pool.generated Pool.left Inbox.exampleFrame := by
    apply (Pool.generated_iff (M := Inbox.exampleFrame) triangle_universal (fun _ _ h => h)).mpr
    intro i j he a
    cases i <;> cases j <;> first | rfl | contradiction
  exact fun p => Pool.same_eval (i := .A) (j := .ordinary) hg rfl p

theorem system : System Derives := by
  rw [calculus_eq]
  apply semantic_system stable
  refine ⟨.atom .np,equality .B .np,fun h => ?_⟩
  exact h _ example_models .ordinary
    ((models_cons ..).mpr ⟨trivial,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩)

theorem modal : DistinguishesPossibility Derives := by
  refine ⟨.atom .np,fun h => ?_⟩
  exact (adequacy ..).mp h _ example_models .B
    ((models_cons ..).mpr ⟨⟨.A,trivial,trivial⟩,models_nil _ _⟩)

theorem extends_inbox {Γ : List Statement} {p : Statement} (h : Inbox.Derives Γ p) :
    Derives Γ p :=
  (adequacy ..).mpr (fun N hn => (Inbox.adequacy ..).mp h N hn.1)

/-- La igualdad de nombres tras la traducción basta para las dos
reglas. No se usa la lista de premisas ni un hecho computacional. -/
theorem exchange (p : Statement) :
    Equivalence.Exchange Derives [] (.atW .A p) (.atW .ordinary p) := by
  have h := system.consequence.assumption
    (Γ := [.atW .ordinary p]) (p := .atW .ordinary p) (.head _)
  exact ⟨h,h⟩

theorem objection_at_A : Derives premises (separation .A .np) :=
  Equivalence.return_objection system exchange (extends_inbox Inbox.objectionTree.tableau)

theorem strict_extension :
    Derives premises (separation .A .np) ∧ ¬ Inbox.Derives premises (separation .A .np) :=
  ⟨objection_at_A,Sources.disjunction_only.2.1⟩

theorem not_explosive :
    ¬ Derives (Inbox.joint :: premises) (equality .B .np) ∧
    ¬ Derives premises (equality .B .np) ∧
    ¬ Derives premises (separation .ordinary .space) := by
  have hm := Inbox.test_model.2.1
  have hj := Inbox.test_model.2.2.1
  exact ⟨fun h => (adequacy ..).mp h _ example_models .ordinary
      ((models_cons ..).mpr ⟨hj,hm⟩),
    fun h => (adequacy ..).mp h _ example_models .ordinary hm,
    fun h => (adequacy ..).mp h _ example_models .ordinary hm⟩

/-- Se refuta la corrección en los datos de A, ya conocidos, sin
resolver la comparación de clases ordinarias. -/
theorem cost :
    ¬ SoundIn Derives Reception.received ∧ ¬ SoundIn Derives Article.concrete :=
  ⟨fun h => (Reception.sources .np).2.1 (h objection_at_A Machine.empty
      (Reception.premises_received _)),
   fun h => h objection_at_A Machine.empty (Results.all_premises _) (Results.positive_A .np)⟩

theorem audit :
    System Derives ∧ DistinguishesPossibility Derives ∧
    (∀ p : Statement, Equivalence.Exchange Derives [] (.atW .A p) (.atW .ordinary p)) ∧
    (∀ p : Statement, Derives [] (Equivalence.named .A .ordinary p)) ∧
    (∀ p : Statement, Derives [] (Barrier.absence p)) ∧
    Derives premises goal ∧ Derives premises (separation .ordinary .np) ∧
    Derives premises (separation .A .np) ∧ ¬ Derives premises (equality .B .np) ∧
    ¬ SoundIn Derives Reception.received ∧ ¬ SoundIn Derives Article.concrete :=
  ⟨system,modal,exchange,fun p => extends_inbox (Equivalence.every_named _ _ p).2,
    fun p => extends_inbox ((Inbox.adequacy ..).mpr (Inbox.without_barrier p)),
    extends_inbox Inbox.articleTree.tableau,extends_inbox Inbox.objectionTree.tableau,
    objection_at_A,not_explosive.2.1,cost⟩

end Audit.Reduction.Identification
