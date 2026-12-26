import Audit.Hierarchy.Classes
import Audit.Reduction.Quantifiers

/-! El teorema de jerarquía espacial como ejemplo positivo de una
prueba que vale para cualquier oráculo y se especializa en el vacío. -/
namespace Audit.Hierarchy
open Machine Compiler Universal

variable {S T : Rate}

theorem padded_input (h : LittleO S T) (ht : Constructible T) (M : Program) (c : Nat) :
    ∃ x : Word, firstField x = code M ∧
      2*cap M + 2*(c*(S x.length+1)) + 7 ≤ T x.length := by
  obtain ⟨N,hN⟩ := h.with_constant ht (2*c) (2*cap M + 2*c + 7)
  let x := pack (code M) (List.replicate N false)
  have hl : N ≤ x.length := by simp [x,pack_length]
  refine ⟨x,first_pack ..,?_⟩
  have hh := hN _ hl
  rw [Nat.mul_assoc] at hh
  rw [Nat.mul_succ]
  omega

theorem hierarchy_language (h : LittleO S T) (ht : Constructible T) (O : Oracle) :
    ∃ L, DSPACE O T L ∧ ¬ DSPACE O S L := by
  obtain ⟨f,hf,he⟩ := complement O
  refine ⟨_,space_decider ht hf,?_⟩
  rintro ⟨M,c,hM⟩
  obtain ⟨x,hcode,hx⟩ := padded_input h ht M c
  obtain ⟨halt,hs,hcorrect⟩ := hM x
  have hb (t : Nat) : width (det M O x t) ≤ T x.length := by
    rw [width_config]
    have hp : (det M O x t).pc ≤ cap M := run_pc ..
    have := hs t
    omega
  have heq := hcorrect.trans (he M x _ hcode halt hb)
  exact iff_not_self heq

theorem space_hierarchy (h : LittleO S T) (ht : Constructible T) (O : Oracle) :
    Included (DSPACE O S) (DSPACE O T) ∧ DSPACE O S ≠ DSPACE O T := by
  obtain ⟨_,hu,hl⟩ := hierarchy_language h ht O
  exact ⟨inclusion h O,fun e => hl (e.symm ▸ hu)⟩

def Separate (S T : Rate) (O : Oracle) := DSPACE O S ≠ DSPACE O T

theorem relativizes (h : LittleO S T) (ht : Constructible T) :
    (∀ O, Separate S T O) ∧ Separate S T empty ∧
      Reduction.AllIff empty (Separate S T) ∧ Reduction.Invariant empty (Separate S T) := by
  have he (O) : Separate S T O := (space_hierarchy h ht O).2
  exact ⟨he,Reduction.specialize_zero empty he,⟨fun _ => he,fun ha => ha empty⟩,
    fun O => ⟨fun _ => he empty,fun _ => he O⟩⟩

/-- En esta definición el punto base admite una máquina sin consultas
sin alterar ni la cota ni el número de pasos de la ejecución. -/
theorem ordinary_DSPACE (S : Rate) (L : Language) :
    DSPACE empty S L ↔ ∃ (M : Program) (c : Nat), noOracle M ∧ ∀ x,
      (∃ t, Halts (det M empty x t)) ∧
      (∀ t, space (det M empty x t) ≤ c*(S x.length + 1)) ∧
      (Accepts M empty x ↔ L x) := by
  constructor
  · rintro ⟨M,c,h⟩
    exact ⟨M.map withoutQueries,c,withoutQueries_pure M,
      by simpa only [Accepts,det,run_withoutQueries] using h⟩
  · rintro ⟨M,c,_,h⟩
    exact ⟨M,c,h⟩

end Audit.Hierarchy
