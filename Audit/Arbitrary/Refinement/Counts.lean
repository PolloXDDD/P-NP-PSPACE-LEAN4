import Audit.Arbitrary.Refinement.Filters

/-!
# Exact counts with all certification policies

Both output flags refer to the same consequence relation. The counts
are checked by reduction in the kernel, without a native evaluator.
-/
namespace Audit.Arbitrary.Refinement

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

theorem policy_counts :
    plainCodes.length = 479 ∧ atomicCodes.length = 34 := by decide +kernel

theorem policy_by_output :
    breakdown plainJoint = [479,17,128,9] ∧
    breakdown atomicJoint = [34,5,12,3] ∧
    breakdown regularJoint = [34,3,12,3] := by decide +kernel

theorem joint_counts :
    (breakdown plainJoint).sum = 633 ∧
    (breakdown atomicJoint).sum = 54 ∧ (breakdown regularJoint).sum = 52 := by
  rw [policy_by_output.1,policy_by_output.2.1,policy_by_output.2.2]
  decide

end Audit.Arbitrary.Refinement
