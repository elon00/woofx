import LeanVerify.Correctness
namespace LeanVerify
def woofxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (woofxMint woofxInit 2 (2 * woofxUnitCostWei)).isSome = true := by decide
example : woofxMint { woofxInit with locked := 2 } 1 woofxUnitCostWei = none := by decide
example : woofxAcceptOwner woofxInit 0 = none := by decide
end LeanVerify
