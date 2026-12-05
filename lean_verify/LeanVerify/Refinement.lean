import LeanVerify.Correctness
namespace LeanVerify
def tantalInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tantalMint tantalInit 2 (2 * tantalUnitCostWei)).isSome = true := by decide
example : tantalMint { tantalInit with locked := 2 } 1 tantalUnitCostWei = none := by decide
example : tantalAcceptOwner tantalInit 0 = none := by decide
end LeanVerify
