import LeanVerify.Correctness
namespace LeanVerify
def anvilx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anvilx_kitMint anvilx_kitInit 2 (2 * anvilx_kitUnitCostWei)).isSome = true := by decide
example : anvilx_kitMint { anvilx_kitInit with locked := 2 } 1 anvilx_kitUnitCostWei = none := by decide
example : anvilx_kitAcceptOwner anvilx_kitInit 0 = none := by decide
end LeanVerify
