-- Grounded in secgate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def secgate_lensUnitCostWei : Nat := 100000
def secgate_lensMaxCap : Nat := 10000
def secgate_lensDecimals : Nat := 18
inductive SecgateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
