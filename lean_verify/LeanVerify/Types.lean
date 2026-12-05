-- Grounded in anvilx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anvilx_kitUnitCostWei : Nat := 100000
def anvilx_kitMaxCap : Nat := 10000
def anvilx_kitDecimals : Nat := 18
inductive AnvilxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
