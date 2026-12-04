import LeanVerify.State
namespace LeanVerify
def registerResearch (st : ResearchRegistryState) (feltData : Nat) : ResearchRegistryState :=
  { entries := st.entries ++ [feltData % starkPrime] }

def getResearchCount (st : ResearchRegistryState) : Nat :=
  st.entries.length

def getResearchData (st : ResearchRegistryState) (idx : Nat) : Option Nat :=
  st.entries[idx]?
end LeanVerify
