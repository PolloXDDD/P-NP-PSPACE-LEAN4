import Audit.Compiler.Words

/-! Prefijo no determinista que conserva la entrada al intercalarla
con una palabra libre de la misma longitud. -/
namespace Audit.Cook
open Machine Compiler

def weave : Word → Word → Word
  | a :: x, b :: y => a :: b :: weave x y
  | _,_ => []

theorem weave_length {x y : Word} (h : y.length = x.length) :
    (weave x y).length = 2 * x.length := by
  induction x generalizing y with
  | nil => cases y <;> rfl
  | cons a x ih =>
    cases y with
    | nil => contradiction
    | cons b y => simp only [weave, List.length_cons, ih (Nat.succ.inj h)]; omega

def gather : Word → Word → Word → Word × Word × Word
  | a :: b :: u, x, y => gather u (a::x) (b::y)
  | w,x,y => (w,x,y)

def splitWord (z : Word) : Word × Word :=
  let p := (gather z [] []).2
  (p.1.reverse, p.2.reverse)

theorem gather_weave {x y : Word} (h : y.length = x.length) (u v : Word) :
    gather (weave x y) u v = ([], x.reverse ++ u, y.reverse ++ v) := by
  induction x generalizing y u v with
  | nil => cases y <;> first | rfl | contradiction
  | cons a x ih =>
    cases y with
    | nil => contradiction
    | cons b y =>
      simp only [weave,gather,ih (Nat.succ.inj h),List.reverse_cons,List.append_assoc,
        List.singleton_append]

theorem split_weave {x y : Word} (h : y.length = x.length) : splitWord (weave x y) = (x,y) := by
  simp [splitWord,gather_weave h]

def gathering (z : Word × Word × Word) : Bool := !z.1.tail.isEmpty

def takeTwo (z : Word × Word × Word) : Word × Word × Word :=
  (z.1.tail.tail, z.1.headD false :: z.2.1, z.1.tail.headD false :: z.2.2)

theorem gather_trace (z x y : Word) (N : Nat) (h : width (z,x,y) ≤ N) :
    ∃ j ≤ z.length, Trace gathering takeTwo N (z,x,y) (gather z x y) j := by
  match z with
  | [] | [_] => exact ⟨0,Nat.zero_le _,Trace.done rfl h⟩
  | a::b::u =>
    have he : width (u,a::x,b::y) ≤ N := by
      simp only [width_pair,width_word,List.length_cons] at *
      omega
    obtain ⟨j,hj,ht⟩ := gather_trace u (a::x) (b::y) N he
    exact ⟨j+1,by simp; omega,Trace.more rfl h ht⟩

theorem can_splitWord {O : Oracle} : Can .time O splitWord := by
  have hg : Can .time O (fun z => gather z [] []) := by
    refine (can_id.pair (can_const (([] : Word),([] : Word)))).loop
      (test := gathering) (step := takeTwo) can_fst.tail.isEmpty.not
      (can_fst.tail.tail.pair
        ((can_fst.head.cons can_snd.fst).pair (can_fst.tail.head.cons can_snd.snd)))
      (2 * arg + 2) arg ?_
    intro z
    have he : width (z,([] : Word),([] : Word)) ≤ 2*z.length+2 := by simp
    obtain ⟨j,hj,ht⟩ := gather_trace _ _ _ _ he
    exact ⟨j,fun _ => hj,ht⟩
  exact hg.snd.fst.reverse.pair hg.snd.snd.reverse

def guess : Program :=
  [ .popX 6 1 2, .pushY false 3, .pushY true 3, .coin 4 5,
    .pushY false 0, .pushY true 0, .popY 9 7 8, .pushX false 6, .pushX true 6 ]

def choices : Word → Path → Word
  | [], _ => []
  | _ :: w, r => r 2 :: choices w (drop 4 r)

theorem choices_length (x : Word) (r : Path) : (choices x r).length = x.length := by
  induction x generalizing r with
  | nil => rfl
  | cons b x ih => simp only [choices,List.length_cons,ih]

theorem choices_cover {x y : Word} (h : y.length = x.length) :
    ∃ r, choices x r = y := by
  induction x generalizing y with
  | nil => exact ⟨zeros,(List.eq_nil_of_length_eq_zero h).symm⟩
  | cons a x ih =>
    cases y with
    | nil => contradiction
    | cons b y =>
      obtain ⟨r,hr⟩ := ih (Nat.succ.inj h)
      let f : Path := fun i => if i = 2 then b else r (i-4)
      have he : drop 4 f = r := by funext i; simp [drop,f]
      exact ⟨f,by rw [choices,he,hr]; rfl⟩

theorem guess_one (O : Oracle) (D : Program) (r : Path) (a : Bool) (x y : Word) :
    run (guess ++ D) O r ⟨0,a::x,y,none⟩ 4 = ⟨0,x,r 2 :: a :: y,none⟩ := by
  cases a
  · change run (guess ++ D) O (drop 3 r) ⟨if r 2 then 5 else 4,x,false::y,none⟩ 1 = _
    cases r 2 <;> rfl
  · change run (guess ++ D) O (drop 3 r) ⟨if r 2 then 5 else 4,x,true::y,none⟩ 1 = _
    cases r 2 <;> rfl

theorem collect_bits (O : Oracle) (D : Program) (r : Path) (x y : Word) :
    run (guess ++ D) O r ⟨0,x,y,none⟩ (4*x.length+1) =
      ⟨6,[],(weave x (choices x r)).reverse ++ y,none⟩ := by
  induction x generalizing y r with
  | nil => rfl
  | cons a x ih =>
    rw [List.length_cons, Nat.mul_succ,show 4*x.length+4+1 = 4+(4*x.length+1) by omega,
      run_add,guess_one,ih,choices,weave]
    simp only [List.reverse_cons,List.append_assoc,List.singleton_append]
    rfl

theorem restore_bits (O : Oracle) (D : Program) (r : Path) (x y : Word) :
    run (guess ++ D) O r ⟨6,x,y,none⟩ (2*y.length+1) = ⟨9,y.reverse ++ x,[],none⟩ := by
  induction y generalizing x r with
  | nil => rfl
  | cons b y ih =>
    rw [List.length_cons,Nat.mul_succ,List.reverse_cons,List.append_assoc]
    cases b <;> exact ih (drop 2 r) (_::x)

theorem after_guess (O : Oracle) (D : Program) (r : Path) (x : Word) :
    run (guess ++ D) O r (start x) (8*x.length+2) = ⟨9,weave x (choices x r),[],none⟩ := by
  rw [show 8*x.length+2 = (4*x.length+1) + (2*(2*x.length)+1) by omega,
    run_add,start,collect_bits,List.append_nil]
  have he := restore_bits O D (drop (4*x.length+1) r) [] (weave x (choices x r)).reverse
  rw [List.length_reverse,weave_length (choices_length x r),List.reverse_reverse,List.append_nil] at he
  exact he

end Audit.Cook
