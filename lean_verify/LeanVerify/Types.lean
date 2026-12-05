-- Grounded in insurex-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def insurex_gateUnitCostWei : Nat := 100000
def insurex_gateMaxCap : Nat := 10000
def insurex_gateDecimals : Nat := 18
inductive InsurexGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
