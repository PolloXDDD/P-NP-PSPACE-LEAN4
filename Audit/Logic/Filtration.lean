import Audit.Logic.Profiles

/-!
Las aristas que salen de un perfil son las imágenes de las aristas que
salen de un representante. Los perfiles no realizados no alteran el lema
de verdad. Cada modalidad se conserva en ambos signos.
-/
namespace Audit.Modal.Filtration

variable {α W : Type} (M : Model W α) (Φ : List (Formula α))

noncomputable def finiteTable : Table Φ.length := by
  classical
  exact ⟨fun x y => decide (∃ u, M.rel (pick M Φ x) u ∧ project M Φ u = y),
    fun i => project M Φ (M.name i)⟩

noncomputable def filtered : Model (Key Φ.length) α :=
  ⟨(finiteTable M Φ).diagram.frame,fun x => M.val (pick M Φ x)⟩

theorem edge (x y : Key Φ.length) :
    (filtered M Φ).rel x y ↔ ∃ u, M.rel (pick M Φ x) u ∧ project M Φ u = y := by
  classical
  rw [filtered]
  change (finiteTable M Φ).diagram.frame.rel x y ↔ _
  rw [Table.adjacent,finiteTable]
  exact decide_eq_true_iff

theorem all_edges (x : Key Φ.length) (P : Key Φ.length → Prop) :
    (∀ y, (filtered M Φ).rel x y → P y) ↔
      ∀ u, M.rel (pick M Φ x) u → P (project M Φ u) := by
  constructor
  · exact fun h u hu => h _ ((edge ..).mpr ⟨u,hu,rfl⟩)
  · intro h y hy
    obtain ⟨u,hu,rfl⟩ := (edge ..).mp hy
    exact h u hu

theorem some_edge (x : Key Φ.length) (P : Key Φ.length → Prop) :
    (∃ y, (filtered M Φ).rel x y ∧ P y) ↔
      ∃ u, M.rel (pick M Φ x) u ∧ P (project M Φ u) := by
  constructor
  · rintro ⟨y,hy,hp⟩
    obtain ⟨u,hu,rfl⟩ := (edge ..).mp hy
    exact ⟨u,hu,hp⟩
  · exact fun ⟨u,hu,hp⟩ => ⟨_,(edge ..).mpr ⟨u,hu,rfl⟩,hp⟩

theorem truth (p : Formula α) (h : parts p ⊆ Φ) (w : W) :
    eval (filtered M Φ) (project M Φ w) p = eval M w p := by
  induction p generalizing w with
  | atom a => exact selected M Φ w (h (mem_parts _))
  | neg p ih =>
    have hh : parts p ⊆ Φ := fun _ k => h (.tail _ k)
    rw [eval,eval,ih hh]
  | atW i p ih =>
    exact ih (fun _ k => h (.tail _ k)) (M.name i)
  | conj p q ih ik | disj p q ih ik =>
    have hp : parts p ⊆ Φ := fun _ k => h (.tail _ (List.mem_append.mpr (Or.inl k)))
    have hq : parts q ⊆ Φ := fun _ k => h (.tail _ (List.mem_append.mpr (Or.inr k)))
    rw [eval,eval,ih hp,ik hq]
  | box p ih =>
    have hp : parts p ⊆ Φ := fun _ k => h (.tail _ k)
    refine Eq.trans ?_ (selected M Φ w (h (mem_parts _)))
    rw [eval,eval]
    apply Value.ext
    · exact (all_edges M Φ _ (fun y => (eval (filtered M Φ) y p).pos)).trans
        (by simp only [ih hp])
    · exact (some_edge M Φ _ (fun y => (eval (filtered M Φ) y p).neg)).trans
        (by simp only [ih hp])
  | dia p ih =>
    have hp : parts p ⊆ Φ := fun _ k => h (.tail _ k)
    refine Eq.trans ?_ (selected M Φ w (h (mem_parts _)))
    rw [eval,eval]
    apply Value.ext
    · exact (some_edge M Φ _ (fun y => (eval (filtered M Φ) y p).pos)).trans
        (by simp only [ih hp])
    · exact (all_edges M Φ _ (fun y => (eval (filtered M Φ) y p).neg)).trans
        (by simp only [ih hp])

theorem premises_preserved (Γ : List (Formula α)) (p : Formula α) (w : W)
    (h : Models M w Γ) :
    Models (filtered M (basis Γ p)) (project M (basis Γ p) w) Γ := by
  intro q hq
  unfold Holds
  rw [truth M _ q (basis_contains (.tail _ hq))]
  exact h q hq

theorem goal_preserved (Γ : List (Formula α)) (p : Formula α) (w : W) :
    Holds (filtered M (basis Γ p)) (project M (basis Γ p) w) p ↔ Holds M w p := by
  unfold Holds
  rw [truth M _ p (basis_contains (.head _))]

end Audit.Modal.Filtration
