import LeanVerify.Security
namespace LeanVerify
theorem register_read_after_write (st : ResearchRegistryState) (d : Nat) :
    getResearchData (registerResearch st d) (getResearchCount st) = some (d % starkPrime) := by
  simp [getResearchData, registerResearch, getResearchCount]

theorem register_preserves_field_bound (st : ResearchRegistryState) (d : Nat)
    (hAll : allEntriesInField st) :
    allEntriesInField (registerResearch st d) := by
  intro x hx
  unfold registerResearch at hx
  simp at hx
  cases hx with
  | inl hOld => exact hAll x hOld
  | inr hNew =>
      rw [hNew]
      exact Nat.mod_lt d stark_prime_gt_zero
end LeanVerify
