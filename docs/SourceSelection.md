# What does choosing a source establish?

The manuscript displays two conclusions separately. Its first argument uses a disagreement between A and B. Its second uses a further assertion at A. This note tests how much the choice of premises matters in an arbitrary structural modal calculus.

Write $p$ for the comparison between P and NP, $q$ for the comparison between P and PSPACE, and $@_i$ for evaluation at the named point $i$. Define

$$D = [@_A p,\ \neg @_B p],\qquad \Gamma = [@_A q,\ @_A p,\ \neg @_B p].$$

Throughout this note $R$ satisfies [`System`](../Audit/Modal/Systems.lean). In particular it extends the base bilateral modal entailment, has assumption, weakening and cut, is closed under uniform substitution of **arbitrary formulas** for letters, and is nonexplosive. No completeness assumption or particular semantics for $R$ is needed for the necessary conditions. The realizers also distinguish possibility from actuality. These hypotheses restrict the modal part of the broader [arbitrary-language audit](Certification.md).

## What the two positive conclusions have in common

[`each_iff_goal`, `paper_guard` and `first_assertion_test`](../Audit/Arbitrary/Refinement/TwoConclusions.lean) prove the equivalence of the following five **derivability** statements.

1. $\Gamma \vdash_R @_0 p$.
2. $\Gamma \vdash_R @_0 q$.
3. $\Gamma \vdash_R @_0 p \land @_0 q$.
4. $D \vdash_R @_0 p$.
5. In any context, the two derivations of $@_A r$ and $\neg @_B r$ suffice to derive $@_0 r$ for any formula $r$.

To pass from either individual conclusion to the rule, replace both letters by the same formula and apply cut. To recover the conjunction, use $r = p \land q$. Both conjuncts have support at A. An objection to $p$ alone suffices to object to the conjunction at B. The result at 0 gives both conjuncts.

This argument **retains** the objection from B as a guard. The rule does not grant an inference from A alone. The negative counterpart [`objection_guard`](../Audit/Arbitrary/Refinement/TwoConclusions.lean) gives the same guarded rule with conclusion $\neg @_0 r$ exactly when $\Gamma \vdash_R \neg @_0 p$.

## What a second objection would imply

The manuscript supplies no objection to $q$ at B. As an audit test, ask what would happen if the system derived $\neg @_0 q$ from $\Gamma$ anyway. [`second_objection_iff`](../Audit/Arbitrary/Refinement/TwoConclusions.lean) proves an exact answer. Wherever a formula $r$ has support at A and opposition at B, **every** formula at **every named point** becomes derivable.

For an arbitrary name $i$ and formula $s$, replace $p$ by $r$ and $q$ by $r \lor \neg @_i s$. The first disjunct supplies the required assertion at A. An objection to this disjunction at 0 includes support for $@_i s$. Conversely, named triviality gives the tested objection. The [fresh-letter test](../Audit/Arbitrary/Refinement/TwoConclusions.lean) detects the same phenomenon by asking whether $D \vdash_R @_i q$ at any one fixed name.

Three qualifications matter.

- This includes $@_B p$, which excludes **every** opposed reading under **every** policy by `excludes_opposed`.
- Global nonexplosion of a consequence relation only requires a counterexample to explosion. In the [island model](../Audit/Arbitrary/Refinement/NamedTriviality.lean), three distinct isolated named points carry both signs. An unnamed point satisfies all of $\Gamma$ and lacks the unprefixed $q$. A bivalent component also keeps $@_0 p$ from becoming a theorem with no premises.
- With the extra rule $@_0\Box s \vdash_R s$, the same test is equivalent to deriving **all** unprefixed formulas from $D$. [`universal_sees`](../Audit/Arbitrary/Refinement/TwoConclusions.lean) verifies that extra rule for consequence defined by families of universally accessible models. The island counterexample uses a different frame.

## Recording all four answers

The [joint classification](Certification.md) used $G$ for derivability of the conjunction and $H$ for derivability of $\neg @_0 p$. Add $J$ for derivability of $\neg @_0 q$. Answers refer to the **same** system as the policy map. An object-language objection and the absence of a derivation remain different tests.

[`four_signs_iff`](../Audit/Arbitrary/Refinement/FourSigns.lean) proves that the two separate positive answers coincide. Any of the 35 joint modal profiles can occur with $J$ false. Exactly one can also occur with $J$ true. It requires $G$ and $H$ true and all three scenarios unavailable. The two constructions in [`NamedTriviality.lean`](../Audit/Arbitrary/Refinement/NamedTriviality.lean) realize both answers in that case. [`signed_spec`, `signed_unique` and `signed_count`](../Audit/Arbitrary/Refinement/FourSigns.lean) verify **36 distinct profiles**.

All these results concern rules for transmitting support in the object language. Agreement of the two positive derivability answers uses substitution. It gives no identification of the ordinary complexity classes and no method for removing an oracle from a computation.

## Does A alone suffice?

Let $E_A=[@_A q,@_A p]$. Direct transmission from $i$ to $j$, written $i\to_R j$, means that $@_i r\vdash_R @_j r$ for **every** formula $r$. This relation includes all identity edges and is transitive by cut. It concerns the transfer of information between names. The accessibility relation interpreting $\Box$ and $\Diamond$ is a separate object.

[`selection_iff` and `selection_goal`](../Audit/Arbitrary/Refinement/SourceRules.lean) prove that either single positive conclusion, or their conjunction, follows from $E_A$ exactly when $A\to_R 0$. Indeed, identifying the two letters by substitution and removing duplicate assumptions gives the universal rule. Likewise the single sequent $\neg @_B p\vdash_R\neg @_0 p$ is equivalent to $B\to_R 0$. Substituting a negated formula and then removing the double negation recovers the positive rule.

A proof from the full context $\Gamma$ therefore leaves a precise question about deleting a premise. Does that same system support the corresponding inference without the opposing report?

### A preservation theorem

Call a context **disputed** if base entailment already supplies $@_i r$ and $\neg @_j r$ for some names and formula. This includes $D$ and $\Gamma$. A truth table **varies** when some comparison is true at one name and false at another. All opposed tables vary.

[`source_realization`](../Audit/Arbitrary/Refinement/SourceRules.lean) starts with **any** structural system $R$ with genuine modality. Consider weaker structural systems that preserve genuine modality, every consequence from every disputed context, and every policy reading for every varying table. Their possible direct transmission relations are **exactly all preorders contained in** $\to_R$. A preorder is a reflexive transitive relation.

To realize a specified preorder $r$, intersect $R$ with a semantic consequence relation. Its models respect $r$ and never support a formula at one name and its objection at any name. No disputed context has a point in this extra family. Intersecting therefore leaves all consequences from such a context unchanged. For a missing edge $i\to j$, a three-point model assigns each letter positive support precisely on the upward set of $i$ in $r$, with no negative support. The base information order places every point below $i$. By monotonicity and consistency at $i$, the model has no disagreement even after formula substitution. This model refutes direct transmission to $j$.

In particular, [`remove_all_sources`](../Audit/Arbitrary/Refinement/SourceRules.lean) can erase **every** direct edge between distinct names while preserving the entire theory of the article’s premises. This is a construction of a second system. It does not delete a rule from a fixed calculus while claiming the two calculi agree on every context.

### Exact joint result

Write $a$ for derivability of the joint goal from $E_A$ alone and $b$ for derivability of the first objection from B alone. For any feasible signed profile, [`source_profiles`](../Audit/Arbitrary/Refinement/Selection.lean) proves that the only additional restrictions are

$$a\Rightarrow G,\qquad b\Rightarrow H.$$

[`independent_selection`](../Audit/Arbitrary/Refinement/Selection.lean) proves more. One can first choose **one** realizing system for the profile, then independently keep or remove the available direct transmissions. All the resulting systems agree on every disputed context and every varying table. The order of the quantifiers matters. This supplies witnesses for the profile without promising that an arbitrary existing realizer admits new rules.

| Signed answers | Profiles before choosing sources | Choices per profile | Profiles after choosing sources |
| --- | ---: | ---: | ---: |
| Neither $G$ nor $H$ | 23 | 1 | 23 |
| $G$ alone | 2 | 2 | 4 |
| $H$ alone | 7 | 2 | 14 |
| $G,H$ with $J$ absent | 3 | 4 | 12 |
| $G,H,J$ | 1 | 4 | 4 |
| **Total** | **36** | | **57** |

[`source_spec`, `source_unique` and `source_count`](../Audit/Arbitrary/Refinement/Selection.lean) check the classification, absence of duplicates and arithmetic. These are counts of observable profiles. Distinct calculi may realize the same profile. All positive answers here concern object-language derivability. The separate requirement that an ordinary assertion express a true statement about machines remains in force.

## Can the oracle name be replaced by 0?

The [observations](Observations.md) are all expressions formed from six named comparisons using negation and conjunction. A context $f$ has one marked occurrence at any depth. For each comparison $c$, [`directional_iff`](../Audit/Arbitrary/Observation/Names.lean) gives

$$i\to_R j\quad\Longleftrightarrow\quad
\forall f,\quad f(@_i c)\vdash_R f(@_j c).$$

The proof moves just the selected name outside a single modal formula. The other subexpressions keep their original names. The equality used in this step includes both signs. Since the inference $i\to_R j$ transfers arbitrary formulas, it applies even when the selected occurrence is inside a negation.

[`name_alias` and `equality_in_factor`](../Audit/Arbitrary/Observation/Names.lean) now give an exact test for identifying two named comparisons in the canonical quotient. Transmission must hold **in both directions**. The test on one comparison also decides the other. [`choose_vs_identify`](../Audit/Arbitrary/Observation/Names.lean) specializes the criterion to the manuscript.

| Test | Inbox | Identification |
| --- | --- | --- |
| Choose A alone and derive the joint goal | Yes | Yes |
| Exchange A and 0 in all visible expressions | No | Yes |

[`two_calculi`](../Audit/Arbitrary/Observation/Names.lean) checks this difference using the two actual proof systems. The term quotient concerns the exposed object-language expressions. It neither compares computational traces nor identifies the oracles themselves.

## Which transmissions can coexist?

The ordinary name, A and B give six possible directed edges between distinct names. For a live scenario, its least signed row records all assertions required by the table and all objections forced by closure. [`source_shared`](../Audit/Arbitrary/Observation/Networks.lean) proves that every direct edge must carry both signs forward in **all** these rows.

If $G$ or $H$ holds, [`network_reports`](../Audit/Arbitrary/Observation/Networks.lean) proves a complete test. Start with one feasible four-sign profile. Choose any reflexive transitive relation preserving the least rows. In the positive-only case, exclude nonidentity edges leaving B. Every remaining relation occurs exactly as the direct transmission relation of one modal system realizing the profile.

The last restriction has a proof independent of any counting argument. Transmission from B to 0 gives $H$ directly. Transmission from B to A places both signs of $p$ at A. Using $p\land\neg p$ in the guarded positive rule again gives $H$.

### When neither report is available

[`backward_clear`](../Audit/Arbitrary/Observation/Backward.lean) supplies an additional necessary test. Suppose $B\to_R A$ and $H$ fails. In every live scenario, every true ordinary entry must allow certification. Replace each letter by $p\lor @_A p$ for a true ordinary entry and by $p\land @_A p$ for a false entry. The two signs at A supply the required support at 0 in either case. A forced objection at a true entry would force the missing objection to $p$ at 0.

### Complete classification

[`network_iff`](../Audit/Arbitrary/Observation/SilentNetworks.lean) is necessary and sufficient even when neither report is available. Fix a feasible signed profile. The candidate relation must be reflexive and transitive, with every edge passing the following tests.

- It preserves both signs of the least row of each live scenario.
- $A\to 0$ requires $G$ and $B\to 0$ requires $H$.
- If $G$ holds without $H$, only the identity edge may leave B.
- If $B\to A$ holds without $H$, every true ordinary entry must allow certification in each live scenario.

[`maximum_network`](../Audit/Arbitrary/Observation/SilentNetworks.lean) proves that all individually permitted edges coexist. [`common_theory`](../Audit/Arbitrary/Observation/SilentNetworks.lean) then realizes every permitted preorder while keeping the **same entire consequence relation on disputed contexts** and the same readings on varying tables.

For the case with neither report, two constructions prove sufficiency. When $B\to A$ fails the test, a gap at 0 removes the reports while retaining the allowed transmissions out of 0. When $B\to A$ passes, all permissions at A disappear and ordinary certification is unrestricted. The shared arrows with no nonidentity edge entering 0 then realize exactly the required policy responses. A three-point countermodel with a gap at 0 and both signs at A and B witnesses absence of both outputs. The witnesses are structural, nonexplosive and distinguish possibility from actuality.

## Reproducing the finite result

[All 172 profiles](Networks.tsv) · [Enumeration and proofs](../Audit/Arbitrary/Observation/FiniteNetworks.lean) · [Lean exporter](../scripts/Policies.lean)

The TSV begins with the three policy columns in the [policy table](PolicyTable.md), then $G,H,J$, then six transmission bits. The last three columns record exchange of A with 0, exchange of B with 0 and whether any of the three scenarios has a reading. A one in an exchange column means the two opposite edges are present. This is equivalent to contextual interchangeability by `swap_bits`.

| Derivable from the article’s premises | Policy maps | Profiles with all transmissions |
| --- | ---: | ---: |
| Neither report | 23 | 51 |
| $G$ only | 2 | 16 |
| $H$ only | 7 | 31 |
| $G,H$ without $J$ | 3 | 45 |
| $G,H,J$ | 1 | 29 |
| **Total** | **36 signed profiles** | **172** |

Each row of this count fixes the flags first. The same map can occur in multiple rows. The 64 six-bit patterns give exactly 29 preorders. `profiles_iff` proves membership in the exported list equivalent to realization, `network_covered` and `unique_encoding` check coverage and coding, and `exact_export` verifies distinctness and the following counts by kernel reduction.

| Scope | All profiles | Exchange A with 0 | Exchange B with 0 | Both exchanges |
| --- | ---: | ---: | ---: | ---: |
| All profiles | 172 | 13 | 11 | 2 |
| At least one live scenario | 90 | 3 | 3 | 0 |

The exchange columns overlap in the first row. [`incompatible_exchanges`](../Audit/Arbitrary/Observation/FiniteNetworks.lean) proves the final zero directly for **every** opposed truth table and policy. Exchanging both names with 0 would equate the true value at A with the false value at B. There is no need to decide the ordinary comparison in this argument.

Run `lake env lean --run scripts/Policies.lean --networks` after `lake build`. The normal verification script compares every exported line.
