-- Grounded in toknx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def toknxUnitCostWei : Nat := 1
def toknxMaxCap : Nat := 10000
def toknxDecimals : Nat := 9
inductive ToknxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
