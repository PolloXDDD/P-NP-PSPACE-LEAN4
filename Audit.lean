import Audit.Reduction.Main
import Audit.Arbitrary.Sharpness
import Audit.Arbitrary.Disjunction
import Audit.Arbitrary.JointPatterns
import Audit.Arbitrary.Refinement.Probes
import Audit.Arbitrary.Refinement.Regularity
import Audit.Arbitrary.Refinement.Counts
import Audit.Arbitrary.Refinement.Search
import Audit.Arbitrary.Refinement.Letters
import Audit.Arbitrary.Refinement.ModalClassification
import Audit.Arbitrary.Refinement.ModalTests
import Audit.Arbitrary.Refinement.FourSigns
import Audit.Arbitrary.Refinement.Selection
import Audit.Arbitrary.Observation.Reports
import Audit.Arbitrary.Observation.Replacement
import Audit.Arbitrary.Observation.Backward
import Audit.Arbitrary.Observation.FiniteNetworks
import Audit.Arbitrary.Extension.Complete
import Audit.Arbitrary.Extension.FiniteQuotient
import Audit.Arbitrary.Extension.PolicyConstraints

/-!
Lean 4 audit of relativization in paraconsistent modal logic.
Start with Audit.Reduction.main_reduction, Audit.Reduction.reports_with_sources,
Audit.Reduction.equivalence_audit and Audit.Reduction.erasure_tasks.
See README.md for the verification commands.
-/
