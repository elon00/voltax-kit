import LeanVerify.Correctness
namespace LeanVerify
def voltax_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voltax_kitMint voltax_kitInit 2 (2 * voltax_kitUnitCostWei)).isSome = true := by decide
example : voltax_kitMint { voltax_kitInit with locked := 2 } 1 voltax_kitUnitCostWei = none := by decide
example : voltax_kitAcceptOwner voltax_kitInit 0 = none := by decide
end LeanVerify
