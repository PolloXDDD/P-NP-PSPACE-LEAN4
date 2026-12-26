import Audit.QBF.Prefix
import Audit.QBF.MatrixSpace
import Audit.Compiler.Nondeterminism

/-! TQBF pertenece a PSPACE para la codificación concreta de este proyecto. -/
namespace Audit.QBF
open Machine Compiler

noncomputable def truthTree (w : Word) (qs : Word) (v : Word) :=
  Tree.value (fun u => Reader.check (w,u)) qs v

theorem truthTree_spec (w : Word) (qs : List Quant) (v : Word) :
    truthTree w (qs.map quantBit) v = true ↔
    ∃ m, w = write m [] ∧ wellScoped (v.length + qs.length) m ∧ quantified m qs v := by
  unfold truthTree
  induction qs generalizing v with
  | nil =>
    simp only [List.map_nil, Tree.value, Reader.check_spec, Reader.MatrixTrue,
      List.length_nil, Nat.add_zero, quantified]
  | cons q qs ih =>
    have step (b : Bool) : (v ++ [b]).length + qs.length = v.length + (q :: qs).length := by
      simp; omega
    cases q with
    | ex =>
      rw [List.map_cons, quantBit, Tree.value, Tree.combine_ex, ih, ih, step, step]
      constructor
      · rintro (⟨m,hw,hs,hm⟩ | ⟨m,hw,hs,hm⟩)
        · exact ⟨m,hw,hs,false,hm⟩
        · exact ⟨m,hw,hs,true,hm⟩
      · rintro ⟨m,hw,hs,(_ | _),hm⟩
        · exact Or.inl ⟨m,hw,hs,hm⟩
        · exact Or.inr ⟨m,hw,hs,hm⟩
    | all =>
      rw [List.map_cons, quantBit, Tree.value, Tree.combine_all, ih, ih, step, step]
      constructor
      · rintro ⟨⟨m,hw,hs,hf⟩,⟨p,hp,_,ht⟩⟩
        obtain ⟨rfl,_⟩ := write_unique (hw.symm.trans hp)
        exact ⟨m,hw,hs,fun b => by cases b; exact hf; exact ht⟩
      · rintro ⟨m,hw,hs,hm⟩
        exact ⟨⟨m,hw,hs,hm false⟩,⟨m,hw,hs,hm true⟩⟩

noncomputable def treeCheck (w : Word) : Bool :=
  validPrefix w && truthTree (matrixPart w) (quantPart w) []

theorem treeCheck_spec (w : Word) : treeCheck w = true ↔ TQBF w := by
  rw [treeCheck, Bool.and_eq_true]
  constructor
  · rintro ⟨hv,ht⟩
    let qs := (quantPart w).map ofBit
    have he : qs.map quantBit = quantPart w := bits_roundtrip _
    rw [← he, truthTree_spec] at ht
    obtain ⟨m,hw,hs,hm⟩ := ht
    exact ⟨qs,m,(prefix_recover hv).trans (congrArg (put qs) hw),
      by simpa only [List.length_nil, Nat.zero_add] using hs,hm⟩
  · rintro ⟨qs,m,rfl,hs,hm⟩
    obtain ⟨hv,hw,hq⟩ := prefix_valid qs (write m [])
    unfold encodeQBF
    rw [hw,hq,truthTree_spec]
    exact ⟨hv,m,rfl,by simpa only [List.length_nil, Nat.zero_add] using hs,hm⟩

theorem treeCheck_space : Can .space empty treeCheck :=
  can_strip.fst.head.and
    ((Tree.can_value Reader.can_check).comp (can_strip.fst.tail.pair can_strip.snd.reverse))

theorem tqbf_in_PSPACE : PSPACE TQBF := treeCheck_space.space_decides treeCheck_spec

theorem space_oracle_closed : PSPACEWith A = PSPACE :=
  oracle_space_eq (by rw [oracle_language]; exact tqbf_in_PSPACE)

theorem np_A_upper : Included (NPWith A) PSPACE := by
  rw [← space_oracle_closed]
  exact NP_subset_PSPACE A

end Audit.QBF
