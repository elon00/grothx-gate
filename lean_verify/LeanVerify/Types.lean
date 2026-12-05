-- Grounded in grothx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def grothx_gateUnitCostWei : Nat := 100000
def grothx_gateMaxCap : Nat := 10000
def grothx_gateDecimals : Nat := 18
inductive GrothxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
