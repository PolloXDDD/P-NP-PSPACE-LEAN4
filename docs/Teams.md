# Simultaneous requirements on an unknown logic

[Modal extension criterion](Extensions.md) · [Team representation](../Audit/Arbitrary/Extension/Teams.lean) · [Least extension](../Audit/Arbitrary/Extension/Least.lean) · [Combined test](../Audit/Arbitrary/Extension/PolicyConstraints.lean)

Suppose an unknown logic must accept certain inferences and reject others. Some readings of the six named comparisons should be possible and others excluded. All of these requests concern **one** consequence relation. This note gives a criterion that does not quantify over candidate logics.

## What is a team?

A row records twelve independent signs for the six comparisons. A **team** is any set of such rows. It designates a visible expression when **every row** supports that expression. Each row first evaluates the whole expression. For instance, one row may support only the first disjunct and another only the second. The team then designates the disjunction even though it designates neither disjunct on its own.

[`represented_iff`](../Audit/Arbitrary/Extension/Teams.lean) proves that a visible theory respects every bilaterally valid inference exactly when it is the intersection of the evaluations in some team. The proof extracts a [finite basis](../Audit/Arbitrary/Extension/Teams.lean) for all its designated expressions by choosing representatives from the finite space of support tables. An empty team designates everything.

Every uniform assignment of patterns acts on the six comparisons at once and therefore transforms each row. The image of a team is the set of its transformed rows. A family of teams is invariant if it contains every such image of every member.

[`team_extension_iff`](../Audit/Arbitrary/Extension/Teams.lean) characterizes the visible consequence relations of structural modal systems. They are exactly the relations preserving designation across an invariant family of teams. This gives a second proof format for [the extension problem](Extensions.md). [`finitely_many_visible`](../Audit/Arbitrary/Extension/Teams.lean) proves that there are only finitely many of these relations despite unbounded formula depth and premise lengths. The result does not bound the number of full modal calculi differing outside the visible language.

## A least relation satisfying the required rules

Let $P$ be any collection of required visible sequents. A team is **robust for** $P$ when it respects every uniform instance of every rule in $P$. Define $D_P$ to be the visible consequence relation valid on all these teams.

[`generated_iff` and `least_unique`](../Audit/Arbitrary/Extension/Least.lean) show that $D_P$ is the unique least extendible relation containing $P$. Pattern assignments compose and include the identity, so the robust teams form an invariant family. Every competing realization validates at least $D_P$. There may be many different modal systems realizing the least relation.

To exclude $\Gamma\vdash t$, exhibit one robust team that designates every premise and fails to designate $t$. [`fits_iff`](../Audit/Arbitrary/Extension/Least.lean) proves that separate witnesses for every requested failure suffice. All the exclusions hold together in a modal realization of $D_P$.

[`generated_reading` and `simultaneous`](../Audit/Arbitrary/Extension/Least.lean) also show that every reading possible in **any** extension of $P$ remains possible in the least one. Different readings may have different designations.

## When some readings must fail

A table fixes one required sign for each named comparison. A certification policy specifies where an objection must imply falsity. The common premise list contains the six required signs. A banned target is either the assertion of a false comparison or a certified objection to a true comparison.

[`combined_iff`](../Audit/Arbitrary/Extension/PolicyConstraints.lean) gives an exact procedure at the level of mathematical witnesses.

1. For each reading to exclude, choose a banned target that must follow from its six premises. Add all these sequents to $P$ **before** testing any requested failure.
2. For each reading to allow, add all its banned sequents to the requested failures.
3. For each requested failure, find a team refuting the sequent while respecting every uniform instance of the enlarged $P$.

If the choices and teams exist, the least visible relation for the enlarged requirements has a structural, genuinely modal, nonexplosive realization satisfying **all** requests at once. Conversely any realizing system supplies the necessary choices and counterexamples.

The sets of rows and teams are finite. Quantification over arbitrary rule predicates and pattern expressions in this theorem should not be confused with a practical search algorithm. No assignment to the actual ordinary complexity comparisons is used.
