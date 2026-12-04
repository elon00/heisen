import LeanVerify.Correctness
namespace LeanVerify
def heisenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (heisenMint heisenInit 2 (2 * heisenUnitCostWei)).isSome = true := by decide
example : heisenMint { heisenInit with locked := 2 } 1 heisenUnitCostWei = none := by decide
example : heisenAcceptOwner heisenInit 0 = none := by decide
end LeanVerify
