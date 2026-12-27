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

For a regular modal system test each forbidden sign against the same six required signs. The list includes a sign for the space comparison at B and both ordinary signs selected by the hypothetical table, in addition to the article's three premises. This is a test of the interpretation, not a new derivation from the article.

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

## Verify

From the repository root, run `lake build` and `bash scripts/verify.sh`. The [statement list](enunciados.txt) includes the main results. The [dependency check](../scripts/scope.py) tests that the compactness and certification results do not depend on machine definitions. The original isolated kernel report linked in the Spanish verification notes concerns its recorded historical revision.
