-- Grounded in qmoosa-yield-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_yield_engineUnitCostWei : Nat := 100000
def qmoosa_yield_engineMaxCap : Nat := 10000
def qmoosa_yield_engineDecimals : Nat := 18
inductive QmoosaYieldEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
