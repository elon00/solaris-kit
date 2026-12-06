import LeanVerify.Correctness
namespace LeanVerify
def solaris_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solaris_kitMint solaris_kitInit 2 (2 * solaris_kitUnitCostWei)).isSome = true := by decide
example : solaris_kitMint { solaris_kitInit with locked := 2 } 1 solaris_kitUnitCostWei = none := by decide
example : solaris_kitAcceptOwner solaris_kitInit 0 = none := by decide
end LeanVerify
