import LeanVerify.Correctness
namespace LeanVerify
def insurex_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (insurex_gateMint insurex_gateInit 2 (2 * insurex_gateUnitCostWei)).isSome = true := by decide
example : insurex_gateMint { insurex_gateInit with locked := 2 } 1 insurex_gateUnitCostWei = none := by decide
example : insurex_gateAcceptOwner insurex_gateInit 0 = none := by decide
end LeanVerify
