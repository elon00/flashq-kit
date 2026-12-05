-- Grounded in flashq-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flashq_kitUnitCostWei : Nat := 100000
def flashq_kitMaxCap : Nat := 10000
def flashq_kitDecimals : Nat := 18
inductive FlashqKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
