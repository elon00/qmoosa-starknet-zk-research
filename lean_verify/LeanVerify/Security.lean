import LeanVerify.Invariants
namespace LeanVerify
theorem stark_prime_gt_zero : starkPrime > 0 := by
  decide

theorem register_monotonic_count (st : ResearchRegistryState) (d : Nat) :
    getResearchCount (registerResearch st d) = getResearchCount st + 1 := by
  simp [getResearchCount, registerResearch]
end LeanVerify
