-- Grounded in diffpriv (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def diffprivUnitCostWei : Nat := 100000
def diffprivMaxCap : Nat := 10000
def diffprivDecimals : Nat := 18
inductive DiffprivErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
