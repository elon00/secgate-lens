import LeanVerify.Correctness
namespace LeanVerify
def secgate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (secgate_lensMint secgate_lensInit 2 (2 * secgate_lensUnitCostWei)).isSome = true := by decide
example : secgate_lensMint { secgate_lensInit with locked := 2 } 1 secgate_lensUnitCostWei = none := by decide
example : secgate_lensAcceptOwner secgate_lensInit 0 = none := by decide
end LeanVerify
