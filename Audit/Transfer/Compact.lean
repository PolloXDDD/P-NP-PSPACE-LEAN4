import Audit.Transfer.Witness

/-!
Una lista finita de candidatos basta, incluso cuando en cada etapa
solo se comprueban las entradas de longitud menor que su índice.
La lista incluye los relojes o cotas de espacio, además del código.
-/
namespace Audit.Transfer
open Machine Separation

theorem Often.mono {F G : Nat → Prop} (h : Often F) (g : ∀ i, F i → G i) : Often G := by
  intro n
  obtain ⟨i,hi,hf⟩ := h n
  exact ⟨i,hi,g i hf⟩

theorem Often.disj {F G : Nat → Prop} (h : Often fun i => F i ∨ G i) : Often F ∨ Often G := by
  by_cases hf : Often F
  · exact Or.inl hf
  · right
    obtain ⟨n,hn⟩ := Classical.not_forall.mp hf
    intro m
    obtain ⟨i,hi,he⟩ := h (max n m)
    exact ⟨i,Nat.le_trans (Nat.le_max_right ..) hi,
      he.resolve_left (fun f => hn ⟨i,Nat.le_trans (Nat.le_max_left ..) hi,f⟩)⟩

theorem Often.finite {α : Type} {xs : List α} {F : Nat → α → Prop}
    (h : Often fun i => ∃ a ∈ xs, F i a) :
    ∃ a ∈ xs, Often fun i => F i a := by
  induction xs with
  | nil =>
    obtain ⟨_,_,_,ha,_⟩ := h 0
    contradiction
  | cons a xs ih =>
    have hh : Often fun i => F i a ∨ ∃ b ∈ xs, F i b := by
      apply h.mono
      rintro i ⟨b,hb,hi⟩
      rcases List.mem_cons.mp hb with rfl|hb
      · exact Or.inl hi
      · exact Or.inr ⟨b,hb,hi⟩
    rcases hh.disj with ha|ht
    · exact ⟨a,List.mem_cons_self,ha⟩
    · obtain ⟨b,hb,hi⟩ := ih ht
      exact ⟨b,List.mem_cons_of_mem _ hb,hi⟩

def ChecksBelow (m : Mode) (U : Oracle) (L : Language) (a : Plan) (k : Nat) : Prop :=
  ∀ x : Word, x.length < k → Checks m U L a x

def FiniteCandidates (m : Mode) (s : Nat → Oracle) (L : Language) : Prop :=
  ∃ xs : List Plan, Often fun i => ∃ a ∈ xs, ChecksBelow m (s i) L a i

variable {m : Mode} {T : Oracle} {s : Nat → Oracle} {L : Language} {a : Plan}

theorem fragment_limit (hs : Approaches s T)
    (h : Often fun i => ChecksBelow m (s i) L a i) : Solves m T L a := by
  apply inputwise_limit hs
  intro x n
  obtain ⟨i,hi,hb⟩ := h (max n (x.length+1))
  exact ⟨i,Nat.le_trans (Nat.le_max_left ..) hi,hb x (Nat.le_trans (Nat.le_max_right ..) hi)⟩

theorem finite_limit (hs : Approaches s T) {xs : List Plan}
    (h : Often fun i => ∃ a ∈ xs, ChecksBelow m (s i) L a i) :
    ∃ a ∈ xs, Solves m T L a := by
  obtain ⟨a,ha,hb⟩ := h.finite
  exact ⟨a,ha,fragment_limit hs hb⟩

theorem finite_zero_limit (hs : Approaches s empty) {xs : List Plan}
    (h : Often fun i => ∃ a ∈ xs, ChecksBelow m (s i) L a i) :
    ∃ a ∈ xs, noOracle (erase a).program ∧ Solves m empty L (erase a) := by
  obtain ⟨a,ha,hb⟩ := finite_limit hs h
  exact ⟨a,ha,erase_pure a,(erase_correct ..).mpr hb⟩

theorem finite_candidates_iff (hs : Approaches s empty) :
    FiniteCandidates m s L ↔ classes m empty L := by
  constructor
  · rintro ⟨xs,h⟩
    obtain ⟨a,_,ha⟩ := finite_limit hs h
    exact (membership ..).mpr ⟨a,ha⟩
  · intro h
    obtain ⟨a,_,ha⟩ := pure_witness h
    exact ⟨[a],fun n => ⟨n,Nat.le_refl _,a,List.mem_cons_self,fun x _ => ha _ x⟩⟩

/-- Cota independiente de la etapa para el índice de programa y cota
en la enumeración inyectiva usada en la construcción de B. -/
def BoundedCodes (m : Mode) (s : Nat → Oracle) (L : Language) : Prop :=
  ∃ b : Nat, Often fun i => ∃ a : Plan, index a < b ∧ ChecksBelow m (s i) L a i

theorem bounded_codes_iff (hs : Approaches s empty) :
    BoundedCodes m s L ↔ classes m empty L := by
  constructor
  · rintro ⟨b,h⟩
    apply (finite_candidates_iff hs).mp
    refine ⟨(List.range b).map enumerate,h.mono ?_⟩
    rintro i ⟨a,ha,he⟩
    exact ⟨a,List.mem_map.mpr ⟨index a,List.mem_range.mpr ha,enumerate_index a⟩,he⟩
  · intro h
    obtain ⟨a,_,ha⟩ := pure_witness h
    exact ⟨index a + 1,fun i => ⟨i,Nat.le_refl _,a,Nat.lt_succ_self _,fun x _ => ha _ x⟩⟩

/-- Si el lenguaje no pertenece a la clase ordinaria, cada lista fija
termina fallando incluso en el fragmento finito de esa etapa. -/
theorem eventually_fails (hs : Approaches s empty) (h : ¬ classes m empty L)
    (xs : List Plan) : ∃ n, ∀ i ≥ n, ∀ a ∈ xs, ¬ ChecksBelow m (s i) L a i := by
  have hb : ¬ Often (fun i => ∃ a ∈ xs, ChecksBelow m (s i) L a i) :=
    fun hf => h ((finite_candidates_iff hs).mp ⟨xs,hf⟩)
  obtain ⟨n,hn⟩ := Classical.not_forall.mp hb
  exact ⟨n,fun i hi a ha he => hn ⟨i,hi,a,ha,he⟩⟩

end Audit.Transfer
