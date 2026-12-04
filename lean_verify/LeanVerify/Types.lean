-- Grounded in planck (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def planckUnitCostWei : Nat := 1
def planckMaxCap : Nat := 10000
def planckDecimals : Nat := 9
inductive PlanckErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
