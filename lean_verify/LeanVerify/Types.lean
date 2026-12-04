-- Grounded in avenue (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def avenueUnitCostWei : Nat := 1
def avenueMaxCap : Nat := 10000
def avenueDecimals : Nat := 9
inductive AvenueErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
