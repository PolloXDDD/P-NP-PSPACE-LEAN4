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

## Realizing an entire response map together with two derivations

An individual policy can sometimes be met by changing systems. The following results keep the **same** language and consequence relation for all policies and all three tables. A designation can still depend on the table.

Write $T_s$ for the true entries in scenario $s$. [`plan_spec`](../Audit/Arbitrary/Refinement/PolicyMap.lean) encodes every system by a set of live scenarios and, for each live scenario, a subset $D_s\subseteq T_s$ of individually certifiable entries. Inactive scenarios have $D_s=\varnothing$. Then the answer at $(s,K)$ is positive exactly when $s$ is live and $K\cap T_s\subseteq D_s$. [`plan_ext`](../Audit/Arbitrary/Refinement/PolicyMap.lean) proves uniqueness.

The least reading of a live scenario asserts exactly $T_s$ and objects everywhere outside $D_s$. For an allowed map of letters $\sigma$, let $\sigma^*X$ be the set of entries $(i,c)$ such that $(i,\sigma c)\in X$. Use only the identity in the unrestricted case. Use all four maps when the language admits every reindexing.

### Conditions on the readings

For every live pair $s,t$ and every allowed $\sigma$, require

$
\sigma^*D_s\subseteq T_t\subseteq \sigma^*T_s
\quad\Longrightarrow\quad \sigma^*D_s\subseteq D_t.
$

The antecedent says that the changed reading of $s$ supplies the six requirements of $t$. The conclusion says it cannot omit an objection forced by the least reading of $t$. When all maps are available, also require that a live 10 implies both 00 and 11 are live. The [necessity proof](../Audit/Arbitrary/Refinement/PolicyMap.lean) goes through closed designations, so hidden formulas may participate in the derivations.

### Conditions on the derivations

Let $G$ and $H$ denote the two requested yes-or-no derivability answers. A negative answer means that the indicated derivation is absent.

1. If $G$ follows, each live scenario must be 11.
2. If $H$ follows, every live scenario must exclude $(0,\sigma p)$ from $D_s$ for every allowed $\sigma$.
3. For **regular** systems with every letter map, if $G$ follows, $H$ does not follow and 11 is live, both ordinary entries must belong to $D_{11}$.

[`plain_exact`](../Audit/Arbitrary/Refinement/Realizers.lean) proves that the reading conditions and the first two output conditions are necessary and sufficient for arbitrary nonexplosive systems using the identity test. [`atomic_exact`](../Audit/Arbitrary/Refinement/Regularity.lean) establishes the same assertion with all maps. [`atomic_regular_exact`](../Audit/Arbitrary/Refinement/Realizers.lean) proves that adding condition 3 is necessary and sufficient with all maps and regularity. Each theorem includes an existence proof for every allowed choice. The output bits are fixed exactly.

### Why regularity matters

In a regular system, the consequences of the article premises form a closed designation containing those premises. Assume $G$ follows and $H$ does not. Copy $p$ into both slots in this designation. After copying, both assertions hold at A, both objections hold at B and both assertions hold at 0. Both ordinary objections are absent. The resulting designation covers all six facts of 11. It might also contain unwanted assertions at B. If 11 is live, its **least** reading is contained in this designation, so it too omits both ordinary objections. This gives condition 3.

For the converse, the [row construction](../Audit/Arbitrary/Refinement/Realizers.lean) uses the least rows, their required changes of letters and a full row witnessing nonexplosion. A control row can satisfy the three premises while omitting any unwanted output. The only risk of creating an unwanted certification arises when both letters are copied from $p$ into the upper scenario. Condition 3 handles it.

[`regularity_gap`](../Audit/Arbitrary/Refinement/Regularity.lean) gives a strict separation. Allow only 11 and permit certification precisely at A among its true entries. Require $G$ alone. This is possible with all letter maps. It is impossible with all letter maps and regularity. The separating construction restricts which outer connectives may be concluded at context length three. Repeating a premise recovers every blocked sequent for the purpose of closure. Consequently `restrict_closed` preserves **all** closed designations, and `restrict_admits` preserves readings even for tables outside the three scenarios. The relation deliberately gives up structural rules required of the full modal systems.

With neither output, [`quiet_iff`](../Audit/Arbitrary/Refinement/Regularity.lean) shows that every response map of an arbitrary nonexplosive system already has a regular, genuinely modal witness with neither derivation. These witnesses need not admit uniform substitution.

## Counts for the refined questions

There are $1+2^2=5$ statuses at 00, $1+2^3=9$ at 10 and $1+2^4=17$ at 11. The additional status is an unavailable scenario. [`Codes.lean`](../Audit/Arbitrary/Refinement/Codes.lean) proves that each complete response has a unique representation and that the list of $5\cdot9\cdot17=765$ candidates contains each code exactly once. With two derivability bits there are 3,060 candidates.

[`Filters.lean`](../Audit/Arbitrary/Refinement/Filters.lean) connects membership in each filtered list to existence of a single system with that code and those two exact outputs. [`Counts.lean`](../Audit/Arbitrary/Refinement/Counts.lean) proves the following counts by kernel reduction.

| Outputs derived from the three premises | Arbitrary | All letter maps | All letter maps and regularity |
| --- | ---: | ---: | ---: |
| Neither | 479 | 34 | 34 |
| Only $G$ | 17 | 5 | 3 |
| Only $H$ | 128 | 12 | 12 |
| Both | 9 | 3 | 3 |
| **Total** | **633** | **54** | **52** |

The first row also counts all possible response maps when outputs are ignored. The witness constructions can realize either class of maps with neither output. Requiring regularity removes exactly two profiles in the positive-only row. In both removed profiles only 11 is live and neither ordinary entry is certifiable. They differ on whether A can be certified. Reindexing forces the two entries at A to agree in this scenario.

The old counts of 44, 27 and 22 refer to a coarser choice of observations. The last column of the old table assumes full modal substitution. Regularity plus letter maps is a weaker assumption. No count in this table indicates the probability or the actual truth of an ordinary complexity claim.

## Exactly ten adaptive questions

A fixed list asks every question regardless of earlier answers. In an adaptive interview each answer selects the next question. [`Identifies n C`](../Audit/Arbitrary/Refinement/Questions.lean) represents a binary question tree of depth at most $n$ for a class of response functions $C$. A leaf must determine the response to every policy in every scenario. A branch may ask any policy question, including a set of several entries.

[`adaptive_iff`](../Audit/Arbitrary/Refinement/Search.lean) proves that such a tree exists exactly when $n\ge 10$. The result holds both for arbitrary nonexplosive systems and for the regular witnesses with genuine modality that derive neither output. The proof gives a computable strategy on the finite set of profiles. It takes the answer to each question as input. Computing the answers from an arbitrary language is outside its scope.

### Why nine cannot work

* Every possible question has a representative among three scenarios times sixteen masks. The two B entries are false in each scenario. Deleting them preserves the answer by [`pack_spec`](../Audit/Arbitrary/Refinement/Questions.lean). The masks need not be distinct after normalization.
* A tree of depth eight can distinguish at most $2^8=256$ different response maps. [`capacity`](../Audit/Arbitrary/Refinement/Questions.lean) proves this by induction, with the two children partitioning the candidate list.
* [`sharp_first`](../Audit/Arbitrary/Refinement/Lower.lean) verifies that for every first question, one answer leaves at least **259** candidates. This rules out depth nine even though $479<512$.

### Why ten suffice

For each of the twelve basic questions, count the candidates on its smaller branch. Choose the highest score, breaking ties by the order of `basic`. Keep only candidates consistent with the answer and repeat. The first question is whether 10 allows certification at $(0,p)$. The two branches have 259 and 220 possibilities. This attains the first-split bound exactly.

[`succeeds_sound`](../Audit/Arbitrary/Refinement/Search.lean) proves that the recursive check guarantees identification, and `greedy_ten` checks every branch to depth ten by reduction. Both `sharp_first` and `greedy_ten` have empty axiom reports. The optimality claim concerns this question family and these observable profiles.

## Exact cost when all letter maps are available

The two comparisons may be interchanged or identified. These symmetries reduce the number of possible response maps to **34**. [`letter_quiet_iff`](../Audit/Arbitrary/Refinement/Letters.lean) realizes each of them with a regular witness deriving neither output, so those extra restrictions leave both minima unchanged.

* **Nine fixed questions.** Ask the permissive question in every scenario. At 00 also test $A,p$. At 10 also test $A,p$, $A,q$ and $0,p$. At 11 also test $A,p$ and $0,p$. [`letter_fixed`](../Audit/Arbitrary/Refinement/Letters.lean) verifies that all 34 answer vectors are distinct. Its lower bound uses nine pairs of realizable codes. Every possible group question distinguishes at most one of those nine pairs.
* **Six adaptive questions.** Five levels provide at most 32 leaves. The same greedy rule identifies the 34 response maps in six. [`letter_adaptive`](../Audit/Arbitrary/Refinement/Letters.lean) proves the exact threshold.

The [general certificate lemmas](../Audit/Arbitrary/Refinement/Panel.lean) check a proposed list of tests and a proposed list of pairs independently. A pair counts toward the lower bound only if both members are realizable, are different and cannot be distinguished by the same question as another listed pair.

## The full modal classification

[`modal_exact`](../Audit/Arbitrary/Refinement/ModalClassification.lean) proves an equivalence for a complete response map, with no restriction to a preselected list of logics. Start with the letter-map conditions above. Exactly three further implications characterize the maps of full modal systems with genuine possibility. The implications are necessary for every system satisfying the repository's `System` predicate, even without the additional requirement on possibility.

1. **Interpolation.** If 00 and 11 are live and neither permits certification at $(A,p)$, then 10 is live. This uses the existing [interpolation theorem](../Audit/Arbitrary/Interpolation.lean).
2. **Splitting a clash.** If 11 permits certification at $(0,p)$ but not at $(A,p)$, then 10 permits certification at $(0,p)$. Retain $p$ and replace $q$ by $p\land\neg p$. At A both signs of $p$ are required. At 0 the objection to $p$ is absent, so the clash lacks positive support there. The ordinary $p$ objection remains absent after substitution.
3. **Joining the two letters.** If 10 permits certification at $(A,q)$, it also permits certification at $(A,p)$. Replace $p$ by $p\lor q$, retaining $q$. An objection to the disjunction at A would give an objection to $q$ there. At B the two objections supply the objection to the disjunction. This changed designation may assert the disjunction at B. Covering the six requirements already bounds the least reading of the live scenario, so this extra assertion causes no problem.

The [necessity proofs](../Audit/Arbitrary/Refinement/ModalLimits.lean) use neither a disjunction property nor a single-point assumption. [`independent`](../Audit/Arbitrary/Refinement/ModalClassification.lean) exhibits a response map for each implication that satisfies the other two and the letter-map conditions but violates the specified implication.

### Why the three implications suffice

For a live scenario put its least row on a three-world universal frame. Draw $i\to j$ if both signs of each letter at $i$ are included among its signs at $j$. Equivalently, positive truth travels forward and permission to certify travels backward. Retain the entire family of models respecting these arrows. If the least row has no gluts, also retain bivalence. These restrictions are stable under substitution of arbitrary modal formulas. A shared component with equal named values guarantees nonexplosion and genuine possibility, even when no scenario is live.

The [model theorem](../Audit/Arbitrary/Refinement/ModalModels.lean) checks two possible errors. An unavailable scenario must force some false assertion in every component able to cover its requirements. In a live scenario a forbidden certification must force the corresponding objection in every such component. For each forced sign the source of the sign may depend on the component. The designated three-world model supplies a witness for all permitted policies of its own scenario.

[`modal_certificate`](../Audit/Arbitrary/Refinement/ModalClassification.lean) checks those conditions for all surviving codes by kernel reduction. **Exactly 23** of the 34 letter-map response maps survive. This counts maps of individual certification answers. The [earlier count of 13](Arbitrary.md) records just permissive and fully certified readings.

## Exact modal outputs and the older table

The [joint modal theorem](../Audit/Arbitrary/Refinement/ModalJoint.lean) starts from the 23 maps. Apply output conditions 1 and 2 above with all letter maps. Two further tests are necessary and sufficient.

* If $H$ alone follows, 00 must be live.
* If $G$ alone follows and 11 is live, all four true entries of 11 must be certifiable.

The earlier one-sided output lemmas prove necessity. For sufficiency, the [information-order models](../Audit/Arbitrary/Refinement/ModalModels.lean) already transport the needed signs. If $G$ is requested, every live component has an arrow from A to 0. If $H$ is requested, every live component has an arrow from B to 0. The shared component has both arrows. The endpoint tests rule out unrequested derivations in the one-sided cases with readings. When no scenario is live, the positive-only case uses [broadcast](../Audit/Arbitrary/Realization.lean). When neither derivation is requested, [silence](../Audit/Arbitrary/Silence.lean) preserves every answer.

| Observation | Arbitrary | All letter maps | Regular with letter maps | Full modal |
| --- | ---: | ---: | ---: | ---: |
| Distinct response maps | 479 | 34 | 34 | 23 |
| With neither derivation | 479 | 34 | 34 | 23 |
| With $G$ alone | 17 | 5 | 3 | 2 |
| With $H$ alone | 128 | 12 | 12 | 7 |
| With both derivations | 9 | 3 | 3 | 3 |
| **Joint profiles** | **633** | **54** | **52** | **35** |
| After forgetting partial policies | 44 | 27 | 27 | 22 |
| Minimum fixed questions | 12 | 9 | 9 | 9 |
| Minimum adaptive questions | 10 | 6 | 6 | 5 |

The two minima concern recovery of all **policy answers**. They do not ask the interviewer to determine whether $G$ or $H$ follows. For every response map, a witness with neither derivation exists. [`modal_fixed` and `modal_adaptive`](../Audit/Arbitrary/Refinement/ModalTests.lean) prove the last column. The fixed lower bound uses nine new pairs. The adaptive lower bound follows from $16<23$, and a depth-five tree suffices.

The [projection theorems](../Audit/Arbitrary/Refinement/Projection.lean) recover the exact [previous profiles](Patterns.md), preserving the output bits. In each direction one system witnesses both the readings and the derivations. The old letter-map table cannot detect the two profiles excluded by regularity. Every row surviving in that earlier table still has a regular preimage.

[All 34 letter-map responses](PolicyTable.md) · [All 479 responses, TSV](PolicyMaps.tsv) · [Lean exporter](../scripts/Policies.lean)

In the TSV, the first three columns identify the response map using the bit order explained in the [table](PolicyTable.md). The subsequent columns list separate allowed outcomes for each class of systems. The last column covers all arbitrary systems. The exporter is checked against the two files each time `scripts/verify.sh` runs.

## Separate conclusions and objections

The [source-selection audit](SourceSelection.md) further distinguishes the two displayed positive derivations and the two possible objections in the manuscript’s three-premise context. Full substitution ties the positive answers together. The second objection creates one additional case, with no opposed reading. The exact total for these four flags and the policy map is **36**.

## Verification

Run `lake build` and `bash scripts/verify.sh` with the pinned Lean toolchain. The [theorem index](Indice.md) links the declarations to their types and individual [axiom reports](axiomas.txt). The checks in [`scope.py`](../scripts/scope.py) reject a dependency of the logical bounds on the machine definitions.
