import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_yield_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_yield_engineMint qmoosa_yield_engineInit 2 (2 * qmoosa_yield_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_yield_engineMint { qmoosa_yield_engineInit with locked := 2 } 1 qmoosa_yield_engineUnitCostWei = none := by decide
example : qmoosa_yield_engineAcceptOwner qmoosa_yield_engineInit 0 = none := by decide
end LeanVerify
