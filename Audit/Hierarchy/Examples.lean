import Audit.Hierarchy.Separation

/-!
Una instancia no vacía y el alcance de las condiciones. Para esta
convención de dos pilas, las cotas sublineales no pueden contener
la entrada inicial para todos los tamaños.
-/
namespace Audit.Hierarchy
open Machine Compiler Separation

def square (n : Nat) := n*n

theorem to_square (n : Nat) : n ≤ square n := by
  cases n with
  | zero => exact Nat.le_refl _
  | succ n => exact Nat.le_mul_of_pos_left _ (Nat.succ_pos _)

theorem linear_constructible : Constructible (fun n => n) := by
  obtain ⟨c,k,h⟩ := lin_length (O := empty)
  exact ⟨c,k,h⟩

def more (z : Nat × Nat × Nat) := !(z.2.1 == 0)
def accumulate (z : Nat × Nat × Nat) := (z.1,z.2.1-1,z.2.2+z.1)

theorem square_trace (n i j : Nat) (h : i+j = n) :
    Trace more accumulate (5*(square n+1)) (n,i,n*j) (n,0,square n) i := by
  have hl : width (n,i,n*j) ≤ 5*(square n+1) := by
    have h1 := to_square n
    have h2 : n*j ≤ square n := Nat.mul_le_mul_left n (by omega)
    simp only [width_pair,width_nat]
    omega
  induction i generalizing j with
  | zero =>
    rw [Nat.zero_add] at h
    subst j
    exact .done rfl hl
  | succ i ih =>
    apply Trace.more rfl hl
    have he : accumulate (n,i+1,n*j) = (n,i,n*(j+1)) := rfl
    rw [he]
    have hh : i+(j+1) = n := by omega
    apply ih _ hh
    have h1 := to_square n
    have h2 : n*(j+1) ≤ square n := Nat.mul_le_mul_left n (by omega)
    simp only [width_pair,width_nat]
    omega

theorem square_constructible : Constructible square := by
  let init := fun w : Word => (w.length,w.length,0)
  let finish := fun w : Word => (w.length,0,square w.length)
  have hi : Linear empty init := lin_length.pair (lin_length.pair (lin_const 0))
  have ht : Linear empty more := lin_snd.fst.isZero.not
  have hs : Linear empty accumulate :=
    lin_fst.pair (lin_snd.fst.pred.pair (lin_snd.snd.add lin_fst))
  obtain ⟨c,k,hc⟩ := bounded_loop (finish := finish) hi ht hs
    (fun w => 5*(square w.length+1)) (fun w => ⟨_,square_trace w.length w.length 0 rfl⟩)
  have out : Linear empty (fun z : Nat × Nat × Nat => z.2.2) := lin_snd.snd
  obtain ⟨d,j,hd⟩ := out
  refine ⟨.seq c d,k*6+j*4,fun x => ((hc x).seq (hd (finish x))).weaken ?_⟩
  have hl := to_square x.length
  simp only [finish,width_pair,width_nat,width_word]
  rw [Nat.add_mul (k*6) (j*4),Nat.mul_assoc k,Nat.mul_assoc j]
  exact Nat.add_le_add (Nat.mul_le_mul_left _ (by omega)) (Nat.mul_le_mul_left _ (by omega))

theorem linear_little_square : LittleO (fun n => n) square :=
  fun c => ⟨c+1,fun n hn => Nat.mul_lt_mul_of_pos_right (k := n) (show c < n from hn) (Nat.lt_of_le_of_lt (Nat.zero_le c) hn)⟩

theorem linear_vs_square (O : Oracle) :
    Included (DSPACE O (fun n => n)) (DSPACE O square) ∧
    DSPACE O (fun n => n) ≠ DSPACE O square :=
  space_hierarchy linear_little_square square_constructible O

theorem no_input_room {S : Rate} (h : ∀ k, ∃ n, k*(S n + 1) < n) (O : Oracle) :
    DSPACE O S = (fun _ => False) := by
  funext L
  apply propext
  refine ⟨?_,False.elim⟩
  rintro ⟨M,k,hk⟩
  obtain ⟨n,hn⟩ := h k
  have h0 := (hk (ones n)).2.1 0
  change (ones n).length ≤ k * (S (ones n).length+1) at h0
  rw [ones_length] at h0
  exact (Nat.not_le_of_gt hn) h0

theorem sublinear (O : Oracle) :
    LittleO (fun _ => 1) Nat.sqrt ∧
      DSPACE O (fun _ => 1) = DSPACE O Nat.sqrt ∧ ¬ Constructible Nat.sqrt := by
  have h1 (k : Nat) : ∃ n, k*(1+1) < n := ⟨_,Nat.lt_succ_self _⟩
  have h2 (k : Nat) : ∃ n, k*(Nat.sqrt n+1) < n := by
    let n := (k+1)*(k+1)
    have hs : Nat.sqrt n = k+1 := by simpa [pair,n] using sqrt_pair 0 (k+1)
    refine ⟨n,?_⟩
    rw [hs]
    unfold n
    rw [Nat.succ_mul k,Nat.mul_succ k (k+1)]
    omega
  refine ⟨?_,(no_input_room (S := fun _ => 1) h1 O).trans (no_input_room h2 O).symm,?_⟩
  · intro k
    refine ⟨(k+1)*(k+1),fun n hn => ?_⟩
    rw [Nat.mul_one]
    apply Nat.lt_of_not_ge
    intro h
    exact (Nat.not_le_of_gt (Nat.lt_succ_sqrt n))
      (Nat.le_trans (Nat.mul_le_mul (Nat.succ_le_succ h) (Nat.succ_le_succ h)) hn)
  · intro hc
    obtain ⟨k,hk⟩ := constructible_size hc
    obtain ⟨n,hn⟩ := h2 k
    exact (Nat.not_le_of_gt hn) (hk n)

theorem pspace_union (O : Oracle) (L : Language) :
    PSPACEWith O L ↔ ∃ p : Poly, DSPACE O p.eval L := by
  constructor
  · rintro ⟨M,p,h⟩
    refine ⟨p,M,1,fun x => ⟨(h x).1,fun t => ?_,(h x).2.2⟩⟩
    rw [Nat.one_mul]
    exact Nat.le_succ_of_le ((h x).2.1 t)
  · rintro ⟨p,M,c,h⟩
    refine ⟨M,⟨c*(p.coeff+1),p.degree⟩,fun x => ⟨(h x).1,fun t => ?_,(h x).2.2⟩⟩
    refine Nat.le_trans ((h x).2.1 t) ?_
    simp only [Poly.eval]
    rw [Nat.mul_assoc c,Nat.succ_mul p.coeff]
    exact Nat.mul_le_mul_left c (Nat.add_le_add_left (Nat.one_le_pow _ _ (Nat.succ_pos _)) _)

end Audit.Hierarchy
