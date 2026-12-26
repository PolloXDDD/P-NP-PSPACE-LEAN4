import Audit.Classes

/-!
Mitad de separación del argumento de Baker, Gill y Solovay. Para cada
oráculo O, el lenguaje testigo pregunta si O contiene alguna palabra de
la longitud de la entrada. Todas las ramas tienen una cota lineal.
-/
namespace Audit.Separation
open Machine

def ExistsLength (O : Oracle) : Language :=
  fun x => ∃ w, w.length = x.length ∧ O w = true

def guesser : Program :=
  [ .popX 4 1 1,   -- 0: consumir un bit
    .coin 2 3,     -- 1: elegir otro bit
    .pushY false 0,
    .pushY true 0,
    .popY 7 5 6,   -- 4: devolver las elecciones a la pila de consulta
    .pushX false 4,
    .pushX true 4,
    .reply ]

def guesses : Word → Path → Word
  | [], _ => []
  | _ :: x, r => r 1 :: guesses x (drop 3 r)

theorem guesses_length (x : Word) (r : Path) : (guesses x r).length = x.length := by
  induction x generalizing r with
  | nil => rfl
  | cons b x ih => simp only [guesses, List.length_cons, ih]

theorem guesses_surj (x w : Word) (h : w.length = x.length) :
    ∃ r, guesses x r = w := by
  induction x generalizing w with
  | nil =>
    have he : w = [] := List.eq_nil_of_length_eq_zero h
    exact ⟨zeros, he.symm⟩
  | cons b x ih =>
    cases w with
    | nil => contradiction
    | cons a w =>
      obtain ⟨r, hr⟩ := ih w (Nat.succ.inj h)
      let s : Path := fun i => if i = 1 then a else r (i - 3)
      have hd : drop 3 s = r := by
        funext i
        simp [s, drop]
      exact ⟨s, by rw [guesses, hd, hr]; rfl⟩

theorem guess_one (O : Oracle) (x y : Word) (b : Bool) (r : Path) :
    run guesser O r ⟨0, b :: x, y, none⟩ 3 =
      ⟨0, x, r 1 :: y, none⟩ := by
  cases b <;> change run guesser O (drop 2 r) ⟨if r 1 then 3 else 2, x, y, none⟩ 1 = _
  all_goals cases r 1 <;> rfl

theorem guess_phase (O : Oracle) (x y : Word) (r : Path) :
    run guesser O r ⟨0, x, y, none⟩ (3 * x.length + 1) =
      ⟨4, [], (guesses x r).reverse ++ y, none⟩ := by
  induction x generalizing r y with
  | nil => rfl
  | cons b x ih =>
    rw [List.length_cons, Nat.mul_succ, show 3 * x.length + 3 + 1 = 3 + (3 * x.length + 1)
      by omega, run_add, guess_one, ih, guesses, List.reverse_cons, List.append_assoc]
    rfl

theorem restore_phase (O : Oracle) (x y : Word) (r : Path) :
    run guesser O r ⟨4, x, y, none⟩ (2 * y.length + 2) =
      ⟨7, y.reverse ++ x, [], some (O (y.reverse ++ x))⟩ := by
  induction y generalizing x r with
  | nil => rfl
  | cons b y ih =>
    rw [List.length_cons, Nat.mul_succ, List.reverse_cons, List.append_assoc]
    cases b <;> exact ih (_ :: x) (drop 2 r)

theorem guesser_run (O : Oracle) (x : Word) (r : Path) :
    run guesser O r (start x) (5 * x.length + 3) =
      ⟨7, guesses x r, [], some (O (guesses x r))⟩ := by
  rw [show 5 * x.length + 3 = (3 * x.length + 1) + (2 * x.length + 2) by omega,
    run_add, start, guess_phase, List.append_nil]
  have he := restore_phase O [] (guesses x r).reverse (drop (3 * x.length + 1) r)
  rw [List.length_reverse, guesses_length, List.reverse_reverse, List.append_nil] at he
  exact he

theorem guesser_clock (O : Oracle) (x : Word) (r : Path) :
    (run guesser O r (start x) (Poly.eval ⟨5, 1⟩ x.length)).out = some (O (guesses x r)) := by
  have hh : (run guesser O r (start x) (5 * x.length + 3)).out = some (O (guesses x r)) :=
    congrArg Config.out (guesser_run O x r)
  rw [run_stable _ _ _ _ _ _ hh (by simp only [Poly.eval, Nat.pow_one]; omega)]
  exact hh

theorem witness_in_NP (O : Oracle) : NPWith O (ExistsLength O) := by
  refine ⟨guesser, ⟨5, 1⟩, fun x => ⟨fun r => ⟨_, guesser_clock O x r⟩, ?_⟩⟩
  constructor
  · rintro ⟨r, hr⟩
    rw [guesser_clock, Option.some.injEq] at hr
    exact ⟨_, guesses_length x r, hr⟩
  · rintro ⟨w, hw, ha⟩
    obtain ⟨r, rfl⟩ := guesses_surj x w hw
    exact ⟨r, by rw [guesser_clock, ha]⟩

end Audit.Separation
