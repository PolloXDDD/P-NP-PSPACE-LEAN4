import Audit.Arbitrary.Refinement.Panel

/-!
# The exact testing cost with all letter maps

Regularity changes the joint classification. When only the policy answers
are requested, every one of the 34 maps has a regular witness deriving
neither output. The same lower bounds apply to this smaller witness class.
-/
namespace Audit.Arbitrary.Refinement
open Probes

universe u

def letterClass (a : Answer) : Prop :=
  ∃ (L : Type u) (S : Language L), NonExplosive S ∧ Reindexes S ∧ a = ask S

def letterQuiet (a : Answer) : Prop :=
  ∃ (L : Type u) (S : Language L), NonExplosive S ∧ Reindexes S ∧ Regular S ∧
    Requests.Outputs S False False ∧ a = ask S

theorem letter_sub {a : Answer} (h : letterQuiet.{u} a) : letterClass.{u} a := by
  obtain ⟨L,S,hn,hr,_,_,e⟩ := h
  exact ⟨L,S,hn,hr,e⟩

theorem letter_codes (a : Answer) :
    letterClass.{u} a → ResponseIn atomicCodes a := by
  rintro ⟨L,S,_,hr,rfl⟩
  refine ⟨encode (plan S),(in_atomic _).mpr ?_,?_⟩
  · rw [decode_encode (normal S)]
    exact atomic_plan hr
  · rw [decode_encode (normal S),plan_spec]

theorem letter_all : Within atomicCodes letterQuiet.{u} := by
  intro b hb
  have h : Atomic b.decode := (in_atomic b).mp hb
  obtain ⟨L,S,hn,hr,hreg,e,ho⟩ := (atomic_regular_exact.{u} b.decode False False).mpr
    ⟨h,⟨False.elim,False.elim⟩,fun k => k.elim⟩
  exact ⟨L,S,hn,hr,hreg,ho,by rw [plan_spec,e]⟩

theorem letter_quiet_iff (a : Answer) :
    letterQuiet.{u} a ↔ letterClass.{u} a := by
  refine ⟨letter_sub,fun h => ?_⟩
  obtain ⟨b,hb,rfl⟩ := letter_codes _ h
  exact letter_all b hb

def nine : List Question :=
  [(.neither,noneMask),(.neither,firstA),
   (.npOnly,noneMask),(.npOnly,firstA),(.npOnly,secondA),(.npOnly,firstOrdinary),
   (.both,noneMask),(.both,firstA),(.both,firstOrdinary)]

def ninePairs : List Pair :=
  let l := some (false,false)
  let l' := some (true,true)
  let m := some (false,false,false)
  let ma := some (true,false,true)
  let mb := some (false,true,false)
  let mp := some (false,false,true)
  let h := some (false,false,false,false)
  let ha := some (true,true,false,false)
  let hp := some (false,false,true,true)
  let h' := some (true,true,true,true)
  [(⟨none,none,h'⟩,⟨l,none,h'⟩),(⟨l,ma,h'⟩,⟨l',ma,h'⟩),
   (⟨l',none,h'⟩,⟨l',m,h'⟩),(⟨l',m,h'⟩,⟨l',mp,h'⟩),
   (⟨l',mp,h'⟩,⟨l',ma,h'⟩),(⟨l',m,h'⟩,⟨l',mb,h'⟩),
   (⟨l',none,none⟩,⟨l',none,h⟩),(⟨l',none,h⟩,⟨l',none,ha⟩),
   (⟨l',mb,h⟩,⟨l',mb,hp⟩)]

set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
theorem letter_certificate :
    Separates atomicCodes nine ∧ Packing atomicCodes ninePairs ∧
      ninePairs.Nodup ∧ succeeds basic 6 atomicCodes := by decide +kernel

theorem letter_fixed :
    Determines letterClass.{u} (nine.map asQuery) ∧ (nine.map asQuery).length = 9 ∧
    ∀ qs, Determines letterQuiet.{u} qs → 9 ≤ qs.length :=
  ⟨fixed_upper letter_certificate.1 letter_codes,rfl,
   fun _ h => fixed_lower letter_certificate.2.1 letter_certificate.2.2.1 letter_all h⟩

theorem letter_adaptive (n : Nat) :
    (Identifies n letterClass.{u} ↔ 6 ≤ n) ∧
    (Identifies n letterQuiet.{u} ↔ 6 ≤ n) := by
  have h : Identifies n letterClass.{u} → Identifies n letterQuiet.{u} :=
    fun t => t.restrict fun _ => letter_sub
  have lo (t : Identifies n letterQuiet.{u}) : 6 ≤ n := by
    apply Classical.byContradiction
    intro k
    have e := adaptive_size (unique_codes false false).2.1 letter_all (t.pad (m := 5) (by omega))
    rw [policy_counts.2] at e
    exact (by decide : ¬ 34 ≤ 2^5) e
  have hi : Identifies 6 letterClass.{u} :=
    adaptive_upper letter_certificate.2.2.2 letter_codes
  exact ⟨⟨fun t => lo (h t),hi.pad⟩,⟨lo,fun k => h (hi.pad k)⟩⟩

end Audit.Arbitrary.Refinement
