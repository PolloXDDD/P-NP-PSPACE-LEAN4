import Audit.Logic.Completeness

/-!
Filtración modal. Un perfil guarda los dos signos de cada subfórmula de
interés. Para n entradas basta un espacio de 4^n perfiles posibles. Los
nombres son constantes del lenguaje y se proyectan al perfil de su punto.
-/
namespace Audit.Modal.Filtration

variable {α W : Type}

def parts : Formula α → List (Formula α)
  | .atom a => [.atom a]
  | .neg p => .neg p :: parts p
  | .conj p q => .conj p q :: (parts p ++ parts q)
  | .disj p q => .disj p q :: (parts p ++ parts q)
  | .atW i p => .atW i p :: parts p
  | .box p => .box p :: parts p
  | .dia p => .dia p :: parts p

theorem mem_parts (p : Formula α) : p ∈ parts p := by cases p <;> exact .head _

def basis (Γ : List (Formula α)) (p : Formula α) := (p :: Γ).flatMap parts

theorem basis_contains {Γ : List (Formula α)} {p q : Formula α} (h : q ∈ p :: Γ) :
    parts q ⊆ basis Γ p :=
  fun _ hm => List.mem_flatMap.mpr ⟨q,h,hm⟩

abbrev Sign := Bool × Bool

def profiles : Nat → List (List Sign)
  | 0 => [[]]
  | n+1 =>
    let xs := profiles n
    xs.map ((false,false) :: ·) ++ xs.map ((false,true) :: ·) ++
      xs.map ((true,false) :: ·) ++ xs.map ((true,true) :: ·)

theorem profiles_length (n : Nat) : (profiles n).length = 4 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [profiles,List.length_append,List.length_map,ih,Nat.pow_succ]
    omega

theorem mem_profiles (xs : List Sign) : xs ∈ profiles xs.length := by
  induction xs with
  | nil => exact .head _
  | cons a xs ih =>
    rcases a with ⟨_ | _,_ | _⟩ <;> simp only [List.length_cons,profiles,List.mem_append]
    · exact Or.inl (Or.inl (Or.inl (List.mem_map_of_mem ih)))
    · exact Or.inl (Or.inl (Or.inr (List.mem_map_of_mem ih)))
    · exact Or.inl (Or.inr (List.mem_map_of_mem ih))
    · exact Or.inr (List.mem_map_of_mem ih)

abbrev Key (n : Nat) := {xs : List Sign // xs ∈ profiles n}

def states (n : Nat) : List (Key n) := (profiles n).attach

theorem states_length (n : Nat) : (states n).length = 4 ^ n := by
  rw [states,List.length_attach,profiles_length]

theorem states_all {n : Nat} (x : Key n) : x ∈ states n := List.mem_attach ..

/-- Las tablas finitas solo contienen bits de adyacencia e índices de nombres. -/
structure Table (n : Nat) where
  edge : Key n → Key n → Bool
  name : World → Key n

def Table.diagram {n : Nat} (T : Table n) : Diagram (Key n) :=
  ⟨fun x => (states n).filter (T.edge x),T.name⟩

theorem Table.adjacent {n : Nat} (T : Table n) (x y : Key n) :
    T.diagram.frame.rel x y ↔ T.edge x y = true :=
  List.mem_filter.trans (and_iff_right (states_all y))

noncomputable def mark (x : Value) : Sign := by
  classical
  exact (decide x.pos,decide x.neg)

theorem mark_injective {x y : Value} (h : mark x = mark y) : x = y := by
  classical
  have hp := congrArg Prod.fst h
  have hn := congrArg Prod.snd h
  apply Value.ext
  · simpa only [mark,decide_eq_decide] using hp
  · simpa only [mark,decide_eq_decide] using hn

variable (M : Model W α) (Φ : List (Formula α))

noncomputable def project (w : W) : Key Φ.length :=
  let xs := Φ.map (fun p => mark (eval M w p))
  ⟨xs,by have e : xs.length = Φ.length := List.length_map _; exact e ▸ mem_profiles xs⟩

theorem agrees {w u : W} (he : project M Φ w = project M Φ u)
    {p : Formula α} (hp : p ∈ Φ) : eval M w p = eval M u p := by
  have h := congrArg Subtype.val he
  change Φ.map (fun p => mark (eval M w p)) = Φ.map (fun p => mark (eval M u p)) at h
  exact mark_injective ((List.map_inj_left.mp h) p hp)

noncomputable def pick (x : Key Φ.length) : W := by
  classical
  exact if h : ∃ w, project M Φ w = x then Classical.choose h else M.name .ordinary

theorem pick_project (w : W) : project M Φ (pick M Φ (project M Φ w)) = project M Φ w := by
  have h : ∃ u, project M Φ u = project M Φ w := ⟨w,rfl⟩
  rw [pick,dite_eq_left h]
  exact Classical.choose_spec h

theorem selected (w : W) {p : Formula α} (hp : p ∈ Φ) :
    eval M (pick M Φ (project M Φ w)) p = eval M w p :=
  agrees M Φ (pick_project M Φ w) hp

end Audit.Modal.Filtration
