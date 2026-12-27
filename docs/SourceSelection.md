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
