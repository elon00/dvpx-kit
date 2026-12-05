-- Grounded in dvpx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dvpx_kitUnitCostWei : Nat := 100000
def dvpx_kitMaxCap : Nat := 10000
def dvpx_kitDecimals : Nat := 18
inductive DvpxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
