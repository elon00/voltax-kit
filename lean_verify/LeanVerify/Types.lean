-- Grounded in voltax-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def voltax_kitUnitCostWei : Nat := 100000
def voltax_kitMaxCap : Nat := 10000
def voltax_kitDecimals : Nat := 18
inductive VoltaxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
