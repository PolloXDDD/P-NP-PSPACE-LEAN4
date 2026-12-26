import Audit.Transfer.Finite
import Audit.Results

/-!
Punto de acumulación de ambos resultados en cada oráculo. Un cambio
finito preserva la comparación global, aunque puede alterar cualquier
tabla finita de consultas. Los testigos pueden excluir el centro.
-/
namespace Audit.Transfer
open Machine Article Argument Results QBF Separation

/-- Los signos se leen como hechos ordinarios sobre clases en cada mundo. -/
def Collapse (O : Oracle) : Prop :=
  PWith O = NPWith O ∧ PWith O = PSPACEWith O

def Separate (O : Oracle) : Prop :=
  PWith O ≠ NPWith O ∧ PWith O ≠ PSPACEWith O

theorem SameClasses.collapse {O : Oracle} (h : SameClasses O A) : Collapse O :=
  ⟨(h.comparison .np).mpr A_collapse.1,(h.comparison .space).mpr A_collapse.2⟩

theorem SameClasses.separate {O : Oracle} (h : SameClasses O B) : Separate O :=
  ⟨fun e => negative_B .np ((h.comparison .np).mp e),
   fun e => negative_B .space ((h.comparison .space).mp e)⟩

theorem tail_A (k : Nat) :
    PWith (tail A k) = NPWith (tail A k) ∧
    NPWith (tail A k) = PSPACEWith (tail A k) ∧ PSPACEWith (tail A k) = PSPACE := by
  obtain ⟨hp,hn,hs⟩ := tail_classes A k
  rw [hp,hn,hs]
  exact A_chain

theorem tail_B (k : Nat) : Separate (tail B k) := (splice_classes empty B k).separate

/-- Las dos sucesiones son decrecientes respecto de la inclusión de
lenguajes, y su intersección es el lenguaje vacío. -/
theorem tail_decreases (O : Oracle) {i j : Nat} (h : i ≤ j) (x : Word) :
    language (tail O j) x → language (tail O i) x := by
  by_cases hx : x.length < j
  · simp [language,tail,splice,hx,empty]
  · have hi : ¬ x.length < i := by omega
    simp [language,tail,splice,hx,hi]

theorem tail_intersection (O : Oracle) (x : Word) :
    (∀ k, language (tail O k) x) ↔ language empty x := by
  constructor
  · intro h
    simpa [language,tail,splice] using h (x.length+1)
  · intro h
    exact (zero_language _ h).elim

theorem cut_union (O : Oracle) (x : Word) :
    (∃ k, language (cut O k) x) ↔ language O x := by
  constructor
  · rintro ⟨k,h⟩
    unfold language cut splice at h
    split at h
    · exact h
    · contradiction
  · intro h
    exact ⟨x.length+1,by simpa [language,cut,splice] using h⟩

theorem opposite_limits :
    Approaches (tail A) empty ∧ Approaches (tail B) empty ∧
    (∀ k, Collapse (tail A k)) ∧ (∀ k, Separate (tail B k)) :=
  ⟨tail_approaches A,tail_approaches B,fun k => (splice_classes empty A k).collapse,tail_B⟩

/-- En el primer nivel libre se invierte la respuesta del centro para
garantizar que el oráculo producido es distinto de él. -/
def puncture (T R : Oracle) (k : Nat) :=
  splice (fun w => if w.length = k then !(T w) else T w) R (k+1)

theorem puncture_spec (T R : Oracle) (k : Nat) :
    Agree T (puncture T R k) k ∧ puncture T R k ≠ T ∧
    FiniteChange (puncture T R k) R := by
  refine ⟨?_,?_,splice_finite ..⟩
  · intro w hw
    simp [puncture,splice,Nat.lt_succ_of_lt hw,Nat.ne_of_lt hw]
  · intro he
    have ht := congrFun he (List.replicate k false)
    simp [puncture,splice] at ht

theorem dense_orbit (T R : Oracle) :
    Near T (fun U => U ≠ T ∧ FiniteChange U R) := by
  intro k
  exact ⟨puncture T R k,puncture_spec T R k⟩

theorem dense_opposites (T : Oracle) :
    Near T (fun U => U ≠ T ∧ Collapse U) ∧ Near T (fun U => U ≠ T ∧ Separate U) :=
  ⟨(dense_orbit T A).mono (fun _ h => ⟨h.1,h.2.classes.collapse⟩),
   (dense_orbit T B).mono (fun _ h => ⟨h.1,h.2.classes.separate⟩)⟩

theorem every_finite_table (T : Oracle) (xs : List Word) :
    ∃ U V, U ≠ T ∧ V ≠ T ∧ U ≠ V ∧ (∀ w ∈ xs, U w = T w ∧ V w = T w) ∧
      Collapse U ∧ Separate V := by
  obtain ⟨U,hu,hut,hc⟩ := near_finite.mp (dense_opposites T).1 xs
  obtain ⟨V,hv,hvt,hs⟩ := near_finite.mp (dense_opposites T).2 xs
  refine ⟨U,V,hut,hvt,?_,fun w hw => ⟨(hu w hw).symm,(hv w hw).symm⟩,hc,hs⟩
  rintro rfl
  exact hs.1 hc.1

theorem near_both (T : Oracle) (c : Comparison) :
    Near T (fun U => comparisonAt U c) ∧ Near T (fun U => ¬ comparisonAt U c) := by
  obtain ⟨hp,hn⟩ := dense_opposites T
  cases c
  · exact ⟨hp.mono (fun _ h => h.2.1),hn.mono (fun _ h => h.2.1)⟩
  · exact ⟨hp.mono (fun _ h => h.2.2),hn.mono (fun _ h => h.2.2)⟩

theorem neither_forced (T : Oracle) (c : Comparison) :
    ¬ Interior T (fun U => comparisonAt U c) ∧
    ¬ Interior T (fun U => ¬ comparisonAt U c) := by
  obtain ⟨hp,hn⟩ := near_both T c
  exact ⟨fun h => h.incompatible hn,fun h => h.incompatible
    (hp.mono fun _ hi ng => ng hi)⟩

/-- No existe siquiera una tabla que fije la respuesta correcta en su
propio centro, cualquiera que sea el valor de la comparación allí. -/
theorem no_local_invariance (T : Oracle) (c : Comparison) :
    ¬ Interior T (fun U => comparisonAt U c ↔ comparisonAt T c) := by
  rintro ⟨k,hk⟩
  obtain ⟨U,hu,hp⟩ := (near_both T c).1 k
  obtain ⟨V,hv,hn⟩ := (near_both T c).2 k
  exact hn ((hk V hv).mpr ((hk U hu).mp hp))

/-- Ni una sola observación determinista finita, aunque sus consultas
sean adaptativas, puede reconocer la comparación para todos los oráculos. -/
theorem adaptive_indistinguishability (T : Oracle) (M : Program) (x : Word) (t : Nat) :
    ∃ U V, Collapse U ∧ Separate V ∧
      ∀ r : Path, run M U r (start x) t = run M T r (start x) t ∧
        run M V r (start x) t = run M T r (start x) t := by
  obtain ⟨U,hu,_,hp⟩ := (dense_opposites T).1 (x.length+t)
  obtain ⟨V,hv,_,hn⟩ := (dense_opposites T).2 (x.length+t)
  exact ⟨U,V,hp,hn,fun r =>
    ⟨run_agree M x r t hu.symm,run_agree M x r t hv.symm⟩⟩

end Audit.Transfer
