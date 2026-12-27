import Audit.Arbitrary.Refinement.ModalModels

/-!
# Which response maps survive arbitrary modal substitutions?

The necessity argument uses only three further implications after the
letter tests. To prove sufficiency, we check the information-order
criterion for every surviving code. All Boolean functions are linked to
the mathematical predicates by theorems before the finite computation.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence Probes

universe u

def someName (f : World → Bool) : Bool := f .A || f .B || f .ordinary
def someLetter (f : Comparison → Bool) : Bool := f .np || f .space

theorem some_name (f : World → Bool) :
    someName f ↔ ∃ i, f i := by
  simp only [someName,Bool.or_eq_true]
  constructor
  · rintro ((h | h) | h)
    · exact ⟨.A,h⟩
    · exact ⟨.B,h⟩
    · exact ⟨.ordinary,h⟩
  · rintro ⟨i,h⟩
    cases i
    · exact .inr h
    · exact .inl (.inl h)
    · exact .inl (.inr h)

theorem some_letter (f : Comparison → Bool) :
    someLetter f ↔ ∃ c, f c := by
  simp only [someLetter,Bool.or_eq_true]
  constructor
  · rintro (h | h)
    · exact ⟨.np,h⟩
    · exact ⟨.space,h⟩
  · rintro ⟨i,h⟩
    cases i
    · exact .inl h
    · exact .inr h

theorem minus (a : Bool) : (!a) ↔ ¬ (a = true) := by cases a <;> decide

theorem matches_bit (a b : Bool) : (a == b) ↔ (a = true ↔ b = true) :=
  beq_iff_eq.trans Bool.eq_iff_iff

def tableBit (s : Scenario) : World → Comparison → Bool
  | .ordinary, c => entry s c
  | .A, _ => true
  | .B, _ => false

theorem table_bit (s : Scenario) (i : World) (c : Comparison) :
    tableBit s i c ↔ s.table i c := by
  cases i
  · exact entry_spec s c
  · exact iff_true_intro rfl
  · exact iff_false_intro Bool.false_ne_true

def cleanBit (b : Code) (s : Scenario) : Bool :=
  everyName fun i => everyLetter fun c => imp (tableBit s i c) (b.grants s i c)

def edgeBit (b : Code) (s : Scenario) (i j : World) : Bool :=
  everyLetter fun c => imp (tableBit s i c) (tableBit s j c) &&
    imp (b.grants s j c) (b.grants s i c)

def candidateBit (b : Code) (s t : Scenario) : Bool :=
  b.on s && imp (cleanBit b s) (everyName fun i => everyName fun j =>
    imp (edgeBit b s i j) (everyLetter fun c => imp (tableBit t i c) (tableBit t j c)))

def forcedBit (b : Code) (t : Scenario) (i : World) (c : Comparison) (p : Bool) : Bool :=
  everyScenario fun s => imp (candidateBit b s t)
    (someName fun j => edgeBit b s j i && (tableBit t j c == p))

def adequateCheck (b : Code) : Bool :=
  everyScenario fun t =>
    imp (!(b.on t)) (someName fun i => someLetter fun c =>
      !tableBit t i c && forcedBit b t i c true) &&
    imp (b.on t) (everyName fun i => everyLetter fun c =>
      imp (!(b.grants t i c)) (forcedBit b t i c false))

theorem clean_spec (b : Code) (s : Scenario) : cleanBit b s ↔ Clean b.decode s := by
  simp only [cleanBit,names,letters,imp_spec,table_bit]
  rfl

theorem edge_spec (b : Code) (s : Scenario) (i j : World) :
    edgeBit b s i j ↔ arrow b.decode s i j := by
  simp only [edgeBit,letters,Bool.and_eq_true,imp_spec,table_bit]
  rfl

theorem candidate_spec (b : Code) (s t : Scenario) :
    candidateBit b s t ↔ Candidate b.decode s t := by
  simp only [candidateBit,Bool.and_eq_true,imp_spec,clean_spec,names,letters,edge_spec,table_bit]
  rfl

theorem forced_spec (b : Code) (t : Scenario) (i : World) (c : Comparison) (p : Bool) :
    forcedBit b t i c p ↔ Forced b.decode t i c p := by
  simp only [forcedBit,scenarios,imp_spec,candidate_spec,some_name,Bool.and_eq_true,edge_spec,
    matches_bit,table_bit]
  rfl

theorem adequate_spec (b : Code) : adequateCheck b ↔ Adequate b.decode := by
  simp only [adequateCheck,scenarios,Bool.and_eq_true,imp_spec,some_name,some_letter,
    minus,table_bit,forced_spec,names,letters]
  rfl

def extraCheck (b : Code) : Bool :=
  imp (b.on .neither) (imp (b.on .both)
    (imp (!b.grants .neither .A .np) (imp (!b.grants .both .A .np) (b.on .npOnly)))) &&
  (imp (b.grants .both .ordinary .np)
    (imp (!b.grants .both .A .np) (b.grants .npOnly .ordinary .np)) &&
   imp (b.grants .npOnly .A .space) (b.grants .npOnly .A .np))

def modalCodes := atomicCodes.filter extraCheck

theorem in_modal (b : Code) : b ∈ modalCodes ↔ ModalPlan b.decode := by
  rw [modalCodes,List.mem_filter,in_atomic]
  simp only [extraCheck,Bool.and_eq_true,imp_spec,minus]
  rfl

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem modal_certificate :
    modalCodes.length = 23 ∧ modalCodes.all adequateCheck := by decide +kernel

theorem modal_adequate {x : Plan} (h : ModalPlan x) : Adequate x := by
  have hx := decode_encode h.1.1
  have hm := (in_modal (encode x)).mpr (by rw [hx]; exact h)
  have he := (adequate_spec _).mp (List.all_eq_true.mp modal_certificate.2 _ hm)
  exact hx ▸ he

theorem modal_exact (x : Plan) :
    (∃ R : Logic, System R ∧ DistinguishesPossibility R ∧ plan (instanceOf.{u} R) = x) ↔
      ModalPlan x := by
  constructor
  · rintro ⟨R,h,_,rfl⟩
    exact modal_necessary h
  · intro h
    exact ⟨_,(logic_system x).1,(logic_system x).2,model_plan h.1.1 (modal_adequate h)⟩

theorem modal_membership (b : Code) :
    b ∈ modalCodes ↔ ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧
      ask (instanceOf.{u} R) = b.decode.accepts := by
  rw [in_modal,← modal_exact.{u}]
  apply exists_congr
  intro R
  simp only [plan_eq_iff b.normal,funext_iff,eq_iff_iff]

theorem modal_distinct : modalCodes.Nodup :=
  (unique_codes false false).2.1.sublist List.filter_sublist

/-- Each extra restriction excludes a letter-reindexable response map
which passes the other two restrictions. -/
theorem independent :
    (∃ b : Code, Atomic b.decode ∧ ¬ Interpolates b.decode ∧ Splits b.decode ∧ Joins b.decode) ∧
    (∃ b : Code, Atomic b.decode ∧ Interpolates b.decode ∧ ¬ Splits b.decode ∧ Joins b.decode) ∧
    (∃ b : Code, Atomic b.decode ∧ Interpolates b.decode ∧ Splits b.decode ∧ ¬ Joins b.decode) := by
  refine ⟨⟨⟨some (false,false),none,some (false,false,false,false)⟩,
      (atomic_spec _).mp (by decide +kernel),?_⟩,
    ⟨⟨none,none,some (false,false,true,true)⟩,
      (atomic_spec _).mp (by decide +kernel),?_⟩,
    ⟨⟨some (true,true),some (false,true,true),some (true,true,true,true)⟩,
      (atomic_spec _).mp (by decide +kernel),?_⟩⟩
  all_goals simp [Interpolates,Splits,Joins,Code.decode,Code.on,Code.bits,atEntry]

end Audit.Arbitrary.Refinement
