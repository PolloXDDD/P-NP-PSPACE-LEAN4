import Audit.Cook.Verifier

/-!
Una preparación determinista polinómica seguida por una máquina
no determinista. Se conservan todas las ramas de la segunda fase,
incluidos los saltos inválidos que en este modelo quedan en bucle.
-/
namespace Audit.Transfer
open Machine Compiler Cook

def shift (d : Nat) : Instr → Instr
  | .jump i => .jump (d+i)
  | .pushX b i => .pushX b (d+i)
  | .pushY b i => .pushY b (d+i)
  | .popX i j k => .popX (d+i) (d+j) (d+k)
  | .popY i j k => .popY (d+i) (d+j) (d+k)
  | .ask i j => .ask (d+i) (d+j)
  | .coin i j => .coin (d+i) (d+j)
  | .halt b => .halt b
  | .reply => .reply

def relocate (d : Nat) (a : Config) : Config := { a with pc := d+a.pc }

def prepend (D M : Program) : Program := D ++ M.map (shift D.length)

theorem fetch_shift (D M : Program) (i : Nat) :
    fetch (prepend D M) (D.length + i) = shift D.length (fetch M i) := by
  rw [fetch,prepend,List.getElem?_append_right (Nat.le_add_right ..),
    Nat.add_sub_cancel_left,List.getElem?_map,fetch]
  cases M[i]? <;> rfl

theorem execute_shift (d : Nat) (O : Oracle) (b : Bool) (a : Config) (i : Instr) :
    execute O b (relocate d a) (shift d i) = relocate d (execute O b a i) := by
  unfold relocate
  cases i <;> simp only [shift] <;> simp only [execute]
  all_goals split <;> (try simp only) <;> first | rfl | (split <;> rfl)

theorem step_shift (D M : Program) (O : Oracle) (b : Bool) (a : Config) :
    step (prepend D M) O b (relocate D.length a) =
      relocate D.length (step M O b a) := by
  unfold step
  rw [show (relocate D.length a).pc = D.length + a.pc from rfl,fetch_shift,
    show (relocate D.length a).out = a.out from rfl]
  cases a.out
  · exact execute_shift ..
  · rfl

theorem run_shift (D M : Program) (O : Oracle) (r : Path) (a : Config) (t : Nat) :
    run (prepend D M) O r (relocate D.length a) t =
      relocate D.length (run M O r a t) := by
  induction t generalizing r a with
  | zero => rfl
  | succ t ih => rw [run,run,step_shift,ih]

theorem drop_surjective (n : Nat) : Function.Surjective (drop n) := by
  intro r
  refine ⟨fun i => r (i-n),?_⟩
  funext i
  simp [drop]

theorem out_of_code (D : Program) (O : Oracle) (a : Config) (t : Nat)
    (h : D.length ≤ a.pc) : run D O zeros a t = a := by
  have hs : step D O false a = a := by
    unfold step
    cases ho : a.out <;> simp [fetch,List.getElem?_eq_none h,execute]
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [run_succ,ih]
    exact hs

/-- Se toma la primera salida del prefijo. En el programa aislado,
una dirección exterior se queda quieta indefinidamente. -/
theorem prefix_run (D M : Program) (O : Oracle) (hd : Clean 0 D)
    (a : Config) (t : Nat) (h : D.length ≤ (run D O zeros a t).pc) :
    ∃ u ≤ t, ∀ r, run (prepend D M) O r a u = run D O zeros a t := by
  induction t generalizing a with
  | zero => exact ⟨0,Nat.le_refl _,fun _ => rfl⟩
  | succ t ih =>
    by_cases hi : D.length ≤ a.pc
    · exact ⟨0,Nat.zero_le _,fun _ => (out_of_code D O a _ hi).symm⟩
    have hl := Nat.lt_of_not_ge hi
    have hs (b : Bool) : step (prepend D M) O b a = step D O false a := by
      have hi : Safe 0 (fetch D a.pc) := by
        rw [fetch,List.getElem?_eq_getElem hl]
        exact hd _ (List.getElem_mem hl)
      have hf : fetch (prepend D M) a.pc = fetch D a.pc := by
        rw [fetch,prepend,List.getElem?_append_left hl]
        rfl
      unfold step
      rw [hf,← (safe_execute hi (Nat.zero_le a.pc) O b).2]
    obtain ⟨u,hu,he⟩ := ih (step D O false a) h
    exact ⟨u+1,Nat.succ_le_succ hu,fun r => by rw [run,hs,he]; rfl⟩

def prepare (c : Cmd) (M : Program) := prepend (c.emit 0 c.size) M

variable {O : Oracle} {c : Cmd} {x y : Word} {m : Nat}

/-- La preparación tarda el mismo número de pasos en toda rama, sin
consumir elecciones que puedan restringir las ramas de la continuación. -/
theorem prepare_moves (h : Works .time O c x y m) (M : Program) :
    ∃ t ≤ m, ∀ r s,
      (run (prepare c M) O r (start x) (t+s)).out =
      (run M O (drop t r) (start y) s).out := by
  let D := c.emit 0 c.size
  obtain ⟨t,ht,hle,_⟩ := h [] (at_self D)
  have hh : run D O zeros (start x) t = relocate D.length (start y) := by
    rw [show D.length = c.size from c.emit_length ..]
    exact ht
  obtain ⟨u,hu,he⟩ := prefix_run D M O (clean_emit c (Nat.le_refl _) (Nat.zero_le _))
    (start x) t (by rw [hh]; exact Nat.le_refl _)
  refine ⟨u,Nat.le_trans hu (hle rfl),?_⟩
  intro r s
  rw [run_add,prepare,he r,hh]
  have ho := congrArg Config.out (run_shift D M O (drop u r) (start y) s)
  exact ho

/-- Cierre de NP relativa bajo preimágenes calculables en tiempo
polinómico con el mismo oráculo. -/
theorem preimage_NP {f : Word → Word} {K L : Language} (hf : Can .time O f)
    (hk : NPWith O K) (he : ∀ w, K (f w) ↔ L w) : NPWith O L := by
  obtain ⟨c,b,hb⟩ := hf
  obtain ⟨M,p,hM⟩ := hk
  obtain ⟨q,hq⟩ := (b + (ofPoly p).after (arg+b)).poly
  refine ⟨prepare c M,q,fun w => ?_⟩
  obtain ⟨t,ht,ho⟩ := prepare_moves (hb w) M
  have hle : t + p.eval (f w).length ≤ q.eval w.length :=
    Nat.le_trans (Nat.add_le_add ht (p.mono (hb w).output)) (hq _)
  have hout (r : Path) :
      (run (prepare c M) O r (start w) (q.eval w.length)).out =
      (run M O (drop t r) (start (f w)) (p.eval (f w).length)).out := by
    obtain ⟨a,ha⟩ := (hM (f w)).1 (drop t r)
    rw [run_stable _ _ _ _ _ _ ((ho r _).trans ha) hle]
    exact ho r _
  constructor
  · intro r
    unfold Halts
    rw [hout]
    exact (hM (f w)).1 _
  · rw [← he w,← (hM (f w)).2]
    constructor
    · rintro ⟨r,hr⟩
      exact ⟨drop t r,(hout r).symm.trans hr⟩
    · rintro ⟨r,hr⟩
      obtain ⟨s,rfl⟩ := drop_surjective t r
      exact ⟨s,(hout s).trans hr⟩

end Audit.Transfer
