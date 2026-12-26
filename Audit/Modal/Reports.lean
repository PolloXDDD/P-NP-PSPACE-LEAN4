import Audit.Modal.Witness

/-!
Recepción de informes en un punto distinguido. Los demás puntos mantienen
íntegros sus propios datos. A diferencia del agrupamiento simétrico, aquí
la transmisión de información tiene dirección.
-/
namespace Audit.Modal.Reports

variable {W α : Type}

def receive (F : Frame W) (w u : W) : Prop :=
  w = u ∨ (w = F.name .ordinary ∧ F.rel w u)

def gather (F : Frame W) (v : Valuation W α) : Valuation W α := fun w a =>
  ⟨∃ u, receive F w u ∧ (v u a).pos,∃ u, receive F w u ∧ (v u a).neg⟩

def summary (M : Model W α) : Model W α := ⟨M.toFrame,gather M.toFrame M.val⟩

def generated : Family α := fun M =>
  Universal M.toFrame ∧ Pool.Distinct M.toFrame ∧ ∃ v, M.val = gather M.toFrame v

def consequence : Relation α := Consequence generated

def Below (x y : Value) : Prop := (x.pos → y.pos) ∧ (x.neg → y.neg)

theorem below_refl (x : Value) : Below x x := ⟨id,id⟩

theorem other {M : Model W α} {u : W} (h : u ≠ M.name .ordinary) (a : α) :
    (summary M).val u a = M.val u a := by
  apply Value.ext
  · exact ⟨fun ⟨w,hw,ha⟩ => (hw.resolve_right (fun hc => h hc.1)).symm ▸ ha,
      fun ha => ⟨u,Or.inl rfl,ha⟩⟩
  · exact ⟨fun ⟨w,hw,ha⟩ => (hw.resolve_right (fun hc => h hc.1)).symm ▸ ha,
      fun ha => ⟨u,Or.inl rfl,ha⟩⟩

theorem at_summary {M : Model W α} (h : Universal M.toFrame) (a : α) :
    (summary M).val (M.name .ordinary) a =
      ⟨∃ w, (M.val w a).pos,∃ w, (M.val w a).neg⟩ := by
  apply Value.ext
  · exact ⟨fun ⟨w,_,hp⟩ => ⟨w,hp⟩,fun ⟨w,hp⟩ => ⟨w,Or.inr ⟨rfl,h _ _⟩,hp⟩⟩
  · exact ⟨fun ⟨w,_,hn⟩ => ⟨w,hn⟩,fun ⟨w,hn⟩ => ⟨w,Or.inr ⟨rfl,h _ _⟩,hn⟩⟩

variable {M : Model W α}

theorem generated_iff (hu : Universal M.toFrame) (hd : Pool.Distinct M.toFrame) :
    generated M ↔ ∀ w a, Below (M.val w a) (M.val (M.name .ordinary) a) := by
  constructor
  · rintro ⟨_,_,v,e⟩ w a
    rw [e]
    exact ⟨fun ⟨u,_,hp⟩ => ⟨u,Or.inr ⟨rfl,hu _ _⟩,hp⟩,
      fun ⟨u,_,hn⟩ => ⟨u,Or.inr ⟨rfl,hu _ _⟩,hn⟩⟩
  · intro h
    refine ⟨hu,hd,M.val,?_⟩
    funext w a
    have hh (u : W) (hu : receive M.toFrame w u) : Below (M.val u a) (M.val w a) := by
      rcases hu with rfl | ⟨rfl,_⟩
      · exact below_refl _
      · exact h _ _
    apply Value.ext
    · exact ⟨fun hp => ⟨w,Or.inl rfl,hp⟩,fun ⟨u,k,hp⟩ => (hh u k).1 hp⟩
    · exact ⟨fun hn => ⟨w,Or.inl rfl,hn⟩,fun ⟨u,k,hn⟩ => (hh u k).2 hn⟩

theorem below_eval (h : Universal M.toFrame) {w v : W} (p : Formula α)
    (hv : ∀ a, Below (M.val w a) (M.val v a)) :
    Below (eval M w p) (eval M v p) := by
  have hr : M.rel w = M.rel v := by
    funext u
    exact propext ⟨fun _ => h _ _,fun _ => h _ _⟩
  induction p with
  | atom a => exact hv a
  | neg p ih => exact ⟨ih.2,ih.1⟩
  | conj p q ih ik =>
    exact ⟨fun x => ⟨ih.1 x.1,ik.1 x.2⟩,fun x => Or.imp ih.2 ik.2 x⟩
  | disj p q ih ik =>
    exact ⟨fun x => Or.imp ih.1 ik.1 x,fun x => ⟨ih.2 x.1,ik.2 x.2⟩⟩
  | atW => exact below_refl _
  | box | dia => rw [eval,eval,hr]; exact below_refl _

theorem upwards (h : generated M) (w : W) (p : Formula α) :
    Below (eval M w p) (eval M (M.name .ordinary) p) :=
  below_eval h.1 p ((generated_iff h.1 h.2.1).mp h w)

theorem stable : Stable (generated (α := α)) := by
  intro U M h σ
  apply (generated_iff (M := revalue M σ) h.1 h.2.1).mpr
  exact fun w a => upwards h w (σ a)

theorem transfer (i : World) (p : Formula α) :
    consequence [.atW i p] (.atW .ordinary p) := by
  intro U M h w hm
  exact (upwards h (M.name i) p).1 (hm _ (.head _))

theorem possible_to_report (p : Formula α) :
    consequence [.dia p] (.atW .ordinary p) := by
  intro U M h w hm
  obtain ⟨u,_,hp⟩ := (holds_dia ..).mp (hm _ (.head _))
  exact (upwards h u p).1 hp

theorem test_generated : generated (Pool.test (α := α)) :=
  (generated_iff (M := Pool.test) Pool.four_universal Pool.four_distinct).mpr
    fun _ _ => ⟨fun _ => trivial,fun _ => trivial⟩

theorem is_system (a : α) : System (consequence (α := α)) := by
  apply semantic_system stable
  refine ⟨.atom a,.box (.atom a),fun h => ?_⟩
  have hm : Models Pool.test (some .ordinary) [.atom a,.neg (.atom a)] :=
    (models_cons ..).mpr ⟨trivial,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩
  exact (holds_box ..).mp (h Pool.test test_generated _ hm) none trivial

theorem genuinely_modal (a : α) : DistinguishesPossibility (consequence (α := α)) := by
  refine ⟨.atom a,fun h => ?_⟩
  have hm : Models Pool.test none [.dia (.atom a)] :=
    (models_cons ..).mpr ⟨(holds_dia ..).mpr ⟨some .A,trivial,trivial⟩,models_nil _ _⟩
  exact h Pool.test test_generated none hm

end Audit.Modal.Reports
