import Audit.Transfer.Local

/-!
El dato conservado al pasar al límite es el testigo de la clase, con
un programa y una cota fijos. Se trata el espacio sin añadir un reloj.
-/
namespace Audit.Transfer
open Machine Separation

inductive Mode where
  | p
  | np
  | pspace
  deriving DecidableEq, Repr

def classes : Mode → Oracle → Class
  | .p => PWith
  | .np => NPWith
  | .pspace => PSPACEWith

/-- Las tres condiciones sobre una entrada de Audit.Classes. -/
def Checks (m : Mode) (O : Oracle) (L : Language) (a : Plan) (x : Word) : Prop :=
  let M := a.program
  let b := a.clock.eval x.length
  match m with
  | .p => Halts (det M O x b) ∧ ((det M O x b).out = some true ↔ L x)
  | .np => (∀ r, Halts (run M O r (start x) b)) ∧
           ((∃ r, (run M O r (start x) b).out = some true) ↔ L x)
  | .pspace => (∃ t, Halts (det M O x t)) ∧
      (∀ t, space (det M O x t) ≤ b) ∧ (Accepts M O x ↔ L x)

def Solves (m : Mode) (O : Oracle) (L : Language) (a : Plan) : Prop :=
  ∀ x, Checks m O L a x

variable {T U : Oracle} {s : Nat → Oracle} {m : Mode} {L : Language}
  {a : Plan} {x : Word}

theorem solves_p : Solves .p T L a ↔ DTime T L a.program a.clock := Iff.rfl
theorem solves_np : Solves .np T L a ↔ NTime T L a.program a.clock := Iff.rfl
theorem solves_pspace : Solves .pspace T L a ↔ DSpace T L a.program a.clock := Iff.rfl

theorem membership (m : Mode) (T : Oracle) (L : Language) :
    classes m T L ↔ ∃ a, Solves m T L a := by
  cases m <;> constructor
  all_goals first
    | (rintro ⟨M,p,h⟩; exact ⟨⟨M,p⟩,h⟩)
    | (rintro ⟨a,h⟩; exact ⟨a.program,a.clock,h⟩)

def radius (a : Plan) (x : Word) := x.length + a.clock.eval x.length + 1

theorem Checks.transfer (h : Checks m T L a x) (he : Agree T U (radius a x)) :
    Checks m U L a x := by
  have hr (r : Path) := run_agree a.program x r (a.clock.eval x.length)
    (he.mono (Nat.le_succ _))
  cases m with
  | p | np => simpa only [Checks,det,hr] using h
  | pspace =>
    have hb := (show Checks .pspace T L a x from h).2.1
    have hs := det_agree_space a.program x
      (he.mono (show a.clock.eval x.length + 1 ≤ radius a x by unfold radius; omega)) hb
    simpa only [Checks,Accepts,hs] using h

theorem local_check (he : Agree T U (radius a x)) :
    Checks m T L a x ↔ Checks m U L a x :=
  ⟨fun h => h.transfer he,fun h => h.transfer he.symm⟩

/-- Cada entrada tiene su propia cota de observación, independiente
del oráculo y de la rama. -/
theorem check_near :
    Near T (fun U => Checks m U L a x) ↔ Checks m T L a x := by
  constructor
  · intro h
    obtain ⟨U,he,hu⟩ := h (radius a x)
    exact hu.transfer he.symm
  · exact fun h => Near.of_center h

theorem solves_near : Near T (fun U => Solves m U L a) ↔ Solves m T L a := by
  constructor
  · intro h x
    exact check_near.mp (h.mono fun _ hu => hu x)
  · exact fun h => Near.of_center h

theorem fixed_limit (hs : Approaches s T) (h : Often fun i => Solves m (s i) L a) :
    Solves m T L a := solves_near.mp (Near.of_often hs h)

/-- Versión con una sola entrada por vez. Los oráculos pueden variar
con la entrada. El programa y su cota siguen siendo los mismos. -/
theorem inputwise_limit (hs : Approaches s T)
    (h : ∀ x, Often fun i => Checks m (s i) L a x) : Solves m T L a :=
  fun x => check_near.mp (Near.of_often hs (h x))

def erase (a : Plan) : Plan := ⟨a.program.map withoutQueries,a.clock⟩

theorem erase_pure (a : Plan) : noOracle (erase a).program := withoutQueries_pure _

theorem erase_correct (m : Mode) (T : Oracle) (L : Language) (a : Plan) :
    Solves m T L (erase a) ↔ Solves m empty L a := by
  cases m <;> simp only [Solves,Checks,erase,Accepts,det,run_withoutQueries]

theorem pure_witness (h : classes m empty L) :
    ∃ a : Plan, noOracle a.program ∧ ∀ U, Solves m U L a := by
  obtain ⟨b,hb⟩ := (membership ..).mp h
  exact ⟨erase b,erase_pure b,fun U => (erase_correct m U L b).mpr hb⟩

/-- Funciona para cualquier sucesión convergente a 0 y para las tres
clases originales. El programa resultante carece de consultas. -/
theorem zero_limit (hs : Approaches s empty)
    (h : Often fun i => Solves m (s i) L a) :
    noOracle (erase a).program ∧ Solves m empty L (erase a) :=
  ⟨erase_pure a,(erase_correct ..).mpr (fixed_limit hs h)⟩

theorem uniform_iff (hs : Approaches s empty) :
    (∃ a, Often fun i => Solves m (s i) L a) ↔ classes m empty L := by
  constructor
  · rintro ⟨a,ha⟩
    exact (membership ..).mpr ⟨a,fixed_limit hs ha⟩
  · intro h
    obtain ⟨a,_,ha⟩ := pure_witness h
    exact ⟨a,fun n => ⟨n,Nat.le_refl _,ha _⟩⟩

theorem intersection_iff (m : Mode) (L : Language) :
    (∀ U, classes m U L) ↔ classes m empty L := by
  constructor
  · exact fun h => h empty
  · intro h U
    obtain ⟨a,_,ha⟩ := pure_witness h
    exact (membership ..).mpr ⟨a,ha U⟩

end Audit.Transfer
