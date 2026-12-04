-- Grounded in retrieve (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def retrieveUnitCostWei : Nat := 100000
def retrieveMaxCap : Nat := 10000
def retrieveDecimals : Nat := 18
inductive RetrieveErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
