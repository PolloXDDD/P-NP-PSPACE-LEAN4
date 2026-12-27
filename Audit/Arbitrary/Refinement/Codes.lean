import Audit.Arbitrary.Refinement.Regularity

/-!
# A finite code for the entire policy response

The four positions are A at p, A at q, 0 at p and 0 at q. For a live
scenario we store only its true positions. An absent option means that
even the permissive policy fails. No computation of the actual ordinary
scenario or of an arbitrary infinite consequence relation is involved.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Probes

universe u

abbrev Two := Bool × Bool
abbrev Three := Bool × Bool × Bool
abbrev Four := Bool × Bool × Bool × Bool

structure Code where
  lower : Option Two
  middle : Option Three
  upper : Option Four
  deriving DecidableEq, Repr

def Code.on (b : Code) : Scenario → Bool
  | .neither => b.lower.isSome
  | .npOnly => b.middle.isSome
  | .both => b.upper.isSome

def Code.bits (b : Code) : Scenario → Four
  | .neither => match b.lower with
    | none => (false,false,false,false)
    | some (a,d) => (a,d,false,false)
  | .npOnly => match b.middle with
    | none => (false,false,false,false)
    | some (a,d,p) => (a,d,p,false)
  | .both => b.upper.getD (false,false,false,false)

def atEntry (b : Four) : World → Comparison → Bool
  | .A, .np => b.1
  | .A, .space => b.2.1
  | .ordinary, .np => b.2.2.1
  | .ordinary, .space => b.2.2.2
  | .B, _ => false

def Code.decode (b : Code) : Plan :=
  ⟨fun s => b.on s,fun s i c => atEntry (b.bits s) i c⟩

theorem Code.normal (b : Code) : b.decode.Normal := by
  intro s i c h
  cases s with
  | neither =>
    cases e : b.lower <;> cases i <;> cases c <;>
      simp_all [decode,on,bits,atEntry,Scenario.table]
  | npOnly =>
    cases e : b.middle <;> cases i <;> cases c <;>
      simp_all [decode,on,bits,atEntry,Scenario.table,Scenario.ordinary]
  | both =>
    cases e : b.upper <;> cases i <;> cases c <;>
      simp_all [decode,on,bits,atEntry,Scenario.table,Scenario.ordinary]

noncomputable def truthBit (p : Prop) : Bool := by
  classical
  exact decide p

theorem truthBit_spec (p : Prop) : truthBit p ↔ p := by
  classical
  exact decide_eq_true_iff

theorem truthBit_bool (b : Bool) : truthBit (b = true) = b :=
  Bool.coe_iff_coe.mp (truthBit_spec _)

noncomputable def encode (x : Plan) : Code := by
  classical
  let a := fun s i c => truthBit (x.allows s i c)
  exact ⟨if x.live .neither then some (a .neither .A .np,a .neither .A .space) else none,
    if x.live .npOnly then some (a .npOnly .A .np,a .npOnly .A .space,a .npOnly .ordinary .np)
      else none,
    if x.live .both then some (a .both .A .np,a .both .A .space,
      a .both .ordinary .np,a .both .ordinary .space) else none⟩

theorem encode_decode (b : Code) : encode b.decode = b := by
  rcases b with ⟨l,m,h⟩
  apply (Code.mk.injEq _ _ _ _ _ _).mpr
  constructor
  · cases l <;> simp [Code.decode,Code.on,Code.bits,atEntry,truthBit_bool]
  constructor
  · cases m <;> simp [Code.decode,Code.on,Code.bits,atEntry,truthBit_bool]
  · cases h <;> simp [Code.decode,Code.on,Code.bits,atEntry,truthBit_bool]

theorem decode_encode {x : Plan} (hx : x.Normal) : (encode x).decode = x := by
  have hl : (encode x).decode.live = x.live := by
    funext s
    cases s <;> simp [encode,Code.decode,Code.on]
  have ha : (encode x).decode.allows = x.allows := by
    funext s i c
    apply propext
    by_cases h : x.live s
    · by_cases ht : s.table i c
      · cases s <;> cases i <;> cases c <;>
          simp_all [encode,Code.decode,Code.bits,atEntry,Scenario.table,Scenario.ordinary,truthBit_spec]
      · exact iff_of_false (fun k => ht ((encode x).normal s i c k).2)
          (fun k => ht (hx s i c k).2)
    · exact iff_of_false (fun k => h (hl ▸ ((encode x).normal s i c k).1))
        (fun k => h (hx s i c k).1)
  exact (Plan.mk.injEq _ _ _ _).mpr ⟨hl,ha⟩

theorem code_ext {a b : Code}
    (h : ∀ q, a.decode.accepts q ↔ b.decode.accepts q) : a = b :=
  (encode_decode a).symm.trans
    ((congrArg encode (plan_ext a.normal b.normal h)).trans (encode_decode b))

theorem encodable {L : Type u} (S : Language L) :
    ∃ b : Code, ask S = b.decode.accepts ∧ ∀ c : Code, ask S = c.decode.accepts → c = b := by
  refine ⟨encode (plan S),?_,?_⟩
  · rw [decode_encode (normal S),plan_spec]
  · intro c h
    apply code_ext
    rw [← h,decode_encode (normal S),plan_spec]
    exact fun _ => Iff.rfl

def options₂ : List (Option Two) :=
  none :: [false,true].flatMap fun a => [false,true].map fun b => some (a,b)

def options₃ : List (Option Three) :=
  none :: [false,true].flatMap fun a => [false,true].flatMap fun b =>
    [false,true].map fun p => some (a,b,p)

def options₄ : List (Option Four) :=
  none :: [false,true].flatMap fun a => [false,true].flatMap fun b =>
    [false,true].flatMap fun p => [false,true].map fun q => some (a,b,p,q)

def codes : List Code :=
  options₂.flatMap fun l => options₃.flatMap fun m => options₄.map fun h => ⟨l,m,h⟩

theorem mem_options₂ (z : Option Two) : z ∈ options₂ := by
  rcases z with _ | ⟨a,b⟩
  · decide
  · cases a <;> cases b <;> decide

theorem mem_options₃ (z : Option Three) : z ∈ options₃ := by
  rcases z with _ | ⟨a,b,p⟩
  · decide
  · cases a <;> cases b <;> cases p <;> decide

theorem mem_options₄ (z : Option Four) : z ∈ options₄ := by
  rcases z with _ | ⟨a,b,p,q⟩
  · decide
  · cases a <;> cases b <;> cases p <;> cases q <;> decide

theorem complete (b : Code) : b ∈ codes := by
  rcases b with ⟨l,m,h⟩
  exact List.mem_flatMap.mpr ⟨l,mem_options₂ l,
    List.mem_flatMap.mpr ⟨m,mem_options₃ m,List.mem_map.mpr ⟨h,mem_options₄ h,rfl⟩⟩⟩

theorem code_nodup : codes.Nodup := by
  have h₂ : options₂.Nodup := by decide
  have h₃ : options₃.Nodup := by decide
  have h₄ : options₄.Nodup := by decide
  rw [codes,List.nodup_iff_pairwise_ne,List.pairwise_flatMap]
  constructor
  · intro l _
    rw [List.pairwise_flatMap]
    constructor
    · intro m _
      rw [List.pairwise_map]
      exact h₄.imp fun h e => h (congrArg Code.upper e)
    · apply h₃.imp
      intro a b ne x hx y hy
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp hx
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp hy
      exact fun e => ne (congrArg Code.middle e)
  · apply h₂.imp
    intro a b ne x hx y hy
    obtain ⟨_,_,hx⟩ := List.mem_flatMap.mp hx
    obtain ⟨_,_,hy⟩ := List.mem_flatMap.mp hy
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp hy
    exact fun e => ne (congrArg Code.lower e)

set_option maxRecDepth 4096 in
theorem code_count : codes.length = 765 := by decide

end Audit.Arbitrary.Refinement
