# When can one paraconsistent system interpret the oracle argument?

[Overview](../README.md) · [Lean statements and dependencies](firmas/Arbitrary.md) · [Axiom report](axiomas.txt)

The original [positive theorem](../Audit/Arbitrary.lean) and [negative theorem](../Audit/Reduction/Unknown.lean) ask whether **some** nonexplosive consequence relation can derive a specified conclusion with the right interpretation. Here we fix the relation first. We ask which readings that particular relation permits, even if it uses a different syntax and hidden intermediate formulas.

Write $p$ for the comparison with NP and $q$ for the comparison with PSPACE. A table $T(i,c)$ gives the truth of comparison $c$ at name $i$. The name is one of $A,B,0$. In the actual table, both comparisons hold at $A$ and fail at $B$. The two entries at $0$ are the ordinary questions. Keeping $T$ symbolic separates the logic from these questions.

## The least designation

A designation is a predicate on formulas. A [closed designation](../Audit/Arbitrary/Closure.lean) respects conjunction projection and every sequent of the given system. It need not choose a disjunct when it designates a disjunction. We allow a language in any Lean universe. There is no assumption of injective naming, cut, weakening, a decision procedure or even an enumeration of formulas.

At a true entry, require the assertion. At a false entry, require the objection and forbid the assertion. Select a set $K$ of entries at which an objection must certify falsity. Forbid the objection at every true entry in $K$. With $K$ empty this recovers `Arbitrary.Reading`. With $K$ full it also requires `Reduction.Unknown.Certifies`.

Start with the required signs and close under the two projections and the system's sequents. Call the result $D_T$. Its construction is independent of $K$. The [certification theorem](../Audit/Arbitrary/Certification.lean) gives an exact test.

1. No assertion in $D_T$ may be false in $T$.
2. No objection in $D_T$ may concern a true entry selected by $K$.

Every reading contains $D_T$ by induction. If the tests pass, $D_T$ itself is a reading. This is a closure of **designations**. A forced formula need not follow from the article's three premises in the original consequence relation.

### What follows

* **One witness for all feasible policies.** If a permissive reading exists, the greatest policy consists of all entries except true ones with a forced objection. Arbitrarily many individually feasible policies can be combined. The same least reading works for their union. This conclusion concerns restrictions on objections for a fixed truth table.
* **Finite failure.** [Compactness](../Audit/Arbitrary/Compactness.lean) extracts a finite list of required formulas, a finite list of original sequents and one forbidden output from any failure. The two projection rules remain available. The proof collects finite lists along a derivation tree. The lists need no equality test on formulas. This result supplies no general algorithm for discovering sequents of an arbitrary relation.
* **The two starting equivalences.** `positive_hull_iff` and `negative_hull_iff` eliminate the existential quantifier over designations in the original questions. They still require a derivation in the chosen system. Neither equivalence selects the actual ordinary truth values.

## Hiding the rest of the language

Which features of a language determine its answers? A **row** records exactly which of the twelve named signs are designated. Both signs may be present, or both may be missing. Include every row obtained from a closed designation, before imposing a truth table. There are at most $2^{12}=4096$ distinct rows.

[The interface theorem](../Audit/Arbitrary/Interface.lean) has two parts.

* Two systems with the same rows admit exactly the same readings at the level of tables and policies. They can have different hidden formulas and different domains.
* For regular systems, having the same rows is equivalent to agreeing on **all** sequents whose premises and conclusion are named signs. Regularity says that the consequences of a context form a closed designation containing the context. The modal systems in this repository satisfy it. The proof of a signed sequent may still use arbitrary intermediate formulas.

[The representation theorem](../Audit/Arbitrary/Representation.lean) characterizes the possible collections of rows. They are exactly the **Moore families**, meaning families closed under arbitrary intersections. The empty intersection is the full row. For necessity, a sign missing from an intersection is absent from some member. For sufficiency, take modal consequence over the models whose named signs form a row in the family. Each proposed row can be tested by listing its designated signs as premises. If it is closed, it equals the intersection of all family members extending it.

The representing logic satisfies assumption, weakening and cut, extends the base modal entailment and is nonexplosive. Use the full row on three named worlds and a fourth point with negative support alone. A contradiction holds at a named point while a box fails there. At the extra point a possibility holds while its content fails. This argument works even for the family containing only the full row.

The construction preserves readings for all tables and policies simultaneously. It does not assert that the source admits uniform substitution, that the representing logic always admits it, or that one can compute a row table from an arbitrary relation. The twelve signs exclude compound formulas such as the article's conjunction. Regularity alone only guarantees projection. To reconstruct a conjunction from its two parts one also needs an introduction rule.

## Which ordinary cases can one system admit?

The [scenario lemmas](../Audit/Arbitrary/Scenarios.lean) separate three hypothetical tables. A bit is 1 when the corresponding equality holds at the ordinary name, in the order $p,q$. The case 01 is impossible because $P=PSPACE$ implies $P=NP$ in this model.

| Table | Ordinary statement | Original existential question answered positively |
| --- | --- | --- |
| 00 | $P \ne NP$ | Certified negative |
| 10 | $P = NP$ and $P \ne PSPACE$ | Neither |
| 11 | $P = NP$ and $P = PSPACE$ | Faithful positive |

Exactly one row describes the actual situation. The proof uses classical case analysis and gives no way to choose it. In particular, the two starting questions are mutually exclusive but have a precisely characterized gap, as proved by `gap_iff`.

For a fixed system write $W$ for the set of tables admitting a permissive reading and $C$ for the set admitting a fully certified one. These **spectra** describe compatibility with the whole consequence relation. They do not require it to derive the article's goal or its objection.

**Arbitrary systems.** Each table can be excluded, permissive only, or fully certified. [The unrestricted classification](../Audit/Arbitrary/Atomic.lean) realizes every pair $C \subseteq W$ in a single nonexplosive system. In the construction a permissive-only row adds objections at A. Ordinary entries remain bivalent so different ordinary tables cannot cover each other's six required signs.

**Substitution of letters by letters.** Allow every function on the comparison letters, including identification of both with either one. A reading of 10 pulls back to a reading of 00 by copying the space comparison and to a reading of 11 by copying the NP comparison. This argument works separately for $W$ and $C$. These two implications and inclusion suffice. The converse proof closes the construction under all such functions, including the swap.

### Why single-model tests can fail

For a regular modal system test each forbidden sign against the same six required signs. The list includes a sign for the space comparison at B and both ordinary signs selected by the hypothetical table, in addition to the article's three premises. The extra premises test the interpretation. Derivability from the article uses only the original three premises.

For semantic consequence, [the separation theorem](../Audit/Arbitrary/Separation.lean) says that each forbidden sign must be absent from **some** model supporting all six requirements. The separating model may vary with the sign. Intersecting designations can preserve all requirements and eliminate all forbidden signs even when no single model does.

## Full formula substitution removes exactly one more pattern

| Assumptions on one nonexplosive system | Pairs of spectra | Lean proof |
| --- | ---: | --- |
| Arbitrary object language and relation | 27 | [Unrestricted classification](../Audit/Arbitrary/Atomic.lean) |
| Every map of the two letters lifts to a translation | 14 | [Atomic classification](../Audit/Arbitrary/Atomic.lean) |
| The repository's modal system axioms, with genuine modality | 13 | [Structural classification](../Audit/Arbitrary/Structural.lean) |

[All 27 patterns](Patterns.md) are listed in the order 00, 10, 11. [Lean proves](../Audit/Arbitrary/Patterns.lean) that the encoding is complete and injective on pairs of spectra, that the lists contain no duplicates and that each membership statement is equivalent to existence of a system. No count enumerates logics or decides which scenario is actual.

The exceptional pattern is **permissive only, absent, permissive only**. The [interpolation theorem](../Audit/Arbitrary/Interpolation.lean) rules it out for any `Modal.System`, even without requiring genuine modality. Suppose the two endpoints have readings, and neither endpoint admits full certification. Call an entry with both signs a *glut*.

1. In the 00 reading some A entry must be a glut. These are the only true entries. Otherwise the reading would be fully certified.
2. Suppose a comparison $b$ has an ordinary glut in the 11 reading. In that reading substitute $b$ for both letters. In the 00 reading pick a comparison $a$ with an A-glut and substitute $@_A a$ for $p$ and $a$ for $q$. Pull back both designations and intersect them. Both accept the ordinary assertion of $p$ and objection to $q$. The lower one excludes the assertion of $q$, and the upper one excludes the assertions at B. This gives 10.
3. If no ordinary entry has a glut in the 11 reading, some A entry $a$ has one. Substitute $a$ for $p$ and $a \land \neg a$ for $q$ in that reading. At A the conjunction has support. At 0 only $a$ has positive support among the two substituted letters. At B neither does. Again this gives 10.

For sufficiency, the [model construction](../Audit/Arbitrary/Structural.lean) adds a component for every permitted scenario. The lower component identifies the ordinary value with B, the upper component with A, and the middle component imposes neither identification. A certified component is bivalent. A permissive-only component transports every objection from B to A. These properties hold for arbitrary formulas after substitution. A separate component in which the three names agree witnesses nonexplosion and genuine modality.

The two countermodel tests in `lower_test` and `upper_test` show that the construction admits no extra cases. When trying to admit 10, absence of the ordinary assertion of $q$ rules out the upper component, and absence of the assertion of $p$ at B rules out the lower component in the other test. If there were no middle component, each surviving endpoint would have to be permissive only. If both are, interpolation already requires a middle reading. The construction and the obstruction together establish the exact count.

## How much substitution is needed?

The count of 13 also has an explanation that uses no modal syntax. Given a realizable row, **pinning at a name** replaces both signs of the first comparison everywhere by its two signs at that name. The second comparison stays untouched. The requirement is that the new row be realizable, possibly by a different designation. Pinning does not preserve the original truth table in general.

[Pinning at A](../Audit/Arbitrary/Pinning.lean), together with reindexing, suffices for interpolation in an arbitrary language. In a 00 reading with no certified alternative, copy a glutted comparison to both letters and pin the first at A. The resulting row supports the six requirements of 10 and excludes both unwanted positive signs for the second comparison. A 11 reading with no certified alternative supplies the missing test against a positive first comparison at B. If its glut is at A, pin the first letter there and then swap. If its glut is ordinary, copying the letter alone suffices. Intersecting these rows works regardless of hidden formulas.

[The sharpness theorem](../Audit/Arbitrary/Sharpness.lean) treats any requested set of names. With reindexing assumed, requiring pinning at A reduces the list to 13. Requiring it at B, at 0 or at both still allows all 14. The counterexample even permits substitutions built using the two letters, negation, conjunction, disjunction and the names B and 0. All formulas remain available as conclusions. Only the substitution instances are restricted.

In that counterexample every objection from B reaches A. Either the ordinary value agrees with A or it agrees with B and the atoms at B are bivalent. The first component forces the ordinary space assertion when A supports it. The second cannot simultaneously support an ordinary NP assertion and its objection at B. Consequently neither component can supply the countermodel needed to admit 10. Both endpoints have explicit permissive witnesses, and the forced objection at A blocks full certification throughout.

## What changes in the calculi already in the repository?

Read an arrow $i\to j$ as permission for either sign at $i$ to travel to $j$, preserving the comparison. In an exact description by arrows, the realizable rows are exactly the ones closed under this propagation. [The path theorem](../Audit/Arbitrary/Transport.lean) identifies every forced named sign with an input of the same letter and polarity connected to it by a path. For a regular system this also characterizes direct signed derivability.

Along every path, truth must travel forward. If an objection at the destination is certified, truth at the destination must also travel back to the source. Indeed, a false source must issue an objection and that objection reaches the destination. These conditions suffice. For each letter, give a place an objection precisely when some false source reaches it, allowing paths of length zero.

[Lean verifies the arrows](../Audit/Arbitrary/Calculi.lean) for the existing tableaux using their adequacy theorems. In the table, **open** means neither of that name's objections must certify falsity. Other entries can be certified freely. The table gives necessary and sufficient conditions for a reading when A supports both equalities and both fail at B.

| Calculus | Arrows beyond identity | Ordinary case required | Names that must stay open |
| --- | --- | --- | --- |
| Base entailment | None | Any | None |
| Reports | A and B to 0 | 11 | 0 |
| Inbox | A and B to 0 | 11 | 0 |
| Denial | 0 to A and B | 00 | A |
| Identification | All names to A and 0 | 11 | A and 0 |
| Global | All to all | Impossible | No policy works |

[The policy theorems](../Audit/Arbitrary/Policies.lean) also cover pooling by any grouping. In that case every pair in a group must agree on truth, and the certification policy imposes no additional condition.

For the actual table this gives two fixed tests for the original existential propositions. A reading of Inbox certifying both objections at A exists exactly when the faithful positive witness exists. A permissive reading of Denial exists exactly when the certified negative witness exists. Denial still **cannot derive** the ordinary objection from the article. The negative test uses the requirement that the interpretation answer to all the facts. The case where both fixed tests fail is precisely 10.

### Two models and a disjunction

For every list of named signs and every single named conclusion, Inbox and Reports agree. Yet Inbox proves $\neg @_A p \lor @_B p$ from the empty list, and Reports does not. The [disjunction analysis](../Audit/Arbitrary/Disjunction.lean) explains why this distinction survives.

Take a realizable row. Make two copies. In one, add every positive sign. In the other, add every negative sign. Both preserve the arrows, and both meet the common-sign condition of Inbox. Their intersection restores the row exactly. The same argument works for any family satisfying the two completion hypotheses in `Transport.Captures`.

If a policy protects $p$ at A, a reading cannot designate the first disjunct. The second disjunct would assert a false equality at B. An evaluation at a single point would have to choose a disjunct. This is impossible even with arbitrarily many worlds in that model. For Inbox the minimum for a feasible policy is therefore **two three-world models** if it protects any comparison at A, and **one** otherwise.

More precisely, `resolves_iff` lets a reader demand a choice of disjunct for just a selected set of comparisons. Exactly those comparisons must remain open at A, in the sense that none may be certified there. Other comparisons at A may be certified. Requiring the disjunction property for every formula is equivalent here, at the level of policy feasibility, to finding a single model and also to admitting a reading of Identification.

## Which conclusions can one system derive under a given policy?

Return to the **three premises of the article**. Write $G$ for the ordinary conjunction, $H$ for the objection to the ordinary NP equality, $p_0$ and $q_0$ for the two ordinary truth values, and $K_p,K_q$ for certification at their respective ordinary entries.

[The request theorems](../Audit/Arbitrary/Requests.lean) give necessary and sufficient conditions for one nonexplosive system with one reading. The two right columns quantify over different classes of systems. Each entry assumes the opposed source facts.

| Requested derivations | Arbitrary system | Reindexing or full modal axioms |
| --- | --- | --- |
| Neither | Always | Always |
| $G$ | $p_0 \land q_0$ | $p_0 \land q_0$ |
| $H$ | $K_p \to \neg p_0$ | $(K_p \to \neg p_0) \land (K_q \to \neg q_0)$ |
| Both | $p_0 \land q_0 \land \neg K_p$ | $p_0 \land q_0 \land \neg K_p \land \neg K_q$ |

Each of the four rows has a fixed witness calculus chosen before the table and policy. `selective_outputs` and `uniform_outputs` prove that its unrequested outputs are underivable. The witness for the last column is genuinely modal. Thus the conditions also suffice if one insists that *exactly* the requested outputs be derivable. Different rows may require different systems.

The change in the objection column has a direct explanation. Replace both letters by the space comparison. The resulting three premises must be designated, because both comparisons are true at A and both are false at B. A derivation of the NP objection therefore forces the space objection into the reading. It need not derive that space objection from the original three premises. Certifying only the ordinary space objection gives an instructive example. The bare question about deriving $H$ always has a witness, whereas the reindexing question is equivalent to $P \ne PSPACE$.

## What if the system and both derivability answers are fixed together?

A pair of spectra describes readings in three hypothetical cases. Record two more bits for the **same** system, indicating exactly which of $G,H$ it derives from the article's premises. A false bit means there is no such derivation. It says nothing about deriving the negation of the formula.

Two [restrictions](../Audit/Arbitrary/Outputs.lean) apply in every language. If the system derives $G$, only 11 can admit even a permissive reading. If it derives $H$, only 00 can admit a certified reading. Both follow by closing a reading of the six required signs under the three-premise derivation.

Under full substitution two additional implications are necessary.

* **Only $H$ follows.** A permissive reading of 00 must exist. In the consequences of the article take $r=p\land q$. At A it is asserted and at B it is opposed. Substituting $r$ for both letters in the negative rule gives an ordinary objection to $r$. The ordinary assertion of $r$ would give $G$. If B also asserted $r$, apply the negative rule to $r\lor\neg r$. Its ordinary objection would imply ordinary support for $r$, again giving $G$. Thus substituting $r$ for both letters in the consequence set gives exactly the required positive signs for 00.
* **Only $G$ follows.** If 11 has a permissive reading, it has a certified one. Use $p$ for both letters. Any objection to $p$ at A would let us apply the positive rule to $p\land\neg p$, deriving the excluded $H$. An assertion of $p$ at B would already contradict the permissive reading. In fact, given $G$, a certified 11 reading exists exactly when neither $H$ nor that B assertion follows.

[The converse](../Audit/Arbitrary/Realization.lean) realizes every combination satisfying these conditions and the 13-pattern test. Intersect the earlier model family with the models transporting the requested signs. A permissive-only witness can carry extra objections at its true ordinary entries. A certified witness stays bivalent. The two implications above ensure the excluded derivation really fails whenever exactly one is requested and the relevant endpoint is available. For $G$ alone with no readings, sending A's support to every name also forces an assertion at B. A concrete model still refutes derivability of $H$.

### Removing both derivations

There is a more general [preservation theorem](../Audit/Arbitrary/Silence.lean). Start with **any** full modal system, even one given without a model class. Keep only its sequents valid in every model where ordinary support is absent on both sides whenever A asserts and B opposes the same formula. This restriction preserves the system axioms and preserves genuine modality if present.

A three-world model with A positive, B negative and an ordinary gap on both letters satisfies the article's premises but neither output. It belongs to the added class because atomic consistency extends to all formulas, and ordinary information is included in both source values. No model in that class can satisfy the six required signs of an opposed table. Thus the restriction leaves **all readings of every opposed table under every policy** unchanged at the level of existence. The result even covers the fourth, unordered ordinary table. Knowing all those answers can still leave the original derivations undetermined.

### A complete count for one fixed system

The [classification for arbitrary languages and letter maps](../Audit/Arbitrary/Catalog.lean) needs only the two restrictions common to every language, in addition to the earlier tests on readings. The two one-sided endpoint implications require stronger assumptions. For example, all letter maps still permit a system with no readings in any scenario that derives $H$ alone. Full substitution forces a 00 reading in that case.

For the construction, put a row in the model family for every permitted scenario. A permissive-only row carries objections at A. If $H$ is requested, add objections at the ordinary name. Include a control row supporting the article's premises with exactly the requested outputs. It has both assertions and objections at A, both assertions at B, but only the NP objection at B. The row itself fails the six-premise test. Any reindexing of it that passes the test must copy the NP letter twice. It then carries every assertion and both objections at A, so it cannot supply the missing sign needed for a new reading. A full row again witnesses nonexplosion and genuine modality with the extra point.

[Lean enumerates](../Audit/Arbitrary/JointPatterns.lean) 27 possible triples of statuses times four choices of derivability answers. The lists contain no duplicates. For each candidate a membership theorem is equivalent to existence of one system with precisely that behavior. The resulting [complete table](Patterns.md) counts profiles of observable behavior. Many logics can have the same profile.

| Exactly what follows | Arbitrary | All letter maps | Full modal system |
| --- | ---: | ---: | ---: |
| Neither | 27 | 14 | 13 |
| $G$ alone | 3 | 3 | 2 |
| $H$ alone | 12 | 8 | 5 |
| Both | 2 | 2 | 2 |
| **Total** | **44** | **27** | **22** |

The last row of derivation choices has a short interpretation. A joint derivation is compatible with no readings at all, or with permissive readings of 11 alone and no certified readings. The former possibility illustrates why nonexplosion alone provides no guarantee of a faithful interpretation.

## Verify

From the repository root, run `lake build` and `bash scripts/verify.sh`. The [statement list](enunciados.txt) includes the main results. The [dependency check](../scripts/scope.py) tests that the compactness and certification results do not depend on machine definitions. The original isolated kernel report linked in the Spanish verification notes concerns its recorded historical revision.
