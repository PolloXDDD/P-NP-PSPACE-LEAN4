import Audit.Hardness.Actions

/-!
Una ronda de alcanzabilidad. Tras los extremos x e y se escriben z (punto
medio), un bit universal b y dos nuevos extremos. La matriz enlaza estos
últimos con (x,z) si b = 0 y con (z,y) si b = 1. Solo se necesita una copia
de la subfórmula para la siguiente ronda.
-/
namespace Audit.Hardness
open Machine QBF

def mid (w s : Nat) := s + w + w
def flag (w s : Nat) := mid w s + w
def nextPos (w s : Nat) := flag w s + 1

def link (w s : Nat) : Matrix :=
  let d := nextPos w s
  mux (.var (flag w s))
    (.conj (copy w (mid w s) d) (copy w (s+w) (d+w)))
    (.conj (copy w s d) (copy w (mid w s) (d+w)))

def extend (v z : Word) (b : Bool) (u : Word) : Word := v ++ z ++ [b] ++ u

variable {s w k : Nat} {v x y z u : Word} {b : Bool}

theorem Contains.unique (h : Contains v s x) (h' : Contains v s y)
    (hl : x.length = y.length) : x = y := by
  apply List.ext_getElem hl
  intro i hi hj
  have e := (h i hi).symm.trans (h' i hj)
  simpa only [bit, List.getElem?_eq_getElem hi, List.getElem?_eq_getElem hj, Option.getD_some] using e

theorem scope_link (h : mid w (nextPos w s) ≤ k) : wellScoped k (link w s) := by
  have hf : flag w s < k := by unfold mid nextPos at h; omega
  have hk : 0 < k := by omega
  unfold link
  refine scope_mux hf ⟨scope_copy hk ?_ ?_,scope_copy hk ?_ ?_⟩
    ⟨scope_copy hk ?_ ?_,scope_copy hk ?_ ?_⟩
  all_goals unfold nextPos flag mid at *; omega

theorem extended_size (hv : v.length = mid w s) (hz : z.length = w)
    (hu : u.length = w+w) (b : Bool) :
    (extend v z b u).length = mid w (nextPos w s) := by
  simp only [extend, List.length_append, List.length_cons, List.length_nil, hv, hz, hu]
  unfold nextPos flag mid
  omega

theorem flag_value (hv : v.length = mid w s) (hz : z.length = w) (b : Bool) (u : Word) :
    eval (extend v z b u) (.var (flag w s)) = b := by
  have he : flag w s = (v ++ z).length := by simp [flag, hv, hz]
  change bit ((v ++ z ++ [b]) ++ u) (flag w s) = b
  rw [he, bit_append_left (by simp), bit_append_right (Nat.le_refl _), Nat.sub_self]
  rfl

theorem copy_from (h : Contains v s x) (hl : x.length = w) (d : Nat) :
    eval v (copy w s d) = true ↔ Contains v d x := by
  rw [eval_copy]
  exact ⟨fun e => (e.transfer hl).mpr h,fun hd => same_of_contains hd h hl⟩

theorem link_spec (hv : v.length = mid w s)
    (hx : x.length = w) (hy : y.length = w) (hz : z.length = w)
    (h1 : Contains v s x) (h2 : Contains v (s+w) y) (b : Bool) (u : Word) :
    eval (extend v z b u) (link w s) = true ↔
      Contains (extend v z b u) (nextPos w s) (if b then z else x) ∧
      Contains (extend v z b u) (nextPos w s+w) (if b then y else z) := by
  have keep (d : Nat) (a : Word) (ha : Contains v d a) (hd : d + a.length ≤ v.length) :
      Contains (extend v z b u) d a :=
    ((ha.extend hd z).extend (by rw [List.length_append]; omega) [b]).extend
      (by simp only [List.length_append]; omega) u
  have hX := keep _ _ h1 (by unfold mid at hv; omega)
  have hY := keep _ _ h2 (by unfold mid at hv; omega)
  have hZ : Contains (extend v z b u) (mid w s) z := by
    rw [← hv]
    exact ((contains_new v z).extend (by simp) [b]).extend (by simp) u
  unfold link
  dsimp only
  rw [eval_mux, flag_value hv hz]
  cases b
  · exact (eval_conj.trans (and_congr (copy_from hX hx _) (copy_from hZ hz _)))
  · exact (eval_conj.trans (and_congr (copy_from hZ hz _) (copy_from hY hy _)))

theorem fill_pair (v x y : Word) (hx : x.length = w) (hy : y.length = w) :
    ∃ u : Word, u.length = w+w ∧ Contains (v ++ u) v.length x ∧
      Contains (v ++ u) (v.length+w) y := by
  have h := contains_append.mp (contains_new v (x++y))
  rw [hx] at h
  exact ⟨x++y,by simp [hx,hy],h⟩

theorem link_realizable (hv : v.length = mid w s)
    (hx : x.length = w) (hy : y.length = w) (hz : z.length = w)
    (h1 : Contains v s x) (h2 : Contains v (s+w) y) (b : Bool) :
    ∃ u : Word, u.length = w+w ∧ eval (extend v z b u) (link w s) = true := by
  have he : (v ++ z ++ [b]).length = nextPos w s := by simp [nextPos, flag, hv, hz, Nat.add_assoc]
  obtain ⟨u,hu,h⟩ := fill_pair (v ++ z ++ [b]) (if b then z else x) (if b then y else z)
    (w := w) (by split <;> assumption) (by split <;> assumption)
  rw [he] at h
  exact ⟨u,hu,(link_spec hv hx hy hz h1 h2 b u).mpr h⟩

end Audit.Hardness
