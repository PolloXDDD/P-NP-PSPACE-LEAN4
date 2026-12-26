import Audit.Transfer.Local
import Audit.Transfer.Substitute
import Audit.Article

/-!
Cambiar un número finito de respuestas conserva las tres clases.
El tamaño del código que contiene la tabla puede depender del corte k.
-/
namespace Audit.Transfer
open Machine Compiler Article Argument

/-- Equivalencia módulo un conjunto finito de respuestas. -/
def FiniteChange (O R : Oracle) : Prop :=
  ∃ k, ∀ w : Word, k ≤ w.length → O w = R w

def FiniteOracle (O : Oracle) : Prop := FiniteChange O empty

variable {O R T : Oracle}

theorem FiniteChange.refl (O : Oracle) : FiniteChange O O := ⟨0,fun _ _ => rfl⟩

theorem FiniteChange.symm (h : FiniteChange O R) : FiniteChange R O := by
  obtain ⟨k,hk⟩ := h
  exact ⟨k,fun w hw => (hk w hw).symm⟩

theorem FiniteChange.trans (h : FiniteChange O R) (g : FiniteChange R T) :
    FiniteChange O T := by
  obtain ⟨k,hk⟩ := h
  obtain ⟨l,hl⟩ := g
  exact ⟨max k l,fun w hw => (hk w (Nat.le_trans (Nat.le_max_left ..) hw)).trans
    (hl w (Nat.le_trans (Nat.le_max_right ..) hw))⟩

theorem finite_iff_table :
    FiniteChange O R ↔ ∃ xs : List Word, ∀ w ∉ xs, O w = R w := by
  constructor
  · rintro ⟨k,hk⟩
    exact ⟨table k,fun w hw => hk w (Nat.le_of_not_lt (fun hl => hw (mem_table.mpr hl)))⟩
  · rintro ⟨xs,hx⟩
    obtain ⟨k,hk⟩ := list_bounded xs
    exact ⟨k,fun w hw => hx w (fun hm => Nat.not_lt_of_ge hw (hk w hm))⟩

theorem splice_finite (T R : Oracle) (k : Nat) : FiniteChange (splice T R k) R :=
  ⟨k,fun _ hw => splice_large T R hw⟩

theorem cut_finite (O : Oracle) (k : Nat) : FiniteOracle (cut O k) := splice_finite ..

/-- Árbol de profundidad k con respuestas literales. No se presupone
que el oráculo T completo sea computable. -/
theorem can_cut (T : Oracle) (k : Nat) : Can .time R (cut T k) := by
  induction k generalizing T with
  | zero => rw [cut,splice_zero]; exact can_const false
  | succ k ih =>
    have branch (b : Bool) := (ih (fun w => T (b::w))).comp can_tail
    apply (can_id.isEmpty.cond (can_const (T []))
      (can_id.head.cond (branch true) (branch false))).congr
    rintro (_|⟨b,x⟩)
    · rfl
    · cases b <;> simp [cut,splice] <;> rfl

theorem can_splice (T R : Oracle) (k : Nat) : Can .time R (splice T R k) := by
  apply ((can_length.lt (can_const k)).cond (can_cut T k) can_query).congr
  intro w
  by_cases h : w.length < k <;> simp [cut,splice,h]

theorem FiniteChange.decidable (h : FiniteChange O R) : PWith R (language O) := by
  obtain ⟨k,hk⟩ := h
  apply (can_splice O R k).time_decides
  intro w
  by_cases hw : w.length < k
  · simp [language,splice,hw]
  · simp [language,splice,hw,hk w (Nat.le_of_not_lt hw)]

theorem FiniteChange.classes (h : FiniteChange O R) : SameClasses O R :=
  sameClasses_iff.mpr ⟨h.decidable,h.symm.decidable⟩

theorem SameClasses.comparison (h : SameClasses O R) (c : Comparison) :
    comparisonAt O c ↔ comparisonAt R c := by
  cases c <;> simp only [comparisonAt,h.1,h.2.1,h.2.2]

theorem finite_zero (h : FiniteOracle O) :
    PWith O = P ∧ NPWith O = NP ∧ PSPACEWith O = PSPACE :=
  FiniteChange.classes h

theorem splice_classes (T R : Oracle) (k : Nat) : SameClasses (splice T R k) R :=
  (splice_finite T R k).classes

theorem cut_classes (O : Oracle) (k : Nat) :
    PWith (cut O k) = P ∧ NPWith (cut O k) = NP ∧ PSPACEWith (cut O k) = PSPACE :=
  finite_zero (cut_finite O k)

theorem tail_classes (O : Oracle) (k : Nat) :
    PWith (tail O k) = PWith O ∧ NPWith (tail O k) = NPWith O ∧
    PSPACEWith (tail O k) = PSPACEWith O :=
  splice_classes empty O k

theorem finite_transfer (c : Comparison) (h : FiniteOracle O) :
    comparisonAt O c ↔ comparisonAt empty c := (FiniteChange.classes h).comparison c

/-- Todo corte finito de cualquier oráculo decide exactamente las
comparaciones ordinarias, para cada uno de los dos enunciados. -/
theorem cut_transfer (O : Oracle) (k : Nat) (c : Comparison) :
    comparisonAt (cut O k) c ↔ comparisonAt empty c :=
  finite_transfer c (cut_finite O k)

theorem tail_transfer (O : Oracle) (k : Nat) (c : Comparison) :
    comparisonAt (tail O k) c ↔ comparisonAt O c :=
  (splice_classes empty O k).comparison c

end Audit.Transfer
