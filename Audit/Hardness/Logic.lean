import Audit.QBF

/-! Herramientas para construir matrices y mover conjunciones al interior
de un prefijo de cuantificadores sin capturar variables. -/
namespace Audit.Hardness
open Machine QBF

def bit (v : Word) (i : Nat) := v[i]?.getD false

def literal : Bool → Matrix
  | true => .disj (.var 0) (.neg (.var 0))
  | false => .conj (.var 0) (.neg (.var 0))

def equalBit (p q : Matrix) : Matrix :=
  .disj (.conj p q) (.conj (.neg p) (.neg q))

def mux (test p q : Matrix) : Matrix :=
  .disj (.conj test p) (.conj (.neg test) q)

def every (f : Nat → Matrix) : Nat → Matrix
  | 0 => literal true
  | i+1 => .conj (f i) (every f i)

variable {v : Word} {p q t : Matrix} {n k : Nat} {f : Nat → Matrix}

theorem eval_lit (v : Word) (b : Bool) : eval v (literal b) = b := by
  cases b <;> simp [eval, literal]

theorem eval_conj : eval v (.conj p q) = true ↔ eval v p = true ∧ eval v q = true :=
  by rw [eval, Bool.and_eq_true]

theorem eval_equal : eval v (equalBit p q) = true ↔ eval v p = eval v q := by
  simp only [equalBit, eval]
  cases eval v p <;> cases eval v q <;> decide

theorem eval_mux : eval v (mux t p q) = if eval v t then eval v p else eval v q := by
  simp only [mux, eval]
  cases eval v t <;> simp

theorem eval_every : eval v (every f n) = true ↔ ∀ i < n, eval v (f i) = true := by
  induction n with
  | zero => simp [every, eval_lit]
  | succ n ih =>
    rw [every, eval_conj, ih]
    constructor
    · rintro ⟨h,hs⟩ i hi
      cases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hi) with
      | inl e => exact e.symm ▸ h
      | inr l => exact hs i l
    · exact fun h => ⟨h _ (Nat.lt_succ_self _),fun i hi => h _ (by omega)⟩

theorem scope_lit (h : 0 < n) (b : Bool) : wellScoped n (literal b) := by
  cases b <;> exact ⟨h,h⟩

theorem scope_equal (hp : wellScoped n p) (hq : wellScoped n q) :
    wellScoped n (equalBit p q) := ⟨⟨hp,hq⟩,⟨hp,hq⟩⟩

theorem scope_mux (ht : wellScoped n t) (hp : wellScoped n p) (hq : wellScoped n q) :
    wellScoped n (mux t p q) := ⟨⟨ht,hp⟩,⟨ht,hq⟩⟩

theorem scope_every (hn : 0 < n) (h : ∀ i < k, wellScoped n (f i)) :
    wellScoped n (every f k) := by
  induction k with
  | zero => exact scope_lit hn _
  | succ k ih => exact ⟨h _ (Nat.lt_succ_self _),ih (fun i hi => h i (by omega))⟩

theorem scope_mono (hp : wellScoped n p) (h : n ≤ k) : wellScoped k p := by
  induction p with
  | var i => exact Nat.lt_of_lt_of_le hp h
  | neg m ih => exact ih hp
  | conj m l hm hl | disj m l hm hl => exact ⟨hm hp.1,hl hp.2⟩

theorem eval_append (hp : wellScoped v.length p) (u : Word) : eval (v ++ u) p = eval v p := by
  induction p with
  | var i =>
    simp only [eval, List.getElem?_append_left (show i < v.length from hp)]
  | neg m ih => simp only [eval,ih hp]
  | conj m l hm hl | disj m l hm hl => simp only [eval,hm hp.1,hl hp.2]

theorem pull_conj (hp : wellScoped v.length p) (qs : List Quant) :
    quantified (.conj p q) qs v ↔ eval v p = true ∧ quantified q qs v := by
  induction qs generalizing v with
  | nil => exact eval_conj
  | cons a qs ih =>
    have step (b : Bool) :
        quantified (.conj p q) qs (v ++ [b]) ↔
          eval v p = true ∧ quantified q qs (v ++ [b]) := by
      rw [ih (scope_mono hp (by simp)), eval_append hp]
    cases a with
    | ex =>
      rw [quantified, quantified]
      constructor
      · rintro ⟨b,h⟩
        exact ⟨((step b).mp h).1,b,((step b).mp h).2⟩
      · rintro ⟨h,b,hb⟩
        exact ⟨b,(step b).mpr ⟨h,hb⟩⟩
    | all =>
      rw [quantified, quantified]
      exact ⟨fun h => ⟨((step false).mp (h false)).1, fun b => ((step b).mp (h b)).2⟩,
        fun h b => (step b).mpr ⟨h.1,h.2 b⟩⟩

def exBlock (n : Nat) (qs : List Quant) : List Quant := List.replicate n .ex ++ qs

theorem exBlock_spec (p : Matrix) (qs : List Quant) (v : Word) (n : Nat) :
    quantified p (exBlock n qs) v ↔
    ∃ u : Word, u.length = n ∧ quantified p qs (v ++ u) := by
  induction n generalizing v with
  | zero => simp [exBlock]
  | succ n ih =>
    rw [show exBlock (n+1) qs = .ex :: exBlock n qs by simp [exBlock, List.replicate_succ], quantified]
    constructor
    · rintro ⟨b,h⟩
      obtain ⟨u,hu,he⟩ := (ih _).mp h
      exact ⟨b::u,by simp [hu],by simpa using he⟩
    · rintro ⟨_ | ⟨b,u⟩,hu,he⟩
      · contradiction
      · exact ⟨b,(ih _).mpr ⟨u,Nat.succ.inj hu,by simpa using he⟩⟩

end Audit.Hardness
