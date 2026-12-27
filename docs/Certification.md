# Individual certification policies

[Overview](../README.md) · [Previous classification](Arbitrary.md) · [Lean signatures and dependencies](firmas/Refinement.md)

## What the previous table leaves open

The [joint classification at `fbfa94f`](https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4/commit/fbfa94fb9071201f53d2dadd5255fe85bb925cb7) records the existence of a permissive reading and a fully certified reading for each of 00, 10 and 11. It also records whether the **same** system derives the ordinary conjunction $G$ and the ordinary objection $H$ from the three article premises.

Here a question fixes one hypothetical scenario $s$ and **any** certification policy $K$. The answer is the existence of a reading in the sense of [`Admits`](../Audit/Arbitrary/Certification.lean). The six entries are the two comparisons $p,q$ at each of $A,B,0$. The policy may require an objection to certify falsity at any subset of these entries. We compare systems by all such answers. The object language, including unnamed formulas, may be infinite.

This distinction matters to the choice of A in the original article. Accepting the positive report from A, allowing the objection from B to reach 0, and certifying the objection at 0 are logically different requirements. The paper does not specify a policy. These tests analyze the possible interpretations without selecting the actual ordinary scenario.

## Exactly which fixed questions suffice?

[`Probes.optimal_iff`](../Audit/Arbitrary/Refinement/Probes.lean) gives a necessary and sufficient condition on **any** finite list chosen before seeing the answers. Delete the entries of each policy whose comparison is false in its scenario. The normalized list must contain all of the following questions.

| Scenario | Permissive question | Single entries to certify, one at a time | Count |
| --- | --- | --- | ---: |
| 00 | Yes | $A,p$ and $A,q$ | 3 |
| 10 | Yes | $A,p$, $A,q$ and $0,p$ | 4 |
| 11 | Yes | $A,p$, $A,q$, $0,p$ and $0,q$ | 5 |

The table specifies which questions to ask. It makes no claim about their answers. Different policies may reduce to the same question. Repetition and extra group questions do not reduce the minimum of **12**.

### Why they suffice

[`Probes.inclusion`](../Audit/Arbitrary/Refinement/Probes.lean) works for two languages in potentially different universes. If every positive answer on the list for the first system is positive for the second, that implication holds for every policy in all three scenarios. A feasible policy is feasible on each true entry individually. In the other direction the [least designation](../Audit/Arbitrary/Certification.lean) satisfies those individual requirements simultaneously. The permissive test is needed even when the policy contains no true entry.

### Why each is indispensable

For a fixed scenario $s$, take a row with its exact assertions and all required objections. Add an objection at each true entry outside a chosen set $D$. The logic also admits a full row and a model with an ordinary gap. [`isolated_spec`](../Audit/Arbitrary/Refinement/Probes.lean) proves that the only possible scenario is $s$ if the first row is present. In that scenario the accepted questions are exactly those with normalized policy contained in $D$.

* Compare the empty choice of $D$ to omitting the row altogether. The systems disagree exactly on the normalized permissive question for $s$.
* Compare the empty choice of $D$ to a singleton. They disagree exactly on that normalized singleton for $s$.

[`neighbors`](../Audit/Arbitrary/Refinement/Probes.lean) constructs each pair. Both systems have regular consequence, nonexplosion and a genuine modality. The ordinary gap refutes both derivations from the article's premises. Thus even knowing both derivability answers in advance does not reduce this fixed minimum in the indicated subclass. Uniform substitution is a separate requirement. The witness systems here have no such requirement.

The result concerns the number of yes-or-no questions about a system. It supplies no decision procedure for the individual questions and uses no assumptions about the truth of the ordinary equalities.

## Verification

Run `lake build` and `bash scripts/verify.sh` with the pinned Lean toolchain. The [theorem index](Indice.md) links the declarations to their types and individual [axiom reports](axiomas.txt). The checks in [`scope.py`](../scripts/scope.py) reject a dependency of the logical bounds on the machine definitions.
