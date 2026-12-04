-- Grounded in platix (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def platixUnitCostWei : Nat := 1
def platixMaxCap : Nat := 10000
def platixDecimals : Nat := 9
inductive PlatixErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
