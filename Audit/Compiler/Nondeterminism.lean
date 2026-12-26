import Audit.Compiler.Simulation
import Audit.Compiler.Tree

/-! La búsqueda determinista recorre todas las ramas de un reloj polinómico
en espacio polinómico, sin presuponer la inclusión NP ⊆ PSPACE. -/
namespace Audit.Compiler
open Machine

def pathOf (w : Word) : Path := fun i => w[i]?.getD false

def pathPrefix (f : Path) : Nat → Word
  | 0 => []
  | n + 1 => pathPrefix f n ++ [f n]

theorem pathPrefix_length (f : Path) (n : Nat) : (pathPrefix f n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [pathPrefix, ih]

theorem prefix_agrees (f : Path) {i n : Nat} (h : i < n) : pathOf (pathPrefix f n) i = f i := by
  induction n with
  | zero => contradiction
  | succ n ih =>
    by_cases hi : i < n
    · unfold pathOf
      rw [pathPrefix, List.getElem?_append_left (by rw [pathPrefix_length]; exact hi)]
      exact ih hi
    · have he : i = n := by omega
      subst i
      simp [pathOf, pathPrefix, pathPrefix_length]

theorem run_paths (M : Program) (O : Oracle) (x : Word) (f g : Path) (n : Nat)
    (h : ∀ i < n, f i = g i) : run M O f (start x) n = run M O g (start x) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [run_succ, run_succ, h n (Nat.lt_succ_self _), ih (fun i hi => h i (by omega))]

theorem finite_paths (M : Program) (O : Oracle) (x : Word) (n : Nat) :
    (∃ w : Word, w.length = n ∧ (run M O (pathOf w) (start x) n).out = some true) ↔
    ∃ f, (run M O f (start x) n).out = some true := by
  constructor
  · rintro ⟨w, _, h⟩
    exact ⟨pathOf w, h⟩
  · rintro ⟨f, hf⟩
    exact ⟨pathPrefix f n, pathPrefix_length f n, by
      rw [run_paths M O x _ f n (fun _ hi => prefix_agrees f hi)]; exact hf⟩

def simulatePath (M : Program) (O : Oracle) (a : Word × Word) (i : Nat) :=
  run M O (pathOf a.2) (start a.1) i

theorem can_simulatePath_using {r : Resource} {R O : Oracle} (hO : Can r R O) (M : Program) :
    Can r R (fun z : (Word × Word) × Nat => simulatePath M O z.1 z.2) := by
  refine can_recurse (simulatePath M O) (can_start.comp can_fst)
    (can_step hO M (can_fst.snd.atD can_snd.fst) can_snd.snd)
    ?_ (num (2 * cap M) + 2 * arg + 7) ?_
  · intro a i
    exact run_succ M O (pathOf a.2) (start a.1) i
  · rintro ⟨x,w⟩ i
    change width (run M O (pathOf w) (start x) i) ≤ 2 * cap M + 2 * (width (x,w) + i) + 7
    rw [width_config, width_pair, width_word, width_word]
    have hs : space (run M O (pathOf w) (start x) i) ≤ x.length + i := space_run ..
    have hp := run_pc M O x (pathOf w) i
    omega

theorem can_simulatePath (M : Program) (O : Oracle) :
    Can .space O (fun z : (Word × Word) × Nat => simulatePath M O z.1 z.2) :=
  can_simulatePath_using can_query M

theorem NP_subset_PSPACE (O : Oracle) : Included (NPWith O) (PSPACEWith O) := by
  rintro L ⟨M, p, h⟩
  let leaf := fun a : Word × Word => (simulatePath M O a (p.eval a.1.length)).out.getD false
  have he : Can .space O leaf :=
    ((can_simulatePath M O).comp (can_id.pair (can_fst.length.evalPoly p))).result
  have hf := (Tree.can_value he).comp (can_id.pair ((can_length.evalPoly p).replicate false))
  apply hf.space_decides
  intro x
  rw [Tree.exists_value, ← (h x).2, ← finite_paths]
  simp only [List.nil_append, leaf, simulatePath, bool_out ((h x).1 _)]

theorem complete_collapse {O : Oracle} (h : CompleteFor PSPACE (language O)) :
    PWith O = NPWith O ∧ PWith O = PSPACEWith O := by
  have hs := complete_space_collapse h
  refine ⟨included_antisymm (P_subset_NP O) ?_, hs⟩
  rw [hs]
  exact NP_subset_PSPACE O

theorem ordinary_chain : Included P NP ∧ Included NP PSPACE :=
  ⟨P_subset_NP empty, NP_subset_PSPACE empty⟩

theorem ordinary_iff_space : (P = NP ∧ P = PSPACE) ↔ P = PSPACE := by
  constructor
  · exact And.right
  · intro h
    exact ⟨included_antisymm ordinary_chain.1 (by rw [h]; exact ordinary_chain.2), h⟩

end Audit.Compiler
