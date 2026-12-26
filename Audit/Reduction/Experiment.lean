import Audit.Reduction.Sources

/-!
Comparación de cinco cálculos sintácticos. Las marcas de cada fila son
decisiones de derivabilidad para las fórmulas indicadas. Los resultados
negativos se justifican por modelos, no por agotar una búsqueda acotada.
-/
namespace Audit.Reduction.Experiment
open Modal Argument Barrier

inductive Mode where
  | base | denial | reports | inbox | uniform
  deriving DecidableEq, Repr

def calculus : Mode → Relation Comparison
  | .base => Modal.Derives
  | .denial => Denial.Derives
  | .reports => Reports.Derives
  | .inbox => Inbox.Derives
  | .uniform => Global.proof

def family : Mode → Family Comparison
  | .base => fun _ => True
  | .denial => Denial.models
  | .reports => Reports.generated
  | .inbox => Inbox.models
  | .uniform => Global.models

theorem adequate (m : Mode) (Γ : List Statement) (p : Statement) :
    calculus m Γ p ↔ Consequence (family m) Γ p := by
  cases m
  · rw [calculus,Modal.adequacy]
    exact ⟨fun h _ M _ => h M,fun h _ M => h M trivial⟩
  · exact Denial.adequacy ..
  · exact Reports.adequacy ..
  · exact Inbox.adequacy ..
  · exact Global.adequate ..

variable {W : Type} {M : Model W Comparison}

theorem denials (h : Denial.models M) (m : Mode) (hm : m = .base ∨ m = .denial) :
    family m M := by
  rcases hm with rfl|rfl
  · trivial
  · exact h

theorem receives (m : Mode) (hm : m = .reports ∨ m = .inbox ∨ m = .uniform)
    (h : family m M) : Reports.generated M := by
  rcases hm with rfl|rfl|rfl
  · exact h
  · exact h.1
  · exact ((both_directions h.1 h.2.1).mp h.2.2).2

theorem common (m : Mode) {v : Comparison → Value} (h : ∀ a, (v a).pos ∨ (v a).neg) :
    family m (Global.constant v) := by
  have hg := Global.constant_models v
  have hi := Inbox.constant_models h
  cases m
  · trivial
  · exact ⟨hg.1,hg.2.1,((both_directions hg.1 hg.2.1).mp hg.2.2).1,hi.2⟩
  · exact hi.1
  · exact hi
  · exact hg

inductive Input where
  | p | q | b
  deriving DecidableEq, Repr

abbrev Switches := Input → Bool

def literal : Input → Statement
  | .p => .atom .np
  | .q => .atom .space
  | .b => .neg (.atom .np)

def atName : Input → World → Statement
  | .p, i => equality i .np
  | .q, i => equality i .space
  | .b, i => separation i .np

theorem atName_spec (s : Input) (i : World) (w : W) (N : Model W Comparison) :
    Holds N w (atName s i) ↔ Holds N (N.name i) (literal s) := by
  cases s <;> exact Iff.rfl

def place : Input → World
  | .p | .q => .A
  | .b => .B

def selected (x : Switches) : List Statement :=
  ([Input.q,.p,.b].filter x).map (fun s => atName s (place s))

theorem all_selected : selected (fun _ => true) = premises := rfl

theorem selected_iff (x : Switches) (w : W) :
    Models M w (selected x) ↔ ∀ s, x s = true → Holds M (M.name (place s)) (literal s) := by
  have named (s : Input) : Holds M w (atName s (place s)) ↔
      Holds M (M.name (place s)) (literal s) := atName_spec ..
  constructor
  · intro h s hs
    apply (named s).mp
    apply h _ (List.mem_map_of_mem (List.mem_filter.mpr ⟨?_,hs⟩))
    cases s <;> simp
  · intro h p hp
    obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hp
    exact (named s).mpr (h s (List.mem_filter.mp hs).2)

theorem shrink (x : Switches) {w : W} (h : Models M w premises) : Models M w (selected x) := by
  rw [← all_selected] at h
  exact (selected_iff ..).mpr fun s _ => (selected_iff ..).mp h s rfl

def omitValue : Input → Comparison → Value
  | .p, .np | .q, .space => .no
  | .b, .np => .yes
  | _, _ => .both

theorem omitted (m : Mode) (x : Switches) (s : Input) (h : x s ≠ true) :
    ∃ N : Model World Comparison, family m N ∧ Models N .ordinary (selected x) ∧
      ∀ w, ¬ Holds N w (literal s) := by
  refine ⟨Global.constant (omitValue s),common m ?_,(selected_iff ..).mpr ?_,?_⟩
  · intro a
    cases s <;> cases a <;> first | exact Or.inl trivial | exact Or.inr trivial
  · intro t ht
    have hn : s ≠ t := fun e => h (e.symm ▸ ht)
    cases s <;> cases t <;> first | exact trivial | exact (hn rfl).elim
  · intro w
    cases s <;> exact id

def isolated : Model World Comparison :=
  ⟨⟨fun _ _ => False,id⟩,fun _ _ => .both⟩

theorem isolated_ok : Models isolated .ordinary premises := by
  rw [← all_selected,selected_iff]
  intro s _
  cases s <;> exact trivial

theorem possibility (m : Mode) (x : Switches) (s : Input) :
    calculus m (selected x) (.dia (literal s)) ↔ m ≠ .base ∧ x s = true := by
  rw [adequate]
  constructor
  · intro d
    constructor
    · rintro rfl
      obtain ⟨_,h,_⟩ := d isolated trivial .ordinary (shrink x isolated_ok)
      exact h
    · apply Classical.byContradiction
      intro h
      obtain ⟨N,hn,hs,hf⟩ := omitted m x s h
      obtain ⟨u,_,hu⟩ := d N hn .ordinary hs
      exact hf u hu
  · rintro ⟨hm,h⟩ U N hn w hw
    have hu : Universal N.toFrame := by
      cases m
      · exact (hm rfl).elim
      · exact hn.1
      · exact hn.1
      · exact hn.1.1
      · exact hn.1
    exact ⟨_,hu _ _,(selected_iff ..).mp hw _ h⟩

def incoming : Mode → Bool
  | .base | .denial => false
  | _ => true

theorem at_zero (m : Mode) (x : Switches) (s : Input) :
    calculus m (selected x) (atName s .ordinary) ↔ incoming m = true ∧ x s = true := by
  rw [adequate]
  constructor
  · intro d
    constructor
    · by_cases hm : m = .base ∨ m = .denial
      · have hd (b) := d (oneSided b) (denials (Denial.example_models b) m hm)
          .ordinary (shrink x (oneSided_premises _ _))
        cases s
        · exact False.elim (hd false)
        · exact False.elim (hd false)
        · exact False.elim (hd true)
      · cases m <;> first | rfl | simp at hm
    · apply Classical.byContradiction
      intro h
      obtain ⟨N,hn,hs,hf⟩ := omitted m x s h
      exact hf _ ((atName_spec ..).mp (d N hn .ordinary hs))
  · rintro ⟨hm,h⟩ U N hn w hw
    have hg := receives m (by cases m <;> simp_all [incoming]) hn
    have hk := (Reports.upwards hg _ (literal s)).1 ((selected_iff ..).mp hw _ h)
    exact (atName_spec ..).mpr hk

/-- Propagación desde 0 compatible con las tres premisas sin @B p. -/
def low : Model World Comparison :=
  ⟨triangle,fun w c => match c with
    | .np => match w with | .A => .both | _ => .no
    | .space => .yes⟩

theorem low_model : Denial.models low ∧ Models low .ordinary premises := by
  have hu : Universal low.toFrame := triangle_universal
  have hb : BoxSupport low := by
    apply (box_support_iff hu).mpr
    intro a v
    cases a
    · exact ⟨False.elim,fun _ => by cases v <;> trivial⟩
    · exact Reports.below_refl _
  refine ⟨⟨hu,fun _ _ h => h,hb,(absence_scheme hu hb).mpr ?_⟩,?_⟩
  · intro a
    cases a
    · exact Or.inr trivial
    · exact Or.inl trivial
  · rw [← all_selected,selected_iff]
    intro s _
    cases s <;> exact trivial

theorem at_B (m : Mode) (x : Switches) :
    calculus m (selected x) (equality .B .np) ↔ m = .uniform ∧ x .p = true := by
  rw [adequate]
  constructor
  · intro d
    constructor
    · have ha (h : family m low) : False := d _ h .ordinary (shrink x low_model.2)
      have hb (h : family m Inbox.exampleFrame) : False :=
        d _ h .ordinary (shrink x (Inbox.example_premises _))
      cases m
      · exact (ha trivial).elim
      · exact (ha low_model.1).elim
      · exact (hb Inbox.example_models.1).elim
      · exact (hb Inbox.example_models).elim
      · rfl
    · apply Classical.byContradiction
      intro h
      obtain ⟨N,hn,hs,hf⟩ := omitted m x .p h
      exact hf (N.name .B) (d N hn .ordinary hs)
  · rintro ⟨rfl,h⟩ U N hn w hw
    have hp := (selected_iff ..).mp hw .p h
    exact (Global.adequate ..).mp (Global.exchange .A .B (.atom Comparison.np)) N hn w
      ((models_cons ..).mpr ⟨hp,models_nil _ _⟩)

theorem no_neg_q (m : Mode) (x : Switches) :
    ¬ calculus m (selected x) (separation .ordinary .space) := by
  let v : Comparison → Value := fun c => if c = .np then .both else .yes
  have hm : Models (Global.constant v) .ordinary premises := by
    rw [← all_selected,selected_iff]
    intro s _
    cases s <;> trivial
  intro d
  exact (adequate ..).mp d _ (common m (v := v) (fun a => Or.inl (by cases a <;> trivial)))
    .ordinary (shrink x hm)

theorem conjunction (m : Mode) (Γ : List Statement) (p q : Statement) :
    calculus m Γ (.conj p q) ↔ calculus m Γ p ∧ calculus m Γ q := by
  rw [adequate,adequate,adequate]
  exact ⟨fun h => ⟨fun N hn w hm => (h N hn w hm).1,fun N hn w hm => (h N hn w hm).2⟩,
    fun h => fun N hn w hm => ⟨h.1 N hn w hm,h.2 N hn w hm⟩⟩

/-- Un modelo con recepción, signos opuestos en A y B y ambos en 0.
La ausencia interna falla incluso con las tres premisas. -/
def splitSigns : Model World Comparison :=
  ⟨triangle,fun w _ => match w with | .A => .yes | .B => .no | .ordinary => .both⟩

theorem split_model :
    Reports.generated splitSigns ∧ Models splitSigns .ordinary premises ∧
    ¬ Holds splitSigns .ordinary (absence (.atom .np)) := by
  have hu : Universal splitSigns.toFrame := triangle_universal
  refine ⟨(Reports.generated_iff hu (fun _ _ h => h)).mpr ?_,?_,?_⟩
  · exact fun _ _ => ⟨fun _ => trivial,fun _ => trivial⟩
  · rw [← all_selected,selected_iff]
    intro s _
    cases s <;> exact trivial
  · intro h
    rcases (absence_iff hu ..).mp h with hn|hp
    · exact hn .A
    · exact hp .B

theorem uniform_absence (x : Switches) :
    Global.proof (selected x) (absence (.atom .np)) ↔ x .p = true ∨ x .b = true := by
  rw [Global.adequate]
  constructor
  · intro d
    apply Classical.byContradiction
    intro h
    let v : Comparison → Value := fun c => if c = .np then .neither else .yes
    have hm : Models (Global.constant v) .ordinary (selected x) := by
      rw [selected_iff]
      intro s hs
      cases s
      · exact (h (Or.inl hs)).elim
      · trivial
      · exact (h (Or.inr hs)).elim
    have hg := Global.constant_models v
    rcases (absence_iff hg.1 ..).mp (d _ hg .ordinary hm) with hn|hp
    · exact hn .A
    · exact hp .A
  · intro h U N hn w hw
    apply (absence_iff hn.1 ..).mpr
    have e := Global.homogeneous hn (.atom .np)
    rcases h with hp|hb
    · right
      intro v
      unfold Holds
      rw [← e (N.name .A) v]
      exact (selected_iff ..).mp hw .p hp
    · left
      intro v
      unfold Against
      rw [← e (N.name .B) v]
      exact (selected_iff ..).mp hw .b hb

def noBarrier (m : Mode) (x : Switches) : Bool :=
  match m with
  | .base | .reports => false
  | .denial | .inbox => true
  | .uniform => x .p || x .b

theorem absence_checked (m : Mode) (x : Switches) :
    calculus m (selected x) (absence (.atom .np)) ↔ noBarrier m x = true := by
  have fail (hf : family m splitSigns) :
      ¬ calculus m (selected x) (absence (.atom .np)) :=
    fun d => split_model.2.2 ((adequate ..).mp d _ hf .ordinary (shrink x split_model.2.1))
  cases m
  · exact iff_of_false (fail trivial) (by simp [noBarrier])
  · exact iff_of_true ((Denial.adequacy ..).mpr (fun _ h _ _ => h.2.2.2 _ _)) rfl
  · exact iff_of_false (fail split_model.1) (by simp [noBarrier])
  · exact iff_of_true ((Inbox.adequacy ..).mpr (fun _ h _ _ => h.2 _ _)) rfl
  · exact (uniform_absence x).trans (by simp [noBarrier])

theorem modality_checked (m : Mode) :
    DistinguishesPossibility (calculus m) ↔ m ≠ .uniform := by
  cases m
  · refine iff_of_true ⟨.atom .np,fun h => ?_⟩ (by decide)
    exact (Modal.adequacy ..).mp h Inbox.exampleFrame .B
      ((models_cons ..).mpr ⟨⟨.A,trivial,trivial⟩,models_nil _ _⟩)
  · rw [calculus,Denial.calculus_eq]
    exact iff_of_true Denial.modality (by decide)
  · exact iff_of_true Reports.syntactic_witness.2.1 (by decide)
  · rw [calculus,Inbox.calculus_eq]
    exact iff_of_true Inbox.modality (by decide)
  · exact iff_of_false Global.modal_cost (by decide)

theorem extra_checked (m : Mode) (x : Switches) :
    calculus m (selected x) (Sources.extra (.atom .np)) ↔ noBarrier m x = true := by
  rw [← absence_checked,adequate,adequate]
  constructor
  · intro d U N hn w hw
    have fail (hf : family m splitSigns) : False :=
      (d _ hf .ordinary (shrink x split_model.2.1)).elim id id
    cases m
    · exact (fail trivial).elim
    · exact hn.2.2.2 _ _
    · exact (fail split_model.1).elim
    · exact hn.2 _ _
    · apply (absence_iff hn.1 ..).mpr
      have he := Global.homogeneous hn (.atom .np)
      rcases d N hn w hw with ha|hb
      · left
        intro v
        unfold Against
        rw [← he (N.name .A) v]
        exact ha
      · right
        intro v
        unfold Holds
        rw [← he (N.name .B) v]
        exact hb
  · intro d U N hn w hw
    have fail (hf : family m splitSigns) : False :=
      split_model.2.2 (d _ hf .ordinary (shrink x split_model.2.1))
    have hu : Universal N.toFrame := by
      cases m
      · exact (fail trivial).elim
      · exact hn.1
      · exact hn.1
      · exact hn.1.1
      · exact hn.1
    exact Sources.additional_sign hu w _ (d N hn w hw)

def highOut : Model World Comparison :=
  ⟨triangle,fun w _ => match w with | .B => .both | _ => .yes⟩

theorem high_out_model : Denial.models highOut ∧ Models highOut .ordinary premises := by
  have hu : Universal highOut.toFrame := triangle_universal
  have hb : BoxSupport highOut :=
    (box_support_iff hu).mpr fun _ v => ⟨fun _ => by cases v <;> trivial,False.elim⟩
  refine ⟨⟨hu,fun _ _ h => h,hb,(absence_scheme hu hb).mpr (fun _ => Or.inl trivial)⟩,?_⟩
  rw [← all_selected,selected_iff]
  intro s _
  cases s <;> trivial

theorem against_A (m : Mode) (x : Switches) :
    calculus m (selected x) (separation .A .np) ↔ m = .uniform ∧ x .b = true := by
  rw [adequate]
  constructor
  · intro d
    constructor
    · have ha (h : family m highOut) : False := d _ h .ordinary (shrink x high_out_model.2)
      have hb (h : family m Sources.high) : False :=
        d _ h .ordinary (shrink x Sources.high_model.2)
      cases m
      · exact (ha trivial).elim
      · exact (ha high_out_model.1).elim
      · exact (hb Sources.high_model.1.1).elim
      · exact (hb Sources.high_model.1).elim
      · rfl
    · apply Classical.byContradiction
      intro h
      obtain ⟨N,hn,hs,hf⟩ := omitted m x .b h
      exact hf (N.name .A) (d N hn .ordinary hs)
  · rintro ⟨rfl,h⟩ U N hn w hw
    change (eval N (N.name .A) (.atom .np)).neg
    rw [← Global.homogeneous hn _ (N.name .B) (N.name .A)]
    exact (selected_iff ..).mp hw .b h

inductive Target where
  | possible (s : Input)
  | zero (s : Input)
  | article | joint | atB | againstQ | coexistence | absence | extra | againstA
  deriving Repr

def formula : Target → Statement
  | .possible s => .dia (literal s)
  | .zero s => atName s .ordinary
  | .article => goal
  | .joint => Inbox.joint
  | .atB => equality .B .np
  | .againstQ => separation .ordinary .space
  | .coexistence => coexist (.atom .np)
  | .absence => Barrier.absence (.atom .np)
  | .extra => Sources.extra (.atom .np)
  | .againstA => separation .A .np

def answer (m : Mode) (x : Switches) : Target → Bool
  | .possible s => m != .base && x s
  | .zero s => incoming m && x s
  | .article => incoming m && x .p && x .q
  | .joint => incoming m && x .p && x .q && x .b
  | .atB => m == .uniform && x .p
  | .againstQ => false
  | .coexistence => m != .base && x .p && x .b
  | .absence | .extra => noBarrier m x
  | .againstA => m == .uniform && x .b

/-- Exactitud de las catorce respuestas para cada uno de los ocho
subconjuntos y cada cálculo. La cuantificación es sobre pruebas completas. -/
theorem answer_spec (m : Mode) (x : Switches) (t : Target) :
    answer m x t = true ↔ calculus m (selected x) (formula t) := by
  have hg : calculus m (selected x) goal ↔
      (incoming m = true ∧ x .p = true) ∧ x .q = true := by
    rw [goal,conjunction]
    exact ((and_congr (at_zero m x .p) (at_zero m x .q))).trans
      ⟨fun h => ⟨h.1,h.2.2⟩,fun h => ⟨h.1,h.1.1,h.2⟩⟩
  cases t with
  | possible s => simp [answer,formula,possibility]
  | zero s => simp [answer,formula,at_zero]
  | article => simp [answer,formula,hg]
  | joint =>
    rw [formula,Inbox.joint,conjunction,hg]
    simp only [answer,Bool.and_eq_true]
    exact ⟨fun h => ⟨h.1,(at_zero m x .b).mpr ⟨h.1.1.1,h.2⟩⟩,
      fun h => ⟨h.1,((at_zero m x .b).mp h.2).2⟩⟩
  | atB => simp [answer,formula,at_B]
  | againstQ => simp [answer,formula,no_neg_q]
  | coexistence =>
    rw [formula,coexist,conjunction]
    simp only [answer,Bool.and_eq_true,bne_iff_ne]
    exact ⟨fun h => ⟨(possibility m x .p).mpr h.1,(possibility m x .b).mpr ⟨h.1.1,h.2⟩⟩,
      fun h => ⟨(possibility m x .p).mp h.1,((possibility m x .b).mp h.2).2⟩⟩
  | absence => exact (absence_checked m x).symm
  | extra => exact (extra_checked m x).symm
  | againstA => simp [answer,formula,against_A]

end Audit.Reduction.Experiment
