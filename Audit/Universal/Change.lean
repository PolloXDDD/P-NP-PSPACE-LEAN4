import Audit.Universal.Run
import Audit.Reduction.Quantifiers

/-! Cambiar de oráculo en una simulación universal. Se distinguen el
mismo simulador, otro programa y la coincidencia de las clases. -/
namespace Audit.Universal
open Machine Compiler QBF Article Results Separation Reduction

variable {O R S : Oracle} {D : Program} {p : Poly}

theorem pack_injective {x y u v : Word} (h : pack x y = pack u v) :
    x = u ∧ y = v := by
  have ha := congrArg firstField h
  have hb := congrArg rest h
  rw [first_pack,first_pack] at ha
  rw [rest_pack,rest_pack] at hb
  exact ⟨ha,hb⟩

theorem config_injective {a b : Config} (h : bits a = bits b) : a = b := by
  rcases a with ⟨i,x,y,o⟩
  rcases b with ⟨j,z,w,u⟩
  change pack (bits i) (pack x (pack y (pack [o.isSome] [o.getD false]))) =
    pack (bits j) (pack z (pack w (pack [u.isSome] [u.getD false]))) at h
  obtain ⟨hi,h⟩ := pack_injective h
  have he : i = j := (width_nat i).symm.trans ((congrArg List.length hi).trans (width_nat j))
  obtain ⟨hx,hx'⟩ := pack_injective h
  obtain ⟨hy,hy'⟩ := pack_injective hx'
  obtain ⟨h1,h2⟩ := pack_injective hy'
  have ho : o = u := by cases o <;> cases u <;> simp_all
  rw [he,hx,hy,ho]

/-- El código binario termina con el resultado, o cero si no hay salida. -/
def resultBit (w : Word) : Bool :=
  (rest (rest (rest (rest w)))).headD false

theorem result_config (c : Config) : resultBit (bits c) = c.out.getD false := by
  change resultBit (pack (bits c.pc) (pack c.x (pack c.y
    (pack [c.out.isSome] [c.out.getD false])))) = _
  rw [resultBit,rest_pack,rest_pack,rest_pack,rest_pack]
  rfl

theorem can_resultBit (R : Oracle) : Can .time R resultBit := by
  obtain ⟨c,b,h⟩ := lift can_rest
  have ht : Can .time R rest := ⟨c,b,h R⟩
  exact (ht.comp (ht.comp (ht.comp ht))).head

theorem can_probe (R : Oracle) :
    Can .time R (fun w => input [.reply] w zeros 1) :=
  can_bits.comp (((can_const ([.reply] : Program)).pair
    (can_id.pair (can_const (pathPrefix zeros 1)))).pair (can_const 1))

/-- Una máquina y un reloj fijos, con una misma fuente de respuestas,
no pueden simular dos mundos distintos. Basta interrogar con [.reply]. -/
theorem Simulates.unique (h : Simulates D p R O) (g : Simulates D p R S) : O = S := by
  funext x
  have he := (h [.reply] x zeros 1).2.symm.trans (g [.reply] x zeros 1).2
  exact Option.some.inj (congrArg Config.out (config_injective he))

theorem Simulates.needs (h : Simulates D p R O) : PWith R (language O) := by
  have hu : Can .time R (fun z => (det D R z (p.eval z.length)).x) :=
    ((can_det can_query D).comp (can_id.pair (can_length.evalPoly p))).x
  apply ((can_resultBit R).comp (hu.comp (can_probe R))).time_decides
  intro x
  have he := (h [.reply] x zeros 1).2
  rw [he,result_config]
  exact Iff.rfl

/-- Se permite recompilar. La máquina resultante es común a todos los
programas simulados, las entradas, las ramas y los instantes. -/
theorem Simulates.change (h : Simulates D p R O) (hs : PWith S (language R)) :
    ∃ N q, Simulates N q S O := by
  have hf : Can .time S (fun z => (det D R z (p.eval z.length)).x) :=
    ((can_det (can_oracle_of_time hs) D).comp (can_id.pair (can_length.evalPoly p))).x
  obtain ⟨c,b,hb⟩ := hf
  obtain ⟨N,q,hn⟩ := realize c b
  refine ⟨N,q,fun M x r t => ?_⟩
  let u := input M x r t
  obtain ⟨hh,he⟩ := hn S u _ (hb u)
  exact ⟨hh,he.trans (h M x r t).2⟩

theorem simulator_iff (O R : Oracle) :
    (∃ D p, Simulates D p R O) ↔ PWith R (language O) := by
  constructor
  · rintro ⟨D,p,h⟩
    exact h.needs
  · intro h
    obtain ⟨_,_,hd⟩ := universal_simulator
    exact (hd O).change h

theorem Simulates.erase (h : Simulates D p empty O) (R : Oracle) :
    Simulates (D.map withoutQueries) p R O := by
  intro M x r t
  simpa only [det,run_withoutQueries] using h M x r t

theorem query_free_iff (O : Oracle) :
    (∃ D p, noOracle D ∧ Simulates D p empty O) ↔ P (language O) := by
  constructor
  · rintro ⟨_,_,_,h⟩
    exact h.needs
  · intro h
    obtain ⟨D,p,hd⟩ := (simulator_iff O empty).mpr h
    exact ⟨_,p,withoutQueries_pure D,hd.erase empty⟩

theorem simulator_A_iff :
    (∃ D p, noOracle D ∧ Simulates D p empty A) ↔ ordinaryConclusion := by
  rw [query_free_iff,oracle_language,ordinary_iff_tqbf]

theorem fixed_simulator_iff (h : ∀ T, Simulates D p T T) (O R : Oracle) :
    Simulates D p R O ↔ O = R :=
  ⟨fun hs => hs.unique (h R),by rintro rfl; exact h O⟩

/-- La codificación y la simulación uniformes coexisten con dos
resultados opuestos. No se atribuyen axiomas externos a las máquinas. -/
theorem shared_simulation_opposite_classes :
    Function.Injective code ∧ Function.Surjective enumerate ∧
    (∃ D p, ∀ T, Simulates D p T T) ∧
    (∀ D p, (∀ T, Simulates D p T T) → ¬ Simulates D p empty A) ∧
    PWith A = NPWith A ∧ PWith B ≠ NPWith B :=
  ⟨code_injective,all_plans,universal_simulator,
   fun _ _ h hf => A_nonempty ((fixed_simulator_iff h A empty).mp hf),relativized_barrier⟩

end Audit.Universal
