import Audit.Reduction.Polarity
import Audit.Logic.Adequacy

/-!
El universo hipotético con igualdad completa de valor entre el mundo 0
y □. Se caracteriza por una traducción al cálculo ya verificado. La
traducción no menciona el problema P frente a NP.
-/
namespace Audit.Reduction.Global
open Modal Argument Machine Article Separation Results

variable {α W : Type}

/-- Solo en el cálculo hipotético se pueden suprimir estas modalidades.
La corrección y la completitud respecto de BoxValue se prueban abajo. -/
def project : Formula α → Formula α
  | .atom a => .atom a
  | .neg p => .neg (project p)
  | .conj p q => .conj (project p) (project q)
  | .disj p q => .disj (project p) (project q)
  | .box p | .dia p | .atW _ p => project p

def proof : Relation α :=
  fun Γ p => Derives (Γ.map project) (project p)

def models : Family α := fun M =>
  Universal M.toFrame ∧ Pool.Distinct M.toFrame ∧ BoxValue M

variable {M : Model W α}

theorem homogeneous (h : models M) : Homogeneous M := (box_value_iff h.1).mp h.2.2

theorem dia_value (h : models M) (w : W) (p : Formula α) :
    eval M w (.dia p) = eval M w p := by
  have he := homogeneous h p
  apply Value.ext
  · exact ⟨fun ⟨v,_,hp⟩ => (he v w) ▸ hp,fun hp => ⟨w,h.1 _ _,hp⟩⟩
  · exact ⟨fun hn => hn w (h.1 _ _),fun hn v _ => (he w v) ▸ hn⟩

theorem box_value (h : models M) (w : W) (p : Formula α) :
    eval M w (.box p) = eval M w p :=
  (homogeneous h _ w (M.name .ordinary)).trans
    ((h.2.2 p).symm.trans (homogeneous h p _ w))

theorem eval_project (h : models M) (w : W) (p : Formula α) :
    eval M w (project p) = eval M w p := by
  induction p with
  | atom => rfl
  | neg p ih => rw [project,eval,ih,eval]
  | conj p q ih ik | disj p q ih ik => rw [project,eval,ih,ik,eval]
  | box p ih => exact ih.trans (box_value h w p).symm
  | dia p ih => exact ih.trans (dia_value h w p).symm
  | atW i p ih => exact ih.trans (homogeneous h p w (M.name i))

/-- Tres nombres distintos, con la misma valuación en cada punto. -/
def constant (v : α → Value) : Model World α := ⟨triangle,fun _ => v⟩

theorem constant_models (v : α → Value) : models (constant v) :=
  ⟨triangle_universal,fun _ _ he => he,
    (box_value_iff (M := constant v) triangle_universal).mpr
      ((homogeneous_iff_atoms triangle_universal).mpr (fun _ _ _ => rfl))⟩

theorem eval_constant (M : Model W α) (w : W) (p : Formula α) :
    eval (constant (M.val w)) .ordinary p = eval M w (project p) := by
  have h := constant_models (M.val w)
  induction p with
  | atom => rfl
  | neg p ih => rw [project,eval,eval,ih]
  | conj p q ih ik | disj p q ih ik => rw [project,eval,eval,ih,ik]
  | box p ih => exact (box_value h _ _).trans ih
  | dia p ih => exact (dia_value h _ _).trans ih
  | atW i p ih => exact (homogeneous h p i .ordinary).trans ih

/-- La regla de proyección no se postula en Lean. Su alcance exacto es
la familia universal de tres nombres distintos con invariancia bilateral. -/
theorem adequate (Γ : List (Formula α)) (p : Formula α) :
    proof Γ p ↔ Consequence models Γ p := by
  rw [proof,adequacy]
  constructor
  · intro h V N hn w hm
    unfold Holds
    rw [← eval_project hn w p]
    apply h N w
    intro q hq
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hq
    unfold Holds
    rw [eval_project hn]
    exact hm _ hu
  · intro h V N w hm
    unfold Holds
    rw [← eval_constant N w p]
    apply h _ (constant_models _) .ordinary
    intro q hq
    unfold Holds
    rw [eval_constant]
    exact hm _ (List.mem_map_of_mem hq)

theorem proof_eq : proof (α := α) = Consequence models :=
  funext fun Γ => funext fun p => propext (adequate Γ p)

theorem stable : Stable (models (α := α)) := by
  intro V N h σ
  refine ⟨h.1,h.2.1,(box_value_iff (M := revalue N σ) h.1).mpr ?_⟩
  apply (homogeneous_iff_atoms (M := revalue N σ) h.1).mpr
  exact fun a => homogeneous h (σ a)

theorem no_explosion : ¬ proof [.atom Comparison.np,.neg (.atom .np)] (.atom .space) := by
  let v : Comparison → Value := fun c => if c = .np then .both else .no
  intro h
  exact (adequate ..).mp h _ (constant_models v) .ordinary
    ((models_cons ..).mpr ⟨trivial,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩)

theorem system : System (proof (α := Comparison)) := by
  have h : Paraconsistent (proof (α := Comparison)) :=
    ⟨.atom .np,.atom .space,no_explosion⟩
  rw [proof_eq] at h ⊢
  exact semantic_system stable h

theorem exchange (i j : World) (p : Formula α) :
    proof [.atW i p] (.atW j p) := by
  apply (adequate ..).mpr
  intro V N hn w hm
  apply (holds_at ..).mpr
  unfold Holds
  rw [← homogeneous hn p (N.name i) (N.name j)]
  exact hm _ (.head _)

theorem modal_cost : ¬ DistinguishesPossibility (proof (α := α)) := by
  rintro ⟨p,hp⟩
  apply hp
  apply (adequate ..).mpr
  intro V N hn w hm
  unfold Holds
  rw [← dia_value hn w p]
  exact hm _ (.head _)

theorem transfer_B (c : Comparison) : proof [separation .B c] (separation .ordinary c) := by
  apply (adequate ..).mpr
  intro V N hn w hm
  change (eval N (N.name .ordinary) (.atom c)).neg
  rw [← homogeneous hn _ (N.name .B) (N.name .ordinary)]
  exact hm _ (.head _)

theorem positive_result : proof premises goal := by
  apply (adequate ..).mpr
  intro V N hn w hm
  have hp (c : Comparison) : Holds N w (equality .ordinary c) := by
    change (eval N (N.name .ordinary) (.atom c)).pos
    rw [← homogeneous hn _ (N.name .A) (N.name .ordinary)]
    exact choose_equality c N w hm
  exact (holds_conj ..).mpr ⟨hp .np,hp .space⟩

theorem negative_result : proof premises (separation .ordinary .np) :=
  system.consequence.weakening (by simp [premises,barrier]) (transfer_B .np)

/-- No todas las fórmulas se deducen ni siquiera de las premisas
concretas del artículo. Para q solo se recibió un dato positivo. -/
theorem article_nontrivial : ¬ proof premises (separation .ordinary .space) := by
  let v : Comparison → Value := fun c => if c = .np then .both else .yes
  intro h
  exact (adequate ..).mp h _ (constant_models v) .ordinary
    ((models_cons ..).mpr ⟨trivial,(models_cons ..).mpr
      ⟨trivial,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩⟩)

theorem not_sound_for_machines : ¬ SoundIn proof concrete := by
  intro h
  have ht := exchange .A .B (.atom Comparison.np)
  exact B_separates (h ht empty ((models_cons ..).mpr ⟨positive_A .np,models_nil _ _⟩))

theorem hypothetical_reduction :
    System (proof (α := Comparison)) ∧
    proof premises (separation .ordinary .np) ∧ proof premises goal ∧
    ¬ proof premises (separation .ordinary .space) ∧
    ¬ DistinguishesPossibility (proof (α := Comparison)) ∧ ¬ SoundIn proof concrete :=
  ⟨system,negative_result,positive_result,article_nontrivial,modal_cost,not_sound_for_machines⟩

end Audit.Reduction.Global
