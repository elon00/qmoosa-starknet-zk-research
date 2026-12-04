import LeanVerify.Types
namespace LeanVerify
structure ResearchRegistryState where
  entries : List Nat
  deriving Repr, DecidableEq
end LeanVerify
