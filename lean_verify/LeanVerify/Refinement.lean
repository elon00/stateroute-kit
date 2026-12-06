import LeanVerify.Correctness
namespace LeanVerify
def stateroute_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stateroute_kitMint stateroute_kitInit 2 (2 * stateroute_kitUnitCostWei)).isSome = true := by decide
example : stateroute_kitMint { stateroute_kitInit with locked := 2 } 1 stateroute_kitUnitCostWei = none := by decide
example : stateroute_kitAcceptOwner stateroute_kitInit 0 = none := by decide
end LeanVerify
