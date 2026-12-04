import LeanVerify.Correctness
namespace LeanVerify
def torxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (torxMint torxInit 2 (2 * torxUnitCostWei)).isSome = true := by decide
example : torxMint { torxInit with locked := 2 } 1 torxUnitCostWei = none := by decide
example : torxAcceptOwner torxInit 0 = none := by decide
end LeanVerify
