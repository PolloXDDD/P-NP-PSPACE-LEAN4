# What can we observe about an unknown paraconsistent system?

The article leaves the choice of logic open. The two original tests [`unknown_iff`](../Audit/Arbitrary.lean) and [`unknown_negative_iff`](../Audit/Reduction/Unknown.lean) allow a language of any Lean universe. This part of the audit asks what one can learn about such a language from **all** expressions built using the exposed operations.

The [earlier representation](../Audit/Arbitrary/Representation.lean) records twelve signed entries. Here each assertion at A, B or 0 can occur inside an arbitrarily nested expression made with object-language negation and conjunction. We retain direct answers about finite lists of premises, including repetitions and order. We also retain the entire family of possible designations restricted to those expressions.

[Visible term definitions](../Audit/Arbitrary/Observation/Terms.lean) · [Signatures, dependencies and axiom reports](firmas/Observation.md)

## Two kinds of evidence

The [visible terms](../Audit/Arbitrary/Observation/Terms.lean) have six generators. Given a system $S$, let $e$ interpret them using its operations. This map may identify distinct terms and may miss internal formulas.

- $D(\Gamma,p)$ asks whether the system directly derives $e(p)$ from the list $e(\Gamma)$. The word *directly* refers to a yes answer from `S.derives`. Its implementation can itself use proofs of arbitrary length.
- $C$ is the set of all visible theories $X$ of the form $X(p)\iff d(e(p))$ for a closed designation $d$. Closure requires projection of conjunctions and respect for every sequent of $S$.
- $E_C(\Gamma,p)$ holds if every theory in $C$ containing all members of $\Gamma$ also contains $p$. This is a statement in Lean about the object language.

Always $D\subseteq E_C$. [`regular_direct`](../Audit/Arbitrary/Observation/Terms.lean) proves equality for regular systems. Here regularity means each premise list generates a closed consequence set containing the premises. Absent that condition, indirect reasoning through closed designations can yield more answers.

## Exact representation with one extra formula

[`full_representation`](../Audit/Arbitrary/Observation/OneMarker.lean) proves that prescribed $C,D$ occur together precisely under three conditions.

1. Every theory in $C$ projects conjunctions.
2. Every theory satisfying all the valid finite sequents $E_C$ already belongs to $C$.
3. Every direct answer in $D$ is sound for $C$.

For necessity, [`finite_visible`](../Audit/Arbitrary/Observation/Terms.lean) reduces a forced visible conclusion to finitely many visible inputs, even if the original system uses additional formulas or lives in a larger universe. This proves the second condition by lifting the proposed theory into the original closure and restricting it back.

For sufficiency, take the visible terms and one new formula $m$. At a visible target use $D$ for lists without $m$. For lists containing $m$, erase it and use $E_C$. The marker itself follows precisely from the empty list. Its negation is itself and conjunction with it is the identity. A closed designation must contain $m$, so closure sees exactly the constraints of $E_C$ while every direct visible test still sees $D$.

[`compress`](../Audit/Arbitrary/Observation/OneMarker.lean) replaces **any** system by one on `Option Term`. It preserves all visible theories, all direct visible sequents and every reading of every truth table with every certification policy. This is a representation result. The rule relation is a predicate and can be undecidable. There is no asserted translation of hidden proofs, algorithmic bound or modal completeness theorem.

### Why the extra formula can be necessary

[`hidden_needed` and `one_is_sharp`](../Audit/Arbitrary/Observation/NoMarker.lean) exhibit the obstruction. Choose a visible formula $p$. Take the direct rules valid in all theories projecting conjunctions, while retaining only theories that also contain $p$. No visible formula follows directly from the empty list, since the empty theory projects conjunctions. Yet every closed designation contains $p$.

If no formula were a direct theorem, the empty designation would be closed. Some theorem must therefore be hidden from the visible language. This argument permits identifications of terms. The one-formula construction attains the bound.

## Visible nonexplosion

Global `NonExplosive` only asks for one failed inference from some contradiction. In the one-formula construction the extra formula itself can supply a missing conclusion. That weak test can succeed even when all visible contradictions explode.

[`failure_iff`](../Audit/Arbitrary/Observation/NoMarker.lean) addresses the stronger question. For $E_C$, a visible failure of explosion is equivalent to a theory in $C$ containing both signs of a term while missing some term. For any $D\subseteq E_C$ such a theory suffices as well. If a regular system already has a visible counterexample, [`regular_compress`](../Audit/Arbitrary/Observation/NoMarker.lean) needs **no** extra formula and preserves regularity, direct answers and every policy reading.

## An application to the paper

Assume a reading for an opposed table. This requires both comparisons true at A and false at B. Suppose the article’s premises force the two equalities together at 0 and the objection to the first equality at 0, at least at the closure level. [`disputed_separation`](../Audit/Arbitrary/Observation/Reports.lean) then finds a single visible theory containing the premises, the joint claim, $@_0 p$ and $\neg @_0 p$, and omitting $@_B p$.

Two consequences follow.

- [`report_completion`](../Audit/Arbitrary/Observation/Reports.lean) provides a regular system on the visible terms alone. It preserves every visible theory and every policy answer, derives the two reports and still fails to derive $@_B p$ from either the article’s premises or the contradiction at 0. The new direct rules are exactly $E_C$. [`reports_regular_iff`](../Audit/Arbitrary/Observation/Reports.lean) states precisely when the original direct answers can also be kept.
- Without regularity, [`direct_range`](../Audit/Arbitrary/Observation/Reports.lean) realizes every sound choice of direct answers while keeping those same visible theories and the explicit counterexample to explosion. The universal quantifier ranges over whole rule relations, not merely the two outputs used by the paper.

The assumption of a reading is essential. The theorem does not construct a truthful reading of the actual ordinary comparisons. The original positive and negative obligations remain separate.
