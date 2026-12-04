import LeanVerify.Correctness
namespace LeanVerify
def reg0 : ResearchRegistryState := { entries := [] }
def reg1 : ResearchRegistryState := registerResearch reg0 123456
example : getResearchCount reg1 = 1 := by decide
example : getResearchData reg1 0 = some 123456 := by decide
end LeanVerify
