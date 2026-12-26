import Audit.Transfer.Compact
import Audit.Transfer.Density

/-!
Interior y adherencia de la pertenencia de un lenguaje fijo. Al cambiar
el orden de los cuantificadores sobre programas y oráculos se obtienen
enunciados diferentes, incluso con convergencia decreciente a 0.
-/
namespace Audit.Transfer
open Machine Compiler Article Argument Separation QBF

variable {m : Mode} {T U : Oracle} {L : Language}

theorem SameClasses.membership (h : SameClasses T U) (m : Mode) :
    classes m T = classes m U := by
  cases m
  · exact h.1
  · exact h.2.1
  · exact h.2.2

theorem time_in (m : Mode) (O : Oracle) : Included (PWith O) (classes m O) := by
  cases m
  · exact fun _ h => h
  · exact P_subset_NP O
  · exact P_subset_PSPACE O

theorem in_space (m : Mode) (O : Oracle) : Included (classes m O) (PSPACEWith O) := by
  cases m
  · exact P_subset_PSPACE O
  · exact NP_subset_PSPACE O
  · exact fun _ h => h

/-- Una propiedad que es invariante bajo cambios finitos y se cumple en
todo un entorno tiene que ser universal. -/
theorem interior_invariant {F : Oracle → Prop}
    (inv : ∀ O R, FiniteChange O R → (F O ↔ F R)) :
    Interior T F ↔ ∀ O, F O := by
  constructor
  · rintro ⟨k,hk⟩ O
    exact (inv _ O (splice_finite T O k)).mp (hk _ (agree_splice T O k))
  · intro h
    exact ⟨0,fun U _ => h U⟩

theorem near_invariant {F : Oracle → Prop}
    (inv : ∀ O R, FiniteChange O R → (F O ↔ F R)) :
    Near T F ↔ ∃ O, F O := by
  constructor
  · intro h
    obtain ⟨U,_,hu⟩ := h 0
    exact ⟨U,hu⟩
  · rintro ⟨O,ho⟩ k
    exact ⟨_,agree_splice T O k,(inv _ O (splice_finite T O k)).mpr ho⟩

/-- Transferencia positiva. Aunque la tabla de respuestas se fije
alrededor de T y los programas dependan de la extensión, se llega a 0. -/
theorem interior_membership (T : Oracle) (m : Mode) (L : Language) :
    Interior T (fun U => classes m U L) ↔ classes m empty L := by
  apply Iff.trans _ (intersection_iff m L)
  apply interior_invariant
  intro O R h
  rw [h.classes.membership m]

theorem interior_inclusion (T : Oracle) (m : Mode) (C : Class) :
    Interior T (fun U => Included C (classes m U)) ↔ Included C (classes m empty) := by
  constructor
  · rintro ⟨k,hk⟩ L hL
    exact (interior_membership T m L).mp ⟨k,fun U hu => hk U hu hL⟩
  · intro h
    exact ⟨0,fun U _ L hl => (intersection_iff m L).mpr (h hl) U⟩

/-- El conjunto de oráculos que deciden L en una clase dada es denso,
incluso si L es indecidible en el modelo ordinario. -/
noncomputable def indicator (L : Language) : Oracle := by
  classical
  exact fun x => decide (L x)

theorem indicator_spec (L : Language) : language (indicator L) = L := by
  classical
  funext x
  simp [indicator,language]

theorem indicator_decides (L : Language) : PWith (indicator L) L := by
  have h := oracle_in_P (indicator L)
  rw [indicator_spec] at h
  exact h

theorem near_membership (T : Oracle) (m : Mode) (L : Language) :
    Near T (fun U => classes m U L) := by
  intro k
  refine ⟨_,agree_splice T (indicator L) k,?_⟩
  change classes m (splice T (indicator L) k) L
  rw [(splice_classes ..).membership m]
  exact time_in m _ (indicator_decides L)

theorem near_nonmembership (T : Oracle) (m : Mode) (L : Language) :
    Near T (fun U => ¬ classes m U L) ↔ ¬ classes m empty L := by
  constructor
  · intro h he
    obtain ⟨U,_,hu⟩ := h 0
    exact hu ((intersection_iff ..).mpr he U)
  · intro h k
    refine ⟨cut T k,agree_splice T empty k,?_⟩
    change ¬ classes m (cut T k) L
    rw [show classes m (cut T k) = classes m empty from
      (splice_classes T empty k).membership m]
    exact h

theorem all_finite_fragments (m : Mode) (L : Language) (k : Nat) :
    ∃ a : Plan, noOracle a.program ∧ ∀ U, ChecksBelow m U L a k := by
  have hp : P (language (cut (indicator L) k)) := (cut_finite (indicator L) k).decidable
  obtain ⟨a,ha,h⟩ := pure_witness (time_in m empty hp)
  refine ⟨a,ha,fun U x hx => ?_⟩
  have he : language (cut (indicator L) k) x = L x := by
    have ht := congrFun (indicator_spec L) x
    simpa only [language,cut,splice,ite_eq_left hx] using ht
  specialize h U x
  cases m <;> simp only [Checks,he] at h ⊢ <;> exact h

theorem diagonal_outside (m : Mode) : ¬ classes m empty (language diagonal) := by
  intro h
  obtain ⟨M,_,hm⟩ := in_space m empty h
  exact diagonal_not_decidable ⟨M,fun x => ⟨(hm x).1,(hm x).2.2⟩⟩

/-- Un único lenguaje fijo, con una solución completa para cada k, que
vence a cualquier lista finita en todas las etapas suficientemente altas.
La diagonal solo refuta el intercambio general de cuantificadores. -/
theorem nonuniform_counterexample (m : Mode) :
    Approaches (tail diagonal) empty ∧
    (∀ k, classes m (tail diagonal k) (language diagonal)) ∧
    (∀ xs : List Plan, ∃ n, ∀ i ≥ n, ∀ a ∈ xs,
      ¬ ChecksBelow m (tail diagonal i) (language diagonal) a i) ∧
    ¬ classes m empty (language diagonal) := by
  refine ⟨tail_approaches _,?_,eventually_fails (tail_approaches _) (diagonal_outside m),
    diagonal_outside m⟩
  intro k
  rw [show classes m (tail diagonal k) = classes m diagonal from
    (splice_classes empty diagonal k).membership m]
  exact time_in m _ (oracle_in_P _)

theorem no_quantifier_swap (m : Mode) :
    ¬ ∀ (s : Nat → Oracle) (L : Language), Approaches s empty →
      (∀ i, ∃ a, Solves m (s i) L a) → ∃ a, Often fun i => Solves m (s i) L a := by
  intro h
  obtain ⟨hs,hall,_,h0⟩ := nonuniform_counterexample m
  exact h0 ((uniform_iff hs).mp (h _ _ hs fun i => (membership ..).mp (hall i)))

/-- Contraejemplo directo para cada sentido de la regla de límites
cuando el destino se deja variar. En el primer caso el destino es B. -/
theorem failure_at_other_limits (c : Comparison) :
    (Approaches (splice B A) B ∧ (∀ i, comparisonAt (splice B A i) c) ∧ ¬ comparisonAt B c) ∧
    (Approaches (splice A B) A ∧ (∀ i, ¬ comparisonAt (splice A B i) c) ∧ comparisonAt A c) :=
  ⟨⟨splice_approaches _ _,fun i => ((splice_classes B A i).comparison c).mpr
    (Results.positive_A c),Results.negative_B c⟩,
   ⟨splice_approaches _ _,fun i h => Results.negative_B c
     (((splice_classes A B i).comparison c).mp h),Results.positive_A c⟩⟩

end Audit.Transfer
