import LeanVerify.Correctness
namespace LeanVerify
def mythrilx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mythrilx_gateMint mythrilx_gateInit 2 (2 * mythrilx_gateUnitCostWei)).isSome = true := by decide
example : mythrilx_gateMint { mythrilx_gateInit with locked := 2 } 1 mythrilx_gateUnitCostWei = none := by decide
example : mythrilx_gateAcceptOwner mythrilx_gateInit 0 = none := by decide
end LeanVerify
