import Audit.Arbitrary.Refinement.PolicyMap

/-!
# Realizing every policy response with the requested derivations

The construction has a row for every admissible scenario, a full row for
nonexplosion and optional control rows. Control rows can rule out either
output. After identifying the letters a control row can itself cover the
six facts of a scenario. This is where regularity becomes relevant.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence Probes

universe u
variable {D : Renamings} {x : Plan} {G H extra : Prop} {s t : Scenario}
  {σ : Comparison → Comparison} {X : Row} {L : Type u} {S : Language L}

def Shape (D : Renamings) (x : Plan) : Prop :=
  x.Normal ∧ (∀ σ, D σ → σ ≠ id → Endpoints x.live) ∧ Coherent D x

def Demanded (D : Renamings) (x : Plan) (G H : Prop) : Prop :=
  (G → ∀ s, x.live s → s = .both) ∧
  (H → ∀ s, x.live s → ∀ σ, D σ → ¬ x.allows s .ordinary (σ .np))

def SafeUpper (x : Plan) (G H : Prop) : Prop :=
  G → ¬ H → x.live .both → ∀ c, x.allows .both .ordinary c

def Guard (D : Renamings) (x : Plan) (G H : Prop) : Prop :=
  ∀ σ, D σ → (∀ c, σ c = .np) → SafeUpper x G H

theorem plain_shape (h : Plain x) : Shape onlyId x :=
  ⟨h.1,fun _ e ne => (ne e).elim,h.2⟩

theorem atomic_shape (h : Atomic x) : Shape allMaps x :=
  ⟨h.1,fun _ _ _ => h.2.1,h.2.2⟩

theorem plain_guard (x : Plan) (G H : Prop) : Guard onlyId x G H := by
  rintro _ (rfl : _ = id) h
  cases h .space

theorem demanded (hm : Maps S D) (hd : Requests.Demands S G H) :
    Demanded D (plan S) G H := by
  constructor
  · intro g s hs
    have h := (Requests.needed (scenario_opposed _) hs hd).1 g .space
    cases s <;> first | rfl | cases h
  · intro h s hs σ hσ ha
    obtain ⟨d,hcl,hx⟩ := change_record hm hσ hs
    have hg : ∀ p ∈ context S, d p := by
      intro p hp
      simp only [context,List.mem_cons,List.not_mem_nil,or_false] at hp
      rcases hp with rfl | rfl | rfl
      · exact (hx (.pos .A .space)).mpr trivial
      · exact (hx (.pos .A .np)).mpr trivial
      · exact (hx (.neg .B .np)).mpr (fun e => (normal S _ _ _ e).2)
    exact (hx (.neg .ordinary .np)).mp (hcl.2 (hd.2 h) hg) ha

/-- B opposes just the first letter before reindexing. The ordinary
entries answer exactly as requested, including gaps when neither follows. -/
def checkRow (G H : Prop) (σ : Comparison → Comparison) : Row :=
  row (fun i c => i ≠ .ordinary ∨ G ∨ (H ∧ σ c = .np))
    (fun i c => match i with
      | .ordinary => H
      | .A => True
      | .B => σ c = .np)

def rows (D : Renamings) (x : Plan) (G H extra : Prop) (X : Row) : Prop :=
  X = (fun _ => True) ∨
    (extra ∧ ∃ σ, D σ ∧ X = checkRow G H σ) ∨
    ∃ s σ, D σ ∧ x.live s ∧ X = x.record s σ

theorem modal_rows (D : Renamings) (x : Plan) (G H extra : Prop) :
    Paraconsistent (canonical (rows D x G H extra)) ∧
    DistinguishesPossibility (canonical (rows D x G H extra)) := by
  apply modal_of_test
  left
  change signs (display (fun _ => True)) = _
  exact signs_display _

theorem rows_substitution (x : Plan) (G H extra : Prop) :
    AtomSubstitution (canonical (rows allMaps x G H extra)) := by
  intro σ Γ p h V M hm w hg
  let τ : Comparison → Statement := fun c => .atom (σ c)
  have he : signs (revalue M τ) = changeLetters σ (signs M) := by
    funext a
    cases a <;> rfl
  have hr : rows allMaps x G H extra (signs (revalue M τ)) := by
    rw [he]
    change rows allMaps x G H extra (signs M) at hm
    rcases hm with k | ⟨e,f,_,k⟩ | ⟨s,f,_,hs,k⟩
    · left
      rw [k]
      funext a
      cases a <;> rfl
    · refine .inr (.inl ⟨e,f ∘ σ,trivial,?_⟩)
      rw [k]
      funext a
      cases a <;> rfl
    · refine .inr (.inr ⟨s,f ∘ σ,trivial,hs,?_⟩)
      rw [k]
      funext a
      cases a <;> rfl
  unfold Holds
  rw [eval_subst]
  exact h (revalue M τ) hr w ((models_subst ..).mp hg)

theorem rows_demand (hd : Demanded D x G H) :
    Requests.Demands (instanceOf.{u} (canonical (rows D x G H extra))) G H := by
  constructor
  · intro g V M hm w _
    change rows D x G H extra (signs M) at hm
    have h (c : Comparison) : signs M (.pos .ordinary c) := by
      rcases hm with e | ⟨_,σ,_,e⟩ | ⟨s,σ,_,hs,e⟩
      · rw [e]; trivial
      · rw [e]; exact Or.inr (Or.inl g)
      · rw [e,hd.1 g s hs]; trivial
    exact ⟨h .np,h .space⟩
  · intro h V M hm w _
    change rows D x G H extra (signs M) at hm
    change signs M (.neg .ordinary .np)
    rcases hm with e | ⟨_,σ,_,e⟩ | ⟨s,σ,hσ,hs,e⟩
    · rw [e]; trivial
    · rw [e]; exact h
    · rw [e]; exact hd.2 h s hs σ hσ

theorem rows_outputs (hi : D id) (hd : Demanded D x G H) :
    Requests.Outputs (instanceOf.{u} (canonical (rows D x G H True))) G H := by
  let M := display (checkRow G H id)
  have hm : namedModels (rows D x G H True) M := by
    change rows D x G H True (signs (display _))
    rw [signs_display]
    exact .inr (.inl ⟨trivial,id,hi,rfl⟩)
  have hg : Models M none premises :=
    (models_cons ..).mpr ⟨.inl (by decide : World.A ≠ .ordinary),
      (models_cons ..).mpr ⟨.inl (by decide : World.A ≠ .ordinary),
        (models_cons ..).mpr ⟨rfl,models_nil _ _⟩⟩⟩
  refine ⟨⟨?_,(rows_demand hd).1⟩,⟨fun k => k M hm none hg,(rows_demand hd).2⟩⟩
  intro k
  have hh : World.ordinary ≠ .ordinary ∨ G ∨ (H ∧ Comparison.space = .np) :=
    (k M hm none hg).2
  exact (hh.resolve_left (fun e => e rfl)).resolve_right (fun h => by cases h.2)

/-- The missing boundary assertion isolates a live scenario. -/
theorem rows_live (hx : Shape D x)
    (ha : Admits (instanceOf.{u} (canonical (rows D x G H extra))) t.table permissive) :
    x.live t := by
  obtain ⟨X,k,hg,hn⟩ := canonical_admits.mp ha (Outputs.separator t)
    (Outputs.separator_banned t _)
  rcases k with rfl | ⟨_,σ,_,rfl⟩ | ⟨s,σ,hσ,hs,rfl⟩
  · exact (hn trivial).elim
  · cases t
    · exact (hn (.inr (.inr ⟨hg (.neg .ordinary .np) id,hg (.neg .B .np) id⟩))).elim
    · exact (hn (.inr (.inr ⟨hg (.neg .ordinary .space) id,hg (.neg .B .space) id⟩))).elim
    · exact (hn (.inl (by decide))).elim
  · have hp := ((cover_iff hx.1).mp hg).1
    cases s with
    | neither =>
      cases t
      · exact hs
      · exact (hp .np trivial).elim
      · exact (hp .np trivial).elim
    | both =>
      cases t
      · exact (hn trivial).elim
      · exact (hn trivial).elim
      · exact hs
    | npOnly =>
      by_cases e : σ = id
      · subst σ
        cases t
        · exact (hn trivial).elim
        · exact hs
        · exact (hp .space trivial).elim
      · cases t
        · exact (hx.2.1 σ hσ e hs).1
        · exact hs
        · exact (hx.2.1 σ hσ e hs).2

theorem rows_safe (hx : Shape D x) (he : extra → Guard D x G H)
    (ht : x.live t) (hX : rows D x G H extra X) (hg : Covers t.table X)
    (i : World) (c : Comparison) (hn : ¬ X (.neg i c)) :
    x.allows t i c := by
  rcases hX with rfl | ⟨e,σ,hσ,rfl⟩ | ⟨s,σ,hσ,hs,rfl⟩
  · exact (hn trivial).elim
  · have hall (a : Comparison) : σ a = .np := hg (.neg .B a) id
    cases i with
    | A => exact (hn trivial).elim
    | B => exact (hn (hall c)).elim
    | ordinary =>
      have hh : ¬ H := hn
      have hp (a : Comparison) : t.ordinary a :=
        Classical.byContradiction fun h => hh (hg (.neg .ordinary a) h)
      have g : World.ordinary ≠ .ordinary ∨ G ∨ (H ∧ σ c = .np) :=
        hg (.pos .ordinary c) (hp c)
      have k : G := (g.resolve_left (fun h => h rfl)).resolve_right (fun z => hh z.1)
      have eq : t = .both := scenario_ext fun a => iff_true_intro (hp a)
      subst t
      exact he e σ hσ hall k hh ht c
  · exact hx.2.2 s t σ hσ hs ht hg i c (Classical.byContradiction hn)

theorem rows_plan (hi : D id) (hx : Shape D x) (he : extra → Guard D x G H) :
    plan (instanceOf.{u} (canonical (rows D x G H extra))) = x := by
  apply (plan_eq_iff hx.1).mpr
  rintro ⟨t,K⟩
  constructor
  · intro h
    have ht := rows_live hx (greatest_policy.mp h).1
    refine ⟨ht,?_⟩
    intro i c hp hk
    obtain ⟨X,hx',hg,hn⟩ := canonical_admits.mp h (.neg i c) ⟨hk,hp⟩
    exact rows_safe hx he ht hx' hg i c hn
  · rintro ⟨ht,ha⟩
    apply canonical_admits.mpr
    intro a k
    refine ⟨x.record t id,.inr (.inr ⟨t,id,hi,ht,rfl⟩),?_,?_⟩
    · exact (cover_iff hx.1).mpr ⟨fun _ => id,fun c h => (hx.1 t _ c h).2⟩
    · cases a with
      | pos i c => exact k
      | neg i c => exact fun hn => hn (ha i c k.2 k.1)

/-- If the system is regular, failure of the objection yields a closed
designation. Copy the first letter into both positions. When the positive
conclusion follows, this supplies the six upper requirements. -/
theorem safe_of_regular (hr : Reindexes S) (hs : Regular S)
    (ho : Requests.Outputs S G H) : SafeUpper (plan S) G H := by
  intro g hn ht c
  obtain ⟨f,hf,hneg,hcon,hmap⟩ := hr (fun _ => .np)
  let d := S.derives (context S)
  obtain ⟨hc,hg⟩ := hs (context S)
  have hd : Closed S (fun p => d (f p)) := by
    constructor
    · intro p q h
      rw [hcon] at h
      exact hc.1 _ _ h
    · intro Γ p h he
      apply hc.2 (hmap h)
      intro q hq
      obtain ⟨r,k,rfl⟩ := List.mem_map.mp hq
      exact he _ k
  apply forced hd ht
  · rintro (⟨i,a⟩ | ⟨i,a⟩) h
    · simp only [form,hf]
      cases i with
      | A => exact hg _ (.tail _ (.head _))
      | ordinary => exact (hc.1 _ _ (ho.1.mpr g)).1
      | B => exact h.elim
    · simp only [form,hneg,hf]
      cases i with
      | B => exact hg _ (.tail _ (.tail _ (.head _)))
      | ordinary | A => exact (h trivial).elim
  · simp only [form,hneg,hf]
    exact fun h => hn (ho.2.mp h)

def Exact (S : Language L) (x : Plan) (G H : Prop) : Prop :=
  plan S = x ∧ Requests.Outputs S G H

theorem plain_exact (x : Plan) (G H : Prop) :
    (∃ (L : Type u) (S : Language L), NonExplosive S ∧ Exact S x G H) ↔
      Plain x ∧ Demanded onlyId x G H := by
  constructor
  · rintro ⟨_,S,_,rfl,h⟩
    exact ⟨plain_plan _,demanded (identity_maps S) h.demands⟩
  · rintro ⟨hx,hd⟩
    exact ⟨_,_,instance_nonexplosive (modal_rows onlyId x G H True).1,
      rows_plan rfl (plain_shape hx) (fun _ => plain_guard _ _ _),rows_outputs rfl hd⟩

theorem atomic_regular_exact (x : Plan) (G H : Prop) :
    (∃ (L : Type u) (S : Language L), NonExplosive S ∧ Reindexes S ∧ Regular S ∧
      Exact S x G H) ↔ Atomic x ∧ Demanded allMaps x G H ∧ SafeUpper x G H := by
  constructor
  · rintro ⟨_,S,_,hr,hs,rfl,h⟩
    exact ⟨atomic_plan hr,demanded (all_maps hr) h.demands,safe_of_regular hr hs h⟩
  · rintro ⟨hx,hd,hg⟩
    exact ⟨_,_,instance_nonexplosive (modal_rows allMaps x G H True).1,
      instance_reindexes (rows_substitution _ _ _ _),canonical_regular _,
      rows_plan trivial (atomic_shape hx) (fun _ _ _ _ => hg),rows_outputs trivial hd⟩

/-- Every admissible response map already has a regular witness with
genuine possibility and neither article output. -/
theorem quiet_plain (hx : Plain x) : quietRegular.{u} x.accepts := by
  let C := rows onlyId x False False True
  obtain ⟨hp,hm⟩ := modal_rows onlyId x False False True
  have hd : Demanded onlyId x False False := ⟨False.elim,False.elim⟩
  have he : plan (instanceOf.{u} (canonical C)) = x :=
    rows_plan rfl (plain_shape hx) (fun _ => plain_guard _ _ _)
  exact ⟨canonical C,hp,hm,canonical_regular C,rows_outputs rfl hd,
    by rw [plan_spec,he]⟩

end Audit.Arbitrary.Refinement
