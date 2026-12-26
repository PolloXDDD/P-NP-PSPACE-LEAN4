import Audit.Separation.Diagonal

/-!
El oráculo 0 se interpreta mediante Machine.empty. Aproximar un oráculo
significa acertar, con el tiempo, en toda tabla finita de preguntas. Los
radios se expresan como cotas estrictas para la longitud de las palabras.
-/
namespace Audit.Transfer
open Machine Separation

/-- Se incluye la palabra vacía en cuanto k es positivo. -/
def Agree (T U : Oracle) (k : Nat) : Prop :=
  ∀ w : Word, w.length < k → T w = U w

def splice (T R : Oracle) (k : Nat) : Oracle :=
  fun w => if w.length < k then T w else R w

/-- A partir de la longitud k se desactiva el oráculo. -/
def cut (O : Oracle) : Nat → Oracle := splice O empty

/-- Por debajo de la longitud k se desactiva el oráculo. -/
def tail (O : Oracle) : Nat → Oracle := splice empty O

def Approaches (s : Nat → Oracle) (T : Oracle) : Prop :=
  ∀ k, ∃ N, ∀ i ≥ N, Agree T (s i) k

def Often (F : Nat → Prop) : Prop := ∀ N, ∃ i ≥ N, F i

/-- En toda vecindad hay un testigo. Se permite el propio centro. -/
def Near (T : Oracle) (F : Oracle → Prop) : Prop :=
  ∀ k, ∃ U, Agree T U k ∧ F U

/-- Una sola tabla finita fuerza F en todas sus extensiones. -/
def Interior (T : Oracle) (F : Oracle → Prop) : Prop :=
  ∃ k, ∀ U, Agree T U k → F U

variable {T U R : Oracle} {k l : Nat} {s : Nat → Oracle} {F G : Oracle → Prop}

theorem zero_language (w : Word) : ¬ language empty w := Bool.false_ne_true

theorem Agree.refl (T : Oracle) (k : Nat) : Agree T T k := fun _ _ => rfl

theorem Agree.symm (h : Agree T U k) : Agree U T k := fun w hw => (h w hw).symm

theorem Agree.trans (h : Agree T U k) (g : Agree U R k) : Agree T R k :=
  fun w hw => (h w hw).trans (g w hw)

theorem Agree.mono (h : Agree T U k) (hle : l ≤ k) : Agree T U l :=
  fun w hw => h w (Nat.lt_of_lt_of_le hw hle)

theorem agree_all : (∀ k, Agree T U k) ↔ T = U :=
  ⟨fun h => funext fun w => h _ w (Nat.lt_succ_self _), by rintro rfl; exact Agree.refl T⟩

theorem agree_splice (T R : Oracle) (k : Nat) : Agree T (splice T R k) k :=
  fun _ hw => (ite_eq_left hw).symm

theorem splice_zero (T R : Oracle) : splice T R 0 = R := by
  funext w
  simp [splice]

theorem splice_large (T R : Oracle) {w : Word} (h : k ≤ w.length) :
    splice T R k w = R w := ite_eq_right (Nat.not_lt_of_ge h)

theorem splice_approaches (T R : Oracle) : Approaches (splice T R) T :=
  fun k => ⟨k, fun i hi => (agree_splice T R i).mono hi⟩

theorem tail_zero (O : Oracle) : tail O 0 = O := splice_zero _ _

theorem tail_approaches (O : Oracle) : Approaches (tail O) empty := splice_approaches _ _

theorem cut_approaches (O : Oracle) : Approaches (cut O) O := splice_approaches _ _

theorem unique_limit (h : Approaches s T) (g : Approaches s U) : T = U := by
  apply agree_all.mp
  intro k
  obtain ⟨a,ha⟩ := h k
  obtain ⟨b,hb⟩ := g k
  exact (ha _ (Nat.le_max_left a b)).trans (hb _ (Nat.le_max_right a b)).symm

theorem Near.of_center (h : F T) : Near T F := fun k => ⟨T, Agree.refl T k, h⟩

theorem Near.mono (h : Near T F) (g : ∀ U, F U → G U) : Near T G := by
  intro k
  obtain ⟨U,hu,hf⟩ := h k
  exact ⟨U,hu,g _ hf⟩

theorem Near.of_often (hs : Approaches s T) (h : Often fun i => F (s i)) : Near T F := by
  intro k
  obtain ⟨a,ha⟩ := hs k
  obtain ⟨b,hb,hf⟩ := h a
  exact ⟨s b,ha b hb,hf⟩

theorem Interior.center (h : Interior T F) : F T := by
  obtain ⟨k,hk⟩ := h
  exact hk _ (Agree.refl _ _)

theorem Interior.incompatible (h : Interior T F) (g : Near T (fun U => ¬ F U)) : False := by
  obtain ⟨k,hk⟩ := h
  obtain ⟨U,hu,hn⟩ := g k
  exact hn (hk U hu)

/-- El acuerdo por longitudes equivale a cubrir cualquier lista finita
de preguntas, con las entradas de dicha lista escogidas a voluntad. -/
def table : Nat → List Word
  | 0 => []
  | n+1 => words n ++ table n

theorem in_words (w : Word) : w ∈ words w.length := by
  induction w with
  | nil => simp [words]
  | cons b w ih =>
    cases b
    · exact List.mem_append_left _ (List.mem_map_of_mem ih)
    · exact List.mem_append_right _ (List.mem_map_of_mem ih)

theorem mem_table {w : Word} : w ∈ table k ↔ w.length < k := by
  induction k with
  | zero => simp [table]
  | succ k ih =>
    rw [table,List.mem_append,ih]
    constructor
    · rintro (h|h)
      · rw [words_length h]; omega
      · omega
    · intro h
      cases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ h) with
      | inl e => exact Or.inl (e ▸ in_words w)
      | inr e => exact Or.inr e

theorem list_bounded (ws : List Word) : ∃ k, ∀ w ∈ ws, w.length < k := by
  induction ws with
  | nil => exact ⟨0,by simp⟩
  | cons w ws ih =>
    obtain ⟨k,hk⟩ := ih
    refine ⟨max k (w.length+1),?_⟩
    intro v hv
    rcases List.mem_cons.mp hv with rfl|h
    · exact Nat.le_max_right ..
    · exact Nat.lt_of_lt_of_le (hk _ h) (Nat.le_max_left ..)

theorem near_finite :
    Near T F ↔ ∀ xs : List Word, ∃ U, (∀ w ∈ xs, T w = U w) ∧ F U := by
  constructor
  · intro h xs
    obtain ⟨k,hk⟩ := list_bounded xs
    obtain ⟨U,hu,hf⟩ := h k
    exact ⟨U,fun w hw => hu w (hk w hw),hf⟩
  · intro h k
    obtain ⟨U,hu,hf⟩ := h (table k)
    exact ⟨U,fun w hw => hu w (mem_table.mpr hw),hf⟩

/-- Cada paso puede aumentar en uno la longitud de una pregunta.
La cota es común a todas las ramas, incluso con consultas adaptativas. -/
theorem run_agree (M : Program) (x : Word) (r : Path) (t : Nat)
    (h : Agree T U (x.length + t)) :
    run M T r (start x) t = run M U r (start x) t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    have hs : space (run M T r (start x) t) ≤ x.length + t := space_run ..
    have hx := h (run M T r (start x) t).x (by unfold space at hs; omega)
    rw [run_succ,run_succ,step_agrees M (r t) _ hx,ih (h.mono (by omega))]

/-- Para el espacio, una cota de las pilas controla las consultas
durante toda la ejecución. No se presupone ningún reloj de parada. -/
theorem det_agree_space (M : Program) (x : Word) (h : Agree T U (k+1))
    (hs : ∀ t, space (det M T x t) ≤ k) (t : Nat) :
    det M T x t = det M U x t := by
  apply det_agrees
  intro w hw
  obtain ⟨i,_,rfl⟩ := List.mem_map.mp hw
  have hi := hs i
  exact h _ (by unfold space at hi; omega)

end Audit.Transfer
