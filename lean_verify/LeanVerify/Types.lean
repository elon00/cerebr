-- Grounded in cerebr (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cerebrUnitCostWei : Nat := 1
def cerebrMaxCap : Nat := 10000
def cerebrDecimals : Nat := 9
inductive CerebrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
