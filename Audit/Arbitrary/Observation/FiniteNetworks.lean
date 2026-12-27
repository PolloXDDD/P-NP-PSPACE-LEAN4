import Audit.Arbitrary.Observation.SilentNetworks

/-!
# A finite decision procedure for the joint transmission profiles

Six bits store the off-diagonal edges. Reflexivity is built in. We test
transitivity and inclusion in the greatest possible relation. The
enumeration counts observational profiles, never individual logics.
-/
namespace Audit.Arbitrary.Observation
open Modal Argument Existence Refinement

universe u

structure Links where
  a0 : Bool
  b0 : Bool
  za : Bool
  zb : Bool
  ab : Bool
  ba : Bool
  deriving DecidableEq, Repr

def Links.bit (k : Links) : World → World → Bool
  | .A, .ordinary => k.a0
  | .B, .ordinary => k.b0
  | .ordinary, .A => k.za
  | .ordinary, .B => k.zb
  | .A, .B => k.ab
  | .B, .A => k.ba
  | _, _ => true

def Links.edges (k : Links) : Transport.Arrows := fun i j => k.bit i j

theorem Links.unique {a b : Links} (e : a.edges = b.edges) : a = b := by
  have h (i j) : a.bit i j = b.bit i j :=
    Bool.eq_iff_iff.mpr (iff_of_eq (congrFun (congrFun e i) j))
  cases a
  cases b
  exact Links.mk.injEq .. |>.mpr ⟨h .A .ordinary,h .B .ordinary,h .ordinary .A,h .ordinary .B,
    h .A .B,h .B .A⟩

def relationCode (r : World → World → Bool) : Links :=
  ⟨r .A .ordinary,r .B .ordinary,r .ordinary .A,r .ordinary .B,r .A .B,r .B .A⟩

theorem edges_code (r : World → World → Bool) (h : ∀ i, r i i) :
    (relationCode r).edges = (fun i j => r i j = true) := by
  funext i j
  cases i <;> cases j <;> first | rfl | exact propext (iff_of_true rfl (h _))

theorem represent_edges {r : Transport.Arrows} (h : Preordered r) :
    ∃ k : Links, k.edges = r := by
  classical
  let f := fun i j => decide (r i j)
  refine ⟨relationCode f,?_⟩
  rw [edges_code f (fun i => decide_eq_true (h.1 i))]
  funext i j
  exact propext (decide_eq_true_iff)

def combinations : List Links :=
  let bits := [false,true]
  bits.flatMap fun a => bits.flatMap fun b => bits.flatMap fun c =>
    bits.flatMap fun d => bits.flatMap fun e => bits.map fun f => ⟨a,b,c,d,e,f⟩

theorem all_combinations (k : Links) : k ∈ combinations := by
  have bit (a : Bool) : a ∈ [false,true] := by cases a <;> simp
  obtain ⟨a,b,c,d,e,f⟩ := k
  simp only [combinations,List.mem_flatMap,List.mem_map]
  exact ⟨a,bit a,b,bit b,c,bit c,d,bit d,e,bit e,f,bit f,rfl⟩

def transitive (k : Links) : Bool :=
  everyName fun i => everyName fun j => everyName fun z =>
    imp (k.bit i j) (imp (k.bit j z) (k.bit i z))

def preorders := combinations.filter transitive

theorem preorders_spec (k : Links) : k ∈ preorders ↔ Preordered k.edges := by
  rw [preorders,List.mem_filter,and_iff_right (all_combinations _)]
  simp only [transitive,names,imp_spec]
  exact ⟨fun h => ⟨fun i => by cases i <;> rfl,fun _ _ _ => h _ _ _⟩,fun h _ _ _ e f => h.2 e f⟩

theorem preorder_census : combinations.length = 64 ∧ preorders.length = 29 ∧ preorders.Nodup :=
  by decide +kernel

def clearBit (b : Code) : Bool :=
  everyScenario fun s => imp (b.on s) (everyLetter fun c =>
    imp (tableBit s .ordinary c) (b.grants s .ordinary c))

theorem clear_bit (b : Code) : clearBit b ↔ ClearZero b.decode := by
  simp only [clearBit,scenarios,imp_spec,letters,table_bit]
  rfl

def limitBit (b : Code) (g h : Bool) (i j : World) : Bool :=
  ((everyScenario fun s => imp (b.on s) (edgeBit b s i j)) &&
    imp g (imp (!h) (imp (i == .B) (j == .B)))) &&
  (imp (i == .A) (imp (j == .ordinary) g) &&
    (imp (i == .B) (imp (j == .ordinary) h) &&
      imp (i == .B) (imp (j == .A) (imp (!h) (clearBit b)))))

theorem limit_bit (b : Code) (g h : Bool) (i j : World) :
    limitBit b g h i j ↔ Limit b.decode g h i j := by
  simp only [limitBit,Bool.and_eq_true,scenarios,imp_spec,minus,beq_iff_eq,clear_bit,edge_spec]
  rfl

def permittedCodes (b : Code) (g h : Bool) : List Links :=
  preorders.filter fun k => everyName fun i => everyName fun j =>
    imp (k.bit i j) (limitBit b g h i j)

theorem permitted_spec (b : Code) (g h : Bool) (k : Links) :
    k ∈ permittedCodes b g h ↔
      Preordered k.edges ∧ ∀ i j, k.edges i j → Limit b.decode g h i j := by
  simp only [permittedCodes,List.mem_filter,preorders_spec,names,imp_spec,limit_bit]
  rfl

theorem networks_unique (b : Code) (g h : Bool) : (permittedCodes b g h).Nodup :=
  preorder_census.2.2.sublist List.filter_sublist

theorem network_spec (b : Code) (g h j : Bool) (k : Links) :
    b ∈ signedCodes g g h j ∧ k ∈ permittedCodes b g h ↔
      Network.{u} b.decode g h j k.edges := by
  rw [signed_spec.{u},permitted_spec,network_iff]

/-- Every witness system reaches the enumeration, even if we have no
decision procedure for its consequence relation. -/
theorem network_covered {x : Plan} {r : Transport.Arrows} {g h j : Bool}
    (a : Network.{u} x g h j r) :
    ∃ b k, (b ∈ signedCodes g g h j ∧ k ∈ permittedCodes b g h) ∧
      b.decode = x ∧ k.edges = r := by
  obtain ⟨hs,hp,_⟩ := (network_iff _ _ _ _ _).mp a
  obtain ⟨_,ha,_⟩ := (four_signs_iff _ _ _ _ _).mp hs
  have hn := ((modal_joint_iff _ _ _).mp ha).1.1.1
  obtain ⟨k,e⟩ := represent_edges hp
  refine ⟨encode x,k,?_,decode_encode hn,e⟩
  rw [network_spec.{u},decode_encode hn,e]
  exact a

def networkCount (g h j : Bool) : Nat :=
  ((signedCodes g g h j).map (fun b => (permittedCodes b g h).length)).sum

def networkBreakdown : List Nat :=
  [networkCount false false false,networkCount true false false,
   networkCount false true false,networkCount true true false,networkCount true true true]

set_option maxRecDepth 16384 in
set_option maxHeartbeats 10000000 in
theorem network_census : networkBreakdown = [51,16,31,45,29] := by decide +kernel

theorem network_count : networkBreakdown.sum = 172 := by
  rw [network_census]
  decide

abbrev Attributes := Bool × Bool × Bool
def attributes : List Attributes :=
  [(false,false,false),(true,false,false),(false,true,false),(true,true,false),(true,true,true)]

theorem attributes_iff (g h j : Bool) :
    (g,h,j) ∈ attributes ↔ (j → g ∧ h) := by
  cases g <;> cases h <;> cases j <;> decide

abbrev Profile := Attributes × Code × Links

/-- The export uses this very list. -/
def profiles : List Profile := attributes.flatMap fun w =>
  (signedCodes w.1 w.1 w.2.1 w.2.2).flatMap fun b =>
    (permittedCodes b w.1 w.2.1).map fun k => (w,b,k)

theorem profiles_iff (b : Code) (k : Links) (g h j : Bool) :
    ((g,h,j),b,k) ∈ profiles ↔ Network.{u} b.decode g h j k.edges := by
  simp only [profiles,List.mem_flatMap,List.mem_map,Prod.mk.injEq]
  constructor
  · rintro ⟨_,_,_,he,_,hk,rfl,rfl,rfl⟩
    exact (network_spec _ _ _ _ _).mp ⟨he,hk⟩
  · intro a
    obtain ⟨he,hk⟩ := (network_spec _ _ _ _ _).mpr a
    have extra := ((four_signs_iff _ _ _ _ _).mp ((network_iff _ _ _ _ _).mp a).1).2.2
    exact ⟨_,(attributes_iff g h j).mpr (fun z => ⟨(extra z).1,(extra z).2.1⟩),
      b,he,k,hk,rfl,rfl,rfl⟩

theorem unique_encoding {b c : Code} {k l : Links}
    (hb : b.decode = c.decode) (hk : k.edges = l.edges) : b = c ∧ k = l :=
  ⟨(encode_decode b).symm.trans ((congrArg encode hb).trans (encode_decode c)),Links.unique hk⟩

/-- The first two tests record both directions of each possible exchange. -/
def swapsA (a : Profile) : Bool := a.2.2.a0 && a.2.2.za
def swapsB (a : Profile) : Bool := a.2.2.b0 && a.2.2.zb

theorem swap_bits {R : Logic} {g h j : Bool} {b : Code} {k : Links}
    (hR : Record.{u} R b.decode g h j) (e : Connects R = k.edges) (c : Comparison) :
    (swapsA ((g,h,j),b,k) ↔ Exchange R .A .ordinary c) ∧
    (swapsB ((g,h,j),b,k) ↔ Exchange R .B .ordinary c) := by
  rw [Exchange,Exchange,name_alias hR.system,name_alias hR.system,e]
  simp [swapsA,swapsB,Links.edges,Links.bit]

def exchangeCounts : List Nat :=
  [profiles.length,(profiles.filter swapsA).length,(profiles.filter swapsB).length,
    (profiles.filter (fun p => swapsA p && swapsB p)).length]

def liveProfile (a : Profile) : Bool :=
  a.2.1.on .neither || a.2.1.on .npOnly || a.2.1.on .both

theorem live_profile (a : Profile) :
    liveProfile a ↔ ∃ s, a.2.1.decode.live s := by
  simp only [liveProfile,Bool.or_eq_true]
  constructor
  · rintro ((k | k) | k)
    · exact ⟨.neither,k⟩
    · exact ⟨.npOnly,k⟩
    · exact ⟨.both,k⟩
  · rintro ⟨s,k⟩
    cases s
    · exact .inl (.inl k)
    · exact .inl (.inr k)
    · exact .inr k

def liveCounts : List Nat :=
  let xs := profiles.filter liveProfile
  [xs.length,(xs.filter swapsA).length,(xs.filter swapsB).length,
    (xs.filter (fun p => swapsA p && swapsB p)).length]

theorem incompatible_exchanges {R : Logic} {T K : Table}
    (hs : System R) (ht : Opposed T) (hr : Admits (instanceOf.{u} R) T K)
    (ha : Exchange R .A .ordinary .np) (hb : Exchange R .B .ordinary .np) : False := by
  have k := (exchanged_reading ha hs hr .np).1.mp (ht _).1
  exact (ht _).2 ((exchanged_reading hb hs hr .np).1.mpr k)

set_option maxRecDepth 32768 in
set_option maxHeartbeats 15000000 in
theorem exact_export :
    profiles.Nodup ∧ exchangeCounts = [172,13,11,2] ∧ liveCounts = [90,3,3,0] :=
  by decide +kernel

end Audit.Arbitrary.Observation
