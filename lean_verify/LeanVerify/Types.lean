namespace LeanVerify
def starkPrime : Nat := 2 ^ 251 + 17 * 2 ^ 192 + 1
def felt252Max : Nat := starkPrime - 1
end LeanVerify
