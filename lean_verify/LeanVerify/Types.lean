-- Grounded in mythrilx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mythrilx_gateUnitCostWei : Nat := 100000
def mythrilx_gateMaxCap : Nat := 10000
def mythrilx_gateDecimals : Nat := 18
inductive MythrilxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
