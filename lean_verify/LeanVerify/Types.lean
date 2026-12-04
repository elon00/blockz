-- Grounded in blockz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blockzUnitCostWei : Nat := 1
def blockzMaxCap : Nat := 10000
def blockzDecimals : Nat := 9
inductive BlockzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
