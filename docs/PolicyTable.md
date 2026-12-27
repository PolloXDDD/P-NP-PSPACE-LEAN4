# All policy maps admitting every letter map

[Interpretation and proofs](Certification.md) · [Complete data for arbitrary systems](PolicyMaps.tsv) · [Lean exporter](../scripts/Policies.lean)

A dash in a scenario column means no reading. A bit of 1 allows certification there.
The bit order is A at p, A at q, 0 at p, 0 at q. Only true entries appear.
Thus 11 in the 00 column means that both objections at A can be certified.
In the 11 column, 1100 means that both A objections can be certified and neither ordinary objection can.

Each item in a result cell is a separate exact outcome for one system. G is the ordinary conjunction alone,
H is the ordinary NP objection alone, Both means both derivations and Neither means neither derivation.
A dash in a result column means the response map is impossible in that class.

| 00 | 10 | 11 | Letter maps | Regular with letter maps | Full modal |
| --- | --- | --- | --- | --- | --- |
| - | - | - | Neither, G, H, Both | Neither, G, H, Both | Neither, G, Both |
| - | - | 0000 | Neither, G, H, Both | Neither, H, Both | Neither, Both |
| - | - | 0011 | Neither, G | Neither, G | - |
| - | - | 1100 | Neither, G, H, Both | Neither, H, Both | Neither, Both |
| - | - | 1111 | Neither, G | Neither, G | Neither, G |
| 00 | - | - | Neither, H | Neither, H | Neither, H |
| 00 | - | 0000 | Neither, H | Neither, H | - |
| 00 | - | 0011 | Neither | Neither | - |
| 00 | - | 1111 | Neither | Neither | Neither |
| 00 | 000 | 0000 | Neither, H | Neither, H | Neither, H |
| 00 | 000 | 0011 | Neither | Neither | - |
| 00 | 000 | 1111 | Neither | Neither | Neither |
| 00 | 001 | 0011 | Neither | Neither | Neither |
| 00 | 001 | 1111 | Neither | Neither | Neither |
| 00 | 101 | 1111 | Neither | Neither | Neither |
| 11 | - | - | Neither, H | Neither, H | Neither, H |
| 11 | - | 0000 | Neither, H | Neither, H | Neither, H |
| 11 | - | 0011 | Neither | Neither | - |
| 11 | - | 1100 | Neither, H | Neither, H | Neither, H |
| 11 | - | 1111 | Neither | Neither | Neither |
| 11 | 000 | 0000 | Neither, H | Neither, H | Neither, H |
| 11 | 000 | 0011 | Neither | Neither | - |
| 11 | 000 | 1111 | Neither | Neither | Neither |
| 11 | 001 | 0011 | Neither | Neither | Neither |
| 11 | 001 | 1111 | Neither | Neither | Neither |
| 11 | 010 | 0000 | Neither, H | Neither, H | - |
| 11 | 010 | 0011 | Neither | Neither | - |
| 11 | 010 | 1111 | Neither | Neither | - |
| 11 | 011 | 0011 | Neither | Neither | - |
| 11 | 011 | 1111 | Neither | Neither | - |
| 11 | 101 | 1111 | Neither | Neither | Neither |
| 11 | 110 | 1100 | Neither, H | Neither, H | Neither, H |
| 11 | 110 | 1111 | Neither | Neither | Neither |
| 11 | 111 | 1111 | Neither | Neither | Neither |
| **Joint profiles** |  |  | **54** | **52** | **35** |

The [projection theorems](../Audit/Arbitrary/Refinement/Projection.lean) recover the [earlier table](Patterns.md) by retaining only permissive and fully certified readings.
