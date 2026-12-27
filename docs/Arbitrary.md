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

## Verify

From the repository root, run `lake build` and `bash scripts/verify.sh`. The [statement list](enunciados.txt) includes the main results. The [dependency check](../scripts/scope.py) tests that the compactness and certification results do not depend on machine definitions. The original isolated kernel report linked in the Spanish verification notes concerns its recorded historical revision.
