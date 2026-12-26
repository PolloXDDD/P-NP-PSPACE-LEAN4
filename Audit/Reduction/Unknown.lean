import Audit.Reduction.Calculi
import Audit.Arbitrary

/-!
Cuantificación sobre sistemas desconocidos para la transferencia desde B.
Una mera objeción no da una desigualdad. Se separa la lectura que
certifica las objeciones mediante una condición semántica independiente.
-/
namespace Audit.Reduction.Unknown
open Machine Argument Modal Existence Article Results

def right : Pool.Grouping
  | .A => .A
  | .ordinary | .B => .B

theorem from_B : Pool.consequence right premises (separation .ordinary .np) := by
  intro W M h w hm
  change (eval M (M.name .ordinary) (.atom Comparison.np)).neg
  rw [Pool.same_eval (i := .ordinary) (j := .B) h rfl]
  exact hm _ (.tail _ (.tail _ (.head _)))

theorem right_iff : Faithful (Pool.consequence right) ↔ P ≠ NP := by
  constructor
  · exact fun h => h from_B empty (all_premises _)
  · intro h
    have hn (c : Comparison) : ¬ comparisonAt empty c := by
      cases c
      · exact h
      · exact fun he => h (Compiler.ordinary_iff_space.mpr he).1
    have he (c) : comparisonAt Separation.B c ↔ comparisonAt empty c :=
      iff_of_false (negative_B c) (hn c)
    apply (faithful_pool_iff _).mpr
    intro i j hij c
    cases i <;> cases j <;> first | exact Iff.rfl | exact he c | exact (he c).symm |
      (simp [right] at hij)

theorem modal_iff :
    (∃ R : Logic, System R ∧ DistinguishesPossibility R ∧ Faithful R ∧
      R premises (separation .ordinary .np)) ↔ P ≠ NP :=
  ⟨fun ⟨_,_,_,h,hd⟩ => h hd empty (all_premises _),
    fun h => ⟨_,Pool.is_system right .np,Pool.genuinely_modal _ .np,right_iff.mpr h,from_B⟩⟩

universe u

variable {L : Type u} (S : Arbitrary.Language L)

def objection : L := S.neg (S.eqAt .ordinary .np)

/-- Se exigen solamente las dos direcciones relevantes para interpretar
la objeción de salida. Reading ya garantiza la de la desigualdad al signo. -/
def Certifies (d : L → Prop) : Prop :=
  ∀ i c, d (S.neg (S.eqAt i c)) → ¬ comparisonAt (oracle i) c

def ExistsNegative : Prop :=
  ∃ (L : Type u) (S : Arbitrary.Language L) (d : L → Prop),
    Arbitrary.NonExplosive S ∧ Arbitrary.Reading S d ∧ Certifies S d ∧
    S.derives (Arbitrary.context S) (objection S)

theorem unknown_negative_iff : ExistsNegative.{u} ↔ P ≠ NP := by
  constructor
  · rintro ⟨_,_,_,_,h,hs,hd⟩
    exact hs .ordinary .np (h.correct hd (Arbitrary.designated_context h))
  · intro h
    obtain ⟨R,hs,_,hf,hd⟩ := modal_iff.mpr h
    exact ⟨_,Arbitrary.instanceOf R,_,Arbitrary.instance_nonexplosive hs.nonexplosive,
      Arbitrary.instance_reading hf,fun _ _ hn => hn,hd⟩

theorem unknown_bare :
    ∃ (L : Type u) (S : Arbitrary.Language L), Arbitrary.NonExplosive S ∧
      S.derives (Arbitrary.context S) (Arbitrary.result S) ∧
      S.derives (Arbitrary.context S) (objection S) := by
  obtain ⟨hs,_,_,_,hp,hn,_⟩ := Inbox.audit
  rw [← Inbox.calculus_eq] at hs hp hn
  exact ⟨_,Arbitrary.instanceOf Inbox.Derives,Arbitrary.instance_nonexplosive hs.nonexplosive,hp,hn⟩

/-- Aunque se permitiese elegir sistemas, lenguajes y designaciones
diferentes para cada resultado, la corrección de los dos sería incompatible. -/
theorem no_pair : ¬ (Arbitrary.ExistsFaithful.{u} ∧ ExistsNegative.{u}) :=
  fun h => unknown_negative_iff.mp h.2 (Arbitrary.unknown_iff.mp h.1).1

end Audit.Reduction.Unknown
