import LeanVerify.Transitions
namespace LeanVerify
def allEntriesInField (st : ResearchRegistryState) : Prop :=
  forall x, x ∈ st.entries -> x < starkPrime
end LeanVerify
