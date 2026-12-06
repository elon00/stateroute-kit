-- Grounded in stateroute-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stateroute_kitUnitCostWei : Nat := 100000
def stateroute_kitMaxCap : Nat := 10000
def stateroute_kitDecimals : Nat := 18
inductive StaterouteKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
