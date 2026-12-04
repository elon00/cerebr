import LeanVerify.Correctness
namespace LeanVerify
def cerebrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cerebrMint cerebrInit 2 (2 * cerebrUnitCostWei)).isSome = true := by decide
example : cerebrMint { cerebrInit with locked := 2 } 1 cerebrUnitCostWei = none := by decide
example : cerebrAcceptOwner cerebrInit 0 = none := by decide
end LeanVerify
