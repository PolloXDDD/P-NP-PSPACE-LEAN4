import Audit.Arbitrary.Refinement.Codes

/-!
# Executable tests with specification theorems

Each filter has a logical specification. Counting a list after filtering
is meaningful because the realizability theorems quantify over systems,
whereas the code list enumerates their distinct observable responses.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Probes

universe u

def imp (x y : Bool) : Bool := !x || y

theorem imp_spec (x y : Bool) : imp x y ↔ (x → y) := by
  cases x <;> cases y <;> decide

def everyScenario (f : Scenario → Bool) : Bool :=
  f .neither && f .npOnly && f .both

def everyLetter (f : Comparison → Bool) : Bool := f .np && f .space

def everyName (f : World → Bool) : Bool := f .A && f .B && f .ordinary

theorem scenarios (f : Scenario → Bool) : everyScenario f ↔ ∀ s, f s := by
  simp only [everyScenario,Bool.and_eq_true]
  exact ⟨fun h s => by cases s; exact h.1.1; exact h.1.2; exact h.2,
    fun h => ⟨⟨h _,h _⟩,h _⟩⟩

theorem letters (f : Comparison → Bool) : everyLetter f ↔ ∀ c, f c := by
  simp only [everyLetter,Bool.and_eq_true]
  exact ⟨fun h c => by cases c; exact h.1; exact h.2,fun h => ⟨h _,h _⟩⟩

theorem names (f : World → Bool) : everyName f ↔ ∀ i, f i := by
  simp only [everyName,Bool.and_eq_true]
  exact ⟨fun h i => by cases i; exact h.2; exact h.1.1; exact h.1.2,
    fun h => ⟨⟨h _,h _⟩,h _⟩⟩

def mapping (a b : Comparison) : Comparison → Comparison
  | .np => a
  | .space => b

def allowedMaps (all : Bool) : Renamings := if all then allMaps else onlyId

def everyMap (all : Bool) (f : (Comparison → Comparison) → Bool) : Bool :=
  if all then everyLetter fun a => everyLetter fun b => f (mapping a b)
  else f id

theorem maps (all : Bool) (f : (Comparison → Comparison) → Bool) :
    everyMap all f ↔ ∀ σ, allowedMaps all σ → f σ := by
  cases all
  · exact ⟨by rintro k _ (rfl : _ = id); exact k,fun h => h id rfl⟩
  · simp only [everyMap,ite_true,letters]
    refine ⟨?_,fun h a b => h _ trivial⟩
    intro h σ _
    have e : mapping (σ .np) (σ .space) = σ := by funext c; cases c <;> rfl
    exact e ▸ h (σ .np) (σ .space)

def entry (s : Scenario) (c : Comparison) : Bool :=
  match s,c with
  | .neither,_ => false
  | .npOnly,.np => true
  | .npOnly,.space => false
  | .both,_ => true

theorem entry_spec (s : Scenario) (c : Comparison) : entry s c ↔ s.ordinary c := by
  cases s <;> cases c <;> simp [entry,Scenario.ordinary]

def Code.grants (b : Code) (s : Scenario) (i : World) (c : Comparison) : Bool :=
  atEntry (b.bits s) i c

def coverage (b : Code) (s t : Scenario) (σ : Comparison → Comparison) : Bool :=
  (everyLetter fun c => imp (entry t c) (entry s (σ c))) &&
  (everyLetter fun c => imp (b.grants s .ordinary (σ c)) (entry t c))

theorem coverage_spec (b : Code) (s t : Scenario) (σ : Comparison → Comparison) :
    coverage b s t σ ↔ Covers t.table (b.decode.record s σ) := by
  rw [cover_iff b.normal]
  simp only [coverage,Bool.and_eq_true,letters,imp_spec,entry_spec]
  rfl

def coherentCheck (all : Bool) (b : Code) : Bool :=
  everyScenario fun s => imp (b.on s) (everyScenario fun t => imp (b.on t)
    (everyMap all fun σ => imp (coverage b s t σ)
      (everyName fun i => everyLetter fun c => imp (b.grants s i (σ c)) (b.grants t i c))))

theorem coherent_spec (all : Bool) (b : Code) :
    coherentCheck all b ↔ Coherent (allowedMaps all) b.decode := by
  simp only [coherentCheck,scenarios,maps,imp_spec,coverage_spec,names,letters]
  exact ⟨fun h s t σ hσ hs ht => h s hs t ht σ hσ,
    fun h s hs t ht σ hσ => h s t σ hσ hs ht⟩

def plainCheck (b : Code) := coherentCheck false b

def atomicCheck (b : Code) :=
  imp (b.on .npOnly) (b.on .neither && b.on .both) && coherentCheck true b

theorem plain_spec (b : Code) : plainCheck b ↔ Plain b.decode := by
  rw [plainCheck,coherent_spec,Plain,and_iff_right b.normal]
  rfl

theorem atomic_spec (b : Code) : atomicCheck b ↔ Atomic b.decode := by
  rw [atomicCheck,Bool.and_eq_true,imp_spec,Bool.and_eq_true,coherent_spec,Atomic,
    and_iff_right b.normal]
  rfl

def demandCheck (all : Bool) (b : Code) (g h : Bool) : Bool :=
  imp g (everyScenario fun s => imp (b.on s) (s == .both)) &&
  imp h (everyScenario fun s => imp (b.on s)
    (everyMap all fun σ => !b.grants s .ordinary (σ .np)))

theorem demand_spec (all : Bool) (b : Code) (g h : Bool) :
    demandCheck all b g h ↔ Demanded (allowedMaps all) b.decode g h := by
  simp only [demandCheck,Bool.and_eq_true,imp_spec,scenarios,maps,beq_iff_eq,
    Bool.not_eq_true',Demanded,Code.decode,Code.grants,Bool.not_eq_true]

def guardCheck (b : Code) (g h : Bool) : Bool :=
  imp g (imp (!h) (imp (b.on .both) (everyLetter fun c => b.grants .both .ordinary c)))

theorem guard_spec (b : Code) (g h : Bool) :
    guardCheck b g h ↔ SafeUpper b.decode g h := by
  simp only [guardCheck,imp_spec,letters,Bool.not_eq_true',SafeUpper,Code.decode,Code.grants,Bool.not_eq_true]

def plainCodes := codes.filter plainCheck
def atomicCodes := codes.filter atomicCheck

theorem in_plain (b : Code) : b ∈ plainCodes ↔ Plain b.decode := by
  rw [plainCodes,List.mem_filter,and_iff_right (complete b),plain_spec]

theorem in_atomic (b : Code) : b ∈ atomicCodes ↔ Atomic b.decode := by
  rw [atomicCodes,List.mem_filter,and_iff_right (complete b),atomic_spec]

theorem plain_answers (b : Code) :
    b ∈ plainCodes ↔ arbitrary.{u} b.decode.accepts := by
  rw [in_plain,answers_iff]
  refine ⟨fun h => ⟨_,h,rfl⟩,?_⟩
  rintro ⟨x,hx,e⟩
  have k := plan_ext b.normal hx.1 (fun q => Iff.of_eq (congrFun e q))
  exact k.symm ▸ hx

theorem plain_complete (a : Answer) :
    arbitrary.{u} a ↔ ∃ b ∈ plainCodes, a = b.decode.accepts := by
  constructor
  · rintro ⟨L,S,hn,rfl⟩
    obtain ⟨b,e,_⟩ := encodable S
    exact ⟨b,(plain_answers.{u} b).mpr ⟨L,S,hn,e.symm⟩,e⟩
  · rintro ⟨b,h,rfl⟩
    exact (plain_answers b).mp h

def plainJoint (g h : Bool) := plainCodes.filter fun b => demandCheck false b g h
def atomicJoint (g h : Bool) := atomicCodes.filter fun b => demandCheck true b g h
def regularJoint (g h : Bool) := (atomicJoint g h).filter fun b => guardCheck b g h

theorem plain_joint (g h : Bool) (b : Code) :
    b ∈ plainJoint g h ↔ ∃ (L : Type u) (S : Language L),
      NonExplosive S ∧ Exact S b.decode g h := by
  rw [plain_exact,plainJoint,List.mem_filter,in_plain,demand_spec]
  rfl

theorem atomic_joint (g h : Bool) (b : Code) :
    b ∈ atomicJoint g h ↔ ∃ (L : Type u) (S : Language L),
      NonExplosive S ∧ Reindexes S ∧ Exact S b.decode g h := by
  rw [atomic_exact,atomicJoint,List.mem_filter,in_atomic,demand_spec]
  rfl

theorem regular_joint (g h : Bool) (b : Code) :
    b ∈ regularJoint g h ↔ ∃ (L : Type u) (S : Language L),
      NonExplosive S ∧ Reindexes S ∧ Regular S ∧ Exact S b.decode g h := by
  rw [atomic_regular_exact,regularJoint,atomicJoint,List.mem_filter,List.mem_filter,
    in_atomic,demand_spec,guard_spec,and_assoc]
  rfl

theorem unique_codes (g h : Bool) :
    plainCodes.Nodup ∧ atomicCodes.Nodup ∧ (plainJoint g h).Nodup ∧
    (atomicJoint g h).Nodup ∧ (regularJoint g h).Nodup := by
  have a : plainCodes.Nodup := code_nodup.sublist List.filter_sublist
  have b : atomicCodes.Nodup := code_nodup.sublist List.filter_sublist
  have c : (atomicJoint g h).Nodup := b.sublist List.filter_sublist
  exact ⟨a,b,a.sublist List.filter_sublist,c,c.sublist List.filter_sublist⟩

def breakdown (f : Bool → Bool → List Code) : List Nat :=
  [(f false false).length,(f true false).length,(f false true).length,(f true true).length]

end Audit.Arbitrary.Refinement
