import Audit.Modal.Systems

/-!
Un ejemplo de familia modal que combina testimonios. El parámetro g asigna
una fuente de información a cada nombre. Los puntos se mantienen distintos.
En un punto nombrado, el soporte de cada signo se recoge por separado de
todos los informes de la misma fuente. Los demás puntos conservan sus datos.
La construcción actúa sobre cualquier vocabulario.
-/
namespace Audit.Modal.Pool

variable {W α : Type}

abbrev Grouping := World → World
def all : Grouping := fun _ => .ordinary
def left : Grouping
  | .ordinary | .A => .A
  | .B => .B

def Distinct (F : Frame W) : Prop := ∀ i j, F.name i = F.name j → i = j

def Source (F : Frame W) (g : Grouping) (w u : W) : Prop :=
  w = u ∨ ∃ i j, w = F.name i ∧ u = F.name j ∧ g i = g j

def collect (F : Frame W) (g : Grouping) (v : Valuation W α) : Valuation W α :=
  fun w a => ⟨∃ u, Source F g w u ∧ (v u a).pos, ∃ u, Source F g w u ∧ (v u a).neg⟩

def generated (g : Grouping) : Family α := fun M =>
  Universal M.toFrame ∧ Distinct M.toFrame ∧ ∃ v, M.val = collect M.toFrame g v

def consequence (g : Grouping) : Relation α := Consequence (generated g)

variable {F : Frame W} {M : Model W α} {g : Grouping} {i j : World}

theorem source_at (hd : Distinct F) (g : Grouping) (i : World) (u : W) :
    Source F g (F.name i) u ↔ ∃ k, u = F.name k ∧ g i = g k := by
  constructor
  · rintro (h | ⟨a,b,ha,hb,hg⟩)
    · exact ⟨i,h.symm,rfl⟩
    · exact ⟨b,hb,(congrArg g (hd i a ha)).trans hg⟩
  · rintro ⟨k,hu,hk⟩
    exact Or.inr ⟨i,k,rfl,hu,hk⟩

theorem same_sources (hd : Distinct F) (hg : g i = g j) :
    Source F g (F.name i) = Source F g (F.name j) := by
  funext u
  apply propext
  rw [source_at hd,source_at hd,hg]

theorem collect_eq (hd : Distinct F) (v : Valuation W α) (hg : g i = g j) (a : α) :
    collect F g v (F.name i) a = collect F g v (F.name j) a := by
  unfold collect
  rw [same_sources hd hg]

theorem collect_fixed (F : Frame W) (v : Valuation W α)
    (h : ∀ i j, g i = g j → ∀ a, v (F.name i) a = v (F.name j) a) :
    v = collect F g v := by
  funext w a
  have he (u : W) (hu : Source F g w u) : v w a = v u a := by
    rcases hu with rfl | ⟨i,j,rfl,rfl,hg⟩
    · rfl
    · exact h _ _ hg _
  apply Value.ext
  · exact ⟨fun hp => ⟨w,Or.inl rfl,hp⟩,fun ⟨u,hu,hp⟩ => (he u hu).symm ▸ hp⟩
  · exact ⟨fun hn => ⟨w,Or.inl rfl,hn⟩,fun ⟨u,hu,hn⟩ => (he u hu).symm ▸ hn⟩

theorem generated_iff (hu : Universal M.toFrame) (hd : Distinct M.toFrame) :
    generated g M ↔ ∀ i j, g i = g j → ∀ a, M.val (M.name i) a = M.val (M.name j) a := by
  constructor
  · rintro ⟨_,_,v,hv⟩ i j hg a
    rw [hv]
    exact collect_eq hd v hg a
  · exact fun h => ⟨hu,hd,M.val,collect_fixed _ _ h⟩

/-- Lema para todos los conectivos. El resultado se deduce de la semántica
de los soportes y de la accesibilidad universal del marco. -/
theorem same_eval (hM : generated g M) (hg : g i = g j) (p : Formula α) :
    eval M (M.name i) p = eval M (M.name j) p := by
  have hr : M.rel (M.name i) = M.rel (M.name j) := by
    funext w
    exact propext ⟨fun _ => hM.1 _ _,fun _ => hM.1 _ _⟩
  induction p with
  | atom a => exact (generated_iff hM.1 hM.2.1).mp hM i j hg a
  | neg p ih => rw [eval,eval,ih]
  | conj p q ih ik | disj p q ih ik => rw [eval,eval,ih,ik]
  | box | dia => rw [eval,eval,hr]
  | atW => rfl

theorem stable (g : Grouping) : Stable (generated (α := α) g) := by
  intro U N hN σ
  apply (generated_iff (M := revalue N σ) hN.1 hN.2.1).mpr
  exact fun _ _ hg a => same_eval hN hg (σ a)

theorem transfer (hg : g i = g j) (p : Formula α) :
    consequence g [.atW i p] (.atW j p) := by
  intro U N hN w hm
  apply (holds_at ..).mpr
  unfold Holds
  rw [← same_eval hN hg p]
  exact hm _ (.head _)

theorem transfer_in {Γ : List (Formula α)} {p : Formula α} (hg : g i = g j)
    (h : .atW i p ∈ Γ) : consequence g Γ (.atW j p) :=
  (semantic_tarski _).weakening (by simpa using h) (transfer hg p)

end Audit.Modal.Pool
