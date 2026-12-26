import Audit.Reduction.Sources

/-!
Las tres lecturas de «equivalente» en el argumento. Se separan el
bicondicional material de la lógica objeto, las dos reglas de inferencia
y la igualdad de los valores completos. La distinción se mantiene aun
cuando las fórmulas nombran los mismos mundos que el artículo.
-/
namespace Audit.Reduction.Equivalence
open Modal Argument Barrier

variable {α W : Type} {R : Relation α} {Γ : List (Formula α)} {p q : Formula α}
variable {M : Model W α}

/-- Equivalencia de dos afirmaciones por dos secuentes en un contexto. -/
def Exchange (R : Relation α) (Γ : List (Formula α)) (p q : Formula α) : Prop :=
  R (p :: Γ) q ∧ R (q :: Γ) p

theorem base_spec (Γ : List (Formula α)) (p q : Formula α) :
    Exchange Modal.Derives Γ p q ↔ Equivalent Γ p q :=
  and_congr (Modal.adequacy ..) (Modal.adequacy ..)

/-- Si el origen ya se deduce, el bicondicional de secuentes con
contexto tiene exactamente la misma fuerza que el destino. -/
theorem context_iff (h : Tarski R) (hp : R Γ p) :
    Exchange R Γ p q ↔ R Γ q := by
  constructor
  · intro hx
    apply h.cut _ hx.1
    intro a ha
    rcases List.mem_cons.mp ha with rfl|ha
    · exact hp
    · exact h.assumption ha
  · exact fun hq => ⟨h.weakening (List.subset_cons_of_subset _ (List.Subset.refl _)) hq,
      h.weakening (List.subset_cons_of_subset _ (List.Subset.refl _)) hp⟩

theorem article_iff {S : Relation Comparison} (h : System S) :
    (∀ c, Exchange S premises (equality .A c) (equality .ordinary c)) ↔
      S premises goal := by
  rw [← show Existence.DerivesArticle S = S premises goal from rfl,Existence.steps_iff h]
  exact forall_congr' fun c => context_iff h.consequence (h.extension (choose_equality c))

/-- En el caso sin contexto, la regla de retorno a A falla. -/
theorem reports_direction (c : Comparison) :
    Reports.Derives [equality .A c] (equality .ordinary c) ∧
    ¬ Reports.Derives [equality .ordinary c] (equality .A c) := by
  let N : Model World Comparison := ⟨triangle,fun w _ =>
    match w with | .A => .no | _ => .both⟩
  have hg : Reports.generated N :=
    (Reports.generated_iff (M := N) triangle_universal (fun _ _ h => h)).mpr
      (fun _ _ => ⟨fun _ => trivial,fun _ => trivial⟩)
  exact ⟨(Reports.adequacy ..).mpr (Reports.transfer .A (.atom c)),
    fun d => (Reports.adequacy ..).mp d N hg .ordinary
      ((models_cons ..).mpr ⟨trivial,models_nil _ _⟩)⟩

theorem context_matters (c : Comparison) :
    Exchange Reports.Derives premises (equality .A c) (equality .ordinary c) ∧
    ¬ Exchange Reports.Derives [] (equality .A c) (equality .ordinary c) :=
  ⟨(article_iff Reports.syntactic_witness.1).mpr Inbox.articleTree.reports c,
    fun h => (reports_direction c).2 h.2⟩

/-- Condición exacta para poder separar la segunda fórmula de una
equivalencia material con un antecedente de valor fijo, para todo destino. -/
def MaterialValue (a b : Value) : Value :=
  (a.flip.join b).meet (b.flip.join a)

theorem material_value (M : Model W α) (w : W) (p q : Formula α) :
    eval M w (bicond p q) = MaterialValue (eval M w p) (eval M w q) := rfl

theorem detachment_iff (a : Value) :
    (∀ b, a.pos → (MaterialValue a b).pos → b.pos) ↔ ¬ (a.pos ∧ a.neg) := by
  constructor
  · exact fun h ha => h .no ha.1 ⟨Or.inl ha.2,Or.inr ha.1⟩
  · exact fun h _ ha he => he.1.resolve_left fun hn => h ⟨ha,hn⟩

theorem detach_if_consistent {w : W} (hc : Consistent M w p)
    (hp : Holds M w p) (he : Holds M w (bicond p q)) : Holds M w q :=
  (detachment_iff _).mpr hc (eval M w q) hp he

/-- Sobre un marco universal, designar la ausencia interna equivale
a designar el bicondicional material para cada par de mundos. El
cuantificador incluye los mundos sin nombre. -/
theorem material_all_iff (hu : Universal M.toFrame) (w : W) (p : Formula α) :
    (∀ u v, (MaterialValue (eval M u p) (eval M v p)).pos) ↔
      Holds M w (absence p) := by
  rw [absence_iff hu]
  constructor
  · intro h
    by_cases hg : ∀ u, Against M u p
    · exact Or.inl hg
    obtain ⟨u,hu'⟩ := Classical.not_forall.mp hg
    exact Or.inr fun v => (h u v).1.resolve_left hu'
  · intro h u v
    rcases h with hn|hp
    · exact ⟨Or.inl (hn u),Or.inl (hn v)⟩
    · exact ⟨Or.inr (hp v),Or.inr (hp u)⟩

def named (i j : World) (p : Formula α) := bicond (.atW i p) (.atW j p)

theorem named_of_absence (hu : Universal M.toFrame) (w : W) (p : Formula α)
    (h : Holds M w (absence p)) (i j : World) : Holds M w (named i j p) :=
  (material_all_iff hu w p).mpr h (M.name i) (M.name j)

theorem every_named (i j : World) (p : Statement) :
    Denial.Derives [] (named i j p) ∧ Inbox.Derives [] (named i j p) :=
  ⟨(Denial.adequacy ..).mpr fun _ hn w _ => named_of_absence hn.1 w p (hn.2.2.2 _ _) i j,
   (Inbox.adequacy ..).mpr fun _ hn w _ => named_of_absence hn.1.1 w p (hn.2 _ _) i j⟩

/-- El bicondicional textual entre A y 0 vale en un cálculo que no
autoriza la transferencia, incluso con las demás premisas del artículo. -/
theorem material_without_transfer (c : Comparison) :
    Denial.Derives [] (bicond (equality .A c) (equality .ordinary c)) ∧
    Denial.Derives premises (equality .A c) ∧
    ¬ Denial.Derives premises (equality .ordinary c) ∧
    ¬ Exchange Denial.Derives premises (equality .A c) (equality .ordinary c) := by
  have hs : System Denial.Derives := by rw [Denial.calculus_eq]; exact Denial.system
  have ha := hs.extension (choose_equality c)
  have hn : ¬ Denial.Derives premises (equality .ordinary c) :=
    fun h => Denial.no_A_transfer c ((Denial.adequacy ..).mp h)
  exact ⟨(every_named .A .ordinary (.atom c)).1,ha,hn,
    fun h => hn ((context_iff hs.consequence ha).mp h)⟩

/-- También falla el recíproco. La igualdad de valores permite
intercambiar nombres. Un valor sin ningún signo deja el bicondicional
material sin apoyo, incluso si ambos puntos tienen ese mismo valor. -/
theorem exchange_without_material (i j : World) (c : Comparison) :
    Exchange Global.proof [] (equality i c) (equality j c) ∧
    ¬ Global.proof [] (bicond (equality i c) (equality j c)) := by
  refine ⟨⟨Global.exchange i j _,Global.exchange j i _⟩,?_⟩
  intro h
  have hg := Global.constant_models (fun _ : Comparison => .neither)
  have hd := (Global.adequate ..).mp h _ hg .ordinary (models_nil _ _)
  exact hd.1.elim id id

/-- Los dos fenómenos persisten si exigimos en ambos casos una
lógica estructural, paraconsistente y con modalidad genuina. -/
theorem independent_readings (c : Comparison) :
    let a := equality .A c
    let z := equality .ordinary c
    (∃ S : Relation Comparison, System S ∧ DistinguishesPossibility S ∧
      S [] (bicond a z) ∧ ¬ Exchange S [] a z) ∧
    (∃ S : Relation Comparison, System S ∧ DistinguishesPossibility S ∧
      Exchange S [] a z ∧ ¬ S [] (bicond a z)) := by
  have hs : System Denial.Derives := by rw [Denial.calculus_eq]; exact Denial.system
  have hm : DistinguishesPossibility Denial.Derives := by
    rw [Denial.calculus_eq]; exact Denial.modality
  have hd := material_without_transfer c
  refine ⟨⟨_,hs,hm,hd.1,fun h => hd.2.2.1 ?_⟩,
    ⟨_,Pool.is_system Pool.left .np,Pool.genuinely_modal _ .np,
      ⟨Pool.transfer (g := Pool.left) (i := .A) (j := .ordinary) rfl _,
       Pool.transfer (g := Pool.left) (i := .ordinary) (j := .A) rfl _⟩,?_⟩⟩
  · exact hs.consequence.cut (by simpa using hd.2.1) h.1
  · intro h
    let N := Global.constant (fun _ : Comparison => .neither)
    have hn : Pool.generated Pool.left N :=
      (Pool.generated_iff (M := N) triangle_universal (fun _ _ he => he)).mpr
        (fun _ _ _ _ => rfl)
    exact (h N hn .ordinary (models_nil _ _)).1.elim id id

/-- Todo cálculo con corte que identifica A y 0 en ambos sentidos
para todas las fórmulas también devuelve la objeción de 0 a A. -/
theorem return_objection {S : Relation Comparison} (h : System S)
    (he : ∀ p, Exchange S [] (.atW .A p) (.atW .ordinary p))
    (hn : S premises (separation .ordinary .np)) : S premises (separation .A .np) := by
  have h0 : S premises (.atW .ordinary (.neg (.atom .np))) :=
    h.consequence.cut (Δ := [separation .ordinary .np]) (by simpa using hn)
      (h.extension (fun _ _ hm => hm (separation .ordinary .np) (.head _)))
  have ha : S premises (.atW .A (.neg (.atom .np))) :=
    h.consequence.cut (by simpa using h0) (he (.neg (.atom .np))).2
  exact h.consequence.cut (Δ := [.atW .A (.neg (.atom .np))]) (by simpa using ha)
    (h.extension (fun _ _ hm => hm (.atW .A (.neg (.atom .np))) (.head _)))

end Audit.Reduction.Equivalence
