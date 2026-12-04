import LeanVerify.Correctness
namespace LeanVerify
def platixInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (platixMint platixInit 2 (2 * platixUnitCostWei)).isSome = true := by decide
example : platixMint { platixInit with locked := 2 } 1 platixUnitCostWei = none := by decide
example : platixAcceptOwner platixInit 0 = none := by decide
end LeanVerify
