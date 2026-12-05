import LeanVerify.Correctness
namespace LeanVerify
def george_soros_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (george_soros_aiMint george_soros_aiInit 2 (2 * george_soros_aiUnitCostWei)).isSome = true := by decide
example : george_soros_aiMint { george_soros_aiInit with locked := 2 } 1 george_soros_aiUnitCostWei = none := by decide
example : george_soros_aiAcceptOwner george_soros_aiInit 0 = none := by decide
end LeanVerify
