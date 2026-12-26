import Audit.Universal.Erase

/-!
Control lineal del espacio de los fragmentos de copia. Su tiempo puede
ser cuadrático. Cada inserción recupera el espacio de la anterior.
-/
namespace Audit.Hierarchy
open Machine Compiler

theorem insert_space (O : Oracle) (dup : Bool) (w p x y : Word) (N : Nat)
    (hN : 2*w.length + p.length + x.length ≤ N) :
    Exec .space O (insertAll dup) ⟨pack p x, pack w y⟩
      ⟨pack (if dup then w.reverse ++ p else p) (w.reverse ++ x), y⟩
      (y.length + 12*N + 20) := by
  induction w generalizing x p with
  | nil =>
    simp only [List.reverse_nil,List.nil_append,ite_self] at *
    exact ((pack_nil O .y (insertBelow dup) y (pack p x)).from_time .space).weaken
      (by simp only [Resource.cost,Tapes.size,Side.tapes,pack_length,List.length_nil]; omega)
  | cons b w ih =>
    rw [List.length_cons] at hN
    have hle : 2*w.length + (if dup then b :: p else p).length + (b :: x).length ≤ N := by
      cases dup <;> simp <;> omega
    specialize ih _ (b :: x) hle
    have h := (pop_exec (d := .y) (f := insertBelow dup) (x := pack w y)
      (y := pack p x) (b := b) (insert_exec O dup b p x (pack w y))).from_time .space
    have g := repeat_exec (f := fun o => if isTag o then pop .y (insertBelow dup) else .skip)
      (again := isTag) (read_cons O .y false (b :: pack w y) (pack p x)) rfl h ih
    rw [List.reverse_cons,List.append_assoc,List.append_assoc,List.singleton_append,
      List.singleton_append]
    cases dup <;> apply g.weaken <;>
      simp only [Resource.cost,Resource.join,Tapes.size,Side.tapes,List.length_cons,pack_length] <;>
      omega

theorem save_space (O : Oracle) (x y : Word) :
    Exec .space O save ⟨x,y⟩ ⟨x,pack x.reverse y⟩ (y.length + 24*x.length + 20) := by
  have h := insert_space O true x.reverse [] [] y (2*x.length) (by simp)
  simp only [List.reverse_reverse,List.append_nil,ite_true] at h
  have hs := ((move_raw O .x x y).from_time .space).seq
    (((push_exec O _ .x true).from_time .space).seq
      (h.seq ((move_packed O .x x x y).from_time .space)))
  apply hs.weaken
  simp only [Resource.cost,Resource.join,Tapes.size,Side.tapes,List.length_nil,pack_length,
    List.length_reverse]
  omega

theorem swap_space (O : Oracle) (x w y : Word) :
    Exec .space O swap ⟨x,pack w.reverse y⟩ ⟨w,pack x.reverse y⟩
      (y.length + 24*(x.length+w.length) + 20) := by
  have h := insert_space O false w.reverse x [] y (2*w.length+x.length) (by simp)
  simp only [List.reverse_reverse,List.append_nil,Bool.false_eq_true,ite_false] at h
  have hm := (move_packed O .y x.reverse (pack w.reverse y) []).from_time .space
  rw [List.reverse_reverse,List.length_reverse] at hm
  apply (((move_raw O .x x _).from_time .space).seq
    (hm.seq (h.seq ((move_packed O .x x w y).from_time .space)))).weaken
  simp only [Resource.cost,Resource.join,Tapes.size,Side.tapes,List.length_nil,pack_length,
    List.length_reverse]
  omega

variable {α β γ : Type} [Data α] [Data β] [Data γ] {O : Oracle}
  {c d : Cmd} {m n : Nat} {a : α} {b : β} {g : γ}

theorem pair_space (h : Works .space O c a b m) (h' : Works .space O d a g n) :
    Works .space O (pairCmd c d) a (b,g) (50 * (width a + m + n + 1)) := by
  intro y
  have h1 := save_space O (bits a) y
  have h2 := h (pack (bits a).reverse y)
  have h3 := swap_space O (bits b) (bits a) y
  have h4 := h' (pack (bits b).reverse y)
  have h5 := (finish_pair O (bits b) (bits g) y).from_time .space
  have hb := h.output
  have hg := h'.output
  apply (h1.seq (h2.seq (h3.seq (h4.seq h5)))).weaken
  simp only [Resource.cost,Resource.join,Tapes.size,pack_length,List.length_reverse,width] at *
  omega

end Audit.Hierarchy
