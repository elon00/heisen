-- Grounded in heisen (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def heisenUnitCostWei : Nat := 1
def heisenMaxCap : Nat := 10000
def heisenDecimals : Nat := 9
inductive HeisenErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
