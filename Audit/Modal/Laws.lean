import Audit.Modal

/-!
Condiciones exactas sobre el marco. La reflexividad permite pasar de
necesidad a actualidad. Pasar de posibilidad a actualidad para cualquier
valuación es una regla estrictamente más restrictiva en marcos reflexivos.
-/
namespace Audit.Modal

variable {α W : Type}

def Reflexive (F : Frame W) : Prop := ∀ w, F.rel w w
def Transitive (F : Frame W) : Prop := ∀ x y z, F.rel x y → F.rel y z → F.rel x z
def Symmetric (F : Frame W) : Prop := ∀ x y, F.rel x y → F.rel y x
def Universal (F : Frame W) : Prop := ∀ x y, F.rel x y
def EquivalenceFrame (F : Frame W) : Prop := Reflexive F ∧ Transitive F ∧ Symmetric F

theorem universal_equivalence {F : Frame W} (h : Universal F) : EquivalenceFrame F :=
  ⟨fun _ => h _ _,fun _ _ _ _ _ => h _ _,fun _ _ _ => h _ _⟩

variable {M : Model W α} {w u : W} {p : Formula α}

theorem box_T (h : Reflexive M.toFrame) (hp : Holds M w (.box p)) : Holds M w p :=
  (holds_box ..).mp hp w (h w)

theorem box_four (h : Transitive M.toFrame) (hp : Holds M w (.box p)) :
    Holds M w (.box (.box p)) :=
  (holds_box ..).mpr fun u hu => (holds_box ..).mpr fun v hv =>
    (holds_box ..).mp hp v (h w u v hu hv)

theorem dia_five (h : EquivalenceFrame M.toFrame) (hp : Holds M w (.dia p)) :
    Holds M w (.box (.dia p)) := by
  obtain ⟨v,hv,hp⟩ := (holds_dia ..).mp hp
  exact (holds_box ..).mpr fun u hu =>
    (holds_dia ..).mpr ⟨v,h.2.1 u w v (h.2.2 w u hu) hv,hp⟩

theorem name_to_dia {i : World} (h : M.rel w (M.name i)) (hp : Holds M w (.atW i p)) :
    Holds M w (.dia p) := (holds_dia ..).mpr ⟨M.name i,h,hp⟩

def AtomTest (F : Frame W) (P : W → Prop) : Model W Unit :=
  ⟨F,fun u _ => .classical (P u)⟩

/-- Estas caracterizaciones cuantifican sobre cualquier valuación, incluyendo
las bivalentes que distinguen dos mundos mediante un solo átomo. -/
theorem box_to_actual_iff (F : Frame W) (w : W) :
    (∀ (v : Valuation W Unit) (p : Formula Unit),
      Holds ⟨F,v⟩ w (.box p) → Holds ⟨F,v⟩ w p) ↔ F.rel w w := by
  constructor
  · intro h
    exact h (AtomTest F (F.rel w)).val (.atom ()) ((holds_box ..).mpr fun _ hu => hu)
  · exact fun hr _ _ hp => (holds_box ..).mp hp w hr

theorem possible_to_actual_iff (F : Frame W) (w : W) :
    (∀ (v : Valuation W Unit) (p : Formula Unit),
      Holds ⟨F,v⟩ w (.dia p) → Holds ⟨F,v⟩ w p) ↔ ∀ u, F.rel w u → u = w := by
  constructor
  · intro h u hu
    exact h (AtomTest F (fun x => u = x)).val (.atom ()) ((holds_dia ..).mpr ⟨u,hu,rfl⟩)
  · intro h v p hp
    obtain ⟨u,hu,hp⟩ := (holds_dia ..).mp hp
    exact h u hu ▸ hp

theorem name_to_actual_iff (F : Frame W) (i : World) (w : W) :
    (∀ (v : Valuation W Unit) (p : Formula Unit),
      Holds ⟨F,v⟩ w (.atW i p) → Holds ⟨F,v⟩ w p) ↔ F.name i = w := by
  constructor
  · intro h
    exact h (AtomTest F (fun x => F.name i = x)).val (.atom ()) (show F.name i = F.name i from rfl)
  · intro h v p hp
    exact h ▸ (holds_at ..).mp hp

/-- La bivalencia de todos los átomos se conserva incluso con sucesores infinitos. -/
def Bivalent (N : Model W α) : Prop := ∀ w a, (N.val w a).neg ↔ ¬ (N.val w a).pos

theorem classical_fragment (h : Bivalent M) (w : W) (p : Formula α) :
    Against M w p ↔ ¬ Holds M w p := by
  classical
  unfold Against Holds
  induction p generalizing w with
  | atom a => exact h _ _
  | neg p ih => simp only [eval,Value.flip,ih,Classical.not_not]
  | conj p q ih ik =>
    simp only [eval,Value.meet,ih,ik]
    exact Classical.not_and_iff_not_or_not.symm
  | disj p q ih ik => simp only [eval,Value.join,ih,ik,not_or]
  | atW i p ih => exact ih _
  | box p ih =>
    simp only [eval,ih,Classical.not_forall]
    exact ⟨fun ⟨u,hu,hp⟩ => ⟨u,hu,hp⟩,fun ⟨u,hu,hp⟩ => ⟨u,hu,hp⟩⟩
  | dia p ih => simp only [eval,ih,not_exists,not_and]

theorem no_glut (h : Bivalent M) (w : W) (p : Formula α) :
    ¬ (Holds M w p ∧ Holds M w (.neg p)) :=
  fun hp => (classical_fragment h w p).mp hp.2 hp.1

/-- Dos átomos diferentes y un punto reflexivo. Los booleanos son nombres. -/
def inconsistent : Model Unit Bool :=
  ⟨⟨fun _ _ => True,fun _ => ()⟩, fun _ a => if a then .both else .no⟩

theorem inconsistency_possible :
    Models inconsistent () [.atom true, .neg (.atom true)] ∧
      ¬ Holds inconsistent () (.atom false) :=
  ⟨(models_cons ..).mpr ⟨trivial,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩,id⟩

theorem non_explosion :
    ¬ Entails [.atom true, .neg (.atom true)] (.atom false) :=
  fun h => inconsistency_possible.2 (h inconsistent () inconsistency_possible.1)

theorem modal_non_explosion :
    ¬ Entails [.box (.atom true), .box (.neg (.atom true))] (.dia (.atom false)) := by
  intro h
  have hp : Models inconsistent () [.box (.atom true), .box (.neg (.atom true))] :=
    (models_cons ..).mpr ⟨(holds_box ..).mpr (fun _ _ => trivial),
      (models_cons ..).mpr ⟨(holds_box ..).mpr (fun _ _ => trivial),models_nil _ _⟩⟩
  obtain ⟨_,_,hf⟩ := (holds_dia ..).mp (h inconsistent () hp)
  exact hf

theorem material_detachment_fails :
    ¬ Entails [.atom true, bicond (.atom true) (.atom false)] (.atom false) := by
  intro h
  apply inconsistency_possible.2
  apply h inconsistent ()
  exact (models_cons ..).mpr ⟨trivial,(models_cons ..).mpr
    ⟨(holds_conj ..).mpr ⟨Or.inl trivial,Or.inr trivial⟩,models_nil _ _⟩⟩

end Audit.Modal
