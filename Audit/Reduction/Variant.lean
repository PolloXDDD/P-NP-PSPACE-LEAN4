import Audit.Reduction.Witness

/-!
Prueba de control para la transferencia de U. El oráculo del artículo
solo ha de separar. En esta variante de la construcción se intercalan
dos clases de etapas. La primera conserva la diagonalización original.
La segunda compara con un mundo R fijado antes de construir el oráculo.
-/
namespace Audit.Reduction.Variant
open Machine Compiler Separation Transfer

/-- Respuesta de la prueba existencial bajo un reloj dado. El cálculo
es finito aunque recorre todas las ramas. -/
def accepts (R : Oracle) (p : Plan) (x : Word) : Bool :=
  let t := p.clock.eval x.length
  (words t).any fun w => decide ((run p.program R (pathOf w) (start x) t).out = some true)

theorem accepts_spec {R : Oracle} {L : Language} {p : Plan}
    (h : NTime R L p.program p.clock) (x : Word) :
    accepts R p x = true ↔ L x := by
  rw [← (h x).2,← finite_paths]
  simp only [accepts,List.any_eq_true,decide_eq_true_eq]
  exact ⟨fun ⟨w,hw,ha⟩ => ⟨w,words_length hw,ha⟩,
    fun ⟨w,hw,ha⟩ => ⟨w,hw ▸ in_words w,ha⟩⟩

/-- Se reserva una longitud nueva sin tocar ninguna respuesta congelada.
A esa longitud se admite a lo sumo una palabra, 1ⁿ. -/
def separate (R : Oracle) (s : Segment) (p : Plan) : Segment :=
  let u := ones (s.limit + 1)
  ⟨s.limit+1,fun w => if w.length ≤ s.limit then s.table w
     else decide (w = u) && !accepts R p u⟩

theorem preserves (R : Oracle) (s : Segment) (p : Plan) :
    Agrees s (separate R s p).table := fun _ hw => ite_eq_left hw

theorem defeat_other {R O : Oracle} {s : Segment} {p : Plan}
    (h : Agrees (separate R s p) O) :
    ¬ NTime R (U O) p.program p.clock := by
  intro hm
  let n := s.limit+1
  have e := (accepts_spec (p := p) hm (ones n)).trans (unary_ones O n)
  have hu (w : Word) (hw : w.length = n) :
      O w = (decide (w = ones n) && !accepts R p (ones n)) := by
    rw [h w (Nat.le_of_eq hw)]
    exact ite_eq_right (by unfold n at hw; omega)
  by_cases ha : accepts R p (ones n) = true
  · obtain ⟨w,hw,ho⟩ := e.mp ha
    simp [hu w hw,ha] at ho
  · exact ha (e.mpr ⟨ones n,ones_length n,by simp [hu _ (ones_length n),ha]⟩)

/-- Se admite una tabla inicial arbitraria en lugar de restringir la
primera etapa a una respuesta fija para la palabra vacía. -/
def levels (R : Oracle) (s : Segment) : Nat → Segment
  | 0 => s
  | i+1 => separate R (advance (levels R s i) (enumerate i)) (enumerate i)

variable {R : Oracle} {s : Segment}

theorem grows (R : Oracle) (s : Segment) (i : Nat) :
    (levels R s i).limit < (levels R s (i+1)).limit ∧
    Agrees (levels R s i) (levels R s (i+1)).table := by
  obtain ⟨hl,he,_⟩ := advances (levels R s i) (enumerate i)
  exact ⟨Nat.lt_succ_of_lt hl,fun w hw =>
    (preserves R _ (enumerate i) w (Nat.le_trans hw (Nat.le_of_lt hl))).trans (he w hw)⟩

theorem bound (R : Oracle) (s : Segment) (i : Nat) : i ≤ (levels R s i).limit := by
  induction i with
  | zero => exact Nat.zero_le _
  | succ i ih => exact Nat.lt_of_le_of_lt ih (grows R s i).1

theorem mono (R : Oracle) (s : Segment) {i j : Nat} (h : i ≤ j) :
    (levels R s i).limit ≤ (levels R s j).limit ∧
    Agrees (levels R s i) (levels R s j).table := by
  induction h with
  | refl => exact ⟨Nat.le_refl _,fun _ _ => rfl⟩
  | step h ih =>
    obtain ⟨hl,he⟩ := grows R s _
    exact ⟨Nat.le_trans ih.1 (Nat.le_of_lt hl),
      fun w hw => (he w (Nat.le_trans hw ih.1)).trans (ih.2 w hw)⟩

def C (R : Oracle) (s : Segment) : Oracle := fun w => (levels R s w.length).table w

theorem agrees (R : Oracle) (s : Segment) (i : Nat) : Agrees (levels R s i) (C R s) := by
  intro w hw
  cases Nat.le_total i w.length with
  | inl h => exact (mono R s h).2 w hw
  | inr h => exact ((mono R s h).2 w (bound R s _)).symm

theorem relative_failure (R : Oracle) (s : Segment) : ¬ PWith (C R s) (U (C R s)) := by
  rintro ⟨M,q,h⟩
  let i := index ⟨M,q⟩
  let z := levels R s i
  let p := enumerate i
  have hp : p = ⟨M,q⟩ := enumerate_index _
  have ha : Agrees (advance z p) (C R s) := by
    intro w hw
    exact (agrees R s (i+1) w (Nat.le_succ_of_le hw)).trans (preserves R _ p w hw)
  have hf := (advance_spec z p).2.2.2 (C R s) ha
  rw [hp] at hf
  apply hf
  let n := fresh q z.limit
  have he := (h (ones n)).2.trans (unary_ones _ _)
  simpa only [ExistsLength,ones_length,n] using he

theorem base_failure (R : Oracle) (s : Segment) : ¬ NPWith R (U (C R s)) := by
  rintro ⟨M,q,h⟩
  let i := index ⟨M,q⟩
  let p := enumerate i
  have hp : p = ⟨M,q⟩ := enumerate_index _
  have hf : ¬ NTime R (U (C R s)) p.program p.clock :=
    defeat_other (s := advance (levels R s i) p) (p := p) (agrees R s (i+1))
  rw [hp] at hf
  exact hf h

theorem relative_separation (R : Oracle) (s : Segment) :
    PWith (C R s) ≠ NPWith (C R s) :=
  fun he => relative_failure R s (he.symm ▸ unary_in_NP _)

/-- Por cerca que se esté del oráculo original, la pertenencia a NP
relativa del testigo no se transporta en general ni siquiera a NPᴿ. -/
theorem dense_failure (R T : Oracle) :
    Near T (fun O => NPWith O (U O) ∧ ¬ PWith O (U O) ∧ PWith O ≠ NPWith O ∧ ¬ NPWith R (U O)) := by
  intro k
  let s : Segment := ⟨k,T⟩
  exact ⟨C R s,fun w hw => (agrees R s 0 w (Nat.le_of_lt hw)).symm,unary_in_NP _,
    relative_failure R s,relative_separation R s,base_failure R s⟩

theorem no_general_transfer :
    ¬ ∀ O, NPWith O (U O) → ¬ PWith O (U O) → NP (U O) := by
  obtain ⟨O,_,hn,hp,_,hf⟩ := dense_failure empty B 1
  exact fun h => hf (h O hn hp)

/-- R = A también descarta PSPACE ordinaria para el testigo de esta
variante. Este resultado no atribuye esa propiedad al B original. -/
theorem alternative :
    ∃ O, O [] = B [] ∧ NPWith O (U O) ∧ ¬ PWith O (U O) ∧
      ¬ NP (U O) ∧ ¬ PSPACE (U O) := by
  obtain ⟨O,ha,hn,hp,_,hf⟩ := dense_failure QBF.A B 1
  rw [Results.A_chain.2.1,Results.A_chain.2.2] at hf
  exact ⟨O,(ha [] (by decide)).symm,hn,hp,fun h => hf (NP_subset_PSPACE empty h),hf⟩

end Audit.Reduction.Variant
