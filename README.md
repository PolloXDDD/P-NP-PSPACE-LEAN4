# P, NP and PSPACE in paraconsistent modal logic

A Lean 4 audit of *Proving P=NP=PSPACE Through Relativization in Paraconsistent Logic*.

**Can a genuinely modal, paraconsistent system derive the article’s conclusion?** Yes. In the report calculus, world 0 receives support for both equalities from A and an objection to P = NP from B. The calculus still cannot derive Pᴮ = NPᴮ. Lean checks the proof tree, the semantics and a countermodel to explosion.

**Does this settle the ordinary complexity classes?** The ordinary equalities and their negations remain open. Receiving a report at 0 records what some oracle supports. Establishing equality of ordinary classes requires a result about machines without oracle access.

[Main reduction](Audit/Reduction/Main.lean) · [Proof dependencies](docs/Dependencias.md) · [Typed proof tree](Audit/Reduction/Derivation.lean) · [Interactive proof explorer](docs/Prueba.html) · [Theorem statements](docs/enunciados.txt) · [Axiom report](docs/axiomas.txt)

## The proposed reduction to the empty oracle

Let $F(O)$ mean $P^O = NP^O$. Write $0$ for the empty language, so every oracle query at 0 returns false. Lean proves that programs using 0 can be [compiled into query-free programs](Audit/Classes.lean) with the same behavior on every branch. Therefore $F(0)$ means $P=NP$.

The argument proposes using a separating oracle B to infer $\neg F(0)$. The placement of the quantifier and the sign of the statement matter.

| Proposed principle | What Lean proves for these classes |
| --- | --- |
| $F(0) \iff \forall O,\ F(O)$ | Equivalent to $P\ne NP$. Contraposition from B works with this principle. |
| $\neg F(0) \iff \forall O,\ \neg F(O)$ | Equivalent to $P=NP$. A refutes the universal separation on the right. |
| $\forall O,\ (F(O) \iff F(0))$ | Refuted by the opposing results at A and B. |
| $\forall O,\ F(O)$ implies $F(0)$ | Valid by specialization. One successful oracle does not supply the universal premise. |

The [quantifier audit](Audit/Reduction/Quantifiers.lean) proves these results with the concrete witnesses and gives a two-point counterexample to the proposed general inference. The same analysis covers P versus PSPACE. The [simulation audit](Audit/Reduction/Method.lean) proves that the same coding, enumeration and universal simulation guarantees hold at both witnesses.

## The explicit modal proof

The article leaves the logic open. This audit constructs a bilateral Kripke semantics with independent positive and negative support. Negation exchanges the two. Lean’s own logic checks the proofs about this object language. The construction does not assume LP.

Write `p` for P = NP, `q` for P = PSPACE and `@i` for evaluation at world `i`. In a universal frame, a named witness establishes possibility. **Delivery** takes a possible report to world 0. The same rule applies to a negative report.

```text
 @A p  ──────────→  ◇p   ──delivery──→  @0 p  ┐
                                               ├─→  @0 p ∧ @0 q
 @A q  ──────────→  ◇q   ──delivery──→  @0 q  ┘

¬@B p  →  @B ¬p  →  ◇¬p  ──delivery──→  @0 ¬p  →  ¬@0 p
```

[`reports_with_sources`](Audit/Reduction/Main.lean) checks the derivation in a model built from the actual oracles. A retains positive support alone, B retains negative support alone, and 0 collects both. In B, `◇p` can hold while `p` fails. This is the sense in which the modality is genuine.

[`Inbox.optimal`](Audit/Reduction/Provenance.lean) proves that the joint tree needs at least three deliveries in the displayed fragment. The same file proves exactly which premises are necessary and sufficient in the full strengthened calculus. [`Sources.existential_iff`](Audit/Reduction/Sources.lean) identifies the principle behind the rule.

$$
\mathrm{Support}(0,\varphi)\iff
\exists v\,\mathrm{Support}(v,\varphi).
$$

### What changes when the logic says “there is no barrier”?

One possible formalization adds the object-language formula `¬(◇φ ∧ ◇¬φ)` for every φ. Two calculi validate this formula and give different answers. The choice of direction for transporting reports determines the result.

| Calculus, with all three premises | Both equalities at 0 | Objection to P = NP at 0 | Pᴮ = NPᴮ | Genuine modality |
| --- | --- | --- | --- | --- |
| Base, arbitrary frames | No | No | No | Yes |
| Outward propagation with the added formula | No | No | No | Yes |
| Incoming reports | Yes | Yes | No | Yes |
| Incoming reports with the added formula | Yes | Yes | No | Yes |
| Equal values at all worlds | Yes | Yes | Yes | No |

“No” in a derivability column means that Lean proves non-derivability. The strengthened incoming system also derives `¬@A p ∨ @B p` without deriving either disjunct separately. Thus the extra formula changes what the sources can say. [`Sources.reception_alone`](Audit/Reduction/Sources.lean) shows why the original reports suffice for the proof.

Download the [proof explorer](docs/Prueba.html) and open it locally to switch calculi or remove premises. It uses [40 rows exported by Lean](docs/calculos.tsv). [`Experiment.answer_spec`](Audit/Reduction/Experiment.lean) proves the answers for all 14 formulas. A separate [three-world explorer](docs/Explorador.html) evaluates 4,096 assignments. Both tools work offline.

### Does “equivalent” license the inference?

[Three readings](docs/Equivalencia.md) give different answers. A material biconditional can have support even when its antecedent has both signs and its consequent lacks support. If the source is already a premise, proving both directions as rules **in that context** is equivalent to proving the target. In the incoming report calculus, the reverse rule fails without the original context.

The [stronger identification calculus](Audit/Reduction/Identification.lean) allows A and 0 to be exchanged for every formula. It remains genuinely modal and still cannot derive Pᴮ = NPᴮ. This extra rule sends the objection at 0 back to A. Lean can therefore refute its soundness for the original oracle facts without deciding the ordinary problem. [`Equivalence.return_objection`](Audit/Reduction/Equivalence.lean) proves the underlying implication for any structural system satisfying the stated exchange condition.

## What Lean verifies about machines

All results here use the repository’s [finite two-stack machine model](Audit/Machine.lean). A program is a list of instructions. A query costs one step and the machine has to prepare the query word. Lean verifies the completeness of SAT for NP and TQBF for PSPACE under polynomial-time many-one reductions in this model.

| Result | Proof |
| --- | --- |
| For A = TQBF, Pᴬ = NPᴬ = PSPACEᴬ = PSPACE. The SAT program makes exactly one query and runs within `5(n+1)` steps. | [Relativized results](Audit/Verdict.lean), [query trace](Audit/Query.lean) |
| A staged diagonal construction gives B. The exact unary language $U_B=\{1^n\mid\exists x,\ \lvert x\rvert=n\land x\in B\}$ belongs to NPᴮ and lies outside Pᴮ. It also lies outside ordinary P. | [Construction](Audit/Separation/Diagonal.lean), [unary proof](Audit/Reduction/Unary.lean), [ordinary lower bound](Audit/Reduction/Witness.lean) |
| A uniform simulator has polynomial overhead in the encoded input, including the unary step count. The sharper time bound O(t log t) is outside the proof. | [Universal simulation](Audit/Universal/Run.lean), [change of oracle](Audit/Universal/Change.lean) |
| An EXP-complete oracle yields a relativized collapse for which polynomial-time oracle elimination provably fails. Uniform time and space hierarchy results do specialize to 0. | [Elimination criteria](Audit/Transfer/Criteria.lean), [time hierarchy](Audit/Exp/Hierarchy.lean), [space hierarchy](Audit/Hierarchy/Examples.lean) |

The proposed transfer from B makes real progress on one side. The remaining obligation for this witness is **$U_B\in NP$**. Proving it would separate P from NP. Replacing B by 0 inside the language definition gives the empty language and loses the witness.

For a direct test of oracle removal, let `tail O k` answer false on words shorter than `k` and use O elsewhere. Each finite stage has the same three classes as O. Both `tail A` and `tail B` converge to 0 with opposite relativized results. A [fixed program and resource bound](Audit/Transfer/Witness.lean) working at arbitrarily late stages for the same language do transfer. For the article’s [specific SAT program](Audit/Transfer/Program.lean), the first failure is `k = 7` on input `01001`, which asks the six-bit query `001001`.

## Arbitrary paraconsistent systems

**Which unknown systems admit a modal realization?** The [exact extension criterion](docs/Extensions.md) tests bilateral validity, cut and uniform replacement by local and fixed expressions. [The construction](Audit/Arbitrary/Extension/ModalLift.lean) preserves all visible direct sequents. To [keep all visible interpretations as well](Audit/Arbitrary/Extension/Complete.lean), direct answers must coincide with what every closed designation forces. This last condition holds for regular systems.

The [simultaneous test](docs/Teams.md) handles required and forbidden inferences together with readings to admit or exclude. A [least visible extension](Audit/Arbitrary/Extension/Least.lean) realizes all compatible requests after choosing a forbidden target for each excluded reading.

The visible expressions have a [sharp finite representation](Audit/Arbitrary/Extension/FiniteQuotient.lean). Their support tables are [exactly the nonconstant monotone Boolean functions](Audit/Arbitrary/Extension/NormalForms.lean) on twelve signs. The 4,096 inputs cover independent positive and negative support for the six named claims.

The [full-language audit](docs/Observations.md) now covers every expression built from the six named comparisons by negation and conjunction. [One extra formula suffices](Audit/Arbitrary/Observation/OneMarker.lean) to preserve all direct answers and all visible closed theories of any system. [Sometimes it is necessary](Audit/Arbitrary/Observation/NoMarker.lean). In the presence of an opposed reading and both reports, [the article itself supplies a visible counterexample to explosion](Audit/Arbitrary/Observation/Reports.lean).

For a fixed language and consequence relation, the [least designation theorem](Audit/Arbitrary/Certification.lean) gives an exact test for a faithful reading. One designation works for all feasible choices of which objections must certify falsity. If the test fails, [finitely many sequents](Audit/Arbitrary/Compactness.lean) witness the failure, even in an infinite language.

How can a single system interpret the three possible ordinary cases? Lean proves that there are **27 patterns** of permissive and certified readings for arbitrary systems, **14** when every map of the comparison letters is allowed, and **13** under the full modal system axioms. The [interpolation theorem](Audit/Arbitrary/Interpolation.lean) identifies the unique extra restriction. The [converse construction](Audit/Arbitrary/Structural.lean) supplies genuinely modal witnesses for all remaining cases. The same count of 13 already holds in arbitrary syntax if reindexing is combined with copying one comparison from A to all names. [Copying from B and 0](Audit/Arbitrary/Sharpness.lean) still allows all 14.

[Signed conservativity](Audit/Arbitrary/Calculi.lean) proves that Reports and Inbox agree on all inferences between named signs. They differ on a disjunction. If a feasible Inbox policy requires even one objection at A to certify falsity, [exactly two models](Audit/Arbitrary/Disjunction.lean) are needed to realize the reading by intersecting point designations.

The [source-selection audit](docs/SourceSelection.md) tests the two displayed equalities separately. With uniform formula substitution, either positive derivation from the article’s premises yields both. The proof uses the disagreement between A and B. An objection to the second equality would trivialize every named point under disagreement. Lean classifies [all four signed answers](Audit/Arbitrary/Refinement/FourSigns.lean) together with the policy responses in **36 profiles**.

**Can the proof simply choose A and drop B?** [Lean separates the two inferences](docs/SourceSelection.md). A second system can preserve every consequence of the original three premises while removing all unconditional rules between distinct names. Including both single-source tests gives [57 profiles](Audit/Arbitrary/Refinement/Selection.lean). [Exchanging A and 0 in every visible expression](Audit/Arbitrary/Observation/Names.lean) requires transmission in both directions. Inbox and Identification agree on choosing A but differ on this exchange.

With all six transmission directions recorded, the [complete theorem](Audit/Arbitrary/Observation/SilentNetworks.lean) yields [172 profiles](docs/Networks.tsv). Of the 90 with a reading in at least one scenario, three allow exchanging A with 0, three allow exchanging B with 0, and none allow both. The [incompatibility proof](Audit/Arbitrary/Observation/FiniteNetworks.lean) applies to every opposed table.

### What one system can report

The [policy audit](docs/Certification.md) asks which objections must certify falsity. The coarse test uses just the permissive and strict policies. A full response map answers every policy in each of the three hypothetical scenarios. The joint columns also record whether the same system derives both equalities together and whether it derives the objection to P = NP.

| Assumptions | Coarse joint profiles | Response maps | Joint profiles | Fixed questions | Adaptive questions |
| --- | ---: | ---: | ---: | ---: | ---: |
| Arbitrary system | 44 | 479 | 633 | 12 | 10 |
| All maps of the comparison letters | 27 | 34 | 54 | 9 | 6 |
| All letter maps and regularity | 27 | 34 | 52 | 9 | 6 |
| Full modal system | 22 | 23 | 35 | 9 | 5 |

The two minima recover the response map alone. [Fixed tests](Audit/Arbitrary/Refinement/Probes.lean) allow group questions. [Adaptive tests](Audit/Arbitrary/Refinement/Search.lean) may depend on earlier answers. With no structural assumptions, every first question leaves at least 259 possibilities on one branch. Lean checks optimal strategies [with letter maps](Audit/Arbitrary/Refinement/Letters.lean) and [with modal substitution](Audit/Arbitrary/Refinement/ModalTests.lean).

[Exact realization](Audit/Arbitrary/Refinement/Realizers.lean) and [regularity](Audit/Arbitrary/Refinement/Regularity.lean) explain the [first three rows](Audit/Arbitrary/Refinement/Counts.lean). [Three independent conditions](Audit/Arbitrary/Refinement/ModalClassification.lean) characterize the modal row. A [model construction](Audit/Arbitrary/Refinement/ModalModels.lean) and [joint theorem](Audit/Arbitrary/Refinement/ModalJoint.lean) realize the survivors. [Projection](Audit/Arbitrary/Refinement/Projection.lean) recovers the [coarse counts](Audit/Arbitrary/JointPatterns.lean). A [preservation result](Audit/Arbitrary/Silence.lean) can remove both derivations while keeping all opposed policy answers.

[Refined comparison table](docs/PolicyTable.md) · [All 479 response maps](docs/PolicyMaps.tsv) · [Proofs and hypotheses](docs/firmas/Refinement.md)

[Research note](docs/Arbitrary.md) · [Complete tables](docs/Patterns.md) · [Statements and proof dependencies](docs/firmas/Arbitrary.md)

## What remains open

- For the positive direction, an ordinary polynomial-time implementation of the SAT program’s answers is equivalent to P = NP. Such an implementation for TQBF is equivalent to the full ordinary conclusion.
- For the negative direction, the [unary witness](Audit/Reduction/Witness.lean) needs an ordinary NP verification procedure. The relative guess-and-query procedure uses B.
- For an unspecified paraconsistent system, [`Arbitrary.unknown_iff`](Audit/Arbitrary.lean) quantifies over arbitrary object languages. Under the stated interpretation and soundness conditions, existence of a faithful positive derivation is equivalent to the ordinary conclusion. The [negative version](Audit/Reduction/Unknown.lean) addresses certified objections.

## Reproduce the audit

The [toolchain](lean-toolchain) pins Lean 4.37.1. There are no external Lake dependencies. From the repository root, run

```sh
lake build
lake env lean --run scripts/Proof.lean
lake env lean --run scripts/Compare.lean
lake env lean --run scripts/Demo.lean
lake env lean Axioms.lean
bash scripts/verify.sh
```

The last command compares the recorded outputs, checks both explorers, inspects every project declaration and replays the library with `leanchecker`. The [index](docs/Indice.md) covers every theorem declaration with a source location in Lean, including [proof-field projections and a local lemma](docs/firmas/Complementos.md). Each entry has a signature, source link, proof references and an individual `#print axioms` report. The environment check covers all project declarations, including generated auxiliaries. The [dependency audit](docs/Dependencias.md) checks that the core modal derivation uses no machine definitions and that the designated machine proofs use no modal syntax. Only `propext`, `Classical.choice` and `Quot.sound` occur as axiom dependencies. There are no project axioms or incomplete proofs.

```lean
import Audit

#check Audit.Reduction.main_reduction
#print axioms Audit.Reduction.main_reduction
#check Audit.Reduction.reports_with_sources
#print axioms Audit.Reduction.reports_with_sources
#check Audit.Reduction.explicit_report
#check Audit.Reduction.equivalence_audit
#print axioms Audit.Reduction.Identification.audit
#check Audit.Reduction.Inbox.optimal
#check Audit.Reduction.erasure_tasks
#check Audit.Reduction.simulation_audit
#check Audit.Reduction.positive_controls
#check Audit.Arbitrary.certification_iff
#check Audit.Arbitrary.finite_test
#check Audit.Arbitrary.structural_iff
#print axioms Audit.Arbitrary.structural_iff
#check Audit.Arbitrary.Patterns.counts
#check Audit.Arbitrary.Outputs.exact_modal_iff
#check Audit.Arbitrary.JointPatterns.by_output
#check Audit.Arbitrary.Probes.optimal
#print axioms Audit.Arbitrary.Probes.optimal
#check Audit.Arbitrary.Extension.unknown_extension_iff
#check Audit.Arbitrary.Refinement.independent_selection
#check Audit.Arbitrary.Refinement.modal_joint_iff
#check Audit.Arbitrary.Refinement.modal_adaptive
#check Audit.Arbitrary.Refinement.modal_exact
#print axioms Audit.Arbitrary.Refinement.modal_certificate
#check Audit.Arbitrary.Refinement.letter_adaptive
#check Audit.Arbitrary.Refinement.adaptive_iff
#print axioms Audit.Arbitrary.Refinement.greedy_ten
#check Audit.Arbitrary.Refinement.policy_by_output
#print axioms Audit.Arbitrary.Refinement.policy_by_output
#check Audit.Arbitrary.Refinement.regularity_gap
```

## Technical notes in Spanish

- [The proposed reduction and its quantifiers](docs/Reduccion.md)
- [Step-by-step proof and countermodels](docs/Derivacion.md)
- [Three readings of equivalence](docs/Equivalencia.md) and [transfer to the empty oracle](docs/Transferencia.md)
- [Article audit](docs/Auditoria.md) and [modal semantics](docs/Modal.md)
- [Machine model and reductions](docs/Modelo.md)
- [Verification and trust boundary](docs/Verificacion.md) and [recovery checkpoints](docs/Continuacion.md)
- [Theorem index](docs/Indice.md), [recorded examples](docs/ejemplos.txt) and [original kernel report](docs/lake-check.json)
