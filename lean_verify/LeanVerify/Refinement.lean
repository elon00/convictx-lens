import LeanVerify.Correctness
namespace LeanVerify
def convictx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (convictx_lensMint convictx_lensInit 2 (2 * convictx_lensUnitCostWei)).isSome = true := by decide
example : convictx_lensMint { convictx_lensInit with locked := 2 } 1 convictx_lensUnitCostWei = none := by decide
example : convictx_lensAcceptOwner convictx_lensInit 0 = none := by decide
end LeanVerify
