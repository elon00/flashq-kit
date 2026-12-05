import LeanVerify.Correctness
namespace LeanVerify
def flashq_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flashq_kitMint flashq_kitInit 2 (2 * flashq_kitUnitCostWei)).isSome = true := by decide
example : flashq_kitMint { flashq_kitInit with locked := 2 } 1 flashq_kitUnitCostWei = none := by decide
example : flashq_kitAcceptOwner flashq_kitInit 0 = none := by decide
end LeanVerify
